Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1596606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 03:05:34 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ADF35402B9;
	Wed, 23 Dec 2026 04:04:21 +0100 (CET)
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com
 [115.124.28.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 6AB7E40221
 for <dev@dpdk.org>; Wed, 23 Dec 2026 04:04:14 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0542418-0.00414782-0.94161;
 FP=15735293852043052540|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033045005058; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUACasF_1797995050; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUACasF_1797995050 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 11:04:10 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v7 10/12] net/nbl: support draco stats and xstats
Date: Wed, 23 Dec 2026 11:03:53 +0800
Message-ID: <20261223030356.1763796-11-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Draco priority packet counters are 32 bits wide and byte counters
are 48 bits wide. Calculating a masked delta from a fixed baseline
makes the reported counter wrap at the hardware counter width.

Expose counter widths from both statistics tables through the
resource and dispatch ops. Accumulate deltas between successive
samples in 64-bit totals for Draco's narrow counters. Keep subtracting
the reset baseline for 64-bit counters on both products.

Sample Draco from the hardware statistics worker while the port is
running so narrow counters can be extended even if applications poll
xstats infrequently. Serialize Draco sampling and reset while reading
hardware counters outside the xstats lock. Retain the last successful
sample and totals if the hardware read fails.

Clear partial xstats state on initialization failure and allocate
all xstats counter arrays on the process heap.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c             | 254 ++++++++++---
 drivers/net/nbl/nbl_dev/nbl_dev.h             |  13 +-
 drivers/net/nbl/nbl_dispatch.c                |  22 +-
 drivers/net/nbl/nbl_hw/nbl_resource.c         | 358 ++++++++++--------
 .../net/nbl/nbl_include/nbl_def_dispatch.h    |   3 +-
 .../net/nbl/nbl_include/nbl_def_resource.h    |   1 +
 6 files changed, 433 insertions(+), 218 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 55c879ed92..59115d3508 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -127,6 +127,74 @@ static int nbl_dev_txrx_start(struct rte_eth_dev *eth_dev)
 	return ret;
 }
 
+enum nbl_xstats_sample_mode {
+	NBL_XSTATS_POLL,
+	NBL_XSTATS_READ,
+	NBL_XSTATS_RESET,
+};
+
+static int nbl_dev_sample_hw_xstats(struct nbl_dev_mgt *dev_mgt,
+				   enum nbl_xstats_sample_mode mode)
+{
+	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
+	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
+	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
+	size_t size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats);
+	u64 *sample = net_dev->hw_xstats_sample;
+	u8 bits;
+	u64 delta;
+	u16 i;
+	int ret;
+
+	pthread_mutex_lock(&net_dev->hw_xstats_lock);
+	while (net_dev->hw_xstats_sampling) {
+		if (mode == NBL_XSTATS_POLL) {
+			pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+			return 0;
+		}
+		pthread_cond_wait(&net_dev->hw_xstats_cond, &net_dev->hw_xstats_lock);
+	}
+
+	/* Claim the sample buffer before unlocking for the hardware read. */
+	net_dev->hw_xstats_sampling = true;
+	memcpy(sample, net_dev->hw_xstats, size);
+	pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+
+	ret = disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					      common->eth_id, sample, size);
+
+	pthread_mutex_lock(&net_dev->hw_xstats_lock);
+	if (ret)
+		goto sample_done;
+
+	memcpy(net_dev->hw_xstats, sample, size);
+	if (mode == NBL_XSTATS_RESET || !net_dev->hw_xstats_inited) {
+		memcpy(net_dev->hw_xstats_offset, sample, size);
+		memset(net_dev->hw_xstats_total, 0, size);
+		net_dev->hw_xstats_inited = true;
+	} else {
+		for (i = 0; i < net_dev->hw_xstats_cnt; i++) {
+			bits = net_dev->hw_xstats_bits[i];
+			delta = sample[i] - net_dev->hw_xstats_offset[i];
+
+			if (bits == 64) {
+				net_dev->hw_xstats_total[i] = delta;
+			} else {
+				/* Narrow counters track the previous sample. */
+				delta &= (UINT64_C(1) << bits) - 1;
+				net_dev->hw_xstats_total[i] += delta;
+				net_dev->hw_xstats_offset[i] = sample[i];
+			}
+		}
+	}
+
+sample_done:
+	net_dev->hw_xstats_sampling = false;
+	pthread_cond_broadcast(&net_dev->hw_xstats_cond);
+	pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+	return ret;
+}
+
 static int nbl_dev_update_hw_stats(struct rte_eth_dev *eth_dev)
 {
 	struct nbl_adapter *adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
@@ -137,6 +205,9 @@ static int nbl_dev_update_hw_stats(struct rte_eth_dev *eth_dev)
 	int i = 0;
 	int ret = 0;
 
+	if (net_dev->hw_xstats_total)
+		nbl_dev_sample_hw_xstats(dev_mgt, NBL_XSTATS_POLL);
+
 	if (!net_dev->hw_stats_inited)
 		return 0;
 	uvn_stat_pkt_drop = calloc(eth_dev->data->nb_rx_queues, sizeof(*uvn_stat_pkt_drop));
@@ -572,6 +643,8 @@ int nbl_stats_reset(struct rte_eth_dev *eth_dev)
 		return ret;
 
 	rte_eal_alarm_cancel(nbl_dev_update_hw_stats_handler, eth_dev);
+	if (net_dev->hw_xstats_total)
+		nbl_dev_sample_hw_xstats(dev_mgt, NBL_XSTATS_POLL);
 
 	uvn_stat_pkt_drop = calloc(eth_dev->data->nb_rx_queues, sizeof(*uvn_stat_pkt_drop));
 	if (!uvn_stat_pkt_drop) {
@@ -617,16 +690,32 @@ static int nbl_dev_update_hw_xstats(struct nbl_dev_mgt *dev_mgt, struct rte_eth_
 	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	int i;
+	size_t size;
 	u16 count = *xstats_cnt;
+	u16 i;
+	int ret;
+
+	if (net_dev->hw_xstats_total) {
+		ret = nbl_dev_sample_hw_xstats(dev_mgt, NBL_XSTATS_READ);
+		if (ret)
+			return ret;
 
-	disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-					common->eth_id, net_dev->hw_xstats,
-					net_dev->hw_xstats_size);
-	for (i = 0; i < need_xstats_cnt; i++) {
-		xstats[count].value = net_dev->hw_xstats[i] - dev_mgt->net_dev->hw_xstats_offset[i];
-		xstats[count].id = count;
-		count++;
+		pthread_mutex_lock(&net_dev->hw_xstats_lock);
+		for (i = 0; i < need_xstats_cnt; i++) {
+			xstats[count].value = net_dev->hw_xstats_total[i];
+			xstats[count].id = count;
+			count++;
+		}
+		pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+	} else {
+		size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats);
+		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					       common->eth_id, net_dev->hw_xstats, size);
+		for (i = 0; i < need_xstats_cnt; i++) {
+			xstats[count].value = net_dev->hw_xstats[i] - net_dev->hw_xstats_offset[i];
+			xstats[count].id = count;
+			count++;
+		}
 	}
 
 	*xstats_cnt = count;
@@ -732,18 +821,23 @@ int nbl_xstats_reset(struct rte_eth_dev *eth_dev)
 {
 	struct nbl_adapter *adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
+	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
+	size_t size;
+	int ret;
 
-	if (!common->is_vf) {
+	if (net_dev->hw_xstats_total) {
+		ret = nbl_dev_sample_hw_xstats(dev_mgt, NBL_XSTATS_RESET);
+		if (ret)
+			return -EIO;
+	} else if (net_dev->hw_xstats_cnt) {
+		size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats_offset);
 		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-						dev_mgt->common->eth_id,
-						net_dev->hw_xstats_offset, net_dev->hw_xstats_size);
+					       common->eth_id, net_dev->hw_xstats_offset, size);
 	}
 
-	nbl_stats_reset(eth_dev);
-	return 0;
+	return nbl_stats_reset(eth_dev);
 }
 
 int nbl_mtu_set(struct rte_eth_dev *eth_dev, uint16_t mtu)
@@ -865,8 +959,102 @@ static void nbl_dev_mailbox_interrupt_handler(void *cn_arg)
 	chan_ops->notify_interrupt(NBL_DEV_MGT_TO_CHAN_PRIV(dev_mgt));
 }
 
-static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
+static void nbl_dev_hw_xstats_uninit(struct nbl_dev_net_mgt *net_dev)
+{
+	if (net_dev->hw_xstats_total) {
+		pthread_cond_destroy(&net_dev->hw_xstats_cond);
+		pthread_mutex_destroy(&net_dev->hw_xstats_lock);
+	}
+
+	free(net_dev->hw_xstats_bits);
+	net_dev->hw_xstats_bits = NULL;
+	free(net_dev->hw_xstats_sample);
+	net_dev->hw_xstats_sample = NULL;
+	free(net_dev->hw_xstats_total);
+	net_dev->hw_xstats_total = NULL;
+	free(net_dev->hw_xstats);
+	net_dev->hw_xstats = NULL;
+	free(net_dev->hw_xstats_offset);
+	net_dev->hw_xstats_offset = NULL;
+	net_dev->hw_xstats_cnt = 0;
+	net_dev->hw_xstats_inited = false;
+	net_dev->hw_xstats_sampling = false;
+}
+
+static int nbl_dev_hw_xstats_init(struct nbl_dev_mgt *dev_mgt, bool accumulate)
 {
+	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
+	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
+	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
+	u64 *total = NULL;
+	u16 count = 0;
+	int ret;
+
+	if (common->is_vf)
+		return 0;
+
+	ret = disp_ops->get_hw_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &count);
+	if (ret || !count)
+		return ret;
+
+	net_dev->hw_xstats_offset = calloc(count, sizeof(*net_dev->hw_xstats_offset));
+	net_dev->hw_xstats = calloc(count, sizeof(*net_dev->hw_xstats));
+	if (!net_dev->hw_xstats_offset || !net_dev->hw_xstats) {
+		ret = -ENOMEM;
+		goto free_xstats;
+	}
+
+	net_dev->hw_xstats_cnt = count;
+	if (!accumulate) {
+		ret = disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+						      common->eth_id, net_dev->hw_xstats_offset,
+						      count * sizeof(*net_dev->hw_xstats_offset));
+		if (ret)
+			goto free_xstats;
+
+		return 0;
+	}
+
+	total = calloc(count, sizeof(*total));
+	net_dev->hw_xstats_sample = calloc(count, sizeof(*net_dev->hw_xstats_sample));
+	net_dev->hw_xstats_bits = calloc(count, sizeof(*net_dev->hw_xstats_bits));
+	if (!total || !net_dev->hw_xstats_sample || !net_dev->hw_xstats_bits) {
+		ret = -ENOMEM;
+		goto free_xstats;
+	}
+
+	ret = disp_ops->get_hw_xstats_bits(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					 net_dev->hw_xstats_bits, count);
+	if (ret)
+		goto free_xstats;
+
+	ret = pthread_mutex_init(&net_dev->hw_xstats_lock, NULL);
+	if (ret) {
+		ret = -ret;
+		goto free_xstats;
+	}
+	ret = pthread_cond_init(&net_dev->hw_xstats_cond, NULL);
+	if (ret) {
+		pthread_mutex_destroy(&net_dev->hw_xstats_lock);
+		ret = -ret;
+		goto free_xstats;
+	}
+	/* A totals array marks the Draco sampling state as initialized. */
+	net_dev->hw_xstats_total = total;
+
+	/* If this read fails, the first successful sample establishes the baseline. */
+	nbl_dev_sample_hw_xstats(dev_mgt, NBL_XSTATS_RESET);
+	return 0;
+
+free_xstats:
+	free(total);
+	nbl_dev_hw_xstats_uninit(net_dev);
+	return ret;
+}
+
+static int nbl_dev_common_start(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
 	const struct nbl_channel_ops *chan_ops = NBL_DEV_MGT_TO_CHAN_OPS(dev_mgt);
 	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
@@ -876,7 +1064,6 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	u8 *mac;
 	int ret;
-	u16 priv_cnt = 0;
 
 	board_info = &common->board_info;
 	disp_ops->get_board_info(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), board_info);
@@ -919,33 +1106,15 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 			goto add_multi_rule_failed;
 	}
 
-	net_dev->hw_xstats_offset = NULL;
-	if (!dev_mgt->common->is_vf)
-		disp_ops->get_hw_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &priv_cnt);
-	if (priv_cnt) {
-		net_dev->hw_xstats_offset = rte_zmalloc("nbl_xstats_cnt",
-							priv_cnt * sizeof(u64), 0);
-		net_dev->hw_xstats_size = priv_cnt * sizeof(u64);
-		if (!net_dev->hw_xstats_offset) {
-			ret = -ENOMEM;
-			goto alloc_xstats_offset_failed;
-		}
-		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-						dev_mgt->common->eth_id,
-						net_dev->hw_xstats_offset, net_dev->hw_xstats_size);
-
-		net_dev->hw_xstats = calloc(1, net_dev->hw_xstats_size);
-		if (!net_dev->hw_xstats) {
-			ret = -ENOMEM;
-			goto alloc_hw_xstats_failed;
-		}
-	}
+	ret = nbl_dev_hw_xstats_init(dev_mgt, adapter->caps.product_type == NBL_DRACO_TYPE);
+	if (ret)
+		goto hw_xstats_init_failed;
 
 	return 0;
 
-alloc_hw_xstats_failed:
-	rte_free(net_dev->hw_xstats_offset);
-alloc_xstats_offset_failed:
+hw_xstats_init_failed:
+	if (NBL_IS_NOT_COEXISTENCE(common))
+		disp_ops->del_multi_rule(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), net_dev->vsi_id);
 add_multi_rule_failed:
 	if (NBL_IS_NOT_COEXISTENCE(common))
 		disp_ops->del_macvlan(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), mac, 0, net_dev->vsi_id);
@@ -977,7 +1146,7 @@ static int nbl_dev_snic_start(void *p)
 	int ret = 0;
 
 	dev_mgt->common = NBL_ADAPTER_TO_COMMON(adapter);
-	ret = nbl_dev_common_start(dev_mgt);
+	ret = nbl_dev_common_start(adapter);
 	if (ret)
 		return ret;
 
@@ -999,8 +1168,7 @@ static void nbl_dev_snic_stop(void *p)
 	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	u8 *mac;
 
-	free(net_dev->hw_xstats);
-	rte_free(net_dev->hw_xstats_offset);
+	nbl_dev_hw_xstats_uninit(net_dev);
 
 	mac = net_dev->eth_dev->data->mac_addrs->addr_bytes;
 	if (NBL_IS_NOT_COEXISTENCE(common)) {
diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.h b/drivers/net/nbl/nbl_dev/nbl_dev.h
index bfe2b06deb..c7f0dc0f9a 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.h
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.h
@@ -5,6 +5,8 @@
 #ifndef _NBL_DEV_H_
 #define _NBL_DEV_H_
 
+#include <pthread.h>
+
 #include "nbl_common.h"
 
 #define NBL_DEV_MGT_TO_DISP_OPS_TBL(dev_mgt)	((dev_mgt)->disp_ops_tbl)
@@ -50,7 +52,14 @@ struct nbl_dev_net_mgt {
 	struct nbl_eth_link_info eth_link_info;
 	u64 *hw_xstats;
 	u64 *hw_xstats_offset;
-	u32 hw_xstats_size;
+	u64 *hw_xstats_total;
+	u64 *hw_xstats_sample;
+	u8 *hw_xstats_bits;
+	pthread_mutex_t hw_xstats_lock;
+	pthread_cond_t hw_xstats_cond;
+	u16 hw_xstats_cnt;
+	bool hw_xstats_inited;
+	bool hw_xstats_sampling;
 	u16 vsi_id;
 	u8 eth_mode;
 	u8 eth_id;
@@ -92,7 +101,7 @@ int nbl_stats_reset(struct rte_eth_dev *eth_dev);
 int nbl_xstats_get(struct rte_eth_dev *eth_dev, struct rte_eth_xstat *xstats, unsigned int n);
 int nbl_xstats_get_names(struct rte_eth_dev *eth_dev,
 			 struct rte_eth_xstat_name *xstats_names,
-			 __rte_unused unsigned int limit);
+			 unsigned int limit);
 int nbl_xstats_reset(struct rte_eth_dev *eth_dev);
 int nbl_mtu_set(struct rte_eth_dev *eth_dev, uint16_t mtu);
 int nbl_promiscuous_enable(struct rte_eth_dev *eth_dev);
diff --git a/drivers/net/nbl/nbl_dispatch.c b/drivers/net/nbl/nbl_dispatch.c
index 9589f871c3..767deca9d5 100644
--- a/drivers/net/nbl/nbl_dispatch.c
+++ b/drivers/net/nbl/nbl_dispatch.c
@@ -991,6 +991,16 @@ static int nbl_disp_get_hw_xstats_cnt(void *priv, u16 *xstats_cnt)
 	return res_ops->get_hw_xstats_cnt(NBL_DISP_MGT_TO_RES_PRIV(disp_mgt), xstats_cnt);
 }
 
+static int nbl_disp_get_hw_xstats_bits(void *priv, u8 *bits, u16 count)
+{
+	struct nbl_dispatch_mgt *disp_mgt = priv;
+	struct nbl_resource_ops *res_ops = NBL_DISP_MGT_TO_RES_OPS(disp_mgt);
+
+	if (!res_ops->get_hw_xstats_bits)
+		return -ENOTSUP;
+	return res_ops->get_hw_xstats_bits(NBL_DISP_MGT_TO_RES_PRIV(disp_mgt), bits, count);
+}
+
 static int nbl_disp_get_hw_xstats_names(void *priv, struct rte_eth_xstat_name *xstats_names,
 					u16 need_xstats_cnt, u16 *xstats_cnt)
 {
@@ -1002,8 +1012,8 @@ static int nbl_disp_get_hw_xstats_names(void *priv, struct rte_eth_xstat_name *x
 					    xstats_names, need_xstats_cnt, xstats_cnt);
 }
 
-static void nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
-					   __rte_unused u32 data_len)
+static int nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
+					 __rte_unused u32 data_len)
 {
 	struct nbl_dispatch_mgt *disp_mgt = (struct nbl_dispatch_mgt *)priv;
 	struct nbl_resource_ops *res_ops;
@@ -1011,9 +1021,10 @@ static void nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
 	res_ops = NBL_DISP_MGT_TO_RES_OPS(disp_mgt);
 	NBL_OPS_CALL(res_ops->get_private_stat_data,
 		     (NBL_DISP_MGT_TO_RES_PRIV(disp_mgt), eth_id, data));
+	return 0;
 }
 
-static void nbl_disp_get_private_stat_data_req(void *priv, u32 eth_id, u64 *data, u32 data_len)
+static int nbl_disp_get_private_stat_data_req(void *priv, u32 eth_id, u64 *data, u32 data_len)
 {
 	struct nbl_dispatch_mgt *disp_mgt = (struct nbl_dispatch_mgt *)priv;
 	const struct nbl_channel_ops *chan_ops = NBL_DISP_MGT_TO_CHAN_OPS(disp_mgt);
@@ -1025,7 +1036,7 @@ static void nbl_disp_get_private_stat_data_req(void *priv, u32 eth_id, u64 *data
 	NBL_CHAN_SEND(chan_send, NBL_DISP_MGT_GET_DST_ID(disp_mgt),
 		      NBL_CHAN_MSG_GET_ETH_STATS, &param,
 		      sizeof(param), data, data_len, 1);
-	chan_ops->send_msg(NBL_DISP_MGT_TO_CHAN_PRIV(disp_mgt), &chan_send);
+	return chan_ops->send_msg(NBL_DISP_MGT_TO_CHAN_PRIV(disp_mgt), &chan_send);
 }
 
 static int nbl_disp_set_mtu(void *priv, u16 vsi_id, u16 mtu)
@@ -1273,6 +1284,9 @@ do {									\
 	NBL_DISP_SET_OPS(get_hw_xstats_cnt, nbl_disp_get_hw_xstats_cnt,	\
 			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
 			 NULL, NULL);					\
+	NBL_DISP_SET_OPS(get_hw_xstats_bits, nbl_disp_get_hw_xstats_bits,	\
+			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
+			 NULL, NULL);					\
 	NBL_DISP_SET_OPS(get_hw_xstats_names,				\
 			 nbl_disp_get_hw_xstats_names,			\
 			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
diff --git a/drivers/net/nbl/nbl_hw/nbl_resource.c b/drivers/net/nbl/nbl_hw/nbl_resource.c
index a9898e0451..26af7f32dc 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.c
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.c
@@ -6,6 +6,7 @@
 
 struct nbl_xstats_name {
 	char name[RTE_ETH_XSTATS_NAME_SIZE];
+	u8 bits;
 };
 
 struct nbl_res_xstats_info {
@@ -14,177 +15,184 @@ struct nbl_res_xstats_info {
 };
 
 static const struct nbl_xstats_name nbl_leonis_xstats[] = {
-	{ .name = "eth_frames_tx" },
-	{ .name = "eth_frames_tx_ok" },
-	{ .name = "eth_frames_tx_badfcs" },
-	{ .name = "eth_unicast_frames_tx_ok" },
-	{ .name = "eth_multicast_frames_tx_ok" },
-	{ .name = "eth_broadcast_frames_tx_ok" },
-	{ .name = "eth_macctrl_frames_tx_ok" },
-	{ .name = "eth_fragment_frames_tx" },
-	{ .name = "eth_fragment_frames_tx_ok" },
-	{ .name = "eth_pause_frames_tx" },
-	{ .name = "eth_pause_macctrl_frames_tx" },
-	{ .name = "eth_pfc_frames_tx" },
-	{ .name = "eth_pfc_frames_tx_prio0" },
-	{ .name = "eth_pfc_frames_tx_prio1" },
-	{ .name = "eth_pfc_frames_tx_prio2" },
-	{ .name = "eth_pfc_frames_tx_prio3" },
-	{ .name = "eth_pfc_frames_tx_prio4" },
-	{ .name = "eth_pfc_frames_tx_prio5" },
-	{ .name = "eth_pfc_frames_tx_prio6" },
-	{ .name = "eth_pfc_frames_tx_prio7" },
-	{ .name = "eth_verify_frames_tx" },
-	{ .name = "eth_respond_frames_tx" },
-	{ .name = "eth_frames_tx_64B" },
-	{ .name = "eth_frames_tx_65_to_127B" },
-	{ .name = "eth_frames_tx_128_to_255B" },
-	{ .name = "eth_frames_tx_256_to_511B" },
-	{ .name = "eth_frames_tx_512_to_1023B" },
-	{ .name = "eth_frames_tx_1024_to_1535B" },
-	{ .name = "eth_frames_tx_1536_to_2047B" },
-	{ .name = "eth_frames_tx_2048_to_MAXB" },
-	{ .name = "eth_undersize_frames_tx_goodfcs" },
-	{ .name = "eth_oversize_frames_tx_goodfcs" },
-	{ .name = "eth_undersize_frames_tx_badfcs" },
-	{ .name = "eth_oversize_frames_tx_badfcs" },
-	{ .name = "eth_octets_tx" },
-	{ .name = "eth_octets_tx_ok" },
-	{ .name = "eth_octets_tx_badfcs" },
-	{ .name = "eth_frames_rx" },
-	{ .name = "eth_frames_rx_ok" },
-	{ .name = "eth_frames_rx_badfcs" },
-	{ .name = "eth_undersize_frames_rx_goodfcs" },
-	{ .name = "eth_undersize_frames_rx_badfcs" },
-	{ .name = "eth_oversize_frames_rx_goodfcs" },
-	{ .name = "eth_oversize_frames_rx_badfcs" },
-	{ .name = "eth_frames_rx_misc_error" },
-	{ .name = "eth_frames_rx_misc_dropped" },
-	{ .name = "eth_unicast_frames_rx_ok" },
-	{ .name = "eth_multicast_frames_rx_ok" },
-	{ .name = "eth_broadcast_frames_rx_ok" },
-	{ .name = "eth_pause_frames_rx" },
-	{ .name = "eth_pfc_frames_rx" },
-	{ .name = "eth_pfc_frames_rx_prio0" },
-	{ .name = "eth_pfc_frames_rx_prio1" },
-	{ .name = "eth_pfc_frames_rx_prio2" },
-	{ .name = "eth_pfc_frames_rx_prio3" },
-	{ .name = "eth_pfc_frames_rx_prio4" },
-	{ .name = "eth_pfc_frames_rx_prio5" },
-	{ .name = "eth_pfc_frames_rx_prio6" },
-	{ .name = "eth_pfc_frames_rx_prio7" },
-	{ .name = "eth_macctrl_frames_rx" },
-	{ .name = "eth_verify_frames_rx_ok" },
-	{ .name = "eth_respond_frames_rx_ok" },
-	{ .name = "eth_fragment_frames_rx_ok" },
-	{ .name = "eth_fragment_rx_smdc_nocontext" },
-	{ .name = "eth_fragment_rx_smds_seq_error" },
-	{ .name = "eth_fragment_rx_smdc_seq_error" },
-	{ .name = "eth_fragment_rx_frag_cnt_error" },
-	{ .name = "eth_frames_assembled_ok" },
-	{ .name = "eth_frames_assembled_error" },
-	{ .name = "eth_frames_rx_64B" },
-	{ .name = "eth_frames_rx_65_to_127B" },
-	{ .name = "eth_frames_rx_128_to_255B" },
-	{ .name = "eth_frames_rx_256_to_511B" },
-	{ .name = "eth_frames_rx_512_to_1023B" },
-	{ .name = "eth_frames_rx_1024_to_1535B" },
-	{ .name = "eth_frames_rx_1536_to_2047B" },
-	{ .name = "eth_frames_rx_2048_to_MAXB" },
-	{ .name = "eth_octets_rx" },
-	{ .name = "eth_octets_rx_ok" },
-	{ .name = "eth_octets_rx_badfcs" },
-	{ .name = "eth_octets_rx_dropped" },
+	{"eth_frames_tx", 64},
+	{"eth_frames_tx_ok", 64},
+	{"eth_frames_tx_badfcs", 64},
+	{"eth_unicast_frames_tx_ok", 64},
+	{"eth_multicast_frames_tx_ok", 64},
+	{"eth_broadcast_frames_tx_ok", 64},
+	{"eth_macctrl_frames_tx_ok", 64},
+	{"eth_fragment_frames_tx", 64},
+	{"eth_fragment_frames_tx_ok", 64},
+	{"eth_pause_frames_tx", 64},
+	{"eth_pause_macctrl_frames_tx", 64},
+	{"eth_pfc_frames_tx", 64},
+	{"eth_pfc_frames_tx_prio0", 64},
+	{"eth_pfc_frames_tx_prio1", 64},
+	{"eth_pfc_frames_tx_prio2", 64},
+	{"eth_pfc_frames_tx_prio3", 64},
+	{"eth_pfc_frames_tx_prio4", 64},
+	{"eth_pfc_frames_tx_prio5", 64},
+	{"eth_pfc_frames_tx_prio6", 64},
+	{"eth_pfc_frames_tx_prio7", 64},
+	{"eth_verify_frames_tx", 64},
+	{"eth_respond_frames_tx", 64},
+	{"eth_frames_tx_64B", 64},
+	{"eth_frames_tx_65_to_127B", 64},
+	{"eth_frames_tx_128_to_255B", 64},
+	{"eth_frames_tx_256_to_511B", 64},
+	{"eth_frames_tx_512_to_1023B", 64},
+	{"eth_frames_tx_1024_to_1535B", 64},
+	{"eth_frames_tx_1536_to_2047B", 64},
+	{"eth_frames_tx_2048_to_MAXB", 64},
+	{"eth_undersize_frames_tx_goodfcs", 64},
+	{"eth_oversize_frames_tx_goodfcs", 64},
+	{"eth_undersize_frames_tx_badfcs", 64},
+	{"eth_oversize_frames_tx_badfcs", 64},
+	{"eth_octets_tx", 64},
+	{"eth_octets_tx_ok", 64},
+	{"eth_octets_tx_badfcs", 64},
+	{"eth_frames_rx", 64},
+	{"eth_frames_rx_ok", 64},
+	{"eth_frames_rx_badfcs", 64},
+	{"eth_undersize_frames_rx_goodfcs", 64},
+	{"eth_undersize_frames_rx_badfcs", 64},
+	{"eth_oversize_frames_rx_goodfcs", 64},
+	{"eth_oversize_frames_rx_badfcs", 64},
+	{"eth_frames_rx_misc_error", 64},
+	{"eth_frames_rx_misc_dropped", 64},
+	{"eth_unicast_frames_rx_ok", 64},
+	{"eth_multicast_frames_rx_ok", 64},
+	{"eth_broadcast_frames_rx_ok", 64},
+	{"eth_pause_frames_rx", 64},
+	{"eth_pfc_frames_rx", 64},
+	{"eth_pfc_frames_rx_prio0", 64},
+	{"eth_pfc_frames_rx_prio1", 64},
+	{"eth_pfc_frames_rx_prio2", 64},
+	{"eth_pfc_frames_rx_prio3", 64},
+	{"eth_pfc_frames_rx_prio4", 64},
+	{"eth_pfc_frames_rx_prio5", 64},
+	{"eth_pfc_frames_rx_prio6", 64},
+	{"eth_pfc_frames_rx_prio7", 64},
+	{"eth_macctrl_frames_rx", 64},
+	{"eth_verify_frames_rx_ok", 64},
+	{"eth_respond_frames_rx_ok", 64},
+	{"eth_fragment_frames_rx_ok", 64},
+	{"eth_fragment_rx_smdc_nocontext", 64},
+	{"eth_fragment_rx_smds_seq_error", 64},
+	{"eth_fragment_rx_smdc_seq_error", 64},
+	{"eth_fragment_rx_frag_cnt_error", 64},
+	{"eth_frames_assembled_ok", 64},
+	{"eth_frames_assembled_error", 64},
+	{"eth_frames_rx_64B", 64},
+	{"eth_frames_rx_65_to_127B", 64},
+	{"eth_frames_rx_128_to_255B", 64},
+	{"eth_frames_rx_256_to_511B", 64},
+	{"eth_frames_rx_512_to_1023B", 64},
+	{"eth_frames_rx_1024_to_1535B", 64},
+	{"eth_frames_rx_1536_to_2047B", 64},
+	{"eth_frames_rx_2048_to_MAXB", 64},
+	{"eth_octets_rx", 64},
+	{"eth_octets_rx_ok", 64},
+	{"eth_octets_rx_badfcs", 64},
+	{"eth_octets_rx_dropped", 64},
 };
 
+/*
+ * The gap between successful samples must be shorter than the wrap period.
+ * At 100 Gbit/s, 64-byte frames use 84 bytes on the wire including the
+ * preamble and inter-frame gap, so a 32-bit packet counter wraps in about
+ * 29 s. Recheck NBL_ALARM_INTERNAL (10 s) when changing the sampling
+ * interval or adding faster ports.
+ */
 static const struct nbl_xstats_name nbl_draco_xstats[] = {
-	{ .name = "eth_rx_prio0_packets" },
-	{ .name = "eth_rx_prio0_bytes" },
-	{ .name = "eth_rx_prio0_drop_packets" },
-	{ .name = "eth_tx_prio0_packets" },
-	{ .name = "eth_tx_prio0_bytes" },
-	{ .name = "eth_tx_prio0_drop_packets" },
-	{ .name = "eth_rx_prio1_packets" },
-	{ .name = "eth_rx_prio1_bytes" },
-	{ .name = "eth_rx_prio1_drop_packets" },
-	{ .name = "eth_tx_prio1_packets" },
-	{ .name = "eth_tx_prio1_bytes" },
-	{ .name = "eth_tx_prio1_drop_packets" },
-	{ .name = "eth_rx_prio2_packets" },
-	{ .name = "eth_rx_prio2_bytes" },
-	{ .name = "eth_rx_prio2_drop_packets" },
-	{ .name = "eth_tx_prio2_packets" },
-	{ .name = "eth_tx_prio2_bytes" },
-	{ .name = "eth_tx_prio2_drop_packets" },
-	{ .name = "eth_rx_prio3_packets" },
-	{ .name = "eth_rx_prio3_bytes" },
-	{ .name = "eth_rx_prio3_drop_packets" },
-	{ .name = "eth_tx_prio3_packets" },
-	{ .name = "eth_tx_prio3_bytes" },
-	{ .name = "eth_tx_prio3_drop_packets" },
-	{ .name = "eth_rx_prio4_packets" },
-	{ .name = "eth_rx_prio4_bytes" },
-	{ .name = "eth_rx_prio4_drop_packets" },
-	{ .name = "eth_tx_prio4_packets" },
-	{ .name = "eth_tx_prio4_bytes" },
-	{ .name = "eth_tx_prio4_drop_packets" },
-	{ .name = "eth_rx_prio5_packets" },
-	{ .name = "eth_rx_prio5_bytes" },
-	{ .name = "eth_rx_prio5_drop_packets" },
-	{ .name = "eth_tx_prio5_packets" },
-	{ .name = "eth_tx_prio5_bytes" },
-	{ .name = "eth_tx_prio5_drop_packets" },
-	{ .name = "eth_rx_prio6_packets" },
-	{ .name = "eth_rx_prio6_bytes" },
-	{ .name = "eth_rx_prio6_drop_packets" },
-	{ .name = "eth_tx_prio6_packets" },
-	{ .name = "eth_tx_prio6_bytes" },
-	{ .name = "eth_tx_prio6_drop_packets" },
-	{ .name = "eth_rx_prio7_packets" },
-	{ .name = "eth_rx_prio7_bytes" },
-	{ .name = "eth_rx_prio7_drop_packets" },
-	{ .name = "eth_tx_prio7_packets" },
-	{ .name = "eth_tx_prio7_bytes" },
-	{ .name = "eth_tx_prio7_drop_packets" },
-	{ .name = "eth_frames_txd" },
-	{ .name = "eth_frames_txd_ok" },
-	{ .name = "eth_unicast_frames_txd" },
-	{ .name = "eth_multicast_frames_txd" },
-	{ .name = "eth_multicast_frames_txd_ok" },
-	{ .name = "eth_broadcast_frames_txd" },
-	{ .name = "eth_broadcast_frames_txd_ok" },
-	{ .name = "eth_underflow_error_frames_txd" },
-	{ .name = "eth_pause_frames_txd" },
-	{ .name = "eth_vlan_frames_txd" },
-	{ .name = "eth_frames_txd_64B" },
-	{ .name = "eth_frames_txd_65_to_127B" },
-	{ .name = "eth_frames_txd_128_to_255B" },
-	{ .name = "eth_frames_txd_256_to_511B" },
-	{ .name = "eth_frames_txd_512_to_1023B" },
-	{ .name = "eth_frames_txd_1024_to_MAXB" },
-	{ .name = "eth_octets_txd" },
-	{ .name = "eth_frames_rxd" },
-	{ .name = "eth_undersize_frames_rxd_good" },
-	{ .name = "eth_oversize_frames_rxd_good" },
-	{ .name = "eth_unicast_frames_rxd_ok" },
-	{ .name = "eth_multicast_frames_rxd_ok" },
-	{ .name = "eth_broadcast_frames_rxd_ok" },
-	{ .name = "eth_crc_error_frames_rxd" },
-	{ .name = "eth_runt_error_frames_rxd" },
-	{ .name = "eth_jabber_error_frames_rxd" },
-	{ .name = "eth_length_error_frames_rxd" },
-	{ .name = "eth_out_of_range_type_frames_rxd" },
-	{ .name = "eth_pause_frames_rxd" },
-	{ .name = "eth_vlan_frames_rxd" },
-	{ .name = "eth_watchdog_error_frames_rxd" },
-	{ .name = "eth_frames_rxd_64B" },
-	{ .name = "eth_frames_rxd_65_to_127B" },
-	{ .name = "eth_frames_rxd_128_to_255B" },
-	{ .name = "eth_frames_rxd_256_to_511B" },
-	{ .name = "eth_frames_rxd_512_to_1023B" },
-	{ .name = "eth_frames_rxd_1024_to_MAXB" },
-	{ .name = "eth_octets_rxd" },
-	{ .name = "eth_octets_rxd_ok" },
+	{"eth_rx_prio0_packets", 32},
+	{"eth_rx_prio0_bytes", 48},
+	{"eth_rx_prio0_drop_packets", 32},
+	{"eth_tx_prio0_packets", 32},
+	{"eth_tx_prio0_bytes", 48},
+	{"eth_tx_prio0_drop_packets", 32},
+	{"eth_rx_prio1_packets", 32},
+	{"eth_rx_prio1_bytes", 48},
+	{"eth_rx_prio1_drop_packets", 32},
+	{"eth_tx_prio1_packets", 32},
+	{"eth_tx_prio1_bytes", 48},
+	{"eth_tx_prio1_drop_packets", 32},
+	{"eth_rx_prio2_packets", 32},
+	{"eth_rx_prio2_bytes", 48},
+	{"eth_rx_prio2_drop_packets", 32},
+	{"eth_tx_prio2_packets", 32},
+	{"eth_tx_prio2_bytes", 48},
+	{"eth_tx_prio2_drop_packets", 32},
+	{"eth_rx_prio3_packets", 32},
+	{"eth_rx_prio3_bytes", 48},
+	{"eth_rx_prio3_drop_packets", 32},
+	{"eth_tx_prio3_packets", 32},
+	{"eth_tx_prio3_bytes", 48},
+	{"eth_tx_prio3_drop_packets", 32},
+	{"eth_rx_prio4_packets", 32},
+	{"eth_rx_prio4_bytes", 48},
+	{"eth_rx_prio4_drop_packets", 32},
+	{"eth_tx_prio4_packets", 32},
+	{"eth_tx_prio4_bytes", 48},
+	{"eth_tx_prio4_drop_packets", 32},
+	{"eth_rx_prio5_packets", 32},
+	{"eth_rx_prio5_bytes", 48},
+	{"eth_rx_prio5_drop_packets", 32},
+	{"eth_tx_prio5_packets", 32},
+	{"eth_tx_prio5_bytes", 48},
+	{"eth_tx_prio5_drop_packets", 32},
+	{"eth_rx_prio6_packets", 32},
+	{"eth_rx_prio6_bytes", 48},
+	{"eth_rx_prio6_drop_packets", 32},
+	{"eth_tx_prio6_packets", 32},
+	{"eth_tx_prio6_bytes", 48},
+	{"eth_tx_prio6_drop_packets", 32},
+	{"eth_rx_prio7_packets", 32},
+	{"eth_rx_prio7_bytes", 48},
+	{"eth_rx_prio7_drop_packets", 32},
+	{"eth_tx_prio7_packets", 32},
+	{"eth_tx_prio7_bytes", 48},
+	{"eth_tx_prio7_drop_packets", 32},
+	{"eth_frames_txd", 64},
+	{"eth_frames_txd_ok", 64},
+	{"eth_unicast_frames_txd", 64},
+	{"eth_multicast_frames_txd", 64},
+	{"eth_multicast_frames_txd_ok", 64},
+	{"eth_broadcast_frames_txd", 64},
+	{"eth_broadcast_frames_txd_ok", 64},
+	{"eth_underflow_error_frames_txd", 64},
+	{"eth_pause_frames_txd", 64},
+	{"eth_vlan_frames_txd", 64},
+	{"eth_frames_txd_64B", 64},
+	{"eth_frames_txd_65_to_127B", 64},
+	{"eth_frames_txd_128_to_255B", 64},
+	{"eth_frames_txd_256_to_511B", 64},
+	{"eth_frames_txd_512_to_1023B", 64},
+	{"eth_frames_txd_1024_to_MAXB", 64},
+	{"eth_octets_txd", 64},
+	{"eth_frames_rxd", 64},
+	{"eth_undersize_frames_rxd_good", 64},
+	{"eth_oversize_frames_rxd_good", 64},
+	{"eth_unicast_frames_rxd_ok", 64},
+	{"eth_multicast_frames_rxd_ok", 64},
+	{"eth_broadcast_frames_rxd_ok", 64},
+	{"eth_crc_error_frames_rxd", 64},
+	{"eth_runt_error_frames_rxd", 64},
+	{"eth_jabber_error_frames_rxd", 64},
+	{"eth_length_error_frames_rxd", 64},
+	{"eth_out_of_range_type_frames_rxd", 64},
+	{"eth_pause_frames_rxd", 64},
+	{"eth_vlan_frames_rxd", 64},
+	{"eth_watchdog_error_frames_rxd", 64},
+	{"eth_frames_rxd_64B", 64},
+	{"eth_frames_rxd_65_to_127B", 64},
+	{"eth_frames_rxd_128_to_255B", 64},
+	{"eth_frames_rxd_256_to_511B", 64},
+	{"eth_frames_rxd_512_to_1023B", 64},
+	{"eth_frames_rxd_1024_to_MAXB", 64},
+	{"eth_octets_rxd", 64},
+	{"eth_octets_rxd_ok", 64},
 };
 
 static const struct nbl_res_xstats_info nbl_res_xstats[NBL_PRODUCT_MAX] = {
@@ -206,6 +214,19 @@ static int nbl_get_xstats_cnt(void *priv, u16 *xstats_cnt)
 	return 0;
 }
 
+static int nbl_get_xstats_bits(void *priv, u8 *bits, u16 count)
+{
+	const struct nbl_resource_mgt *res_mgt = priv;
+	u16 i;
+
+	if (count > res_mgt->xstats->count)
+		return -EINVAL;
+
+	for (i = 0; i < count; i++)
+		bits[i] = res_mgt->xstats->table[i].bits;
+	return 0;
+}
+
 static int nbl_get_xstats_names(void *priv, struct rte_eth_xstat_name *xstats_names,
 			       u16 need_xstats_cnt, u16 *xstats_cnt)
 {
@@ -225,6 +246,7 @@ static int nbl_get_xstats_names(void *priv, struct rte_eth_xstat_name *xstats_na
 
 static struct nbl_resource_ops nbl_res_ops = {
 	.get_hw_xstats_cnt = nbl_get_xstats_cnt,
+	.get_hw_xstats_bits = nbl_get_xstats_bits,
 	.get_hw_xstats_names = nbl_get_xstats_names,
 };
 
diff --git a/drivers/net/nbl/nbl_include/nbl_def_dispatch.h b/drivers/net/nbl/nbl_include/nbl_def_dispatch.h
index 2a795465b7..ea17362909 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_dispatch.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_dispatch.h
@@ -87,9 +87,10 @@ struct nbl_dispatch_ops {
 	int (*get_txrx_xstats_names)(void *priv, struct rte_eth_xstat_name *xstats_names,
 				     u16 need_xstats_cnt, u16 *xstats_cnt);
 	int (*get_hw_xstats_cnt)(void *priv, u16 *xstats_cnt);
+	int (*get_hw_xstats_bits)(void *priv, u8 *bits, u16 count);
 	int (*get_hw_xstats_names)(void *priv, struct rte_eth_xstat_name *xstats_names,
 				   u16 need_xstats_cnt, u16 *xstats_cnt);
-	void (*get_private_stat_data)(void *priv, u32 eth_id, u64 *data, u32 data_len);
+	int (*get_private_stat_data)(void *priv, u32 eth_id, u64 *data, u32 data_len);
 
 	void (*dummy_func)(void *priv);
 };
diff --git a/drivers/net/nbl/nbl_include/nbl_def_resource.h b/drivers/net/nbl/nbl_include/nbl_def_resource.h
index 06e921db2d..91e15db469 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_resource.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_resource.h
@@ -57,6 +57,7 @@ struct nbl_resource_ops {
 	int (*get_txrx_xstats_names)(void *priv, struct rte_eth_xstat_name *xstats_names,
 				     u16 need_xstats_cnt, u16 *xstats_cnt);
 	int (*get_hw_xstats_cnt)(void *priv, u16 *xstats_cnt);
+	int (*get_hw_xstats_bits)(void *priv, u8 *bits, u16 count);
 	int (*get_hw_xstats_names)(void *priv, struct rte_eth_xstat_name *xstats_names,
 				   u16 need_xstats_cnt, u16 *xstats_cnt);
 	void (*get_private_stat_data)(void *priv, u32 eth_id, u64 *data);
-- 
2.53.0


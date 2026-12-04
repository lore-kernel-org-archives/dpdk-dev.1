Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BEA606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 06:51:45 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0259E40DC9;
	Fri,  4 Dec 2026 07:50:48 +0100 (CET)
Received: from out28-121.mail.aliyun.com (out28-121.mail.aliyun.com
 [115.124.28.121])
 by mails.dpdk.org (Postfix) with ESMTPS id CCD9E406BA
 for <dev@dpdk.org>; Fri,  4 Dec 2026 07:50:40 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0545697-0.00412932-0.941301;
 FP=15730791386823919102|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034020; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kGTgbE9_1796367036; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kGTgbE9_1796367036 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 04 Dec 2026 14:50:37 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 09/11] net/nbl: support draco stats and xstats
Date: Fri,  4 Dec 2026 14:50:17 +0800
Message-ID: <20261204065020.872815-10-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204065020.872815-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261204065020.872815-1-dimon.zhao@nebula-matrix.com>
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

Record the widths in the Draco statistics table and expose them
through the resource and dispatch ops. Accumulate deltas between
successive samples in 64-bit totals for narrow counters. Keep
subtracting the reset baseline for 64-bit counters on both products.

Sample Draco from the hardware statistics worker while the port is
running so narrow counters can be extended even if applications poll
xstats infrequently. Serialize Draco sampling and reset, and retain the
previous sample and totals if the hardware read fails.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c             | 209 ++++++++++++++----
 drivers/net/nbl/nbl_dev/nbl_dev.h             |  10 +-
 drivers/net/nbl/nbl_dispatch.c                |  22 +-
 .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c   | 190 ++++++++--------
 .../net/nbl/nbl_include/nbl_def_dispatch.h    |   3 +-
 .../net/nbl/nbl_include/nbl_def_resource.h    |   1 +
 6 files changed, 297 insertions(+), 138 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 49b0c2b3a1..df20e973df 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -127,6 +127,44 @@ static int nbl_dev_txrx_start(struct rte_eth_dev *eth_dev)
 	return ret;
 }
 
+/* The caller holds hw_xstats_lock once the device is available. */
+static int nbl_dev_sample_hw_xstats(struct nbl_dev_mgt *dev_mgt, bool reset)
+{
+	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
+	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
+	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
+	size_t size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats);
+	u8 bits;
+	u64 delta;
+	u16 i;
+	int ret;
+
+	ret = disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					      common->eth_id, net_dev->hw_xstats, size);
+	if (ret)
+		return ret;
+
+	if (reset || !net_dev->hw_xstats_inited) {
+		memcpy(net_dev->hw_xstats_offset, net_dev->hw_xstats, size);
+		memset(net_dev->hw_xstats_total, 0, size);
+		net_dev->hw_xstats_inited = true;
+		return 0;
+	}
+
+	/* Narrow counters reuse the reset baseline as the previous sample. */
+	for (i = 0; i < net_dev->hw_xstats_cnt; i++) {
+		bits = net_dev->hw_xstats_bits[i];
+
+		if (bits == 64)
+			continue;
+
+		delta = net_dev->hw_xstats[i] - net_dev->hw_xstats_offset[i];
+		net_dev->hw_xstats_total[i] += delta & ((UINT64_C(1) << bits) - 1);
+		net_dev->hw_xstats_offset[i] = net_dev->hw_xstats[i];
+	}
+	return 0;
+}
+
 static int nbl_dev_update_hw_stats(struct rte_eth_dev *eth_dev)
 {
 	struct nbl_adapter *adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
@@ -137,6 +175,12 @@ static int nbl_dev_update_hw_stats(struct rte_eth_dev *eth_dev)
 	int i = 0;
 	int ret = 0;
 
+	if (net_dev->hw_xstats_total) {
+		pthread_mutex_lock(&net_dev->hw_xstats_lock);
+		nbl_dev_sample_hw_xstats(dev_mgt, false);
+		pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+	}
+
 	if (!net_dev->hw_stats_inited)
 		return 0;
 	uvn_stat_pkt_drop = calloc(eth_dev->data->nb_rx_queues, sizeof(*uvn_stat_pkt_drop));
@@ -572,6 +616,11 @@ int nbl_stats_reset(struct rte_eth_dev *eth_dev)
 		return ret;
 
 	rte_eal_alarm_cancel(nbl_dev_update_hw_stats_handler, eth_dev);
+	if (net_dev->hw_xstats_total) {
+		pthread_mutex_lock(&net_dev->hw_xstats_lock);
+		nbl_dev_sample_hw_xstats(dev_mgt, false);
+		pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+	}
 
 	uvn_stat_pkt_drop = calloc(eth_dev->data->nb_rx_queues, sizeof(*uvn_stat_pkt_drop));
 	if (!uvn_stat_pkt_drop) {
@@ -617,20 +666,36 @@ static int nbl_dev_update_hw_xstats(struct nbl_dev_mgt *dev_mgt, struct rte_eth_
 	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	int i;
+	bool accumulate = net_dev->hw_xstats_total != NULL;
 	u16 count = *xstats_cnt;
+	u16 i;
+	int ret = 0;
+
+	if (accumulate) {
+		pthread_mutex_lock(&net_dev->hw_xstats_lock);
+		ret = nbl_dev_sample_hw_xstats(dev_mgt, false);
+	} else {
+		size_t size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats);
 
-	disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-					common->eth_id, net_dev->hw_xstats,
-					net_dev->hw_xstats_size);
-	for (i = 0; i < need_xstats_cnt; i++) {
-		xstats[count].value = net_dev->hw_xstats[i] - dev_mgt->net_dev->hw_xstats_offset[i];
-		xstats[count].id = count;
-		count++;
+		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					       common->eth_id, net_dev->hw_xstats, size);
+	}
+	if (!ret) {
+		for (i = 0; i < need_xstats_cnt; i++) {
+			if (accumulate && net_dev->hw_xstats_bits[i] < 64)
+				xstats[count].value = net_dev->hw_xstats_total[i];
+			else
+				xstats[count].value =
+					net_dev->hw_xstats[i] - net_dev->hw_xstats_offset[i];
+			xstats[count].id = count;
+			count++;
+		}
 	}
+	if (accumulate)
+		pthread_mutex_unlock(&net_dev->hw_xstats_lock);
 
 	*xstats_cnt = count;
-	return 0;
+	return ret;
 }
 
 int nbl_xstats_get(struct rte_eth_dev *eth_dev, struct rte_eth_xstat *xstats, unsigned int limit)
@@ -732,18 +797,29 @@ int nbl_xstats_reset(struct rte_eth_dev *eth_dev)
 {
 	struct nbl_adapter *adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
+	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	struct nbl_dev_net_mgt *net_dev = dev_mgt->net_dev;
+	int ret;
 
-	if (!common->is_vf) {
-		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-						dev_mgt->common->eth_id,
-						net_dev->hw_xstats_offset, net_dev->hw_xstats_size);
+	if (!net_dev->hw_xstats_total) {
+		if (net_dev->hw_xstats_cnt) {
+			size_t size = net_dev->hw_xstats_cnt * sizeof(*net_dev->hw_xstats_offset);
+
+			disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+						       common->eth_id, net_dev->hw_xstats_offset,
+						       size);
+		}
+		return nbl_stats_reset(eth_dev);
 	}
 
-	nbl_stats_reset(eth_dev);
-	return 0;
+	pthread_mutex_lock(&net_dev->hw_xstats_lock);
+	ret = nbl_dev_sample_hw_xstats(dev_mgt, true);
+	pthread_mutex_unlock(&net_dev->hw_xstats_lock);
+	if (ret)
+		return -EIO;
+
+	return nbl_stats_reset(eth_dev);
 }
 
 int nbl_mtu_set(struct rte_eth_dev *eth_dev, uint16_t mtu)
@@ -865,8 +941,70 @@ static void nbl_dev_mailbox_interrupt_handler(void *cn_arg)
 	chan_ops->notify_interrupt(NBL_DEV_MGT_TO_CHAN_PRIV(dev_mgt));
 }
 
-static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
+static int nbl_dev_hw_xstats_init(struct nbl_dev_mgt *dev_mgt, bool accumulate)
 {
+	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
+	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
+	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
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
+	net_dev->hw_xstats_offset = rte_zmalloc("nbl_xstats_cnt",
+					       count * sizeof(*net_dev->hw_xstats_offset), 0);
+	net_dev->hw_xstats = calloc(count, sizeof(*net_dev->hw_xstats));
+	if (!net_dev->hw_xstats_offset || !net_dev->hw_xstats) {
+		ret = -ENOMEM;
+		goto free_xstats;
+	}
+
+	net_dev->hw_xstats_cnt = count;
+	if (!accumulate) {
+		disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+					       common->eth_id, net_dev->hw_xstats_offset,
+					       count * sizeof(*net_dev->hw_xstats_offset));
+		return 0;
+	}
+
+	net_dev->hw_xstats_total = calloc(count, sizeof(*net_dev->hw_xstats_total));
+	net_dev->hw_xstats_bits = calloc(count, sizeof(*net_dev->hw_xstats_bits));
+	if (!net_dev->hw_xstats_total || !net_dev->hw_xstats_bits) {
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
+
+	/* If this read fails, the first successful sample establishes the baseline. */
+	nbl_dev_sample_hw_xstats(dev_mgt, true);
+	return 0;
+
+free_xstats:
+	free(net_dev->hw_xstats_bits);
+	free(net_dev->hw_xstats_total);
+	free(net_dev->hw_xstats);
+	rte_free(net_dev->hw_xstats_offset);
+	return ret;
+}
+
+static int nbl_dev_common_start(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
 	const struct nbl_channel_ops *chan_ops = NBL_DEV_MGT_TO_CHAN_OPS(dev_mgt);
 	struct nbl_dev_net_mgt *net_dev = NBL_DEV_MGT_TO_NET_DEV(dev_mgt);
@@ -876,7 +1014,6 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	u8 *mac;
 	int ret;
-	u16 priv_cnt = 0;
 
 	board_info = &common->board_info;
 	disp_ops->get_board_info(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), board_info);
@@ -919,33 +1056,15 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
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
@@ -977,7 +1096,7 @@ static int nbl_dev_snic_start(void *p)
 	int ret = 0;
 
 	dev_mgt->common = NBL_ADAPTER_TO_COMMON(adapter);
-	ret = nbl_dev_common_start(dev_mgt);
+	ret = nbl_dev_common_start(adapter);
 	if (ret)
 		return ret;
 
@@ -999,6 +1118,10 @@ static void nbl_dev_snic_stop(void *p)
 	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	u8 *mac;
 
+	if (net_dev->hw_xstats_total)
+		pthread_mutex_destroy(&net_dev->hw_xstats_lock);
+	free(net_dev->hw_xstats_bits);
+	free(net_dev->hw_xstats_total);
 	free(net_dev->hw_xstats);
 	rte_free(net_dev->hw_xstats_offset);
 
diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.h b/drivers/net/nbl/nbl_dev/nbl_dev.h
index bfe2b06deb..d02160d8de 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.h
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.h
@@ -5,6 +5,8 @@
 #ifndef _NBL_DEV_H_
 #define _NBL_DEV_H_
 
+#include <pthread.h>
+
 #include "nbl_common.h"
 
 #define NBL_DEV_MGT_TO_DISP_OPS_TBL(dev_mgt)	((dev_mgt)->disp_ops_tbl)
@@ -50,7 +52,11 @@ struct nbl_dev_net_mgt {
 	struct nbl_eth_link_info eth_link_info;
 	u64 *hw_xstats;
 	u64 *hw_xstats_offset;
-	u32 hw_xstats_size;
+	u64 *hw_xstats_total;
+	u8 *hw_xstats_bits;
+	pthread_mutex_t hw_xstats_lock;
+	u16 hw_xstats_cnt;
+	bool hw_xstats_inited;
 	u16 vsi_id;
 	u8 eth_mode;
 	u8 eth_id;
@@ -92,7 +98,7 @@ int nbl_stats_reset(struct rte_eth_dev *eth_dev);
 int nbl_xstats_get(struct rte_eth_dev *eth_dev, struct rte_eth_xstat *xstats, unsigned int n);
 int nbl_xstats_get_names(struct rte_eth_dev *eth_dev,
 			 struct rte_eth_xstat_name *xstats_names,
-			 __rte_unused unsigned int limit);
+			 unsigned int limit);
 int nbl_xstats_reset(struct rte_eth_dev *eth_dev);
 int nbl_mtu_set(struct rte_eth_dev *eth_dev, uint16_t mtu);
 int nbl_promiscuous_enable(struct rte_eth_dev *eth_dev);
diff --git a/drivers/net/nbl/nbl_dispatch.c b/drivers/net/nbl/nbl_dispatch.c
index eb871b3b74..2205c1fc71 100644
--- a/drivers/net/nbl/nbl_dispatch.c
+++ b/drivers/net/nbl/nbl_dispatch.c
@@ -990,6 +990,16 @@ static int nbl_disp_get_hw_xstats_cnt(void *priv, u16 *xstats_cnt)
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
@@ -1001,8 +1011,8 @@ static int nbl_disp_get_hw_xstats_names(void *priv, struct rte_eth_xstat_name *x
 					    xstats_names, need_xstats_cnt, xstats_cnt);
 }
 
-static void nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
-					   __rte_unused u32 data_len)
+static int nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
+					 __rte_unused u32 data_len)
 {
 	struct nbl_dispatch_mgt *disp_mgt = (struct nbl_dispatch_mgt *)priv;
 	struct nbl_resource_ops *res_ops;
@@ -1010,9 +1020,10 @@ static void nbl_disp_get_private_stat_data(void *priv, u32 eth_id, u64 *data,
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
@@ -1024,7 +1035,7 @@ static void nbl_disp_get_private_stat_data_req(void *priv, u32 eth_id, u64 *data
 	NBL_CHAN_SEND(chan_send, NBL_DISP_MGT_GET_DST_ID(disp_mgt),
 		      NBL_CHAN_MSG_GET_ETH_STATS, &param,
 		      sizeof(param), data, data_len, 1);
-	chan_ops->send_msg(NBL_DISP_MGT_TO_CHAN_PRIV(disp_mgt), &chan_send);
+	return chan_ops->send_msg(NBL_DISP_MGT_TO_CHAN_PRIV(disp_mgt), &chan_send);
 }
 
 static int nbl_disp_set_mtu(void *priv, u16 vsi_id, u16 mtu)
@@ -1272,6 +1283,9 @@ do {									\
 	NBL_DISP_SET_OPS(get_hw_xstats_cnt, nbl_disp_get_hw_xstats_cnt,	\
 			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
 			 NULL, NULL);					\
+	NBL_DISP_SET_OPS(get_hw_xstats_bits, nbl_disp_get_hw_xstats_bits,	\
+			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
+			 NULL, NULL);					\
 	NBL_DISP_SET_OPS(get_hw_xstats_names,				\
 			 nbl_disp_get_hw_xstats_names,			\
 			 NBL_DISP_CTRL_LVL_ALWAYS, -1,			\
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c b/drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
index 9e50657ed9..98a450577e 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
@@ -4,99 +4,99 @@
 
 #include "nbl_res_draco.h"
 
-/* store statistics names */
 struct nbl_xstats_name {
 	char name[RTE_ETH_XSTATS_NAME_SIZE];
+	u8 bits;
 };
 
 static const struct nbl_xstats_name nbl_stats_strings[] = {
-	{"eth_rx_prio0_packets"},
-	{"eth_rx_prio0_bytes"},
-	{"eth_rx_prio0_drop_packets"},
-	{"eth_tx_prio0_packets"},
-	{"eth_tx_prio0_bytes"},
-	{"eth_tx_prio0_drop_packets"},
-	{"eth_rx_prio1_packets"},
-	{"eth_rx_prio1_bytes"},
-	{"eth_rx_prio1_drop_packets"},
-	{"eth_tx_prio1_packets"},
-	{"eth_tx_prio1_bytes"},
-	{"eth_tx_prio1_drop_packets"},
-	{"eth_rx_prio2_packets"},
-	{"eth_rx_prio2_bytes"},
-	{"eth_rx_prio2_drop_packets"},
-	{"eth_tx_prio2_packets"},
-	{"eth_tx_prio2_bytes"},
-	{"eth_tx_prio2_drop_packets"},
-	{"eth_rx_prio3_packets"},
-	{"eth_rx_prio3_bytes"},
-	{"eth_rx_prio3_drop_packets"},
-	{"eth_tx_prio3_packets"},
-	{"eth_tx_prio3_bytes"},
-	{"eth_tx_prio3_drop_packets"},
-	{"eth_rx_prio4_packets"},
-	{"eth_rx_prio4_bytes"},
-	{"eth_rx_prio4_drop_packets"},
-	{"eth_tx_prio4_packets"},
-	{"eth_tx_prio4_bytes"},
-	{"eth_tx_prio4_drop_packets"},
-	{"eth_rx_prio5_packets"},
-	{"eth_rx_prio5_bytes"},
-	{"eth_rx_prio5_drop_packets"},
-	{"eth_tx_prio5_packets"},
-	{"eth_tx_prio5_bytes"},
-	{"eth_tx_prio5_drop_packets"},
-	{"eth_rx_prio6_packets"},
-	{"eth_rx_prio6_bytes"},
-	{"eth_rx_prio6_drop_packets"},
-	{"eth_tx_prio6_packets"},
-	{"eth_tx_prio6_bytes"},
-	{"eth_tx_prio6_drop_packets"},
-	{"eth_rx_prio7_packets"},
-	{"eth_rx_prio7_bytes"},
-	{"eth_rx_prio7_drop_packets"},
-	{"eth_tx_prio7_packets"},
-	{"eth_tx_prio7_bytes"},
-	{"eth_tx_prio7_drop_packets"},
-	{"eth_frames_txd"},
-	{"eth_frames_txd_ok"},
-	{"eth_unicast_frames_txd"},
-	{"eth_multicast_frames_txd"},
-	{"eth_multicast_frames_txd_ok"},
-	{"eth_broadcast_frames_txd"},
-	{"eth_broadcast_frames_txd_ok"},
-	{"eth_underflow_error_frames_txd"},
-	{"eth_pause_frames_txd"},
-	{"eth_vlan_frames_txd"},
-	{"eth_frames_txd_64B"},
-	{"eth_frames_txd_65_to_127B"},
-	{"eth_frames_txd_128_to_255B"},
-	{"eth_frames_txd_256_to_511B"},
-	{"eth_frames_txd_512_to_1023B"},
-	{"eth_frames_txd_1024_to_MAXB"},
-	{"eth_octets_txd"},
-	{"eth_frames_rxd"},
-	{"eth_undersize_frames_rxd_good"},
-	{"eth_oversize_frames_rxd_good"},
-	{"eth_unicast_frames_rxd_ok"},
-	{"eth_multicast_frames_rxd_ok"},
-	{"eth_broadcast_frames_rxd_ok"},
-	{"eth_crc_error_frames_rxd"},
-	{"eth_runt_error_frames_rxd"},
-	{"eth_jabber_error_frames_rxd"},
-	{"eth_length_error_frames_rxd"},
-	{"eth_out_of_range_type_frames_rxd"},
-	{"eth_pause_frames_rxd"},
-	{"eth_vlan_frames_rxd"},
-	{"eth_watchdog_error_frames_rxd"},
-	{"eth_frames_rxd_64B"},
-	{"eth_frames_rxd_65_to_127B"},
-	{"eth_frames_rxd_128_to_255B"},
-	{"eth_frames_rxd_256_to_511B"},
-	{"eth_frames_rxd_512_to_1023B"},
-	{"eth_frames_rxd_1024_to_MAXB"},
-	{"eth_octets_rxd"},
-	{"eth_octets_rxd_ok"},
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
 
 static int nbl_get_xstats_cnt(void *priv, u16 *xstats_cnt)
@@ -106,6 +106,19 @@ static int nbl_get_xstats_cnt(void *priv, u16 *xstats_cnt)
 	return 0;
 }
 
+static int nbl_get_xstats_bits(void *priv, u8 *bits, u16 count)
+{
+	u16 i;
+
+	RTE_SET_USED(priv);
+	if (count > ARRAY_SIZE(nbl_stats_strings))
+		return -EINVAL;
+
+	for (i = 0; i < count; i++)
+		bits[i] = nbl_stats_strings[i].bits;
+	return 0;
+}
+
 static int nbl_get_xstats_names(void *priv,
 				struct rte_eth_xstat_name *xstats_names,
 				u16 need_xstats_cnt, u16 *xstats_cnt)
@@ -129,6 +142,7 @@ static int nbl_get_xstats_names(void *priv,
 
 static struct nbl_resource_ops nbl_res_ops = {
 	.get_hw_xstats_cnt = nbl_get_xstats_cnt,
+	.get_hw_xstats_bits = nbl_get_xstats_bits,
 	.get_hw_xstats_names = nbl_get_xstats_names,
 };
 
diff --git a/drivers/net/nbl/nbl_include/nbl_def_dispatch.h b/drivers/net/nbl/nbl_include/nbl_def_dispatch.h
index 45e7504a07..b888f18445 100644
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
index 604b6d05bd..fd33bff779 100644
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


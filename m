Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7368606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 03:52:13 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6F78C401C9;
	Mon, 28 Dec 2026 04:52:11 +0100 (CET)
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com
 [115.124.28.220])
 by mails.dpdk.org (Postfix) with ESMTPS id 2B2B7400E2
 for <dev@dpdk.org>; Mon, 28 Dec 2026 04:52:08 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.0743626|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_alarm|0.0609023-0.00102077-0.938077;
 FP=10545176515404543440|2|2|2|0|-1|-1|-1;
 HT=maildocker-contentspam033037033194; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kXPtIBV_1798429924; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kXPtIBV_1798429924 cluster:ay29) by smtp.aliyun-inc.com;
 Mon, 28 Dec 2026 11:52:04 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 1/1] net/nbl: add Draco hardware xstats
Date: Mon, 28 Dec 2026 11:52:00 +0800
Message-ID: <20261228035201.50021-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228035201.50021-1-dimon.zhao@nebula-matrix.com>
References: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
 <20261228035201.50021-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose Draco 64-bit Ethernet counters through the xstats API.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 doc/guides/rel_notes/release_27_03.rst |  3 +-
 drivers/net/nbl/nbl_dev/nbl_dev.c      | 15 +++++++--
 drivers/net/nbl/nbl_dev/nbl_dev.h      |  1 +
 drivers/net/nbl/nbl_hw/nbl_resource.c  | 46 ++++++++++++++++++++++++++
 4 files changed, 61 insertions(+), 4 deletions(-)

diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 39b44372eb..b641a67331 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -95,7 +95,8 @@ New Features
 
   Added support for Draco PFs in coexistence mode and for VFs in
   non-coexistence mode. Added hardware Rx VLAN stripping and Tx VLAN
-  insertion for PFs.
+  insertion for PFs. Added Draco hardware xstats for 64-bit Ethernet
+  counters.
 
 * **Added NXP DPAA offline (O/H) port support.**
 
diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 73ae69362a..f7fd72d8d3 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -4,6 +4,8 @@
 
 #include "nbl_dev.h"
 
+#define NBL_DRACO_PRIO_XSTATS_CNT 48
+
 static int nbl_dev_port_configure(struct nbl_adapter *adapter)
 {
 	adapter->state = NBL_ETHDEV_CONFIGURED;
@@ -641,12 +643,14 @@ static int nbl_dev_update_hw_xstats(struct nbl_dev_mgt *dev_mgt, struct rte_eth_
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
 	int i;
 	u16 count = *xstats_cnt;
+	u16 offset = net_dev->hw_xstats_data_offset;
 
 	disp_ops->get_private_stat_data(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
 					common->eth_id, net_dev->hw_xstats,
 					net_dev->hw_xstats_size);
 	for (i = 0; i < need_xstats_cnt; i++) {
-		xstats[count].value = net_dev->hw_xstats[i] - dev_mgt->net_dev->hw_xstats_offset[i];
+		xstats[count].value = net_dev->hw_xstats[i + offset] -
+				      net_dev->hw_xstats_offset[i + offset];
 		xstats[count].id = count;
 		count++;
 	}
@@ -901,7 +905,8 @@ static void nbl_dev_mailbox_interrupt_handler(void *cn_arg)
 	chan_ops->notify_interrupt(NBL_DEV_MGT_TO_CHAN_PRIV(dev_mgt));
 }
 
-static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
+static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt,
+				enum nbl_product_type product_type)
 {
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
 	const struct nbl_channel_ops *chan_ops = NBL_DEV_MGT_TO_CHAN_OPS(dev_mgt);
@@ -956,9 +961,13 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 	}
 
 	net_dev->hw_xstats_offset = NULL;
+	net_dev->hw_xstats_data_offset = product_type == NBL_DRACO_TYPE ?
+			NBL_DRACO_PRIO_XSTATS_CNT : 0;
 	if (!dev_mgt->common->is_vf)
 		disp_ops->get_hw_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &priv_cnt);
 	if (priv_cnt) {
+		if (net_dev->hw_xstats_data_offset)
+			priv_cnt += net_dev->hw_xstats_data_offset;
 		net_dev->hw_xstats_offset = rte_zmalloc("nbl_xstats_cnt",
 							priv_cnt * sizeof(u64), 0);
 		net_dev->hw_xstats_size = priv_cnt * sizeof(u64);
@@ -1013,7 +1022,7 @@ static int nbl_dev_snic_start(void *p)
 	int ret = 0;
 
 	dev_mgt->common = NBL_ADAPTER_TO_COMMON(adapter);
-	ret = nbl_dev_common_start(dev_mgt);
+	ret = nbl_dev_common_start(dev_mgt, adapter->caps.product_type);
 	if (ret)
 		return ret;
 
diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.h b/drivers/net/nbl/nbl_dev/nbl_dev.h
index d1c1ae6053..f20acbe8ac 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.h
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.h
@@ -51,6 +51,7 @@ struct nbl_dev_net_mgt {
 	u64 *hw_xstats;
 	u64 *hw_xstats_offset;
 	u32 hw_xstats_size;
+	u16 hw_xstats_data_offset;
 	u16 vsi_id;
 	u8 eth_mode;
 	u8 eth_id;
diff --git a/drivers/net/nbl/nbl_hw/nbl_resource.c b/drivers/net/nbl/nbl_hw/nbl_resource.c
index fad9b5221b..03aef0fb01 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.c
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.c
@@ -97,11 +97,57 @@ static const struct nbl_xstats_name nbl_leonis_xstats[] = {
 	{ .name = "eth_octets_rx_dropped" },
 };
 
+static const struct nbl_xstats_name nbl_draco_xstats[] = {
+	{ .name = "eth_frames_txd" },
+	{ .name = "eth_frames_txd_ok" },
+	{ .name = "eth_unicast_frames_txd" },
+	{ .name = "eth_multicast_frames_txd" },
+	{ .name = "eth_multicast_frames_txd_ok" },
+	{ .name = "eth_broadcast_frames_txd" },
+	{ .name = "eth_broadcast_frames_txd_ok" },
+	{ .name = "eth_underflow_error_frames_txd" },
+	{ .name = "eth_pause_frames_txd" },
+	{ .name = "eth_vlan_frames_txd" },
+	{ .name = "eth_frames_txd_64B" },
+	{ .name = "eth_frames_txd_65_to_127B" },
+	{ .name = "eth_frames_txd_128_to_255B" },
+	{ .name = "eth_frames_txd_256_to_511B" },
+	{ .name = "eth_frames_txd_512_to_1023B" },
+	{ .name = "eth_frames_txd_1024_to_MAXB" },
+	{ .name = "eth_octets_txd" },
+	{ .name = "eth_frames_rxd" },
+	{ .name = "eth_undersize_frames_rxd_good" },
+	{ .name = "eth_oversize_frames_rxd_good" },
+	{ .name = "eth_unicast_frames_rxd_ok" },
+	{ .name = "eth_multicast_frames_rxd_ok" },
+	{ .name = "eth_broadcast_frames_rxd_ok" },
+	{ .name = "eth_crc_error_frames_rxd" },
+	{ .name = "eth_runt_error_frames_rxd" },
+	{ .name = "eth_jabber_error_frames_rxd" },
+	{ .name = "eth_length_error_frames_rxd" },
+	{ .name = "eth_out_of_range_type_frames_rxd" },
+	{ .name = "eth_pause_frames_rxd" },
+	{ .name = "eth_vlan_frames_rxd" },
+	{ .name = "eth_watchdog_error_frames_rxd" },
+	{ .name = "eth_frames_rxd_64B" },
+	{ .name = "eth_frames_rxd_65_to_127B" },
+	{ .name = "eth_frames_rxd_128_to_255B" },
+	{ .name = "eth_frames_rxd_256_to_511B" },
+	{ .name = "eth_frames_rxd_512_to_1023B" },
+	{ .name = "eth_frames_rxd_1024_to_MAXB" },
+	{ .name = "eth_octets_rxd" },
+	{ .name = "eth_octets_rxd_ok" },
+};
+
 static const struct nbl_res_xstats_info nbl_res_xstats[NBL_PRODUCT_MAX] = {
 	[NBL_LEONIS_TYPE] = {
 		.table = nbl_leonis_xstats,
 		.count = ARRAY_SIZE(nbl_leonis_xstats),
 	},
+	[NBL_DRACO_TYPE] = {
+		.table = nbl_draco_xstats,
+		.count = ARRAY_SIZE(nbl_draco_xstats),
+	},
 };
 
 static int nbl_get_xstats_cnt(void *priv, u16 *xstats_cnt)
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A26606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 02:10:06 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C7C1401E0;
	Tue, 29 Dec 2026 03:09:58 +0100 (CET)
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com
 [115.124.28.75])
 by mails.dpdk.org (Postfix) with ESMTPS id E2374400FF
 for <dev@dpdk.org>; Tue, 29 Dec 2026 03:09:55 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07438307|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.05917-0.000699598-0.94013;
 FP=10540672915777140213|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033024159255; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kY7BOgA_1798510191; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kY7BOgA_1798510191 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 29 Dec 2026 10:09:52 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v3 1/1] net/nbl: add Draco hardware xstats
Date: Tue, 29 Dec 2026 10:09:16 +0800
Message-ID: <20261229020916.768389-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229020916.768389-1-dimon.zhao@nebula-matrix.com>
References: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
 <20261229020916.768389-1-dimon.zhao@nebula-matrix.com>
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

Draco GET_ETH_STATS replies start with 48 per-priority packet, byte and
drop counters. Their 32-bit packet/drop and 48-bit byte values are not
extended to 64-bit totals, so this patch skips them and exposes the
64-bit Ethernet counters that follow.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 doc/guides/rel_notes/release_27_03.rst |  3 +-
 drivers/net/nbl/nbl_dev/nbl_dev.c      | 14 +++++++-
 drivers/net/nbl/nbl_dev/nbl_dev.h      |  1 +
 drivers/net/nbl/nbl_hw/nbl_resource.c  | 46 ++++++++++++++++++++++++++
 4 files changed, 62 insertions(+), 2 deletions(-)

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
index 73ae69362a..e68e021a11 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -4,6 +4,13 @@
 
 #include "nbl_dev.h"
 
+/*
+ * Draco GET_ETH_STATS replies start with 48 per-priority Rx/Tx counters.
+ * Their 32-bit packet and 48-bit byte values are not extended to 64-bit
+ * totals, so only the 64-bit Ethernet counters that follow are reported.
+ */
+#define NBL_DRACO_PRIO_XSTATS_CNT 48
+
 static int nbl_dev_port_configure(struct nbl_adapter *adapter)
 {
 	adapter->state = NBL_ETHDEV_CONFIGURED;
@@ -641,12 +648,14 @@ static int nbl_dev_update_hw_xstats(struct nbl_dev_mgt *dev_mgt, struct rte_eth_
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
@@ -959,6 +968,7 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 	if (!dev_mgt->common->is_vf)
 		disp_ops->get_hw_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &priv_cnt);
 	if (priv_cnt) {
+		priv_cnt += net_dev->hw_xstats_data_offset;
 		net_dev->hw_xstats_offset = rte_zmalloc("nbl_xstats_cnt",
 							priv_cnt * sizeof(u64), 0);
 		net_dev->hw_xstats_size = priv_cnt * sizeof(u64);
@@ -1013,6 +1023,8 @@ static int nbl_dev_snic_start(void *p)
 	int ret = 0;
 
 	dev_mgt->common = NBL_ADAPTER_TO_COMMON(adapter);
+	dev_mgt->net_dev->hw_xstats_data_offset = adapter->caps.product_type == NBL_DRACO_TYPE ?
+			NBL_DRACO_PRIO_XSTATS_CNT : 0;
 	ret = nbl_dev_common_start(dev_mgt);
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
index fad9b5221b..772c27597a 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.c
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.c
@@ -97,11 +97,57 @@ static const struct nbl_xstats_name nbl_leonis_xstats[] = {
 	{ .name = "eth_octets_rx_dropped" },
 };
 
+static const struct nbl_xstats_name nbl_draco_xstats[] = {
+	{ .name = "eth_frames_tx" },
+	{ .name = "eth_frames_tx_ok" },
+	{ .name = "eth_unicast_frames_tx" },
+	{ .name = "eth_multicast_frames_tx" },
+	{ .name = "eth_multicast_frames_tx_ok" },
+	{ .name = "eth_broadcast_frames_tx" },
+	{ .name = "eth_broadcast_frames_tx_ok" },
+	{ .name = "eth_underflow_error_frames_tx" },
+	{ .name = "eth_pause_frames_tx" },
+	{ .name = "eth_vlan_frames_tx" },
+	{ .name = "eth_frames_tx_64B" },
+	{ .name = "eth_frames_tx_65_to_127B" },
+	{ .name = "eth_frames_tx_128_to_255B" },
+	{ .name = "eth_frames_tx_256_to_511B" },
+	{ .name = "eth_frames_tx_512_to_1023B" },
+	{ .name = "eth_frames_tx_1024_to_MAXB" },
+	{ .name = "eth_octets_tx" },
+	{ .name = "eth_frames_rx" },
+	{ .name = "eth_undersize_frames_rx_good" },
+	{ .name = "eth_oversize_frames_rx_good" },
+	{ .name = "eth_unicast_frames_rx_ok" },
+	{ .name = "eth_multicast_frames_rx_ok" },
+	{ .name = "eth_broadcast_frames_rx_ok" },
+	{ .name = "eth_crc_error_frames_rx" },
+	{ .name = "eth_runt_error_frames_rx" },
+	{ .name = "eth_jabber_error_frames_rx" },
+	{ .name = "eth_length_error_frames_rx" },
+	{ .name = "eth_out_of_range_type_frames_rx" },
+	{ .name = "eth_pause_frames_rx" },
+	{ .name = "eth_vlan_frames_rx" },
+	{ .name = "eth_watchdog_error_frames_rx" },
+	{ .name = "eth_frames_rx_64B" },
+	{ .name = "eth_frames_rx_65_to_127B" },
+	{ .name = "eth_frames_rx_128_to_255B" },
+	{ .name = "eth_frames_rx_256_to_511B" },
+	{ .name = "eth_frames_rx_512_to_1023B" },
+	{ .name = "eth_frames_rx_1024_to_MAXB" },
+	{ .name = "eth_octets_rx" },
+	{ .name = "eth_octets_rx_ok" },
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5E3606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 03:04:30 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1CC9940239;
	Wed, 23 Dec 2026 04:04:14 +0100 (CET)
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com
 [115.124.28.147])
 by mails.dpdk.org (Postfix) with ESMTPS id 1A8FC40221
 for <dev@dpdk.org>; Wed, 23 Dec 2026 04:04:10 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00772038-0.00286691-0.989413;
 FP=14003650775351953060|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037033194; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUACape_1797995047; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUACape_1797995047 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 11:04:08 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v7 05/12] net/nbl: share resource layer with draco
Date: Wed, 23 Dec 2026 11:03:48 +0800
Message-ID: <20261223030356.1763796-6-dimon.zhao@nebula-matrix.com>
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

Use common resource initialization, cleanup and Tx/Rx operations for
Leonis and Draco. Set up each adapter's resource operations during
initialization.

Select the hardware statistics table by product and keep each table
in kernel response order. Use the optional BDF capture operation to
identify the managing PF on Draco.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/meson.build                   |   1 -
 drivers/net/nbl/nbl_core.c                    |   7 +-
 drivers/net/nbl/nbl_dispatch.c                |   2 +-
 drivers/net/nbl/nbl_dispatch.h                |   3 +-
 .../nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c | 254 ---------------
 .../nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h |  10 -
 drivers/net/nbl/nbl_hw/nbl_resource.c         | 301 ++++++++++++++++++
 drivers/net/nbl/nbl_hw/nbl_resource.h         |   7 +-
 .../net/nbl/nbl_include/nbl_def_resource.h    |   8 +-
 drivers/net/nbl/nbl_include/nbl_include.h     |   1 +
 10 files changed, 317 insertions(+), 277 deletions(-)
 delete mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
 delete mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h

diff --git a/drivers/net/nbl/meson.build b/drivers/net/nbl/meson.build
index afcc6271b5..ed3c8bcbf8 100644
--- a/drivers/net/nbl/meson.build
+++ b/drivers/net/nbl/meson.build
@@ -22,5 +22,4 @@ sources = files(
         'nbl_hw/nbl_resource.c',
         'nbl_hw/nbl_txrx.c',
         'nbl_hw/nbl_hw_snic.c',
-        'nbl_hw/nbl_hw_leonis/nbl_res_leonis.c',
 )
diff --git a/drivers/net/nbl/nbl_core.c b/drivers/net/nbl/nbl_core.c
index 9a6faf084e..4bd89bad83 100644
--- a/drivers/net/nbl/nbl_core.c
+++ b/drivers/net/nbl/nbl_core.c
@@ -8,14 +8,16 @@ const struct nbl_product_core_ops nbl_product_core_ops[NBL_PRODUCT_MAX] = {
 	[NBL_LEONIS_TYPE] = {
 		.hw_init	= nbl_hw_init_snic,
 		.hw_remove	= nbl_hw_remove_snic,
-		.res_init	= nbl_res_init_leonis,
-		.res_remove	= nbl_res_remove_leonis,
+		.res_init	= nbl_res_init,
+		.res_remove	= nbl_res_remove,
 		.chan_init	= nbl_chan_init,
 		.chan_remove	= nbl_chan_remove,
 	},
 	[NBL_DRACO_TYPE] = {
 		.hw_init	= nbl_hw_init_snic,
 		.hw_remove	= nbl_hw_remove_snic,
+		.res_init	= nbl_res_init,
+		.res_remove	= nbl_res_remove,
 		.chan_init	= nbl_chan_init,
 		.chan_remove	= nbl_chan_remove,
 	},
@@ -49,6 +51,7 @@ int nbl_core_init(struct nbl_adapter *adapter, struct rte_eth_dev *eth_dev)
 	adapter->pci_dev = pci_dev;
 	common->eth_dev = eth_dev;
 	nbl_init_func_caps(pci_dev, &adapter->caps);
+	common->mgt_pf = 0;
 
 	common->is_vf = (pci_dev->id.device_id == NBL_DEVICE_ID_M18100_VF ||
 			 pci_dev->id.device_id == NBL_DEVICE_ID_M18305_VF);
diff --git a/drivers/net/nbl/nbl_dispatch.c b/drivers/net/nbl/nbl_dispatch.c
index f4f1ee4842..ac70146170 100644
--- a/drivers/net/nbl/nbl_dispatch.c
+++ b/drivers/net/nbl/nbl_dispatch.c
@@ -1430,7 +1430,7 @@ static int nbl_disp_leonis_uninit(void *p)
 }
 
 static struct nbl_product_dispatch_ops nbl_product_dispatch_ops[NBL_PRODUCT_MAX] = {
-	{
+	[NBL_LEONIS_TYPE] = {
 		.dispatch_init		= nbl_disp_leonis_init,
 		.dispatch_uninit	= nbl_disp_leonis_uninit,
 	},
diff --git a/drivers/net/nbl/nbl_dispatch.h b/drivers/net/nbl/nbl_dispatch.h
index d1572769fe..ee73ab25b2 100644
--- a/drivers/net/nbl/nbl_dispatch.h
+++ b/drivers/net/nbl/nbl_dispatch.h
@@ -8,7 +8,8 @@
 #include "nbl_ethdev.h"
 
 #define NBL_DISP_MGT_TO_RES_OPS_TBL(disp_mgt)	((disp_mgt)->res_ops_tbl)
-#define NBL_DISP_MGT_TO_RES_OPS(disp_mgt)	(NBL_DISP_MGT_TO_RES_OPS_TBL(disp_mgt)->ops)
+#define NBL_DISP_MGT_TO_RES_OPS(disp_mgt)	\
+	NBL_RES_OPS_TBL_TO_OPS(NBL_DISP_MGT_TO_RES_OPS_TBL(disp_mgt))
 #define NBL_DISP_MGT_TO_RES_PRIV(disp_mgt)	(NBL_DISP_MGT_TO_RES_OPS_TBL(disp_mgt)->priv)
 #define NBL_DISP_MGT_TO_CHAN_OPS_TBL(disp_mgt)	((disp_mgt)->chan_ops_tbl)
 #define NBL_DISP_MGT_TO_CHAN_OPS(disp_mgt)	(NBL_DISP_MGT_TO_CHAN_OPS_TBL(disp_mgt)->ops)
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
deleted file mode 100644
index 6f0694392f..0000000000
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
+++ /dev/null
@@ -1,254 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2025 Nebulamatrix Technology Co., Ltd.
- */
-
-#include "nbl_res_leonis.h"
-
-/* store statistics names */
-struct nbl_xstats_name {
-	char name[RTE_ETH_XSTATS_NAME_SIZE];
-};
-
-static const struct nbl_xstats_name nbl_stats_strings[] = {
-	{"eth_frames_tx"},
-	{"eth_frames_tx_ok"},
-	{"eth_frames_tx_badfcs"},
-	{"eth_unicast_frames_tx_ok"},
-	{"eth_multicast_frames_tx_ok"},
-	{"eth_broadcast_frames_tx_ok"},
-	{"eth_macctrl_frames_tx_ok"},
-	{"eth_fragment_frames_tx"},
-	{"eth_fragment_frames_tx_ok"},
-	{"eth_pause_frames_tx"},
-	{"eth_pause_macctrl_frames_tx"},
-	{"eth_pfc_frames_tx"},
-	{"eth_pfc_frames_tx_prio0"},
-	{"eth_pfc_frames_tx_prio1"},
-	{"eth_pfc_frames_tx_prio2"},
-	{"eth_pfc_frames_tx_prio3"},
-	{"eth_pfc_frames_tx_prio4"},
-	{"eth_pfc_frames_tx_prio5"},
-	{"eth_pfc_frames_tx_prio6"},
-	{"eth_pfc_frames_tx_prio7"},
-	{"eth_verify_frames_tx"},
-	{"eth_respond_frames_tx"},
-	{"eth_frames_tx_64B"},
-	{"eth_frames_tx_65_to_127B"},
-	{"eth_frames_tx_128_to_255B"},
-	{"eth_frames_tx_256_to_511B"},
-	{"eth_frames_tx_512_to_1023B"},
-	{"eth_frames_tx_1024_to_1535B"},
-	{"eth_frames_tx_1536_to_2047B"},
-	{"eth_frames_tx_2048_to_MAXB"},
-	{"eth_undersize_frames_tx_goodfcs"},
-	{"eth_oversize_frames_tx_goodfcs"},
-	{"eth_undersize_frames_tx_badfcs"},
-	{"eth_oversize_frames_tx_badfcs"},
-	{"eth_octets_tx"},
-	{"eth_octets_tx_ok"},
-	{"eth_octets_tx_badfcs"},
-	{"eth_frames_rx"},
-	{"eth_frames_rx_ok"},
-	{"eth_frames_rx_badfcs"},
-	{"eth_undersize_frames_rx_goodfcs"},
-	{"eth_undersize_frames_rx_badfcs"},
-	{"eth_oversize_frames_rx_goodfcs"},
-	{"eth_oversize_frames_rx_badfcs"},
-	{"eth_frames_rx_misc_error"},
-	{"eth_frames_rx_misc_dropped"},
-	{"eth_unicast_frames_rx_ok"},
-	{"eth_multicast_frames_rx_ok"},
-	{"eth_broadcast_frames_rx_ok"},
-	{"eth_pause_frames_rx"},
-	{"eth_pfc_frames_rx"},
-	{"eth_pfc_frames_rx_prio0"},
-	{"eth_pfc_frames_rx_prio1"},
-	{"eth_pfc_frames_rx_prio2"},
-	{"eth_pfc_frames_rx_prio3"},
-	{"eth_pfc_frames_rx_prio4"},
-	{"eth_pfc_frames_rx_prio5"},
-	{"eth_pfc_frames_rx_prio6"},
-	{"eth_pfc_frames_rx_prio7"},
-	{"eth_macctrl_frames_rx"},
-	{"eth_verify_frames_rx_ok"},
-	{"eth_respond_frames_rx_ok"},
-	{"eth_fragment_frames_rx_ok"},
-	{"eth_fragment_rx_smdc_nocontext"},
-	{"eth_fragment_rx_smds_seq_error"},
-	{"eth_fragment_rx_smdc_seq_error"},
-	{"eth_fragment_rx_frag_cnt_error"},
-	{"eth_frames_assembled_ok"},
-	{"eth_frames_assembled_error"},
-	{"eth_frames_rx_64B"},
-	{"eth_frames_rx_65_to_127B"},
-	{"eth_frames_rx_128_to_255B"},
-	{"eth_frames_rx_256_to_511B"},
-	{"eth_frames_rx_512_to_1023B"},
-	{"eth_frames_rx_1024_to_1535B"},
-	{"eth_frames_rx_1536_to_2047B"},
-	{"eth_frames_rx_2048_to_MAXB"},
-	{"eth_octets_rx"},
-	{"eth_octets_rx_ok"},
-	{"eth_octets_rx_badfcs"},
-	{"eth_octets_rx_dropped"},
-};
-
-static int nbl_get_xstats_cnt(__rte_unused void *priv, u16 *xstats_cnt)
-{
-	*xstats_cnt = ARRAY_SIZE(nbl_stats_strings);
-	return 0;
-}
-
-static int nbl_get_xstats_names(__rte_unused void *priv,
-				struct rte_eth_xstat_name *xstats_names,
-				u16 need_xstats_cnt, u16 *xstats_cnt)
-{
-	u32 i = 0;
-	u16 count = *xstats_cnt;
-
-	for (i = 0; i < need_xstats_cnt; i++) {
-		strlcpy(xstats_names[count].name, nbl_stats_strings[i].name,
-			sizeof(nbl_stats_strings[count].name));
-		count++;
-	}
-	*xstats_cnt = count;
-	return 0;
-}
-
-static struct nbl_resource_ops nbl_res_ops = {
-	.get_hw_xstats_cnt = nbl_get_xstats_cnt,
-	.get_hw_xstats_names = nbl_get_xstats_names,
-};
-
-static bool is_ops_inited;
-
-static void nbl_res_remove_ops(struct nbl_resource_ops_tbl **res_ops_tbl)
-{
-	free(*res_ops_tbl);
-	*res_ops_tbl = NULL;
-}
-
-static int nbl_res_setup_ops(struct nbl_resource_ops_tbl **res_ops_tbl,
-			     struct nbl_resource_mgt_leonis *res_mgt_leonis)
-{
-	int ret = 0;
-
-	*res_ops_tbl = calloc(1, sizeof(struct nbl_resource_ops_tbl));
-	if (!*res_ops_tbl)
-		return -ENOMEM;
-
-	if (!is_ops_inited) {
-		ret = nbl_txrx_setup_ops(&nbl_res_ops);
-		if (ret)
-			goto set_ops_failed;
-
-		is_ops_inited = true;
-	}
-
-	NBL_RES_OPS_TBL_TO_OPS(*res_ops_tbl) = &nbl_res_ops;
-	NBL_RES_OPS_TBL_TO_PRIV(*res_ops_tbl) = res_mgt_leonis;
-
-	return ret;
-
-set_ops_failed:
-	free(*res_ops_tbl);
-	*res_ops_tbl = NULL;
-	return ret;
-}
-
-static void nbl_res_stop(struct nbl_resource_mgt_leonis *res_mgt_leonis)
-{
-	struct nbl_resource_mgt *res_mgt = &res_mgt_leonis->res_mgt;
-	nbl_txrx_mgt_stop(res_mgt);
-}
-
-static int nbl_res_start(struct nbl_resource_mgt_leonis *res_mgt_leonis)
-{
-	struct nbl_resource_mgt *res_mgt = &res_mgt_leonis->res_mgt;
-	int ret;
-
-	res_mgt->res_info.base_qid = 0;
-
-	ret = nbl_txrx_mgt_start(res_mgt);
-	if (ret)
-		goto txrx_failed;
-
-	return 0;
-
-txrx_failed:
-	return ret;
-}
-
-static void
-nbl_res_remove_res_mgt(struct nbl_resource_mgt_leonis **res_mgt_leonis)
-{
-	rte_free(*res_mgt_leonis);
-	*res_mgt_leonis = NULL;
-}
-
-static int
-nbl_res_setup_res_mgt(struct nbl_resource_mgt_leonis **res_mgt_leonis)
-{
-	*res_mgt_leonis = rte_zmalloc("nbl_res_mgt",
-				      sizeof(struct nbl_resource_mgt_leonis),
-				      0);
-	if (!*res_mgt_leonis)
-		return -ENOMEM;
-
-	return 0;
-}
-
-int nbl_res_init_leonis(void *p, struct rte_eth_dev *eth_dev)
-{
-	struct nbl_resource_mgt_leonis **res_mgt_leonis;
-	struct nbl_resource_ops_tbl **res_ops_tbl;
-	struct nbl_hw_ops_tbl *hw_ops_tbl;
-	struct nbl_channel_ops_tbl *chan_ops_tbl;
-	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
-	int ret = 0;
-
-	res_mgt_leonis = (struct nbl_resource_mgt_leonis **)&NBL_ADAPTER_TO_RES_MGT(adapter);
-	res_ops_tbl = &NBL_ADAPTER_TO_RES_OPS_TBL(adapter);
-	hw_ops_tbl = NBL_ADAPTER_TO_HW_OPS_TBL(adapter);
-	chan_ops_tbl = NBL_ADAPTER_TO_CHAN_OPS_TBL(adapter);
-
-	ret = nbl_res_setup_res_mgt(res_mgt_leonis);
-	if (ret)
-		goto setup_mgt_fail;
-
-	NBL_RES_MGT_TO_CHAN_OPS_TBL(&(*res_mgt_leonis)->res_mgt) = chan_ops_tbl;
-	NBL_RES_MGT_TO_HW_OPS_TBL(&(*res_mgt_leonis)->res_mgt) = hw_ops_tbl;
-	NBL_RES_MGT_TO_ETH_DEV(&(*res_mgt_leonis)->res_mgt) = eth_dev;
-	NBL_RES_MGT_TO_COMMON(&(*res_mgt_leonis)->res_mgt) = &adapter->common;
-
-	ret = nbl_res_start(*res_mgt_leonis);
-	if (ret)
-		goto start_fail;
-
-	ret = nbl_res_setup_ops(res_ops_tbl, *res_mgt_leonis);
-	if (ret)
-		goto setup_ops_fail;
-
-	return 0;
-
-setup_ops_fail:
-	nbl_res_stop(*res_mgt_leonis);
-start_fail:
-	nbl_res_remove_res_mgt(res_mgt_leonis);
-setup_mgt_fail:
-	return ret;
-}
-
-void nbl_res_remove_leonis(void *p)
-{
-	struct nbl_resource_mgt_leonis **res_mgt_leonis;
-	struct nbl_resource_ops_tbl **res_ops_tbl;
-	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
-
-	res_mgt_leonis = (struct nbl_resource_mgt_leonis **)&NBL_ADAPTER_TO_RES_MGT(adapter);
-	res_ops_tbl = &NBL_ADAPTER_TO_RES_OPS_TBL(adapter);
-
-	nbl_res_remove_ops(res_ops_tbl);
-	nbl_res_stop(*res_mgt_leonis);
-	nbl_res_remove_res_mgt(res_mgt_leonis);
-}
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h
deleted file mode 100644
index d14f868d55..0000000000
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h
+++ /dev/null
@@ -1,10 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2025 Nebulamatrix Technology Co., Ltd.
- */
-
-#ifndef _NBL_RES_LEONIS_H_
-#define _NBL_RES_LEONIS_H_
-
-#include "nbl_resource.h"
-
-#endif
diff --git a/drivers/net/nbl/nbl_hw/nbl_resource.c b/drivers/net/nbl/nbl_hw/nbl_resource.c
index 47baaa2a91..a9898e0451 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.c
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.c
@@ -3,3 +3,304 @@
  */
 
 #include "nbl_resource.h"
+
+struct nbl_xstats_name {
+	char name[RTE_ETH_XSTATS_NAME_SIZE];
+};
+
+struct nbl_res_xstats_info {
+	const struct nbl_xstats_name *table;
+	u16 count;
+};
+
+static const struct nbl_xstats_name nbl_leonis_xstats[] = {
+	{ .name = "eth_frames_tx" },
+	{ .name = "eth_frames_tx_ok" },
+	{ .name = "eth_frames_tx_badfcs" },
+	{ .name = "eth_unicast_frames_tx_ok" },
+	{ .name = "eth_multicast_frames_tx_ok" },
+	{ .name = "eth_broadcast_frames_tx_ok" },
+	{ .name = "eth_macctrl_frames_tx_ok" },
+	{ .name = "eth_fragment_frames_tx" },
+	{ .name = "eth_fragment_frames_tx_ok" },
+	{ .name = "eth_pause_frames_tx" },
+	{ .name = "eth_pause_macctrl_frames_tx" },
+	{ .name = "eth_pfc_frames_tx" },
+	{ .name = "eth_pfc_frames_tx_prio0" },
+	{ .name = "eth_pfc_frames_tx_prio1" },
+	{ .name = "eth_pfc_frames_tx_prio2" },
+	{ .name = "eth_pfc_frames_tx_prio3" },
+	{ .name = "eth_pfc_frames_tx_prio4" },
+	{ .name = "eth_pfc_frames_tx_prio5" },
+	{ .name = "eth_pfc_frames_tx_prio6" },
+	{ .name = "eth_pfc_frames_tx_prio7" },
+	{ .name = "eth_verify_frames_tx" },
+	{ .name = "eth_respond_frames_tx" },
+	{ .name = "eth_frames_tx_64B" },
+	{ .name = "eth_frames_tx_65_to_127B" },
+	{ .name = "eth_frames_tx_128_to_255B" },
+	{ .name = "eth_frames_tx_256_to_511B" },
+	{ .name = "eth_frames_tx_512_to_1023B" },
+	{ .name = "eth_frames_tx_1024_to_1535B" },
+	{ .name = "eth_frames_tx_1536_to_2047B" },
+	{ .name = "eth_frames_tx_2048_to_MAXB" },
+	{ .name = "eth_undersize_frames_tx_goodfcs" },
+	{ .name = "eth_oversize_frames_tx_goodfcs" },
+	{ .name = "eth_undersize_frames_tx_badfcs" },
+	{ .name = "eth_oversize_frames_tx_badfcs" },
+	{ .name = "eth_octets_tx" },
+	{ .name = "eth_octets_tx_ok" },
+	{ .name = "eth_octets_tx_badfcs" },
+	{ .name = "eth_frames_rx" },
+	{ .name = "eth_frames_rx_ok" },
+	{ .name = "eth_frames_rx_badfcs" },
+	{ .name = "eth_undersize_frames_rx_goodfcs" },
+	{ .name = "eth_undersize_frames_rx_badfcs" },
+	{ .name = "eth_oversize_frames_rx_goodfcs" },
+	{ .name = "eth_oversize_frames_rx_badfcs" },
+	{ .name = "eth_frames_rx_misc_error" },
+	{ .name = "eth_frames_rx_misc_dropped" },
+	{ .name = "eth_unicast_frames_rx_ok" },
+	{ .name = "eth_multicast_frames_rx_ok" },
+	{ .name = "eth_broadcast_frames_rx_ok" },
+	{ .name = "eth_pause_frames_rx" },
+	{ .name = "eth_pfc_frames_rx" },
+	{ .name = "eth_pfc_frames_rx_prio0" },
+	{ .name = "eth_pfc_frames_rx_prio1" },
+	{ .name = "eth_pfc_frames_rx_prio2" },
+	{ .name = "eth_pfc_frames_rx_prio3" },
+	{ .name = "eth_pfc_frames_rx_prio4" },
+	{ .name = "eth_pfc_frames_rx_prio5" },
+	{ .name = "eth_pfc_frames_rx_prio6" },
+	{ .name = "eth_pfc_frames_rx_prio7" },
+	{ .name = "eth_macctrl_frames_rx" },
+	{ .name = "eth_verify_frames_rx_ok" },
+	{ .name = "eth_respond_frames_rx_ok" },
+	{ .name = "eth_fragment_frames_rx_ok" },
+	{ .name = "eth_fragment_rx_smdc_nocontext" },
+	{ .name = "eth_fragment_rx_smds_seq_error" },
+	{ .name = "eth_fragment_rx_smdc_seq_error" },
+	{ .name = "eth_fragment_rx_frag_cnt_error" },
+	{ .name = "eth_frames_assembled_ok" },
+	{ .name = "eth_frames_assembled_error" },
+	{ .name = "eth_frames_rx_64B" },
+	{ .name = "eth_frames_rx_65_to_127B" },
+	{ .name = "eth_frames_rx_128_to_255B" },
+	{ .name = "eth_frames_rx_256_to_511B" },
+	{ .name = "eth_frames_rx_512_to_1023B" },
+	{ .name = "eth_frames_rx_1024_to_1535B" },
+	{ .name = "eth_frames_rx_1536_to_2047B" },
+	{ .name = "eth_frames_rx_2048_to_MAXB" },
+	{ .name = "eth_octets_rx" },
+	{ .name = "eth_octets_rx_ok" },
+	{ .name = "eth_octets_rx_badfcs" },
+	{ .name = "eth_octets_rx_dropped" },
+};
+
+static const struct nbl_xstats_name nbl_draco_xstats[] = {
+	{ .name = "eth_rx_prio0_packets" },
+	{ .name = "eth_rx_prio0_bytes" },
+	{ .name = "eth_rx_prio0_drop_packets" },
+	{ .name = "eth_tx_prio0_packets" },
+	{ .name = "eth_tx_prio0_bytes" },
+	{ .name = "eth_tx_prio0_drop_packets" },
+	{ .name = "eth_rx_prio1_packets" },
+	{ .name = "eth_rx_prio1_bytes" },
+	{ .name = "eth_rx_prio1_drop_packets" },
+	{ .name = "eth_tx_prio1_packets" },
+	{ .name = "eth_tx_prio1_bytes" },
+	{ .name = "eth_tx_prio1_drop_packets" },
+	{ .name = "eth_rx_prio2_packets" },
+	{ .name = "eth_rx_prio2_bytes" },
+	{ .name = "eth_rx_prio2_drop_packets" },
+	{ .name = "eth_tx_prio2_packets" },
+	{ .name = "eth_tx_prio2_bytes" },
+	{ .name = "eth_tx_prio2_drop_packets" },
+	{ .name = "eth_rx_prio3_packets" },
+	{ .name = "eth_rx_prio3_bytes" },
+	{ .name = "eth_rx_prio3_drop_packets" },
+	{ .name = "eth_tx_prio3_packets" },
+	{ .name = "eth_tx_prio3_bytes" },
+	{ .name = "eth_tx_prio3_drop_packets" },
+	{ .name = "eth_rx_prio4_packets" },
+	{ .name = "eth_rx_prio4_bytes" },
+	{ .name = "eth_rx_prio4_drop_packets" },
+	{ .name = "eth_tx_prio4_packets" },
+	{ .name = "eth_tx_prio4_bytes" },
+	{ .name = "eth_tx_prio4_drop_packets" },
+	{ .name = "eth_rx_prio5_packets" },
+	{ .name = "eth_rx_prio5_bytes" },
+	{ .name = "eth_rx_prio5_drop_packets" },
+	{ .name = "eth_tx_prio5_packets" },
+	{ .name = "eth_tx_prio5_bytes" },
+	{ .name = "eth_tx_prio5_drop_packets" },
+	{ .name = "eth_rx_prio6_packets" },
+	{ .name = "eth_rx_prio6_bytes" },
+	{ .name = "eth_rx_prio6_drop_packets" },
+	{ .name = "eth_tx_prio6_packets" },
+	{ .name = "eth_tx_prio6_bytes" },
+	{ .name = "eth_tx_prio6_drop_packets" },
+	{ .name = "eth_rx_prio7_packets" },
+	{ .name = "eth_rx_prio7_bytes" },
+	{ .name = "eth_rx_prio7_drop_packets" },
+	{ .name = "eth_tx_prio7_packets" },
+	{ .name = "eth_tx_prio7_bytes" },
+	{ .name = "eth_tx_prio7_drop_packets" },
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
+static const struct nbl_res_xstats_info nbl_res_xstats[NBL_PRODUCT_MAX] = {
+	[NBL_LEONIS_TYPE] = {
+		.table = nbl_leonis_xstats,
+		.count = ARRAY_SIZE(nbl_leonis_xstats),
+	},
+	[NBL_DRACO_TYPE] = {
+		.table = nbl_draco_xstats,
+		.count = ARRAY_SIZE(nbl_draco_xstats),
+	},
+};
+
+static int nbl_get_xstats_cnt(void *priv, u16 *xstats_cnt)
+{
+	const struct nbl_resource_mgt *res_mgt = priv;
+
+	*xstats_cnt = res_mgt->xstats->count;
+	return 0;
+}
+
+static int nbl_get_xstats_names(void *priv, struct rte_eth_xstat_name *xstats_names,
+			       u16 need_xstats_cnt, u16 *xstats_cnt)
+{
+	const struct nbl_resource_mgt *res_mgt = priv;
+	u16 count = *xstats_cnt;
+	u16 i;
+
+	if (need_xstats_cnt > res_mgt->xstats->count)
+		return -EINVAL;
+
+	for (i = 0; i < need_xstats_cnt; i++, count++)
+		strlcpy(xstats_names[count].name, res_mgt->xstats->table[i].name,
+			sizeof(xstats_names[count].name));
+	*xstats_cnt = count;
+	return 0;
+}
+
+static struct nbl_resource_ops nbl_res_ops = {
+	.get_hw_xstats_cnt = nbl_get_xstats_cnt,
+	.get_hw_xstats_names = nbl_get_xstats_names,
+};
+
+static int nbl_res_start(struct nbl_resource_mgt *res_mgt)
+{
+	const struct nbl_hw_ops *hw_ops = NBL_RES_MGT_TO_HW_OPS(res_mgt);
+	struct nbl_common_info *common = NBL_RES_MGT_TO_COMMON(res_mgt);
+	u16 mgt_pf;
+	int ret;
+
+	if (hw_ops->capture_bdf) {
+		ret = hw_ops->capture_bdf(NBL_RES_MGT_TO_HW_PRIV(res_mgt), &mgt_pf);
+		if (ret)
+			return ret;
+		common->mgt_pf = mgt_pf;
+	}
+
+	return nbl_txrx_mgt_start(res_mgt);
+}
+
+int nbl_res_init(void *p, struct rte_eth_dev *eth_dev)
+{
+	struct nbl_adapter *adapter = p;
+	struct nbl_resource_mgt *res_mgt;
+	struct nbl_resource_ops_tbl *res_ops_tbl;
+	struct nbl_resource_ops *res_ops;
+	int ret;
+
+	res_mgt = rte_zmalloc("nbl_res_mgt", sizeof(*res_mgt), 0);
+	if (!res_mgt)
+		return -ENOMEM;
+
+	res_mgt->eth_dev = eth_dev;
+	res_mgt->common = NBL_ADAPTER_TO_COMMON(adapter);
+	res_mgt->chan_ops_tbl = NBL_ADAPTER_TO_CHAN_OPS_TBL(adapter);
+	res_mgt->hw_ops_tbl = NBL_ADAPTER_TO_HW_OPS_TBL(adapter);
+	res_mgt->xstats = &nbl_res_xstats[adapter->caps.product_type];
+
+	ret = nbl_res_start(res_mgt);
+	if (ret)
+		goto free_res_mgt;
+
+	res_ops_tbl = calloc(1, sizeof(*res_ops_tbl));
+	if (!res_ops_tbl) {
+		ret = -ENOMEM;
+		goto stop_txrx;
+	}
+
+	res_ops = NBL_RES_OPS_TBL_TO_OPS(res_ops_tbl);
+	*res_ops = nbl_res_ops;
+	ret = nbl_txrx_setup_ops(res_ops);
+	if (ret)
+		goto free_res_ops_tbl;
+
+	NBL_RES_OPS_TBL_TO_PRIV(res_ops_tbl) = res_mgt;
+	NBL_ADAPTER_TO_RES_MGT(adapter) = res_mgt;
+	NBL_ADAPTER_TO_RES_OPS_TBL(adapter) = res_ops_tbl;
+	return 0;
+
+free_res_ops_tbl:
+	free(res_ops_tbl);
+stop_txrx:
+	nbl_txrx_mgt_stop(res_mgt);
+free_res_mgt:
+	rte_free(res_mgt);
+	return ret;
+}
+
+void nbl_res_remove(void *p)
+{
+	struct nbl_adapter *adapter = p;
+	struct nbl_resource_mgt *res_mgt = NBL_ADAPTER_TO_RES_MGT(adapter);
+
+	free(NBL_ADAPTER_TO_RES_OPS_TBL(adapter));
+	NBL_ADAPTER_TO_RES_OPS_TBL(adapter) = NULL;
+	nbl_txrx_mgt_stop(res_mgt);
+	rte_free(res_mgt);
+	NBL_ADAPTER_TO_RES_MGT(adapter) = NULL;
+}
diff --git a/drivers/net/nbl/nbl_hw/nbl_resource.h b/drivers/net/nbl/nbl_hw/nbl_resource.h
index f2182ba6bc..b29d5d1036 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.h
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.h
@@ -227,6 +227,8 @@ struct nbl_res_info {
 	u16 *pf_qid_to_lcore_id;
 };
 
+struct nbl_res_xstats_info;
+
 struct nbl_resource_mgt {
 	struct rte_eth_dev *eth_dev;
 	struct nbl_channel_ops_tbl *chan_ops_tbl;
@@ -234,10 +236,7 @@ struct nbl_resource_mgt {
 	struct nbl_txrx_mgt *txrx_mgt;
 	struct nbl_common_info *common;
 	struct nbl_res_info res_info;
-};
-
-struct nbl_resource_mgt_leonis {
-	struct nbl_resource_mgt res_mgt;
+	const struct nbl_res_xstats_info *xstats;
 };
 
 int nbl_txrx_mgt_start(struct nbl_resource_mgt *res_mgt);
diff --git a/drivers/net/nbl/nbl_include/nbl_def_resource.h b/drivers/net/nbl/nbl_include/nbl_def_resource.h
index a803c59dc0..4b1ddfa237 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_resource.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_resource.h
@@ -8,7 +8,7 @@
 #include "nbl_include.h"
 #include "rte_ethdev_core.h"
 
-#define NBL_RES_OPS_TBL_TO_OPS(res_ops_tbl)		((res_ops_tbl)->ops)
+#define NBL_RES_OPS_TBL_TO_OPS(res_ops_tbl)		(&(res_ops_tbl)->ops)
 #define NBL_RES_OPS_TBL_TO_PRIV(res_ops_tbl)		((res_ops_tbl)->priv)
 
 struct nbl_resource_pt_ops {
@@ -89,11 +89,11 @@ struct nbl_resource_ops {
 };
 
 struct nbl_resource_ops_tbl {
-	struct nbl_resource_ops *ops;
+	struct nbl_resource_ops ops;
 	void *priv;
 };
 
-int nbl_res_init_leonis(void *p, struct rte_eth_dev *eth_dev);
-void nbl_res_remove_leonis(void *p);
+int nbl_res_init(void *p, struct rte_eth_dev *eth_dev);
+void nbl_res_remove(void *p);
 
 #endif
diff --git a/drivers/net/nbl/nbl_include/nbl_include.h b/drivers/net/nbl/nbl_include/nbl_include.h
index 5a4b3210a5..fbf200a559 100644
--- a/drivers/net/nbl/nbl_include/nbl_include.h
+++ b/drivers/net/nbl/nbl_include/nbl_include.h
@@ -141,6 +141,7 @@ struct nbl_common_info {
 	int nl_socket_route;
 	int dma_limit_msb;
 	u8 eth_id;
+	u8 mgt_pf;
 	/* isolate 1 means kernel network, 0 means user network */
 	u8 isolate:1;
 	/* curr_network 0 means kernel network, 1 means user network */
-- 
2.53.0


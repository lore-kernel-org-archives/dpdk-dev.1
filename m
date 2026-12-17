Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9426A606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:16:12 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C8BF7402E1;
	Thu, 17 Dec 2026 09:15:49 +0100 (CET)
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com
 [115.124.28.149])
 by mails.dpdk.org (Postfix) with ESMTPS id 057BC402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:15:44 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07438061|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.0612154-0.00298112-0.935804;
 FP=15586375678809345575|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034184; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kPwHfq8_1797495340; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kPwHfq8_1797495340 cluster:ay29) by smtp.aliyun-inc.com;
 Thu, 17 Dec 2026 16:15:40 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v6 02/11] net/nbl: share SNIC HW layer with draco
Date: Thu, 17 Dec 2026 16:15:18 +0800
Message-ID: <20261217081529.2670430-3-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217081529.2670430-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261217081529.2670430-1-dimon.zhao@nebula-matrix.com>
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

Share BAR mapping, queue doorbell and mailbox operations between
Leonis and Draco. Use the common mailbox register layout and document
the status bits defined on Draco.

Install the BDF capture operation only on Draco so the resource
layer can identify the managing PF.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/meson.build                   |  2 +-
 drivers/net/nbl/nbl_core.c                    |  8 +-
 drivers/net/nbl/nbl_hw/nbl_hw.h               |  5 +-
 .../nbl_hw_leonis_snic.c => nbl_hw_snic.c}    | 93 +++++++++----------
 .../nbl_hw_leonis_snic.h => nbl_hw_snic.h}    | 20 +++-
 drivers/net/nbl/nbl_include/nbl_def_hw.h      |  6 +-
 6 files changed, 69 insertions(+), 65 deletions(-)
 rename drivers/net/nbl/nbl_hw/{nbl_hw_leonis/nbl_hw_leonis_snic.c => nbl_hw_snic.c} (77%)
 rename drivers/net/nbl/nbl_hw/{nbl_hw_leonis/nbl_hw_leonis_snic.h => nbl_hw_snic.h} (72%)

diff --git a/drivers/net/nbl/meson.build b/drivers/net/nbl/meson.build
index 58fb844e50..afcc6271b5 100644
--- a/drivers/net/nbl/meson.build
+++ b/drivers/net/nbl/meson.build
@@ -21,6 +21,6 @@ sources = files(
         'nbl_hw/nbl_channel.c',
         'nbl_hw/nbl_resource.c',
         'nbl_hw/nbl_txrx.c',
-        'nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c',
+        'nbl_hw/nbl_hw_snic.c',
         'nbl_hw/nbl_hw_leonis/nbl_res_leonis.c',
 )
diff --git a/drivers/net/nbl/nbl_core.c b/drivers/net/nbl/nbl_core.c
index 12db4990ff..3a79b362f1 100644
--- a/drivers/net/nbl/nbl_core.c
+++ b/drivers/net/nbl/nbl_core.c
@@ -6,13 +6,17 @@
 
 const struct nbl_product_core_ops nbl_product_core_ops[NBL_PRODUCT_MAX] = {
 	[NBL_LEONIS_TYPE] = {
-		.hw_init	= nbl_hw_init_leonis_snic,
-		.hw_remove	= nbl_hw_remove_leonis_snic,
+		.hw_init	= nbl_hw_init_snic,
+		.hw_remove	= nbl_hw_remove_snic,
 		.res_init	= nbl_res_init_leonis,
 		.res_remove	= nbl_res_remove_leonis,
 		.chan_init	= nbl_chan_init_leonis,
 		.chan_remove	= nbl_chan_remove_leonis,
 	},
+	[NBL_DRACO_TYPE] = {
+		.hw_init	= nbl_hw_init_snic,
+		.hw_remove	= nbl_hw_remove_snic,
+	},
 };
 
 static const struct nbl_product_core_ops *
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw.h b/drivers/net/nbl/nbl_hw/nbl_hw.h
index 03500a0d07..79467bd37a 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw.h
+++ b/drivers/net/nbl/nbl_hw/nbl_hw.h
@@ -14,6 +14,7 @@
 #define NBL_HI_DWORD(x)			((u32)(((x) >> 32) & 0xFFFFFFFF))
 
 struct nbl_hw_mgt {
+	struct nbl_hw_ops ops;
 	u8 *hw_addr;
 	u64 memory_bar_pa;
 	u8 *mailbox_bar_hw_addr;
@@ -21,8 +22,4 @@ struct nbl_hw_mgt {
 	u32 version;
 };
 
-struct nbl_hw_mgt_leonis_snic {
-	struct nbl_hw_mgt hw_mgt;
-};
-
 #endif
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c b/drivers/net/nbl/nbl_hw/nbl_hw_snic.c
similarity index 77%
rename from drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
rename to drivers/net/nbl/nbl_hw/nbl_hw_snic.c
index 69cbc38584..65b5f225a7 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_snic.c
@@ -2,7 +2,7 @@
  * Copyright 2025 Nebulamatrix Technology Co., Ltd.
  */
 
-#include "nbl_hw_leonis_snic.h"
+#include "nbl_hw_snic.h"
 
 static inline void nbl_wr32(void *priv, u64 reg, u32 value)
 {
@@ -51,6 +51,17 @@ static void nbl_hw_write_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
 	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
 }
 
+static int nbl_hw_capture_bdf(void *priv, u16 *mgt_pf)
+{
+	struct nbl_hw_mgt *hw_mgt = (struct nbl_hw_mgt *)priv;
+	u32 value;
+
+	value = rte_le_to_cpu_32(rte_read32(hw_mgt->hw_addr +
+					 NBL_PCOMPLETER_BDF_CAPTURE_OFFSET));
+	*mgt_pf = value >> NBL_PCOMPLETER_PF_SHIFT;
+	return 0;
+}
+
 static void nbl_hw_update_tail_ptr(void *priv, u16 notify_qid, u16 tail_ptr)
 {
 	nbl_wr32(priv, NBL_NOTIFY_ADDR, ((u32)tail_ptr << NBL_TAIL_PTR_OFT | (u32)notify_qid));
@@ -142,7 +153,7 @@ static void nbl_hw_update_mailbox_queue_tail_ptr(void *priv, u16 tail_ptr, u8 tx
 	rte_delay_us(NBL_NOTIFY_DELAY_MIN_TIME_FOR_REGS);
 }
 
-const struct nbl_hw_ops nbl_hw_ops = {
+static const struct nbl_hw_ops nbl_snic_hw_ops = {
 	.update_tail_ptr		= nbl_hw_update_tail_ptr,
 	.get_tail_ptr			= nbl_hw_get_tail_ptr,
 
@@ -155,78 +166,58 @@ const struct nbl_hw_ops nbl_hw_ops = {
 	.update_mailbox_queue_tail_ptr	= nbl_hw_update_mailbox_queue_tail_ptr,
 };
 
-static int nbl_hw_setup_ops(struct nbl_hw_ops_tbl **hw_ops_tbl,
-			    struct nbl_hw_mgt_leonis_snic *hw_mgt_leonis_snic)
-{
-	*hw_ops_tbl = calloc(1, sizeof(**hw_ops_tbl));
-	if (!*hw_ops_tbl)
-		return -ENOMEM;
-
-	NBL_HW_OPS_TBL_TO_OPS(*hw_ops_tbl) = &nbl_hw_ops;
-	NBL_HW_OPS_TBL_TO_PRIV(*hw_ops_tbl) = hw_mgt_leonis_snic;
-
-	return 0;
-}
-
-static void nbl_hw_remove_ops(struct nbl_hw_ops_tbl **hw_ops_tbl)
+int nbl_hw_init_snic(void *p)
 {
-	free(*hw_ops_tbl);
-	*hw_ops_tbl = NULL;
-}
-
-int nbl_hw_init_leonis_snic(void *p)
-{
-	struct nbl_hw_mgt_leonis_snic **hw_mgt_leonis_snic;
-	struct nbl_hw_mgt *hw_mgt;
-	struct nbl_hw_ops_tbl **hw_ops_tbl;
-	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
+	struct nbl_adapter *adapter = p;
 	struct rte_pci_device *pci_dev = adapter->pci_dev;
-	int ret = 0;
-
-	hw_mgt_leonis_snic = (struct nbl_hw_mgt_leonis_snic **)&NBL_ADAPTER_TO_HW_MGT(adapter);
-	hw_ops_tbl = &NBL_ADAPTER_TO_HW_OPS_TBL(adapter);
+	struct nbl_hw_mgt *hw_mgt;
+	struct nbl_hw_ops_tbl *hw_ops_tbl;
+	int ret;
 
-	/* map device */
 	ret = nbl_pci_map_device(adapter);
 	if (ret)
 		return ret;
 
-	*hw_mgt_leonis_snic = rte_zmalloc("nbl_hw_mgt", sizeof(**hw_mgt_leonis_snic), 0);
-	if (!*hw_mgt_leonis_snic) {
+	hw_mgt = rte_zmalloc("nbl_hw_mgt", sizeof(*hw_mgt), 0);
+	if (!hw_mgt) {
 		ret = -ENOMEM;
 		goto alloc_hw_mgt_failed;
 	}
 
-	hw_mgt = &(*hw_mgt_leonis_snic)->hw_mgt;
-
 	hw_mgt->hw_addr = (u8 *)pci_dev->mem_resource[0].addr;
 	hw_mgt->memory_bar_pa = pci_dev->mem_resource[0].phys_addr;
 	hw_mgt->mailbox_bar_hw_addr = (u8 *)pci_dev->mem_resource[2].addr;
 
-	ret = nbl_hw_setup_ops(hw_ops_tbl, *hw_mgt_leonis_snic);
-	if (ret)
-		goto setup_ops_failed;
+	hw_ops_tbl = calloc(1, sizeof(*hw_ops_tbl));
+	if (!hw_ops_tbl) {
+		ret = -ENOMEM;
+		goto alloc_hw_ops_failed;
+	}
 
-	return ret;
+	hw_mgt->ops = nbl_snic_hw_ops;
+	if (adapter->caps.product_type == NBL_DRACO_TYPE)
+		hw_mgt->ops.capture_bdf = nbl_hw_capture_bdf;
+	NBL_HW_OPS_TBL_TO_OPS(hw_ops_tbl) = &hw_mgt->ops;
+	NBL_HW_OPS_TBL_TO_PRIV(hw_ops_tbl) = hw_mgt;
+	NBL_ADAPTER_TO_HW_MGT(adapter) = hw_mgt;
+	NBL_ADAPTER_TO_HW_OPS_TBL(adapter) = hw_ops_tbl;
+
+	return 0;
 
-setup_ops_failed:
-	rte_free(*hw_mgt_leonis_snic);
+alloc_hw_ops_failed:
+	rte_free(hw_mgt);
 alloc_hw_mgt_failed:
 	nbl_pci_unmap_device(adapter);
 	return ret;
 }
 
-void nbl_hw_remove_leonis_snic(void *p)
+void nbl_hw_remove_snic(void *p)
 {
-	struct nbl_hw_mgt_leonis_snic **hw_mgt_leonis_snic;
-	struct nbl_hw_ops_tbl **hw_ops_tbl;
-	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
-
-	hw_mgt_leonis_snic = (struct nbl_hw_mgt_leonis_snic **)&adapter->core.hw_mgt;
-	hw_ops_tbl = &NBL_ADAPTER_TO_HW_OPS_TBL(adapter);
-
-	rte_free(*hw_mgt_leonis_snic);
+	struct nbl_adapter *adapter = p;
 
-	nbl_hw_remove_ops(hw_ops_tbl);
+	rte_free(NBL_ADAPTER_TO_HW_MGT(adapter));
+	NBL_ADAPTER_TO_HW_MGT(adapter) = NULL;
+	free(NBL_ADAPTER_TO_HW_OPS_TBL(adapter));
+	NBL_ADAPTER_TO_HW_OPS_TBL(adapter) = NULL;
 	nbl_pci_unmap_device(adapter);
 }
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h b/drivers/net/nbl/nbl_hw/nbl_hw_snic.h
similarity index 72%
rename from drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h
rename to drivers/net/nbl/nbl_hw/nbl_hw_snic.h
index fc276e83d6..2971366885 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_snic.h
@@ -2,10 +2,14 @@
  * Copyright 2025 Nebulamatrix Technology Co., Ltd.
  */
 
-#ifndef _NBL_HW_LEONIS_SNIC_H_
-#define _NBL_HW_LEONIS_SNIC_H_
+#ifndef _NBL_HW_SNIC_H_
+#define _NBL_HW_SNIC_H_
 
-#include "../nbl_hw.h"
+#include "nbl_hw.h"
+
+/* Draco function BAR0 BDF capture register. */
+#define NBL_PCOMPLETER_BDF_CAPTURE_OFFSET		(0x1010)
+#define NBL_PCOMPLETER_PF_SHIFT			(28)
 
 /* MAILBOX BAR2 */
 #define NBL_MAILBOX_NOTIFY_ADDR			(0x00000000)
@@ -24,7 +28,10 @@ struct nbl_mailbox_qinfo_cfg_rx_table {
 	u32 rsv1:28;
 	u32 rx_queue_rst:1;
 	u32 rx_queue_en:1;
-	u32 rsv2:30;
+	/* Draco status bits, reserved on Leonis. */
+	u32 rx_rdif_err:1;
+	u32 rx_ptr_err:1;
+	u32 rsv2:28;
 };
 
 /* mailbox BAR qinfo_cfg_tx_table */
@@ -35,7 +42,10 @@ struct nbl_mailbox_qinfo_cfg_tx_table {
 	u32 rsv1:28;
 	u32 tx_queue_rst:1;
 	u32 tx_queue_en:1;
-	u32 rsv2:30;
+	/* Draco status bits, reserved on Leonis. */
+	u32 tx_rdif_err:1;
+	u32 tx_ptr_err:1;
+	u32 rsv2:28;
 };
 
 /* mailbox BAR qinfo_cfg_dbg_table */
diff --git a/drivers/net/nbl/nbl_include/nbl_def_hw.h b/drivers/net/nbl/nbl_include/nbl_def_hw.h
index 285ca98570..a8335fd130 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_hw.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_hw.h
@@ -11,6 +11,8 @@
 #define NBL_HW_OPS_TBL_TO_PRIV(hw_ops_tbl)	((hw_ops_tbl)->priv)
 
 struct nbl_hw_ops {
+	int (*capture_bdf)(void *priv, u16 *mgt_pf);
+
 	/* queue */
 	void (*update_tail_ptr)(void *priv, u16 notify_qid, u16 tail_ptr);
 	u8 *(*get_tail_ptr)(void *priv);
@@ -29,7 +31,7 @@ struct nbl_hw_ops_tbl {
 	void *priv;
 };
 
-int nbl_hw_init_leonis_snic(void *adapter);
-void nbl_hw_remove_leonis_snic(void *adapter);
+int nbl_hw_init_snic(void *adapter);
+void nbl_hw_remove_snic(void *adapter);
 
 #endif
-- 
2.53.0


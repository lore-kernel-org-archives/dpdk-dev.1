Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009C7606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 03:01:32 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7318E40E64;
	Fri, 11 Dec 2026 04:01:15 +0100 (CET)
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com
 [115.124.28.101])
 by mails.dpdk.org (Postfix) with ESMTPS id 57259402E7
 for <dev@dpdk.org>; Fri, 11 Dec 2026 04:01:10 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.1184459|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_alarm|0.0124426-0.00103736-0.98652;
 FP=6072952539111818935|2|2|2|0|-1|-1|-1; HT=maildocker-contentspam033032106048;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=4; RT=4; SR=0;
 TI=SMTPD_---.kLDTZrl_1796958066; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kLDTZrl_1796958066 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 11:01:06 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v5 01/11] net/nbl: prepare common interfaces for draco
Date: Fri, 11 Dec 2026 11:00:41 +0800
Message-ID: <20261211030052.2011376-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211030052.2011376-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261211030052.2011376-1-dimon.zhao@nebula-matrix.com>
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

Define the Draco PCI IDs and use them for product and PF/VF
identification. Defer PCI matching for Draco until the Tx and
Rx burst paths are available.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_core.c                |  6 +++++-
 drivers/net/nbl/nbl_core.h                | 10 ++++++++++
 drivers/net/nbl/nbl_include/nbl_include.h |  1 +
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/nbl/nbl_core.c b/drivers/net/nbl/nbl_core.c
index 6a823e9bfb..12db4990ff 100644
--- a/drivers/net/nbl/nbl_core.c
+++ b/drivers/net/nbl/nbl_core.c
@@ -28,6 +28,9 @@ static void nbl_init_func_caps(const struct rte_pci_device *pci_dev, struct nbl_
 	if (pci_dev->id.device_id >= NBL_DEVICE_ID_M18110 &&
 	    pci_dev->id.device_id <= NBL_DEVICE_ID_M18100_VF)
 		caps->product_type = NBL_LEONIS_TYPE;
+	else if (pci_dev->id.device_id >= NBL_DEVICE_ID_M18305 &&
+		 pci_dev->id.device_id <= NBL_DEVICE_ID_M18305_VF)
+		caps->product_type = NBL_DRACO_TYPE;
 }
 
 int nbl_core_init(struct nbl_adapter *adapter, struct rte_eth_dev *eth_dev)
@@ -41,7 +44,8 @@ int nbl_core_init(struct nbl_adapter *adapter, struct rte_eth_dev *eth_dev)
 	common->eth_dev = eth_dev;
 	nbl_init_func_caps(pci_dev, &adapter->caps);
 
-	common->is_vf = (pci_dev->id.device_id == NBL_DEVICE_ID_M18100_VF);
+	common->is_vf = (pci_dev->id.device_id == NBL_DEVICE_ID_M18100_VF ||
+			 pci_dev->id.device_id == NBL_DEVICE_ID_M18305_VF);
 
 	product_base_ops = nbl_core_get_product_ops(adapter->caps.product_type);
 
diff --git a/drivers/net/nbl/nbl_core.h b/drivers/net/nbl/nbl_core.h
index 0c58b4cc05..3eceda2b92 100644
--- a/drivers/net/nbl/nbl_core.h
+++ b/drivers/net/nbl/nbl_core.h
@@ -32,6 +32,16 @@
 #define NBL_DEVICE_ID_M18120_LX_BASE_T_OCP	(0x3412)
 #define NBL_DEVICE_ID_M18100_VF			(0x3413)
 
+#define NBL_DEVICE_ID_M18305			(0x3502)
+#define NBL_DEVICE_ID_M18305_LX			(0x3503)
+#define NBL_DEVICE_ID_M18305_BASE_T		(0x3504)
+#define NBL_DEVICE_ID_M18305_LX_BASE_T		(0x3505)
+#define NBL_DEVICE_ID_M18305_OCP		(0x3506)
+#define NBL_DEVICE_ID_M18305_LX_OCP		(0x3507)
+#define NBL_DEVICE_ID_M18305_BASE_T_OCP		(0x3508)
+#define NBL_DEVICE_ID_M18305_LX_BASE_T_OCP	(0x3509)
+#define NBL_DEVICE_ID_M18305_VF			(0x350a)
+
 #define NBL_MAX_INSTANCE_CNT 516
 
 #define NBL_ADAPTER_TO_HW_MGT(adapter)		((adapter)->core.hw_mgt)
diff --git a/drivers/net/nbl/nbl_include/nbl_include.h b/drivers/net/nbl/nbl_include/nbl_include.h
index ba99b9f8e7..08566ca32e 100644
--- a/drivers/net/nbl/nbl_include/nbl_include.h
+++ b/drivers/net/nbl/nbl_include/nbl_include.h
@@ -70,6 +70,7 @@ enum {
 
 enum nbl_product_type {
 	NBL_LEONIS_TYPE,
+	NBL_DRACO_TYPE,
 	NBL_PRODUCT_MAX,
 };
 
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD6E606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:42 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C3B940A8B;
	Sat, 19 Dec 2026 11:22:00 +0100 (CET)
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
 by mails.dpdk.org (Postfix) with ESMTPS id BA64A40663
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:55 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675706t7edc5ea7
X-QQ-Originating-IP: LMqFI59wj6cs0DM6wwOgh1W4h0v163tJWZWOdo0S2tk=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4215906970582953226
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 05/26] net/rnpgbe: initialize PCI resources and PF mailbox
Date: Sat, 19 Dec 2026 18:21:08 +0800
Message-ID: <8F1316361EF8951B+20261219102129.927297-6-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NhQ9hXNievYa/t92nY7Vy+kgCr/VFbZJD2x7vQH6iG2DDvPg8kyxg1r2
 vIRhF8lDiE7PoJkg4XhTxcQiNNOFjE5KjEELi6faqEDe7Jtr93XCkkK+tvUgNETZo8h9cuR
 vUjeA+btuLVjvtluNZ/sPn2Eu3VZrVh6TuUjE/lh3hTJRG6l70EKyKKdM8OY6VYt//wcD3t
 jr8ytdkOj+8ZgYtJs0V6M7ncBH3RjAebcETfpk3YRhU0ZH5tFXlTebbOnBktEg5tYQPd8XS
 Vfvqh1k43VvlpPYFUCBMteBDa08rULjPwE9+B188gqgCagE5CYVDSTaCeFzT0vXus3JR/EX
 HuJOSl7fS8s3Qm9c7Jvpv5Xlax8L5wNAhSyLgP8cPt8gTiJezmPY8L7ov1tvVVLYs5NiQ6W
 520cSA0v4SAg4dDWTQOJBG3DQZscsnw+7mXyoBgMzeNHxTGhxWGsKi8D9z++RsR9HRfhEwu
 NT8Q8hlG9n8pwt5OTWVfKkEUwpwhUVyHSP5bX8p/DsIl+0vaswSTVsC3hDf4B4jcN03kKaC
 WhOnph2QWO9EUpfqY/Om/00rbWz1l0YEN1yXSgYs2/drv0ZPr3MIpb/nreH0ce7rWpygm7F
 fiEbh4RjpfA0M0Kzk2n3qIIUAbMjoXjemsFzX8v9j+8xOnGAZ68G5o/6CMQdtOOxBMkAA5a
 3RMtoey4DKTzyGTlOi2ITWZnkzu0/w8ELQTHVjR6tMy+9L3F6OMxYjTGTKe8KeRO7DFXmPc
 S96l+8OX0VxmFjNIdk7Ic/UewnLllZNuWw7sbkDENljnf712OQa2OBBQiysO7wFjMAcC9AN
 DQYgjnCFgWrh0GAMYxKinj3wOzz5hS/TqT9HDXxX5QdPkpGCrKHRiSioKSXFf/RL3BUANLd
 CVsHC+cd48AoeTXQzsQkHXp/YpKkoB2f6Ar62MNoI/O9c4FFouY30FMbGWiM0S0SMfVIr+8
 vh8b/xUGGHNO8g7XZPNNmAfQ1g+tX8cjKrsa03AReHIX7omijeGur95LMpc3aHN8e5O8OGD
 UoahfOYci6eGpEuXGn96Y0ob4knyjMQmR2r93lf1x9xogs9qtxoU07URy4tIi0fA3Pv8R5K
 2E+WE1+yp2huOIhpmJ0iJTHj5OV+YO5yF4JR0eI01WUEpgHzMpttPg=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Validate the BAR2 mapping and record the PCI device identity
in the base layer.

Initialize the PF mailbox and clear the hardware context if
initialization fails.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/meson.build |  3 ++-
 drivers/net/rnpgbe/base/rnpgbe_hw.c | 32 +++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h |  4 ++++
 drivers/net/rnpgbe/rnpgbe_ethdev.c  |  8 ++++++++
 4 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index 8f135ac2ca..ff1511b27e 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -7,6 +7,7 @@ sources = files(
 )
 
 base_lib = static_library('rnpgbe_base', sources,
-    dependencies: [static_rte_eal, static_rte_net, static_rte_ethdev],
+    dependencies: [static_rte_eal, static_rte_net, static_rte_ethdev,
+        static_rte_bus_pci],
     c_args: cflags)
 base_objs = base_lib.extract_all_objects(recursive: true)
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index bfbe5d98cb..37a24145d2 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -2,9 +2,41 @@
  * Copyright(c) 2026 Mucse IC Design Ltd.
  */
 
+#include <errno.h>
+#include <string.h>
+
+#include <bus_pci_driver.h>
+#include <rte_common.h>
 #include <rte_io.h>
 
 #include "rnpgbe_hw.h"
+#include "rnpgbe_mbx.h"
+
+int
+rnpgbe_hw_init(struct rnpgbe_hw *hw, const struct rte_pci_device *pci_dev)
+{
+	int ret;
+
+	if (hw == NULL || pci_dev == NULL)
+		return -EINVAL;
+	if (pci_dev->mem_resource[RNPGBE_CFG_BAR].addr == NULL ||
+		pci_dev->mem_resource[RNPGBE_CFG_BAR].len == 0)
+		return -ENODEV;
+
+	memset(hw, 0, sizeof(*hw));
+	hw->bar2 = pci_dev->mem_resource[RNPGBE_CFG_BAR].addr;
+	hw->bar2_len = pci_dev->mem_resource[RNPGBE_CFG_BAR].len;
+	hw->device_id = pci_dev->id.device_id;
+	hw->vendor_id = pci_dev->id.vendor_id;
+	hw->function = pci_dev->addr.function;
+	hw->pfvfnum = pci_dev->addr.function;
+
+	ret = rnpgbe_mbx_init_pf(hw);
+	if (ret != 0)
+		memset(hw, 0, sizeof(*hw));
+
+	return ret;
+}
 
 uint32_t
 rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset)
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index af2d6bb9a6..277147b7dc 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -10,6 +10,8 @@
 
 #include <rte_spinlock.h>
 
+struct rte_pci_device;
+
 #define PCI_VENDOR_ID_MUCSE                    0x8848
 #define RNPGBE_DEV_ID_N210                     0x8208
 #define RNPGBE_DEV_ID_N500                     0x8308
@@ -40,6 +42,8 @@ struct rnpgbe_hw {
 	struct rnpgbe_mbx_info mbx;
 };
 
+int rnpgbe_hw_init(struct rnpgbe_hw *hw,
+		const struct rte_pci_device *pci_dev);
 uint32_t rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset);
 void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
 		uint32_t value);
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index 5fd769e13d..b657ebed51 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -19,7 +19,15 @@ RTE_LOG_REGISTER_SUFFIX(rnpgbe_logtype, rnpgbe, NOTICE);
 static int
 rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 {
+	struct rte_pci_device *pci_dev =
+		RTE_CLASS_TO_BUS_DEVICE(eth_dev, *pci_dev);
 	struct rnpgbe_eth_port *port = eth_dev->data->dev_private;
+	struct rnpgbe_hw *hw = &port->hw;
+	int ret;
+
+	ret = rnpgbe_hw_init(hw, pci_dev);
+	if (ret != 0)
+		return ret;
 
 	rnpgbe_pmd_ops_setup(port, eth_dev);
 
-- 
2.43.0


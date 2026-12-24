Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A47606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 24E344029E;
	Thu, 24 Dec 2026 03:54:55 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id AFFAD4029E
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:54:51 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080883t5bc9e9ba
X-QQ-Originating-IP: P3pKCLxIvo3fYvWmtnRl9lE10sGHmdQuyzbSx1D+xZQ=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8522794770776136218
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 01/29] net/nse: add initial driver skeleton
Date: Thu, 24 Dec 2026 10:54:04 +0800
Message-Id: <20261224025432.17972-2-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OE2SNMSfMbmOwWCB5zr55XkIpOGqlDgGY4JFnXH+7DS1rp2AbsU4Mb5h
 VdxSiMPOs359cfpjbxrIz4WHz6L0Hrk5gbxBG6iEOeS/SmvscTzN6hQ1HIrPLPsWw5CPcL6
 qHNvRw7UBUO1sJ8gwYbACJdEVt0yQN/Z0gOMu2lNnZUnX2GIZiG5vViSC1JeZLL6AoJUuIW
 K4IP2JjaaV5PzbQ0Gp74gZjrbsNmIBwXzu5C7mm6A9gVDjCjXWaY2q5DR2yqH5PRcfxKWJ+
 1JPaNCp28eUoJLiH+wWktLz5+v72jSO5xkIy9Yyam+EscniPzJK6IkA4593FjORVNk15rCP
 gjdTINiGlB8koBTmm6jXWxPAu/1Vd4TSzM0rl7lIBIx+UZh5lceGbF3BcjGCFSC3cHvd+C6
 ZZ8V5bH+4AJA7HDdFjAcs0tOu3IG4BFunxyz/yzYq6NldgaK9PEfS/rXalINv3wmvAu8JqF
 f6pAy4kvbBrX0GnOZmSyFFibeOIUrDrnaZGluJuGz8UHhv11vcq7tmL63+dgTlBMX5i6rse
 UG3NM/+s2wweI9YJO0sHlSxBiLT12MmRP3tK6Nqi1OmT5nZuwfu+7BGZDLkPKPu/upx/Y34
 rWnoMjbe4UdWA6K4emPRy4WYdG3xCEaVywFSK0+S50FIQWiPHYbHspxTdLC1U1fAAIIBZ3e
 Ck9nmv1TiMMUk1Dwjhk4mdUeTthQDSBTyHrwqeOFmpV4ytdNP2kVZt2C2q2qpa55lx4iAlZ
 VyDgb62adSAulUwWGO1jqh/r2uf1wZ56b3h9frbtwgxWYAZs/aVGiKtAgJtzwpDvaxTh9+e
 YF2unVbHNIr656u042JcyWF3R9sru6yy0Mv0qbYtA9KzvzD7qVXVaIfjAQ+bAEmQwLb0SDu
 1SKcMlWZWBXEa5k4gRm0+b0fSd+QoCuWRe+DkGftde59CTwZ9bckU8jgQV0WBzneuL3wiqp
 irrPFekb+NwU0bs7woIqG3x/+4KpIwB82KzizZ6JS7GkCsfgvdRrEZWk52HJ0FfG1ICANQl
 E0rvqcp0qrBO/Llo21Tuqn2JdOixQ=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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

Introduce the NSE PMD skeleton for Wangxun 200G/100G/25G/10G devices.

Register PCI device IDs and add probe and remove callbacks. Initialize
adapter private data with the BAR0 address and PCI identification fields.

Add hardware structures, OS abstraction types, driver logging and Meson
build integration. Device operations and packet Rx/Tx will be added in
subsequent patches.

Add the initial NIC guide, feature file and release notes entry.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini       |   8 ++
 doc/guides/nics/index.rst              |   1 +
 doc/guides/nics/nse.rst                |   8 ++
 doc/guides/rel_notes/release_27_03.rst |   4 +
 drivers/net/meson.build                |   1 +
 drivers/net/nse/meson.build            |  16 +++
 drivers/net/nse/nse_devids.h           |  24 ++++
 drivers/net/nse/nse_ethdev.c           | 145 +++++++++++++++++++++++++
 drivers/net/nse/nse_ethdev.h           |  19 ++++
 drivers/net/nse/nse_logs.h             |  38 +++++++
 drivers/net/nse/nse_osdep.h            |  29 +++++
 drivers/net/nse/nse_type.h             |  27 +++++
 12 files changed, 320 insertions(+)
 create mode 100644 doc/guides/nics/features/nse.ini
 create mode 100644 doc/guides/nics/nse.rst
 create mode 100644 drivers/net/nse/meson.build
 create mode 100644 drivers/net/nse/nse_devids.h
 create mode 100644 drivers/net/nse/nse_ethdev.c
 create mode 100644 drivers/net/nse/nse_ethdev.h
 create mode 100644 drivers/net/nse/nse_logs.h
 create mode 100644 drivers/net/nse/nse_osdep.h
 create mode 100644 drivers/net/nse/nse_type.h

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
new file mode 100644
index 0000000000..61f41c945e
--- /dev/null
+++ b/doc/guides/nics/features/nse.ini
@@ -0,0 +1,8 @@
+;
+; Supported features of the 'nse' network poll mode driver.
+;
+; Refer to default.ini for the full list of available PMD features.
+;
+[Features]
+Linux                = Y
+x86-64               = Y
diff --git a/doc/guides/nics/index.rst b/doc/guides/nics/index.rst
index e20be478f8..d6cd9ee339 100644
--- a/doc/guides/nics/index.rst
+++ b/doc/guides/nics/index.rst
@@ -56,6 +56,7 @@ Network Interface Controller Drivers
     nfb
     nfp
     ngbe
+    nse
     ntnic
     null
     octeon_ep
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
new file mode 100644
index 0000000000..0597cfe155
--- /dev/null
+++ b/doc/guides/nics/nse.rst
@@ -0,0 +1,8 @@
+.. SPDX-License-Identifier: BSD-3-Clause
+   Copyright(c) 2015-2026 Beijing WangXun Technology Co., Ltd.
+
+NSE Poll Mode Driver
+====================
+
+The NSE PMD (**librte_net_nse**) provides poll mode driver support
+for Wangxun 200G/100G/25G/10G Ethernet NICs.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..26d43773d3 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,10 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added Wangxun nse ethernet driver.**
+
+  Added the PMD for Wangxun 200G/100G/25G/10G Ethernet NICs.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/meson.build b/drivers/net/meson.build
index 4e8ccb945f..31411b0168 100644
--- a/drivers/net/meson.build
+++ b/drivers/net/meson.build
@@ -46,6 +46,7 @@ drivers = [
         'nfb',
         'nfp',
         'ngbe',
+        'nse',
         'ntnic',
         'null',
         'octeontx',
diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
new file mode 100644
index 0000000000..3ad822f983
--- /dev/null
+++ b/drivers/net/nse/meson.build
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright(c) 2015-2026 Beijing WangXun Technology Co., Ltd.
+
+sources = files(
+        'nse_ethdev.c',
+)
+
+deps += ['hash', 'net']
+
+if arch_subdir == 'x86'
+    if is_windows and cc.get_id() != 'clang'
+        cflags += ['-fno-asynchronous-unwind-tables']
+    endif
+endif
+
+require_iova_in_mbuf = false
diff --git a/drivers/net/nse/nse_devids.h b/drivers/net/nse/nse_devids.h
new file mode 100644
index 0000000000..d4d835b67f
--- /dev/null
+++ b/drivers/net/nse/nse_devids.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_DEVIDS_H_
+#define _NSE_DEVIDS_H_
+
+/* Vendor ID */
+#ifndef PCI_VENDOR_ID_WANGXUN
+#define PCI_VENDOR_ID_WANGXUN                   0x8088
+#endif
+
+/* Amber Series */
+#define NSE_DEV_ID_AMBER_FPGA                   0x4000
+#define NSE_DEV_ID_AMBER_FDBTACXX               0x4103  /* 2 x 100G QSFP */
+#define NSE_DEV_ID_AMBER_FDBTACRX               0x4101  /* 2 x 100G QSFP */
+#define NSE_DEV_ID_AMBER_DDATACRX               0x4025  /* 2 x 25G SFP */
+#define NSE_DEV_ID_AMBER_DDATAIRX               0x4125  /* 2 x 25G SFP */
+#define NSE_DEV_ID_AMBER_FQATACRX               0x4425  /* 4 x 25G SFP */
+#define NSE_DEV_ID_AMBER_DQATACXX               0x4010  /* 4 x 10G SFP */
+
+/* Moonstone Series */
+#define NSE_DEV_ID_MOONSTONE                    0x6000
+
+#endif /* _NSE_DEVIDS_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
new file mode 100644
index 0000000000..21cad4608c
--- /dev/null
+++ b/drivers/net/nse/nse_ethdev.c
@@ -0,0 +1,145 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <ethdev_pci.h>
+#include <rte_log.h>
+
+#include "nse_devids.h"
+#include "nse_type.h"
+#include "nse_logs.h"
+#include "nse_ethdev.h"
+
+static const struct eth_dev_ops nse_eth_dev_ops;
+
+static const struct rte_pci_id pci_id_nse_map[] = {
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FPGA) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FDBTACXX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FDBTACRX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_DDATACRX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_DDATAIRX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FQATACRX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_DQATACXX) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_MOONSTONE) },
+	{ .vendor_id = 0, /* sentinel */ },
+};
+
+static int
+nse_dev_init(struct rte_eth_dev *dev, void *param)
+{
+	struct nse_adapter_init_param *init_param = (struct nse_adapter_init_param *)param;
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct nse_adapter *ad = dev->data->dev_private;
+	struct nse_hw *hw = &ad->hw;
+
+	dev->dev_ops = &nse_eth_dev_ops;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	hw->hw_addr = (uint8_t *)pci_dev->mem_resource[0].addr;
+	hw->vendor_id = pci_dev->id.vendor_id;
+	hw->device_id = pci_dev->id.device_id;
+	hw->subsystem_vendor_id = pci_dev->id.subsystem_vendor_id;
+	hw->subsystem_device_id = pci_dev->id.subsystem_device_id;
+
+	if (init_param && init_param->in_probe_first)
+		hw->probe_remove_state = NSE_PROBE_REMOVE_STATE_IN_PROBE;
+
+	hw->probe_remove_state = 0;
+
+	return 0;
+}
+
+static int
+nse_pci_probe_first(struct rte_pci_device *pci_dev)
+{
+	struct nse_adapter_init_param ad_init_param = {};
+
+	PMD_INIT_FUNC_TRACE();
+
+	ad_init_param.in_probe_first = true;
+
+	return rte_eth_dev_create(&pci_dev->device, pci_dev->device.name,
+				  sizeof(struct nse_adapter),
+				  eth_dev_pci_specific_init, pci_dev,
+				  nse_dev_init, &ad_init_param);
+}
+
+static int
+__nse_dev_close(struct rte_eth_dev *dev __rte_unused)
+{
+	return 0;
+}
+
+static int
+nse_dev_uninit(struct rte_eth_dev *dev)
+{
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	return __nse_dev_close(dev);
+}
+
+static int
+nse_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
+	      struct rte_pci_device *pci_dev)
+{
+	struct rte_eth_dev *ethdev;
+	bool probe_again = false;
+	int ret;
+
+	PMD_INIT_FUNC_TRACE();
+
+	ethdev = rte_eth_dev_allocated(pci_dev->device.name);
+	if (ethdev)
+		probe_again = true;
+
+	if (!probe_again) {
+		ret = nse_pci_probe_first(pci_dev);
+		if (ret) {
+			PMD_INIT_LOG(ERR, "[%s] FAIL: probe_first(), ret=%d", __func__, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int
+nse_pci_remove(struct rte_pci_device *pci_dev)
+{
+	struct rte_eth_dev *ethdev;
+	struct nse_adapter *ad;
+
+	ethdev = rte_eth_dev_allocated(pci_dev->device.name);
+	if (!ethdev)
+		return 0;
+
+	ad = (struct nse_adapter *)ethdev->data->dev_private;
+	ad->hw.probe_remove_state = NSE_PROBE_REMOVE_STATE_IN_REMOVE;
+
+	return rte_eth_dev_pci_generic_remove(pci_dev, nse_dev_uninit);
+}
+
+static struct rte_pci_driver rte_nse_pmd = {
+	.id_table = pci_id_nse_map,
+	.drv_flags = RTE_PCI_DRV_NEED_MAPPING | RTE_PCI_DRV_INTR_LSC | RTE_PCI_DRV_PROBE_AGAIN,
+	.probe = nse_pci_probe,
+	.remove = nse_pci_remove,
+};
+
+static const struct eth_dev_ops nse_eth_dev_ops = {
+};
+
+RTE_PMD_REGISTER_PCI(net_nse, rte_nse_pmd);
+RTE_PMD_REGISTER_PCI_TABLE(net_nse, pci_id_nse_map);
+RTE_PMD_REGISTER_KMOD_DEP(net_nse, "* igb_uio | uio_pci_generic | vfio-pci");
+
+RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
+RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
+#ifdef RTE_ETHDEV_DEBUG_RX
+	RTE_LOG_REGISTER_SUFFIX(nse_logtype_rx, rx, DEBUG);
+#endif
+#ifdef RTE_ETHDEV_DEBUG_TX
+	RTE_LOG_REGISTER_SUFFIX(nse_logtype_tx, tx, DEBUG);
+#endif
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
new file mode 100644
index 0000000000..25d8b33166
--- /dev/null
+++ b/drivers/net/nse/nse_ethdev.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_ETHDEV_H_
+#define _NSE_ETHDEV_H_
+
+struct nse_adapter_init_param {
+	bool in_probe_first;
+};
+
+/**
+ * Structure to store private data for each PF/VF instance.
+ */
+struct nse_adapter {
+	/* Common for both PF and VF */
+	struct nse_hw hw;
+};
+
+#endif /* _NSE_ETHDEV_H_ */
diff --git a/drivers/net/nse/nse_logs.h b/drivers/net/nse/nse_logs.h
new file mode 100644
index 0000000000..74d69e62fb
--- /dev/null
+++ b/drivers/net/nse/nse_logs.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_LOGS_H_
+#define _NSE_LOGS_H_
+
+extern int nse_logtype_init;
+extern int nse_logtype_driver;
+
+#define RTE_LOGTYPE_NSE_INIT nse_logtype_init
+#define PMD_INIT_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, NSE_INIT, "%s(): ", __func__, __VA_ARGS__)
+
+#define RTE_LOGTYPE_NSE_DRIVER nse_logtype_driver
+#define PMD_DRV_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, NSE_DRIVER, "%s(): ", __func__, __VA_ARGS__)
+
+#define PMD_INIT_FUNC_TRACE() PMD_INIT_LOG(DEBUG, " >>")
+
+#ifdef RTE_ETHDEV_DEBUG_RX
+extern int nse_logtype_rx;
+#define RTE_LOGTYPE_NSE_RX nse_logtype_rx
+#define PMD_RX_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, NSE_RX, "%s(): ", __func__, __VA_ARGS__)
+#else
+#define PMD_RX_LOG(...) do { } while (0)
+#endif
+
+#ifdef RTE_ETHDEV_DEBUG_TX
+extern int nse_logtype_tx;
+#define RTE_LOGTYPE_NSE_TX nse_logtype_tx
+#define PMD_TX_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, NSE_TX, "%s(): ", __func__, __VA_ARGS__)
+#else
+#define PMD_TX_LOG(...) do { } while (0)
+#endif
+
+#endif /* _NSE_LOGS_H_ */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
new file mode 100644
index 0000000000..b82cd01745
--- /dev/null
+++ b/drivers/net/nse/nse_osdep.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_OSDEP_H_
+#define _NSE_OSDEP_H_
+
+#include <string.h>
+#include <stdint.h>
+#include <stdio.h>
+
+typedef uint8_t         u8;
+typedef int8_t          s8;
+typedef uint16_t        u16;
+typedef int16_t         s16;
+typedef uint32_t        u32;
+typedef int32_t         s32;
+typedef uint64_t        u64;
+typedef int64_t         s64;
+
+#ifndef __le16
+#define __le16  u16
+#define __le32  u32
+#endif
+#ifndef __be16
+#define __be16  u16
+#define __be32  u32
+#endif
+
+#endif /* _NSE_OSDEP_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
new file mode 100644
index 0000000000..3cd92d9bee
--- /dev/null
+++ b/drivers/net/nse/nse_type.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_TYPE_H_
+#define _NSE_TYPE_H_
+
+#include "nse_osdep.h"
+
+enum nse_probe_remove_state {
+	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
+	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
+};
+
+/* Port hardware description */
+struct nse_hw {
+	u8 *hw_addr;
+
+	/* pci info */
+	u16 device_id;
+	u16 vendor_id;
+	u16 subsystem_device_id;
+	u16 subsystem_vendor_id;
+
+	unsigned int probe_remove_state;
+};
+
+#endif /* _NSE_TYPE_H_ */
-- 
2.51.0


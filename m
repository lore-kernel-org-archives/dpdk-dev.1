Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38F5606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:21:48 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 168C3402EA;
	Sat, 19 Dec 2026 11:21:47 +0100 (CET)
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
 by mails.dpdk.org (Postfix) with ESMTPS id C8CFD402CB
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:44 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675697tb1d26405
X-QQ-Originating-IP: 00jtMLvFop4Sy9/6sTfAF7XfKOXYuQ4RYphXNSQ6SjQ=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10450099531966515470
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 01/26] net/rnpgbe: add driver skeleton
Date: Sat, 19 Dec 2026 18:21:04 +0800
Message-ID: <4B1D33747DC73270+20261219102129.927297-2-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MpO6L0LObisW5y7OnTJMYrnFNuXvp9qFMlIDgG/iI+eSFs55xFqBhkhf
 vkwqRdjycxAvVnR7ue8zeTclh9FdFJpVDLGOgRagrGOL/VKLtOFpEY56OauxgiFqwz5I5e1
 VqImLPfRiA1V5xMVeEGVZv5i1AGYxnIZdhQJpy4vGblLagc5IckCYKZMhgkz2rVbeZUQyCt
 CdtpVZPpb/MaPYIG7/3W7MRfQmiYJt46GENbI4DbOPjJqUg2A2x13gz2uObjthEmmULbGXd
 Y6Mec+8KMuD/3cawMmXZNfZY9Lypu0jj2CH1qpRxV7DT38hZfn6RwLt/HjNK96doGwlWM7n
 /PKqIfAFvo6vtUIGs6E87jP0xMfGsRlZ+9dYKo79nbx+3jmLT73zdG6EizDNzLgtppRJJ+s
 5ulCLbvQ+yZeCSekwu0WVvJbvFs9uMedqCPK918yECMVlaqSk15VO2pFP75Wrds70g1qSEF
 H1AANES9KT0CcK/8putf7Cpe7M4VWtHC9iHvisGPHjdLwN/oz1wxbN++6UTJcN/QxmMshGQ
 HMcC+FCO5a9wpAgVXLSnN5KFqiknMP6r8pUvaJ+sderuj48H2Rs8r1elXpkCQb0JzN0gj02
 x2AjfxeJtzBeHlLW2fIAKZ/b3WfABSgPC8AuwSvXGSoTAS1v6Rh8eKFLKP6KRmObGHZYzpx
 jSGVS6uKdC1/GD0sbP+CjzMR6TLeyWQRqhXJ+so32ksX0Yx87dUHiWi3MRWYl9FO5R5v/Z6
 kVtHOarVaw5unn04cOq+5dc9g/PywWzWxa3SzzEjcDLEhPQmySYFvnNGvliDe0nPkVmFexB
 dFDQceWcKxjM32T6gK4+bmwCHm5Uwv+j2EzvhyTYXulYnmYEqhuTl3HxJfI1iBboJw044ie
 f385bloW9JC+saQ3/zPWls5AqdNMufpE5tGjW0pQGMLS6nRTBQpPacBDzHeC3cB/5WYJM1d
 j4O2VxmIFPnDeIrrj80A32q525KZxA06ysboVFHEgpagdAXrXI75XGzFhjGd9dW/mwSlDTr
 tzA4QK6GmrkZs0FXeyyLG9AiHJvfCaV0wNCTqxbzOa/k3GUKe/QPJl+vrGpFs=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

Register the Linux PMD and its PCI device IDs. Add the build rules,
probe and remove callbacks, and initial driver documentation.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 MAINTAINERS                            |  6 ++
 doc/guides/nics/features/rnpgbe.ini    |  8 +++
 doc/guides/nics/index.rst              |  1 +
 doc/guides/nics/rnpgbe.rst             | 31 +++++++++++
 doc/guides/rel_notes/release_27_03.rst |  9 +++
 drivers/net/meson.build                |  1 +
 drivers/net/rnpgbe/base/meson.build    |  4 ++
 drivers/net/rnpgbe/meson.build         | 13 +++++
 drivers/net/rnpgbe/rnpgbe.h            | 19 +++++++
 drivers/net/rnpgbe/rnpgbe_ethdev.c     | 77 ++++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_logs.h       | 16 ++++++
 11 files changed, 185 insertions(+)
 create mode 100644 doc/guides/nics/features/rnpgbe.ini
 create mode 100644 doc/guides/nics/rnpgbe.rst
 create mode 100644 drivers/net/rnpgbe/base/meson.build
 create mode 100644 drivers/net/rnpgbe/meson.build
 create mode 100644 drivers/net/rnpgbe/rnpgbe.h
 create mode 100644 drivers/net/rnpgbe/rnpgbe_ethdev.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_logs.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 7ca731b1db..9b26626cf4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1030,6 +1030,12 @@ F: drivers/net/rnp/
 F: doc/guides/nics/rnp.rst
 F: doc/guides/nics/features/rnp.ini
 
+Mucse rnpgbe
+M: Wenbo Cao <caowenbo@mucse.com>
+F: drivers/net/rnpgbe/
+F: doc/guides/nics/rnpgbe.rst
+F: doc/guides/nics/features/rnpgbe.ini
+
 Nebulamatrix nbl
 M: Dimon Zhao <dimon.zhao@nebula-matrix.com>
 M: Leon Yu <leon.yu@nebula-matrix.com>
diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
new file mode 100644
index 0000000000..5bfe8428ea
--- /dev/null
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -0,0 +1,8 @@
+;
+; Supported features of the 'rnpgbe' network poll mode driver.
+;
+; Refer to default.ini for the full list of available PMD features.
+;
+[Features]
+Linux                = Y
+x86-64               = Y
diff --git a/doc/guides/nics/index.rst b/doc/guides/nics/index.rst
index e20be478f8..0123fd889a 100644
--- a/doc/guides/nics/index.rst
+++ b/doc/guides/nics/index.rst
@@ -66,6 +66,7 @@ Network Interface Controller Drivers
     r8169
     ring
     rnp
+    rnpgbe
     sfc_efx
     softnic
     sxe2
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
new file mode 100644
index 0000000000..a547169968
--- /dev/null
+++ b/doc/guides/nics/rnpgbe.rst
@@ -0,0 +1,31 @@
+.. SPDX-License-Identifier: BSD-3-Clause
+   Copyright(c) 2026 Mucse IC Design Ltd.
+
+rnpgbe Poll Mode Driver
+=======================
+
+The rnpgbe ethdev PMD (``librte_net_rnpgbe``) provides support for Mucse
+N210 and N500 Ethernet controllers. It is a separate driver from the
+RNP PMD, which supports the Mucse N10 family.
+
+For product information, see the `Mucse product page
+<https://mucse.com/en/pro/detail.aspx?Id=40>`_. For manuals and firmware,
+see the `Mucse service page <https://mucse.com/en/service/service.aspx>`_.
+
+Only the primary process is supported; secondary-process probing is rejected
+before attaching to the shared device or accessing its hardware.
+
+Supported chipsets
+------------------
+
+* Mucse N210 (PCI ID ``0x8208``)
+* Mucse N500 (PCI ID ``0x8308``)
+* Mucse N500 Yellow River card (PCI ID ``0x8318``)
+
+Prerequisites
+-------------
+
+#. Prepare the system as recommended by the DPDK documentation.
+
+#. Bind the intended device to ``igb_uio``, ``uio_pci_generic``, or
+   ``vfio-pci``.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 19a15f1b27..3b9c69afe8 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -67,6 +67,15 @@ New Features
 
   Added scattered Rx support on DQO queues.
 
+* **Added the Mucse rnpgbe poll mode driver.**
+
+  Added the ``rnpgbe`` driver for Mucse N210 (PCI ID ``0x8208``) and N500
+  Ethernet controllers, including the N500 Yellow River card (PCI IDs
+  ``0x8308`` and ``0x8318``). The driver supports the PF Rx/Tx datapath, queue
+  control, RSS, MAC and VLAN filtering, MTU and scatter configuration, VLAN
+  and checksum offloads, statistics, link configuration, and flow control.
+  Only primary processes are supported.
+
 * **Updated Huawei hinic3 ethernet driver.**
 
   * Added vport statistics, including CIR drop, and VF link
diff --git a/drivers/net/meson.build b/drivers/net/meson.build
index 4e8ccb945f..fcff9fef00 100644
--- a/drivers/net/meson.build
+++ b/drivers/net/meson.build
@@ -56,6 +56,7 @@ drivers = [
         'r8169',
         'ring',
         'rnp',
+        'rnpgbe',
         'sfc',
         'softnic',
         'sxe2',
diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
new file mode 100644
index 0000000000..b00690e4e8
--- /dev/null
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright(c) 2026 Mucse IC Design Ltd.
+
+base_objs = []
diff --git a/drivers/net/rnpgbe/meson.build b/drivers/net/rnpgbe/meson.build
new file mode 100644
index 0000000000..7d104e0eaa
--- /dev/null
+++ b/drivers/net/rnpgbe/meson.build
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright(c) 2026 Mucse IC Design Ltd.
+
+if not is_linux
+    build = false
+    reason = 'only supported on Linux'
+    subdir_done()
+endif
+
+subdir('base')
+objs = [base_objs]
+
+sources = files('rnpgbe_ethdev.c')
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
new file mode 100644
index 0000000000..dd8e2827ea
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_H_
+#define _RNPGBE_H_
+
+#include <stdint.h>
+
+#define PCI_VENDOR_ID_MUCSE                    0x8848
+#define RNPGBE_DEV_ID_N210                     0x8208
+#define RNPGBE_DEV_ID_N500                     0x8308
+#define RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD   0x8318
+
+struct rnpgbe_eth_port {
+	uint16_t port_id;
+};
+
+#endif /* _RNPGBE_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
new file mode 100644
index 0000000000..df0de80ca2
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -0,0 +1,77 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+
+#include <ethdev_pci.h>
+#include <rte_common.h>
+#include <rte_pci.h>
+
+#include "rnpgbe.h"
+#include "rnpgbe_logs.h"
+
+int rnpgbe_logtype;
+
+RTE_LOG_REGISTER_SUFFIX(rnpgbe_logtype, rnpgbe, NOTICE);
+
+static int
+rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
+{
+	RTE_SET_USED(eth_dev);
+
+	return -ENODEV;
+}
+
+static int
+rnpgbe_eth_dev_uninit(struct rte_eth_dev *eth_dev)
+{
+	RTE_SET_USED(eth_dev);
+
+	return -ENODEV;
+}
+
+static int
+rnpgbe_pci_remove(struct rte_pci_device *pci_dev)
+{
+	struct rte_eth_dev *eth_dev;
+
+	eth_dev = rte_eth_dev_allocated(pci_dev->device.name);
+	if (eth_dev == NULL)
+		return -ENODEV;
+
+	return rte_eth_dev_pci_generic_remove(pci_dev, rnpgbe_eth_dev_uninit);
+}
+
+static int
+rnpgbe_pci_probe(struct rte_pci_driver *pci_drv,
+		 struct rte_pci_device *pci_dev)
+{
+	RTE_SET_USED(pci_drv);
+
+	/* Reject before generic probe attaches to the primary's shared ethdev. */
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -ENOTSUP;
+
+	return rte_eth_dev_pci_generic_probe(pci_dev,
+			sizeof(struct rnpgbe_eth_port), rnpgbe_eth_dev_init);
+}
+
+static const struct rte_pci_id rnpgbe_pci_id_map[] = {
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_MUCSE, RNPGBE_DEV_ID_N210) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_MUCSE, RNPGBE_DEV_ID_N500) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_MUCSE,
+		RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD) },
+	{ .vendor_id = 0, },
+};
+
+static struct rte_pci_driver rnpgbe_pmd = {
+	.id_table = rnpgbe_pci_id_map,
+	.drv_flags = RTE_PCI_DRV_NEED_MAPPING,
+	.probe = rnpgbe_pci_probe,
+	.remove = rnpgbe_pci_remove,
+};
+
+RTE_PMD_REGISTER_PCI(net_rnpgbe, rnpgbe_pmd);
+RTE_PMD_REGISTER_PCI_TABLE(net_rnpgbe, rnpgbe_pci_id_map);
+RTE_PMD_REGISTER_KMOD_DEP(net_rnpgbe, "igb_uio | uio_pci_generic | vfio-pci");
diff --git a/drivers/net/rnpgbe/rnpgbe_logs.h b/drivers/net/rnpgbe/rnpgbe_logs.h
new file mode 100644
index 0000000000..d9f65b9d1e
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_logs.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_LOGS_H_
+#define _RNPGBE_LOGS_H_
+
+#include <rte_log.h>
+
+extern int rnpgbe_logtype;
+
+#define RTE_LOGTYPE_RNPGBE rnpgbe_logtype
+#define RNPGBE_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, RNPGBE, "%s(): ", __func__, __VA_ARGS__)
+
+#endif /* _RNPGBE_LOGS_H_ */
-- 
2.43.0


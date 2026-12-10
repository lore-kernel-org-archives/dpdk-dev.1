Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965DC606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=JDWt4GtG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2A47E42E78;
	Thu, 10 Dec 2026 13:30:17 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 43F35427D3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 1D52E60000B1;
 Thu, 10 Dec 2026 13:30:02 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwR8sP885U9l; Thu, 10 Dec 2026 13:29:57 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 6149A6000482;
 Thu, 10 Dec 2026 13:29:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 6149A6000482
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905796;
 bh=Xc1QmzeiUwurVORhjdKLUhBwOX+EDHPDjByWiZ9p/QM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=JDWt4GtGqkV48LOfrN0nCOAjMhYtGMETly8nwbYTCKAXPt41OtgS23N5mn2Y+vay2
 9E5v/b6QXwPZQvMV0flMQdPMRcWwk4MztcJdEgVkMgnAT8y4KUIN3UEjtqVDXTCHWA
 Gxv6U3yY78hXbIaRyttTTTIIjtP4htWJXYNwt10S2wVWnvNyJYC73Qh1B8SnGG61Lq
 LtL3e75n4/LvynOvVp3ffnYsLOPlS+zg13bbQh2FktCbCq7U3sk1WbGYhpMX+OYjl1
 M59rFGVTsyXI/oMR9rS9ExMVB9NQxNLWj6c+VskcerYDfQ6+RyYjaTlg2pU+d8+5b0
 XUOOsMhkKMhog==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id E010618000B6;
 Thu, 10 Dec 2026 20:29:55 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 22/60] drivers: provide shared FSLMC DPRTC services
Date: Thu, 10 Dec 2026 17:59:03 +0530
Message-ID: <20261210122942.1609436-23-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

Move the DPRTC MC driver and object management code from the
DPAA2 Ethernet PMD into bus/fslmc. Add bus-private helpers to
reserve and release a DPRTC device, and internal interfaces for
FSLMC-based drivers to read and update its clock.

Reserve an available DPRTC during bus initialization and expose
the handle through rte_fslmc_bus_info. Update DPAA2 PTP clock
operations to use this handle instead of a PMD-owned instance.

Release the reservation during bus teardown and close and free
DPRTC objects through their object close callback. Close the MC
session if device creation fails after opening it.

Reject clock access from secondary processes before dereferencing
the primary process's RTC handle. Return -ENODEV from PMD clock
operations when no RTC handle is available, and document these
access restrictions.

This centralizes DPRTC ownership and allows FSLMC-based drivers
to share RTC services without depending on the Ethernet PMD.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst                     |  10 ++
 drivers/bus/fslmc/bus_fslmc_driver.h          |   2 +
 drivers/bus/fslmc/fslmc_bus.c                 |   7 +
 drivers/{net/dpaa2 => bus/fslmc}/mc/dprtc.c   |   0
 .../{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc.h   |   0
 .../dpaa2 => bus/fslmc}/mc/fsl_dprtc_cmd.h    |   0
 drivers/bus/fslmc/meson.build                 |   4 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c     | 170 ++++++++++++++++++
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  16 ++
 drivers/bus/fslmc/private.h                   |   4 +
 drivers/net/dpaa2/dpaa2_ethdev.c              |   1 +
 drivers/net/dpaa2/dpaa2_ethdev.h              |   1 +
 drivers/net/dpaa2/dpaa2_ptp.c                 |  98 ++--------
 drivers/net/dpaa2/meson.build                 |   1 -
 14 files changed, 233 insertions(+), 81 deletions(-)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/dprtc.c (100%)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc.h (100%)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc_cmd.h (100%)
 create mode 100644 drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 190388bf7d..e2998c51d3 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -648,6 +648,16 @@ blocking these devices in primary process.
 Limitations
 -----------
 
+DPRTC clock access
+~~~~~~~~~~~~~~~~~~
+
+DPRTC clock read, write and adjustment are supported only in the primary
+process. When a shared RTC handle is available, these operations return
+``-ENOTSUP`` in a secondary process without accessing the MC portal.
+The handle contains the primary process's MC mapping and must not be used
+to issue commands from a secondary process. If no RTC handle is available,
+the PMD returns ``-ENODEV``.
+
 Platform Requirement
 ~~~~~~~~~~~~~~~~~~~~
 DPAA2 drivers for DPDK can only work on NXP SoCs as listed in the
diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index 0916c3fa53..f7e976bf3f 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -39,6 +39,7 @@ extern "C" {
 #endif
 
 struct vfio_device_info;
+struct dpaa2_dprtc_dev;
 
 #define DPAA2_INVALID_MBUF_SEQN        0
 
@@ -89,6 +90,7 @@ enum rte_dpaa2_dev_type {
 };
 
 struct rte_fslmc_bus_info {
+	struct dpaa2_dprtc_dev *rtc_handle;
 	bool sp_protocol;
 	struct mc_version mc_rev;
 	uint32_t svr;
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index 31427c8106..0704daaab6 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -689,6 +689,9 @@ fslmc_filter_control_devices(void)
 		}
 	}
 
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+		fslmc_bus_info.rtc_handle = dpaa2_alloc_dprtc_dev();
+
 	return 0;
 }
 
@@ -938,6 +941,10 @@ fslmc_bus_close_group(void)
 	struct rte_device *rte_dev;
 	int ret, first_error = 0;
 
+	if (fslmc_bus_info.rtc_handle)
+		dpaa2_free_dprtc_dev(fslmc_bus_info.rtc_handle);
+	fslmc_bus_info.rtc_handle = NULL;
+
 	TAILQ_FOREACH(rte_dev, &fslmc_control_devices, next) {
 		dev = RTE_BUS_DEVICE(rte_dev, *dev);
 		ret = fslmc_bus_close_ctrldev(dev);
diff --git a/drivers/net/dpaa2/mc/dprtc.c b/drivers/bus/fslmc/mc/dprtc.c
similarity index 100%
rename from drivers/net/dpaa2/mc/dprtc.c
rename to drivers/bus/fslmc/mc/dprtc.c
diff --git a/drivers/net/dpaa2/mc/fsl_dprtc.h b/drivers/bus/fslmc/mc/fsl_dprtc.h
similarity index 100%
rename from drivers/net/dpaa2/mc/fsl_dprtc.h
rename to drivers/bus/fslmc/mc/fsl_dprtc.h
diff --git a/drivers/net/dpaa2/mc/fsl_dprtc_cmd.h b/drivers/bus/fslmc/mc/fsl_dprtc_cmd.h
similarity index 100%
rename from drivers/net/dpaa2/mc/fsl_dprtc_cmd.h
rename to drivers/bus/fslmc/mc/fsl_dprtc_cmd.h
diff --git a/drivers/bus/fslmc/meson.build b/drivers/bus/fslmc/meson.build
index 55f9d2e808..753ccf651c 100644
--- a/drivers/bus/fslmc/meson.build
+++ b/drivers/bus/fslmc/meson.build
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: BSD-3-Clause
-# Copyright 2018-2023 NXP
+# Copyright 2018-2023, 2026 NXP
 
 if not is_linux
     build = false
@@ -19,12 +19,14 @@ sources = files(
         'mc/dpio.c',
         'mc/dpmng.c',
         'mc/dprc.c',
+        'mc/dprtc.c',
         'mc/mc_sys.c',
         'portal/dpaa2_hw_dpbp.c',
         'portal/dpaa2_hw_dpci.c',
         'portal/dpaa2_hw_dpcon.c',
         'portal/dpaa2_hw_dpio.c',
         'portal/dpaa2_hw_dprc.c',
+        'portal/dpaa2_hw_dprtc.c',
         'qbman/qbman_portal.c',
         'qbman/qbman_debug.c',
 )
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c b/drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c
new file mode 100644
index 0000000000..1f02e4d9ef
--- /dev/null
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c
@@ -0,0 +1,170 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ *
+ *   Copyright 2026 NXP
+ *
+ */
+
+#include <unistd.h>
+#include <stdio.h>
+#include <sys/types.h>
+#include <errno.h>
+
+#include <eal_export.h>
+#include <rte_eal.h>
+#include <rte_malloc.h>
+#include <dev_driver.h>
+
+#include "private.h"
+#include <fslmc_logs.h>
+#include <mc/fsl_dprtc.h>
+#include "portal/dpaa2_hw_pvt.h"
+
+TAILQ_HEAD(dprtc_dev_list, dpaa2_dprtc_dev);
+static struct dprtc_dev_list dprtc_dev_list
+	= TAILQ_HEAD_INITIALIZER(dprtc_dev_list); /*!< DPRTC device list */
+
+struct dpaa2_dprtc_dev *
+dpaa2_alloc_dprtc_dev(void)
+{
+	struct dpaa2_dprtc_dev *dprtc_dev = NULL;
+	uint16_t expected;
+
+	/* Reserve an available DPRTC device. */
+	TAILQ_FOREACH(dprtc_dev, &dprtc_dev_list, next) {
+		expected = 0;
+		if (rte_atomic_compare_exchange_strong_explicit(&dprtc_dev->in_use,
+				&expected, 1, rte_memory_order_acquire,
+				rte_memory_order_relaxed))
+			break;
+	}
+
+	return dprtc_dev;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dprtc_set_time)
+int rte_dpaa2_dprtc_set_time(struct dpaa2_dprtc_dev *dprtc, uint64_t ns)
+{
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_BUS_ERR("DPRTC time update is only supported in the primary process");
+		return -ENOTSUP;
+	}
+
+	ret = dprtc_set_time(&dprtc->dprtc, CMD_PRI_LOW, dprtc->token, ns);
+	if (ret)
+		DPAA2_BUS_ERR("dprtc_set_time failed ret: %d", ret);
+
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dprtc_get_time)
+int rte_dpaa2_dprtc_get_time(struct dpaa2_dprtc_dev *dprtc, uint64_t *ns)
+{
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_BUS_ERR("DPRTC time read is only supported in the primary process");
+		return -ENOTSUP;
+	}
+
+	ret = dprtc_get_time(&dprtc->dprtc, CMD_PRI_LOW, dprtc->token, ns);
+	if (ret)
+		DPAA2_BUS_ERR("dprtc_get_time failed ret: %d", ret);
+
+	return ret;
+}
+
+void
+dpaa2_free_dprtc_dev(struct dpaa2_dprtc_dev *dprtc)
+{
+	struct dpaa2_dprtc_dev *dprtc_dev = NULL;
+
+	/* Release the DPRTC reservation without closing the device. */
+	TAILQ_FOREACH(dprtc_dev, &dprtc_dev_list, next) {
+		if (dprtc_dev == dprtc) {
+			rte_atomic_store_explicit(&dprtc_dev->in_use, 0,
+				rte_memory_order_release);
+			return;
+		}
+	}
+}
+
+static int
+dpaa2_create_dprtc_device(int vdev_fd __rte_unused,
+	struct vfio_device_info *obj_info __rte_unused,
+	struct rte_dpaa2_device *obj)
+{
+	struct dpaa2_dprtc_dev *dprtc_dev;
+	struct dprtc_attr attr;
+	int ret = 0, close_ret, dprtc_id = obj->object_id;
+
+	/* Allocate DPAA2 dprtc handle */
+	dprtc_dev = rte_zmalloc(NULL, sizeof(struct dpaa2_dprtc_dev), 0);
+	if (!dprtc_dev) {
+		DPAA2_BUS_ERR("Memory allocation failed for DPRTC Device");
+		return -ENOMEM;
+	}
+
+	/* Open the dprtc object */
+	dprtc_dev->dprtc.regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
+	ret = dprtc_open(&dprtc_dev->dprtc, CMD_PRI_LOW, dprtc_id,
+			&dprtc_dev->token);
+	if (ret) {
+		DPAA2_BUS_ERR("Unable to open dprtc object: err(%d)", ret);
+		goto init_err;
+	}
+
+	ret = dprtc_get_attributes(&dprtc_dev->dprtc, CMD_PRI_LOW,
+			dprtc_dev->token, &attr);
+	if (ret) {
+		DPAA2_BUS_ERR("Unable to get dprtc attr: err(%d)", ret);
+		goto close_dprtc;
+	}
+
+	dprtc_dev->dprtc_id = dprtc_id;
+
+	TAILQ_INSERT_TAIL(&dprtc_dev_list, dprtc_dev, next);
+
+	return 0;
+
+close_dprtc:
+	close_ret = dprtc_close(&dprtc_dev->dprtc, CMD_PRI_LOW, dprtc_dev->token);
+	if (close_ret) {
+		DPAA2_BUS_ERR("Unable to close dprtc object %d: err(%d)",
+			dprtc_id, close_ret);
+	}
+init_err:
+	rte_free(dprtc_dev);
+
+	return ret;
+}
+
+static void
+dpaa2_close_dprtc_device(int object_id)
+{
+	struct dpaa2_dprtc_dev *dprtc_dev;
+	int ret;
+
+	TAILQ_FOREACH(dprtc_dev, &dprtc_dev_list, next) {
+		if (dprtc_dev->dprtc_id != (uint32_t)object_id)
+			continue;
+
+		ret = dprtc_close(&dprtc_dev->dprtc, CMD_PRI_LOW, dprtc_dev->token);
+		if (ret) {
+			DPAA2_BUS_ERR("Unable to close dprtc object %d: err(%d)",
+				object_id, ret);
+		}
+		TAILQ_REMOVE(&dprtc_dev_list, dprtc_dev, next);
+		rte_free(dprtc_dev);
+		return;
+	}
+}
+
+static struct rte_dpaa2_object rte_dpaa2_dprtc_obj = {
+	.dev_type = DPAA2_DPRTC,
+	.create = dpaa2_create_dprtc_device,
+	.close = dpaa2_close_dprtc_device,
+};
+
+RTE_PMD_REGISTER_DPAA2_OBJECT(dprtc, rte_dpaa2_dprtc_obj);
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 5009af2dea..331ab91c8d 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -287,6 +287,15 @@ struct dpaa2_dpcon_dev {
 	uint8_t channel_index;
 };
 
+struct dpaa2_dprtc_dev {
+	TAILQ_ENTRY(dpaa2_dprtc_dev) next;
+	struct fsl_mc_io dprtc;
+	uint16_t token;
+	uint32_t dprtc_id;
+
+	RTE_ATOMIC(uint16_t) in_use;
+};
+
 /* DPCON channel pool, shared by the net rx-interrupt path and the event PMD */
 __rte_internal
 struct dpaa2_dpcon_dev *rte_dpaa2_alloc_dpcon_dev(void);
@@ -569,6 +578,13 @@ void dpaa2_free_dpbp_dev(struct dpaa2_dpbp_dev *dpbp);
 __rte_internal
 int dpaa2_dpbp_supported(void);
 
+/* RTC handles carry process-local MC mappings; non-primary calls return -ENOTSUP. */
+__rte_internal
+int rte_dpaa2_dprtc_get_time(struct dpaa2_dprtc_dev *dprtc, uint64_t *ns);
+/* Primary process only, as for rte_dpaa2_dprtc_get_time(). */
+__rte_internal
+int rte_dpaa2_dprtc_set_time(struct dpaa2_dprtc_dev *dprtc, uint64_t ns);
+
 __rte_internal
 struct dpaa2_dpci_dev *rte_dpaa2_alloc_dpci_dev(void);
 
diff --git a/drivers/bus/fslmc/private.h b/drivers/bus/fslmc/private.h
index cc2f8f2477..8f8caf85bf 100644
--- a/drivers/bus/fslmc/private.h
+++ b/drivers/bus/fslmc/private.h
@@ -11,6 +11,10 @@
 
 extern struct rte_bus rte_fslmc_bus;
 
+/* Reserve/release a shared RTC; final teardown belongs to the object close callback. */
+struct dpaa2_dprtc_dev *dpaa2_alloc_dprtc_dev(void);
+void dpaa2_free_dprtc_dev(struct dpaa2_dprtc_dev *dprtc);
+
 int fslmc_vfio_setup_group(void);
 int fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev,
 	struct rte_fslmc_bus_info *bus_info);
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 5054ca7113..afb9973eca 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3633,6 +3633,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	}
 
 	priv->mc_rev = dpaa2_dev->bus_info->mc_rev;
+	priv->rtc_handle = dpaa2_dev->bus_info->rtc_handle;
 	hw_id = dpaa2_dev->object_id;
 	ret = dpni_open(dpni_dev, CMD_PRI_LOW, hw_id, &priv->token);
 	if (ret) {
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index d05ed4be3c..f6ed79d8f1 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -480,6 +480,7 @@ struct dpaa2_dev_priv {
 	uint64_t cnt_idx_iova, cnt_values_iova;
 	struct mc_version mc_rev;
 	uint32_t svr_family;
+	struct dpaa2_dprtc_dev *rtc_handle;
 
 	struct dpaa2_dev_flow *curr;
 	LIST_HEAD(, dpaa2_dev_flow) flows;
diff --git a/drivers/net/dpaa2/dpaa2_ptp.c b/drivers/net/dpaa2/dpaa2_ptp.c
index 751e558c73..49e83fea15 100644
--- a/drivers/net/dpaa2/dpaa2_ptp.c
+++ b/drivers/net/dpaa2/dpaa2_ptp.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2019, 2023 NXP
+ * Copyright 2019, 2023-2026 NXP
  */
 
 #include <sys/queue.h>
@@ -17,19 +17,10 @@
 #include <rte_time.h>
 
 #include <bus_fslmc_driver.h>
-#include <fsl_dprtc.h>
-#include <fsl_dpkg.h>
 
 #include <dpaa2_ethdev.h>
 #include <dpaa2_pmd_logs.h>
 
-struct dpaa2_dprtc_dev {
-	struct fsl_mc_io dprtc;  /** handle to DPRTC portal object */
-	uint16_t token;
-	uint32_t dprtc_id; /*HW ID for DPRTC object */
-};
-static struct dpaa2_dprtc_dev *dprtc_dev;
-
 int dpaa2_timesync_enable(struct rte_eth_dev *dev __rte_unused)
 {
 	return 0;
@@ -41,15 +32,16 @@ int dpaa2_timesync_disable(struct rte_eth_dev *dev __rte_unused)
 }
 
 int dpaa2_timesync_read_time(struct rte_eth_dev *dev,
-					struct timespec *timestamp)
+	struct timespec *timestamp)
 {
 	uint64_t ns;
 	int ret = 0;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 
-	RTE_SET_USED(dev);
+	if (!priv->rtc_handle)
+		return -ENODEV;
 
-	ret = dprtc_get_time(&dprtc_dev->dprtc, CMD_PRI_LOW,
-			     dprtc_dev->token, &ns);
+	ret = rte_dpaa2_dprtc_get_time(priv->rtc_handle, &ns);
 	if (ret) {
 		DPAA2_PMD_ERR("dprtc_get_time failed ret: %d", ret);
 		return ret;
@@ -61,19 +53,19 @@ int dpaa2_timesync_read_time(struct rte_eth_dev *dev,
 }
 
 int dpaa2_timesync_write_time(struct rte_eth_dev *dev,
-					const struct timespec *ts)
+	const struct timespec *ts)
 {
 	uint64_t ns;
 	int ret = 0;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 
-	RTE_SET_USED(dev);
+	if (!priv->rtc_handle)
+		return -ENODEV;
 
 	ns = rte_timespec_to_ns(ts);
-
-	ret = dprtc_set_time(&dprtc_dev->dprtc, CMD_PRI_LOW,
-			     dprtc_dev->token, ns);
+	ret = rte_dpaa2_dprtc_set_time(priv->rtc_handle, ns);
 	if (ret) {
-		DPAA2_PMD_ERR("dprtc_set_time failed ret: %d", ret);
+		DPAA2_PMD_ERR("Failed(%d) to set rtc", ret);
 		return ret;
 	}
 
@@ -84,22 +76,22 @@ int dpaa2_timesync_adjust_time(struct rte_eth_dev *dev, int64_t delta)
 {
 	uint64_t ns;
 	int ret = 0;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 
-	RTE_SET_USED(dev);
+	if (!priv->rtc_handle)
+		return -ENODEV;
 
-	ret = dprtc_get_time(&dprtc_dev->dprtc, CMD_PRI_LOW,
-			     dprtc_dev->token, &ns);
+	ret = rte_dpaa2_dprtc_get_time(priv->rtc_handle, &ns);
 	if (ret) {
-		DPAA2_PMD_ERR("dprtc_get_time failed ret: %d", ret);
+		DPAA2_PMD_ERR("Failed(%d) to get rtc", ret);
 		return ret;
 	}
 
 	ns += delta;
 
-	ret = dprtc_set_time(&dprtc_dev->dprtc, CMD_PRI_LOW,
-			     dprtc_dev->token, ns);
+	ret = rte_dpaa2_dprtc_set_time(priv->rtc_handle, ns);
 	if (ret) {
-		DPAA2_PMD_ERR("dprtc_set_time failed ret: %d", ret);
+		DPAA2_PMD_ERR("Failed(%d) to set rtc", ret);
 		return ret;
 	}
 
@@ -130,55 +122,3 @@ int dpaa2_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
 	*timestamp = rte_ns_to_timespec(priv->rx_timestamp);
 	return 0;
 }
-
-#if defined(RTE_LIBRTE_IEEE1588)
-static int
-dpaa2_create_dprtc_device(int vdev_fd __rte_unused,
-	struct vfio_device_info *obj_info __rte_unused,
-	struct rte_dpaa2_device *obj)
-{
-	struct dprtc_attr attr;
-	int ret, dprtc_id = obj->object_id;
-
-	PMD_INIT_FUNC_TRACE();
-
-	/* Allocate DPAA2 dprtc handle */
-	dprtc_dev = rte_malloc(NULL, sizeof(struct dpaa2_dprtc_dev), 0);
-	if (!dprtc_dev) {
-		DPAA2_PMD_ERR("Memory allocation failed for DPRTC Device");
-		return -1;
-	}
-
-	/* Open the dprtc object */
-	dprtc_dev->dprtc.regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
-	ret = dprtc_open(&dprtc_dev->dprtc, CMD_PRI_LOW, dprtc_id,
-			  &dprtc_dev->token);
-	if (ret) {
-		DPAA2_PMD_ERR("Unable to open dprtc object: err(%d)", ret);
-		goto init_err;
-	}
-
-	ret = dprtc_get_attributes(&dprtc_dev->dprtc, CMD_PRI_LOW,
-				    dprtc_dev->token, &attr);
-	if (ret) {
-		DPAA2_PMD_ERR("Unable to get dprtc attr: err(%d)", ret);
-		goto init_err;
-	}
-
-	dprtc_dev->dprtc_id = dprtc_id;
-
-	return 0;
-
-init_err:
-	rte_free(dprtc_dev);
-
-	return -1;
-}
-
-static struct rte_dpaa2_object rte_dpaa2_dprtc_obj = {
-	.dev_type = DPAA2_DPRTC,
-	.create = dpaa2_create_dprtc_device,
-};
-
-RTE_PMD_REGISTER_DPAA2_OBJECT(dprtc, rte_dpaa2_dprtc_obj);
-#endif
diff --git a/drivers/net/dpaa2/meson.build b/drivers/net/dpaa2/meson.build
index 618cea1123..9e33819827 100644
--- a/drivers/net/dpaa2/meson.build
+++ b/drivers/net/dpaa2/meson.build
@@ -17,7 +17,6 @@ sources = files(
         'dpaa2_recycle.c',
         'dpaa2_rxtx.c',
         'dpaa2_ptp.c',
-        'mc/dprtc.c',
         'mc/dpkg.c',
         'mc/dpdmux.c',
         'mc/dpni.c',
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B45606A33A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=cI1qXaDI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A8E9040E1F;
	Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id D4D6440150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:49 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id A224160000B2;
 Thu, 10 Dec 2026 13:29:49 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TspBeJYDTvzA; Thu, 10 Dec 2026 13:29:47 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 639F060000BE;
 Thu, 10 Dec 2026 13:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 639F060000BE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905787;
 bh=7eVLAg4AN9HmgyC5tlFE5zduVK1G3yZNNVMUR66xD9E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=cI1qXaDICsldY8xmRw9/6drCynyuC5GZuOBWAsgYnvZYiQZ/BB/1hRetzhy1zC3f9
 vCx2EtDnu/q8sH2g4aFeFGjGMUAsS9D+sqj5xUB1LE6IgykiOhwhgPMCen0FFgjGd6
 iFYRDCN9TC+7dyvwrE51sC+VQe0FE7rQ5Kb6ghE6VSwTVqir8ut5iImv5czIZ37WtT
 Jtnu2u/BCWFpfbJWZLhmYEE7Ur9efI3lj6i2Svsy6EYDSlYL/D+vE+0CmNTZG+f5sZ
 VaXmvkglepNbJRmSbV5nfiVOIMckpw4MXOsEaVIbvPW6VJAp68TscXA5l/fomC5Ny7
 f077bFiKGh29w==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 842131800224;
 Thu, 10 Dec 2026 20:29:46 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 02/60] drivers: centralize DPAA2 MC and SoC information
Date: Thu, 10 Dec 2026 17:58:43 +0530
Message-ID: <20261210122942.1609436-3-prashant.gupta_3@nxp.com>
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

Cache MC firmware, SVR and PVR information in process-local bus data
during MCP setup. Reuse it for firmware reporting and MAC statistics
setup.

Move core/cluster topology initialization out of DPIO and preserve the
LS208x fallback. Replace the global SoC family with primary-initialized
PMD caches and QBMan descriptor data.

Keep MC compatibility checks primary-only and unmap the MCP region
when information retrieval fails.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/bus_fslmc_driver.h          |  20 +++
 drivers/bus/fslmc/fslmc_bus.c                 |   4 +-
 drivers/bus/fslmc/fslmc_vfio.c                | 133 +++++++++++++-----
 drivers/bus/fslmc/fslmc_vfio.h                |   7 +
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |  87 +++---------
 drivers/bus/fslmc/private.h                   |   3 +-
 .../bus/fslmc/qbman/include/fsl_qbman_base.h  |   4 +-
 .../fslmc/qbman/include/fsl_qbman_portal.h    |   6 +-
 drivers/bus/fslmc/qbman/qbman_portal.c        |   5 +-
 drivers/bus/fslmc/qbman/qbman_sys.h           |   9 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |   9 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h     |   1 +
 drivers/dma/dpaa2/dpaa2_qdma.c                |   8 +-
 drivers/dma/dpaa2/dpaa2_qdma.h                |   3 +-
 drivers/net/dpaa2/dpaa2_ethdev.c              |  46 +++---
 drivers/net/dpaa2/dpaa2_ethdev.h              |   4 +-
 drivers/net/dpaa2/dpaa2_flow.c                |   4 +-
 drivers/net/dpaa2/dpaa2_recycle.c             |  14 +-
 drivers/net/dpaa2/dpaa2_rxtx.c                |  51 +++----
 drivers/net/dpaa2/dpaa2_tm.c                  |   2 +-
 20 files changed, 229 insertions(+), 191 deletions(-)

diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index 474ae2da81..9c4182a42f 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -32,6 +32,7 @@
 #include <rte_mbuf_dyn.h>
 
 #include <fslmc_vfio.h>
+#include <mc/fsl_dpmng.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -87,6 +88,24 @@ enum rte_dpaa2_dev_type {
 	DPAA2_DEVTYPE_MAX,
 };
 
+struct rte_fslmc_bus_info {
+	struct mc_version mc_rev;
+	uint32_t svr;
+	uint32_t pvr;
+};
+
+/**
+ * Get the SoC family with revision and variant bits masked out.
+ *
+ * @param svr
+ *   Full system version register value.
+ * @return
+ *   SoC family.
+ */
+__rte_internal
+uint32_t
+rte_fslmc_get_svr_family(uint32_t svr);
+
 /**
  * A structure describing a DPAA2 device.
  */
@@ -100,6 +119,7 @@ struct rte_dpaa2_device {
 	char ep_name[RTE_DEV_NAME_MAX_LEN];
 	struct rte_intr_handle *intr_handle; /**< Interrupt handle */
 	char name[RTE_DEV_NAME_MAX_LEN];
+	const struct rte_fslmc_bus_info *bus_info;
 	bool control_initialized; /**< Control-device setup completed. */
 };
 
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index 7a4f1a96eb..c0f6987311 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -31,6 +31,7 @@
 
 struct rte_bus rte_fslmc_bus;
 static int fslmc_bus_device_count[DPAA2_DEVTYPE_MAX];
+static struct rte_fslmc_bus_info fslmc_bus_info;
 static struct rte_dpaa2_object_list fslmc_control_handlers =
 	TAILQ_HEAD_INITIALIZER(fslmc_control_handlers);
 
@@ -269,6 +270,7 @@ fslmc_scan_one_device(char *dev_name)
 	}
 	dev->device.name = dev->name;
 	dev->device.devargs = rte_bus_find_devargs(&rte_fslmc_bus, dev_name);
+	dev->bus_info = &fslmc_bus_info;
 
 	switch (dev_type) {
 	case DPAA2_ETH:
@@ -633,7 +635,7 @@ fslmc_bus_process_ctrldevs(void)
 		dev = RTE_BUS_DEVICE(rte_dev, *dev);
 		if (dev->dev_type != DPAA2_MPORTAL)
 			continue;
-		ret = fslmc_vfio_process_mcp(dev);
+		ret = fslmc_vfio_process_mcp(dev, &fslmc_bus_info);
 		if (ret) {
 			DPAA2_BUS_ERR("Unable to map MC Portal");
 			return ret;
diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 91a83676a2..93d4dd7d99 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -122,6 +122,42 @@ enum {
 	FSLMC_VFIO_SOCKET_REQ_MEM
 };
 
+#define DPAA2_SVR_MASK 0xffff0000
+
+struct fslmc_soc_type {
+	uint32_t svr;
+	uint32_t cluster_base;
+	uint32_t cluster_size;
+};
+
+static const struct fslmc_soc_type s_soc_type[] = {
+	{ SVR_LS2080A, 4, 2 },
+	{ SVR_LS2088A, 4, 2 },
+	{ SVR_LS1080A, 2, 4 },
+	{ SVR_LX2160A, 0, 2 },
+};
+
+int
+fslmc_vfio_core_cluster_sdest(uint32_t cpu_id, uint32_t svr)
+{
+	size_t i;
+	uint32_t cluster_base = 0, cluster_size = 0;
+
+	for (i = 0; i < RTE_DIM(s_soc_type); i++) {
+		if ((svr & DPAA2_SVR_MASK) == s_soc_type[i].svr) {
+			cluster_base = s_soc_type[i].cluster_base;
+			cluster_size = s_soc_type[i].cluster_size;
+			break;
+		}
+	}
+	if (!cluster_size) {
+		DPAA2_BUS_ERR("Invalid SoC type(0x%08x)", svr);
+		return -ENODEV;
+	}
+
+	return cluster_base + cpu_id / cluster_size;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_get_mcp_ptr)
 void *
 dpaa2_get_mcp_ptr(int portal_idx)
@@ -132,6 +168,13 @@ dpaa2_get_mcp_ptr(int portal_idx)
 		return NULL;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_get_svr_family)
+uint32_t
+rte_fslmc_get_svr_family(uint32_t svr)
+{
+	return svr & DPAA2_SVR_MASK;
+}
+
 static uint64_t
 fslmc_io_virt2phy(const void *virtaddr)
 {
@@ -190,6 +233,44 @@ fslmc_io_virt2phy(const void *virtaddr)
 	return RTE_BAD_IOVA;
 }
 
+static int
+fslmc_vfio_get_bus_info(void *regs, struct rte_fslmc_bus_info *bus_info)
+{
+	struct fsl_mc_io mc_io = {0};
+	struct mc_version mc_ver_info = {0};
+	struct mc_soc_version mc_plat_info;
+	int ret;
+
+	mc_io.regs = regs;
+	ret = mc_get_version(&mc_io, CMD_PRI_LOW, &mc_ver_info);
+	if (ret) {
+		DPAA2_BUS_ERR("Failed(%d) to obtain MC version.", ret);
+		return ret;
+	}
+	DPAA2_BUS_INFO("MC version is %" PRIu32 ".%" PRIu32 ".%" PRIu32 ".",
+		mc_ver_info.major, mc_ver_info.minor, mc_ver_info.revision);
+
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY &&
+	    (mc_ver_info.major != MC_VER_MAJOR || mc_ver_info.minor < MC_VER_MINOR)) {
+		DPAA2_BUS_ERR("Incompatible MC version %" PRIu32 ".%" PRIu32 ".%" PRIu32
+			": major != %d or minor < %d",
+			mc_ver_info.major, mc_ver_info.minor, mc_ver_info.revision,
+			MC_VER_MAJOR, MC_VER_MINOR);
+		return -EINVAL;
+	}
+
+	ret = mc_get_soc_version(&mc_io, CMD_PRI_LOW, &mc_plat_info);
+	if (ret) {
+		DPAA2_BUS_ERR("Unable to get SoC version err:%d", ret);
+		return ret;
+	}
+
+	bus_info->mc_rev = mc_ver_info;
+	bus_info->svr = mc_plat_info.svr;
+	bus_info->pvr = mc_plat_info.pvr;
+	return 0;
+}
+
 static const char *
 fslmc_vfio_get_group_name(void)
 {
@@ -1368,9 +1449,10 @@ fslmc_vfio_release_device(const char *dev_addr)
 	return ret;
 }
 
-static intptr_t vfio_map_mcp_obj(const char *mcp_obj)
+static void *
+fslmc_vfio_map_mcp_obj(const char *mcp_obj, size_t *map_size)
 {
-	intptr_t v_addr = (intptr_t)MAP_FAILED;
+	void *v_addr = MAP_FAILED;
 	int32_t ret, mc_fd;
 	struct vfio_group_status status = { .argsz = sizeof(status) };
 
@@ -1386,9 +1468,11 @@ static intptr_t vfio_map_mcp_obj(const char *mcp_obj)
 		goto MC_FAILURE;
 	}
 
-	v_addr = (size_t)mmap(NULL, reg_info.size,
+	v_addr = mmap(NULL, reg_info.size,
 		PROT_WRITE | PROT_READ, MAP_SHARED,
 		mc_fd, reg_info.offset);
+	if (v_addr != MAP_FAILED)
+		*map_size = reg_info.size;
 
 MC_FAILURE:
 	close(mc_fd);
@@ -1565,12 +1649,11 @@ fslmc_vfio_dev_close(struct rte_dpaa2_device *dev)
 }
 
 int
-fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev)
+fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev, struct rte_fslmc_bus_info *bus_info)
 {
 	int ret;
-	intptr_t v_addr;
-	struct fsl_mc_io dpmng  = {0};
-	struct mc_version mc_ver_info = {0};
+	void *v_addr = MAP_FAILED;
+	size_t map_size = 0;
 
 	rte_mcp_ptr_list = malloc(sizeof(void *) * (MC_PORTAL_INDEX + 1));
 	if (!rte_mcp_ptr_list) {
@@ -1579,45 +1662,23 @@ fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev)
 		goto cleanup;
 	}
 
-	v_addr = vfio_map_mcp_obj(dev->device.name);
-	if (v_addr == (intptr_t)MAP_FAILED) {
+	v_addr = fslmc_vfio_map_mcp_obj(dev->device.name, &map_size);
+	if (v_addr == MAP_FAILED) {
 		DPAA2_BUS_ERR("Error mapping region (errno = %d)", errno);
 		ret = -1;
 		goto cleanup;
 	}
 
-	/* check the MC version compatibility */
-	dpmng.regs = (void *)v_addr;
-
-	/* In case of secondary processes, MC version check is no longer
-	 * required.
-	 */
-	if (rte_eal_process_type() == RTE_PROC_SECONDARY) {
-		rte_mcp_ptr_list[MC_PORTAL_INDEX] = (void *)v_addr;
-		return 0;
-	}
-
-	if (mc_get_version(&dpmng, CMD_PRI_LOW, &mc_ver_info)) {
-		DPAA2_BUS_ERR("Unable to obtain MC version");
-		ret = -1;
-		goto cleanup;
-	}
-
-	if ((mc_ver_info.major != MC_VER_MAJOR) ||
-	    (mc_ver_info.minor < MC_VER_MINOR)) {
-		DPAA2_BUS_ERR("DPAA2 MC version not compatible!"
-			      " Expected %d.%d.x, Detected %d.%d.%d",
-			      MC_VER_MAJOR, MC_VER_MINOR,
-			      mc_ver_info.major, mc_ver_info.minor,
-			      mc_ver_info.revision);
-		ret = -1;
+	ret = fslmc_vfio_get_bus_info(v_addr, bus_info);
+	if (ret)
 		goto cleanup;
-	}
-	rte_mcp_ptr_list[MC_PORTAL_INDEX] = (void *)v_addr;
+	rte_mcp_ptr_list[MC_PORTAL_INDEX] = v_addr;
 
 	return 0;
 
 cleanup:
+	if (v_addr != MAP_FAILED && munmap(v_addr, map_size))
+		DPAA2_BUS_ERR("Unable to unmap MC portal: %s", strerror(errno));
 	if (rte_mcp_ptr_list) {
 		free(rte_mcp_ptr_list);
 		rte_mcp_ptr_list = NULL;
diff --git a/drivers/bus/fslmc/fslmc_vfio.h b/drivers/bus/fslmc/fslmc_vfio.h
index 19ee834bbb..766d91bbd9 100644
--- a/drivers/bus/fslmc/fslmc_vfio.h
+++ b/drivers/bus/fslmc/fslmc_vfio.h
@@ -14,6 +14,11 @@
 /* Pathname of FSL-MC devices directory. */
 #define SYSFS_FSL_MC_DEVICES	"/sys/bus/fsl-mc/devices"
 
+#define SVR_LS1080A	0x87030000
+#define SVR_LS2080A	0x87010000
+#define SVR_LS2088A	0x87090000
+#define SVR_LX2160A	0x87360000
+
 __rte_internal
 int rte_dpaa2_intr_enable(struct rte_intr_handle *intr_handle, int index);
 
@@ -24,4 +29,6 @@ int rte_dpaa2_vfio_setup_intr(struct rte_intr_handle *intr_handle,
 			      int vfio_dev_fd,
 			      int num_irqs);
 
+int fslmc_vfio_core_cluster_sdest(uint32_t cpu_id, uint32_t svr);
+
 #endif /* _FSLMC_VFIO_H_ */
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 2e8c660acf..15052623c7 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2022 NXP
+ *   Copyright 2016-2022,2026 NXP
  *
  */
 #include <uapi/linux/vfio.h>
@@ -39,7 +39,6 @@
 #include <bus_fslmc_driver.h>
 #include "dpaa2_hw_pvt.h"
 #include "dpaa2_hw_dpio.h"
-#include <mc/fsl_dpmng.h>
 
 #ifndef TAILQ_FOREACH_SAFE
 #define	TAILQ_FOREACH_SAFE(var, head, field, tvar)			\
@@ -63,10 +62,6 @@ static struct dpio_dev_list dpio_dev_list
 	= TAILQ_HEAD_INITIALIZER(dpio_dev_list); /*!< DPIO device list */
 static uint32_t io_space_count;
 
-/* Variable to store DPAA2 platform type */
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_svr_family)
-uint32_t dpaa2_svr_family;
-
 /* Variable to store DPAA2 DQRR size */
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dqrr_size)
 uint8_t dpaa2_dqrr_size;
@@ -77,31 +72,6 @@ uint8_t dpaa2_eqcr_size;
 /* Variable to hold the portal_key, once created.*/
 static pthread_key_t dpaa2_portal_key;
 
-/*Stashing Macros default for LS208x*/
-static int dpaa2_core_cluster_base = 0x04;
-static int dpaa2_cluster_sz = 2;
-
-/* For LS208X platform There are four clusters with following mapping:
- * Cluster 1 (ID = x04) : CPU0, CPU1;
- * Cluster 2 (ID = x05) : CPU2, CPU3;
- * Cluster 3 (ID = x06) : CPU4, CPU5;
- * Cluster 4 (ID = x07) : CPU6, CPU7;
- */
-/* For LS108X platform There are two clusters with following mapping:
- * Cluster 1 (ID = x02) : CPU0, CPU1, CPU2, CPU3;
- * Cluster 2 (ID = x03) : CPU4, CPU5, CPU6, CPU7;
- */
-/* For LX2160 platform There are four clusters with following mapping:
- * Cluster 1 (ID = x00) : CPU0, CPU1;
- * Cluster 2 (ID = x01) : CPU2, CPU3;
- * Cluster 3 (ID = x02) : CPU4, CPU5;
- * Cluster 4 (ID = x03) : CPU6, CPU7;
- * Cluster 1 (ID = x04) : CPU8, CPU9;
- * Cluster 2 (ID = x05) : CPU10, CP11;
- * Cluster 3 (ID = x06) : CPU12, CPU13;
- * Cluster 4 (ID = x07) : CPU14, CPU15;
- */
-
 static struct dpaa2_dpio_dev *get_dpio_dev_from_id(int32_t dpio_id)
 {
 	struct dpaa2_dpio_dev *dpio_dev = NULL;
@@ -141,14 +111,6 @@ dpaa2_get_core_id(void)
 	return cpu_id;
 }
 
-static int
-dpaa2_core_cluster_sdest(int cpu_id)
-{
-	int x = cpu_id / dpaa2_cluster_sz;
-
-	return dpaa2_core_cluster_base + x;
-}
-
 static void
 dpaa2_affine_dpio_intr_to_respective_core(int32_t dpio_id, int cpu_id)
 {
@@ -303,19 +265,19 @@ static int
 dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id, bool ethrx)
 {
 	int sdest, ret;
+	const struct qbman_swp_desc *desc = qbman_swp_get_desc(dpio_dev->sw_portal);
 
-	/* Set the STASH Destination depending on Current CPU ID.
-	 * Valid values of SDEST are 4,5,6,7. Where,
-	 */
-	sdest = dpaa2_core_cluster_sdest(cpu_id);
+	sdest = fslmc_vfio_core_cluster_sdest(cpu_id, desc->soc_family);
 	DPAA2_BUS_DEBUG("Portal= %d  CPU= %u SDEST= %d",
 			dpio_dev->index, cpu_id, sdest);
+	if (sdest < 0)
+		return sdest;
 
 	ret = dpio_set_stashing_destination(dpio_dev->dpio, CMD_PRI_LOW,
 					    dpio_dev->token, sdest);
 	if (ret) {
 		DPAA2_BUS_ERR("%d ERROR in SDEST",  ret);
-		return -1;
+		return ret;
 	}
 
 #ifdef RTE_EVENT_DPAA2
@@ -384,7 +346,7 @@ static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(bool ethrx)
 	cpu_id = dpaa2_get_core_id();
 	if (cpu_id < 0) {
 		DPAA2_BUS_WARN("Thread not affined to a single core");
-		if (dpaa2_svr_family != SVR_LX2160A)
+		if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A)
 			qbman_swp_update(dpio_dev->sw_portal, 1);
 	} else {
 		ret = dpaa2_configure_stashing(dpio_dev, cpu_id, ethrx);
@@ -495,6 +457,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 	struct qbman_swp_desc p_des;
 	struct dpio_attr attr;
 	int ret, object_id = obj->object_id;
+	uint32_t soc_family = rte_fslmc_get_svr_family(obj->bus_info->svr);
 
 	if (obj_info->num_regions < NUM_DPIO_REGIONS) {
 		DPAA2_BUS_ERR("Not sufficient number of DPIO regions");
@@ -552,34 +515,15 @@ dpaa2_create_dpio_device(int vdev_fd,
 		goto err;
 	}
 
-	/* find the SoC type for the first time */
-	if (!dpaa2_svr_family) {
-		struct mc_soc_version mc_plat_info = {0};
-
-		if (mc_get_soc_version(dpio_dev->dpio,
-				       CMD_PRI_LOW, &mc_plat_info)) {
-			DPAA2_BUS_ERR("Unable to get SoC version information");
-		} else if ((mc_plat_info.svr & 0xffff0000) == SVR_LS1080A) {
-			dpaa2_core_cluster_base = 0x02;
-			dpaa2_cluster_sz = 4;
-			DPAA2_BUS_DEBUG("LS108x (A53) Platform Detected");
-		} else if ((mc_plat_info.svr & 0xffff0000) == SVR_LX2160A) {
-			dpaa2_core_cluster_base = 0x00;
-			dpaa2_cluster_sz = 2;
-			DPAA2_BUS_DEBUG("LX2160 Platform Detected");
-		}
-		dpaa2_svr_family = (mc_plat_info.svr & 0xffff0000);
-
-		if (dpaa2_svr_family == SVR_LX2160A) {
-			dpaa2_dqrr_size = DPAA2_LX2_DQRR_RING_SIZE;
-			dpaa2_eqcr_size = DPAA2_LX2_EQCR_RING_SIZE;
-		} else {
-			dpaa2_dqrr_size = DPAA2_DQRR_RING_SIZE;
-			dpaa2_eqcr_size = DPAA2_EQCR_RING_SIZE;
-		}
+	if (soc_family == SVR_LX2160A) {
+		dpaa2_dqrr_size = DPAA2_LX2_DQRR_RING_SIZE;
+		dpaa2_eqcr_size = DPAA2_LX2_EQCR_RING_SIZE;
+	} else {
+		dpaa2_dqrr_size = DPAA2_DQRR_RING_SIZE;
+		dpaa2_eqcr_size = DPAA2_EQCR_RING_SIZE;
 	}
 
-	if (dpaa2_svr_family == SVR_LX2160A)
+	if (soc_family == SVR_LX2160A)
 		reg_info.index = DPAA2_SWP_CENA_MEM_REGION;
 	else
 		reg_info.index = DPAA2_SWP_CENA_REGION;
@@ -612,6 +556,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 	p_des.cinh_bar = (void *)(dpio_dev->qbman_portal_ci_paddr);
 	p_des.irq = -1;
 	p_des.qman_version = attr.qbman_version;
+	p_des.soc_family = soc_family;
 	p_des.eqcr_mode = qman_eqcr_vb_ring;
 	p_des.cena_access_mode = qman_cena_fastest_access;
 
diff --git a/drivers/bus/fslmc/private.h b/drivers/bus/fslmc/private.h
index fa9ae62a62..cc2f8f2477 100644
--- a/drivers/bus/fslmc/private.h
+++ b/drivers/bus/fslmc/private.h
@@ -12,7 +12,8 @@
 extern struct rte_bus rte_fslmc_bus;
 
 int fslmc_vfio_setup_group(void);
-int fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev);
+int fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev,
+	struct rte_fslmc_bus_info *bus_info);
 int fslmc_vfio_setup_device(const char *dev_addr, int *vfio_dev_fd,
 	struct vfio_device_info *device_info);
 int fslmc_vfio_release_device(const char *dev_addr);
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
index 7528b610e1..194c87c706 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  * Copyright (C) 2014 Freescale Semiconductor, Inc.
- * Copyright 2017-2024 NXP
+ * Copyright 2017-2024,2026 NXP
  *
  */
 #ifndef _FSL_QBMAN_BASE_H
@@ -50,6 +50,7 @@ enum qbman_cena_access_mode {
  * @irq: -1 if unused (or unassigned)
  * @idx: SWPs within a QBMan are indexed. -1 if opaque to the user.
  * @qman_version: the qman version.
+ * @soc_family: SoC family used to select platform-specific portal access.
  * @eqcr_mode: Select the eqcr mode, currently only valid bit ring mode and
  * valid bit array mode are supported.
  * @cena_access_mode: Mode used to access the CENA region, direct
@@ -69,6 +70,7 @@ struct qbman_swp_desc {
 	int irq;
 	int idx;
 	uint32_t qman_version;
+	uint32_t soc_family;
 	enum qbman_eqcr_mode eqcr_mode;
 	enum qbman_cena_access_mode cena_access_mode;
 };
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
index b9e7789766..5414637fff 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  * Copyright (C) 2014 Freescale Semiconductor, Inc.
- * Copyright 2015-2020 NXP
+ * Copyright 2015-2020,2026 NXP
  *
  */
 #ifndef _FSL_QBMAN_PORTAL_H
@@ -15,9 +15,6 @@
 #define SVR_LS2088A	0x87090000
 #define SVR_LX2160A	0x87360000
 
-/* Variable to store DPAA2 platform type */
-extern uint32_t dpaa2_svr_family;
-
 /**
  * DOC - QBMan portal APIs to implement the following functions:
  * - Initialize and destroy Software portal object.
@@ -73,6 +70,7 @@ void qbman_swp_invalidate(struct qbman_swp *p);
  *
  * Return the descriptor for this portal.
  */
+__rte_internal
 const struct qbman_swp_desc *qbman_swp_get_desc(struct qbman_swp *p);
 
 	/**************/
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.c b/drivers/bus/fslmc/qbman/qbman_portal.c
index 7b666d4ef9..686cc73910 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.c
+++ b/drivers/bus/fslmc/qbman/qbman_portal.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  * Copyright (C) 2014-2016 Freescale Semiconductor, Inc.
- * Copyright 2018-2020,2023-2024 NXP
+ * Copyright 2018-2020,2023-2024,2026 NXP
  *
  */
 
@@ -327,7 +327,7 @@ struct qbman_swp *qbman_swp_init(const struct qbman_swp_desc *d)
 		qbman_swp_release_ptr = qbman_swp_release_mem_back;
 	}
 
-	if (dpaa2_svr_family == SVR_LS1080A) {
+	if (d->soc_family == SVR_LS1080A) {
 		qbman_swp_enqueue_ring_mode_ptr =
 			qbman_swp_enqueue_ring_mode_cinh_read_direct;
 		qbman_swp_enqueue_multiple_ptr =
@@ -383,6 +383,7 @@ void qbman_swp_finish(struct qbman_swp *p)
 	free(p);
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_get_desc)
 const struct qbman_swp_desc *qbman_swp_get_desc(struct qbman_swp *p)
 {
 	return &p->desc;
diff --git a/drivers/bus/fslmc/qbman/qbman_sys.h b/drivers/bus/fslmc/qbman/qbman_sys.h
index 61f817c477..90c113cfbf 100644
--- a/drivers/bus/fslmc/qbman/qbman_sys.h
+++ b/drivers/bus/fslmc/qbman/qbman_sys.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  * Copyright (C) 2014-2016 Freescale Semiconductor, Inc.
- * Copyright 2019-2020 NXP
+ * Copyright 2019-2020,2026 NXP
  */
 /* qbman_sys_decl.h and qbman_sys.h are the two platform-specific files in the
  * driver. They are only included via qbman_private.h, which is itself a
@@ -443,9 +443,6 @@ static inline uint32_t qbman_set_swp_cfg(uint8_t max_fill, uint8_t wn,
 #define SVR_LS2088A	0x87090000
 #define SVR_LX2160A	0x87360000
 
-/* Variable to store DPAA2 platform type */
-extern uint32_t dpaa2_svr_family;
-
 static inline int qbman_swp_sys_init(struct qbman_swp_sys *s,
 				     const struct qbman_swp_desc *d,
 				     uint8_t dqrr_size)
@@ -494,7 +491,7 @@ static inline int qbman_swp_sys_init(struct qbman_swp_sys *s,
 			dccivac(s->addr_cena + i);
 	}
 
-	if (dpaa2_svr_family == SVR_LS1080A)
+	if (d->soc_family == SVR_LS1080A)
 		est = 0;
 
 	if (s->eqcr_mode == qman_eqcr_vb_array) {
@@ -571,7 +568,7 @@ static inline int qbman_swp_sys_update(struct qbman_swp_sys *s,
 			dccivac(s->addr_cena + i);
 	}
 
-	if (dpaa2_svr_family == SVR_LS1080A)
+	if (d->soc_family == SVR_LS1080A)
 		est = 0;
 
 	if (s->eqcr_mode == qman_eqcr_vb_array) {
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index d83698f1ad..44c711ef4a 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4255,7 +4255,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		/* Restoration window size = 256 frames */
 		ocfg.oprrws = 3;
 		/* Restoration window size = 512 frames for LX2 */
-		if (dpaa2_svr_family == SVR_LX2160A)
+		if (priv->svr_family == SVR_LX2160A)
 			ocfg.oprrws = 4;
 		/* Auto advance NESN window enabled */
 		ocfg.oa = 1;
@@ -4547,6 +4547,7 @@ cryptodev_dpaa2_sec_probe(struct rte_dpaa2_driver *dpaa2_drv __rte_unused,
 			  struct rte_dpaa2_device *dpaa2_dev)
 {
 	struct rte_cryptodev *cryptodev;
+	struct dpaa2_sec_dev_private *priv;
 	int retval;
 	struct rte_cryptodev_pmd_init_params init_params = {
 		.name = "",
@@ -4564,7 +4565,11 @@ cryptodev_dpaa2_sec_probe(struct rte_dpaa2_driver *dpaa2_drv __rte_unused,
 		return -ENOMEM;
 	}
 
-	if (dpaa2_svr_family == SVR_LX2160A)
+	priv = cryptodev->data->dev_private;
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+		priv->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
+
+	if (priv->svr_family == SVR_LX2160A)
 		rta_set_sec_era(RTA_SEC_ERA_10);
 	else
 		rta_set_sec_era(RTA_SEC_ERA_8);
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h b/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
index 913c91ebc2..bb97dd6dfc 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
@@ -28,6 +28,7 @@ struct dpaa2_sec_dev_private {
 	void *mc_portal; /**< MC Portal for configuring this device */
 	void *hw; /**< Hardware handle for this device.Used by NADK framework */
 	int32_t hw_id; /**< An unique ID of this device instance */
+	uint32_t svr_family;
 	int32_t vfio_fd; /**< File descriptor received via VFIO */
 	uint16_t token; /**< Token required by DPxxx objects */
 	unsigned int max_nb_queue_pairs;
diff --git a/drivers/dma/dpaa2/dpaa2_qdma.c b/drivers/dma/dpaa2/dpaa2_qdma.c
index 8d10edfd04..86ddd57263 100644
--- a/drivers/dma/dpaa2/dpaa2_qdma.c
+++ b/drivers/dma/dpaa2/dpaa2_qdma.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2024 NXP
+ * Copyright 2018-2024,2026 NXP
  */
 
 #include <rte_eal.h>
@@ -1650,14 +1650,18 @@ dpaa2_dpdmai_dev_uninit(struct rte_dma_dev *dev)
 static int
 dpaa2_dpdmai_dev_init(struct rte_dma_dev *dev, uint32_t dpdmai_id)
 {
+	const struct rte_dpaa2_device *dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *dpaa2_dev);
 	struct dpaa2_dpdmai_dev *dpdmai_dev = dev->data->dev_private;
 	struct dpdmai_attr attr;
 	int ret, err;
 
 	DPAA2_QDMA_FUNC_TRACE();
 
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+		dpdmai_dev->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
+
 	if (!dpaa2_coherent_no_alloc_cache) {
-		if (dpaa2_svr_family == SVR_LX2160A) {
+		if (dpdmai_dev->svr_family == SVR_LX2160A) {
 			dpaa2_coherent_no_alloc_cache =
 				DPAA2_LX2_COHERENT_NO_ALLOCATE_CACHE;
 			dpaa2_coherent_alloc_cache =
diff --git a/drivers/dma/dpaa2/dpaa2_qdma.h b/drivers/dma/dpaa2/dpaa2_qdma.h
index e2d2eb4fa8..c5d75bbfaf 100644
--- a/drivers/dma/dpaa2/dpaa2_qdma.h
+++ b/drivers/dma/dpaa2/dpaa2_qdma.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2024 NXP
+ * Copyright 2018-2024,2026 NXP
  */
 
 #ifndef _DPAA2_QDMA_H_
@@ -239,6 +239,7 @@ struct dpaa2_dpdmai_dev {
 	TAILQ_ENTRY(dpaa2_qdma_device) next;
 	/** HW ID for DPDMAI object */
 	uint32_t dpdmai_id;
+	uint32_t svr_family;
 	/** Tocken of this device */
 	uint16_t token;
 	/** Number of queue in this DPDMAI device */
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index b3a725c0ea..e41db161be 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- * Copyright 2016-2025 NXP
+ * Copyright 2016-2026 NXP
  */
 
 #include <time.h>
@@ -330,24 +330,15 @@ dpaa2_fw_version_get(struct rte_eth_dev *dev,
 	char *fw_version, size_t fw_size)
 {
 	int ret;
-	struct fsl_mc_io *dpni = dev->process_private;
-	struct mc_soc_version mc_plat_info = {0};
-	struct mc_version mc_ver_info = {0};
+	const struct rte_dpaa2_device *dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *dpaa2_dev);
+	const struct rte_fslmc_bus_info *bus_info = dpaa2_dev->bus_info;
 
 	PMD_INIT_FUNC_TRACE();
 
-	if (mc_get_soc_version(dpni, CMD_PRI_LOW, &mc_plat_info))
-		DPAA2_PMD_WARN("\tmc_get_soc_version failed");
-
-	if (mc_get_version(dpni, CMD_PRI_LOW, &mc_ver_info))
-		DPAA2_PMD_WARN("\tmc_get_version failed");
-
 	ret = snprintf(fw_version, fw_size,
-		       "%x-%d.%d.%d",
-		       mc_plat_info.svr,
-		       mc_ver_info.major,
-		       mc_ver_info.minor,
-		       mc_ver_info.revision);
+		"SVR(0x%08x)-mc(%u.%u.%u)", bus_info->svr,
+		bus_info->mc_rev.major, bus_info->mc_rev.minor,
+		bus_info->mc_rev.revision);
 	if (ret < 0)
 		return -EINVAL;
 
@@ -424,7 +415,7 @@ static uint32_t dpaa2_dev_get_speed_capability(struct rte_eth_dev *dev)
 	speed_capa = RTE_ETH_LINK_SPEED_1G | RTE_ETH_LINK_SPEED_2_5G |
 		RTE_ETH_LINK_SPEED_10G;
 
-	if (dpaa2_svr_family == SVR_LX2160A)
+	if (priv->svr_family == SVR_LX2160A)
 		speed_capa |= RTE_ETH_LINK_SPEED_25G | RTE_ETH_LINK_SPEED_40G |
 			RTE_ETH_LINK_SPEED_50G | RTE_ETH_LINK_SPEED_100G;
 
@@ -863,7 +854,7 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 	 * stashing. For LX2 this is fixed in hardware and thus hash result and
 	 * parse results can be received in FD using this option.
 	 */
-	if (dpaa2_svr_family == SVR_LX2160A) {
+	if (priv->svr_family == SVR_LX2160A) {
 		ret = dpni_set_offload(dpni, CMD_PRI_LOW, priv->token,
 				       DPNI_FLCTYPE_HASH, true);
 		if (ret) {
@@ -1037,7 +1028,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 
 	/*if ls2088 or rev2 device, enable the stashing */
 
-	if ((dpaa2_svr_family & 0xffff0000) != SVR_LS2080A) {
+	if (priv->svr_family != SVR_LS2080A) {
 		options |= DPNI_QUEUE_OPT_FLC;
 		cfg.flc.stash_control = true;
 		dpaa2_flc_stashing_clear_all(&cfg.flc.value);
@@ -1050,7 +1041,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 				&cfg.flc.value);
 			dpaa2_q->data_stashing_off = 0;
 		}
-		if ((dpaa2_svr_family & 0xffff0000) != SVR_LX2160A) {
+		if (priv->svr_family != SVR_LX2160A) {
 			dpaa2_flc_stashing_set(DPAA2_FLC_ANNO_STASHING, 1,
 				&cfg.flc.value);
 		}
@@ -2869,7 +2860,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		/* Restoration window size = 256 frames */
 		ocfg.oprrws = 3;
 		/* Restoration window size = 512 frames for LX2 */
-		if (dpaa2_svr_family == SVR_LX2160A)
+		if (eth_priv->svr_family == SVR_LX2160A)
 			ocfg.oprrws = 4;
 		/* Auto advance NESN window enabled */
 		ocfg.oa = 1;
@@ -3498,6 +3489,8 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, *dpaa2_dev);
 
+	priv->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
+	priv->mc_rev = dpaa2_dev->bus_info->mc_rev;
 	hw_id = dpaa2_dev->object_id;
 	ret = dpni_open(dpni_dev, CMD_PRI_LOW, hw_id, &priv->token);
 	if (ret) {
@@ -3748,15 +3741,10 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	priv->speed_capa = dpaa2_dev_get_speed_capability(eth_dev);
 
 	/* mac_statistics supported on MC version > 10.39.0 */
-	{
-		struct mc_version mc_ver_info = {0};
-
-		if (!mc_get_version(dpni_dev, CMD_PRI_LOW, &mc_ver_info) &&
-		    mc_ver_info.major >= MC_VER_MAJOR &&
-		    mc_ver_info.minor >= MC_VER_MINOR &&
-		    mc_ver_info.revision > 0)
-			dpaa2_dev_mac_setup_stats(eth_dev);
-	}
+	if (priv->mc_rev.major >= MC_VER_MAJOR &&
+		priv->mc_rev.minor >= MC_VER_MINOR &&
+		priv->mc_rev.revision > 0)
+		dpaa2_dev_mac_setup_stats(eth_dev);
 
 	return 0;
 init_err:
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index d467e7b695..b0ddde6a26 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2015-2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2025 NXP
+ *   Copyright 2016-2026 NXP
  *
  */
 
@@ -477,6 +477,8 @@ struct dpaa2_dev_priv {
 	uint32_t *cnt_idx_dma_mem;
 	uint64_t *cnt_values_dma_mem;
 	uint64_t cnt_idx_iova, cnt_values_iova;
+	struct mc_version mc_rev;
+	uint32_t svr_family;
 
 	struct dpaa2_dev_flow *curr;
 	LIST_HEAD(, dpaa2_dev_flow) flows;
diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index 979ab4cae0..a17b5d7a71 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2022 NXP
+ * Copyright 2018-2022,2026 NXP
  */
 
 #include <sys/queue.h>
@@ -4489,7 +4489,7 @@ dpaa2_configure_flow_fs_action(struct dpaa2_dev_priv *priv,
 			dpaa2_flc_stashing_set(DPAA2_FLC_DATA_STASHING,
 				1, &flc);
 		}
-		if ((dpaa2_svr_family & 0xffff0000) != SVR_LX2160A) {
+		if (priv->svr_family != SVR_LX2160A) {
 			dpaa2_flc_stashing_set(DPAA2_FLC_ANNO_STASHING,
 				1, &flc);
 		}
diff --git a/drivers/net/dpaa2/dpaa2_recycle.c b/drivers/net/dpaa2/dpaa2_recycle.c
index 9b6ae3f515..6f3817e41f 100644
--- a/drivers/net/dpaa2/dpaa2_recycle.c
+++ b/drivers/net/dpaa2/dpaa2_recycle.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2019-2021 NXP
+ * Copyright 2019-2021,2026 NXP
  */
 
 #include <time.h>
@@ -631,13 +631,13 @@ dpaa2_dev_recycle_config(struct rte_eth_dev *eth_dev)
 		/** For dpmac-dpni connection,
 		 * try setting serdes loopback as recycle device at first.
 		 */
-		if (dpaa2_svr_family == SVR_LS2088A) {
+		if (priv->svr_family == SVR_LS2088A) {
 			ret = ls_serdes_eth_lpbk(dpaa2_dev->ep_object_id, 1);
 			if (!ret) {
 				priv->flags |= DPAA2_TX_SERDES_LOOPBACK_MODE;
 				return 0;
 			}
-		} else if (dpaa2_svr_family == SVR_LX2160A) {
+		} else if (priv->svr_family == SVR_LX2160A) {
 			ret = lx_serdes_eth_lpbk(dpaa2_dev->ep_object_id, 1);
 			if (!ret) {
 				priv->flags |= DPAA2_TX_SERDES_LOOPBACK_MODE;
@@ -645,7 +645,7 @@ dpaa2_dev_recycle_config(struct rte_eth_dev *eth_dev)
 			}
 		} else {
 			DPAA2_PMD_DEBUG("Serdes loopback not support SoC(0x%08x)",
-				dpaa2_svr_family);
+				priv->svr_family);
 		}
 
 		/** If serdes loopback is not supported for this mac,
@@ -690,7 +690,7 @@ dpaa2_dev_recycle_deconfig(struct rte_eth_dev *eth_dev)
 		return 0;
 
 	if (priv->flags & DPAA2_TX_SERDES_LOOPBACK_MODE) {
-		if (dpaa2_svr_family == SVR_LS2088A) {
+		if (priv->svr_family == SVR_LS2088A) {
 			ret = ls_serdes_eth_lpbk(dpaa2_dev->ep_object_id, 0);
 			if (ret) {
 				DPAA2_PMD_WARN("Error(%d) to disable Serdes loopback",
@@ -698,7 +698,7 @@ dpaa2_dev_recycle_deconfig(struct rte_eth_dev *eth_dev)
 			} else {
 				priv->flags &= ~DPAA2_TX_SERDES_LOOPBACK_MODE;
 			}
-		} else if (dpaa2_svr_family == SVR_LX2160A) {
+		} else if (priv->svr_family == SVR_LX2160A) {
 			ret = lx_serdes_eth_lpbk(dpaa2_dev->ep_object_id, 0);
 			if (ret) {
 				DPAA2_PMD_WARN("Error(%d) to disable Serdes loopback",
@@ -708,7 +708,7 @@ dpaa2_dev_recycle_deconfig(struct rte_eth_dev *eth_dev)
 			}
 		} else {
 			DPAA2_PMD_DEBUG("Serdes loopback not support SoC(0x%08x)",
-				dpaa2_svr_family);
+				priv->svr_family);
 		}
 	}
 
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index df3eefc134..f1c176af3c 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2024 NXP
+ *   Copyright 2016-2024,2026 NXP
  *
  */
 
@@ -336,7 +336,7 @@ dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 
 static inline struct rte_mbuf *__rte_hot
 eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
-		  int port_id)
+		  int port_id, uint32_t svr_family)
 {
 	struct qbman_sge *sgt, *sge;
 	size_t sg_addr, fd_addr;
@@ -365,7 +365,7 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 	first_seg->nb_segs = 1;
 	first_seg->next = NULL;
 	first_seg->port = port_id;
-	if (dpaa2_svr_family == SVR_LX2160A)
+	if (svr_family == SVR_LX2160A)
 		dpaa2_dev_rx_parse_new(first_seg, fd, hw_annot_addr);
 	else
 		first_seg->packet_type =
@@ -410,7 +410,7 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 
 static inline struct rte_mbuf *__rte_hot
 eth_fd_to_mbuf(const struct qbman_fd *fd,
-	       int port_id)
+	       int port_id, uint32_t svr_family)
 {
 	void *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	void *hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
@@ -440,7 +440,7 @@ eth_fd_to_mbuf(const struct qbman_fd *fd,
 	 * the private - sw annotation area
 	 */
 
-	if (dpaa2_svr_family == SVR_LX2160A)
+	if (svr_family == SVR_LX2160A)
 		dpaa2_dev_rx_parse_new(mbuf, fd, hw_annot_addr);
 	else
 		mbuf->packet_type = dpaa2_dev_rx_parse(mbuf, hw_annot_addr);
@@ -688,6 +688,7 @@ return 0;
 static void
 dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 {
+	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	/* Function receive frames for a given device and VQ */
 	struct qbman_result *dq_storage;
 	uint32_t fqid = dpaa2_q->fqid;
@@ -758,9 +759,9 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 		fas = hw_annot_addr;
 
 		if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
-			mbuf = eth_sg_fd_to_mbuf(fd, eth_data->port_id);
+			mbuf = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 		else
-			mbuf = eth_fd_to_mbuf(fd, eth_data->port_id);
+			mbuf = eth_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 
 		if (!dpaa2_print_parser_result) {
 			/** Don't print parse result twice.*/
@@ -820,6 +821,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 	struct qbman_pull_desc pulldesc;
 	struct queue_storage_info_t *q_storage;
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
+	struct dpaa2_dev_priv *priv = eth_data->dev_private;
 
 	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
 
@@ -827,8 +829,6 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 	 * the channel/interrupt path owns the ethrx portal, so skip it there
 	 */
 	if (!by_channel) {
-		struct dpaa2_dev_priv *priv = eth_data->dev_private;
-
 		if (unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
 			dump_err_pkts(priv->rx_err_vq);
 	}
@@ -932,19 +932,17 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 			if (unlikely((status & QBMAN_DQ_STAT_VALIDFRAME) == 0))
 				continue;
 		}
-		if (dpaa2_svr_family != SVR_LX2160A)
+		if (priv->svr_family != SVR_LX2160A)
 			/** Packet type is parsed from FRC for LX2160A.*/
 			dpaa2_dev_prefetch_next_psr(dq_storage);
 
 		fd = qbman_result_DQ_fd(dq_storage);
 		if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
-			bufs[num_rx] = eth_sg_fd_to_mbuf(fd, eth_data->port_id);
+			bufs[num_rx] = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 		else
-			bufs[num_rx] = eth_fd_to_mbuf(fd, eth_data->port_id);
+			bufs[num_rx] = eth_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
-			struct dpaa2_dev_priv *priv = eth_data->dev_private;
-
 			priv->rx_timestamp =
 				*dpaa2_timestamp_dynfield(bufs[num_rx]);
 		}
@@ -1006,6 +1004,8 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 				 struct dpaa2_queue *rxq,
 				 struct rte_event *ev)
 {
+	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+
 	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
 		DPAA2_FD_PTA_SIZE + 16));
 
@@ -1017,7 +1017,7 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
 
 	qbman_swp_dqrr_consume(swp, dq);
 }
@@ -1029,6 +1029,7 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 			       struct dpaa2_queue *rxq,
 			       struct rte_event *ev)
 {
+	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	uint8_t dqrr_index;
 
 	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
@@ -1042,7 +1043,7 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
 
 	dqrr_index = qbman_get_dqrr_idx(dq);
 	*dpaa2_seqn(ev->mbuf) = dqrr_index + 1;
@@ -1058,6 +1059,8 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 				struct dpaa2_queue *rxq,
 				struct rte_event *ev)
 {
+	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+
 	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
 		DPAA2_FD_PTA_SIZE + 16));
 
@@ -1069,7 +1072,7 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
 
 	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
 	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_odpid(dq) << DPAA2_EQCR_OPRID_SHIFT;
@@ -1174,17 +1177,17 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 					QBMAN_DQ_STAT_VALIDFRAME) == 0))
 					continue;
 			}
-			if (dpaa2_svr_family != SVR_LX2160A)
+			if (priv->svr_family != SVR_LX2160A)
 				/** Packet type is parsed from FRC for LX2160A.*/
 				dpaa2_dev_prefetch_next_psr(dq_storage);
 
 			fd = qbman_result_DQ_fd(dq_storage);
 			if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
 				bufs[num_rx] = eth_sg_fd_to_mbuf(fd,
-							eth_data->port_id);
+							eth_data->port_id, priv->svr_family);
 			else
 				bufs[num_rx] = eth_fd_to_mbuf(fd,
-							eth_data->port_id);
+							eth_data->port_id, priv->svr_family);
 
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
@@ -1225,6 +1228,8 @@ uint16_t dpaa2_dev_tx_conf(void *queue)
 {
 	/* Function receive frames for a given device and VQ */
 	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
+	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
+	struct dpaa2_dev_priv *priv = eth_data->dev_private;
 	struct qbman_result *dq_storage;
 	uint32_t fqid = dpaa2_q->fqid;
 	int ret, num_tx_conf = 0, num_pulled;
@@ -1236,8 +1241,6 @@ uint16_t dpaa2_dev_tx_conf(void *queue)
 	uint32_t bpid;
 	uint64_t buf;
 #if defined(RTE_LIBRTE_IEEE1588)
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
 	struct dpaa2_annot_hdr *annotation;
 	void *v_addr;
 	struct rte_mbuf *mbuf;
@@ -1298,7 +1301,7 @@ uint16_t dpaa2_dev_tx_conf(void *queue)
 					QBMAN_DQ_STAT_VALIDFRAME) == 0))
 					continue;
 			}
-			if (dpaa2_svr_family != SVR_LX2160A)
+			if (priv->svr_family != SVR_LX2160A)
 				/** Packet type is parsed from FRC for LX2160A.*/
 				dpaa2_dev_prefetch_next_psr(dq_storage);
 
@@ -1645,7 +1648,7 @@ dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
 	fd = qbman_result_eqresp_fd(&dpio_dev->eqresp[eqresp_ci]);
 
 	/* Setting port id does not matter as we are to free the mbuf */
-	m = eth_fd_to_mbuf(fd, 0);
+	m = eth_fd_to_mbuf(fd, 0, qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family);
 	rte_pktmbuf_free(m);
 }
 
diff --git a/drivers/net/dpaa2/dpaa2_tm.c b/drivers/net/dpaa2/dpaa2_tm.c
index 3057f4d031..bff21b80d7 100644
--- a/drivers/net/dpaa2/dpaa2_tm.c
+++ b/drivers/net/dpaa2/dpaa2_tm.c
@@ -19,7 +19,7 @@
 static inline uint32_t dpaa2_get_burst_max(struct dpaa2_dev_priv *priv)
 {
 	if (dpaa2_dev_cmp_dpni_ver(priv, 8, 7) >= 0)
-		return (dpaa2_svr_family == SVR_LX2160A) ? 229375 : 0xF7FF;
+		return (priv->svr_family == SVR_LX2160A) ? 229375 : 0xF7FF;
 
 	return 0xF7FF;
 }
-- 
2.43.0


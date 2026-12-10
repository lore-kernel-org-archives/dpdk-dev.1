Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B71606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=L51Jaquj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 814104027D;
	Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 32C5940150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:49 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id D4E4260000B3;
 Thu, 10 Dec 2026 13:29:48 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id npr7k95_Mc6z; Thu, 10 Dec 2026 13:29:47 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 111E060000B2;
 Thu, 10 Dec 2026 13:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 111E060000B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905787;
 bh=DvOvnNW+nuxNbftnT81EyO3YBDOFT2xy1ZktbuwkjOs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=L51JaqujhF4C4ZZJd38pUvr/3Eizrsoni1tpn0FyU5nHh7YMPsjq1mU0JSvkbbo0h
 zm6rehCUaRVBXJSv5I4l4a2T8CLsC4lLf8b9EEbuKCYR21PVHe59nIJOifuXRR5+nx
 00ztLmQZKqUuwB/NqnfFWKSsz+WsCJYI8ZcGr9WYWe06U+VPdXjRXEIQ48gMV5JNRi
 EKm7EnF5QoHrf4+aorAtTLrD0iiYmh/nTFBNssANORf8Z0S8kXFkcRoG5m3gisvmxQ
 M1nGkdTUOZc9BGqX4jvxBLvO3kIuWFFRd/QpEvfMPE7Xh+GBThVpEFxG4SR2pOcb3f
 Tep/bTpofV3yQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 31BC21800226;
 Thu, 10 Dec 2026 20:29:46 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 01/60] bus/fslmc: move control device lifecycle into bus
Date: Thu, 10 Dec 2026 17:58:42 +0530
Message-ID: <20261210122942.1609436-2-prashant.gupta_3@nxp.com>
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

Move control-device initialization, teardown and object registration
from VFIO to the bus. Preserve MCP/DPRC initialization order and
generic probing of regular devices.

Use one handler per device type and reject invalid or duplicate
registrations. Track initialized instances, propagate create failures
and release the corresponding VFIO descriptors.

Continue group cleanup after individual failures while preserving
the first error. Keep descriptor handling, MCP mapping and group
resource management in VFIO through component-private interfaces.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/bus_fslmc_driver.h |  16 +-
 drivers/bus/fslmc/fslmc_bus.c        | 240 +++++++++++++++++----
 drivers/bus/fslmc/fslmc_vfio.c       | 309 ++++++++-------------------
 drivers/bus/fslmc/fslmc_vfio.h       |  46 +---
 drivers/bus/fslmc/private.h          |  18 +-
 5 files changed, 324 insertions(+), 305 deletions(-)

diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index ead9d6613c..474ae2da81 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
- *   Copyright 2016,2021-2023 NXP
+ *   Copyright 2016,2021-2026 NXP
  *
  */
 
@@ -100,16 +100,21 @@ struct rte_dpaa2_device {
 	char ep_name[RTE_DEV_NAME_MAX_LEN];
 	struct rte_intr_handle *intr_handle; /**< Interrupt handle */
 	char name[RTE_DEV_NAME_MAX_LEN];
+	bool control_initialized; /**< Control-device setup completed. */
 };
 
+/**
+ * Initialize an object using a borrowed VFIO descriptor.
+ * On failure, release partial object state; the bus releases the descriptor.
+ */
 typedef int (*rte_dpaa2_obj_create_t)(int vdev_fd,
-				      struct vfio_device_info *obj_info,
-				      struct rte_dpaa2_device *dev);
+		struct vfio_device_info *obj_info, struct rte_dpaa2_device *dev);
 
+/** Release object state without closing the bus-owned VFIO descriptor. */
 typedef void (*rte_dpaa2_obj_close_t)(int object_id);
 
 typedef int (*rte_dpaa2_probe_t)(struct rte_dpaa2_driver *dpaa2_drv,
-				 struct rte_dpaa2_device *dpaa2_dev);
+		struct rte_dpaa2_device *dpaa2_dev);
 typedef int (*rte_dpaa2_remove_t)(struct rte_dpaa2_device *dpaa2_dev);
 
 TAILQ_HEAD(rte_dpaa2_object_list, rte_dpaa2_object);
@@ -199,6 +204,9 @@ RTE_PMD_EXPORT_NAME(nm)
 /**
  * Register a DPAA2 MC Object driver.
  *
+ * Each device type accepts one handler with a create callback.
+ * Invalid or duplicate registrations are rejected by verification.
+ *
  * @param mc_object
  *   A pointer to a rte_dpaa_object structure describing the mc object
  *   to be registered.
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index e40fe59c7c..7a4f1a96eb 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -1,9 +1,11 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
- *   Copyright 2016,2018-2021 NXP
+ *   Copyright 2016,2018-2026 NXP
  *
  */
 
+#include <uapi/linux/vfio.h>
+
 #include <string.h>
 #include <dirent.h>
 #include <stdalign.h>
@@ -29,6 +31,8 @@
 
 struct rte_bus rte_fslmc_bus;
 static int fslmc_bus_device_count[DPAA2_DEVTYPE_MAX];
+static struct rte_dpaa2_object_list fslmc_control_handlers =
+	TAILQ_HEAD_INITIALIZER(fslmc_control_handlers);
 
 /*
  * Control devices (MPORTAL, IO, CON, CI, BPOOL, MUX, DPRC) are bus infrastructure,
@@ -36,7 +40,8 @@ static int fslmc_bus_device_count[DPAA2_DEVTYPE_MAX];
  * in normal probe/unplug. Keep them in a separate list to avoid interference with
  * generic bus operations.
  */
-struct fslmc_control_device_list fslmc_control_devices =
+RTE_TAILQ_HEAD(fslmc_control_device_list, rte_device);
+static struct fslmc_control_device_list fslmc_control_devices =
 	TAILQ_HEAD_INITIALIZER(fslmc_control_devices);
 
 #define DPAA2_SEQN_DYNFIELD_NAME "dpaa2_seqn_dynfield"
@@ -98,7 +103,7 @@ insert_in_device_list(struct rte_dpaa2_device *newdev)
 }
 
 static void
-fslmc_free_device(struct rte_device *rte_dev)
+fslmc_bus_free_device(struct rte_device *rte_dev)
 {
 	struct rte_dpaa2_device *dev = RTE_BUS_DEVICE(rte_dev, *dev);
 
@@ -107,11 +112,11 @@ fslmc_free_device(struct rte_device *rte_dev)
 	free(dev);
 }
 
-void
+static void
 fslmc_bus_remove_device(struct rte_dpaa2_device *dev)
 {
 	rte_bus_remove_device(&rte_fslmc_bus, &dev->device);
-	fslmc_free_device(&dev->device);
+	fslmc_bus_free_device(&dev->device);
 }
 
 static void
@@ -136,14 +141,11 @@ insert_in_control_device_list(struct rte_dpaa2_device *dev)
 		fslmc_bus_device_count[dev->dev_type]++;
 }
 
-void
+static void
 fslmc_remove_control_device(struct rte_dpaa2_device *dev)
 {
-	if (dev->dev_type < DPAA2_DEVTYPE_MAX)
-		fslmc_bus_device_count[dev->dev_type]--;
-
 	TAILQ_REMOVE(&fslmc_control_devices, &dev->device, next);
-	free(dev);
+	fslmc_bus_free_device(&dev->device);
 }
 
 static void
@@ -167,7 +169,7 @@ dump_device_list(void)
 }
 
 static int
-scan_one_fslmc_device(char *dev_name)
+fslmc_scan_one_device(char *dev_name)
 {
 	enum rte_dpaa2_dev_type dev_type = DPAA2_UNKNOWN;
 	struct rte_dpaa2_device *dev = NULL;
@@ -218,7 +220,7 @@ scan_one_fslmc_device(char *dev_name)
 	 *
 	 * Note: Only check for explicit blocklist (RTE_DEV_BLOCKED).
 	 * Control objects (dpbp, dpcon, etc.) are required even in allowlist
-	 * mode as they are initialized by fslmc_vfio_process_group(), not probed.
+	 * mode as they are initialized by fslmc_bus_process_ctrldevs(), not probed.
 	 */
 	if (dev_type != DPAA2_MPORTAL && dev_type != DPAA2_IO) {
 		struct rte_devargs *devargs = rte_bus_find_devargs(&rte_fslmc_bus, dev_name);
@@ -460,7 +462,7 @@ fslmc_filter_control_devices(void)
 }
 
 static int
-rte_fslmc_scan(void)
+fslmc_bus_scan(void)
 {
 	struct rte_dpaa2_device *dev;
 	int ret;
@@ -495,7 +497,7 @@ rte_fslmc_scan(void)
 		goto scan_fail;
 	}
 
-	ret = fslmc_get_container_group(group_name, &groupid);
+	ret = fslmc_vfio_get_container_group(group_name, &groupid);
 	if (ret != 0)
 		goto scan_fail;
 
@@ -508,7 +510,7 @@ rte_fslmc_scan(void)
 	}
 
 	/* Scan the DPRC container object */
-	ret = scan_one_fslmc_device(group_name);
+	ret = fslmc_scan_one_device(group_name);
 	if (ret != 0) {
 		/* Error in parsing directory - exit gracefully */
 		goto scan_fail_cleanup;
@@ -518,7 +520,7 @@ rte_fslmc_scan(void)
 		if (entry->d_name[0] == '.' || entry->d_type != DT_DIR)
 			continue;
 
-		ret = scan_one_fslmc_device(entry->d_name);
+		ret = fslmc_scan_one_device(entry->d_name);
 		if (ret != 0) {
 			/* Error in parsing directory - exit gracefully */
 			goto scan_fail_cleanup;
@@ -553,18 +555,170 @@ rte_fslmc_scan(void)
 	return 0;
 }
 
+static const struct rte_dpaa2_object *
+fslmc_bus_find_control_handler(enum rte_dpaa2_dev_type dev_type)
+{
+	struct rte_dpaa2_object *object;
+
+	TAILQ_FOREACH(object, &fslmc_control_handlers, next) {
+		if (object->dev_type == dev_type)
+			return object;
+	}
+
+	return NULL;
+}
+
+static int
+fslmc_bus_process_ctrldev(struct rte_dpaa2_device *dev)
+{
+	struct vfio_device_info device_info = { .argsz = sizeof(device_info) };
+	const struct rte_dpaa2_object *object;
+	int dev_fd, ret, cleanup_ret;
+
+	ret = fslmc_vfio_setup_device(dev->device.name, &dev_fd, &device_info);
+	if (ret)
+		return ret;
+
+	object = fslmc_bus_find_control_handler(dev->dev_type);
+	if (object) {
+		ret = object->create(dev_fd, &device_info, dev);
+		if (ret)
+			goto error;
+	}
+
+	dev->control_initialized = true;
+	DPAA2_BUS_DEBUG("Device (%s) initialized", dev->device.name);
+	return 0;
+
+error:
+	DPAA2_BUS_ERR("Unable to create %s: %d", dev->device.name, ret);
+	cleanup_ret = fslmc_vfio_release_device(dev->device.name);
+	if (cleanup_ret)
+		DPAA2_BUS_WARN("Unable to release %s after create failure: %d",
+			dev->device.name, cleanup_ret);
+	return ret;
+}
+
+static int
+fslmc_bus_close_ctrldev(struct rte_dpaa2_device *dev)
+{
+	const struct rte_dpaa2_object *object;
+	int ret;
+
+	if (!dev->control_initialized)
+		return 0;
+
+	object = fslmc_bus_find_control_handler(dev->dev_type);
+	if (object && object->close)
+		object->close(dev->object_id);
+
+	dev->control_initialized = false;
+	ret = fslmc_vfio_release_device(dev->device.name);
+	if (ret)
+		return ret;
+	DPAA2_BUS_DEBUG("Device (%s) closed", dev->device.name);
+	return 0;
+}
+
+static int
+fslmc_bus_process_ctrldevs(void)
+{
+	struct rte_dpaa2_device *dev;
+	struct rte_device *rte_dev;
+	struct rte_device *tmp_dev;
+	int ret;
+
+	/* Process MPORTAL before devices that use its MC portal. */
+	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
+		dev = RTE_BUS_DEVICE(rte_dev, *dev);
+		if (dev->dev_type != DPAA2_MPORTAL)
+			continue;
+		ret = fslmc_vfio_process_mcp(dev);
+		if (ret) {
+			DPAA2_BUS_ERR("Unable to map MC Portal");
+			return ret;
+		}
+		fslmc_remove_control_device(dev);
+		break;
+	}
+
+	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
+		dev = RTE_BUS_DEVICE(rte_dev, *dev);
+		if (dev->dev_type == DPAA2_MPORTAL)
+			fslmc_remove_control_device(dev);
+	}
+
+	/* DPRC setup updates endpoints before the other devices are initialized. */
+	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
+		dev = RTE_BUS_DEVICE(rte_dev, *dev);
+		if (dev->dev_type != DPAA2_DPRC)
+			continue;
+		ret = fslmc_bus_process_ctrldev(dev);
+		if (ret) {
+			DPAA2_BUS_ERR("Unable to process dprc");
+			return ret;
+		}
+		fslmc_remove_control_device(dev);
+	}
+
+	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
+		dev = RTE_BUS_DEVICE(rte_dev, *dev);
+		switch (dev->dev_type) {
+		case DPAA2_CON:
+		case DPAA2_CI:
+		case DPAA2_BPOOL:
+		case DPAA2_DPRTC:
+		case DPAA2_MUX:
+		case DPAA2_IO:
+			ret = fslmc_bus_process_ctrldev(dev);
+			if (ret) {
+				DPAA2_BUS_DEBUG("Dev (%s) init failed", dev->device.name);
+				return ret;
+			}
+			break;
+		default:
+			DPAA2_BUS_DEBUG("Found unknown device (%s)", dev->device.name);
+			fslmc_remove_control_device(dev);
+			break;
+		}
+	}
+
+	return 0;
+}
+
+static int
+fslmc_bus_close_group(void)
+{
+	struct rte_dpaa2_device *dev;
+	struct rte_device *rte_dev;
+	int ret, first_error = 0;
+
+	TAILQ_FOREACH(rte_dev, &fslmc_control_devices, next) {
+		dev = RTE_BUS_DEVICE(rte_dev, *dev);
+		ret = fslmc_bus_close_ctrldev(dev);
+		if (ret && !first_error)
+			first_error = ret;
+	}
+
+	ret = fslmc_vfio_clear_group();
+	if (ret && !first_error)
+		first_error = ret;
+
+	return first_error;
+}
+
 /* Bus initialization needs the DPDK heap and DMA mapping of the memory
  * segments, which EAL only sets up after the bus scan, so it is done here.
  */
 static int
-rte_fslmc_probe(struct rte_bus *bus)
+fslmc_bus_probe(struct rte_bus *bus)
 {
 	static const struct rte_mbuf_dynfield dpaa2_seqn_dynfield_desc = {
 		.name = DPAA2_SEQN_DYNFIELD_NAME,
 		.size = sizeof(dpaa2_seqn_t),
 		.align = alignof(dpaa2_seqn_t),
 	};
-	int ret;
+	int ret, cleanup_ret;
 
 	if (TAILQ_EMPTY(&rte_fslmc_bus.device_list) && TAILQ_EMPTY(&fslmc_control_devices))
 		return 0;
@@ -600,7 +754,7 @@ rte_fslmc_probe(struct rte_bus *bus)
 		goto vfio_dma_unmap;
 	}
 
-	ret = fslmc_vfio_process_group();
+	ret = fslmc_bus_process_ctrldevs();
 	if (ret) {
 		DPAA2_BUS_ERR("Unable to setup devices %d", ret);
 		goto vfio_dma_unmap;
@@ -611,7 +765,9 @@ rte_fslmc_probe(struct rte_bus *bus)
 vfio_dma_unmap:
 	fslmc_vfio_dmaunmap();
 vfio_close_group:
-	fslmc_vfio_close_group();
+	cleanup_ret = fslmc_bus_close_group();
+	if (cleanup_ret)
+		DPAA2_BUS_WARN("Failed(%d) to cleanup group", cleanup_ret);
 	return ret;
 }
 
@@ -628,7 +784,7 @@ fslmc_bus_match(const struct rte_driver *drv, const struct rte_device *dev)
 }
 
 static int
-fslmc_cleanup(struct rte_bus *bus)
+fslmc_bus_cleanup(struct rte_bus *bus)
 {
 	int ret;
 
@@ -636,7 +792,7 @@ fslmc_cleanup(struct rte_bus *bus)
 	if (ret)
 		DPAA2_BUS_INFO("Unable to cleanup devices %d", ret);
 
-	ret = fslmc_vfio_close_group();
+	ret = fslmc_bus_close_group();
 	if (ret)
 		DPAA2_BUS_INFO("Unable to close devices %d", ret);
 
@@ -650,6 +806,18 @@ fslmc_cleanup(struct rte_bus *bus)
 	return 0;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_object_register)
+void
+rte_fslmc_object_register(struct rte_dpaa2_object *object)
+{
+	RTE_VERIFY(object);
+	RTE_VERIFY((unsigned int)object->dev_type < DPAA2_DEVTYPE_MAX);
+	RTE_VERIFY(object->create);
+	RTE_VERIFY(!fslmc_bus_find_control_handler(object->dev_type));
+
+	TAILQ_INSERT_TAIL(&fslmc_control_handlers, object, next);
+}
+
 /*register a fslmc bus based dpaa2 driver */
 RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_driver_register)
 void
@@ -694,7 +862,7 @@ fslmc_all_device_support_iova(void)
  * Get iommu class of DPAA2 devices on the bus.
  */
 static enum rte_iova_mode
-rte_dpaa2_get_iommu_class(void)
+fslmc_bus_get_iommu_class(void)
 {
 	if (rte_eal_iova_mode() == RTE_IOVA_PA)
 		return RTE_IOVA_PA;
@@ -703,8 +871,8 @@ rte_dpaa2_get_iommu_class(void)
 		return RTE_IOVA_DC;
 
 	/* check if all devices on the bus support Virtual addressing or not */
-	if (fslmc_all_device_support_iova() != 0 &&
-			dev_vfio_get_iova_mode() == DEV_VFIO_IOVA_MODE_VA)
+	if (fslmc_all_device_support_iova() &&
+		dev_vfio_get_iova_mode() == DEV_VFIO_IOVA_MODE_VA)
 		return RTE_IOVA_VA;
 
 	return RTE_IOVA_PA;
@@ -718,9 +886,8 @@ fslmc_bus_probe_device(struct rte_driver *driver, struct rte_device *rte_dev)
 	int ret = 0;
 
 	/* Allocate interrupt instance */
-	dev->intr_handle =
-		rte_intr_instance_alloc(RTE_INTR_INSTANCE_F_PRIVATE);
-	if (dev->intr_handle == NULL) {
+	dev->intr_handle = rte_intr_instance_alloc(RTE_INTR_INSTANCE_F_PRIVATE);
+	if (!dev->intr_handle) {
 		DPAA2_BUS_ERR("Failed to allocate intr handle");
 		return -ENOMEM;
 	}
@@ -750,10 +917,11 @@ fslmc_bus_unplug_device(struct rte_device *rte_dev)
 {
 	struct rte_dpaa2_device *dev = RTE_BUS_DEVICE(rte_dev, *dev);
 	const struct rte_dpaa2_driver *drv = RTE_BUS_DRIVER(rte_dev->driver, *drv);
+	int ret;
 
-	if (drv->remove != NULL) {
-		int ret = drv->remove(dev);
-		if (ret != 0)
+	if (drv->remove) {
+		ret = drv->remove(dev);
+		if (ret)
 			return ret;
 	}
 
@@ -766,14 +934,14 @@ fslmc_bus_unplug_device(struct rte_device *rte_dev)
 }
 
 struct rte_bus rte_fslmc_bus = {
-	.scan = rte_fslmc_scan,
-	.probe = rte_fslmc_probe,
-	.free_device = fslmc_free_device,
-	.cleanup = fslmc_cleanup,
+	.scan = fslmc_bus_scan,
+	.probe = fslmc_bus_probe,
+	.free_device = fslmc_bus_free_device,
+	.cleanup = fslmc_bus_cleanup,
 	.parse = rte_fslmc_parse,
 	.dev_compare = fslmc_dev_compare,
 	.find_device = rte_bus_generic_find_device,
-	.get_iommu_class = rte_dpaa2_get_iommu_class,
+	.get_iommu_class = fslmc_bus_get_iommu_class,
 	.match = fslmc_bus_match,
 	.probe_device = fslmc_bus_probe_device,
 	.unplug_device = fslmc_bus_unplug_device,
diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 5ffa869e6f..91a83676a2 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2015-2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2024 NXP
+ *   Copyright 2016-2024,2026 NXP
  *
  */
 
@@ -46,6 +46,29 @@
 
 #define FSLMC_VFIO_MP "fslmc_vfio_mp_sync"
 
+struct fslmc_vfio_device {
+	LIST_ENTRY(fslmc_vfio_device) next;
+	int fd; /* fslmc root container device ?? */
+	int index; /*index of child object */
+	char dev_name[64];
+	struct fslmc_vfio_device *child; /* Child object */
+};
+
+struct fslmc_vfio_group {
+	LIST_ENTRY(fslmc_vfio_group) next;
+	int fd; /* /dev/vfio/"groupid" */
+	int groupid;
+	int connected;
+	char group_name[64]; /* dprc.x*/
+	int iommu_type;
+	LIST_HEAD(, fslmc_vfio_device) vfio_devices;
+};
+
+struct fslmc_vfio_container {
+	int fd; /* /dev/vfio/vfio */
+	LIST_HEAD(, fslmc_vfio_group) groups;
+};
+
 /* Container is composed by multiple groups, however,
  * now each process only supports single group with in container.
  */
@@ -109,9 +132,6 @@ dpaa2_get_mcp_ptr(int portal_idx)
 		return NULL;
 }
 
-static struct rte_dpaa2_object_list dpaa2_obj_list =
-	TAILQ_HEAD_INITIALIZER(dpaa2_obj_list);
-
 static uint64_t
 fslmc_io_virt2phy(const void *virtaddr)
 {
@@ -170,16 +190,6 @@ fslmc_io_virt2phy(const void *virtaddr)
 	return RTE_BAD_IOVA;
 }
 
-/*register a fslmc bus based dpaa2 driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_object_register)
-void
-rte_fslmc_object_register(struct rte_dpaa2_object *object)
-{
-	RTE_VERIFY(object);
-
-	TAILQ_INSERT_TAIL(&dpaa2_obj_list, object, next);
-}
-
 static const char *
 fslmc_vfio_get_group_name(void)
 {
@@ -214,7 +224,7 @@ fslmc_vfio_add_group(int vfio_group_fd,
 }
 
 static int
-fslmc_vfio_clear_group(int vfio_group_fd)
+fslmc_vfio_clear_group_fd(int vfio_group_fd)
 {
 	struct fslmc_vfio_group *group;
 	int clear = 0;
@@ -304,6 +314,39 @@ fslmc_vfio_group_fd_by_name(const char *group_name)
 	return -ENODEV;
 }
 
+static int
+fslmc_vfio_group_fd(void)
+{
+	const char *group_name = fslmc_vfio_get_group_name();
+	int vfio_group_fd;
+
+	vfio_group_fd = fslmc_vfio_group_fd_by_name(group_name);
+	if (vfio_group_fd <= 0) {
+		DPAA2_BUS_INFO("%s: Get fd by name(%s) failed(%d)",
+			__func__, group_name, vfio_group_fd);
+		if (vfio_group_fd < 0)
+			return vfio_group_fd;
+		return -EIO;
+	}
+
+	return vfio_group_fd;
+}
+
+int
+fslmc_vfio_clear_group(void)
+{
+	int vfio_group_fd, ret;
+
+	vfio_group_fd = fslmc_vfio_group_fd();
+	if (vfio_group_fd < 0)
+		return vfio_group_fd;
+
+	ret = fslmc_vfio_clear_group_fd(vfio_group_fd);
+	if (ret)
+		DPAA2_BUS_ERR("Failed to clear VFIO group: %d", ret);
+	return ret;
+}
+
 static int
 fslmc_vfio_group_fd_by_id(int group_id)
 {
@@ -373,7 +416,7 @@ fslmc_vfio_container_fd(void)
 }
 
 static int
-fslmc_get_group_id(const char *group_name,
+fslmc_vfio_get_group_id(const char *group_name,
 	int *groupid)
 {
 	int ret;
@@ -410,7 +453,7 @@ fslmc_vfio_open_group_fd(const char *group_name)
 	if (vfio_group_fd > 0)
 		return vfio_group_fd;
 
-	ret = fslmc_get_group_id(group_name, &iommu_group_num);
+	ret = fslmc_vfio_get_group_id(group_name, &iommu_group_num);
 	if (ret)
 		return ret;
 	/* if primary, try to open the group */
@@ -585,7 +628,7 @@ fslmc_vfio_open_container_fd(void)
 }
 
 int
-fslmc_get_container_group(const char *group_name,
+fslmc_vfio_get_container_group(const char *group_name,
 	int *groupid)
 {
 	int ret;
@@ -595,7 +638,7 @@ fslmc_get_container_group(const char *group_name,
 
 		return -EINVAL;
 	}
-	ret = fslmc_get_group_id(group_name, groupid);
+	ret = fslmc_vfio_get_group_id(group_name, groupid);
 	if (ret)
 		return ret;
 
@@ -1255,7 +1298,7 @@ fslmc_vfio_dmaunmap(void)
 	return ret;
 }
 
-static int
+int
 fslmc_vfio_setup_device(const char *dev_addr,
 	int *vfio_dev_fd, struct vfio_device_info *device_info)
 {
@@ -1265,14 +1308,9 @@ fslmc_vfio_setup_device(const char *dev_addr,
 	int vfio_group_fd, ret;
 	const char *group_name = fslmc_vfio_get_group_name();
 
-	vfio_group_fd = fslmc_vfio_group_fd_by_name(group_name);
-	if (vfio_group_fd <= 0) {
-		DPAA2_BUS_ERR("%s: Get fd by name(%s) failed(%d)",
-			__func__, group_name, vfio_group_fd);
-		if (vfio_group_fd < 0)
-			return vfio_group_fd;
-		return -EIO;
-	}
+	vfio_group_fd = fslmc_vfio_group_fd();
+	if (vfio_group_fd < 0)
+		return vfio_group_fd;
 
 	if (!fslmc_vfio_container_connected(vfio_group_fd)) {
 		DPAA2_BUS_ERR("Container is not connected");
@@ -1313,6 +1351,23 @@ fslmc_vfio_setup_device(const char *dev_addr,
 	return 0;
 }
 
+int
+fslmc_vfio_release_device(const char *dev_addr)
+{
+	int vfio_group_fd, ret;
+
+	vfio_group_fd = fslmc_vfio_group_fd();
+	if (vfio_group_fd < 0) {
+		DPAA2_BUS_ERR("Failed(%d) to get vfio group fd", vfio_group_fd);
+		return vfio_group_fd;
+	}
+
+	ret = fslmc_vfio_group_remove_dev(vfio_group_fd, dev_addr);
+	if (ret)
+		DPAA2_BUS_ERR("Failed to remove %s from vfio: %d", dev_addr, ret);
+	return ret;
+}
+
 static intptr_t vfio_map_mcp_obj(const char *mcp_obj)
 {
 	intptr_t v_addr = (intptr_t)MAP_FAILED;
@@ -1455,78 +1510,6 @@ rte_dpaa2_vfio_setup_intr(struct rte_intr_handle *intr_handle,
 	return -EIO;
 }
 
-static void
-fslmc_close_iodevices(struct rte_dpaa2_device *dev,
-	int vfio_fd)
-{
-	struct rte_dpaa2_object *object = NULL;
-	int ret;
-
-	switch (dev->dev_type) {
-	case DPAA2_IO:
-	case DPAA2_CON:
-	case DPAA2_CI:
-	case DPAA2_BPOOL:
-	case DPAA2_MUX:
-		TAILQ_FOREACH(object, &dpaa2_obj_list, next) {
-			if (dev->dev_type == object->dev_type)
-				object->close(dev->object_id);
-			else
-				continue;
-		}
-		break;
-	default:
-		break;
-	}
-
-	ret = fslmc_vfio_group_remove_dev(vfio_fd, dev->device.name);
-	if (ret) {
-		DPAA2_BUS_ERR("Failed to remove %s from vfio",
-			dev->device.name);
-	}
-	DPAA2_BUS_LOG(DEBUG, "Device (%s) Closed",
-		      dev->device.name);
-}
-
-/*
- * fslmc_process_iodevices for processing only IO devices.
- */
-static int
-fslmc_process_iodevices(struct rte_dpaa2_device *dev)
-{
-	int dev_fd, ret;
-	struct vfio_device_info device_info = { .argsz = sizeof(device_info) };
-	struct rte_dpaa2_object *object = NULL;
-
-	ret = fslmc_vfio_setup_device(dev->device.name, &dev_fd,
-			&device_info);
-	if (ret)
-		return ret;
-
-	switch (dev->dev_type) {
-	case DPAA2_CON:
-	case DPAA2_IO:
-	case DPAA2_CI:
-	case DPAA2_BPOOL:
-	case DPAA2_DPRTC:
-	case DPAA2_MUX:
-	case DPAA2_DPRC:
-		TAILQ_FOREACH(object, &dpaa2_obj_list, next) {
-			if (dev->dev_type == object->dev_type)
-				object->create(dev_fd, &device_info, dev);
-			else
-				continue;
-		}
-		break;
-	default:
-		break;
-	}
-
-	DPAA2_BUS_LOG(DEBUG, "Device (%s) abstracted from VFIO",
-		      dev->device.name);
-	return 0;
-}
-
 int
 fslmc_vfio_dev_setup(struct rte_dpaa2_device *dev)
 {
@@ -1561,15 +1544,11 @@ fslmc_vfio_dev_close(struct rte_dpaa2_device *dev)
 {
 	int vfio_group_fd;
 	int ret;
-	const char *group_name = fslmc_vfio_get_group_name();
 
-	vfio_group_fd = fslmc_vfio_group_fd_by_name(group_name);
-	if (vfio_group_fd <= 0) {
-		DPAA2_BUS_ERR("Get fd by name(%s) failed(%d)",
-			      group_name, vfio_group_fd);
-		if (vfio_group_fd < 0)
-			return vfio_group_fd;
-		return -EIO;
+	vfio_group_fd = fslmc_vfio_group_fd();
+	if (vfio_group_fd < 0) {
+		DPAA2_BUS_ERR("Failed(%d) to get vfio group fd", vfio_group_fd);
+		return vfio_group_fd;
 	}
 
 	rte_intr_fd_close(dev->intr_handle);
@@ -1585,8 +1564,8 @@ fslmc_vfio_dev_close(struct rte_dpaa2_device *dev)
 	return ret;
 }
 
-static int
-fslmc_process_mcp(struct rte_dpaa2_device *dev)
+int
+fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev)
 {
 	int ret;
 	intptr_t v_addr;
@@ -1647,106 +1626,6 @@ fslmc_process_mcp(struct rte_dpaa2_device *dev)
 	return ret;
 }
 
-int
-fslmc_vfio_close_group(void)
-{
-	struct rte_dpaa2_device *dev;
-	struct rte_device *rte_dev;
-	int vfio_group_fd;
-	const char *group_name = fslmc_vfio_get_group_name();
-
-	vfio_group_fd = fslmc_vfio_group_fd_by_name(group_name);
-	if (vfio_group_fd <= 0) {
-		DPAA2_BUS_INFO("%s: Get fd by name(%s) failed(%d)",
-			__func__, group_name, vfio_group_fd);
-		if (vfio_group_fd < 0)
-			return vfio_group_fd;
-		return -EIO;
-	}
-
-	TAILQ_FOREACH(rte_dev, &fslmc_control_devices, next) {
-		dev = RTE_BUS_DEVICE(rte_dev, *dev);
-		fslmc_close_iodevices(dev, vfio_group_fd);
-	}
-
-	fslmc_vfio_clear_group(vfio_group_fd);
-
-	return 0;
-}
-
-int
-fslmc_vfio_process_group(void)
-{
-	struct rte_dpaa2_device *dev;
-	struct rte_device *rte_dev;
-	struct rte_device *tmp_dev;
-	int ret;
-
-	/* Process MPORTAL - should be initialized first */
-	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
-		dev = RTE_BUS_DEVICE(rte_dev, *dev);
-		if (dev->dev_type != DPAA2_MPORTAL)
-			continue;
-		ret = fslmc_process_mcp(dev);
-		if (ret) {
-			DPAA2_BUS_ERR("Unable to map MC Portal");
-			return ret;
-		}
-		fslmc_remove_control_device(dev);
-		break;
-	}
-
-	/* Remove any remaining MPORTAL devices */
-	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
-		dev = RTE_BUS_DEVICE(rte_dev, *dev);
-		if (dev->dev_type == DPAA2_MPORTAL)
-			fslmc_remove_control_device(dev);
-	}
-
-	/* Process DPRC device next as it updates endpoint of
-	 * other devices.
-	 */
-	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
-		dev = RTE_BUS_DEVICE(rte_dev, *dev);
-		if (dev->dev_type != DPAA2_DPRC)
-			continue;
-		ret = fslmc_process_iodevices(dev);
-		if (ret) {
-			DPAA2_BUS_ERR("Unable to process dprc");
-			return ret;
-		}
-		fslmc_remove_control_device(dev);
-	}
-
-	/* Process remaining control devices */
-	RTE_TAILQ_FOREACH_SAFE(rte_dev, &fslmc_control_devices, next, tmp_dev) {
-		dev = RTE_BUS_DEVICE(rte_dev, *dev);
-		switch (dev->dev_type) {
-		case DPAA2_CON:
-		case DPAA2_CI:
-		case DPAA2_BPOOL:
-		case DPAA2_DPRTC:
-		case DPAA2_MUX:
-		case DPAA2_IO:
-			ret = fslmc_process_iodevices(dev);
-			if (ret) {
-				DPAA2_BUS_DEBUG("Dev (%s) init failed",
-						dev->device.name);
-				return ret;
-			}
-			break;
-		default:
-			/* Unknown - ignore */
-			DPAA2_BUS_DEBUG("Found unknown device (%s)",
-					dev->device.name);
-			fslmc_remove_control_device(dev);
-			break;
-		}
-	}
-
-	return 0;
-}
-
 int
 fslmc_vfio_setup_group(void)
 {
@@ -1784,13 +1663,13 @@ fslmc_vfio_setup_group(void)
 	if (ret) {
 		DPAA2_BUS_ERR("VFIO(%s:fd=%d) error getting group status(%d)",
 			group_name, vfio_group_fd, ret);
-		fslmc_vfio_clear_group(vfio_group_fd);
+		fslmc_vfio_clear_group_fd(vfio_group_fd);
 		return ret;
 	}
 
 	if (!(status.flags & VFIO_GROUP_FLAGS_VIABLE)) {
 		DPAA2_BUS_ERR("VFIO group not viable");
-		fslmc_vfio_clear_group(vfio_group_fd);
+		fslmc_vfio_clear_group_fd(vfio_group_fd);
 		return -EPERM;
 	}
 
@@ -1809,7 +1688,7 @@ fslmc_vfio_setup_group(void)
 	}
 	if (ret) {
 		DPAA2_BUS_ERR("vfio group connect failed(%d)", ret);
-		fslmc_vfio_clear_group(vfio_group_fd);
+		fslmc_vfio_clear_group_fd(vfio_group_fd);
 		return ret;
 	}
 
@@ -1817,14 +1696,14 @@ fslmc_vfio_setup_group(void)
 	ret = ioctl(vfio_group_fd, VFIO_GROUP_GET_DEVICE_FD, group_name);
 	if (ret < 0) {
 		DPAA2_BUS_ERR("Error getting device %s fd", group_name);
-		fslmc_vfio_clear_group(vfio_group_fd);
+		fslmc_vfio_clear_group_fd(vfio_group_fd);
 		return ret;
 	}
 
 	ret = fslmc_vfio_mp_sync_setup();
 	if (ret) {
 		DPAA2_BUS_ERR("VFIO MP sync setup failed!");
-		fslmc_vfio_clear_group(vfio_group_fd);
+		fslmc_vfio_clear_group_fd(vfio_group_fd);
 		return ret;
 	}
 
diff --git a/drivers/bus/fslmc/fslmc_vfio.h b/drivers/bus/fslmc/fslmc_vfio.h
index 0973ddbe37..19ee834bbb 100644
--- a/drivers/bus/fslmc/fslmc_vfio.h
+++ b/drivers/bus/fslmc/fslmc_vfio.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2015-2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016,2019-2023 NXP
+ *   Copyright 2016,2019-2026 NXP
  *
  */
 
@@ -9,40 +9,10 @@
 #define _FSLMC_VFIO_H_
 
 #include <rte_compat.h>
+#include <rte_interrupts.h>
 
 /* Pathname of FSL-MC devices directory. */
 #define SYSFS_FSL_MC_DEVICES	"/sys/bus/fsl-mc/devices"
-#define DPAA2_MC_DPNI_DEVID	7
-#define DPAA2_MC_DPSECI_DEVID	3
-#define DPAA2_MC_DPCON_DEVID	5
-#define DPAA2_MC_DPIO_DEVID	9
-#define DPAA2_MC_DPBP_DEVID	10
-#define DPAA2_MC_DPCI_DEVID	11
-
-struct fslmc_vfio_device {
-	LIST_ENTRY(fslmc_vfio_device) next;
-	int fd; /* fslmc root container device ?? */
-	int index; /*index of child object */
-	char dev_name[64];
-	struct fslmc_vfio_device *child; /* Child object */
-};
-
-struct fslmc_vfio_group {
-	LIST_ENTRY(fslmc_vfio_group) next;
-	int fd; /* /dev/vfio/"groupid" */
-	int groupid;
-	int connected;
-	char group_name[64]; /* dprc.x*/
-	int iommu_type;
-	LIST_HEAD(, fslmc_vfio_device) vfio_devices;
-};
-
-struct fslmc_vfio_container {
-	int fd; /* /dev/vfio/vfio */
-	LIST_HEAD(, fslmc_vfio_group) groups;
-};
-
-extern char *fslmc_container;
 
 __rte_internal
 int rte_dpaa2_intr_enable(struct rte_intr_handle *intr_handle, int index);
@@ -54,16 +24,4 @@ int rte_dpaa2_vfio_setup_intr(struct rte_intr_handle *intr_handle,
 			      int vfio_dev_fd,
 			      int num_irqs);
 
-int fslmc_vfio_setup_group(void);
-int fslmc_vfio_process_group(void);
-int fslmc_vfio_close_group(void);
-char *fslmc_get_container(void);
-int fslmc_get_container_group(const char *group_name, int *gropuid);
-int fslmc_vfio_dmamap(void);
-int fslmc_vfio_dmaunmap(void);
-
-struct rte_dpaa2_device;
-int fslmc_vfio_dev_setup(struct rte_dpaa2_device *dev);
-int fslmc_vfio_dev_close(struct rte_dpaa2_device *dev);
-
 #endif /* _FSLMC_VFIO_H_ */
diff --git a/drivers/bus/fslmc/private.h b/drivers/bus/fslmc/private.h
index 064ffa9536..fa9ae62a62 100644
--- a/drivers/bus/fslmc/private.h
+++ b/drivers/bus/fslmc/private.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- *   Copyright 2016,2021 NXP
+ *   Copyright 2016,2021,2026 NXP
  */
 
 #ifndef BUS_FSLMC_PRIVATE_H
@@ -11,10 +11,16 @@
 
 extern struct rte_bus rte_fslmc_bus;
 
-RTE_TAILQ_HEAD(fslmc_control_device_list, rte_device);
-extern struct fslmc_control_device_list fslmc_control_devices;
-
-void fslmc_bus_remove_device(struct rte_dpaa2_device *dev);
-void fslmc_remove_control_device(struct rte_dpaa2_device *dev);
+int fslmc_vfio_setup_group(void);
+int fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev);
+int fslmc_vfio_setup_device(const char *dev_addr, int *vfio_dev_fd,
+	struct vfio_device_info *device_info);
+int fslmc_vfio_release_device(const char *dev_addr);
+int fslmc_vfio_clear_group(void);
+int fslmc_vfio_get_container_group(const char *group_name, int *groupid);
+int fslmc_vfio_dmamap(void);
+int fslmc_vfio_dmaunmap(void);
+int fslmc_vfio_dev_setup(struct rte_dpaa2_device *dev);
+int fslmc_vfio_dev_close(struct rte_dpaa2_device *dev);
 
 #endif /* BUS_FSLMC_PRIVATE_H */
-- 
2.43.0


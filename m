Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA392606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=S/0IFhzc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7E0BA40E27;
	Thu, 10 Dec 2026 13:29:52 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 8C37040294
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 4CF3E60000B5;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3qo11X8LPUet; Thu, 10 Dec 2026 13:29:48 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id F16B5600008F;
 Thu, 10 Dec 2026 13:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com F16B5600008F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905788;
 bh=3XPD55FesgcmERECtN4SF7KtG87GGCLQgjeDv03nw40=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=S/0IFhzc1aRlYps3JMfGlzaQjgdX/bs1IhKZToD2ztx+ZAIQXY6d2/DuR5i49bYXv
 9rKLPLFppH67ZKevaeMBRKEtMRg4+SatkdaXh6fUtKSa0DqtNRJZDY7sRCHucxcWnX
 P1OcNTurba66Fc9miDFCulGu2sKEx/QlP5pYTFy8D7aRtm99P5OpNUa/DxwMfCJbku
 6MDp+AiDn4PFr8bcQfUhoF7yvIDBbHiraKR3LovWre1iWGLErnOFsGxIM02MarUU3J
 ANTj9xI4htBC9BauNzX1/IHwGvdhtqkIOMT8xC6e6MjIB2ah3/0675GTDFgTHwgHcq
 MOZ8HPMSdlL1g==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 2C2D6180022D;
 Thu, 10 Dec 2026 20:29:47 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 04/60] bus/fslmc: unify name parsing and support type-level
 devargs
Date: Thu, 10 Dec 2026 17:58:45 +0530
Message-ID: <20261210122942.1609436-5-prashant.gupta_3@nxp.com>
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

Use one bounded parser for scanning, devargs lookup and device matching.
Keep type names and per-type device counts in one descriptor table and
reuse packed type/object comparisons.

Allow type-level devargs while preferring exact object matches regardless
of argument order. Keep per-device copies of type-level arguments and
release shared templates only after device cleanup.

Document that object-level arguments replace the whole type-level set,
rather than merging individual options.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  11 +
 doc/guides/rel_notes/release_27_03.rst |   6 +
 drivers/bus/fslmc/bus_fslmc_driver.h   |   1 +
 drivers/bus/fslmc/fslmc_bus.c          | 457 +++++++++++++++++--------
 4 files changed, 330 insertions(+), 145 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 2928575208..cd3ef67a8e 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -468,6 +468,17 @@ Refer to the document :doc:`build_and_test` for details.
       testpmd>
 
 
+FSLMC device arguments support both object-level and type-level matching:
+
+``fslmc:<device>.N,...``
+   Applies only to object ``<device>.N``.
+
+``fslmc:<device>,...``
+   Applies to all ``<device>.*`` objects, for example ``fslmc:dpni,...``.
+
+When both are present, the complete object-level argument set takes precedence;
+it is not merged with the type-level argument set.
+
 * Use dev arg option ``drv_loopback=1`` to loopback packets at
   driver level. Any packet received will be reflected back by the
   driver on same port. e.g. ``fslmc:dpni.1,drv_loopback=1``
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..bf154d22f0 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -56,6 +56,12 @@ New Features
      =======================================================
 
 
+* **Updated NXP FSLMC bus.**
+
+  Added type-level device argument matching, with object-level arguments
+  taking precedence.
+
+
 Removed Items
 -------------
 
diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index 9c4182a42f..2dab742a94 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -121,6 +121,7 @@ struct rte_dpaa2_device {
 	char name[RTE_DEV_NAME_MAX_LEN];
 	const struct rte_fslmc_bus_info *bus_info;
 	bool control_initialized; /**< Control-device setup completed. */
+	bool devargs_owned; /**< Device owns a copy of type-level arguments. */
 };
 
 /**
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index c0f6987311..89ac98b618 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -30,11 +30,32 @@
 #define VFIO_IOMMU_GROUP_PATH "/sys/kernel/iommu_groups"
 
 struct rte_bus rte_fslmc_bus;
-static int fslmc_bus_device_count[DPAA2_DEVTYPE_MAX];
 static struct rte_fslmc_bus_info fslmc_bus_info;
 static struct rte_dpaa2_object_list fslmc_control_handlers =
 	TAILQ_HEAD_INITIALIZER(fslmc_control_handlers);
 
+struct fslmc_dev_desc {
+	uint32_t dev_count;
+	const char *type_name;
+};
+
+static struct fslmc_dev_desc s_fslmc_dev_desc[DPAA2_DEVTYPE_MAX] = {
+	[DPAA2_ETH] = {.type_name = "dpni"},
+	[DPAA2_CRYPTO] = {.type_name = "dpseci"},
+	[DPAA2_CON] = {.type_name = "dpcon"},
+	[DPAA2_BPOOL] = {.type_name = "dpbp"},
+	[DPAA2_IO] = {.type_name = "dpio"},
+	[DPAA2_CI] = {.type_name = "dpci"},
+	[DPAA2_MPORTAL] = {.type_name = "dpmcp"},
+	[DPAA2_QDMA] = {.type_name = "dpdmai"},
+	[DPAA2_MUX] = {.type_name = "dpdmux"},
+	[DPAA2_SW] = {.type_name = "dpsw"},
+	[DPAA2_DPRTC] = {.type_name = "dprtc"},
+	[DPAA2_DPRC] = {.type_name = "dprc"},
+	[DPAA2_MAC] = {.type_name = "dpmac"},
+	[DPAA2_UNKNOWN] = {.type_name = "unknown"},
+};
+
 /*
  * Control devices (MPORTAL, IO, CON, CI, BPOOL, MUX, DPRC) are bus infrastructure,
  * not regular devices. They are initialized during scan/setup and don't participate
@@ -55,40 +76,37 @@ rte_fslmc_get_device_count(enum rte_dpaa2_dev_type device_type)
 {
 	if (device_type >= DPAA2_DEVTYPE_MAX)
 		return 0;
-	return fslmc_bus_device_count[device_type];
+	return s_fslmc_dev_desc[device_type].dev_count;
 }
 
 static int
-compare_dpaa2_devname(struct rte_dpaa2_device *dev1,
-		      struct rte_dpaa2_device *dev2)
+fslmc_dev_compare_id(enum rte_dpaa2_dev_type type1, uint16_t object_id1,
+	enum rte_dpaa2_dev_type type2, uint16_t object_id2)
 {
-	int comp;
+	uint32_t dev1_id, dev2_id;
 
-	if (dev1->dev_type > dev2->dev_type) {
-		comp = 1;
-	} else if (dev1->dev_type < dev2->dev_type) {
-		comp = -1;
-	} else {
-		/* Check the ID as types match */
-		if (dev1->object_id > dev2->object_id)
-			comp = 1;
-		else if (dev1->object_id < dev2->object_id)
-			comp = -1;
-		else
-			comp = 0; /* Duplicate device name */
-	}
+	dev1_id = ((uint32_t)type1) << 16 | object_id1;
+	dev2_id = ((uint32_t)type2) << 16 | object_id2;
 
-	return comp;
+	return (dev1_id > dev2_id) - (dev1_id < dev2_id);
+}
+
+static int
+fslmc_dev_cmp_order(const struct rte_dpaa2_device *dev1,
+	const struct rte_dpaa2_device *dev2)
+{
+	return fslmc_dev_compare_id(dev1->dev_type, dev1->object_id,
+		dev2->dev_type, dev2->object_id);
 }
 
 static void
-insert_in_device_list(struct rte_dpaa2_device *newdev)
+fslmc_insert_dev_in_list(struct rte_dpaa2_device *newdev)
 {
 	int comp, inserted = 0;
 	struct rte_dpaa2_device *dev = NULL;
 
 	RTE_BUS_FOREACH_DEV(dev, &rte_fslmc_bus) {
-		comp = compare_dpaa2_devname(newdev, dev);
+		comp = fslmc_dev_cmp_order(newdev, dev);
 		if (comp < 0) {
 			rte_bus_insert_device(&rte_fslmc_bus, &dev->device, &newdev->device);
 			inserted = 1;
@@ -100,7 +118,19 @@ insert_in_device_list(struct rte_dpaa2_device *newdev)
 		rte_bus_add_device(&rte_fslmc_bus, &newdev->device);
 
 	if (newdev->dev_type < DPAA2_DEVTYPE_MAX)
-		fslmc_bus_device_count[newdev->dev_type]++;
+		s_fslmc_dev_desc[newdev->dev_type].dev_count++;
+}
+
+static void
+fslmc_dev_free_devargs(struct rte_dpaa2_device *dev)
+{
+	if (!dev->devargs_owned)
+		return;
+
+	rte_devargs_reset(dev->device.devargs);
+	free(dev->device.devargs);
+	dev->device.devargs = NULL;
+	dev->devargs_owned = false;
 }
 
 static void
@@ -109,7 +139,8 @@ fslmc_bus_free_device(struct rte_device *rte_dev)
 	struct rte_dpaa2_device *dev = RTE_BUS_DEVICE(rte_dev, *dev);
 
 	if (dev->dev_type < DPAA2_DEVTYPE_MAX)
-		fslmc_bus_device_count[dev->dev_type]--;
+		s_fslmc_dev_desc[dev->dev_type].dev_count--;
+	fslmc_dev_free_devargs(dev);
 	free(dev);
 }
 
@@ -121,14 +152,14 @@ fslmc_bus_remove_device(struct rte_dpaa2_device *dev)
 }
 
 static void
-insert_in_control_device_list(struct rte_dpaa2_device *dev)
+fslmc_insert_control_dev_in_list(struct rte_dpaa2_device *dev)
 {
 	struct rte_device *rte_dev;
 	struct rte_device *prev;
 
 	prev = NULL;
 	TAILQ_FOREACH(rte_dev, &fslmc_control_devices, next) {
-		if (compare_dpaa2_devname(dev, RTE_BUS_DEVICE(rte_dev, *dev)) < 0)
+		if (fslmc_dev_cmp_order(dev, RTE_BUS_DEVICE(rte_dev, *dev)) < 0)
 			break;
 		prev = rte_dev;
 	}
@@ -139,7 +170,7 @@ insert_in_control_device_list(struct rte_dpaa2_device *dev)
 		TAILQ_INSERT_HEAD(&fslmc_control_devices, &dev->device, next);
 
 	if (dev->dev_type < DPAA2_DEVTYPE_MAX)
-		fslmc_bus_device_count[dev->dev_type]++;
+		s_fslmc_dev_desc[dev->dev_type].dev_count++;
 }
 
 static void
@@ -150,7 +181,7 @@ fslmc_remove_control_device(struct rte_dpaa2_device *dev)
 }
 
 static void
-dump_device_list(void)
+fslmc_dump_device_list(void)
 {
 	struct rte_dpaa2_device *dev;
 	struct rte_device *rte_dev;
@@ -170,49 +201,196 @@ dump_device_list(void)
 }
 
 static int
-fslmc_scan_one_device(char *dev_name)
+fslmc_dev_get_type_by_name(const char *name, size_t len,
+	enum rte_dpaa2_dev_type *dev_type)
 {
-	enum rte_dpaa2_dev_type dev_type = DPAA2_UNKNOWN;
-	struct rte_dpaa2_device *dev = NULL;
-	static const struct {
-		const char *prefix;
-		enum rte_dpaa2_dev_type type;
-	} dev_types[] = {
-		{ "dpni.", DPAA2_ETH },
-		{ "dpseci.", DPAA2_CRYPTO },
-		{ "dpcon.", DPAA2_CON },
-		{ "dpbp.", DPAA2_BPOOL },
-		{ "dpio.", DPAA2_IO },
-		{ "dpci.", DPAA2_CI },
-		{ "dpmcp.", DPAA2_MPORTAL },
-		{ "dpdmai.", DPAA2_QDMA },
-		{ "dpdmux.", DPAA2_MUX },
-		{ "dprtc.", DPAA2_DPRTC },
-		{ "dprc.", DPAA2_DPRC },
-	};
-	char *dev_id;
-	int ret = -1;
+	enum rte_dpaa2_dev_type i;
+	const char *type_name;
+
+	for (i = 0; i < DPAA2_DEVTYPE_MAX; i++) {
+		type_name = s_fslmc_dev_desc[i].type_name;
+		if (strlen(type_name) == len && !strncmp(type_name, name, len)) {
+			*dev_type = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+#define FSLMC_IS_BUS_OR_NAME_PREFIX(name, prefix_len, bus_name) \
+	(((prefix_len) == strlen((bus_name)) && \
+	!strncmp((name), (bus_name), strlen((bus_name)))) || \
+	((prefix_len) == (sizeof("name") - 1) && \
+	!strncmp((name), "name", sizeof("name") - 1)))
+
+static int
+fslmc_dev_parse_name(const char *name, const char **obj_name,
+	enum rte_dpaa2_dev_type *dev_type, bool *has_object_id,
+	uint16_t *object_id)
+{
+	size_t bus_len, type_len, prefix_len;
+	const char *dev = name, *sep, *dot, *bus_name, *id;
+	enum rte_dpaa2_dev_type parsed_dev_type;
+	uint32_t parsed_object_id = 0;
+	int ret;
 
-	if (dev_name == NULL)
+	if (!name || !has_object_id)
+		return -EINVAL;
+
+	bus_name = rte_bus_name(&rte_fslmc_bus);
+	bus_len = strlen(bus_name);
+	sep = strchr(name, ':');
+	if (sep) {
+		prefix_len = sep - name;
+		if (!FSLMC_IS_BUS_OR_NAME_PREFIX(name, prefix_len, bus_name))
+			return -EINVAL;
+		dev = sep + 1;
+	} else {
+		sep = strchr(name, '=');
+		if (sep) {
+			prefix_len = sep - name;
+			if (!FSLMC_IS_BUS_OR_NAME_PREFIX(name, prefix_len, bus_name))
+				return -EINVAL;
+			dev = sep + 1;
+		} else if (!strncmp(name, bus_name, bus_len) && name[bus_len] == '.') {
+			dev = name + bus_len + 1;
+		}
+	}
+
+	if (strnlen(dev, RTE_DEV_NAME_MAX_LEN) == RTE_DEV_NAME_MAX_LEN)
+		return -EINVAL;
+
+	dot = strchr(dev, '.');
+	type_len = dot ? (size_t)(dot - dev) : strlen(dev);
+	ret = fslmc_dev_get_type_by_name(dev, type_len, &parsed_dev_type);
+	if (ret)
 		return ret;
 
-	for (unsigned int i = 0; i < RTE_DIM(dev_types); i++) {
-		if (strncmp(dev_types[i].prefix, dev_name, strlen(dev_types[i].prefix)) != 0)
+	if (!dot) {
+		*has_object_id = false;
+	} else {
+		if (!dot[1])
+			return -EINVAL;
+		for (id = dot + 1; *id; id++) {
+			if (*id < '0' || *id > '9')
+				return -EINVAL;
+			parsed_object_id = parsed_object_id * 10 + (*id - '0');
+			if (parsed_object_id > UINT16_MAX)
+				return -EINVAL;
+		}
+		*has_object_id = true;
+		if (object_id)
+			*object_id = parsed_object_id;
+	}
+
+	if (dev_type)
+		*dev_type = parsed_dev_type;
+	if (obj_name)
+		*obj_name = dev;
+	return 0;
+}
+
+static struct rte_devargs *
+fslmc_dev_find_devargs(const char *name, bool *type_match)
+{
+	struct rte_devargs *devargs, *type_devargs = NULL;
+	const char *bus_name;
+	enum rte_dpaa2_dev_type dev_type, devargs_type;
+	bool has_object_id, devargs_has_object_id;
+	uint16_t object_id, devargs_object_id;
+	int ret;
+
+	*type_match = false;
+	ret = fslmc_dev_parse_name(name, NULL, &dev_type, &has_object_id, &object_id);
+	if (ret)
+		return NULL;
+
+	bus_name = rte_bus_name(&rte_fslmc_bus);
+	RTE_EAL_DEVARGS_FOREACH(bus_name, devargs) {
+		ret = fslmc_dev_parse_name(devargs->name, NULL, &devargs_type,
+			&devargs_has_object_id, &devargs_object_id);
+		if (ret || devargs_type != dev_type)
 			continue;
-		dev_id = dev_name + strlen(dev_types[i].prefix);
-		dev_type = dev_types[i].type;
-		break;
+		if (has_object_id && devargs_has_object_id &&
+		    !fslmc_dev_compare_id(dev_type, object_id, devargs_type, devargs_object_id))
+			return devargs;
+		if (!devargs_has_object_id && !type_devargs)
+			type_devargs = devargs;
 	}
 
-	if (dev_type == DPAA2_UNKNOWN) {
-		char *ptr = strchr(dev_name, '.');
+	*type_match = type_devargs != NULL;
+	return type_devargs;
+}
 
-		if (ptr == NULL) {
-			DPAA2_BUS_ERR("Invalid device found: (%s)", dev_name);
-			ret = 0;
-			goto cleanup;
+static int
+fslmc_dev_update_devargs(struct rte_dpaa2_device *dev)
+{
+	struct rte_devargs *devargs, *copy = NULL;
+	bool type_match;
+	int ret;
+
+	devargs = fslmc_dev_find_devargs(dev->device.name, &type_match);
+	if (type_match) {
+		copy = calloc(1, sizeof(*copy));
+		if (!copy) {
+			DPAA2_BUS_ERR("Unable to allocate devargs for %s", dev->device.name);
+			return -ENOMEM;
 		}
-		dev_id = ptr + 1;
+
+		/* Reparse so the device owns all backing strings, including layers. */
+		if (devargs->bus_str) {
+			ret = rte_devargs_parsef(copy, "%s%s%s%s%s",
+				devargs->bus_str,
+				devargs->cls_str ? "/" : "",
+				devargs->cls_str ? devargs->cls_str : "",
+				devargs->drv_str ? "/" : "",
+				devargs->drv_str ? devargs->drv_str : "");
+		} else {
+			ret = rte_devargs_parsef(copy, "%s:%s,%s",
+				rte_bus_name(&rte_fslmc_bus), dev->device.name,
+				devargs->args ? devargs->args : "");
+		}
+		if (ret)
+			goto error;
+		/* Generic per-device cleanup must not remove the shared type template. */
+		ret = rte_strscpy(copy->name, dev->device.name, sizeof(copy->name));
+		if (ret < 0)
+			goto error;
+		copy->type = devargs->type;
+		copy->policy = devargs->policy;
+	}
+
+	fslmc_dev_free_devargs(dev);
+	dev->device.devargs = copy ? copy : devargs;
+	dev->devargs_owned = type_match;
+	return 0;
+
+error:
+	DPAA2_BUS_ERR("Unable to copy devargs for %s: %d", dev->device.name, ret);
+	rte_devargs_reset(copy);
+	free(copy);
+	return ret;
+}
+
+static int
+fslmc_scan_one_device(char *dev_name)
+{
+	enum rte_dpaa2_dev_type dev_type;
+	struct rte_dpaa2_device *dev = NULL;
+	struct rte_devargs *devargs;
+	uint16_t object_id;
+	bool has_object_id, type_match;
+	int ret;
+
+	if (!dev_name) {
+		DPAA2_BUS_ERR("Device name is NULL");
+		return -EINVAL;
+	}
+	ret = fslmc_dev_parse_name(dev_name, NULL, &dev_type, &has_object_id, &object_id);
+	if (ret || !has_object_id) {
+		DPAA2_BUS_DEBUG("Skipping non-object directory (%s)", dev_name);
+		return 0;
 	}
 
 	/*
@@ -224,7 +402,7 @@ fslmc_scan_one_device(char *dev_name)
 	 * mode as they are initialized by fslmc_bus_process_ctrldevs(), not probed.
 	 */
 	if (dev_type != DPAA2_MPORTAL && dev_type != DPAA2_IO) {
-		struct rte_devargs *devargs = rte_bus_find_devargs(&rte_fslmc_bus, dev_name);
+		devargs = fslmc_dev_find_devargs(dev_name, &type_match);
 
 		if (devargs && devargs->policy == RTE_DEV_BLOCKED) {
 			DPAA2_BUS_DEBUG("Skipping blocklisted device (%s)", dev_name);
@@ -256,12 +434,7 @@ fslmc_scan_one_device(char *dev_name)
 
 	dev->device.numa_node = SOCKET_ID_ANY;
 	dev->dev_type = dev_type;
-
-	if (sscanf(dev_id, "%hu", &dev->object_id) != 1) {
-		DPAA2_BUS_ERR("Failed to parse object ID");
-		ret = -EINVAL;
-		goto cleanup;
-	}
+	dev->object_id = object_id;
 
 	if (rte_strscpy(dev->name, dev_name, sizeof(dev->name)) < 0) {
 		DPAA2_BUS_ERR("Unable to copy device name: %s", rte_strerror(rte_errno));
@@ -269,107 +442,75 @@ fslmc_scan_one_device(char *dev_name)
 		goto cleanup;
 	}
 	dev->device.name = dev->name;
-	dev->device.devargs = rte_bus_find_devargs(&rte_fslmc_bus, dev_name);
+	ret = fslmc_dev_update_devargs(dev);
+	if (ret)
+		goto cleanup;
 	dev->bus_info = &fslmc_bus_info;
 
 	switch (dev_type) {
 	case DPAA2_ETH:
 	case DPAA2_CRYPTO:
 	case DPAA2_QDMA:
-		insert_in_device_list(dev);
+		fslmc_insert_dev_in_list(dev);
 		break;
 	default:
-		insert_in_control_device_list(dev);
+		fslmc_insert_control_dev_in_list(dev);
 		break;
 	}
 
 	return 0;
 cleanup:
+	fslmc_dev_free_devargs(dev);
 	free(dev);
 	return ret;
 }
 
 static int
-rte_fslmc_parse(const char *name, void *addr)
+fslmc_bus_parse(const char *name, void *addr)
 {
-	uint16_t dev_id;
-	const char *t_ptr;
-	const char *sep;
-	uint8_t sep_exists = 0;
-	int ret = -1;
-
-	/* There are multiple ways this can be called, with bus:dev, name=dev
-	 * or just dev. In all cases, the 'addr' is actually a string.
-	 */
-	sep = strchr(name, ':');
-	if (!sep) {
-		/* check for '=' */
-		sep = strchr(name, '=');
-		if (!sep)
-			sep_exists = 0;
-		else
-			sep_exists = 1;
-	} else
-		sep_exists = 1;
+	const char *obj_name;
+	bool has_object_id;
+	int ret;
 
-	/* Check if starting part if either of 'fslmc:' or 'name=', separator
-	 * exists.
-	 */
-	if (sep_exists) {
-		/* If either of "fslmc" or "name" are starting part */
-		if (!strncmp(name, rte_fslmc_bus.name, strlen(rte_fslmc_bus.name)) ||
-		   (!strncmp(name, "name", strlen("name")))) {
-			goto jump_out;
-		} else {
-			DPAA2_BUS_DEBUG("Invalid device for matching (%s).",
-					name);
-			ret = -EINVAL;
-			goto err_out;
-		}
-	} else
-		sep = name;
-
-jump_out:
-	/* Validate device name */
-	if (strncmp("dpni", sep, 4) &&
-	    strncmp("dpseci", sep, 6) &&
-	    strncmp("dpcon", sep, 5) &&
-	    strncmp("dpbp", sep, 4) &&
-	    strncmp("dpio", sep, 4) &&
-	    strncmp("dpci", sep, 4) &&
-	    strncmp("dpmcp", sep, 5) &&
-	    strncmp("dpdmai", sep, 6) &&
-	    strncmp("dpdmux", sep, 6)) {
-		DPAA2_BUS_DEBUG("Unknown or unsupported device (%s)", sep);
-		ret = -EINVAL;
-		goto err_out;
+	ret = fslmc_dev_parse_name(name, &obj_name, NULL, &has_object_id, NULL);
+	if (ret) {
+		DPAA2_BUS_DEBUG("Unknown or unsupported device (%s)", name);
+		return ret;
 	}
 
-	t_ptr = strchr(sep, '.');
-	if (!t_ptr || sscanf(t_ptr + 1, "%hu", &dev_id) != 1) {
-		DPAA2_BUS_ERR("Missing device id in device name (%s)", sep);
-		ret = -EINVAL;
-		goto err_out;
+	if (addr) {
+		ret = rte_strscpy(addr, obj_name, RTE_DEV_NAME_MAX_LEN);
+		if (ret < 0)
+			return ret;
 	}
-
-	if (addr)
-		strcpy(addr, sep);
-
-	ret = 0;
-err_out:
-	return ret;
+	return 0;
 }
 
 static int
-fslmc_dev_compare(const char *name1, const char *name2)
+fslmc_bus_dev_compare(const char *name1, const char *name2)
 {
-	char devname1[32], devname2[32];
+	enum rte_dpaa2_dev_type dev_type1, dev_type2;
+	bool has_object_id1, has_object_id2, type_match;
+	uint16_t object_id1, object_id2;
+	int ret;
 
-	if (rte_fslmc_parse(name1, devname1) != 0 ||
-			rte_fslmc_parse(name2, devname2) != 0)
-		return 1;
+	ret = fslmc_dev_parse_name(name1, NULL, &dev_type1, &has_object_id1, &object_id1);
+	if (ret)
+		return ret;
+	ret = fslmc_dev_parse_name(name2, NULL, &dev_type2, &has_object_id2, &object_id2);
+	if (ret)
+		return ret;
+	if (dev_type1 != dev_type2)
+		return fslmc_dev_compare_id(dev_type1, 0, dev_type2, 0);
 
-	return strncmp(devname1, devname2, sizeof(devname1));
+	if (has_object_id1 && !has_object_id2) {
+		/* Generic lookup must prefer an explicit object over its type template. */
+		if (fslmc_dev_find_devargs(name1, &type_match) && !type_match)
+			return 1;
+	}
+	if (!has_object_id1 || !has_object_id2)
+		return 0;
+	return fslmc_dev_compare_id(dev_type1, object_id1, dev_type2, object_id2);
 }
 
 static int
@@ -474,12 +615,22 @@ fslmc_bus_scan(void)
 	static int process_once;
 	int groupid;
 	char *group_name;
+	bool has_object_id;
 
 	if (process_once) {
 		DPAA2_BUS_DEBUG("Fslmc bus already scanned. Not rescanning");
 		RTE_BUS_FOREACH_DEV(dev, &rte_fslmc_bus) {
-			dev->device.devargs = rte_bus_find_devargs(&rte_fslmc_bus,
-				dev->device.name);
+			ret = fslmc_dev_parse_name(dev->device.name, NULL, NULL,
+				&has_object_id, NULL);
+			if (!ret && !has_object_id)
+				ret = -EINVAL;
+			if (ret) {
+				DPAA2_BUS_ERR("Invalid device found: (%s)", dev->device.name);
+				goto scan_fail;
+			}
+			ret = fslmc_dev_update_devargs(dev);
+			if (ret)
+				goto scan_fail;
 		}
 		return 0;
 	}
@@ -521,6 +672,9 @@ fslmc_bus_scan(void)
 	while ((entry = readdir(dir)) != NULL) {
 		if (entry->d_name[0] == '.' || entry->d_type != DT_DIR)
 			continue;
+		ret = fslmc_dev_parse_name(entry->d_name, NULL, NULL, &has_object_id, NULL);
+		if (ret || !has_object_id)
+			continue;
 
 		ret = fslmc_scan_one_device(entry->d_name);
 		if (ret != 0) {
@@ -533,7 +687,7 @@ fslmc_bus_scan(void)
 
 	DPAA2_BUS_INFO("FSLMC Bus scan completed");
 	/* If debugging is enabled, device list is dumped to log output */
-	dump_device_list();
+	fslmc_dump_device_list();
 
 	process_once = 1;
 
@@ -788,6 +942,8 @@ fslmc_bus_match(const struct rte_driver *drv, const struct rte_device *dev)
 static int
 fslmc_bus_cleanup(struct rte_bus *bus)
 {
+	struct rte_devargs *devargs, *next;
+	bool has_object_id;
 	int ret;
 
 	ret = rte_bus_generic_cleanup(bus);
@@ -805,6 +961,17 @@ fslmc_bus_cleanup(struct rte_bus *bus)
 		fslmc_remove_control_device(dev);
 	}
 
+	/* Type-level templates outlive all device-owned copies. */
+	for (devargs = rte_devargs_next(rte_bus_name(bus), NULL); devargs; devargs = next) {
+		next = rte_devargs_next(rte_bus_name(bus), devargs);
+		ret = fslmc_dev_parse_name(devargs->name, NULL, NULL, &has_object_id, NULL);
+		if (ret || has_object_id)
+			continue;
+		ret = rte_devargs_remove(devargs);
+		if (ret)
+			DPAA2_BUS_ERR("Unable to remove type-level devargs: %d", ret);
+	}
+
 	return 0;
 }
 
@@ -940,8 +1107,8 @@ struct rte_bus rte_fslmc_bus = {
 	.probe = fslmc_bus_probe,
 	.free_device = fslmc_bus_free_device,
 	.cleanup = fslmc_bus_cleanup,
-	.parse = rte_fslmc_parse,
-	.dev_compare = fslmc_dev_compare,
+	.parse = fslmc_bus_parse,
+	.dev_compare = fslmc_bus_dev_compare,
 	.find_device = rte_bus_generic_find_device,
 	.get_iommu_class = fslmc_bus_get_iommu_class,
 	.match = fslmc_bus_match,
-- 
2.43.0


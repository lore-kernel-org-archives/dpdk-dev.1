Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC2B606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FiyzVr7H
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 48107402DA;
	Mon,  7 Dec 2026 11:33:40 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id DAE5F402D6
 for <dev@dpdk.org>; Mon,  7 Dec 2026 11:33:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796639619;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=U4HXGHJ9o7LKPuq/FLNr5n6Y9xp39Vpz60Jsa/4eGFM=;
 b=FiyzVr7HUcyFt7yChgU2FlnjH4k5nnSpctPCTV11TFCD0T2ciARgD5F72MOMo8RwAgs6Js
 2ds0AA6u7Qzt+wAKIsb2M8J4WqMhdRd672vMpLcxUsJm7RWXe6siUX79/Npk+pAp+lG3mg
 laVhaTE+pgPfaIDcAx8HSGJB1d84ZwY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-81-1sZFNhgwPKmL-E-tubKj0A-1; Mon,
 7 Dec 2026 10:33:33 +0000
X-MC-Unique: 1sZFNhgwPKmL-E-tubKj0A-1
X-Mimecast-MFC-AGG-ID: 1sZFNhgwPKmL-E-tubKj0A_1796639612
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4DC4A1955DBB; Mon,  7 Dec 2026 10:33:32 +0000 (UTC)
Received: from dmarchan-thinkpadx1carbongen13.rmtfr.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E1BDC1955D96; Mon,  7 Dec 2026 10:33:30 +0000 (UTC)
From: David Marchand <david.marchand@redhat.com>
To: dev@dpdk.org
Cc: cheryl.bansal@altera.com, Chenbo Xia <chenbox@nvidia.com>,
 Nipun Gupta <nipun.gupta@amd.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH] bus/pci: factor kernel-driver dispatch into ops table
Date: Mon,  7 Dec 2026 11:33:01 +0100
Message-ID: <20261207103301.859340-1-david.marchand@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YIIvvOdAs5_B1Rn0uJVU8oz-vWxn8enCDWu9v5AYr30_1796639612
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rte_pci_map_device() and rte_pci_unmap_device() entry points were
implemented once per platform (Linux, FreeBSD, Windows), each with its
own switch on the kernel driver type.

Introduce an internal ops table, struct pci_driver_ops,
describing what a kernel-driver access mechanism (VFIO, UIO, netuio)
can do with a device.
Each platform now only provides pci_driver_ops_get(), which returns
the ops of the mechanism managing a given device, and the now shared
rte_pci_map_device() and rte_pci_unmap_device() implementations
in pci_common.c dispatch through it.

A NULL ops member means the operation is a no-op for the mechanism,
while a NULL ops table means the device is not managed by a supported
kernel driver.

Platform-specific behavior is preserved: Linux keeps its VFIO-enabled
and physical-address gates, and Windows still fails mapping for devices
not bound to netuio.

This is a pure refactor with no behavior change.

Signed-off-by: David Marchand <david.marchand@redhat.com>
---
 drivers/bus/pci/bsd/pci.c        | 37 ++++---------------------
 drivers/bus/pci/linux/pci.c      | 47 ++++----------------------------
 drivers/bus/pci/linux/pci_init.h |  5 ++--
 drivers/bus/pci/linux/pci_uio.c  |  4 +++
 drivers/bus/pci/linux/pci_vfio.c | 21 +++++++++++---
 drivers/bus/pci/pci_common.c     | 34 +++++++++++++++++++++++
 drivers/bus/pci/pci_common_uio.c |  9 ++++--
 drivers/bus/pci/private.h        | 43 ++++++++++++++++++-----------
 drivers/bus/pci/windows/pci.c    | 43 +++++++++++++++--------------
 9 files changed, 123 insertions(+), 120 deletions(-)

diff --git a/drivers/bus/pci/bsd/pci.c b/drivers/bus/pci/bsd/pci.c
index 2d29f8d2e2..5992d5424b 100644
--- a/drivers/bus/pci/bsd/pci.c
+++ b/drivers/bus/pci/bsd/pci.c
@@ -48,42 +48,15 @@
  * PCI probing under BSD.
  */
 
-/* Map pci device */
-RTE_EXPORT_SYMBOL(rte_pci_map_device)
-int
-rte_pci_map_device(struct rte_pci_device *dev)
-{
-	int ret = -1;
-
-	/* try mapping the NIC resources */
-	switch (dev->kdrv) {
-	case RTE_PCI_KDRV_NIC_UIO:
-		/* map resources for devices that use uio */
-		ret = pci_uio_map_resource(dev);
-		break;
-	default:
-		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
-		ret = 1;
-		break;
-	}
-
-	return ret;
-}
-
-/* Unmap pci device */
-RTE_EXPORT_SYMBOL(rte_pci_unmap_device)
-void
-rte_pci_unmap_device(struct rte_pci_device *dev)
+const struct pci_driver_ops *
+pci_driver_ops_get(const struct rte_pci_device *dev)
 {
-	/* try unmapping the NIC resources */
+	/* try the nic_uio driver */
 	switch (dev->kdrv) {
 	case RTE_PCI_KDRV_NIC_UIO:
-		/* unmap resources for devices that use uio */
-		pci_uio_unmap_resource(dev);
-		break;
+		return &pci_uio_ops;
 	default:
-		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
-		break;
+		return NULL;
 	}
 }
 
diff --git a/drivers/bus/pci/linux/pci.c b/drivers/bus/pci/linux/pci.c
index 28949e3720..6ecff93939 100644
--- a/drivers/bus/pci/linux/pci.c
+++ b/drivers/bus/pci/linux/pci.c
@@ -55,54 +55,17 @@ pci_get_kernel_driver_by_path(const char *filename, char *dri_name,
 	return -1;
 }
 
-/* Map pci device */
-RTE_EXPORT_SYMBOL(rte_pci_map_device)
-int
-rte_pci_map_device(struct rte_pci_device *dev)
-{
-	int ret = -1;
-
-	/* try mapping the NIC resources using VFIO if it exists */
-	switch (dev->kdrv) {
-	case RTE_PCI_KDRV_VFIO:
-		if (pci_vfio_is_enabled())
-			ret = pci_vfio_map_resource(dev);
-		break;
-	case RTE_PCI_KDRV_IGB_UIO:
-	case RTE_PCI_KDRV_UIO_GENERIC:
-		if (rte_eal_using_phys_addrs()) {
-			/* map resources for devices that use uio */
-			ret = pci_uio_map_resource(dev);
-		}
-		break;
-	default:
-		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
-		ret = 1;
-		break;
-	}
-
-	return ret;
-}
-
-/* Unmap pci device */
-RTE_EXPORT_SYMBOL(rte_pci_unmap_device)
-void
-rte_pci_unmap_device(struct rte_pci_device *dev)
+const struct pci_driver_ops *
+pci_driver_ops_get(const struct rte_pci_device *dev)
 {
-	/* try unmapping the NIC resources using VFIO if it exists */
 	switch (dev->kdrv) {
 	case RTE_PCI_KDRV_VFIO:
-		if (pci_vfio_is_enabled())
-			pci_vfio_unmap_resource(dev);
-		break;
+		return &pci_vfio_ops;
 	case RTE_PCI_KDRV_IGB_UIO:
 	case RTE_PCI_KDRV_UIO_GENERIC:
-		/* unmap resources for devices that use uio */
-		pci_uio_unmap_resource(dev);
-		break;
+		return &pci_uio_ops;
 	default:
-		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
-		break;
+		return NULL;
 	}
 }
 
diff --git a/drivers/bus/pci/linux/pci_init.h b/drivers/bus/pci/linux/pci_init.h
index 6949dd57d9..b95c30d553 100644
--- a/drivers/bus/pci/linux/pci_init.h
+++ b/drivers/bus/pci/linux/pci_init.h
@@ -67,9 +67,8 @@ void pci_vfio_ioport_write(struct rte_pci_ioport *p,
 			   const void *data, size_t len, off_t offset);
 int pci_vfio_ioport_unmap(struct rte_pci_ioport *p);
 
-/* map/unmap VFIO resource prototype */
-int pci_vfio_map_resource(struct rte_pci_device *dev);
-int pci_vfio_unmap_resource(struct rte_pci_device *dev);
+/* VFIO device ops */
+extern const struct pci_driver_ops pci_vfio_ops;
 
 int pci_vfio_is_enabled(void);
 
diff --git a/drivers/bus/pci/linux/pci_uio.c b/drivers/bus/pci/linux/pci_uio.c
index 0983474994..d9c6ab0d2f 100644
--- a/drivers/bus/pci/linux/pci_uio.c
+++ b/drivers/bus/pci/linux/pci_uio.c
@@ -216,6 +216,10 @@ pci_uio_alloc_resource(struct rte_pci_device *dev,
 
 	loc = &dev->addr;
 
+	/* uio devices can only be used with physical addresses */
+	if (!rte_eal_using_phys_addrs())
+		return -1;
+
 	/* find uio resource */
 	uio_num = pci_get_uio_dev(dev, dirname, sizeof(dirname), 1);
 	if (uio_num < 0) {
diff --git a/drivers/bus/pci/linux/pci_vfio.c b/drivers/bus/pci/linux/pci_vfio.c
index 4363d7ff2c..bc3b5cd031 100644
--- a/drivers/bus/pci/linux/pci_vfio.c
+++ b/drivers/bus/pci/linux/pci_vfio.c
@@ -1015,9 +1015,13 @@ pci_vfio_map_resource_secondary(struct rte_pci_device *dev)
  * map the PCI resources of a PCI device in virtual memory (VFIO version).
  * primary and secondary processes follow almost exactly the same path
  */
-int
+static int
 pci_vfio_map_resource(struct rte_pci_device *dev)
 {
+	/* try mapping the NIC resources using VFIO if it exists */
+	if (!pci_vfio_is_enabled())
+		return -1;
+
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
 		return pci_vfio_map_resource_primary(dev);
 	else
@@ -1156,15 +1160,24 @@ pci_vfio_unmap_resource_secondary(struct rte_pci_device *dev)
 	return 0;
 }
 
-int
+static void
 pci_vfio_unmap_resource(struct rte_pci_device *dev)
 {
+	/* try unmapping the NIC resources using VFIO if it exists */
+	if (!pci_vfio_is_enabled())
+		return;
+
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
-		return pci_vfio_unmap_resource_primary(dev);
+		pci_vfio_unmap_resource_primary(dev);
 	else
-		return pci_vfio_unmap_resource_secondary(dev);
+		pci_vfio_unmap_resource_secondary(dev);
 }
 
+const struct pci_driver_ops pci_vfio_ops = {
+	.map = pci_vfio_map_resource,
+	.unmap = pci_vfio_unmap_resource,
+};
+
 int
 pci_vfio_ioport_map(struct rte_pci_device *dev, int bar,
 		    struct rte_pci_ioport *p)
diff --git a/drivers/bus/pci/pci_common.c b/drivers/bus/pci/pci_common.c
index 3770b4ad75..d561c1a0eb 100644
--- a/drivers/bus/pci/pci_common.c
+++ b/drivers/bus/pci/pci_common.c
@@ -141,6 +141,40 @@ pci_unmap_resource(void *requested_addr, size_t size)
 		PCI_LOG(DEBUG, "  PCI memory unmapped at %p", requested_addr);
 }
 
+/* Map pci device */
+RTE_EXPORT_SYMBOL(rte_pci_map_device)
+int
+rte_pci_map_device(struct rte_pci_device *dev)
+{
+	const struct pci_driver_ops *ops = pci_driver_ops_get(dev);
+
+	if (ops == NULL) {
+		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
+		return 1;
+	}
+
+	if (ops->map == NULL)
+		return 0;
+
+	return ops->map(dev);
+}
+
+/* Unmap pci device */
+RTE_EXPORT_SYMBOL(rte_pci_unmap_device)
+void
+rte_pci_unmap_device(struct rte_pci_device *dev)
+{
+	const struct pci_driver_ops *ops = pci_driver_ops_get(dev);
+
+	if (ops == NULL) {
+		PCI_LOG(DEBUG, "  Not managed by a supported kernel driver, skipped");
+		return;
+	}
+
+	if (ops->unmap != NULL)
+		ops->unmap(dev);
+}
+
 static bool
 pci_bus_match(const struct rte_driver *drv, const struct rte_device *dev)
 {
diff --git a/drivers/bus/pci/pci_common_uio.c b/drivers/bus/pci/pci_common_uio.c
index 52a10f806a..20625783b8 100644
--- a/drivers/bus/pci/pci_common_uio.c
+++ b/drivers/bus/pci/pci_common_uio.c
@@ -92,7 +92,7 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
 }
 
 /* map the PCI resource of a PCI device in virtual memory */
-int
+static int
 pci_uio_map_resource(struct rte_pci_device *dev)
 {
 	int i, map_idx = 0, ret;
@@ -205,7 +205,7 @@ pci_uio_find_resource(struct rte_pci_device *dev)
 }
 
 /* unmap the PCI resource of a PCI device in virtual memory */
-void
+static void
 pci_uio_unmap_resource(struct rte_pci_device *dev)
 {
 	struct mapped_pci_resource *uio_res;
@@ -237,3 +237,8 @@ pci_uio_unmap_resource(struct rte_pci_device *dev)
 	/* free uio resource */
 	rte_free(uio_res);
 }
+
+const struct pci_driver_ops pci_uio_ops = {
+	.map = pci_uio_map_resource,
+	.unmap = pci_uio_unmap_resource,
+};
diff --git a/drivers/bus/pci/private.h b/drivers/bus/pci/private.h
index f266a1b04d..5bd9040bc8 100644
--- a/drivers/bus/pci/private.h
+++ b/drivers/bus/pci/private.h
@@ -103,6 +103,31 @@ struct mapped_pci_resource {
 /** mapped pci device list */
 TAILQ_HEAD(mapped_pci_res_list, mapped_pci_resource);
 
+/**
+ * Operations to access a PCI device through the kernel driver it is bound to (VFIO, UIO, netuio).
+ * A NULL member means the operation is a no-op for this mechanism.
+ */
+struct pci_driver_ops {
+	/** Map the device resources in virtual memory. */
+	int (*map)(struct rte_pci_device *dev);
+	/** Unmap the device resources. */
+	void (*unmap)(struct rte_pci_device *dev);
+};
+
+/**
+ * Get the operations of the mechanism managing a device.
+ *
+ * @param dev
+ *   PCI device.
+ *
+ * @return
+ *   Pointer to the operations of the mechanism managing the device, or NULL if the device is not
+ *   managed by a supported kernel driver and should be skipped.
+ *   A platform may instead return ops whose callbacks fail, to reject the device rather than
+ *   skip it, as Windows does for devices not bound to netuio.
+ */
+const struct pci_driver_ops *pci_driver_ops_get(const struct rte_pci_device *dev);
+
 /**
  * Map a particular resource from a file.
  *
@@ -133,22 +158,8 @@ void *pci_map_resource(void *requested_addr, int fd, off_t offset,
  */
 void pci_unmap_resource(void *requested_addr, size_t size);
 
-/**
- * Map the PCI resource of a PCI device in virtual memory
- *
- * This function is private to EAL.
- *
- * @return
- *   0 on success, negative on error
- */
-int pci_uio_map_resource(struct rte_pci_device *dev);
-
-/**
- * Unmap the PCI resource of a PCI device
- *
- * This function is private to EAL.
- */
-void pci_uio_unmap_resource(struct rte_pci_device *dev);
+/* uio device ops */
+extern const struct pci_driver_ops pci_uio_ops;
 
 /**
  * Allocate uio resource for PCI device
diff --git a/drivers/bus/pci/windows/pci.c b/drivers/bus/pci/windows/pci.c
index 383c6bdc2f..c54bde758c 100644
--- a/drivers/bus/pci/windows/pci.c
+++ b/drivers/bus/pci/windows/pci.c
@@ -37,31 +37,32 @@ DEFINE_DEVPROPKEY(DEVPKEY_Device_Numa_Node, 0x540b947e, 0x8b40, 0x45bc,
  * but need to be defined for compilation purposes
  */
 
-/* Map pci device */
-RTE_EXPORT_SYMBOL(rte_pci_map_device)
-int
-rte_pci_map_device(struct rte_pci_device *dev)
+static int
+pci_unsupported_map(struct rte_pci_device *dev __rte_unused)
 {
-	/* Only return success for devices bound to netuio.
-	 * Devices that are bound to netuio are mapped at
-	 * the bus probing stage.
-	 */
-	if (dev->kdrv == RTE_PCI_KDRV_NET_UIO)
-		return 0;
-	else
-		return -1;
+	/* Only devices bound to netuio can be mapped. */
+	return -1;
 }
 
-/* Unmap pci device */
-RTE_EXPORT_SYMBOL(rte_pci_unmap_device)
-void
-rte_pci_unmap_device(struct rte_pci_device *dev __rte_unused)
+static const struct pci_driver_ops pci_netuio_ops = {
+	/* Devices bound to netuio are mapped at the bus scan stage, nothing to do here. */
+	.map = NULL,
+	.unmap = NULL,
+};
+
+/* Devices not bound to netuio are rejected rather than skipped: mapping them fails
+ * instead of reporting "no driver found".
+ */
+static const struct pci_driver_ops pci_unsupported_ops = {
+	.map = pci_unsupported_map,
+};
+
+const struct pci_driver_ops *
+pci_driver_ops_get(const struct rte_pci_device *dev)
 {
-	/* This function is not implemented on Windows.
-	 * We really should short-circuit the call to these functions by
-	 * clearing the RTE_PCI_DRV_NEED_MAPPING flag
-	 * in the rte_pci_driver flags.
-	 */
+	if (dev->kdrv == RTE_PCI_KDRV_NET_UIO)
+		return &pci_netuio_ops;
+	return &pci_unsupported_ops;
 }
 
 /* Read PCI config space. */
-- 
2.56.1


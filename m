Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82AE606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=WJBx3Cwa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E66F542EED;
	Thu, 10 Dec 2026 13:30:34 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 9654342DDA
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 72AE060004A1;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iy8_1Hp8giLO; Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 1630160004A2;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 1630160004A2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905805;
 bh=60gxgQoksfnUaez9Jp3ZX9WMJwhbUUnx78ZolFLqOd4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=WJBx3CwaIxHHVww/GZMuZNnfQ9FmEzEUWQvC7YUmKpTSqnOQ0W/2arRs6zCaby+vN
 DEygbdtEOhMiq7ihZCW8XR45e2By8Qt4e5zHEJQEqtPb2sqUrekeXfj8k6y3L+6dVc
 qPloYNRZVxEx+y11LSzrPfLFQnmvUU2DlkWSVPmOtOz6fwnEAEjbmvQaeH117ZNndq
 ranNxQQ5P3GK78IbtgtFMXhXyS4rAj3V95E2cZ8aAM/96Gn/Ljhuk7CHLEu9IJONmG
 Jp14V4cVncjdTn9zIhtS/lpEvfOVF1x8nLaaX0g0XMA4W8n/N7HC/DloQ1Be1FRm7r
 7ixMHFXbtseNA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 89FB91800240;
 Thu, 10 Dec 2026 20:30:04 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 49/60] drivers: unify DPIO allocation and bound interrupt
 settings
Date: Thu, 10 Dec 2026 17:59:30 +0530
Message-ID: <20261210122942.1609436-50-prashant.gupta_3@nxp.com>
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

Route affine and non-affine portal allocation through a common
allocator with explicit interrupt, threshold and CPU parameters.
Complete stashing or non-affine setup before enabling interrupts,
and release the portal on setup failure.

Keep ordinary per-lcore polling/Tx portals and standalone push
schedulers free of allocation-time interrupt setup. Event ports retain
a private epoll instance with threshold one and zero holdoff.
Ethernet Rx interrupts remain initialized on demand by the net driver.

Create and register epoll before enabling IRQ delivery. Preserve epoll
error codes across logging and cleanup, and close the private epoll
descriptor if registration or IRQ enable fails.

Validate interrupt thresholds against the actual portal DQRR depth
and reject negative threshold or timeout values. Bound low-level
threshold writes to the ring depth minus one and interrupt timeout
writes to the 12-bit register field. Use the defined interrupt mask
when clearing status and write only the inhibit bit.

Remove the legacy DPAA2_PORTAL_INTR_THRESHOLD and
DPAA2_PORTAL_INTR_TIMEOUT environment settings and document the
portal-specific interrupt behavior.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |   7 +
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      | 142 ++++++++----------
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h      |  21 ++-
 .../fslmc/qbman/include/fsl_qbman_portal.h    |  12 +-
 drivers/bus/fslmc/qbman/qbman_portal.c        |  21 ++-
 drivers/bus/fslmc/qbman/qbman_sys.h           |   2 +
 drivers/event/dpaa2/dpaa2_eventdev.c          |   6 +-
 drivers/event/dpaa2/dpaa2_scheduler.c         |   2 +-
 8 files changed, 113 insertions(+), 100 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index a9db5a69a9..495a23ba89 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -164,6 +164,13 @@ Each process reconciles its local dequeue channels with the logical links.
 Serialize link, unlink and port configuration across the device, and
 serialize link changes with datapath access to the affected port.
 
+Event-port DPIOs use a private epoll instance, DQRR interrupt threshold one,
+and zero holdoff. Polling/Tx portals and standalone push schedulers do not
+enable interrupts during allocation. Ethernet Rx queue interrupts are
+initialized on demand by the net driver and use the application's epoll.
+``DPAA2_PORTAL_INTR_THRESHOLD`` and ``DPAA2_PORTAL_INTR_TIMEOUT`` are no
+longer read.
+
 Queues configured with ``RTE_EVENT_QUEUE_CFG_SINGLE_LINK`` have one
 logical event port owner. Repeated links to that port succeed.
 Linking another port returns the accepted prefix and sets ``rte_errno``
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 2844a29257..bd4ded8891 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -214,30 +214,19 @@ dpaa2_dpio_affine_intr_to_core(int32_t dpio_id)
  * serves a single mode).
  */
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_intr_init)
-int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
-			 int timeout, bool build_epoll)
+int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
+	uint32_t timeout, bool build_epoll)
 {
-	int eventfd, dpio_epoll_fd, ret;
+	int eventfd, dpio_epoll_fd = -1, ret;
 	struct epoll_event epoll_ev;
 
+	if (threshold >= qbman_swp_portal_dqrr_size(dpio_dev->sw_portal)) {
+		DPAA2_BUS_ERR("Invalid DPIO interrupt threshold %u", threshold);
+		return -EINVAL;
+	}
 	if (dpio_dev->intr_enabled)
 		return 0;
 
-	ret = rte_dpaa2_intr_enable(dpio_dev->intr_handle, 0);
-	if (ret) {
-		DPAA2_BUS_ERR("Interrupt registration failed");
-		return -1;
-	}
-
-	qbman_swp_interrupt_set_trigger(dpio_dev->sw_portal,
-					QBMAN_SWP_INTERRUPT_DQRI);
-	qbman_swp_interrupt_clear_status(dpio_dev->sw_portal, 0xffffffff);
-	qbman_swp_interrupt_set_inhibit(dpio_dev->sw_portal, 0);
-	qbman_swp_dqrr_thrshld_write(dpio_dev->sw_portal, threshold);
-	qbman_swp_intr_timeout_write(dpio_dev->sw_portal, timeout);
-
-	dpio_dev->epoll_fd = -1;
-
 	/* The event PMD dequeues by sleeping on a private epoll instance owned
 	 * by the portal, so build it here. The net rx-queue-interrupt path
 	 * exposes the raw eventfd through the generic ethdev API and waits on
@@ -246,9 +235,9 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
 	if (build_epoll) {
 		dpio_epoll_fd = epoll_create1(EPOLL_CLOEXEC);
 		if (dpio_epoll_fd < 0) {
-			DPAA2_BUS_ERR("epoll_create failed");
-			rte_dpaa2_intr_disable(dpio_dev->intr_handle, 0);
-			return -1;
+			ret = -errno;
+			DPAA2_BUS_ERR("epoll_create failed: %d", ret);
+			return ret;
 		}
 
 		eventfd = rte_intr_fd_get(dpio_dev->intr_handle);
@@ -257,17 +246,31 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
 
 		ret = epoll_ctl(dpio_epoll_fd, EPOLL_CTL_ADD, eventfd, &epoll_ev);
 		if (ret < 0) {
-			DPAA2_BUS_ERR("epoll_ctl failed");
-			rte_dpaa2_intr_disable(dpio_dev->intr_handle, 0);
-			close(dpio_epoll_fd);
-			return -1;
+			ret = -errno;
+			DPAA2_BUS_ERR("epoll_ctl failed: %d", ret);
+			goto close_epoll;
 		}
-		dpio_dev->epoll_fd = dpio_epoll_fd;
 	}
 
-	dpio_dev->intr_enabled = 1;
+	ret = rte_dpaa2_intr_enable(dpio_dev->intr_handle, 0);
+	if (ret) {
+		DPAA2_BUS_ERR("Failed(%d) to enable dpio interrupt", ret);
+		goto close_epoll;
+	}
 
+	qbman_swp_interrupt_set_trigger(dpio_dev->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
+	qbman_swp_interrupt_clear_status(dpio_dev->sw_portal, QBMAN_SWP_INTERRUPT_ALL);
+	qbman_swp_dqrr_thrshld_write(dpio_dev->sw_portal, threshold);
+	qbman_swp_intr_timeout_write(dpio_dev->sw_portal, timeout);
+	qbman_swp_interrupt_set_inhibit(dpio_dev->sw_portal, 0);
+	dpio_dev->epoll_fd = dpio_epoll_fd;
+	dpio_dev->intr_enabled = 1;
 	return 0;
+
+close_epoll:
+	if (dpio_epoll_fd >= 0 && close(dpio_epoll_fd))
+		DPAA2_BUS_ERR("Failed to close DPIO epoll fd: %s", strerror(errno));
+	return ret;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_intr_deinit)
@@ -290,7 +293,7 @@ void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
 }
 
 static int
-dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id, bool ethrx)
+dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id)
 {
 	int sdest, ret;
 	const struct qbman_swp_desc *desc = qbman_swp_get_desc(dpio_dev->sw_portal);
@@ -308,29 +311,6 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id, bool ethrx
 		return ret;
 	}
 
-#ifdef RTE_EVENT_DPAA2
-	/* Only the event PMD's portal is set up here (coalesced DQRI, private
-	 * epoll). The net rx-interrupt portal (ethrx) is configured by the net
-	 * PMD in rx_queue_intr_enable, so do not touch it here.
-	 */
-	if (!ethrx) {
-		int threshold = 3, timeout = 0xFF;
-
-		if (getenv("DPAA2_PORTAL_INTR_THRESHOLD"))
-			threshold = atoi(getenv("DPAA2_PORTAL_INTR_THRESHOLD"));
-		if (getenv("DPAA2_PORTAL_INTR_TIMEOUT"))
-			sscanf(getenv("DPAA2_PORTAL_INTR_TIMEOUT"), "%x", &timeout);
-
-		if (dpaa2_dpio_intr_init(dpio_dev, threshold, timeout, true)) {
-			DPAA2_BUS_ERR("Interrupt registration failed for dpio");
-			return -1;
-		}
-		dpaa2_affine_dpio_intr_to_respective_core(dpio_dev->hw_id, cpu_id);
-	}
-#else
-	RTE_SET_USED(ethrx);
-#endif
-
 	return 0;
 }
 
@@ -370,36 +350,18 @@ dpaa2_reserve_qbman_swp(void)
 	return dpio_dev;
 }
 
-static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(bool ethrx)
+static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(void)
 {
 	struct dpaa2_dpio_dev *dpio_dev;
-	int cpu_id;
+	int cpu_id = dpaa2_get_core_id();
 	int ret;
 
-	dpio_dev = dpaa2_reserve_qbman_swp();
+	if (cpu_id < 0)
+		DPAA2_BUS_WARN("Thread not affined to a single core");
+	dpio_dev = rte_dpaa2_alloc_dpio_device(false, 0, cpu_id);
 	if (!dpio_dev)
 		return NULL;
 
-	/* Set the Stashing Destination */
-	cpu_id = dpaa2_get_core_id();
-	if (cpu_id < 0) {
-		DPAA2_BUS_WARN("Thread not affined to a single core");
-		if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A) {
-			ret = qbman_swp_update(dpio_dev->sw_portal, 1);
-			if (ret) {
-				DPAA2_BUS_ERR("DPIO.%d non-affine portal setup failed: %d",
-					dpio_dev->hw_id, ret);
-				goto release;
-			}
-		}
-	} else {
-		ret = dpaa2_configure_stashing(dpio_dev, cpu_id, ethrx);
-		if (ret) {
-			DPAA2_BUS_ERR("dpaa2_configure_stashing failed");
-			goto release;
-		}
-	}
-
 	ret = pthread_setspecific(dpaa2_portal_key, (void *)dpio_dev);
 	if (ret) {
 		DPAA2_BUS_ERR("pthread_setspecific failed with ret: %d", ret);
@@ -422,7 +384,7 @@ dpaa2_affine_qbman_swp(void)
 
 	/* Populate the dpaa2_io_portal structure */
 	if (!RTE_PER_LCORE(_dpaa2_io).dpio_dev) {
-		dpio_dev = dpaa2_get_qbman_swp(false);
+		dpio_dev = dpaa2_get_qbman_swp();
 		if (!dpio_dev) {
 			DPAA2_BUS_ERR("Error in software portal allocation");
 			return -1;
@@ -444,7 +406,7 @@ dpaa2_affine_qbman_ethrx_swp(void)
 
 	/* Populate the dpaa2_io_portal structure */
 	if (!RTE_PER_LCORE(_dpaa2_io).ethrx_dpio_dev) {
-		dpio_dev = dpaa2_get_qbman_swp(true);
+		dpio_dev = dpaa2_get_qbman_swp();
 		if (!dpio_dev) {
 			DPAA2_BUS_ERR("Error in software portal allocation");
 			return -1;
@@ -469,7 +431,7 @@ static void dpaa2_portal_finish(void *arg)
 
 RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_alloc_dpio_device)
 struct dpaa2_dpio_dev *
-rte_dpaa2_alloc_dpio_device(void)
+rte_dpaa2_alloc_dpio_device(bool interrupt, uint32_t threshold, int32_t cpu)
 {
 	struct dpaa2_dpio_dev *dpio_dev;
 	int ret;
@@ -478,7 +440,13 @@ rte_dpaa2_alloc_dpio_device(void)
 	if (!dpio_dev)
 		return NULL;
 
-	if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A) {
+	if (cpu >= 0) {
+		ret = dpaa2_configure_stashing(dpio_dev, cpu);
+		if (ret) {
+			DPAA2_BUS_ERR("DPIO.%d stashing setup failed: %d", dpio_dev->hw_id, ret);
+			goto release;
+		}
+	} else if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A) {
 		ret = qbman_swp_update(dpio_dev->sw_portal, 1);
 		if (ret) {
 			DPAA2_BUS_ERR("DPIO.%d non-affine portal setup failed: %d",
@@ -487,12 +455,20 @@ rte_dpaa2_alloc_dpio_device(void)
 		}
 	}
 
-#ifdef RTE_EVENT_DPAA2
-	if (dpaa2_dpio_intr_init(dpio_dev, 1, 0, true)) {
-		DPAA2_BUS_ERR("Interrupt registration failed for dpio");
-		goto release;
+	if (interrupt) {
+		if (threshold >= qbman_swp_portal_dqrr_size(dpio_dev->sw_portal)) {
+			DPAA2_BUS_ERR("DPIO.%d invalid interrupt threshold %u",
+				dpio_dev->hw_id, threshold);
+			goto release;
+		}
+		ret = dpaa2_dpio_intr_init(dpio_dev, threshold, 0, true);
+		if (ret) {
+			DPAA2_BUS_ERR("DPIO.%d interrupt setup failed: %d", dpio_dev->hw_id, ret);
+			goto release;
+		}
+		if (cpu >= 0)
+			dpaa2_affine_dpio_intr_to_respective_core(dpio_dev->hw_id, cpu);
 	}
-#endif
 
 	return dpio_dev;
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index e1ac5a14b0..41a9b20cd5 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -79,8 +79,8 @@ int dpaa2_affine_qbman_ethrx_swp(void);
 
 /* set up / tear down a DPIO portal's DQRI interrupt (rx-queue interrupt mode) */
 __rte_internal
-int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
-			 int timeout, bool build_epoll);
+int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
+	uint32_t timeout, bool build_epoll);
 
 __rte_internal
 void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
@@ -104,9 +104,24 @@ __rte_internal
 uint32_t
 dpaa2_free_eq_descriptors(void);
 
+/**
+ * Allocate a DPIO and configure its stashing destination before interrupts.
+ *
+ * @param interrupt
+ *   Enable DQRI with a private epoll instance. Polling users must pass false;
+ *   Ethernet Rx interrupt users initialize DQRI separately when arming queues.
+ * @param threshold
+ *   DQRR interrupt threshold, less than this portal's DQRR depth.
+ *   Ignored when interrupt is false. Interrupt holdoff is zero.
+ * @param cpu
+ *   Physical CPU for stashing and optional IRQ affinity, or a negative value
+ *   for non-affine access without IRQ pinning.
+ * @return
+ *   Owned DPIO, or NULL on failure with an error logged.
+ */
 __rte_internal
 struct dpaa2_dpio_dev *
-rte_dpaa2_alloc_dpio_device(void);
+rte_dpaa2_alloc_dpio_device(bool interrupt, uint32_t threshold, int32_t cpu);
 
 __rte_internal
 void
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
index 156583eaff..215dd0f581 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
@@ -90,6 +90,10 @@ const struct qbman_swp_desc *qbman_swp_get_desc(struct qbman_swp *p);
 /* Volatile dequeue command interrupt */
 #define QBMAN_SWP_INTERRUPT_VDCI ((uint32_t)0x00000020)
 
+#define QBMAN_SWP_INTERRUPT_ALL \
+	(QBMAN_SWP_INTERRUPT_EQRI | QBMAN_SWP_INTERRUPT_EQDI | \
+	QBMAN_SWP_INTERRUPT_DQRI | QBMAN_SWP_INTERRUPT_RCRI | \
+	QBMAN_SWP_INTERRUPT_RCDI | QBMAN_SWP_INTERRUPT_VDCI)
 /**
  * qbman_swp_interrupt_get_vanish() - Get the data in software portal
  * interrupt status disable register.
@@ -136,9 +140,9 @@ uint32_t qbman_swp_dqrr_thrshld_read_status(struct qbman_swp *p);
  * qbman_swp_dqrr_thrshld_write() - Set the data in software portal
  * DQRR interrupt threshold register.
  * @p: the given software portal object.
- * @mask: The value to set in SWP_DQRR_ITR register.
+ * @threshold: The value to set in SWP_DQRR_ITR register.
  */
-void qbman_swp_dqrr_thrshld_write(struct qbman_swp *p, uint32_t mask);
+void qbman_swp_dqrr_thrshld_write(struct qbman_swp *p, uint32_t threshold);
 
 /**
  * qbman_swp_intr_timeout_read_status() - Get the data in software portal
@@ -151,9 +155,9 @@ uint32_t qbman_swp_intr_timeout_read_status(struct qbman_swp *p);
  * qbman_swp_intr_timeout_write() - Set the data in software portal
  * Interrupt Time-Out period register.
  * @p: the given software portal object.
- * @mask: The value to set in SWP_ITPR register.
+ * @qbman_tick: The value to set in SWP_ITPR register.
  */
-void qbman_swp_intr_timeout_write(struct qbman_swp *p, uint32_t mask);
+void qbman_swp_intr_timeout_write(struct qbman_swp *p, uint32_t qbman_tick);
 
 /**
  * qbman_swp_interrupt_get_trigger() - Get the data in software portal
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.c b/drivers/bus/fslmc/qbman/qbman_portal.c
index e06e411c2e..582c7af22f 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.c
+++ b/drivers/bus/fslmc/qbman/qbman_portal.c
@@ -440,9 +440,14 @@ uint32_t qbman_swp_dqrr_thrshld_read_status(struct qbman_swp *p)
 	return qbman_cinh_read(&p->sys, QBMAN_CINH_SWP_DQRR_ITR);
 }
 
-void qbman_swp_dqrr_thrshld_write(struct qbman_swp *p, uint32_t mask)
+void qbman_swp_dqrr_thrshld_write(struct qbman_swp *p, uint32_t threshold)
 {
-	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_DQRR_ITR, mask);
+	if (threshold >= p->dqrr.dqrr_size) {
+		pr_warn("Invalid threshold(%u) >= DQRR size(%u)",
+			threshold, p->dqrr.dqrr_size);
+		threshold = p->dqrr.dqrr_size - 1;
+	}
+	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_DQRR_ITR, threshold);
 }
 
 uint32_t qbman_swp_intr_timeout_read_status(struct qbman_swp *p)
@@ -450,9 +455,14 @@ uint32_t qbman_swp_intr_timeout_read_status(struct qbman_swp *p)
 	return qbman_cinh_read(&p->sys, QBMAN_CINH_SWP_ITPR);
 }
 
-void qbman_swp_intr_timeout_write(struct qbman_swp *p, uint32_t mask)
+void qbman_swp_intr_timeout_write(struct qbman_swp *p, uint32_t qbman_tick)
 {
-	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_ITPR, mask);
+	if (qbman_tick > QBMAN_CINH_SWP_ITPR_MAX) {
+		pr_warn("Invalid tick(%u) > MAX ISR time-out period(%u)",
+			qbman_tick, QBMAN_CINH_SWP_ITPR_MAX);
+		qbman_tick = QBMAN_CINH_SWP_ITPR_MAX;
+	}
+	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_ITPR, qbman_tick);
 }
 
 uint32_t qbman_swp_interrupt_get_trigger(struct qbman_swp *p)
@@ -473,8 +483,7 @@ int qbman_swp_interrupt_get_inhibit(struct qbman_swp *p)
 RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_interrupt_set_inhibit)
 void qbman_swp_interrupt_set_inhibit(struct qbman_swp *p, int inhibit)
 {
-	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_IIR,
-			 inhibit ? 0xffffffff : 0);
+	qbman_cinh_write(&p->sys, QBMAN_CINH_SWP_IIR, inhibit ? 1 : 0);
 }
 
 /***********************/
diff --git a/drivers/bus/fslmc/qbman/qbman_sys.h b/drivers/bus/fslmc/qbman/qbman_sys.h
index 90c113cfbf..a325ef0583 100644
--- a/drivers/bus/fslmc/qbman/qbman_sys.h
+++ b/drivers/bus/fslmc/qbman/qbman_sys.h
@@ -47,6 +47,8 @@
 #define QBMAN_CINH_SWP_IIR          0xec0
 #define QBMAN_CINH_SWP_ITPR         0xf40
 
+#define QBMAN_CINH_SWP_ITPR_MAX ((1U << 12) - 1)
+
 /* CENA register offsets */
 #define QBMAN_CENA_SWP_EQCR(n) (0x000 + ((uint32_t)(n) << 6))
 #define QBMAN_CENA_SWP_DQRR(n) (0x200 + ((uint32_t)(n) << 6))
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 8924bdee23..167d563b86 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -127,7 +127,7 @@ dpaa2_eventdev_port_alloc(struct rte_eventdev_data *data,
 	ev_port->port_id = port_id;
 	rte_spinlock_init(&ev_port->port_lock);
 	if (reserve) {
-		ev_port->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		ev_port->dpio_dev = rte_dpaa2_alloc_dpio_device(true, 1, -1);
 		if (!ev_port->dpio_dev) {
 			DPAA2_EVENTDEV_ERR("No local DPIO for event port%u", port_id);
 			rte_errno = ENODEV;
@@ -231,7 +231,7 @@ dpaa2_eventdev_port_lookup(struct dpaa2_event_port *ev_port, bool create,
 		runtime = dpaa2_eventdev_port_alloc(ev_port->data,
 			ev_port->port_id, false, true);
 	} else if (runtime && !runtime->dpio_dev && create) {
-		runtime->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		runtime->dpio_dev = rte_dpaa2_alloc_dpio_device(true, 1, -1);
 		if (!runtime->dpio_dev) {
 			DPAA2_EVENTDEV_ERR("No local DPIO for event port%u", ev_port->port_id);
 			rte_errno = ENODEV;
@@ -1008,7 +1008,7 @@ dpaa2_eventdev_drain_grace(const struct rte_eventdev *dev)
 		qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
 	}
 	if (!dpio) {
-		priv->drain_dpio = rte_dpaa2_alloc_dpio_device();
+		priv->drain_dpio = rte_dpaa2_alloc_dpio_device(false, 0, -1);
 		dpio = priv->drain_dpio;
 		if (!dpio) {
 			DPAA2_EVENTDEV_ERR("No local DPIO available for event drain");
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
index 66444c5655..21661ed1ba 100644
--- a/drivers/event/dpaa2/dpaa2_scheduler.c
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -287,7 +287,7 @@ rte_dpaa2_scheduler_init(enum rte_dpaa2_sch_mode sch_mode)
 		return NULL;
 	}
 	if (sch_mode == RTE_DPAA2_SCH_PUSH) {
-		sch_dev->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		sch_dev->dpio_dev = rte_dpaa2_alloc_dpio_device(false, 0, -1);
 		if (!sch_dev->dpio_dev) {
 			dpaa2_scheduler_error(ENODEV, "No DPIO available for push scheduler");
 			rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
-- 
2.43.0


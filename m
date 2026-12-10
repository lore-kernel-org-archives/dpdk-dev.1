Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A016F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=QfuIDS02
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CC40642F04;
	Thu, 10 Dec 2026 13:30:37 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id B7424427E6
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 924026000499;
 Thu, 10 Dec 2026 13:30:09 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6CS6ZA-QzAR9; Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 61E6860004AA;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 61E6860004AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905805;
 bh=9o98BbgxmQ/xlirizGDeIIK5VIY9opsUcjqiXkCU1qk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=QfuIDS02z7z+vlXKKDKwj6JmaF2c15MHeKjfoeEgm/nDMsGGTuNerzoHBtnm0aHp0
 7OQmgCBl1Ead3/pU4Zuygy25swuQ23HQR5phcynZ20ZWXJqw6yf7Jl/nT23eD5Bp63
 2zqYrcDYRbx0vEekFhd1YWXsmZn3nbW7tl/0P1trOVLRQ53YrE5HJ3njBSwk7DdZ9o
 haAfjheUgvY1Z4O9Lk19es2wj9YoGKdDUiIXs9DM1LV+HTE6CVawR0r96iyfsl4/V0
 VCuFfjn95TB/ccvMdPXmQhSrPNC4o1GGp44M41Na/pCEtyf1ftebKRXFLQ60Tkf7sl
 kwO5ZUyIaSveQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id DEFE21800230;
 Thu, 10 Dec 2026 20:30:04 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 50/60] drivers: use EAL epoll for DPAA2 DPIO interrupts
Date: Thu, 10 Dec 2026 17:59:31 +0530
Message-ID: <20261210122942.1609436-51-prashant.gupta_3@nxp.com>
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

Register private DPIO interrupt events through rte_epoll_ctl() and
use rte_epoll_wait_interruptible() for event-port dequeue waits.
Keep the wait output separate from the registered event object,
preserving EAL event synchronization, EINTR behavior and the
INT_MAX timeout limit.

Retain the private epoll fd as an ownership marker so cleanup never
closes an application's Rx interrupt epoll instance. Validate the
interrupt fd and event entry, and initialize the complete event data
before registration.

Register epoll before enabling IRQ delivery and undo registration
on initialization failure. Return interrupt-disable and epoll-delete
errors without releasing the DPIO. Propagate release failures to
event-port cleanup and scheduler destruction so their handles remain
available for retry.

Mark portals left by failed allocation or exiting threads as pending
cleanup using an atomic state. Subsequent allocations claim and clean
these portals before reuse. Reject DPIO removal while ownership or
cleanup remains pending.

Initialize private epoll descriptors to -1, remove the ineffective
negative check on the unsigned timeout, and document cleanup ownership
and retry requirements.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst           |   6 +
 drivers/bus/fslmc/fslmc_bus.c            |   8 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c | 256 ++++++++++++++++++-----
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h |  10 +-
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |   2 +-
 drivers/bus/fslmc/private.h              |   3 +
 drivers/event/dpaa2/dpaa2_eventdev.c     |  17 +-
 drivers/event/dpaa2/dpaa2_scheduler.c    |  10 +-
 8 files changed, 250 insertions(+), 62 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 495a23ba89..a3f2949fa2 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -171,6 +171,12 @@ initialized on demand by the net driver and use the application's epoll.
 ``DPAA2_PORTAL_INTR_THRESHOLD`` and ``DPAA2_PORTAL_INTR_TIMEOUT`` are no
 longer read.
 
+Private registrations and interruptible waits use the EAL epoll API.
+Cleanup never closes the application's epoll instance. Failed interrupt or
+epoll cleanup retains the DPIO and its event-port or scheduler handle for retry.
+Orphaned portals with failed cleanup remain isolated; later allocations retry
+cleanup before reuse.
+
 Queues configured with ``RTE_EVENT_QUEUE_CFG_SINGLE_LINK`` have one
 logical event port owner. Repeated links to that port succeed.
 Linking another port returns the accepted prefix and sets ``rte_errno``
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index 1a47519643..03f6c210ef 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -1040,12 +1040,16 @@ fslmc_bus_cleanup(struct rte_bus *bus)
 {
 	struct rte_devargs *devargs, *next;
 	bool has_object_id;
-	int ret;
+	int ret, portal_ret;
 
 	ret = rte_bus_generic_cleanup(bus);
 	if (ret)
 		DPAA2_BUS_INFO("Unable to cleanup devices %d", ret);
 
+	portal_ret = dpaa2_dpio_cleanup_thread_portals();
+	if (portal_ret)
+		DPAA2_BUS_ERR("Unable to cleanup thread DPIO portals: %d", portal_ret);
+
 	ret = fslmc_bus_close_group();
 	if (ret)
 		DPAA2_BUS_INFO("Unable to close devices %d", ret);
@@ -1068,7 +1072,7 @@ fslmc_bus_cleanup(struct rte_bus *bus)
 			DPAA2_BUS_ERR("Unable to remove type-level devargs: %d", ret);
 	}
 
-	return 0;
+	return portal_ret;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_object_register)
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index bd4ded8891..6ea577a0a6 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -32,11 +32,16 @@
 #include <rte_memcpy.h>
 #include <rte_string_fns.h>
 #include <rte_cycles.h>
+#include <rte_launch.h>
+#include <rte_lcore.h>
+#include <rte_epoll.h>
+#include <rte_errno.h>
 #include <dpaax_devarg.h>
 #include <dev_driver.h>
 
 #include <fslmc_logs.h>
 #include <bus_fslmc_driver.h>
+#include "private.h"
 #include "dpaa2_hw_pvt.h"
 #include "dpaa2_hw_dpio.h"
 
@@ -49,6 +54,9 @@
 
 #define NUM_HOST_CPUS RTE_MAX_LCORE
 
+/* No external owner remains; allocation must retry interrupt cleanup. */
+#define DPAA2_DPIO_CLEANUP_PENDING UINT16_MAX
+
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_io_portal)
 struct dpaa2_io_portal_t dpaa2_io_portal[RTE_MAX_LCORE];
 RTE_EXPORT_INTERNAL_SYMBOL(per_lcore__dpaa2_io)
@@ -71,10 +79,14 @@ dpaa2_dpio_get_available_count(void)
 {
 	struct dpaa2_dpio_dev *dpio;
 	uint32_t count = 0;
+	uint16_t state;
 
-	TAILQ_FOREACH(dpio, &dpio_dev_list, next)
-		if (!rte_atomic_load_explicit(&dpio->ref_count, rte_memory_order_relaxed))
+	TAILQ_FOREACH(dpio, &dpio_dev_list, next) {
+		state = rte_atomic_load_explicit(&dpio->ref_count, rte_memory_order_relaxed);
+		/* Keep orphan cleanup retry reachable through dynamic port setup. */
+		if (!state || state == DPAA2_DPIO_CLEANUP_PENDING)
 			count++;
+	}
 	return count;
 }
 
@@ -217,8 +229,8 @@ RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_intr_init)
 int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	uint32_t timeout, bool build_epoll)
 {
-	int eventfd, dpio_epoll_fd = -1, ret;
-	struct epoll_event epoll_ev;
+	int eventfd, ret, cleanup_ret;
+	struct rte_epoll_event *epoll_ev;
 
 	if (threshold >= qbman_swp_portal_dqrr_size(dpio_dev->sw_portal)) {
 		DPAA2_BUS_ERR("Invalid DPIO interrupt threshold %u", threshold);
@@ -226,6 +238,10 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	}
 	if (dpio_dev->intr_enabled)
 		return 0;
+	if (dpio_dev->epoll_fd >= 0) {
+		DPAA2_BUS_ERR("DPIO.%d has pending epoll cleanup", dpio_dev->hw_id);
+		return -EBUSY;
+	}
 
 	/* The event PMD dequeues by sleeping on a private epoll instance owned
 	 * by the portal, so build it here. The net rx-queue-interrupt path
@@ -233,29 +249,43 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	 * the application's own epoll instead, so it skips this.
 	 */
 	if (build_epoll) {
-		dpio_epoll_fd = epoll_create1(EPOLL_CLOEXEC);
-		if (dpio_epoll_fd < 0) {
+		eventfd = rte_intr_fd_get(dpio_dev->intr_handle);
+		if (eventfd < 0) {
+			DPAA2_BUS_ERR("DPIO.%d has no interrupt fd", dpio_dev->hw_id);
+			return -EBADF;
+		}
+		epoll_ev = rte_intr_elist_index_get(dpio_dev->intr_handle, 0);
+		if (!epoll_ev) {
+			ret = -rte_errno;
+			DPAA2_BUS_ERR("Failed to get DPIO epoll entry: %d", ret);
+			return ret;
+		}
+		if (rte_atomic_load_explicit(&epoll_ev->status,
+			rte_memory_order_acquire) != RTE_EPOLL_INVALID) {
+			DPAA2_BUS_ERR("DPIO epoll entry is already registered");
+			return -EEXIST;
+		}
+		dpio_dev->epoll_fd = epoll_create1(EPOLL_CLOEXEC);
+		if (dpio_dev->epoll_fd < 0) {
 			ret = -errno;
 			DPAA2_BUS_ERR("epoll_create failed: %d", ret);
 			return ret;
 		}
 
-		eventfd = rte_intr_fd_get(dpio_dev->intr_handle);
-		epoll_ev.events = EPOLLIN | EPOLLPRI | EPOLLET;
-		epoll_ev.data.fd = eventfd;
-
-		ret = epoll_ctl(dpio_epoll_fd, EPOLL_CTL_ADD, eventfd, &epoll_ev);
+		epoll_ev->epdata = (struct rte_epoll_data) {
+			.event = EPOLLIN | EPOLLPRI | EPOLLET,
+		};
+		ret = rte_epoll_ctl(dpio_dev->epoll_fd, EPOLL_CTL_ADD, eventfd, epoll_ev);
 		if (ret < 0) {
-			ret = -errno;
-			DPAA2_BUS_ERR("epoll_ctl failed: %d", ret);
-			goto close_epoll;
+			DPAA2_BUS_ERR("EAL epoll add failed: %d", ret);
+			goto cleanup;
 		}
 	}
 
 	ret = rte_dpaa2_intr_enable(dpio_dev->intr_handle, 0);
 	if (ret) {
 		DPAA2_BUS_ERR("Failed(%d) to enable dpio interrupt", ret);
-		goto close_epoll;
+		goto cleanup;
 	}
 
 	qbman_swp_interrupt_set_trigger(dpio_dev->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
@@ -263,33 +293,62 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	qbman_swp_dqrr_thrshld_write(dpio_dev->sw_portal, threshold);
 	qbman_swp_intr_timeout_write(dpio_dev->sw_portal, timeout);
 	qbman_swp_interrupt_set_inhibit(dpio_dev->sw_portal, 0);
-	dpio_dev->epoll_fd = dpio_epoll_fd;
 	dpio_dev->intr_enabled = 1;
 	return 0;
 
-close_epoll:
-	if (dpio_epoll_fd >= 0 && close(dpio_epoll_fd))
-		DPAA2_BUS_ERR("Failed to close DPIO epoll fd: %s", strerror(errno));
+cleanup:
+	cleanup_ret = dpaa2_dpio_intr_deinit(dpio_dev);
+	if (cleanup_ret)
+		return cleanup_ret;
 	return ret;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_intr_deinit)
-void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
+int dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
 {
+	struct rte_epoll_event *epoll_ev;
 	int ret;
 
-	if (!dpio_dev->intr_enabled)
-		return;
-
-	ret = rte_dpaa2_intr_disable(dpio_dev->intr_handle, 0);
-	if (ret)
-		DPAA2_BUS_ERR("DPIO interrupt disable failed");
+	if (dpio_dev->intr_enabled) {
+		qbman_swp_interrupt_set_inhibit(dpio_dev->sw_portal, 1);
+		ret = rte_dpaa2_intr_disable(dpio_dev->intr_handle, 0);
+		if (ret) {
+			DPAA2_BUS_ERR("DPIO interrupt disable failed: %d", ret);
+			return ret;
+		}
+		dpio_dev->intr_enabled = 0;
+	}
 
 	if (dpio_dev->epoll_fd >= 0) {
-		close(dpio_dev->epoll_fd);
+		epoll_ev = rte_intr_elist_index_get(dpio_dev->intr_handle, 0);
+		if (!epoll_ev) {
+			ret = -rte_errno;
+			DPAA2_BUS_ERR("Failed to get DPIO epoll entry for cleanup: %d", ret);
+			return ret;
+		}
+		if (rte_atomic_load_explicit(&epoll_ev->status,
+			rte_memory_order_acquire) != RTE_EPOLL_INVALID) {
+			if (epoll_ev->epfd != dpio_dev->epoll_fd) {
+				DPAA2_BUS_ERR("DPIO epoll entry belongs to another epoll instance");
+				return -EBUSY;
+			}
+			ret = rte_epoll_ctl(dpio_dev->epoll_fd, EPOLL_CTL_DEL,
+				epoll_ev->fd, epoll_ev);
+			if (ret) {
+				DPAA2_BUS_ERR("EAL epoll delete failed: %d", ret);
+				return ret;
+			}
+		}
+		ret = close(dpio_dev->epoll_fd);
+		/* Linux releases the descriptor even when close reports an error. */
 		dpio_dev->epoll_fd = -1;
+		if (ret) {
+			ret = -errno;
+			DPAA2_BUS_ERR("Failed to close DPIO epoll fd: %d", ret);
+			return ret;
+		}
 	}
-	dpio_dev->intr_enabled = 0;
+	return 0;
 }
 
 static int
@@ -314,19 +373,25 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id)
 	return 0;
 }
 
-static void dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev)
+static int dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev, bool orphan)
 {
-	if (dpio_dev) {
-		dpaa2_dq_atomic_release(dpio_dev);
-		qbman_swp_dqrr_consume(dpio_dev->sw_portal, NULL);
-		/* rx-queue interrupts (net PMD) can arm a portal without the
-		 * event driver; tear it down unconditionally. Safe when never
-		 * armed: intr_deinit returns early if intr is not enabled.
-		 */
-		dpaa2_dpio_intr_deinit(dpio_dev);
-		rte_atomic_store_explicit(&dpio_dev->ref_count, 0,
-					  rte_memory_order_release);
+	int ret;
+
+	if (!dpio_dev)
+		return 0;
+
+	dpaa2_dq_atomic_release(dpio_dev);
+	qbman_swp_dqrr_consume(dpio_dev->sw_portal, NULL);
+	/* Also retry private epoll cleanup after an initialization failure. */
+	ret = dpaa2_dpio_intr_deinit(dpio_dev);
+	if (ret) {
+		if (orphan)
+			rte_atomic_store_explicit(&dpio_dev->ref_count,
+				DPAA2_DPIO_CLEANUP_PENDING, rte_memory_order_release);
+		return ret;
 	}
+	rte_atomic_store_explicit(&dpio_dev->ref_count, 0, rte_memory_order_release);
+	return 0;
 }
 
 static struct dpaa2_dpio_dev *
@@ -334,6 +399,7 @@ dpaa2_reserve_qbman_swp(void)
 {
 	struct dpaa2_dpio_dev *dpio_dev = NULL;
 	uint16_t expected;
+	int ret;
 
 	/* Get DPIO dev handle from list using index */
 	TAILQ_FOREACH(dpio_dev, &dpio_dev_list, next) {
@@ -341,6 +407,15 @@ dpaa2_reserve_qbman_swp(void)
 		if (rte_atomic_compare_exchange_strong_explicit(&dpio_dev->ref_count,
 			&expected, 1, rte_memory_order_acquire, rte_memory_order_relaxed))
 			break;
+		if (expected != DPAA2_DPIO_CLEANUP_PENDING ||
+			!rte_atomic_compare_exchange_strong_explicit(&dpio_dev->ref_count,
+				&expected, 1, rte_memory_order_acquire, rte_memory_order_relaxed))
+			continue;
+		ret = dpaa2_dpio_intr_deinit(dpio_dev);
+		if (!ret)
+			break;
+		rte_atomic_store_explicit(&dpio_dev->ref_count,
+			DPAA2_DPIO_CLEANUP_PENDING, rte_memory_order_release);
 	}
 	if (!dpio_dev)
 		DPAA2_BUS_ERR("No software portal resource left");
@@ -371,7 +446,7 @@ static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(void)
 	return dpio_dev;
 
 release:
-	dpaa2_put_qbman_swp(dpio_dev);
+	dpaa2_put_qbman_swp(dpio_dev, true);
 	return NULL;
 }
 
@@ -419,14 +494,84 @@ dpaa2_affine_qbman_ethrx_swp(void)
 	return 0;
 }
 
-static void dpaa2_portal_finish(void *arg)
+static int
+dpaa2_thread_portals_finish(void *arg __rte_unused)
 {
-	RTE_SET_USED(arg);
+	struct dpaa2_dpio_dev *portals[] = {
+		DPAA2_PER_LCORE_DPIO,
+		DPAA2_PER_LCORE_ETHRX_DPIO,
+	};
+	unsigned int i;
+	int ret, first_error = 0;
+
+	if (!portals[0] && !portals[1])
+		return 0;
 
-	dpaa2_put_qbman_swp(RTE_PER_LCORE(_dpaa2_io).dpio_dev);
-	dpaa2_put_qbman_swp(RTE_PER_LCORE(_dpaa2_io).ethrx_dpio_dev);
+	/* Failed orphan releases remain quarantined, without a TLS owner. */
+	DPAA2_PER_LCORE_DPIO = NULL;
+	DPAA2_PER_LCORE_ETHRX_DPIO = NULL;
+	ret = pthread_setspecific(dpaa2_portal_key, NULL);
+	if (ret) {
+		DPAA2_BUS_ERR("Failed to clear thread portal key: %d", ret);
+		first_error = -ret;
+	}
 
-	pthread_setspecific(dpaa2_portal_key, NULL);
+	for (i = 0; i < RTE_DIM(portals); i++) {
+		if (!portals[i])
+			continue;
+		ret = dpaa2_put_qbman_swp(portals[i], true);
+		if (ret) {
+			DPAA2_BUS_ERR("DPIO.%d thread portal release failed: %d; cleanup pending",
+				portals[i]->hw_id, ret);
+			if (!first_error)
+				first_error = ret;
+		}
+	}
+	return first_error;
+}
+
+static void
+dpaa2_portal_finish(void *arg)
+{
+	dpaa2_thread_portals_finish(arg);
+}
+
+int
+dpaa2_dpio_cleanup_thread_portals(void)
+{
+	enum rte_lcore_role_t role;
+	unsigned int lcore_id, main_lcore = rte_get_main_lcore();
+	int ret, first_error = 0;
+
+	if (TAILQ_EMPTY(&dpio_dev_list))
+		return 0;
+	if (rte_lcore_id() != main_lcore) {
+		DPAA2_BUS_ERR("Thread DPIO portal cleanup requires the EAL main lcore");
+		return -EPERM;
+	}
+
+	for (lcore_id = 0; lcore_id < RTE_MAX_LCORE; lcore_id++) {
+		role = rte_eal_lcore_role(lcore_id);
+		if (lcore_id == main_lcore ||
+			(role != RTE_LCORE_ROLE_RTE && role != RTE_LCORE_ROLE_SERVICE))
+			continue;
+		ret = rte_eal_remote_launch(dpaa2_thread_portals_finish, NULL, lcore_id);
+		if (ret) {
+			DPAA2_BUS_ERR("Thread DPIO cleanup launch failed on lcore %u: %d",
+				lcore_id, ret);
+			if (!first_error)
+				first_error = ret;
+			continue;
+		}
+		ret = rte_eal_wait_lcore(lcore_id);
+		if (ret && !first_error)
+			first_error = ret;
+	}
+
+	ret = dpaa2_thread_portals_finish(NULL);
+	if (!first_error)
+		first_error = ret;
+	return first_error;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_alloc_dpio_device)
@@ -473,24 +618,38 @@ rte_dpaa2_alloc_dpio_device(bool interrupt, uint32_t threshold, int32_t cpu)
 	return dpio_dev;
 
 release:
-	dpaa2_put_qbman_swp(dpio_dev);
+	dpaa2_put_qbman_swp(dpio_dev, true);
 	return NULL;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_free_dpio_device)
-void rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev)
+int rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev)
 {
-	dpaa2_put_qbman_swp(dpio_dev);
+	return dpaa2_put_qbman_swp(dpio_dev, false);
 }
 
 static void
 dpaa2_close_dpio_device(int object_id)
 {
 	struct dpaa2_dpio_dev *dpio_dev = NULL;
+	uint16_t refs;
 
 	dpio_dev = get_dpio_dev_from_id((int32_t)object_id);
 
 	if (dpio_dev) {
+		refs = rte_atomic_load_explicit(&dpio_dev->ref_count, rte_memory_order_acquire);
+		if (refs == DPAA2_DPIO_CLEANUP_PENDING) {
+			DPAA2_BUS_ERR("DPIO.%d interrupt cleanup is pending; skipping local teardown",
+				dpio_dev->hw_id);
+			return;
+		}
+		if (refs) {
+			DPAA2_BUS_ERR("DPIO.%d is still owned (ref_count=%u); skipping local teardown",
+				dpio_dev->hw_id, refs);
+			return;
+		}
+		if (dpaa2_put_qbman_swp(dpio_dev, true))
+			return;
 		if (dpio_dev->dpio) {
 			dpio_disable(dpio_dev->dpio, CMD_PRI_LOW,
 				     dpio_dev->token);
@@ -552,6 +711,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 		&obj->device, dpio_dev, NULL, dpaa2_logtype_bus);
 
 	dpio_dev->dpio = NULL;
+	dpio_dev->epoll_fd = -1;
 	dpio_dev->hw_id = object_id;
 	if (soc_family == SVR_LX2160A) {
 		dpio_dev->max_pull_size = DPAA2_LX2_DQRR_RING_SIZE;
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 41a9b20cd5..8a13b7b6ec 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -82,8 +82,9 @@ __rte_internal
 int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	uint32_t timeout, bool build_epoll);
 
+/* Quiesce all portal users first. On error, retain the DPIO and retry. */
 __rte_internal
-void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
+int dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
 
 /* pin a DPIO's MSI IRQ to the calling lcore's core (rx-queue interrupt mode) */
 __rte_internal
@@ -123,8 +124,13 @@ __rte_internal
 struct dpaa2_dpio_dev *
 rte_dpaa2_alloc_dpio_device(bool interrupt, uint32_t threshold, int32_t cpu);
 
+/**
+ * Release a quiesced DPIO.
+ * Returns zero on success or a negative error with ownership retained for retry.
+ * Do not access the DPIO after a successful release.
+ */
 __rte_internal
-void
+int
 rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev);
 
 #endif /* _DPAA2_HW_DPIO_H_ */
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 800e7f3d28..0effc51ea9 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -137,7 +137,7 @@ struct dpaa2_dpio_dev {
 		/**< Physical address of Cache Inhibit Area */
 	uintptr_t ci_size; /**< Size of the CI region */
 	struct rte_intr_handle *intr_handle; /* Interrupt related info */
-	int32_t	epoll_fd; /**< File descriptor created for interrupt polling */
+	int32_t	epoll_fd; /**< Owned private epoll fd, or -1; excludes application epoll */
 	int32_t hw_id; /**< An unique ID of this DPIO device instance */
 	uint8_t intr_enabled; /**< DQRI portal interrupt already set up */
 	uint16_t ethrx_intr_refcnt; /**< rx queues currently armed on this portal */
diff --git a/drivers/bus/fslmc/private.h b/drivers/bus/fslmc/private.h
index 8f8caf85bf..7d01f6a7be 100644
--- a/drivers/bus/fslmc/private.h
+++ b/drivers/bus/fslmc/private.h
@@ -15,6 +15,9 @@ extern struct rte_bus rte_fslmc_bus;
 struct dpaa2_dprtc_dev *dpaa2_alloc_dprtc_dev(void);
 void dpaa2_free_dprtc_dev(struct dpaa2_dprtc_dev *dprtc);
 
+/* Main-lcore bus teardown, after all portal users have quiesced. */
+int dpaa2_dpio_cleanup_thread_portals(void);
+
 int fslmc_vfio_setup_group(void);
 int fslmc_vfio_process_mcp(struct rte_dpaa2_device *dev,
 	struct rte_fslmc_bus_info *bus_info);
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 167d563b86..af843b176d 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -9,7 +9,6 @@
 #include <limits.h>
 #include <stdint.h>
 #include <string.h>
-#include <sys/epoll.h>
 #include <unistd.h>
 
 #include <rte_atomic.h>
@@ -21,6 +20,7 @@
 #include <dev_driver.h>
 #include <rte_eal.h>
 #include <rte_errno.h>
+#include <rte_epoll.h>
 #include <bus_fslmc_driver.h>
 #include <rte_lcore.h>
 #include <rte_log.h>
@@ -394,7 +394,9 @@ dpaa2_eventdev_runtime_cleanup(struct dpaa2_event_port *runtime)
 		if (ret)
 			return ret;
 	}
-	rte_dpaa2_free_dpio_device(dpio);
+	ret = rte_dpaa2_free_dpio_device(dpio);
+	if (ret)
+		return ret;
 	runtime->dpio_dev = NULL;
 	return 0;
 }
@@ -790,12 +792,12 @@ dpaa2_eventdev_timeout_ns_to_ms(uint64_t ns)
 static void
 dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ms)
 {
-	struct epoll_event epoll_ev;
+	struct rte_epoll_event epoll_ev;
 	int ret;
 
 	qbman_swp_interrupt_clear_status(dpio->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
 
-	ret = epoll_wait(dpio->epoll_fd, &epoll_ev, 1,
+	ret = rte_epoll_wait_interruptible(dpio->epoll_fd, &epoll_ev, 1,
 		(int)RTE_MIN(timeout_ms, (uint64_t)INT_MAX));
 	if (ret < 0 && errno != EINTR)
 		DPAA2_EVENTDEV_ERR("Event wait failed: %s", strerror(errno));
@@ -1092,11 +1094,12 @@ dpaa2_eventdev_drain_grace(const struct rte_eventdev *dev)
 	priv->needs_drain = !!ret;
 	if (!ret)
 		ret = dpaa2_eventdev_check_pending(priv);
-	priv->drain_pending = !!ret;
 	if (!ret && priv->drain_dpio) {
-		rte_dpaa2_free_dpio_device(priv->drain_dpio);
-		priv->drain_dpio = NULL;
+		ret = rte_dpaa2_free_dpio_device(priv->drain_dpio);
+		if (!ret)
+			priv->drain_dpio = NULL;
 	}
+	priv->drain_pending = !!ret;
 	return ret;
 }
 
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
index 21661ed1ba..39d6405ade 100644
--- a/drivers/event/dpaa2/dpaa2_scheduler.c
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -433,10 +433,16 @@ rte_dpaa2_scheduler_destroy(void *sch_handle)
 			return ret;
 		}
 	}
+	if (dpio) {
+		ret = rte_dpaa2_free_dpio_device(dpio);
+		if (ret) {
+			return dpaa2_scheduler_error(ret < 0 ? -ret : EIO,
+				"Failed(%d) to release scheduler DPIO", ret);
+		}
+		sch_dev->dpio_dev = NULL;
+	}
 	for (i = 0; i < RTE_MAX_LCORE; i++)
 		dpaa2_free_dq_storage(&sch_dev->q_storage[i]);
-	if (dpio)
-		rte_dpaa2_free_dpio_device(dpio);
 	rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
 	rte_free(sch_dev);
 	return 0;
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82271606A327
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Z5qudx07
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5D71742F91;
	Thu, 10 Dec 2026 13:30:46 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 69B9E42E24
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:11 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 46AE360000AE;
 Thu, 10 Dec 2026 13:30:11 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6O-zikXJmgDb; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 11DEC60000AF;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 11DEC60000AF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905805;
 bh=N9w6jpH2ZJU+dsp4Ou9SZlcnvEyPM0Bhv5W4o1dQXqw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Z5qudx07+2V4nldaSkmdmB2LOc3zLQNDcc94tx+kuzPjqJ+EVpkG5fq/QAhp0nk3Q
 0COJmeS8oR/dU+BTGLyf/Vc3sTPfEdi+8T0cC6aiye9Hhjvd+uzK9ZbB1/avhQBnO4
 mKwQ9KGP10FvgU9GAJpQrfyU7DmDgMQVJqEijTNdDnE0K7DMlVWUAK2sAGGOx4O7nb
 zYAervJGls970x0Qyewm4eA4k/sLPymcRZ4AV/anlErwqmXeG1KHRYMgXDYH4HLoFF
 iLbHvrklKESiczMY3RMjlA6l+S025q/6oDGfpz8p9Ohv0TYhSK/iBYWiCBYwJHIA1C
 KDsbghxwX7Exw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 41892180022D;
 Thu, 10 Dec 2026 20:30:04 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 48/60] drivers: allow DPAA2 Rx interrupt registration before
 arming
Date: Thu, 10 Dec 2026 17:59:29 +0530
Message-ID: <20261210122942.1609436-49-prashant.gupta_3@nxp.com>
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

Rx interrupt fds are wired only when queues are armed, leaving an
unbound fd if registration precedes interrupt enable.

Create registration eventfds at queue setup and replace them on arm
with queue-owned duplicates of the worker's DPIO eventfd. Preserve
epoll settings and per-lcore portal sharing while isolating fd
registrations across queues and ports.

Roll back failed bindings, unregister events before handle teardown,
and close owned fds after a successful device reset. Document worker
transfer and teardown requirements.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst               |  28 +++-
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h |   1 +
 drivers/net/dpaa2/dpaa2_ethdev.c        | 208 ++++++++++++++++++++++--
 3 files changed, 218 insertions(+), 19 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 7ffd64a27c..c5d9c02bf9 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -738,6 +738,7 @@ Rx queue interrupts
 
 Rx queue interrupts (``rte_eth_dev_rx_intr_*``) let a worker sleep on a queue
 instead of busy-polling.
+Enable them by setting ``intr_conf.rxq = 1`` before configuring the port.
 Note:
 
 - Each Rx queue needs its own DPCON (notification channel),
@@ -748,16 +749,27 @@ Note:
 - ``rte_eth_dev_rx_intr_enable()`` / ``rte_eth_dev_rx_intr_disable()``
   drive the per-lcore QBMan software portal
   and must be called from the lcore that polls the queue.
+  Before transferring a queue to another lcore, disable its interrupts,
+  remove its epoll registration and stop queue accesses on the old worker.
+  Enable on the new worker and register its actual fd.
+  Stop receive callers and interrupt waiters before queue release or teardown.
   The application must call ``rte_eth_dev_rx_intr_disable()`` on that lcore
   before stopping or closing the port.
-- The queue's interrupt fd is bound when the queue is armed
-  (it follows the polling lcore's portal), not at queue setup.
-  The application must therefore arm a queue with ``rte_eth_dev_rx_intr_enable()``
-  before adding it to an epoll set with ``rte_eth_dev_rx_intr_ctl_q()``;
-  registering before arming would watch an unbound fd.
-  Several queues pinned to the same lcore share one portal fd,
-  so ``rte_eth_dev_rx_intr_ctl_q()`` returns ``-EEXIST`` after the first;
-  treat it as success.
+- Queue setup creates a registration eventfd, allowing the worker to call
+  ``rte_eth_dev_rx_intr_ctl_q()`` before its first
+  ``rte_eth_dev_rx_intr_enable()``. First enable replaces that registration
+  with a queue-owned duplicate of the DPIO eventfd, preserving the epoll instance
+  and application data, then closes the initial registration fd.
+  Queue fd numbers are distinct, including across ports sharing the same DPIO;
+  their underlying eventfd and interrupt source remain shared. A wakeup may
+  therefore require polling any of that worker's queues.
+  The duplicate is retained until rebinding or device close; the driver never
+  closes the DPIO's original fd or the application's epoll instance.
+  Failed binding restores the previous registration where possible and
+  returns an error; if rollback also fails, re-register before retrying.
+  Check enable errors and keep polling rather than sleeping on failure.
+  Applications registering raw fds outside ``rte_eth_dev_rx_intr_ctl_q()``
+  must still enable first, then obtain the actual DPIO fd.
 - The Rx error queue (``drv_err_queue`` devarg) is not drained
   while a queue runs in interrupt mode.
 - The DPIO MSI is pinned to the polling core as a best-effort latency optimisation
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 62fd687bd8..800e7f3d28 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -340,6 +340,7 @@ struct __rte_cache_aligned dpaa2_queue {
 	 * its ethrx portal, arms the DQRI, and drains by channel volatile pull.
 	 */
 	struct dpaa2_dpcon_dev *napi_dpcon;	/*!< notif channel, NULL = napi off */
+	int32_t napi_registration_fd;		/*!< owned registration eventfd/alias, or -1 */
 	RTE_ATOMIC(struct dpaa2_dpio_dev *) napi_sub_dpio;	/*!< subscribed portal or NULL */
 	uint8_t napi_armed;			/*!< this queue requests DQRI wakeups */
 };
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index d208f81afc..e9b7c1f37a 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -5,6 +5,8 @@
 
 #include <time.h>
 #include <net/if.h>
+#include <fcntl.h>
+#include <sys/eventfd.h>
 #include <unistd.h>
 #include <errno.h>
 
@@ -16,6 +18,7 @@
 #include <rte_memcpy.h>
 #include <rte_string_fns.h>
 #include <rte_cycles.h>
+#include <rte_epoll.h>
 #include <rte_kvargs.h>
 #include <dev_driver.h>
 #include <bus_fslmc_driver.h>
@@ -574,6 +577,7 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 		mc_q->tc_index = i / priv->dist_queues;
 		mc_q->flow_id = i % priv->dist_queues;
 		mc_q->fqid = DPAA2_INVALID_FQ_ID;
+		mc_q->napi_registration_fd = -1;
 		priv->rx_vq[i] = mc_q++;
 		dpaa2_q = priv->rx_vq[i];
 		ret = dpaa2_queue_storage_alloc(dpaa2_q,
@@ -689,6 +693,42 @@ dpaa2_clear_queue_active_dps(struct dpaa2_queue *q, int num_lcores)
 
 static void dpaa2_dev_rx_queue_intr_unbind(struct dpaa2_queue *dpaa2_q);
 
+static int
+dpaa2_unregister_rx_intr(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct rte_epoll_event *event;
+	int i, ret, first_error = 0;
+
+	if (!dev->intr_handle || !priv->q_base)
+		return 0;
+	for (i = 0; i < priv->nb_rx_queues; i++) {
+		event = rte_intr_elist_index_get(dev->intr_handle, i);
+		if (!event) {
+			ret = -rte_errno;
+			DPAA2_PMD_ERR("rxq %d: cannot get epoll registration: %d", i, ret);
+			if (!first_error)
+				first_error = ret;
+		} else if (rte_atomic_load_explicit(&event->status,
+				rte_memory_order_acquire) != RTE_EPOLL_INVALID) {
+			ret = rte_intr_rx_ctl(dev->intr_handle, event->epfd,
+				RTE_INTR_EVENT_DEL, i + RTE_INTR_VEC_RXTX_OFFSET, NULL);
+			if (ret) {
+				DPAA2_PMD_ERR("rxq %d: interrupt epoll cleanup failed: %d", i, ret);
+				if (!first_error)
+					first_error = ret;
+			}
+		}
+		ret = rte_intr_efds_index_set(dev->intr_handle, i, -1);
+		if (ret) {
+			DPAA2_PMD_ERR("rxq %d: interrupt fd cleanup failed: %d", i, ret);
+			if (!first_error)
+				first_error = ret;
+		}
+	}
+	return first_error;
+}
+
 static void
 dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 {
@@ -703,6 +743,13 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 		/* cleaning up queue storage */
 		for (i = 0; i < priv->nb_rx_queues; i++) {
 			dpaa2_q = priv->rx_vq[i];
+			if (dpaa2_q->napi_registration_fd >= 0) {
+				if (close(dpaa2_q->napi_registration_fd)) {
+					DPAA2_PMD_ERR("rxq %d: registration fd close failed: %s",
+						i, strerror(errno));
+				}
+				dpaa2_q->napi_registration_fd = -1;
+			}
 			if (dpaa2_q->napi_dpcon) {	/* release the rx-intr channel */
 				dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
 				rte_dpaa2_free_dpcon_dev(dpaa2_q->napi_dpcon);
@@ -1066,6 +1113,123 @@ dpaa2_dev_rx_cg_taildrop_sync(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+dpaa2_napi_intr_fd_set(struct rte_eth_dev *dev, uint16_t queue_id, int fd)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *rxq = priv->rx_vq[queue_id];
+	struct rte_intr_handle *intr = dev->intr_handle;
+	struct rte_epoll_event *event;
+	uint32_t status;
+	int old_fd, old_vec, vec = queue_id + RTE_INTR_VEC_RXTX_OFFSET;
+	int epfd, ret, rollback_ret;
+	void *data;
+	bool registered;
+
+	if (fd < 0) {
+		ret = -EBADF;
+		goto error;
+	}
+	event = rte_intr_elist_index_get(intr, queue_id);
+	if (!event) {
+		ret = -rte_errno;
+		goto error;
+	}
+	old_vec = rte_intr_vec_list_index_get(intr, queue_id);
+	if (old_vec < 0) {
+		ret = old_vec;
+		goto error;
+	}
+	old_fd = rte_intr_efds_index_get(intr, queue_id);
+	if (old_fd == fd && old_vec == vec)
+		return 0;
+	status = rte_atomic_load_explicit(&event->status, rte_memory_order_acquire);
+	if (status != RTE_EPOLL_INVALID && status != RTE_EPOLL_VALID) {
+		ret = -EBUSY;
+		goto error;
+	}
+	registered = status == RTE_EPOLL_VALID;
+	epfd = registered ? event->epfd : -1;
+	data = registered ? event->epdata.data : NULL;
+	if (registered) {
+		/* Only replace this queue's independently owned descriptor. */
+		if (old_fd != rxq->napi_registration_fd || old_vec != vec) {
+			DPAA2_PMD_ERR("rxq %u: unregister the borrowed fd before changing DPIO",
+				queue_id);
+			return -EBUSY;
+		}
+		ret = rte_intr_rx_ctl(intr, epfd, RTE_INTR_EVENT_DEL, old_vec, NULL);
+		if (ret)
+			goto error;
+	}
+	ret = rte_intr_vec_list_index_set(intr, queue_id, vec);
+	if (!ret)
+		ret = rte_intr_efds_index_set(intr, queue_id, fd);
+	if (!ret && registered) {
+		ret = rte_intr_rx_ctl(intr, epfd, RTE_INTR_EVENT_ADD, vec, data);
+		if (ret == -EEXIST)
+			ret = 0;
+	}
+	if (!ret)
+		return 0;
+
+	rollback_ret = rte_intr_vec_list_index_set(intr, queue_id, old_vec);
+	if (!rollback_ret)
+		rollback_ret = rte_intr_efds_index_set(intr, queue_id, old_fd);
+	if (!rollback_ret && registered) {
+		rollback_ret = rte_intr_rx_ctl(intr, epfd, RTE_INTR_EVENT_ADD, old_vec, data);
+		if (rollback_ret == -EEXIST)
+			rollback_ret = 0;
+	}
+	if (rollback_ret) {
+		DPAA2_PMD_ERR("rxq %u: eventfd registration rollback failed: %d",
+			queue_id, rollback_ret);
+	}
+error:
+	DPAA2_PMD_ERR("rxq %u: eventfd binding failed: %d", queue_id, ret);
+	return ret;
+}
+
+static int
+dpaa2_napi_intr_fd_prepare(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *rxq = priv->rx_vq[queue_id];
+	struct rte_epoll_event *event;
+	bool allocated = rxq->napi_registration_fd < 0;
+	int fd, ret;
+
+	event = rte_intr_elist_index_get(dev->intr_handle, queue_id);
+	if (!event) {
+		ret = -rte_errno;
+		DPAA2_PMD_ERR("rxq %u: cannot get epoll registration: %d", queue_id, ret);
+		return ret;
+	}
+	if (rte_atomic_load_explicit(&event->status, rte_memory_order_acquire) ==
+		RTE_EPOLL_VALID)
+		return 0;
+	fd = rxq->napi_registration_fd;
+	if (allocated) {
+		fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
+		if (fd < 0) {
+			ret = -errno;
+			DPAA2_PMD_ERR("rxq %u: cannot create registration eventfd: %d",
+				queue_id, ret);
+			return ret;
+		}
+	}
+	ret = dpaa2_napi_intr_fd_set(dev, queue_id, fd);
+	if (ret) {
+		if (allocated && close(fd)) {
+			DPAA2_PMD_ERR("rxq %u: registration fd rollback close failed: %s",
+				queue_id, strerror(errno));
+		}
+		return ret;
+	}
+	rxq->napi_registration_fd = fd;
+	return 0;
+}
+
 /* Function to setup RX flow information. It contains traffic class ID,
  * flow ID, destination configuration etc.
  */
@@ -1262,6 +1426,11 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 			       nb_rx_desc);
 	}
 
+	if (dev->data->dev_conf.intr_conf.rxq) {
+		ret = dpaa2_napi_intr_fd_prepare(dev, rx_queue_id);
+		if (ret)
+			goto err_free_dpcon;
+	}
 	dpaa2_q->mb_pool = mb_pool;
 	dpaa2_q->bp_array = rte_dpaa2_bpid_info;
 	dev->data->rx_queues[rx_queue_id] = dpaa2_q;
@@ -1874,7 +2043,7 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = dev->process_private;
-	int i, ret;
+	int i, ret, cleanup_ret;
 	struct rte_eth_link link;
 	dpaa2_eth_eventq_cleanup_t cleanup;
 
@@ -1906,6 +2075,10 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 		return -EINVAL;
 	}
 
+	cleanup_ret = dpaa2_unregister_rx_intr(dev);
+	if (dev->intr_handle && priv->q_base)
+		rte_intr_free_epoll_fd(dev->intr_handle);
+
 	dpaa2_tm_deinit(dev);
 	dpaa2_flow_clean(dev);
 	/* Clean the device first */
@@ -1955,7 +2128,7 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	priv->cnt_values_dma_mem = NULL;
 
 	DPAA2_PMD_INFO("%s: netdev deleted", dev->data->name);
-	return 0;
+	return cleanup_ret;
 }
 
 static int
@@ -3479,7 +3652,7 @@ dpaa2_napi_subscribe(struct rte_eth_dev *dev, uint16_t queue_id,
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_queue *dpaa2_q = priv->rx_vq[queue_id];
 	uint16_t chid = dpaa2_q->napi_dpcon->qbman_ch_id;
-	int ret;
+	int fd, old_fd, ret;
 
 	if (old) {
 		/* re-home: CDAN already off old (-EBUSY ensures it was disabled
@@ -3507,13 +3680,26 @@ dpaa2_napi_subscribe(struct rte_eth_dev *dev, uint16_t queue_id,
 	}
 	DPAA2_PMD_DEBUG("napi-cdan rxq=%u dpio=%u chid=%u",
 		queue_id, dpio->index, chid);
-	/* point the queue's eventfd at the portal DQRI fd for the generic epoll */
-	if (rte_intr_vec_list_index_set(dev->intr_handle, queue_id,
-			queue_id + RTE_INTR_VEC_RXTX_OFFSET) ||
-	    rte_intr_efds_index_set(dev->intr_handle, queue_id,
-			rte_intr_fd_get(dpio->intr_handle))) {
-		DPAA2_PMD_ERR("napi: efd wiring rxq %d", queue_id);
-		return -EIO;
+	/* Distinct descriptors isolate epoll registrations across ports/queues. */
+	fd = fcntl(rte_intr_fd_get(dpio->intr_handle), F_DUPFD_CLOEXEC, 0);
+	if (fd < 0) {
+		ret = -errno;
+		DPAA2_PMD_ERR("rxq %u: cannot duplicate DPIO interrupt fd: %d", queue_id, ret);
+		return ret;
+	}
+	ret = dpaa2_napi_intr_fd_set(dev, queue_id, fd);
+	if (ret) {
+		if (close(fd)) {
+			DPAA2_PMD_ERR("rxq %u: interrupt alias rollback close failed: %s",
+				queue_id, strerror(errno));
+		}
+		return ret;
+	}
+	old_fd = dpaa2_q->napi_registration_fd;
+	dpaa2_q->napi_registration_fd = fd;
+	if (old_fd >= 0 && close(old_fd)) {
+		ret = -errno;
+		DPAA2_PMD_ERR("rxq %u: previous registration fd close failed: %d", queue_id, ret);
 	}
 	rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio, dpio,
 			rte_memory_order_release);
@@ -3521,7 +3707,7 @@ dpaa2_napi_subscribe(struct rte_eth_dev *dev, uint16_t queue_id,
 	 * the same core the worker sleeps on, instead of the default spread.
 	 */
 	dpaa2_dpio_affine_intr_to_core(dpio->hw_id);
-	return 0;
+	return ret;
 }
 
 static int
-- 
2.43.0


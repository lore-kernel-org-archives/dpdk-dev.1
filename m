Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E0F606A336
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T3DDc+Os
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DED5642E95;
	Thu, 10 Dec 2026 13:30:21 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id DA24342D2B
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id B4FED60004A0;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fpI0HpZrnLxh; Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 78E6F6000491;
 Thu, 10 Dec 2026 13:30:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 78E6F6000491
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905802;
 bh=i1UIzddMX6iiXdorqm/IAgy3IgecyMWKGNfPhPXNlac=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=T3DDc+OsVZMyo0gUQ3q5w75H1J9PjI1+96p+HLFb3YmsWQ1Yb3b1a0wf9Qyp9+6h0
 WyRBCVQ3xaqwpyG8wiw5s/mZ/ZZTkXuWIEITJH/GHstIrDBEN9j/DRbyc5gMNd+E+f
 ZKkFpCqAB0Fm7LyQD4DHPD2U56ChU1WT6rRRaume87xdCMx5T3IRM4UnMtynooIjpl
 UWI3gdRc+VE2JXkY7b4271N1Dw3JLWRaEOW5cvzKdJ1Y3p7VAcN7BNto3LzRjW04rZ
 AaGAkH0TMq5vLp3sfBXBwDcPD4p9mUWI+8zK67+1yXF67NCSIfdZWPvKRB7Nrv3fra
 LXINAaHVOjEQA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id F083D1800229;
 Thu, 10 Dec 2026 20:30:01 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 41/60] drivers: pool DPAA2 software events per Rx queue
Date: Thu, 10 Dec 2026 17:59:22 +0530
Message-ID: <20261210122942.1609436-42-prashant.gupta_3@nxp.com>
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

Replace per-event heap allocation with a cacheless pool of 1024 event
objects for each DPCI Rx priority used by the event device.

Use the destination Rx queue's pool for enqueue, including through a
connected peer's Tx queue. Return objects after copying dequeued events
and return each unsent object to its original pool on enqueue failure.
Pool exhaustion returns the accepted prefix, leaving the remaining
events owned by the caller.

Keep pool allocation, pending checks and destruction in the event
driver. Check for outstanding objects when completing stop, closing
the device and releasing resources. Free pools only after all DPCI Rx
bindings have been detached, retaining resources if detach fails.
Do not allocate event pools for unused priorities or other DPCI users.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst           |  16 ++++
 drivers/bus/fslmc/portal/dpaa2_hw_dpci.c |   4 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |   1 +
 drivers/event/dpaa2/dpaa2_eventdev.c     | 112 ++++++++++++++++-------
 drivers/event/dpaa2/dpaa2_eventdev.h     |   1 +
 5 files changed, 103 insertions(+), 31 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 1794a5e6df..a9db5a69a9 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -99,6 +99,22 @@ but this does not confirm that the hardware destination was reset.
 For crypto queue pairs, an MC detach error is returned and software attachment
 state is retained.
 
+Software event object pools
+--------------------------
+
+Each event queue has separate 1024-object pools for parallel and atomic DPCI
+Rx priorities. The legacy ordered path shares the parallel pool; connected
+peer Tx queues use their destination Rx pools.
+
+Enqueue copies events into pooled objects, returned on dequeue independently
+of payload and atomic-context lifetime. RELEASE does not allocate objects.
+Pool exhaustion or backpressure may cause a short enqueue: only the accepted
+prefix transfers ownership; unsent events and payloads remain with the application.
+
+Follow the stop and multiprocess drain requirements in `Portal lifetime`_.
+Pools are released only after all objects are returned and DPCI Rx detach
+succeeds; failed cleanup retains them.
+
 Dequeue timeouts
 ---------------
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
index 228a45b8a6..914373a1d2 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
@@ -371,6 +371,7 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	event_ctx->attached = true;
 
 	/* The peer's Tx queue targets the local Rx queue configured above. */
+	peer_dpci->tx_queue[i].event_ctx.env_pool = event_ctx->env_pool;
 	if (txq)
 		*txq = &peer_dpci->tx_queue[i];
 
@@ -381,6 +382,7 @@ RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_detach)
 int
 rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
 {
+	struct dpaa2_dpci_dev *peer_dpci = get_dpci_from_id(dpci_dev->peer_id);
 	struct dpci_rx_queue_cfg cfg = {
 		.options = DPCI_QUEUE_OPT_DEST | DPCI_QUEUE_OPT_USER_CTX,
 		.dest_cfg = { .dest_type = DPCI_DEST_NONE },
@@ -400,6 +402,8 @@ rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
 			return ret;
 		}
 		dpci_dev->rx_queue[i].event_ctx.attached = false;
+		if (peer_dpci)
+			peer_dpci->tx_queue[i].event_ctx.env_pool = NULL;
 	}
 
 	return 0;
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index b72333bfc5..5965b37256 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -268,6 +268,7 @@ typedef void (dpaa2_eventq_cb)(struct dpaa2_dpio_dev *dpio_dev,
 struct dpaa2_event_ctx {
 	const void *event_owner; /* Shared eventdev data, not a process-local handle. */
 	dpaa2_eventq_cb *cb;
+	struct rte_mempool *env_pool; /* Eventdev-managed Rx pool; peer Tx borrows it. */
 	struct rte_event ev;
 	bool attached;
 };
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 433e034c34..8924bdee23 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -26,6 +26,7 @@
 #include <rte_log.h>
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
+#include <rte_mempool.h>
 #include <rte_memory.h>
 #include <rte_pause.h>
 #include <rte_pci.h>
@@ -648,12 +649,13 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	uint16_t num_tx = 0, index, i;
 	int ret;
 	const struct rte_event *event;
-	struct dpaa2_queue *dpci_txq;
+	struct dpaa2_queue *dpci_txq[MAX_TX_RING_SLOTS];
 	struct rte_event *ev_tx[MAX_TX_RING_SLOTS];
 	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS], *mbuf;
 	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
 	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	bool invalid_event = false;
+	void *obj;
 
 	if (unlikely(priv->quiesced)) {
 		rte_errno = EBUSY;
@@ -699,11 +701,11 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 				invalid_event = true;
 				goto send_partial;
 			}
-			dpci_txq = evq_info->dpci_txqs[event->sched_type];
+			dpci_txq[loop] = evq_info->dpci_txqs[event->sched_type];
 
 			/* Prepare enqueue descriptor */
 			qbman_eq_desc_clear(&eqdesc[loop]);
-			qbman_eq_desc_set_fq(&eqdesc[loop], dpci_txq->fqid);
+			qbman_eq_desc_set_fq(&eqdesc[loop], dpci_txq[loop]->fqid);
 			qbman_eq_desc_set_no_orp(&eqdesc[loop], 0);
 			qbman_eq_desc_set_response(&eqdesc[loop], 0, 0);
 
@@ -726,24 +728,18 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 
 			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
 
-			/*
-			 * todo - need to align with hw context data
-			 * to avoid copy
-			 */
-			struct rte_event *ev_temp = rte_malloc(NULL,
-						sizeof(struct rte_event), 0);
-
-			if (!ev_temp) {
-				DPAA2_EVENTDEV_ERR(
-					"Unable to allocate event object");
+			ret = rte_mempool_get(dpci_txq[loop]->event_ctx.env_pool, &obj);
+			if (ret) {
+				rte_errno = -ret;
+				DPAA2_EVENTDEV_ERR("Event object pool %s exhausted",
+					dpci_txq[loop]->event_ctx.env_pool->name);
 				invalid_event = true;
 				goto send_partial;
 			}
-			ev_tx[loop] = ev_temp;
-			rte_memcpy(ev_temp, event, sizeof(struct rte_event));
-			DPAA2_SET_FD_ADDR((&fd_arr[loop]), (size_t)ev_temp);
-			DPAA2_SET_FD_LEN((&fd_arr[loop]),
-					 sizeof(struct rte_event));
+			ev_tx[loop] = obj;
+			rte_memcpy(ev_tx[loop], event, sizeof(struct rte_event));
+			DPAA2_SET_FD_ADDR((&fd_arr[loop]), (size_t)ev_tx[loop]);
+			DPAA2_SET_FD_LEN((&fd_arr[loop]), sizeof(struct rte_event));
 		}
 send_partial:
 		frames_to_send = loop;
@@ -763,7 +759,8 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 					num_tx += loop;
 					nb_events -= loop;
 					for (i = loop; i < frames_to_send; i++)
-						rte_free(ev_tx[i]);
+						rte_mempool_put(dpci_txq[i]->event_ctx.env_pool,
+							ev_tx[i]);
 					DPAA2_EVENTDEV_ERR("Event enqueue made no progress");
 					goto quit;
 				}
@@ -805,13 +802,14 @@ dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ms)
 }
 
 static void
-dpaa2_eventdev_rx_get_event(const struct qbman_fd *fd, struct rte_event *ev)
+dpaa2_eventdev_rx_get_event(const struct qbman_fd *fd,
+	const struct dpaa2_event_ctx *ctx, struct rte_event *ev)
 {
 	struct rte_event *event_obj = (void *)DPAA2_GET_FD_ADDR(fd);
 
 	*ev = *event_obj;
 	ev->impl_opaque = 0;
-	rte_free(event_obj);
+	rte_mempool_put(ctx->env_pool, event_obj);
 }
 
 static void
@@ -821,10 +819,7 @@ dpaa2_eventdev_process_parallel(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
-	RTE_SET_USED(ctx);
-
-	dpaa2_eventdev_rx_get_event(fd, ev);
-
+	dpaa2_eventdev_rx_get_event(fd, ctx, ev);
 	qbman_swp_dqrr_consume(swp, dq);
 }
 
@@ -835,9 +830,7 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct rte_mbuf *mbuf;
 
-	RTE_SET_USED(ctx);
-
-	dpaa2_eventdev_rx_get_event(fd, ev);
+	dpaa2_eventdev_rx_get_event(fd, ctx, ev);
 	mbuf = dpaa2_eventdev_mbuf(ev);
 	if (mbuf && (*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
 		mbuf = NULL;
@@ -967,6 +960,28 @@ dpaa2_eventdev_drain_expired(uint64_t start, uint64_t timeout)
 	return rte_get_timer_cycles() - start >= timeout;
 }
 
+static int
+dpaa2_eventdev_check_pending(const struct dpaa2_eventdev *priv)
+{
+	const struct dpaa2_dpci_dev *dpci;
+	uint32_t i, j;
+
+	for (i = 0; i < RTE_DIM(priv->evq_info); i++) {
+		dpci = priv->evq_info[i].dpci;
+		if (!dpci)
+			continue;
+		for (j = 0; j < dpci->rx_queue_num; j++) {
+			if (dpci->rx_queue[j].event_ctx.env_pool &&
+				rte_mempool_in_use_count(dpci->rx_queue[j].event_ctx.env_pool)) {
+				DPAA2_EVENTDEV_ERR("DPCI.%u Rx queue%u still has pending events",
+					dpci->dpci_id, j);
+				return -EBUSY;
+			}
+		}
+	}
+	return 0;
+}
+
 static int
 dpaa2_eventdev_drain_grace(const struct rte_eventdev *dev)
 {
@@ -1075,6 +1090,8 @@ dpaa2_eventdev_drain_grace(const struct rte_eventdev *dev)
 	ret = -ETIMEDOUT;
 out:
 	priv->needs_drain = !!ret;
+	if (!ret)
+		ret = dpaa2_eventdev_check_pending(priv);
 	priv->drain_pending = !!ret;
 	if (!ret && priv->drain_dpio) {
 		rte_dpaa2_free_dpio_device(priv->drain_dpio);
@@ -1301,9 +1318,13 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 {
 	struct dpaa2_eventq *evq;
 	int ret;
-	uint16_t i;
+	uint16_t i, j;
 	uint8_t port_id;
 
+	ret = dpaa2_eventdev_check_pending(priv);
+	if (ret)
+		return ret;
+
 	if (priv->drain_pending || priv->drain_dpio) {
 		DPAA2_EVENTDEV_ERR("Retaining event resources after an incomplete drain");
 		return -EBUSY;
@@ -1337,8 +1358,13 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 
 	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
 		evq = &priv->evq_info[i];
-		if (evq->dpci)
+		if (evq->dpci) {
+			for (j = 0; j < evq->dpci->rx_queue_num; j++) {
+				rte_mempool_free(evq->dpci->rx_queue[j].event_ctx.env_pool);
+				evq->dpci->rx_queue[j].event_ctx.env_pool = NULL;
+			}
 			rte_dpaa2_free_dpci_dev(evq->dpci);
+		}
 		if (evq->dpcon)
 			rte_dpaa2_free_dpcon_dev(evq->dpcon);
 		memset(evq, 0, sizeof(*evq));
@@ -2191,7 +2217,9 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
 	struct dpaa2_eventq *evq_info;
 	struct dpaa2_event_port *ev_port;
-	uint32_t slot;
+	struct dpaa2_queue *rxq;
+	char pool_name[RTE_MEMPOOL_NAMESIZE];
+	uint32_t slot, i;
 	int ret, cleanup_ret;
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY && dpaa2_pending_cleanup) {
@@ -2257,6 +2285,28 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 		}
 		evq_info->dpci = dpci_dev;
 
+		if (dpci_dev->rx_queue_num < DPAA2_EVENT_DPCI_MAX_QUEUES) {
+			DPAA2_EVENTDEV_ERR("DPCI.%u requires two Rx priorities",
+				dpci_dev->dpci_id);
+			ret = -EINVAL;
+			goto cleanup;
+		}
+		for (i = 0; i < DPAA2_EVENT_DPCI_MAX_QUEUES; i++) {
+			rxq = &dpci_dev->rx_queue[i];
+			snprintf(pool_name, sizeof(pool_name), "dpci%u_qid%u_env",
+				dpci_dev->dpci_id, i);
+			rxq->event_ctx.env_pool = rte_mempool_create(pool_name,
+				DPAA2_DPCI_EVENT_POOL_SIZE,
+				RTE_ALIGN(sizeof(struct rte_event), RTE_CACHE_LINE_SIZE),
+				0, 0, NULL, NULL, NULL, NULL, SOCKET_ID_ANY, 0);
+			if (!rxq->event_ctx.env_pool) {
+				ret = -rte_errno;
+				DPAA2_EVENTDEV_ERR("DPCI.%u Rx queue%u event pool creation failed: %d",
+					dpci_dev->dpci_id, i, ret);
+				goto cleanup;
+			}
+		}
+
 		ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
 			dpcon_dev->dpcon_id, 0,
 			dpaa2_eventdev_process_parallel,
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index 8414fea86a..c4f755aca7 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -30,6 +30,7 @@
 
 #define DPAA2_EVENT_QUEUE_ATOMIC_FLOWS		2048
 #define DPAA2_EVENT_QUEUE_ORDER_SEQUENCES	2048
+#define DPAA2_DPCI_EVENT_POOL_SIZE		1024
 
 enum {
 	DPAA2_EVENT_DPCI_PARALLEL_QUEUE,
-- 
2.43.0


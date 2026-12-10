Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA69D606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AFZnbJ5o
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 49DF042E70;
	Thu, 10 Dec 2026 13:30:16 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 024D3427DF
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id D291D60004A0;
 Thu, 10 Dec 2026 13:30:01 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QyzbWUf4MamL; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 4613660000B1;
 Thu, 10 Dec 2026 13:29:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 4613660000B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905798;
 bh=SYyfYtndFKZbBxLAFRJHEWc4DoGCIIvX7FZnEYGAvXg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=AFZnbJ5obbjIQ5aWNKMTc5VLOiTxAGa7pQbM+ulqJcQhL5uAOgquQe+0tcvr/c9wm
 HTzu9sNzekZXrg1PqyfAM9XezPmoDPbj9JqbN/Ji1602O2K1+qSOGK3//eZuSylwHx
 2NC2yD1gURg/1KtsyqHLc791vdyLiGTaNZ7hnt0Is6khbfl5/YGmCpiLO08ByEijOV
 PdUotKq88KLLcdwhRJ23jAfYoe3x53hi0rniQKS/5XvJISPkTmwhFO6aIFFcSydBUv
 HJsRUfbr7lDoQO44MttLifFkfIsJdnx/BC1p0F9l6KjnI3e7HRpxmymhcy5IuSW7yZ
 VjxY0QMMAzXEg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C58081800229;
 Thu, 10 Dec 2026 20:29:57 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 28/60] event/dpaa2: use DPCI peers for event injection
Date: Thu, 10 Dec 2026 17:59:09 +0530
Message-ID: <20261210122942.1609436-29-prashant.gupta_3@nxp.com>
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

Use the DPCI peer and dynamic queue helpers introduced by the preceding
bus patch to bind local Rx queues and select the peer Tx queues that
target them.

Maintain per-scheduling-type Tx queue mappings and select the destination
separately for every event in a burst. Store queue references in each
port instead of copying queue configuration, and allow enqueue to
configured destinations not linked to the sending port. Keep the port's
private-data pointer in shared memory rather than retaining a
process-local eventdev pointer.

Transmit only the prepared prefix when an invalid event ends a burst.
Preserve NONSEQ capability and the legacy ordered-event path through
the parallel queue without advertising ordered scheduling guarantees.

Bound event queue creation, reject zero usable queues, and detach Rx
bindings before returning DPCI and DPCON resources to their pools.
Propagate attach and detach failures through creation and removal.
If probe rollback cannot detach all queues, retain the resources
independently of the failed eventdev registration and retry their
cleanup before a subsequent primary probe.

Document peer visibility, asymmetric priority counts, event queue
resource requirements and static-topology limitations.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst       |  30 +++-
 drivers/event/dpaa2/dpaa2_eventdev.c | 248 +++++++++++++++++----------
 drivers/event/dpaa2/dpaa2_eventdev.h |   9 +-
 3 files changed, 192 insertions(+), 95 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index b1e0a1435d..4ba2568421 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -1,5 +1,5 @@
 ..  SPDX-License-Identifier: BSD-3-Clause
-    Copyright 2017 NXP
+    Copyright 2017, 2026 NXP
 
 
 NXP DPAA2 Eventdev Driver
@@ -62,6 +62,34 @@ Example:
 
    ./your_eventdev_application --vdev="event_dpaa2"
 
+DPCI resources and peer connections
+-----------------------------------
+
+Each event queue reserves one DPCON and one DPCI with at least two available
+Rx priorities: one for parallel events and one for atomic events.
+Additional priorities on that DPCI do not create additional event queues.
+If resources are exhausted after complete event queues have been created,
+the device exposes that reduced capacity. No available event queue, or a
+failure to attach either Rx priority, causes device creation to fail.
+
+An unconnected DPCI uses its own Rx FQIDs for local event injection.
+For a connected DPCI, both endpoints must be visible to the process and
+successfully initialized by the fslmc bus before the event device is created.
+The driver binds the local Rx queues to the event queue's DPCON and uses
+the peer's corresponding Tx queues to inject events into those local queues.
+The endpoints may have different Rx priority counts; each endpoint used
+for an event queue must still provide the two required Rx priorities.
+
+Configure DPCI connections before EAL initialization and keep them unchanged
+while the driver is using the devices. Runtime reconnection and peer removal
+are not supported by this queue mapping. Stop producers and drain pending
+events before destroying the event device so its Rx bindings can be detached
+before the DPCI and DPCON resources are reused.
+
+Parallel and atomic scheduling are supported. Ordered events retain the
+legacy parallel-queue path; the driver does not advertise ordered scheduling
+and does not provide ordered scheduling guarantees through that path.
+
 Enabling logs
 -------------
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 58dc35beb3..4deab69f18 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -51,23 +51,27 @@
 
 #define DPAA2_EV_TX_RETRY_COUNT 10000
 
+/* Retain failed-probe resources independently of the vdev lifetime. */
+static struct dpaa2_eventdev *dpaa2_pending_cleanup;
+
 static uint16_t
 dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 			     uint16_t nb_events)
 {
-
 	struct dpaa2_port *dpaa2_portal = port;
 	struct dpaa2_dpio_dev *dpio_dev;
-	uint32_t queue_id = ev[0].queue_id;
+	struct dpaa2_eventdev *priv = dpaa2_portal->priv;
 	struct dpaa2_eventq *evq_info;
-	uint32_t fqid, retry_count;
+	uint32_t queue_id, retry_count, loop, frames_to_send;
 	struct qbman_swp *swp;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	uint32_t loop, frames_to_send;
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	uint16_t num_tx = 0;
 	int i, n, ret;
 	uint8_t channel_index;
+	const struct rte_event *event;
+	struct dpaa2_queue *dpci_txq;
+	bool invalid_event = false;
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
 		/* Affine current thread context to a qman portal */
@@ -88,8 +92,8 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 
 	/* Create mapping between portal and channel to receive packets */
 	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
-		evq_info = &dpaa2_portal->evq_info[i];
-		if (!evq_info->event_port)
+		evq_info = dpaa2_portal->evq_info[i];
+		if (!evq_info)
 			continue;
 
 		ret = dpio_add_static_dequeue_channel(dpio_dev->dpio,
@@ -109,24 +113,33 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	dpaa2_portal->is_port_linked = true;
 
 skip_linking:
-	evq_info = &dpaa2_portal->evq_info[queue_id];
-
 	while (nb_events) {
 		frames_to_send = RTE_MIN(nb_events, dpio_dev->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
-			const struct rte_event *event = &ev[num_tx + loop];
-
-			if (event->sched_type != RTE_SCHED_TYPE_ATOMIC)
-				fqid = evq_info->dpci->rx_queue[
-					DPAA2_EVENT_DPCI_PARALLEL_QUEUE].fqid;
-			else
-				fqid = evq_info->dpci->rx_queue[
-					DPAA2_EVENT_DPCI_ATOMIC_QUEUE].fqid;
+			event = &ev[num_tx + loop];
+			queue_id = event->queue_id;
+			if (unlikely(queue_id >= DPAA2_EVENT_MAX_QUEUES ||
+				queue_id >= priv->nb_event_queues ||
+				!priv->evq_info[queue_id].valid)) {
+				DPAA2_EVENTDEV_ERR("Event queue%d is not available",
+					queue_id);
+				invalid_event = true;
+				goto send_partial;
+			}
+			evq_info = &priv->evq_info[queue_id];
+			if (unlikely(event->sched_type >= DPAA2_EVENTQ_LINK_CONF_MAX ||
+				!evq_info->dpci_txqs[event->sched_type])) {
+				DPAA2_EVENTDEV_ERR("Event sched_type(%d) is not supported",
+					event->sched_type);
+				invalid_event = true;
+				goto send_partial;
+			}
+			dpci_txq = evq_info->dpci_txqs[event->sched_type];
 
 			/* Prepare enqueue descriptor */
 			qbman_eq_desc_clear(&eqdesc[loop]);
-			qbman_eq_desc_set_fq(&eqdesc[loop], fqid);
+			qbman_eq_desc_set_fq(&eqdesc[loop], dpci_txq->fqid);
 			qbman_eq_desc_set_no_orp(&eqdesc[loop], 0);
 			qbman_eq_desc_set_response(&eqdesc[loop], 0, 0);
 
@@ -164,6 +177,7 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 					 sizeof(struct rte_event));
 		}
 send_partial:
+		frames_to_send = loop;
 		loop = 0;
 		retry_count = 0;
 		while (loop < frames_to_send) {
@@ -183,14 +197,16 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 			}
 		}
 		num_tx += loop;
+		if (invalid_event)
+			return num_tx;
 		nb_events -= loop;
 	}
 
 	return num_tx;
 err:
 	for (n = 0; n < i; n++) {
-		evq_info = &dpaa2_portal->evq_info[n];
-		if (!evq_info->event_port)
+		evq_info = dpaa2_portal->evq_info[n];
+		if (!evq_info)
 			continue;
 		qbman_swp_push_set(swp, evq_info->dpcon->channel_index, 0);
 		dpio_remove_static_dequeue_channel(dpio_dev->dpio, 0,
@@ -283,8 +299,8 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 
 	/* Create mapping between portal and channel to receive packets */
 	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
-		evq_info = &dpaa2_portal->evq_info[i];
-		if (!evq_info->event_port)
+		evq_info = dpaa2_portal->evq_info[i];
+		if (!evq_info)
 			continue;
 
 		ret = dpio_add_static_dequeue_channel(dpio_dev->dpio,
@@ -348,8 +364,8 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 	return num_pkts;
 err:
 	for (n = 0; n < i; n++) {
-		evq_info = &dpaa2_portal->evq_info[n];
-		if (!evq_info->event_port)
+		evq_info = dpaa2_portal->evq_info[n];
+		if (!evq_info)
 			continue;
 
 		qbman_swp_push_set(swp, evq_info->dpcon->channel_index, 0);
@@ -464,15 +480,42 @@ dpaa2_eventdev_stop(struct rte_eventdev *dev)
 }
 
 static int
-dpaa2_eventdev_close(struct rte_eventdev *dev)
+dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 {
-	EVENTDEV_INIT_FUNC_TRACE();
+	struct dpaa2_eventq *evq;
+	int ret;
+	uint16_t i;
 
-	RTE_SET_USED(dev);
+	/* Keep all destinations owned until every DPCI has been detached. */
+	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
+		evq = &priv->evq_info[i];
+		if (!evq->dpci)
+			continue;
+		ret = rte_dpaa2_dpci_link_detach(evq->dpci);
+		if (ret)
+			return ret;
+	}
 
+	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
+		evq = &priv->evq_info[i];
+		if (evq->dpci)
+			rte_dpaa2_free_dpci_dev(evq->dpci);
+		if (evq->dpcon)
+			rte_dpaa2_free_dpcon_dev(evq->dpcon);
+		memset(evq, 0, sizeof(*evq));
+	}
+	priv->max_event_queues = 0;
 	return 0;
 }
 
+static int
+dpaa2_eventdev_close(struct rte_eventdev *dev)
+{
+	EVENTDEV_INIT_FUNC_TRACE();
+
+	return dpaa2_eventdev_release_resources(dev->data->dev_private);
+}
+
 static void
 dpaa2_eventdev_queue_def_conf(struct rte_eventdev *dev, uint8_t queue_id,
 			      struct rte_event_queue_conf *queue_conf)
@@ -556,13 +599,14 @@ dpaa2_eventdev_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 	RTE_SET_USED(port_conf);
 
 	sprintf(event_port_name, "event-port-%d", port_id);
-	portal = rte_malloc(event_port_name, sizeof(struct dpaa2_port), 0);
+	portal = rte_zmalloc(event_port_name, sizeof(struct dpaa2_port), 0);
 	if (!portal) {
 		DPAA2_EVENTDEV_ERR("Memory allocation failure");
 		return -ENOMEM;
 	}
+	portal->priv = dev->data->dev_private;
 
-	memset(portal, 0, sizeof(struct dpaa2_port));
+	portal->port_id = port_id;
 	dev->data->ports[port_id] = portal;
 	return 0;
 }
@@ -599,9 +643,10 @@ dpaa2_eventdev_port_link(struct rte_eventdev *dev, void *port,
 	RTE_SET_USED(priorities);
 
 	for (i = 0; i < nb_links; i++) {
+		if (dpaa2_portal->evq_info[queues[i]])
+			continue;
 		evq_info = &priv->evq_info[queues[i]];
-		dpaa2_portal->evq_info[queues[i]] = *evq_info;
-		dpaa2_portal->evq_info[queues[i]].event_port = port;
+		dpaa2_portal->evq_info[queues[i]] = evq_info;
 		dpaa2_portal->num_linked_evq++;
 	}
 
@@ -624,7 +669,9 @@ dpaa2_eventdev_port_unlink(struct rte_eventdev *dev, void *port,
 	RTE_SET_USED(queues);
 
 	for (i = 0; i < nb_unlinks; i++) {
-		evq_info = &dpaa2_portal->evq_info[queues[i]];
+		evq_info = dpaa2_portal->evq_info[queues[i]];
+		if (!evq_info)
+			continue;
 
 		if (DPAA2_PER_LCORE_DPIO && evq_info->dpcon) {
 			/* todo dpaa2_portal shall have dpio_dev-no per lcore*/
@@ -637,7 +684,7 @@ dpaa2_eventdev_port_unlink(struct rte_eventdev *dev, void *port,
 						dpio_dev->token,
 						evq_info->dpcon->dpcon_id);
 		}
-		memset(evq_info, 0, sizeof(struct dpaa2_eventq));
+		dpaa2_portal->evq_info[queues[i]] = NULL;
 		if (dpaa2_portal->num_linked_evq)
 			dpaa2_portal->num_linked_evq--;
 	}
@@ -1072,41 +1119,6 @@ static struct eventdev_ops dpaa2_eventdev_ops = {
 	.crypto_adapter_stop		= dpaa2_eventdev_crypto_stop,
 };
 
-static int
-dpaa2_eventdev_setup_dpci(struct dpaa2_dpci_dev *dpci_dev,
-			  struct dpaa2_dpcon_dev *dpcon_dev)
-{
-	struct dpci_rx_queue_cfg rx_queue_cfg;
-	int ret, i;
-
-	/*Do settings to get the frame on a DPCON object*/
-	rx_queue_cfg.options = DPCI_QUEUE_OPT_DEST |
-		  DPCI_QUEUE_OPT_USER_CTX;
-	rx_queue_cfg.dest_cfg.dest_type = DPCI_DEST_DPCON;
-	rx_queue_cfg.dest_cfg.dest_id = dpcon_dev->dpcon_id;
-	rx_queue_cfg.dest_cfg.priority = DPAA2_EVENT_DEFAULT_DPCI_PRIO;
-
-	dpci_dev->rx_queue[DPAA2_EVENT_DPCI_PARALLEL_QUEUE].cb =
-		dpaa2_eventdev_process_parallel;
-	dpci_dev->rx_queue[DPAA2_EVENT_DPCI_ATOMIC_QUEUE].cb =
-		dpaa2_eventdev_process_atomic;
-
-	for (i = 0 ; i < DPAA2_EVENT_DPCI_MAX_QUEUES; i++) {
-		rx_queue_cfg.user_ctx = (size_t)(&dpci_dev->rx_queue[i]);
-		ret = dpci_set_rx_queue(&dpci_dev->dpci,
-					CMD_PRI_LOW,
-					dpci_dev->token, i,
-					&rx_queue_cfg);
-		if (ret) {
-			DPAA2_EVENTDEV_ERR(
-				"DPCI Rx queue setup failed: err(%d)",
-				ret);
-			return ret;
-		}
-	}
-	return 0;
-}
-
 static int
 dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 {
@@ -1114,12 +1126,22 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 	struct dpaa2_eventdev *priv;
 	struct dpaa2_dpcon_dev *dpcon_dev = NULL;
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
-	int ret;
+	struct dpaa2_eventq *evq_info;
+	int ret, cleanup_ret;
+
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY && dpaa2_pending_cleanup) {
+		ret = dpaa2_eventdev_release_resources(dpaa2_pending_cleanup);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Pending DPCI/DPCON cleanup failed: %d", ret);
+			return ret;
+		}
+		rte_free(dpaa2_pending_cleanup);
+		dpaa2_pending_cleanup = NULL;
+	}
 
 	eventdev = rte_event_pmd_vdev_init(name,
-					   sizeof(struct dpaa2_eventdev),
-					   rte_socket_id(), vdev);
-	if (eventdev == NULL) {
+		sizeof(struct dpaa2_eventdev), rte_socket_id(), vdev);
+	if (!eventdev) {
 		DPAA2_EVENTDEV_ERR("Failed to create Event device %s", name);
 		goto fail;
 	}
@@ -1137,35 +1159,79 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 		goto done;
 
 	priv = eventdev->data->dev_private;
-	priv->max_event_queues = 0;
+	memset(priv, 0, sizeof(struct dpaa2_eventdev));
 
 	do {
+		evq_info = &priv->evq_info[priv->max_event_queues];
 		dpcon_dev = rte_dpaa2_alloc_dpcon_dev();
 		if (!dpcon_dev)
 			break;
-		priv->evq_info[priv->max_event_queues].dpcon = dpcon_dev;
+		evq_info->dpcon = dpcon_dev;
 
 		dpci_dev = rte_dpaa2_alloc_dpci_dev();
 		if (!dpci_dev) {
 			rte_dpaa2_free_dpcon_dev(dpcon_dev);
+			evq_info->dpcon = NULL;
 			break;
 		}
-		priv->evq_info[priv->max_event_queues].dpci = dpci_dev;
+		evq_info->dpci = dpci_dev;
 
-		ret = dpaa2_eventdev_setup_dpci(dpci_dev, dpcon_dev);
+		ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
+			dpcon_dev->dpcon_id, 0,
+			dpaa2_eventdev_process_parallel,
+			&evq_info->dpci_txqs[RTE_SCHED_TYPE_PARALLEL]);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR(
-				    "DPCI setup failed: err(%d)", ret);
-			return ret;
+			DPAA2_EVENTDEV_ERR("DPCI attach parallel RX failed: err(%d)", ret);
+			goto cleanup;
 		}
+
+		ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
+			dpcon_dev->dpcon_id, 0,
+			dpaa2_eventdev_process_atomic,
+			&evq_info->dpci_txqs[RTE_SCHED_TYPE_ATOMIC]);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("DPCI attach atomic RX failed: err(%d)", ret);
+			goto cleanup;
+		}
+
+		/* Preserve the existing ordered-event path through the parallel queue. */
+		evq_info->dpci_txqs[RTE_SCHED_TYPE_ORDERED] =
+			evq_info->dpci_txqs[RTE_SCHED_TYPE_PARALLEL];
+
+		evq_info->valid = true;
+
 		priv->max_event_queues++;
-	} while (dpcon_dev && dpci_dev);
+	} while (priv->max_event_queues < DPAA2_EVENT_MAX_QUEUES);
+
+	if (!priv->max_event_queues) {
+		DPAA2_EVENTDEV_ERR("No DPCI/DPCON resources for event device %s", name);
+		ret = -ENODEV;
+		goto cleanup;
+	}
 
 	DPAA2_EVENTDEV_INFO("%s eventdev created", name);
 
 done:
 	event_dev_probing_finish(eventdev);
 	return 0;
+cleanup:
+	cleanup_ret = dpaa2_eventdev_release_resources(priv);
+	if (cleanup_ret) {
+		DPAA2_EVENTDEV_ERR("Rollback failed (%d); retaining %s resources",
+			cleanup_ret, name);
+		dpaa2_pending_cleanup = priv;
+		eventdev->data->dev_private = NULL;
+		ret = cleanup_ret;
+	}
+	/* Probe has not exposed ports; only the eventdev registration remains. */
+	eventdev->device = NULL;
+	cleanup_ret = rte_event_pmd_release(eventdev);
+	if (cleanup_ret) {
+		DPAA2_EVENTDEV_ERR("Failed to release event device %s: %d",
+			name, cleanup_ret);
+		return cleanup_ret;
+	}
+	return ret;
 fail:
 	return -EFAULT;
 }
@@ -1174,8 +1240,7 @@ static int
 dpaa2_eventdev_destroy(const char *name)
 {
 	struct rte_eventdev *eventdev;
-	struct dpaa2_eventdev *priv;
-	int i;
+	int ret;
 
 	eventdev = rte_event_pmd_get_named_dev(name);
 	if (eventdev == NULL) {
@@ -1187,16 +1252,14 @@ dpaa2_eventdev_destroy(const char *name)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
-	priv = eventdev->data->dev_private;
-	for (i = 0; i < priv->max_event_queues; i++) {
-		if (priv->evq_info[i].dpcon)
-			rte_dpaa2_free_dpcon_dev(priv->evq_info[i].dpcon);
-
-		if (priv->evq_info[i].dpci)
-			rte_dpaa2_free_dpci_dev(priv->evq_info[i].dpci);
-
+	if (eventdev->data->dev_started) {
+		DPAA2_EVENTDEV_ERR("Stop event device %s before releasing resources", name);
+		return -EBUSY;
 	}
-	priv->max_event_queues = 0;
+
+	ret = dpaa2_eventdev_close(eventdev);
+	if (ret)
+		return ret;
 
 	DPAA2_EVENTDEV_INFO("%s eventdev cleaned", name);
 	return 0;
@@ -1217,11 +1280,14 @@ static int
 dpaa2_eventdev_remove(struct rte_vdev_device *vdev)
 {
 	const char *name;
+	int ret;
 
 	name = rte_vdev_device_name(vdev);
 	DPAA2_EVENTDEV_INFO("Closing %s", name);
 
-	dpaa2_eventdev_destroy(name);
+	ret = dpaa2_eventdev_destroy(name);
+	if (ret)
+		return ret;
 
 	return rte_event_pmd_vdev_uninit(name);
 }
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index a054dfdbd7..dc48f1776c 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -51,20 +51,23 @@ enum {
  * the ethdev to eventdev with DPAA2 devices.
  */
 
+#define DPAA2_EVENTQ_LINK_CONF_MAX 4 /** Max schedule type + 1.*/
 struct dpaa2_eventq {
+	int valid;
 	/* DPcon device */
 	struct dpaa2_dpcon_dev *dpcon;
 	/* Attached DPCI device */
 	struct dpaa2_dpci_dev *dpci;
-	/* Mapped event port */
-	struct dpaa2_io_portal_t *event_port;
 	/* Configuration provided by the user */
 	uint32_t event_queue_cfg;
 	uint32_t event_queue_id;
+	struct dpaa2_queue *dpci_txqs[DPAA2_EVENTQ_LINK_CONF_MAX];
 };
 
 struct dpaa2_port {
-	struct dpaa2_eventq evq_info[DPAA2_EVENT_MAX_QUEUES];
+	struct dpaa2_eventdev *priv;
+	struct dpaa2_eventq *evq_info[DPAA2_EVENT_MAX_QUEUES];
+	uint8_t port_id;
 	uint8_t num_linked_evq;
 	uint8_t is_port_linked;
 	uint64_t timeout_us;
-- 
2.43.0


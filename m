Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A6B606A32E
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=GXPdjGC6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AB5BC42EBD;
	Thu, 10 Dec 2026 13:30:27 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 4FC13427D4
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 2D8D160004A7;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KrIpaS80Rxvb; Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 8B2F46000498;
 Thu, 10 Dec 2026 13:30:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 8B2F46000498
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905801;
 bh=b4l8lXCoaOmniSAEp1nPmycOT18AAUhcVUJejveTbIs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=GXPdjGC6euX3Otg2D/CpI4yy2EOcgtlm3WFPt9j7qU/l5DK1kfa1SvASHc0YPl97b
 bYQmckV322OAl3/hJNKF92XqRdQaxHtgtmIs1LXO70ZFp/T9eRO5t2yKBIILscvkdE
 psYuRlPwTCdbHQG3/ylNyucf4xdNqFFesv4a3um3gponmapNfxF3gNOYG4DgpdtQqj
 Jq8Rn8Vgd76z7aTrnxK/zidcWWdkQGlpmMa/PJN0dAtVtnAXeCLqD3HubFL3wZWdXM
 IMfF5Jh53TitmtYsW+vkxL9HpFyejqsM309fcbQxPGX+k3rU8aRDYln1Umxw1v25H4
 z1/ZcAoQWfkKQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 16943180022C;
 Thu, 10 Dec 2026 20:30:01 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 38/60] drivers: track DPAA2 native event queue ownership
Date: Thu, 10 Dec 2026 17:59:19 +0530
Message-ID: <20261210122942.1609436-39-prashant.gupta_3@nxp.com>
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

Record Ethernet Rx and crypto queue-pair owners using shared eventdev
data identities instead of process-local handles. Validate queue IDs
and destinations, and reject duplicate native attachments.

Track successful bindings per event queue. Scope detach to the owning
event device and requested native device, updating counters only when
an owned binding is removed. Preserve ownership and accounting on
detach errors.

Reject adapter binding deletion on started event devices and Rx detach
on started Ethernet ports. Guard bound queue/device reconfiguration
and release in existing PMD callbacks. Initialize event templates
before programming their hardware contexts.

Retain the successful prefix after bulk-add failure and propagate the
original error instead of automatic rollback.

Add regression tests for binding guards, owner-scoped deletion and
failed detach. Update binding behavior and lifetime documentation.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  33 +++
 doc/guides/rel_notes/release_27_03.rst        |   4 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |   1 +
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   | 103 ++++++-
 drivers/crypto/dpaa2_sec/dpaa2_sec_event.h    |   9 +-
 drivers/event/dpaa2/dpaa2_eventdev.c          | 272 +++++++++++-------
 drivers/event/dpaa2/dpaa2_eventdev.h          |   1 +
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 136 +++++++++
 drivers/net/dpaa2/dpaa2_ethdev.c              |  86 +++++-
 drivers/net/dpaa2/dpaa2_ethdev.h              |   8 +-
 10 files changed, 516 insertions(+), 137 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 86865d0e25..93f9db9e02 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -172,6 +172,39 @@ If a test fails before its events are reclaimed, remaining cases and
 automatic resource destruction are skipped to keep queued payloads valid.
 Quiesce workers and drain the instance before manual cleanup.
 
+Native queue bindings
+---------------------
+
+Ethernet Rx queues and crypto queue pairs record the owning event device
+using its shared data identity. A queue accepts one native event destination;
+duplicate attachment returns ``EBUSY``. Rx interrupt destinations and native
+event destinations are mutually exclusive.
+The event device tracks successful native bindings for each event queue.
+
+Bulk adapter-add failure retains the successfully configured prefix and
+returns the original error, logging the retained queue IDs.
+Quiesce producers and workers, complete application-managed draining,
+and remove that prefix through the adapter before releasing its queues.
+An add error does not imply that no bindings remain.
+
+Stop the event device and drain queued events before deleting bindings.
+Rx deletion also requires a stopped Ethernet port; crypto deletion requires
+completed outstanding crypto operations.
+Bulk deletion affects only the requested device's bindings owned by the
+requesting event device. Repeated deletion of an absent owned binding succeeds.
+For crypto queue pairs, MC detach failure preserves the binding, owner and
+counters for retry. Ethernet MC destination-reset failures remain warning-only,
+as described in the Native queue detach section.
+
+Detach native bindings before queue or device reconfiguration and release.
+Bound event queues and devices reject reconfiguration with ``EBUSY``.
+Event, Ethernet and crypto devices also reject close while bindings remain;
+crypto queue-pair release returns ``EBUSY`` until detached.
+An attached Rx queue retains its private state on release, but the ethdev core
+can still clear the public queue pointer or retire port state after a PMD error.
+Follow the binding-removal order; do not use these errors as a recovery mechanism.
+Serialize adapter configuration with native queue/device control operations.
+
 Portal lifetime
 ---------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 6faa0c92be..4c33f1566a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -67,6 +67,10 @@ New Features
   ``RTE_DPAA2_EVENT_PORT_CFG_ATOMIC`` for enqueue, dequeue and Tx adapter calls.
   Disabled by default; applications must otherwise serialize port access.
 
+  Failed bulk native Rx or crypto adapter additions now retain the successful
+  prefix instead of rolling it back. Applications must remove those bindings
+  before releasing the affected queues.
+
 * **Updated NXP DPAA2 Ethernet driver.**
 
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 48113731ec..b72333bfc5 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -266,6 +266,7 @@ typedef void (dpaa2_eventq_cb)(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 
 struct dpaa2_event_ctx {
+	const void *event_owner; /* Shared eventdev data, not a process-local handle. */
 	dpaa2_eventq_cb *cb;
 	struct rte_event ev;
 	bool attached;
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index 194468e22a..e0df3c8c06 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -2108,6 +2108,10 @@ dpaa2_sec_queue_pair_release(struct rte_cryptodev *dev, uint16_t queue_pair_id)
 
 	PMD_INIT_FUNC_TRACE();
 
+	if (qp->rx_vq.event_ctx.attached) {
+		DPAA2_SEC_ERR("Detach queue pair %u before release", queue_pair_id);
+		return -EBUSY;
+	}
 	dpaa2_queue_storage_free(&qp->rx_vq, 1);
 	rte_mempool_free(qp->fle_pool);
 	rte_free(qp);
@@ -2134,6 +2138,11 @@ dpaa2_sec_queue_pair_setup(struct rte_cryptodev *dev, uint16_t qp_id,
 
 	/* If qp is already in use free ring memory and qp metadata. */
 	if (dev->data->queue_pairs[qp_id] != NULL) {
+		qp = dev->data->queue_pairs[qp_id];
+		if (qp->rx_vq.event_ctx.attached) {
+			DPAA2_SEC_ERR("Detach queue pair %u before reconfiguration", qp_id);
+			return -EBUSY;
+		}
 		DPAA2_SEC_INFO("QP already setup");
 		return 0;
 	}
@@ -3979,12 +3988,31 @@ dpaa2_sec_sym_session_clear(struct rte_cryptodev *dev __rte_unused,
 }
 
 static int
-dpaa2_sec_dev_configure(struct rte_cryptodev *dev __rte_unused,
-			struct rte_cryptodev_config *config __rte_unused)
+dpaa2_sec_all_qp_unattached(const struct rte_cryptodev *dev)
+{
+	const struct dpaa2_sec_qp *qp;
+	uint16_t i;
+
+	if (!dev->data->queue_pairs)
+		return true;
+	for (i = 0; i < dev->data->nb_queue_pairs; i++) {
+		qp = dev->data->queue_pairs[i];
+		if (qp && qp->rx_vq.event_ctx.attached)
+			return false;
+	}
+	return true;
+}
+
+static int
+dpaa2_sec_dev_configure(struct rte_cryptodev *dev,
+	struct rte_cryptodev_config *config __rte_unused)
 {
 	PMD_INIT_FUNC_TRACE();
 
-	return 0;
+	if (dpaa2_sec_all_qp_unattached(dev))
+		return 0;
+
+	return -EBUSY;
 }
 
 static int
@@ -4060,11 +4088,14 @@ dpaa2_sec_dev_stop(struct rte_cryptodev *dev)
 }
 
 static int
-dpaa2_sec_dev_close(struct rte_cryptodev *dev __rte_unused)
+dpaa2_sec_dev_close(struct rte_cryptodev *dev)
 {
 	PMD_INIT_FUNC_TRACE();
 
-	return 0;
+	if (dpaa2_sec_all_qp_unattached(dev))
+		return 0;
+
+	return -EBUSY;
 }
 
 static void
@@ -4231,16 +4262,33 @@ int
 dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		int qp_id,
 		struct dpaa2_dpcon_dev *dpcon,
-		const struct rte_event *event)
+		const struct rte_event *event,
+		const void *event_owner)
 {
 	struct dpaa2_sec_dev_private *priv = dev->data->dev_private;
-	struct fsl_mc_io *dpseci = (struct fsl_mc_io *)priv->hw;
-	struct dpaa2_sec_qp *qp = dev->data->queue_pairs[qp_id];
+	struct fsl_mc_io *dpseci;
+	struct dpaa2_sec_qp *qp;
 	struct dpseci_rx_queue_cfg cfg;
 	uint8_t priority;
 	int ret;
-	struct dpaa2_event_ctx *ctx = &qp->rx_vq.event_ctx;
+	struct dpaa2_event_ctx *ctx;
 
+	if (!event_owner || !priv || qp_id < 0 || qp_id >= dev->data->nb_queue_pairs ||
+		!dev->data->queue_pairs || !dev->data->queue_pairs[qp_id]) {
+		DPAA2_SEC_ERR("Invalid event queue pair %d or owner", qp_id);
+		return -EINVAL;
+	}
+	qp = dev->data->queue_pairs[qp_id];
+	ctx = &qp->rx_vq.event_ctx;
+	if (ctx->attached) {
+		DPAA2_SEC_ERR("Queue pair %d already has an event destination", qp_id);
+		return -EBUSY;
+	}
+	dpseci = priv->hw;
+	if (!dpseci || !dpcon || !event) {
+		DPAA2_SEC_ERR("Crypto event attach has no local MC portal or destination");
+		return -ESTALE;
+	}
 	if (event->sched_type == RTE_SCHED_TYPE_PARALLEL)
 		ctx->cb = dpaa2_sec_process_parallel_event;
 	else if (event->sched_type == RTE_SCHED_TYPE_ATOMIC)
@@ -4252,6 +4300,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 
 	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities);
 
+	memcpy(&ctx->ev, event, sizeof(ctx->ev));
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST;
 	cfg.dest_cfg.dest_type = DPSECI_DEST_DPCON;
@@ -4301,7 +4350,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		return ret;
 	}
 
-	memcpy(&ctx->ev, event, sizeof(struct rte_event));
+	ctx->event_owner = event_owner;
 	ctx->attached = true;
 
 	return 0;
@@ -4310,14 +4359,34 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_sec_eventq_detach)
 int
 dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
-			int qp_id)
+			int qp_id, const void *event_owner,
+			struct dpaa2_event_ctx **event_ctx)
 {
 	struct dpaa2_sec_dev_private *priv = dev->data->dev_private;
-	struct fsl_mc_io *dpseci = (struct fsl_mc_io *)priv->hw;
-	struct dpaa2_sec_qp *qp = dev->data->queue_pairs[qp_id];
+	struct fsl_mc_io *dpseci;
+	struct dpaa2_sec_qp *qp;
+	struct dpaa2_event_ctx *ctx;
 	struct dpseci_rx_queue_cfg cfg;
 	int ret;
 
+	if (event_ctx)
+		*event_ctx = NULL;
+	if (!event_owner || !priv || qp_id < 0 || qp_id >= dev->data->nb_queue_pairs ||
+		!dev->data->queue_pairs) {
+		DPAA2_SEC_ERR("Invalid event queue pair %d or owner", qp_id);
+		return -EINVAL;
+	}
+	qp = dev->data->queue_pairs[qp_id];
+	if (!qp)
+		return 0;
+	ctx = &qp->rx_vq.event_ctx;
+	if (!ctx->attached || ctx->event_owner != event_owner)
+		return 0;
+	dpseci = priv->hw;
+	if (!dpseci) {
+		DPAA2_SEC_ERR("Crypto event detach has no local MC portal");
+		return -ESTALE;
+	}
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST | DPSECI_QUEUE_OPT_USER_CTX;
 	cfg.dest_cfg.dest_type = DPSECI_DEST_NONE;
@@ -4329,7 +4398,10 @@ dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
 		DPAA2_SEC_ERR("Error in dpseci_set_queue: ret: %d", ret);
 		return ret;
 	}
-	qp->rx_vq.event_ctx.attached = false;
+	ctx->attached = false;
+	ctx->event_owner = NULL;
+	if (event_ctx)
+		*event_ctx = ctx;
 
 	return 0;
 }
@@ -4377,6 +4449,9 @@ dpaa2_sec_uninit(const struct rte_cryptodev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	if (!dpaa2_sec_all_qp_unattached(dev))
+		return -EBUSY;
+
 	/* Function is reverse of dpaa2_sec_dev_init.
 	 * It does the following:
 	 * 1. Detach a DPSECI from attached resources i.e. buffer pools, dpbp_id
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_event.h b/drivers/crypto/dpaa2_sec/dpaa2_sec_event.h
index bd37365eac..0097d63935 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_event.h
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_event.h
@@ -8,14 +8,19 @@
 
 #include <rte_compat.h>
 
+struct dpaa2_event_ctx;
+
 __rte_internal
 int dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		int qp_id,
 		struct dpaa2_dpcon_dev *dpcon,
-		const struct rte_event *event);
+		const struct rte_event *event,
+		const void *event_owner);
 
+/* An absent binding for this owner is already detached; event_ctx stays NULL. */
 __rte_internal
 int dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
-		int qp_id);
+		int qp_id, const void *event_owner,
+		struct dpaa2_event_ctx **event_ctx);
 
 #endif /* _DPAA2_SEC_EVENT_H_ */
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 60608fed41..3338a8d81f 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -936,6 +936,21 @@ dpaa2_eventdev_info_get(struct rte_eventdev *dev,
 	dev_info->max_profiles_per_port = 1;
 }
 
+static int
+dpaa2_eventdev_check_bindings(const struct dpaa2_eventdev *priv)
+{
+	unsigned int i;
+
+	for (i = 0; i < RTE_DIM(priv->evq_info); i++) {
+		if (priv->evq_info[i].native_bindings) {
+			DPAA2_EVENTDEV_ERR("Detach %u native bindings from event queue%u first",
+				priv->evq_info[i].native_bindings, i);
+			return -EBUSY;
+		}
+	}
+	return 0;
+}
+
 static int
 dpaa2_eventdev_configure(const struct rte_eventdev *dev)
 {
@@ -945,6 +960,9 @@ dpaa2_eventdev_configure(const struct rte_eventdev *dev)
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
+	ret = dpaa2_eventdev_check_bindings(priv);
+	if (ret)
+		return ret;
 	ret = dpaa2_eventdev_retry_cleanup(dev);
 	if (ret)
 		return ret;
@@ -1019,6 +1037,9 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 	uint16_t i;
 	uint8_t port_id;
 
+	ret = dpaa2_eventdev_check_bindings(priv);
+	if (ret)
+		return ret;
 	rte_spinlock_lock(&priv->ports_lock);
 	for (i = 0; i < priv->ports_capacity; i++) {
 		if (priv->ev_ports[i]) {
@@ -1069,6 +1090,9 @@ dpaa2_eventdev_close(struct rte_eventdev *dev)
 		DPAA2_EVENTDEV_ERR("Stop event device before closing it");
 		return -EBUSY;
 	}
+	ret = dpaa2_eventdev_check_bindings(priv);
+	if (ret)
+		return ret;
 	while ((port = dpaa2_eventdev_port_next(priv, &slot, false, true))) {
 		ret = dpaa2_eventdev_port_cleanup(port);
 		if (ret)
@@ -1119,6 +1143,11 @@ dpaa2_eventdev_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
+	if (evq_info->native_bindings) {
+		DPAA2_EVENTDEV_ERR("Detach native bindings before reconfiguring event queue%u",
+			queue_id);
+		return -EBUSY;
+	}
 	switch (queue_conf->schedule_type) {
 	case RTE_SCHED_TYPE_PARALLEL:
 	case RTE_SCHED_TYPE_ATOMIC:
@@ -1142,10 +1171,13 @@ dpaa2_eventdev_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 static void
 dpaa2_eventdev_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 {
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	RTE_SET_USED(dev);
-	RTE_SET_USED(queue_id);
+	if (priv->evq_info[queue_id].native_bindings)
+		DPAA2_EVENTDEV_ERR("Detach native bindings before releasing event queue%u",
+			queue_id);
 }
 
 static void
@@ -1323,73 +1355,93 @@ dpaa2_eventdev_eth_caps_get(const struct rte_eventdev *dev,
 }
 
 static int
-dpaa2_eventdev_eth_queue_add_all(const struct rte_eventdev *dev,
-	const struct rte_eth_dev *eth_dev,
-	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+dpaa2_eventdev_binding_queue(const struct rte_eventdev *dev,
+	const struct rte_event *event, struct dpaa2_eventq **evq)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	uint8_t ev_qid = queue_conf->ev.queue_id;
-	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[ev_qid].dpcon;
-	int i, ret;
-
-	EVENTDEV_INIT_FUNC_TRACE();
+	uint8_t queue;
 
-	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
-		ret = dpaa2_eth_eventq_attach(eth_dev, i, dpcon, queue_conf);
-		if (ret) {
-			DPAA2_EVENTDEV_ERR("Event queue attach failed: err(%d)", ret);
-			goto fail;
-		}
+	if (priv->quiesced && dev->data->dev_started) {
+		DPAA2_EVENTDEV_ERR("Complete the public stop before adding native bindings");
+		return -EBUSY;
+	}
+	if (!event) {
+		DPAA2_EVENTDEV_ERR("Native binding has no event template");
+		return -EINVAL;
+	}
+	queue = event->queue_id;
+	if (queue >= priv->nb_event_queues || queue >= DPAA2_EVENT_MAX_QUEUES ||
+		!priv->evq_info[queue].valid || !priv->evq_info[queue].dpcon) {
+		DPAA2_EVENTDEV_ERR("Invalid native event queue %u", queue);
+		return -EINVAL;
 	}
+	*evq = &priv->evq_info[queue];
 	return 0;
-fail:
-	for (i = (i - 1); i >= 0 ; i--)
-		dpaa2_eth_eventq_detach(eth_dev, i);
-
-	return ret;
 }
 
 static int
-dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
-	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id,
-	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+dpaa2_eventdev_binding_del_allowed(const struct rte_eventdev *dev)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	uint8_t ev_qid = queue_conf->ev.queue_id;
-	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[ev_qid].dpcon;
-	int ret;
 
-	EVENTDEV_INIT_FUNC_TRACE();
+	if (dev->data->dev_started || !priv->quiesced) {
+		DPAA2_EVENTDEV_ERR("Not allowed deleting bindings(start=%d, quiesced=%d)",
+			dev->data->dev_started, priv->quiesced);
+		return -EBUSY;
+	}
+	return 0;
+}
 
-	if (rx_queue_id == -1)
-		return dpaa2_eventdev_eth_queue_add_all(dev, eth_dev, queue_conf);
+static int
+dpaa2_eventdev_binding_removed(struct dpaa2_eventdev *priv,
+	const struct dpaa2_event_ctx *ctx)
+{
+	uint8_t queue;
 
-	ret = dpaa2_eth_eventq_attach(eth_dev, rx_queue_id, dpcon, queue_conf);
-	if (ret) {
-		DPAA2_EVENTDEV_ERR("Event queue attach failed: err(%d)", ret);
-		return ret;
+	if (!ctx)
+		return 0;
+	queue = ctx->ev.queue_id;
+	if (queue >= DPAA2_EVENT_MAX_QUEUES || !priv->evq_info[queue].native_bindings) {
+		DPAA2_EVENTDEV_ERR("Detached native binding has stale event queue accounting");
+		return -ESTALE;
 	}
+	priv->evq_info[queue].native_bindings--;
 	return 0;
 }
 
 static int
-dpaa2_eventdev_eth_queue_del_all(const struct rte_eventdev *dev,
-	const struct rte_eth_dev *eth_dev)
+dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
+	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
 {
-	int i, ret;
+	struct dpaa2_eventq *evq;
+	int32_t first, last, i;
+	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	RTE_SET_USED(dev);
-
-	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
-		ret = dpaa2_eth_eventq_detach(eth_dev, i);
+	if (!queue_conf || !eth_dev || !eth_dev->data || rx_queue_id < -1 ||
+		rx_queue_id >= eth_dev->data->nb_rx_queues) {
+		DPAA2_EVENTDEV_ERR("Invalid native Rx binding request %d", rx_queue_id);
+		return -EINVAL;
+	}
+	ret = dpaa2_eventdev_binding_queue(dev, &queue_conf->ev, &evq);
+	if (ret)
+		return ret;
+	first = rx_queue_id < 0 ? 0 : rx_queue_id;
+	last = rx_queue_id < 0 ? eth_dev->data->nb_rx_queues : rx_queue_id + 1;
+	if (last && !eth_dev->data->dev_private) {
+		DPAA2_EVENTDEV_ERR("Ethernet device has no native queue state");
+		return -ESTALE;
+	}
+	for (i = first; i < last; i++) {
+		ret = dpaa2_eth_eventq_attach(eth_dev, i, evq->dpcon, queue_conf, dev->data);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR("Event queue detach failed: err(%d)", ret);
+			DPAA2_EVENTDEV_ERR("Failed(%d) to attach Rx queue %d", ret, i);
 			return ret;
 		}
+		evq->native_bindings++;
 	}
-
 	return 0;
 }
 
@@ -1397,19 +1449,37 @@ static int
 dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
 	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id)
 {
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_ctx *ctx;
+	int32_t first, last, i;
 	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	if (rx_queue_id == -1)
-		return dpaa2_eventdev_eth_queue_del_all(dev, eth_dev);
-
-	ret = dpaa2_eth_eventq_detach(eth_dev, rx_queue_id);
-	if (ret) {
-		DPAA2_EVENTDEV_ERR("Event queue detach failed: err(%d)", ret);
+	ret = dpaa2_eventdev_binding_del_allowed(dev);
+	if (ret)
 		return ret;
+	if (!eth_dev || !eth_dev->data || rx_queue_id < -1 ||
+		rx_queue_id >= eth_dev->data->nb_rx_queues) {
+		DPAA2_EVENTDEV_ERR("Invalid native Rx deletion request %d", rx_queue_id);
+		return -EINVAL;
+	}
+	first = rx_queue_id < 0 ? 0 : rx_queue_id;
+	last = rx_queue_id < 0 ? eth_dev->data->nb_rx_queues : rx_queue_id + 1;
+	if (last && !eth_dev->data->dev_private) {
+		DPAA2_EVENTDEV_ERR("Ethernet device has no native queue state");
+		return -ESTALE;
+	}
+	for (i = first; i < last; i++) {
+		ret = dpaa2_eth_eventq_detach(eth_dev, i, dev->data, &ctx);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Rx queue %d detach failed: %d", i, ret);
+			return ret;
+		}
+		ret = dpaa2_eventdev_binding_removed(priv, ctx);
+		if (ret)
+			return ret;
 	}
-
 	return 0;
 }
 
@@ -1455,73 +1525,39 @@ dpaa2_eventdev_crypto_caps_get(const struct rte_eventdev *dev,
 	return 0;
 }
 
-static int
-dpaa2_eventdev_crypto_queue_add_all(const struct rte_eventdev *dev,
-	const struct rte_cryptodev *cryptodev, const struct rte_event *ev)
-{
-	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	uint8_t ev_qid = ev->queue_id;
-	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[ev_qid].dpcon;
-	int i, ret;
-
-	EVENTDEV_INIT_FUNC_TRACE();
-
-	for (i = 0; i < cryptodev->data->nb_queue_pairs; i++) {
-		ret = dpaa2_sec_eventq_attach(cryptodev, i, dpcon, ev);
-		if (ret) {
-			DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_attach failed: ret %d", ret);
-			goto fail;
-		}
-	}
-	return 0;
-fail:
-	for (i = (i - 1); i >= 0 ; i--)
-		dpaa2_sec_eventq_detach(cryptodev, i);
-
-	return ret;
-}
-
 static int
 dpaa2_eventdev_crypto_queue_add(const struct rte_eventdev *dev,
 	const struct rte_cryptodev *cryptodev, int32_t rx_queue_id,
 	const struct rte_event_crypto_adapter_queue_conf *conf)
 {
-	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	uint8_t ev_qid = conf->ev.queue_id;
-	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[ev_qid].dpcon;
+	struct dpaa2_eventq *evq;
+	int32_t first, last, i;
 	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	if (rx_queue_id == -1)
-		return dpaa2_eventdev_crypto_queue_add_all(dev, cryptodev, &conf->ev);
-
-	ret = dpaa2_sec_eventq_attach(cryptodev, rx_queue_id, dpcon, &conf->ev);
-	if (ret) {
-		DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_attach failed: ret: %d", ret);
+	if (!conf || !cryptodev || !cryptodev->data || rx_queue_id < -1 ||
+		rx_queue_id >= cryptodev->data->nb_queue_pairs) {
+		DPAA2_EVENTDEV_ERR("Invalid native crypto binding request %d", rx_queue_id);
+		return -EINVAL;
+	}
+	ret = dpaa2_eventdev_binding_queue(dev, &conf->ev, &evq);
+	if (ret)
 		return ret;
+	first = rx_queue_id < 0 ? 0 : rx_queue_id;
+	last = rx_queue_id < 0 ? cryptodev->data->nb_queue_pairs : rx_queue_id + 1;
+	if (last && !cryptodev->data->queue_pairs) {
+		DPAA2_EVENTDEV_ERR("Crypto device has no queue-pair table");
+		return -EINVAL;
 	}
-	return 0;
-}
-
-static int
-dpaa2_eventdev_crypto_queue_del_all(const struct rte_eventdev *dev,
-	const struct rte_cryptodev *cdev)
-{
-	int i, ret;
-
-	EVENTDEV_INIT_FUNC_TRACE();
-
-	RTE_SET_USED(dev);
-
-	for (i = 0; i < cdev->data->nb_queue_pairs; i++) {
-		ret = dpaa2_sec_eventq_detach(cdev, i);
+	for (i = first; i < last; i++) {
+		ret = dpaa2_sec_eventq_attach(cryptodev, i, evq->dpcon, &conf->ev, dev->data);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_detach failed:ret %d", ret);
+			DPAA2_EVENTDEV_ERR("Failed(%d) to attach QP.%d", ret, i);
 			return ret;
 		}
+		evq->native_bindings++;
 	}
-
 	return 0;
 }
 
@@ -1529,19 +1565,37 @@ static int
 dpaa2_eventdev_crypto_queue_del(const struct rte_eventdev *dev,
 	const struct rte_cryptodev *cryptodev, int32_t rx_queue_id)
 {
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_ctx *ctx;
+	int32_t first, last, i;
 	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	if (rx_queue_id == -1)
-		return dpaa2_eventdev_crypto_queue_del_all(dev, cryptodev);
-
-	ret = dpaa2_sec_eventq_detach(cryptodev, rx_queue_id);
-	if (ret) {
-		DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_detach failed: ret: %d", ret);
+	ret = dpaa2_eventdev_binding_del_allowed(dev);
+	if (ret)
 		return ret;
+	if (!cryptodev || !cryptodev->data || rx_queue_id < -1 ||
+		rx_queue_id >= cryptodev->data->nb_queue_pairs) {
+		DPAA2_EVENTDEV_ERR("Invalid native crypto deletion request %d", rx_queue_id);
+		return -EINVAL;
+	}
+	first = rx_queue_id < 0 ? 0 : rx_queue_id;
+	last = rx_queue_id < 0 ? cryptodev->data->nb_queue_pairs : rx_queue_id + 1;
+	if (last && !cryptodev->data->queue_pairs) {
+		DPAA2_EVENTDEV_ERR("Crypto device has no queue-pair table");
+		return -EINVAL;
+	}
+	for (i = first; i < last; i++) {
+		ret = dpaa2_sec_eventq_detach(cryptodev, i, dev->data, &ctx);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Queue pair %d detach failed: %d", i, ret);
+			return ret;
+		}
+		ret = dpaa2_eventdev_binding_removed(priv, ctx);
+		if (ret)
+			return ret;
 	}
-
 	return 0;
 }
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index 5a77489e31..ac3b40a49e 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -65,6 +65,7 @@ struct dpaa2_eventq {
 	/* Configuration provided by the user */
 	uint32_t event_queue_cfg;
 	uint32_t event_queue_id;
+	uint32_t native_bindings;
 	struct dpaa2_queue *dpci_txqs[DPAA2_EVENTQ_LINK_CONF_MAX];
 };
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 971d97a4f0..3ce5ddf3ee 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -13,6 +13,8 @@
 #include <rte_errno.h>
 #include <rte_ethdev.h>
 #include <rte_eventdev.h>
+#include <rte_event_crypto_adapter.h>
+#include <rte_event_eth_rx_adapter.h>
 #include <rte_event_eth_tx_adapter.h>
 #include <rte_hexdump.h>
 #include <rte_mbuf.h>
@@ -25,9 +27,14 @@
 #include <rte_random.h>
 #include <bus_vdev_driver.h>
 #include <rte_test.h>
+#include <cryptodev_pmd.h>
+#include <ethdev_driver.h>
 #include <bus_fslmc_driver.h>
 #include <dpaa2_hw_pvt.h>
 #include <dpaa2_hw_dpio.h>
+#include <dpaa2_ethdev.h>
+#include <dpaa2_sec_priv.h>
+#include <dpaa2_sec_event.h>
 #include <rte_pmd_dpaa2.h>
 
 #include "dpaa2_eventdev.h"
@@ -148,6 +155,133 @@ test_event_priority_mapping(void)
 	return 0;
 }
 
+static int
+test_native_binding_guards(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct rte_eth_dev_data eth_data = {0};
+	struct rte_eth_dev eth_dev = { .data = &eth_data };
+	struct rte_cryptodev_data crypto_data = {0};
+	struct rte_cryptodev crypto_dev = { .data = &crypto_data };
+	struct rte_event_eth_rx_adapter_queue_conf rx_conf = {
+		.ev = { .sched_type = RTE_SCHED_TYPE_PARALLEL },
+	};
+	struct rte_event_crypto_adapter_queue_conf crypto_conf = { .ev = rx_conf.ev };
+	struct rte_event_queue_conf queue_conf = dev->data->queues_cfg[0];
+	uint32_t saved_count = priv->evq_info[0].native_bindings;
+	int ret, configure_ret, close_ret, queue_ret;
+
+	RTE_TEST_ASSERT_EQUAL(saved_count, 0, "Binding fixture already has native queues");
+	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->eth_rx_adapter_queue_add(dev, &eth_dev,
+		-1, &rx_conf), "Empty bulk Rx binding failed");
+	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->crypto_adapter_queue_pair_add(dev,
+		&crypto_dev, -1, &crypto_conf), "Empty bulk crypto binding failed");
+	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1),
+		-EBUSY, "Running event device allowed Rx deletion");
+	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->crypto_adapter_queue_pair_del(dev,
+		&crypto_dev, -1), -EBUSY, "Running event device allowed crypto deletion");
+	rx_conf.ev.queue_id = UINT8_MAX;
+	crypto_conf.ev.queue_id = UINT8_MAX;
+	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->eth_rx_adapter_queue_add(dev, &eth_dev,
+		-1, &rx_conf), -EINVAL, "Rx binding accepted an invalid event queue");
+	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->crypto_adapter_queue_pair_add(dev,
+		&crypto_dev, -1, &crypto_conf), -EINVAL,
+		"Crypto binding accepted an invalid event queue");
+	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->eth_rx_adapter_queue_add(dev, &eth_dev,
+		-2, &rx_conf), -EINVAL, "Rx binding accepted an invalid queue selector");
+
+	priv->evq_info[0].native_bindings = 1;
+	configure_ret = dev->dev_ops->dev_configure(dev);
+	rte_event_dev_stop(evdev);
+	close_ret = rte_event_dev_close(evdev);
+	queue_ret = rte_event_queue_setup(evdev, 0, &queue_conf);
+	priv->evq_info[0].native_bindings = saved_count;
+	RTE_TEST_ASSERT_EQUAL(configure_ret, -EBUSY, "Reconfigure bypassed native bindings");
+	RTE_TEST_ASSERT_EQUAL(close_ret, -EBUSY, "Close released a bound destination");
+	RTE_TEST_ASSERT_EQUAL(queue_ret, -EBUSY, "Queue setup bypassed native bindings");
+	ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Stopped device rejected empty Rx deletion");
+	ret = dev->dev_ops->crypto_adapter_queue_pair_del(dev, &crypto_dev, -1);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Stopped device rejected empty crypto deletion");
+	return 0;
+}
+
+static int
+test_native_binding_owners(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_dev_priv eth_priv = { .nb_rx_queues = 1, .evq_attach_num = 1 };
+	struct dpaa2_sec_dev_private crypto_priv = {0};
+	struct dpaa2_queue rxq = {0};
+	struct dpaa2_sec_qp qp = {0};
+	void *rx_queues[] = {&rxq}, *queue_pairs[] = {&qp};
+	struct rte_eth_dev_data eth_data = {
+		.nb_rx_queues = 1, .rx_queues = rx_queues, .dev_private = &eth_priv,
+		.dev_started = 1,
+	};
+	struct rte_eth_dev eth_dev = { .data = &eth_data };
+	struct rte_cryptodev_data crypto_data = {
+		.nb_queue_pairs = 1, .queue_pairs = queue_pairs, .dev_private = &crypto_priv,
+	};
+	struct rte_cryptodev crypto_dev = { .data = &crypto_data };
+	struct rte_event_eth_rx_adapter_queue_conf rx_conf = {
+		.ev = { .sched_type = RTE_SCHED_TYPE_PARALLEL },
+	};
+	struct dpaa2_event_ctx *detached;
+	uint64_t foreign_owner = 0;
+	uint32_t saved_count, remaining;
+	int ret;
+
+	eth_priv.rx_vq[0] = &rxq;
+	rxq.eth_data = &eth_data;
+	rxq.event_ctx.attached = true;
+	rxq.event_ctx.event_owner = &foreign_owner;
+	qp.rx_vq.event_ctx.attached = true;
+	qp.rx_vq.event_ctx.event_owner = &foreign_owner;
+	rte_event_dev_stop(evdev);
+	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1),
+		"Bulk Rx deletion touched another owner");
+	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->crypto_adapter_queue_pair_del(dev,
+		&crypto_dev, -1), "Bulk crypto deletion touched another owner");
+	RTE_TEST_ASSERT(rxq.event_ctx.attached && qp.rx_vq.event_ctx.attached,
+		"Foreign native bindings were removed");
+	RTE_TEST_ASSERT_EQUAL(eth_priv.evq_attach_num, 1, "Foreign Rx count changed");
+	RTE_TEST_ASSERT_EQUAL(priv->evq_info[0].native_bindings, 0,
+		"Foreign deletion changed event queue accounting");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eth_eventq_attach(&eth_dev, 0, priv->evq_info[0].dpcon,
+		&rx_conf, dev->data), -EBUSY, "Duplicate Rx destination was accepted");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_sec_eventq_attach(&crypto_dev, 0,
+		priv->evq_info[0].dpcon, &rx_conf.ev, dev->data), -EBUSY,
+		"Duplicate crypto destination was accepted");
+
+	rxq.event_ctx.event_owner = dev->data;
+	detached = &rxq.event_ctx;
+	ret = dpaa2_eth_eventq_detach(&eth_dev, 0, dev->data, &detached);
+	RTE_TEST_ASSERT_EQUAL(ret, -EBUSY, "Running Ethernet port allowed detach");
+	RTE_TEST_ASSERT_NULL(detached, "Blocked detach reported a removed binding");
+	eth_data.dev_started = 0;
+	ret = dpaa2_eth_eventq_detach(&eth_dev, 0, dev->data, &detached);
+	RTE_TEST_ASSERT_EQUAL(ret, -ESTALE, "Detach accepted a missing local MC portal");
+	RTE_TEST_ASSERT_NULL(detached, "Failed Rx detach reported success");
+	RTE_TEST_ASSERT(rxq.event_ctx.attached && rxq.event_ctx.event_owner == dev->data,
+		"Failed Rx detach lost ownership");
+	RTE_TEST_ASSERT_EQUAL(eth_priv.evq_attach_num, 1, "Failed detach changed Rx count");
+
+	qp.rx_vq.event_ctx.event_owner = dev->data;
+	saved_count = priv->evq_info[0].native_bindings;
+	priv->evq_info[0].native_bindings = 1;
+	ret = dev->dev_ops->crypto_adapter_queue_pair_del(dev, &crypto_dev, 0);
+	remaining = priv->evq_info[0].native_bindings;
+	priv->evq_info[0].native_bindings = saved_count;
+	RTE_TEST_ASSERT_EQUAL(ret, -ESTALE, "Crypto detach accepted a missing MC portal");
+	RTE_TEST_ASSERT_EQUAL(remaining, 1, "Failed crypto detach changed binding count");
+	RTE_TEST_ASSERT(qp.rx_vq.event_ctx.attached &&
+		qp.rx_vq.event_ctx.event_owner == dev->data, "Failed crypto detach lost ownership");
+	return 0;
+}
+
 struct event_attr {
 	uint32_t flow_id;
 	uint8_t event_type;
@@ -1551,6 +1685,8 @@ test_eventdev_dpaa2(void)
 	}
 
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_native_binding_guards);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_native_binding_owners);
 	DPAA2_TEST_RUN(eventdev_setup_single_link_pair, eventdev_teardown,
 			test_single_link_queue_limit);
 	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 6c9776bfdd..de4e12bf71 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -753,6 +753,10 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	if (priv->evq_attach_num) {
+		DPAA2_PMD_ERR("Detach Rx event queues before reconfiguring %s", dev->data->name);
+		return -EBUSY;
+	}
 	/* interrupt mode is fixed once set; the queue count may still change */
 	if (priv->intr_mode_set &&
 	    priv->intr_mode != eth_conf->intr_conf.rxq) {
@@ -965,11 +969,15 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	DPAA2_PMD_DEBUG("dev =%p, queue =%d, pool = %p, conf =%p",
 			dev, rx_queue_id, mb_pool, rx_conf);
 
+	dpaa2_q = priv->rx_vq[rx_queue_id];
+	if (dpaa2_q->event_ctx.attached) {
+		DPAA2_PMD_ERR("Detach Rx queue %u before reconfiguration", rx_queue_id);
+		return -EBUSY;
+	}
 	if (!mb_pool || mb_pool->ops_index != priv->mem_ops_index || !mb_pool->pool_data) {
 		DPAA2_PMD_ERR("Rx queue %u requires a DPAA2 mempool", rx_queue_id);
 		return -EINVAL;
 	}
-	dpaa2_q = priv->rx_vq[rx_queue_id];
 	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
 		other_q = dev->data->rx_queues[queue_id];
 		if (queue_id == rx_queue_id || !other_q ||
@@ -1323,6 +1331,10 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 	memset(&cfg, 0, sizeof(struct dpni_queue));
 	PMD_INIT_FUNC_TRACE();
 
+	if (dpaa2_q->event_ctx.attached) {
+		DPAA2_PMD_ERR("Detach Rx queue %u before release", rx_queue_id);
+		return;
+	}
 	total_nb_rx_desc -= dpaa2_q->nb_desc;
 
 	if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
@@ -1783,6 +1795,11 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	if (priv->evq_attach_num) {
+		DPAA2_PMD_ERR("Detach %u Rx event queues before closing %s",
+			priv->evq_attach_num, dev->data->name);
+		return -EBUSY;
+	}
 	if (!dpni) {
 		DPAA2_PMD_WARN("Already closed or not started");
 		return -EINVAL;
@@ -2930,17 +2947,37 @@ RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_attach)
 int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		int eth_rx_queue_id,
 		struct dpaa2_dpcon_dev *dpcon,
-		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf,
+		const void *event_owner)
 {
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
-	struct dpaa2_queue *dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
-	struct dpaa2_event_ctx *ctx = &dpaa2_ethq->event_ctx;
-	uint8_t flow_id = dpaa2_ethq->flow_id;
+	struct dpaa2_queue *dpaa2_ethq;
+	struct dpaa2_event_ctx *ctx;
+	uint8_t flow_id;
 	struct dpni_queue cfg;
 	uint8_t options, priority;
 	int ret;
 
+	if (!event_owner || !eth_priv || eth_rx_queue_id < 0 ||
+		eth_rx_queue_id >= eth_priv->nb_rx_queues ||
+		!eth_priv->rx_vq[eth_rx_queue_id] || !dev->data->rx_queues ||
+		!dev->data->rx_queues[eth_rx_queue_id]) {
+		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", eth_rx_queue_id);
+		return -EINVAL;
+	}
+	dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
+	ctx = &dpaa2_ethq->event_ctx;
+	flow_id = dpaa2_ethq->flow_id;
+	if (ctx->attached || dpaa2_ethq->napi_dpcon) {
+		DPAA2_PMD_ERR("Rx queue %d already has an event or interrupt destination",
+			eth_rx_queue_id);
+		return -EBUSY;
+	}
+	if (!dpni || !dpcon || !queue_conf) {
+		DPAA2_PMD_ERR("Rx event attach has no local MC portal or destination");
+		return -ESTALE;
+	}
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_PARALLEL)
 		ctx->cb = dpaa2_dev_process_parallel_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC)
@@ -2952,6 +2989,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 
 	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities);
 
+	memcpy(&ctx->ev, &queue_conf->ev, sizeof(ctx->ev));
 	memset(&cfg, 0, sizeof(struct dpni_queue));
 	options = DPNI_QUEUE_OPT_DEST;
 	cfg.destination.type = DPNI_DEST_DPCON;
@@ -2999,24 +3037,48 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		return ret;
 	}
 
-	memcpy(&ctx->ev, &queue_conf->ev, sizeof(struct rte_event));
+	ctx->event_owner = event_owner;
 	ctx->attached = true;
+	eth_priv->evq_attach_num++;
 
 	return 0;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_detach)
 int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
-		int eth_rx_queue_id)
+		int eth_rx_queue_id, const void *event_owner,
+		struct dpaa2_event_ctx **event_ctx)
 {
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
-	struct dpaa2_queue *dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
-	uint8_t flow_id = dpaa2_ethq->flow_id;
+	struct dpaa2_queue *dpaa2_ethq;
+	struct dpaa2_event_ctx *ctx;
+	uint8_t flow_id;
 	struct dpni_queue cfg;
 	uint8_t options;
 	int ret;
 
+	if (event_ctx)
+		*event_ctx = NULL;
+	if (!event_owner || !eth_priv || eth_rx_queue_id < 0 ||
+		eth_rx_queue_id >= eth_priv->nb_rx_queues ||
+		!eth_priv->rx_vq[eth_rx_queue_id]) {
+		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", eth_rx_queue_id);
+		return -EINVAL;
+	}
+	dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
+	ctx = &dpaa2_ethq->event_ctx;
+	if (!ctx->attached || ctx->event_owner != event_owner)
+		return 0;
+	if (dev->data->dev_started) {
+		DPAA2_PMD_ERR("Stop Ethernet port before detaching Rx queue %d", eth_rx_queue_id);
+		return -EBUSY;
+	}
+	if (!dpni || !eth_priv->evq_attach_num) {
+		DPAA2_PMD_ERR("Rx event detach has stale MC state or binding accounting");
+		return -ESTALE;
+	}
+	flow_id = dpaa2_ethq->flow_id;
 	memset(&cfg, 0, sizeof(struct dpni_queue));
 	options = DPNI_QUEUE_OPT_DEST | DPNI_QUEUE_OPT_USER_CTX;
 	cfg.destination.type = DPNI_DEST_NONE;
@@ -3028,7 +3090,11 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 		DPAA2_PMD_WARN("Failed(%d) to reset rxq.%d; continue detach",
 			ret, eth_rx_queue_id);
 	}
-	dpaa2_ethq->event_ctx.attached = false;
+	ctx->attached = false;
+	ctx->event_owner = NULL;
+	eth_priv->evq_attach_num--;
+	if (event_ctx)
+		*event_ctx = ctx;
 
 	return 0;
 }
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 75001c2fec..a568500cee 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -439,6 +439,7 @@ struct dpaa2_dev_priv {
 	uint8_t en_loose_ordered;
 	uint8_t max_cgs;
 	uint8_t cgid_in_use[MAX_RX_QUEUES];
+	uint16_t evq_attach_num;
 
 	/* Current hash distribution size per RX TC, written by
 	 * dpaa2_setup_flow_dist_size() and read by reta_query / reta_update.
@@ -570,11 +571,14 @@ __rte_internal
 int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		int eth_rx_queue_id,
 		struct dpaa2_dpcon_dev *dpcon,
-		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf);
+		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf,
+		const void *event_owner);
 
+/* event_ctx is NULL unless a matching owned binding was successfully removed. */
 __rte_internal
 int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
-		int eth_rx_queue_id);
+		int eth_rx_queue_id, const void *event_owner,
+		struct dpaa2_event_ctx **event_ctx);
 
 uint16_t dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
 
-- 
2.43.0


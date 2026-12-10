Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB987606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=VUiv5MDD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 126F642E90;
	Thu, 10 Dec 2026 13:30:31 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 34DCF427DA
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 0A2466000499;
 Thu, 10 Dec 2026 13:30:06 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ys618M5_Hykd; Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id A5F7C600049B;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com A5F7C600049B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905801;
 bh=N1fd0zVXIY6QRD3P3Om1h23cUO3Tez+LoS6HhsulcG4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=VUiv5MDDu4Hmi1Idm1gH/qrYkqeBTwQh2HG9Xy8fvdhmRzhcEaKgGOjfvVT51Iu4x
 47vd/1DoiIOVEWdRUN4AImdEGIPCjMwje19Kc2ydCcZomq5Z4JtGtFJEQ0+Ad0QVWV
 c0HlGd1E+Qs4TQvwBEtsEXFB6hwsOrraOxAIaZFyd1Rrv9lC7B1EMCz3ruLK7HoxCH
 oySHnPZNUESvfw/C0FpK4EZlLpFlScNpWUSV3DpXUScjbJbKJNF/0gxOjFRWXEGVxt
 NZpiMYFdB7oDSeGBO9pOgj3E9BunBZ6YTMkS0kebM9bBv8daspqf3GQMi1QZIfdr77
 AADDvJjnLsYCw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id CA4511800226;
 Thu, 10 Dec 2026 20:29:59 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 34/60] drivers: unify DPAA2 event dequeue contexts
Date: Thu, 10 Dec 2026 17:59:15 +0530
Message-ID: <20261210122942.1609436-35-prashant.gupta_3@nxp.com>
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

Introduce a common event context for DPCI, DPNI and DPSECI queues.
Store the callback, event template and attachment state together,
and pass the context through FQD_CTX.

Update dequeue callbacks and dispatch to use the common context,
recovering native queues where needed. Restore native queue contexts
after successful detach and preserve attachment state on MC errors.

On Ethernet Rx destination-reset failure, log a warning and complete
software detach without propagating the MC error. For DPCI and crypto
queues, propagate MC detach errors and preserve attachment state.

Document the different native detach error policies.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst              |  9 +++
 drivers/bus/fslmc/portal/dpaa2_hw_dpci.c    | 18 +++---
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h     | 35 +++++++----
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c | 66 ++++++++++-----------
 drivers/event/dpaa2/dpaa2_eventdev.c        | 28 ++++-----
 drivers/net/dpaa2/dpaa2_ethdev.c            | 26 ++++----
 drivers/net/dpaa2/dpaa2_ethdev.h            |  9 +--
 drivers/net/dpaa2/dpaa2_rxtx.c              | 42 +++++--------
 8 files changed, 122 insertions(+), 111 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 6d334471b7..ec483c8742 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -90,6 +90,15 @@ Parallel and atomic scheduling are supported. Ordered events retain the
 legacy parallel-queue path; the driver does not advertise ordered scheduling
 and does not provide ordered scheduling guarantees through that path.
 
+Native queue detach
+-------------------
+
+When detaching an Ethernet Rx queue, a failed MC destination reset is logged
+as a warning. Software attachment state is cleared and detach returns success,
+but this does not confirm that the hardware destination was reset.
+For crypto queue pairs, an MC detach error is returned and software attachment
+state is retained.
+
 Event sequence metadata
 ----------------------
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
index 8fbff2db6c..228a45b8a6 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
@@ -258,7 +258,7 @@ void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci)
 		if (dpci_dev != dpci)
 			continue;
 		for (i = 0; i < dpci_dev->rx_queue_num; i++) {
-			if (dpci_dev->rx_queue[i].cb) {
+			if (dpci_dev->rx_queue[i].event_ctx.attached) {
 				DPAA2_BUS_ERR("DPCI.%d Rx queue%d is still attached",
 					dpci_dev->dpci_id, i);
 				return;
@@ -310,12 +310,13 @@ RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_attach)
 int
 rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
-	dpaa2_queue_cb_dqrr_t *rx_cb, struct dpaa2_queue **txq)
+	dpaa2_eventq_cb *rx_cb, struct dpaa2_queue **txq)
 {
 	struct dpci_rx_queue_cfg rx_queue_cfg;
 	uint16_t i;
 	int ret;
 	struct dpaa2_dpci_dev *peer_dpci;
+	struct dpaa2_event_ctx *event_ctx;
 
 	if (!rx_cb) {
 		DPAA2_BUS_ERR("DPCI.%d attach requires an Rx callback",
@@ -349,7 +350,7 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	rx_queue_cfg.order_preservation_en = 0;
 
 	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
-		if (!dpci_dev->rx_queue[i].cb)
+		if (!dpci_dev->rx_queue[i].event_ctx.attached)
 			break;
 	}
 	if (i >= dpci_dev->rx_queue_num || i >= peer_dpci->tx_queue_num) {
@@ -357,7 +358,8 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 		return -EBUSY;
 	}
 
-	rx_queue_cfg.user_ctx = (uint64_t)(&dpci_dev->rx_queue[i]);
+	event_ctx = &dpci_dev->rx_queue[i].event_ctx;
+	rx_queue_cfg.user_ctx = (uint64_t)event_ctx;
 	ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
 		dpci_dev->token, i, &rx_queue_cfg);
 	if (ret) {
@@ -365,7 +367,8 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 			dpci_dev->dpci_id, i, ret);
 		return ret;
 	}
-	dpci_dev->rx_queue[i].cb = rx_cb;
+	event_ctx->cb = rx_cb;
+	event_ctx->attached = true;
 
 	/* The peer's Tx queue targets the local Rx queue configured above. */
 	if (txq)
@@ -386,8 +389,9 @@ rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
 	int ret;
 
 	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
-		if (!dpci_dev->rx_queue[i].cb)
+		if (!dpci_dev->rx_queue[i].event_ctx.attached)
 			continue;
+		cfg.user_ctx = (uint64_t)&dpci_dev->rx_queue[i];
 		ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
 			dpci_dev->token, i, &cfg);
 		if (ret) {
@@ -395,7 +399,7 @@ rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
 				dpci_dev->dpci_id, i, ret);
 			return ret;
 		}
-		dpci_dev->rx_queue[i].cb = NULL;
+		dpci_dev->rx_queue[i].event_ctx.attached = false;
 	}
 
 	return 0;
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index e6bdf5eb7a..19a3296352 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -256,15 +256,31 @@ struct queue_storage_info_t {
 
 struct dpaa2_queue;
 
-typedef void (dpaa2_queue_cb_dqrr_t)(struct dpaa2_dpio_dev *dpio_dev,
-		const struct qbman_fd *fd,
-		const struct qbman_result *dq,
-		struct dpaa2_queue *rxq,
-		struct rte_event *ev);
-
 typedef void (dpaa2_queue_cb_eqresp_free_t)(uint16_t eqresp_ci,
 					struct dpaa2_queue *dpaa2_q);
 
+typedef void (dpaa2_eventq_cb)(struct dpaa2_dpio_dev *dpio_dev,
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
+
+struct dpaa2_event_ctx {
+	dpaa2_eventq_cb *cb;
+	struct rte_event ev;
+	bool attached;
+};
+
+static __rte_always_inline void
+dpaa2_event_header_set_from_ctx(const struct dpaa2_event_ctx *ctx, struct rte_event *ev,
+	uint8_t event_type)
+{
+	ev->flow_id = ctx->ev.flow_id;
+	ev->sub_event_type = ctx->ev.sub_event_type;
+	ev->event_type = event_type;
+	ev->op = RTE_EVENT_OP_NEW;
+	ev->sched_type = ctx->ev.sched_type;
+	ev->queue_id = ctx->ev.queue_id;
+	ev->priority = ctx->ev.priority;
+}
+
 static __rte_always_inline uint8_t
 dpaa2_event_priority(uint8_t priority, uint8_t num_priorities)
 {
@@ -291,8 +307,7 @@ struct __rte_cache_aligned dpaa2_queue {
 		/**Egress*/
 		struct qbman_result *cscn;
 	};
-	struct rte_event ev;
-	dpaa2_queue_cb_dqrr_t *cb;
+	struct dpaa2_event_ctx event_ctx;
 	dpaa2_queue_cb_eqresp_free_t *cb_eqresp_free;
 	struct dpaa2_bp_info *bp_array;
 	/*to store tx_conf_queue corresponding to tx_queue*/
@@ -699,13 +714,13 @@ void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci);
 __rte_internal
 int rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
-	dpaa2_queue_cb_dqrr_t *rx_cb, struct dpaa2_queue **txq);
+	dpaa2_eventq_cb *rx_cb, struct dpaa2_queue **txq);
 
 /**
  * Detach all attached Rx queues of an exclusively owned DPCI.
  * The caller must quiesce producers and drain pending dequeues first.
  * Successfully detached queues are reusable; on an MC error, the failed
- * queue and remaining queues retain their callbacks for a subsequent retry.
+ * queue and remaining queues remain attached for a subsequent retry.
  * Do not release the DPCI or its destinations until this returns zero.
  *
  * @return 0 on success, or the MC error code on failure.
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index 8c97ee0046..56dc02d589 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -2157,6 +2157,7 @@ dpaa2_sec_queue_pair_setup(struct rte_cryptodev *dev, uint16_t qp_id,
 		return -ENOMEM;
 	}
 
+	memset(&qp->rx_vq.event_ctx, 0, sizeof(qp->rx_vq.event_ctx));
 	qp->rx_vq.crypto_data = dev->data;
 	qp->tx_vq.crypto_data = dev->data;
 	retcode = dpaa2_queue_storage_alloc((&qp->rx_vq), 1);
@@ -4164,20 +4165,16 @@ void dpaa2_sec_stats_reset(struct rte_cryptodev *dev)
 
 static void __rte_hot
 dpaa2_sec_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	struct dpaa2_sec_qp *qp;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	qp = container_of(rxq, struct dpaa2_sec_qp, rx_vq);
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_CRYPTODEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_CRYPTODEV);
 	ev->event_ptr = dpaa2_sec_fd_to_mbuf(fd, qp);
 
 	qbman_swp_dqrr_consume(swp, dq);
@@ -4185,20 +4182,16 @@ dpaa2_sec_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
 
 static void
 dpaa2_sec_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	struct dpaa2_sec_qp *qp;
 	struct rte_crypto_op *crypto_op;
 
 	qp = container_of(rxq, struct dpaa2_sec_qp, rx_vq);
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_CRYPTODEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_CRYPTODEV);
 
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
 	dpaa2_dq_atomic_save(dq, crypto_op->sym->m_src, dpio_dev);
@@ -4207,21 +4200,17 @@ dpaa2_sec_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 
 static void __rte_hot
 dpaa2_sec_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
 	struct rte_crypto_op *crypto_op;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	struct dpaa2_sec_qp *qp;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	qp = container_of(rxq, struct dpaa2_sec_qp, rx_vq);
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_CRYPTODEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_CRYPTODEV);
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
 
 	*dpaa2_seqn(crypto_op->sym->m_src) = DPAA2_ENQUEUE_FLAG_ORP;
@@ -4249,13 +4238,14 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	struct dpseci_rx_queue_cfg cfg;
 	uint8_t priority;
 	int ret;
+	struct dpaa2_event_ctx *ctx = &qp->rx_vq.event_ctx;
 
 	if (event->sched_type == RTE_SCHED_TYPE_PARALLEL)
-		qp->rx_vq.cb = dpaa2_sec_process_parallel_event;
+		ctx->cb = dpaa2_sec_process_parallel_event;
 	else if (event->sched_type == RTE_SCHED_TYPE_ATOMIC)
-		qp->rx_vq.cb = dpaa2_sec_process_atomic_event;
+		ctx->cb = dpaa2_sec_process_atomic_event;
 	else if (event->sched_type == RTE_SCHED_TYPE_ORDERED)
-		qp->rx_vq.cb = dpaa2_sec_process_ordered_event;
+		ctx->cb = dpaa2_sec_process_ordered_event;
 	else
 		return -EINVAL;
 
@@ -4268,7 +4258,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	cfg.dest_cfg.priority = priority;
 
 	cfg.options |= DPSECI_QUEUE_OPT_USER_CTX;
-	cfg.user_ctx = (size_t)(&qp->rx_vq);
+	cfg.user_ctx = (size_t)ctx;
 	if (event->sched_type == RTE_SCHED_TYPE_ATOMIC) {
 		cfg.options |= DPSECI_QUEUE_OPT_ORDER_PRESERVATION;
 		cfg.order_preservation_en = 1;
@@ -4310,7 +4300,8 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		return ret;
 	}
 
-	memcpy(&qp->rx_vq.ev, event, sizeof(struct rte_event));
+	memcpy(&ctx->ev, event, sizeof(struct rte_event));
+	ctx->attached = true;
 
 	return 0;
 }
@@ -4322,19 +4313,24 @@ dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
 {
 	struct dpaa2_sec_dev_private *priv = dev->data->dev_private;
 	struct fsl_mc_io *dpseci = (struct fsl_mc_io *)priv->hw;
+	struct dpaa2_sec_qp *qp = dev->data->queue_pairs[qp_id];
 	struct dpseci_rx_queue_cfg cfg;
 	int ret;
 
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
-	cfg.options = DPSECI_QUEUE_OPT_DEST;
+	cfg.options = DPSECI_QUEUE_OPT_DEST | DPSECI_QUEUE_OPT_USER_CTX;
 	cfg.dest_cfg.dest_type = DPSECI_DEST_NONE;
+	cfg.user_ctx = (uint64_t)&qp->rx_vq;
 
 	ret = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token,
 				  qp_id, &cfg);
-	if (ret)
+	if (ret) {
 		DPAA2_SEC_ERR("Error in dpseci_set_queue: ret: %d", ret);
+		return ret;
+	}
+	qp->rx_vq.event_ctx.attached = false;
 
-	return ret;
+	return 0;
 }
 
 static struct rte_cryptodev_ops crypto_ops = {
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 23cdcafb6b..6359b02ad1 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -257,14 +257,13 @@ static void dpaa2_eventdev_dequeue_wait(uint64_t timeout_ticks)
 
 static void
 dpaa2_eventdev_process_parallel(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct qbman_swp *swp = dpio_dev->sw_portal;
-	struct rte_event *ev_temp =
-		(struct rte_event *)(size_t)DPAA2_GET_FD_ADDR(fd);
+	struct rte_event *ev_temp = (void *)DPAA2_GET_FD_ADDR(fd);
 
-	RTE_SET_USED(rxq);
+	RTE_SET_USED(ctx);
 
 	*ev = *ev_temp;
 	rte_free(ev_temp);
@@ -274,13 +273,12 @@ dpaa2_eventdev_process_parallel(struct dpaa2_dpio_dev *dpio_dev,
 
 static void
 dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
-	struct rte_event *ev_temp =
-		(struct rte_event *)(size_t)DPAA2_GET_FD_ADDR(fd);
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct rte_event *ev_temp = (void *)DPAA2_GET_FD_ADDR(fd);
 
-	RTE_SET_USED(rxq);
+	RTE_SET_USED(ctx);
 
 	*ev = *ev_temp;
 	rte_free(ev_temp);
@@ -296,8 +294,7 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 	struct dpaa2_port *dpaa2_portal = port;
 	struct dpaa2_eventq *evq_info;
 	struct qbman_swp *swp;
-	const struct qbman_fd *fd;
-	struct dpaa2_queue *rxq;
+	struct dpaa2_event_ctx *ctx;
 	int num_pkts = 0, ret, i = 0, n;
 	uint8_t channel_index;
 
@@ -358,10 +355,9 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		}
 		qbman_swp_prefetch_dqrr_next(swp);
 
-		fd = qbman_result_DQ_fd(dq);
-		rxq = (struct dpaa2_queue *)(size_t)qbman_result_DQ_fqd_ctx(dq);
-		if (rxq) {
-			rxq->cb(dpio_dev, fd, dq, rxq, &ev[num_pkts]);
+		ctx = (void *)qbman_result_DQ_fqd_ctx(dq);
+		if (ctx) {
+			ctx->cb(dpio_dev, dq, ctx, &ev[num_pkts]);
 		} else {
 			qbman_swp_dqrr_consume(swp, dq);
 			DPAA2_EVENTDEV_ERR("Null Return VQ received");
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 39f9ea27e2..6c9776bfdd 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -2935,17 +2935,18 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
 	struct dpaa2_queue *dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
+	struct dpaa2_event_ctx *ctx = &dpaa2_ethq->event_ctx;
 	uint8_t flow_id = dpaa2_ethq->flow_id;
 	struct dpni_queue cfg;
 	uint8_t options, priority;
 	int ret;
 
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_PARALLEL)
-		dpaa2_ethq->cb = dpaa2_dev_process_parallel_event;
+		ctx->cb = dpaa2_dev_process_parallel_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC)
-		dpaa2_ethq->cb = dpaa2_dev_process_atomic_event;
+		ctx->cb = dpaa2_dev_process_atomic_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED)
-		dpaa2_ethq->cb = dpaa2_dev_process_ordered_event;
+		ctx->cb = dpaa2_dev_process_ordered_event;
 	else
 		return -EINVAL;
 
@@ -2989,7 +2990,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	}
 
 	options |= DPNI_QUEUE_OPT_USER_CTX;
-	cfg.user_context = (size_t)(dpaa2_ethq);
+	cfg.user_context = (uint64_t)ctx;
 
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, eth_priv->token, DPNI_QUEUE_RX,
 			     dpaa2_ethq->tc_index, flow_id, options, &cfg);
@@ -2998,7 +2999,8 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		return ret;
 	}
 
-	memcpy(&dpaa2_ethq->ev, &queue_conf->ev, sizeof(struct rte_event));
+	memcpy(&ctx->ev, &queue_conf->ev, sizeof(struct rte_event));
+	ctx->attached = true;
 
 	return 0;
 }
@@ -3016,15 +3018,19 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 	int ret;
 
 	memset(&cfg, 0, sizeof(struct dpni_queue));
-	options = DPNI_QUEUE_OPT_DEST;
+	options = DPNI_QUEUE_OPT_DEST | DPNI_QUEUE_OPT_USER_CTX;
 	cfg.destination.type = DPNI_DEST_NONE;
+	cfg.user_context = (uint64_t)dpaa2_ethq;
 
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, eth_priv->token, DPNI_QUEUE_RX,
-			     dpaa2_ethq->tc_index, flow_id, options, &cfg);
-	if (ret)
-		DPAA2_PMD_ERR("Error in dpni_set_queue: ret: %d", ret);
+			dpaa2_ethq->tc_index, flow_id, options, &cfg);
+	if (ret) {
+		DPAA2_PMD_WARN("Failed(%d) to reset rxq.%d; continue detach",
+			ret, eth_rx_queue_id);
+	}
+	dpaa2_ethq->event_ctx.attached = false;
 
-	return ret;
+	return 0;
 }
 
 static int
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 9e4d0444c1..75001c2fec 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -588,14 +588,11 @@ uint16_t dpaa2_dev_prefetch_rx_channel(void *queue, struct rte_mbuf **bufs,
 uint16_t dpaa2_dev_rx_channel(void *queue, struct rte_mbuf **bufs,
 			      uint16_t nb_pkts);
 void dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev);
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 void dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev);
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 void dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev);
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 uint16_t dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
 uint16_t dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs,
 			      uint16_t nb_pkts);
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 14af5c504c..829292a11f 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1314,22 +1314,18 @@ dpaa2_dev_prefetch_rx_channel(void *queue, struct rte_mbuf **bufs,
 
 void __rte_hot
 dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	if (priv->svr_family != SVR_LX2160A)
 		dpaa2_annotation_prefetch(fd);
 
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_ETHDEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_ETHDEV);
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
@@ -1340,21 +1336,17 @@ dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
 
 void __rte_hot
 dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 
 	if (priv->svr_family != SVR_LX2160A)
 		dpaa2_annotation_prefetch(fd);
 
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_ETHDEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_ETHDEV);
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
@@ -1365,22 +1357,18 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 
 void __rte_hot
 dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
-	const struct qbman_fd *fd, const struct qbman_result *dq,
-	struct dpaa2_queue *rxq, struct rte_event *ev)
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	struct dpaa2_event_ctx *ev_ctx = ctx;
+	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	if (priv->svr_family != SVR_LX2160A)
 		dpaa2_annotation_prefetch(fd);
 
-	ev->flow_id = rxq->ev.flow_id;
-	ev->sub_event_type = rxq->ev.sub_event_type;
-	ev->event_type = RTE_EVENT_TYPE_ETHDEV;
-	ev->op = RTE_EVENT_OP_NEW;
-	ev->sched_type = rxq->ev.sched_type;
-	ev->queue_id = rxq->ev.queue_id;
-	ev->priority = rxq->ev.priority;
+	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_ETHDEV);
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
-- 
2.43.0


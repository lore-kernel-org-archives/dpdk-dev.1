Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21211606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=X824xmsU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C17FA42FF1;
	Thu, 10 Dec 2026 13:30:50 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 31E6342E3A
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:12 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 1067060000B2;
 Thu, 10 Dec 2026 13:30:12 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kZbJ7yh8G_nd; Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id B728160000BE;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B728160000BE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905808;
 bh=xoK3eEjigvwyQiRu7gdlA6RQtS7r4yIkS1KIqazSObs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=X824xmsUVEvYJnP3wcvzDOWupJgv6EKPe3P9NbrROEjzoX6fFDJhJXQ0UTi8edK/8
 qakmwBkwapp7tIuxC5TDz6CCmVXbnZA/drTdTOFx1DDIOEENWiQ8r3R8MqAL9YKltx
 Qc8WQAhubBrFCUnyM2P7IqngsZFu4R0adREDp7ULLf5j8UajMi1wfcORXDThsUWYnJ
 LxEhRgbefGEMYcKVokU5MV+KtYkji3BQ/OWEmOiFGWASSneglhrULdH4N3Kp5rGUXt
 X7QGnKbeFmnqjGurqog3Z8K0ZbIm3lcJ8NZFF8vfBFvQs+OyhO2GLWzsraqxy40oml
 XfPndggXpPMeA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 427D01800224;
 Thu, 10 Dec 2026 20:30:07 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 56/60] drivers: consolidate DPAA2 native event queue
 attach/detach
Date: Thu, 10 Dec 2026 17:59:37 +0530
Message-ID: <20261210122942.1609436-57-prashant.gupta_3@nxp.com>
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

Introduce common attach and detach plans for native Ethernet and crypto
event queues, covering none, hold-active and loose/strict OPR modes.
Store the selected mode in dpaa2_event_ctx alongside the callback and
binding state.

Share SVR-aware OPR configuration while retaining existing
en_loose_ordered policy and event priority mapping. Defer callback and
context updates until queue programming succeeds.

Add OPR rollback when SEC queue programming fails after OPR creation.
Use the recorded mode to select OPR retirement and hold-active cleanup
during detach, and clear SEC event context after successful MC cleanup.
Preserve the existing Net WARN-only software-detach behavior.

Add selftest coverage for atomic-to-parallel plan reset, cached
hold-active cleanup, loose/strict OPR plans and invalid scheduling types.

Leave DPCI OPR lifecycle, enqueue response ownership, sequence encoding
and Tx policy unchanged.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       | 61 ++++++++++++
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   | 93 ++++++++++++-------
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 42 +++++++++
 drivers/net/dpaa2/dpaa2_ethdev.c              | 45 +++++----
 4 files changed, 186 insertions(+), 55 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index ea126cd461..945291253b 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -98,6 +98,66 @@
 #define DPAA2_SEC_SIMPLE_FD_IB_MIN \
 	((-SEC_FLC_DHR_INBOUND) + sizeof(void *) * 2)
 
+enum dpaa2_queue_order_type {
+	DPAA2_QUEUE_NONE_ORDER,
+	DPAA2_QUEUE_HOLD_ACTIVE_ORDER,
+	DPAA2_QUEUE_LOOSE_ORP_ORDER,
+	DPAA2_QUEUE_STRICT_ORP_ORDER,
+};
+
+static __rte_always_inline int
+dpaa2_eventq_attach_plan(uint8_t sched_type, bool strict_orp, bool *hold_active,
+	bool *enable_orp, enum dpaa2_queue_order_type *order_type)
+{
+	*hold_active = false;
+	*enable_orp = false;
+	*order_type = DPAA2_QUEUE_NONE_ORDER;
+
+	if (sched_type == RTE_SCHED_TYPE_PARALLEL)
+		return 0;
+	if (sched_type == RTE_SCHED_TYPE_ATOMIC) {
+		*hold_active = true;
+		*order_type = DPAA2_QUEUE_HOLD_ACTIVE_ORDER;
+		return 0;
+	}
+	if (sched_type == RTE_SCHED_TYPE_ORDERED) {
+		*enable_orp = true;
+		*order_type = strict_orp ?
+			DPAA2_QUEUE_STRICT_ORP_ORDER : DPAA2_QUEUE_LOOSE_ORP_ORDER;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+static __rte_always_inline void
+dpaa2_eventq_detach_plan(enum dpaa2_queue_order_type order_type,
+	bool hold_active_cfg, bool *clear_hold_active, bool *retire_opr)
+{
+	*clear_hold_active = order_type == DPAA2_QUEUE_HOLD_ACTIVE_ORDER ||
+		hold_active_cfg;
+	*retire_opr = order_type == DPAA2_QUEUE_LOOSE_ORP_ORDER ||
+		order_type == DPAA2_QUEUE_STRICT_ORP_ORDER;
+}
+
+static __rte_always_inline void
+dpaa2_orp_config_helper(struct opr_cfg *ocfg, bool strict, uint32_t svr_family)
+{
+	memset(ocfg, 0, sizeof(*ocfg));
+	/* Restoration window size = 256 frames */
+	ocfg->oprrws = 3;
+	/* Restoration window size = 512 frames for LX2 */
+	if (svr_family == SVR_LX2160A)
+		ocfg->oprrws = 4;
+	/* Auto advance NESN window enabled */
+	ocfg->oa = 1;
+	/* Late arrival window size disabled */
+	ocfg->olws = 0;
+	/* ORL resource exhaustion advance NESN disabled */
+	ocfg->oeane = 0;
+	/* Strict ordering enabled (loose ordering disabled) */
+	ocfg->oloe = strict ? 0 : 1;
+}
+
 struct dpaa2_queue;
 
 struct eqresp_metadata {
@@ -291,6 +351,7 @@ struct dpaa2_event_ctx {
 	dpaa2_eventq_cb *cb;
 	struct rte_mempool *env_pool; /* Eventdev-managed Rx pool; peer Tx borrows it. */
 	struct rte_event ev;
+	enum dpaa2_queue_order_type order_type;
 	bool attached;
 };
 
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index e4dfd2d9d7..56cb66ce4a 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4269,9 +4269,13 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	struct fsl_mc_io *dpseci;
 	struct dpaa2_sec_qp *qp;
 	struct dpseci_rx_queue_cfg cfg;
+	struct opr_cfg ocfg;
+	dpaa2_eventq_cb *cb;
+	enum dpaa2_queue_order_type order_type;
+	bool hold_active, enable_orp;
 	uint8_t priority;
-	int ret;
-	struct dpaa2_event_ctx *ctx;
+	int ret, opr_ret;
+	struct dpaa2_event_ctx saved_ctx, *ctx;
 
 	if (!event_owner || !priv || qp_id < 0 || qp_id >= dev->data->nb_queue_pairs ||
 		!dev->data->queue_pairs || !dev->data->queue_pairs[qp_id]) {
@@ -4289,18 +4293,21 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		DPAA2_SEC_ERR("Crypto event attach has no local MC portal or destination");
 		return -ESTALE;
 	}
+	ret = dpaa2_eventq_attach_plan(event->sched_type, !priv->en_loose_ordered,
+		&hold_active, &enable_orp, &order_type);
+	if (ret) {
+		DPAA2_SEC_ERR("QP %d: unsupported scheduling type %u", qp_id, event->sched_type);
+		return ret;
+	}
 	if (event->sched_type == RTE_SCHED_TYPE_PARALLEL)
-		ctx->cb = dpaa2_sec_process_parallel_event;
+		cb = dpaa2_sec_process_parallel_event;
 	else if (event->sched_type == RTE_SCHED_TYPE_ATOMIC)
-		ctx->cb = dpaa2_sec_process_atomic_event;
-	else if (event->sched_type == RTE_SCHED_TYPE_ORDERED)
-		ctx->cb = dpaa2_sec_process_ordered_event;
+		cb = dpaa2_sec_process_atomic_event;
 	else
-		return -EINVAL;
+		cb = dpaa2_sec_process_ordered_event;
 
 	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities, false);
 
-	memcpy(&ctx->ev, event, sizeof(ctx->ev));
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST;
 	cfg.dest_cfg.dest_type = DPSECI_DEST_DPCON;
@@ -4309,47 +4316,44 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 
 	cfg.options |= DPSECI_QUEUE_OPT_USER_CTX;
 	cfg.user_ctx = (size_t)ctx;
-	if (event->sched_type == RTE_SCHED_TYPE_ATOMIC) {
+	if (hold_active) {
 		cfg.options |= DPSECI_QUEUE_OPT_ORDER_PRESERVATION;
 		cfg.order_preservation_en = 1;
 	}
 
-	if (event->sched_type == RTE_SCHED_TYPE_ORDERED) {
-		struct opr_cfg ocfg;
-
-		/* Restoration window size = 256 frames */
-		ocfg.oprrws = 3;
-		/* Restoration window size = 512 frames for LX2 */
-		if (priv->svr_family == SVR_LX2160A)
-			ocfg.oprrws = 4;
-		/* Auto advance NESN window enabled */
-		ocfg.oa = 1;
-		/* Late arrival window size disabled */
-		ocfg.olws = 0;
-		/* ORL resource exhaustaion advance NESN disabled */
-		ocfg.oeane = 0;
-
-		if (priv->en_loose_ordered)
-			ocfg.oloe = 1;
-		else
-			ocfg.oloe = 0;
-
+	if (enable_orp) {
+		dpaa2_orp_config_helper(&ocfg, order_type == DPAA2_QUEUE_STRICT_ORP_ORDER,
+			priv->svr_family);
 		ret = dpseci_set_opr(dpseci, CMD_PRI_LOW, priv->token,
 				   qp_id, OPR_OPT_CREATE, &ocfg);
 		if (ret) {
 			DPAA2_SEC_ERR("Error setting opr: ret: %d", ret);
 			return ret;
 		}
-		qp->tx_vq.cb_eqresp_free = dpaa2_sec_free_eqresp_buf;
 	}
 
+	/* The FQ can become visible before the MC command returns. */
+	saved_ctx = *ctx;
+	ctx->cb = cb;
+	memcpy(&ctx->ev, event, sizeof(ctx->ev));
 	ret = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token,
 				  qp_id, &cfg);
 	if (ret) {
+		*ctx = saved_ctx;
+		if (enable_orp) {
+			memset(&ocfg, 0, sizeof(ocfg));
+			opr_ret = dpseci_set_opr(dpseci, CMD_PRI_LOW, priv->token,
+				qp_id, OPR_OPT_RETIRE, &ocfg);
+			if (opr_ret)
+				DPAA2_SEC_WARN("Failed(%d) to retire qp.%d", opr_ret, qp_id);
+		}
 		DPAA2_SEC_ERR("Error in dpseci_set_queue: ret: %d", ret);
 		return ret;
 	}
 
+	if (enable_orp)
+		qp->tx_vq.cb_eqresp_free = dpaa2_sec_free_eqresp_buf;
+	ctx->order_type = order_type;
 	ctx->event_owner = event_owner;
 	ctx->attached = true;
 
@@ -4367,7 +4371,9 @@ dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
 	struct dpaa2_sec_qp *qp;
 	struct dpaa2_event_ctx *ctx;
 	struct dpseci_rx_queue_cfg cfg;
-	int ret;
+	struct opr_cfg ocfg;
+	bool clear_hold_active, retire_opr;
+	int ret, enabled = 0;
 
 	if (event_ctx)
 		*event_ctx = NULL;
@@ -4387,10 +4393,33 @@ dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
 		DPAA2_SEC_ERR("Crypto event detach has no local MC portal");
 		return -ESTALE;
 	}
+	dpaa2_eventq_detach_plan(ctx->order_type, false, &clear_hold_active, &retire_opr);
+	if (retire_opr) {
+		ret = dpseci_is_enabled(dpseci, CMD_PRI_LOW, priv->token, &enabled);
+		if (ret) {
+			DPAA2_SEC_ERR("QP %d: failed to query DPSECI state: %d", qp_id, ret);
+			return ret;
+		}
+		if (!enabled) {
+			memset(&ocfg, 0, sizeof(ocfg));
+			ret = dpseci_set_opr(dpseci, CMD_PRI_LOW, priv->token, qp_id,
+				OPR_OPT_RETIRE, &ocfg);
+			if (ret) {
+				DPAA2_SEC_ERR("Error retiring opr: ret: %d", ret);
+				return ret;
+			}
+		} else {
+			DPAA2_SEC_WARN("QP %d: OPR retirement deferred to DPSECI reset", qp_id);
+		}
+	}
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST | DPSECI_QUEUE_OPT_USER_CTX;
 	cfg.dest_cfg.dest_type = DPSECI_DEST_NONE;
 	cfg.user_ctx = (uint64_t)&qp->rx_vq;
+	if (clear_hold_active) {
+		cfg.options |= DPSECI_QUEUE_OPT_ORDER_PRESERVATION;
+		cfg.order_preservation_en = 0;
+	}
 
 	ret = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token,
 				  qp_id, &cfg);
@@ -4398,6 +4427,8 @@ dpaa2_sec_eventq_detach(const struct rte_cryptodev *dev,
 		DPAA2_SEC_ERR("Error in dpseci_set_queue: ret: %d", ret);
 		return ret;
 	}
+	ctx->order_type = DPAA2_QUEUE_NONE_ORDER;
+	ctx->cb = NULL;
 	ctx->attached = false;
 	ctx->event_owner = NULL;
 	if (event_ctx)
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 54ac102172..970d86a8d8 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -124,6 +124,46 @@ test_atomic_seq_metadata(void)
 	return 0;
 }
 
+static int
+test_event_queue_order_plans(void)
+{
+	enum dpaa2_queue_order_type order_type;
+	bool hold_active, enable_orp, clear_hold_active, retire_opr;
+	uint32_t strict;
+	int ret;
+
+	ret = dpaa2_eventq_attach_plan(RTE_SCHED_TYPE_ATOMIC, true,
+		&hold_active, &enable_orp, &order_type);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Atomic attach plan failed");
+	RTE_TEST_ASSERT(hold_active && !enable_orp &&
+		order_type == DPAA2_QUEUE_HOLD_ACTIVE_ORDER, "Invalid atomic attach plan");
+	dpaa2_eventq_detach_plan(order_type, false, &clear_hold_active, &retire_opr);
+	RTE_TEST_ASSERT(clear_hold_active && !retire_opr, "Atomic detach does not clear hold");
+
+	ret = dpaa2_eventq_attach_plan(RTE_SCHED_TYPE_PARALLEL, true,
+		&hold_active, &enable_orp, &order_type);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Parallel attach plan failed");
+	RTE_TEST_ASSERT(!hold_active && !enable_orp && order_type == DPAA2_QUEUE_NONE_ORDER,
+		"Parallel attach retained the previous atomic plan");
+	dpaa2_eventq_detach_plan(order_type, true, &clear_hold_active, &retire_opr);
+	RTE_TEST_ASSERT(clear_hold_active && !retire_opr, "Cached hold-active was not cleared");
+
+	for (strict = 0; strict < 2; strict++) {
+		ret = dpaa2_eventq_attach_plan(RTE_SCHED_TYPE_ORDERED, strict,
+			&hold_active, &enable_orp, &order_type);
+		RTE_TEST_ASSERT_SUCCESS(ret, "Ordered attach plan failed");
+		RTE_TEST_ASSERT(!hold_active && enable_orp &&
+			order_type == (strict ? DPAA2_QUEUE_STRICT_ORP_ORDER :
+				DPAA2_QUEUE_LOOSE_ORP_ORDER), "Invalid ordered attach plan");
+		dpaa2_eventq_detach_plan(order_type, false, &clear_hold_active, &retire_opr);
+		RTE_TEST_ASSERT(!clear_hold_active && retire_opr, "Ordered detach does not retire OPR");
+	}
+	ret = dpaa2_eventq_attach_plan(UINT8_MAX, false,
+		&hold_active, &enable_orp, &order_type);
+	RTE_TEST_ASSERT_EQUAL(ret, -EINVAL, "Unsupported scheduling type accepted");
+	return 0;
+}
+
 static int
 test_event_priority_mapping(void)
 {
@@ -1994,6 +2034,8 @@ test_eventdev_dpaa2(void)
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dev_drain_failure_guards);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_atomic_seq_metadata);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_event_queue_order_plans);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_event_priority_mapping);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index b19a2399a2..3d8046742d 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3404,7 +3404,8 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 	struct dpni_queue cfg;
 	struct opr_cfg ocfg;
 	uint8_t options, priority;
-	bool hold_active;
+	enum dpaa2_queue_order_type order_type;
+	bool hold_active, enable_orp;
 	int ret, opr_ret;
 
 	if ((!event_owner && !standalone) || !eth_priv || rxq_id < 0 ||
@@ -3435,14 +3436,19 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 		DPAA2_PMD_ERR("Rx queue %d already has a destination", rxq_id);
 		return -EBUSY;
 	}
+	ret = dpaa2_eventq_attach_plan(queue_conf->ev.sched_type, !eth_priv->en_loose_ordered,
+		&hold_active, &enable_orp, &order_type);
+	if (ret) {
+		DPAA2_PMD_ERR("Rx queue %d: unsupported scheduling type %u",
+			rxq_id, queue_conf->ev.sched_type);
+		return ret;
+	}
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_PARALLEL)
 		cb = dpaa2_dev_process_parallel_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC)
 		cb = dpaa2_dev_process_atomic_event;
-	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED)
-		cb = dpaa2_dev_process_ordered_event;
 	else
-		return -EINVAL;
+		cb = dpaa2_dev_process_ordered_event;
 
 	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities, false);
 
@@ -3451,27 +3457,13 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 	cfg.destination.id = dpcon->dpcon_id;
 	cfg.destination.priority = priority;
 
-	hold_active = queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC;
 	if (cfg.destination.hold_active != hold_active)
 		options |= DPNI_QUEUE_OPT_HOLD_ACTIVE;
 	cfg.destination.hold_active = hold_active;
 
-	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
-		memset(&ocfg, 0, sizeof(ocfg));
-		/* Restoration window size = 256 frames */
-		ocfg.oprrws = 3;
-		/* Restoration window size = 512 frames for LX2 */
-		if (eth_priv->svr_family == SVR_LX2160A)
-			ocfg.oprrws = 4;
-		/* Auto advance NESN window enabled */
-		ocfg.oa = 1;
-		/* Late arrival window size disabled */
-		ocfg.olws = 0;
-		/* ORL resource exhaustion advance NESN disabled */
-		ocfg.oeane = 0;
-		/* Loose ordering enabled */
-		ocfg.oloe = eth_priv->en_loose_ordered ? 1 : 0;
-
+	if (enable_orp) {
+		dpaa2_orp_config_helper(&ocfg, order_type == DPAA2_QUEUE_STRICT_ORP_ORDER,
+			eth_priv->svr_family);
 		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
 				dpaa2_ethq->tc_index, flow_id, OPR_OPT_CREATE, &ocfg, 0);
 		if (ret) {
@@ -3491,7 +3483,7 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 			     dpaa2_ethq->tc_index, flow_id, options, &cfg);
 	if (ret) {
 		*ctx = saved_ctx;
-		if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
+		if (enable_orp) {
 			memset(&ocfg, 0, sizeof(ocfg));
 			opr_ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
 				dpaa2_ethq->tc_index, flow_id, OPR_OPT_RETIRE, &ocfg, 0);
@@ -3504,6 +3496,7 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 	}
 
 	eth_priv->rx_queue_cfg[rxq_id] = cfg;
+	ctx->order_type = order_type;
 	ctx->event_owner = event_owner;
 	ctx->attached = true;
 	eth_priv->evq_attach_num++;
@@ -3544,6 +3537,7 @@ dpaa2_eth_eventq_detach_common(const struct rte_eth_dev *dev,
 	struct dpni_queue cfg;
 	struct opr_cfg ocfg;
 	uint8_t options;
+	bool clear_hold_active, retire_opr;
 	int ret;
 
 	if (event_ctx)
@@ -3572,7 +3566,9 @@ dpaa2_eth_eventq_detach_common(const struct rte_eth_dev *dev,
 	}
 	flow_id = dpaa2_ethq->flow_id;
 	cfg = eth_priv->rx_queue_cfg[rxq_id];
-	if (ctx->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
+	dpaa2_eventq_detach_plan(ctx->order_type, cfg.destination.hold_active,
+		&clear_hold_active, &retire_opr);
+	if (retire_opr) {
 		memset(&ocfg, 0, sizeof(ocfg));
 		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
 			dpaa2_ethq->tc_index, flow_id, OPR_OPT_RETIRE, &ocfg, 0);
@@ -3585,7 +3581,7 @@ dpaa2_eth_eventq_detach_common(const struct rte_eth_dev *dev,
 	cfg.destination.type = DPNI_DEST_NONE;
 	cfg.destination.id = 0;
 	cfg.destination.priority = 0;
-	if (ctx->ev.sched_type == RTE_SCHED_TYPE_ATOMIC || cfg.destination.hold_active) {
+	if (clear_hold_active) {
 		options |= DPNI_QUEUE_OPT_HOLD_ACTIVE;
 		cfg.destination.hold_active = false;
 	}
@@ -3605,6 +3601,7 @@ dpaa2_eth_eventq_detach_common(const struct rte_eth_dev *dev,
 		eth_priv->rx_queue_cfg[rxq_id] = cfg;
 		ctx->cb = NULL;
 	}
+	ctx->order_type = DPAA2_QUEUE_NONE_ORDER;
 	ctx->attached = false;
 	ctx->event_owner = NULL;
 	eth_priv->evq_attach_num--;
-- 
2.43.0


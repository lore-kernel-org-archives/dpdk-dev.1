Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0057606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=apCNRmwA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 546BD42EDE;
	Thu, 10 Dec 2026 13:30:33 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 2F4B142DCA
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 06EA2600049A;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVWbUncqNSfg; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 7692160000B3;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 7692160000B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905803;
 bh=FJQbEMTCBnhkLcw63qnyMQuMQHj+D3xnq6ORj99zE+g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=apCNRmwA/tlFPKL81YoLtZUDF5IbuY+i+mYrjof6MuPGmd9mMktdmlsyW479loF9d
 Prbd6X+azjfcpXKlKDYKg+bIYgrTqzXZMvGQppeSMDUg87YOnL3yaEzmEXW70y+fOf
 8BQ/wmvzidWincl7l3ghJxrbmPGKNhxUlzvzDV54pDUXnkQ1rVqSB3TJLrN4vdiA+W
 EWKRuNQkhT4yRgkCwR2A/NuYl8DaCKHzK4C7/WBs/M0kM2q1Ik/FH4ANWFesOUk8uM
 YX7krr3PRv+9RtwiLj3a/Z20fCIt+eUIPHvJ4NrzO5MrQGmIbJenx7vVRxYagKY+bi
 Z0NX7S2eRTtFw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id F28C118000B6;
 Thu, 10 Dec 2026 20:30:02 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 44/60] net/dpaa2: cache per-Rx-queue DPNI configuration
Date: Thu, 10 Dec 2026 17:59:25 +0530
Message-ID: <20261210122942.1609436-45-prashant.gupta_3@nxp.com>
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

Cache the DPNI queue configuration for each Rx queue and initialize it
from hardware to preserve destination and FLC settings across release
and setup.

Apply configuration changes through a local copy and update the cache
only after a successful MC command. Publish event callbacks only after
attach succeeds.

Drive event attach/detach state from current queue scheduling mode:
explicitly update hold-active when transitioning to or from ATOMIC,
retire OPR on ORDERED detach, and roll back OPR if ORDERED attach
fails after OPR creation.

Preserve committed queue state and resources on configuration failures,
and free cached configurations on successful release or close.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_ethdev.c | 135 +++++++++++++++++++++++--------
 drivers/net/dpaa2/dpaa2_ethdev.h |   2 +
 2 files changed, 105 insertions(+), 32 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 45fb271599..d18d5da462 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -714,6 +714,7 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 						RTE_MAX_LCORE);
 			dpaa2_queue_storage_free(dpaa2_q,
 				RTE_MAX_LCORE);
+			priv->rx_queue_cfg_valid[i] = false;
 			priv->rx_vq[i] = NULL;
 		}
 		/* cleanup tx queue cscn */
@@ -968,6 +969,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	bool dpcon_allocated = false;
 	struct dpaa2_queue *dpaa2_q, *other_q;
 	struct dpni_queue cfg;
+	struct dpni_queue_id qid;
 	uint8_t options = 0;
 	uint8_t flow_id;
 	uint16_t queue_id;
@@ -1028,7 +1030,8 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		if (!dpaa2_q->napi_dpcon) {
 			DPAA2_PMD_ERR("rxq %d: no DPCON for rx-queue interrupts",
 				      rx_queue_id);
-			return -ENODEV;
+			ret = -ENODEV;
+			goto err_free_dpcon;
 		}
 		dpcon_allocated = true;
 		/* the DPCON must be enabled to generate CDAN notifications */
@@ -1042,7 +1045,6 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 
 	/*Get the flow id from given VQ id*/
 	flow_id = dpaa2_q->flow_id;
-	memset(&cfg, 0, sizeof(struct dpni_queue));
 
 	options = options | DPNI_QUEUE_OPT_USER_CTX;
 	cfg.user_context = (size_t)(dpaa2_q);
@@ -1056,21 +1058,18 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		cfg.destination.id = dpaa2_q->napi_dpcon->dpcon_id;
 	}
 
-	/* check if a private cgr available. */
-	for (i = 0; i < priv->max_cgs; i++) {
-		if (!priv->cgid_in_use[i]) {
-			priv->cgid_in_use[i] = 1;
-			break;
+	if (cfg.cgid == DPAA2_INVALID_CGID) {
+		/* check if a private cgr available. */
+		for (i = 0; i < priv->max_cgs; i++) {
+			if (!priv->cgid_in_use[i]) {
+				cfg.cgid = i;
+				break;
+			}
 		}
 	}
 
-	if (i < priv->max_cgs) {
+	if (cfg.cgid != DPAA2_INVALID_CGID)
 		options |= DPNI_QUEUE_OPT_SET_CGID;
-		cfg.cgid = i;
-		dpaa2_q->cgid = cfg.cgid;
-	} else {
-		dpaa2_q->cgid = DPAA2_INVALID_CGID;
-	}
 
 	/*if ls2088 or rev2 device, enable the stashing */
 
@@ -1098,6 +1097,13 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		DPAA2_PMD_ERR("Error in setting the rx flow: = %d", ret);
 		goto err_free_dpcon;
 	}
+	priv->rx_queue_cfg[rx_queue_id] = cfg;
+	priv->rx_queue_cfg_valid[rx_queue_id] = true;
+	dpaa2_q->cgid = cfg.cgid;
+	if (cfg.cgid != DPAA2_INVALID_CGID)
+		priv->cgid_in_use[cfg.cgid] = 1;
+	/* The committed queue now owns this destination, even if taildrop fails. */
+	dpcon_allocated = false;
 
 	dpaa2_q->nb_desc = nb_rx_desc;
 
@@ -1160,6 +1166,19 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 			goto err_free_dpcon;
 		}
 	}
+	if (!priv->rx_queue_cfg_valid[rx_queue_id]) {
+		/* Release leaves destination and FLC programmed in hardware. */
+		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
+				dpaa2_q->tc_index, dpaa2_q->flow_id, &cfg, &qid);
+		if (ret) {
+			DPAA2_PMD_ERR("rxq %u: failed to read configuration: %d",
+				rx_queue_id, ret);
+			goto err_free_dpcon;
+		}
+		cfg.cgid = DPAA2_INVALID_CGID;
+	} else {
+		cfg = priv->rx_queue_cfg[rx_queue_id];
+	}
 
 	dpaa2_q->mb_pool = mb_pool;
 	dpaa2_q->bp_array = rte_dpaa2_bpid_info;
@@ -1337,14 +1356,16 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 	int ret;
 	struct dpni_queue cfg;
 
-	memset(&cfg, 0, sizeof(struct dpni_queue));
 	PMD_INIT_FUNC_TRACE();
 
 	if (dpaa2_q->event_ctx.attached) {
 		DPAA2_PMD_ERR("Detach Rx queue %u before release", rx_queue_id);
 		return;
 	}
-	total_nb_rx_desc -= dpaa2_q->nb_desc;
+	if (priv->rx_queue_cfg_valid[rx_queue_id])
+		cfg = priv->rx_queue_cfg[rx_queue_id];
+	else
+		memset(&cfg, 0, sizeof(cfg));
 
 	if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
 		options = DPNI_QUEUE_OPT_CLEAR_CGID;
@@ -1354,12 +1375,16 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 				     DPNI_QUEUE_RX,
 				     dpaa2_q->tc_index, dpaa2_q->flow_id,
 				     options, &cfg);
-		if (ret)
+		if (ret) {
 			DPAA2_PMD_ERR("Unable to clear CGR from q=%u err=%d",
 					dpaa2_q->fqid, ret);
+			return;
+		}
 		priv->cgid_in_use[dpaa2_q->cgid] = 0;
 		dpaa2_q->cgid = DPAA2_INVALID_CGID;
 	}
+	total_nb_rx_desc -= dpaa2_q->nb_desc;
+	priv->rx_queue_cfg_valid[rx_queue_id] = false;
 
 	/* keep the DPCON on the FQ across a reconfigure; freed at dev_close */
 	if (dpaa2_q->napi_dpcon)
@@ -2974,11 +2999,14 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
 	struct dpaa2_queue *dpaa2_ethq;
-	struct dpaa2_event_ctx *ctx;
+	struct dpaa2_event_ctx saved_ctx, *ctx;
+	dpaa2_eventq_cb *cb;
 	uint8_t flow_id;
 	struct dpni_queue cfg;
+	struct opr_cfg ocfg;
 	uint8_t options, priority;
-	int ret;
+	bool hold_active;
+	int ret, opr_ret;
 
 	if (!event_owner || !eth_priv || eth_rx_queue_id < 0 ||
 		eth_rx_queue_id >= eth_priv->nb_rx_queues ||
@@ -2999,32 +3027,39 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		DPAA2_PMD_ERR("Rx event attach has no local MC portal or destination");
 		return -ESTALE;
 	}
+	if (!eth_priv->rx_queue_cfg_valid[eth_rx_queue_id]) {
+		DPAA2_PMD_ERR("%s: rxq %d has no cached configuration",
+			dev->data->name, eth_rx_queue_id);
+		return -EINVAL;
+	}
+	cfg = eth_priv->rx_queue_cfg[eth_rx_queue_id];
+	if (cfg.destination.type != DPNI_DEST_NONE) {
+		DPAA2_PMD_ERR("Rx queue %d already has a destination", eth_rx_queue_id);
+		return -EBUSY;
+	}
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_PARALLEL)
-		ctx->cb = dpaa2_dev_process_parallel_event;
+		cb = dpaa2_dev_process_parallel_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC)
-		ctx->cb = dpaa2_dev_process_atomic_event;
+		cb = dpaa2_dev_process_atomic_event;
 	else if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED)
-		ctx->cb = dpaa2_dev_process_ordered_event;
+		cb = dpaa2_dev_process_ordered_event;
 	else
 		return -EINVAL;
 
 	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities);
 
-	memcpy(&ctx->ev, &queue_conf->ev, sizeof(ctx->ev));
-	memset(&cfg, 0, sizeof(struct dpni_queue));
 	options = DPNI_QUEUE_OPT_DEST;
 	cfg.destination.type = DPNI_DEST_DPCON;
 	cfg.destination.id = dpcon->dpcon_id;
 	cfg.destination.priority = priority;
 
-	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC) {
+	hold_active = queue_conf->ev.sched_type == RTE_SCHED_TYPE_ATOMIC;
+	if (cfg.destination.hold_active != hold_active)
 		options |= DPNI_QUEUE_OPT_HOLD_ACTIVE;
-		cfg.destination.hold_active = 1;
-	}
+	cfg.destination.hold_active = hold_active;
 
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
-		struct opr_cfg ocfg;
-
+		memset(&ocfg, 0, sizeof(ocfg));
 		/* Restoration window size = 256 frames */
 		ocfg.oprrws = 3;
 		/* Restoration window size = 512 frames for LX2 */
@@ -3040,8 +3075,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		ocfg.oloe = eth_priv->en_loose_ordered ? 1 : 0;
 
 		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
-				   dpaa2_ethq->tc_index, flow_id,
-				   OPR_OPT_CREATE, &ocfg, 0);
+				dpaa2_ethq->tc_index, flow_id, OPR_OPT_CREATE, &ocfg, 0);
 		if (ret) {
 			DPAA2_PMD_ERR("Error setting opr: ret: %d", ret);
 			return ret;
@@ -3051,13 +3085,27 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	options |= DPNI_QUEUE_OPT_USER_CTX;
 	cfg.user_context = (uint64_t)ctx;
 
+	/* The MC command can expose this context before it returns. */
+	saved_ctx = *ctx;
+	ctx->cb = cb;
+	memcpy(&ctx->ev, &queue_conf->ev, sizeof(ctx->ev));
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, eth_priv->token, DPNI_QUEUE_RX,
 			     dpaa2_ethq->tc_index, flow_id, options, &cfg);
 	if (ret) {
+		*ctx = saved_ctx;
+		if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
+			memset(&ocfg, 0, sizeof(ocfg));
+			opr_ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
+				dpaa2_ethq->tc_index, flow_id, OPR_OPT_RETIRE, &ocfg, 0);
+			if (opr_ret)
+				DPAA2_PMD_WARN("Error retiring opr after queue config failure: %d",
+					opr_ret);
+		}
 		DPAA2_PMD_ERR("Error in dpni_set_queue: ret: %d", ret);
 		return ret;
 	}
 
+	eth_priv->rx_queue_cfg[eth_rx_queue_id] = cfg;
 	ctx->event_owner = event_owner;
 	ctx->attached = true;
 	eth_priv->evq_attach_num++;
@@ -3076,6 +3124,7 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 	struct dpaa2_event_ctx *ctx;
 	uint8_t flow_id;
 	struct dpni_queue cfg;
+	struct opr_cfg ocfg;
 	uint8_t options;
 	int ret;
 
@@ -3099,17 +3148,39 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 		DPAA2_PMD_ERR("Rx event detach has stale MC state or binding accounting");
 		return -ESTALE;
 	}
+	if (!eth_priv->rx_queue_cfg_valid[eth_rx_queue_id]) {
+		DPAA2_PMD_ERR("Attached Rx queue has no cached configuration");
+		return -EINVAL;
+	}
 	flow_id = dpaa2_ethq->flow_id;
-	memset(&cfg, 0, sizeof(struct dpni_queue));
+	cfg = eth_priv->rx_queue_cfg[eth_rx_queue_id];
+	if (ctx->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
+		memset(&ocfg, 0, sizeof(ocfg));
+		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
+			dpaa2_ethq->tc_index, flow_id, OPR_OPT_RETIRE, &ocfg, 0);
+		if (ret) {
+			DPAA2_PMD_ERR("Error retiring opr: ret: %d", ret);
+			return ret;
+		}
+	}
 	options = DPNI_QUEUE_OPT_DEST | DPNI_QUEUE_OPT_USER_CTX;
 	cfg.destination.type = DPNI_DEST_NONE;
+	cfg.destination.id = 0;
+	cfg.destination.priority = 0;
+	if (ctx->ev.sched_type == RTE_SCHED_TYPE_ATOMIC || cfg.destination.hold_active) {
+		options |= DPNI_QUEUE_OPT_HOLD_ACTIVE;
+		cfg.destination.hold_active = false;
+	}
 	cfg.user_context = (uint64_t)dpaa2_ethq;
 
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, eth_priv->token, DPNI_QUEUE_RX,
 			dpaa2_ethq->tc_index, flow_id, options, &cfg);
 	if (ret) {
-		DPAA2_PMD_WARN("Failed(%d) to reset rxq.%d; continue detach",
+		DPAA2_PMD_WARN("Failed(%d) to reset rxq.%d; software detach only",
 			ret, eth_rx_queue_id);
+	} else {
+		eth_priv->rx_queue_cfg[eth_rx_queue_id] = cfg;
+		ctx->cb = NULL;
 	}
 	ctx->attached = false;
 	ctx->event_owner = NULL;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 4e9f9e6d13..bea67ecca4 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -422,6 +422,8 @@ struct dpaa2_dev_priv {
 	uint32_t options;
 	struct dpaa2_queue *q_base;
 	void *rx_vq[MAX_RX_QUEUES];
+	struct dpni_queue rx_queue_cfg[MAX_RX_QUEUES]; /* Last successful DPNI Rx configuration. */
+	bool rx_queue_cfg_valid[MAX_RX_QUEUES];
 	void *tx_vq[MAX_TX_QUEUES];
 	struct rte_mempool *tx_sg_pool;
 	bool tx_sg_pool_owned; /**< False when borrowing an application Rx pool */
-- 
2.43.0


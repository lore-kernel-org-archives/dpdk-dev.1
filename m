Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FFB606A327
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=fjclMqNB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CBC0042F0F;
	Thu, 10 Dec 2026 13:30:39 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 7A88442DCD
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:10 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 4F12260000B2;
 Thu, 10 Dec 2026 13:30:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c2U8zkCkeFOc; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id CC4FE6000482;
 Thu, 10 Dec 2026 13:30:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com CC4FE6000482
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905807;
 bh=W+K0pMWzRqygtUIglrF54LOWA+7cthUC2c17SqYeaU8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=fjclMqNBftyrpo3Qw2RAgZrkSSgs/xSk3njePsnGVQynKlEFdi6tmGLhkY0QV7rb1
 4Gx8W5ddiF+AEV28R6AA49erkIRAqtSGYfa2ERvap9YCp88kK5Oox5zhXdFYZwLPDK
 Xd8BFy2t6C3nLgco8BaHf/GphuaQNPxwqRIfhaDloiE490eC60gQKZ25c/HwWmWKaY
 hPTe5AA5/UXhV85pamo5qQVLWCGWcYNk1YHbRfLSS4SAxyzy4lX06hnWRxSJOXxPrP
 EOkCcq8f80NcKNRiKR+F/38VZPuOyRxDGMtoNydOCMPjbjZ3dVD7UpyIMEaZwsnLHb
 px3ULyQWx4lOA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 559EC1800229;
 Thu, 10 Dec 2026 20:30:06 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 53/60] drivers: consolidate DPAA2 Rx dequeue paths
Date: Thu, 10 Dec 2026 17:59:34 +0530
Message-ID: <20261210122942.1609436-54-prashant.gupta_3@nxp.com>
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

Share QBMan pull descriptor setup and active dequeue storage
initialization between the net PMD and Rx scheduler.

Separate dequeue handling from frame processing through callbacks.
Reuse the synchronous path for error queues and the prefetch path
for loopback, while selecting parser prefetch and optional Rx
processing once per burst.

Move Tx confirmation timestamp handling and buffer release into a
dedicated callback. Read timestamps before returning buffers to
hardware, and retain full-burst draining and confirmation accounting.

Copy loopback descriptors before rearming the next pull and retry
unsuccessful enqueues without advancing the sent count.

Track active dequeue state in the owning DPIO instead of a shared
global list, so active DQ ownership stays portal-local across net,
event and dma users.

Introduce a fast-path inline wait/clear helper for active DQ
completion and keep a shared wait helper for control/NAPI paths.
This removes repeated wait/clear sequences while preserving the
hot-path behavior.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c |   3 -
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |  40 +-
 drivers/dma/dpaa2/dpaa2_qdma.c           |  26 +-
 drivers/event/dpaa2/dpaa2_scheduler.c    |  49 +-
 drivers/net/dpaa2/dpaa2_ethdev.c         |  54 +-
 drivers/net/dpaa2/dpaa2_ethdev.h         |  39 +-
 drivers/net/dpaa2/dpaa2_rxtx.c           | 982 ++++++++++-------------
 7 files changed, 495 insertions(+), 698 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 6eda22cd28..c7e7b427ee 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -64,9 +64,6 @@ struct dpaa2_io_portal_t dpaa2_io_portal[RTE_MAX_LCORE];
 RTE_EXPORT_INTERNAL_SYMBOL(per_lcore__dpaa2_io)
 RTE_DEFINE_PER_LCORE(struct dpaa2_io_portal_t, _dpaa2_io);
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_global_active_dqs_list)
-struct swp_active_dqs rte_global_active_dqs_list[NUM_MAX_SWP];
-
 TAILQ_HEAD(dpio_dev_list, dpaa2_dpio_dev);
 static struct dpio_dev_list dpio_dev_list
 	= TAILQ_HEAD_INITIALIZER(dpio_dev_list); /*!< DPIO device list */
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index dbd867dd10..a9c5ec6454 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -125,6 +125,7 @@ struct dpaa2_dpio_dev {
 	struct fsl_mc_io *dpio; /** handle to DPIO portal object */
 	uint16_t token;
 	struct qbman_swp *sw_portal; /** SW portal object */
+	struct qbman_result *active_dqs; /**< Active volatile dequeue storage */
 	uint8_t max_pull_size; /**< Maximum frames per volatile dequeue command */
 	uint8_t max_eqcr_size; /**< Maximum enqueue batch size */
 	const struct qbman_result *dqrr[4];
@@ -256,7 +257,7 @@ struct queue_storage_info_t {
 	struct qbman_result *dq_storage[NUM_DQS_PER_QUEUE];
 	uint64_t iova_dq_storage[NUM_DQS_PER_QUEUE];
 	struct qbman_result *active_dqs;
-	uint8_t active_dpio_id;
+	struct dpaa2_dpio_dev *active_dpio;
 	uint8_t toggle;
 	uint8_t last_num_pkts;
 };
@@ -348,11 +349,6 @@ struct __rte_cache_aligned dpaa2_queue {
 	uint8_t napi_armed;			/*!< this queue requests DQRI wakeups */
 };
 
-struct swp_active_dqs {
-	struct qbman_result *global_active_dqs;
-	uint64_t reserved[7];
-};
-
 #define dpaa2_queue_storage_alloc(q, num) \
 ({ \
 	int ret = 0, i; \
@@ -387,10 +383,6 @@ struct swp_active_dqs {
 	} \
 })
 
-#define NUM_MAX_SWP 64
-
-extern struct swp_active_dqs rte_global_active_dqs_list[NUM_MAX_SWP];
-
 /**
  * A structure describing a DPAA2 container.
  */
@@ -645,24 +637,25 @@ dpaa2_mem_va_to_iova_check(void *va, uint64_t size)
 #define DPAA2_IOVA_TO_VADDR_AND_CHECK(_iova, size) \
 	rte_fslmc_cold_mem_iova_to_vaddr(_iova, size)
 
-static inline
-int check_swp_active_dqs(uint16_t dpio_index)
+static __rte_always_inline
+bool check_swp_active_dqs(struct dpaa2_dpio_dev *dpio)
 {
-	if (rte_global_active_dqs_list[dpio_index].global_active_dqs != NULL)
-		return 1;
-	return 0;
+	if (dpio && dpio->active_dqs)
+		return true;
+	return false;
 }
 
-static inline
-void clear_swp_active_dqs(uint16_t dpio_index)
+static __rte_always_inline
+void clear_swp_active_dqs(struct dpaa2_dpio_dev *dpio)
 {
-	rte_global_active_dqs_list[dpio_index].global_active_dqs = NULL;
+	if (dpio)
+		dpio->active_dqs = NULL;
 }
 
-static inline
-struct qbman_result *get_swp_active_dqs(uint16_t dpio_index)
+static __rte_always_inline
+struct qbman_result *get_swp_active_dqs(struct dpaa2_dpio_dev *dpio)
 {
-	return rte_global_active_dqs_list[dpio_index].global_active_dqs;
+	return dpio ? dpio->active_dqs : NULL;
 }
 
 /* 00 00 00 - last 6 bit represent data, annotation,
@@ -709,9 +702,10 @@ dpaa2_flc_stashing_clear_all(uint64_t *flc)
 }
 
 static inline
-void set_swp_active_dqs(uint16_t dpio_index, struct qbman_result *dqs)
+void set_swp_active_dqs(struct dpaa2_dpio_dev *dpio, struct qbman_result *dqs)
 {
-	rte_global_active_dqs_list[dpio_index].global_active_dqs = dqs;
+	if (dpio)
+		dpio->active_dqs = dqs;
 }
 
 __rte_internal
diff --git a/drivers/dma/dpaa2/dpaa2_qdma.c b/drivers/dma/dpaa2/dpaa2_qdma.c
index f979b588ef..f1fbf8a132 100644
--- a/drivers/dma/dpaa2/dpaa2_qdma.c
+++ b/drivers/dma/dpaa2/dpaa2_qdma.c
@@ -1008,12 +1008,11 @@ dpaa2_qdma_dequeue(void *dev_private,
 		qbman_pull_desc_set_fq(&pulldesc, fqid);
 		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 			DPAA2_VADDR_TO_IOVA(dq_storage), 1);
-		if (check_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index)) {
+		if (check_swp_active_dqs(DPAA2_PER_LCORE_DPIO)) {
 			while (!qbman_check_command_complete(
-			       get_swp_active_dqs(
-			       DPAA2_PER_LCORE_DPIO->index)))
+			       get_swp_active_dqs(DPAA2_PER_LCORE_DPIO)))
 				;
-			clear_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index);
+			clear_swp_active_dqs(DPAA2_PER_LCORE_DPIO);
 		}
 		while (1) {
 			if (qbman_swp_pull(swp, &pulldesc)) {
@@ -1024,9 +1023,8 @@ dpaa2_qdma_dequeue(void *dev_private,
 			break;
 		}
 		q_storage->active_dqs = dq_storage;
-		q_storage->active_dpio_id = DPAA2_PER_LCORE_DPIO->index;
-		set_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index,
-			dq_storage);
+		q_storage->active_dpio = DPAA2_PER_LCORE_DPIO;
+		set_swp_active_dqs(DPAA2_PER_LCORE_DPIO, dq_storage);
 	}
 
 	dq_storage = q_storage->active_dqs;
@@ -1050,8 +1048,8 @@ dpaa2_qdma_dequeue(void *dev_private,
 	 */
 	while (!qbman_check_command_complete(dq_storage))
 		;
-	if (dq_storage == get_swp_active_dqs(q_storage->active_dpio_id))
-		clear_swp_active_dqs(q_storage->active_dpio_id);
+	if (dq_storage == get_swp_active_dqs(q_storage->active_dpio))
+		clear_swp_active_dqs(q_storage->active_dpio);
 
 	pending = 1;
 
@@ -1080,11 +1078,11 @@ dpaa2_qdma_dequeue(void *dev_private,
 		dq_storage++;
 	} while (pending);
 
-	if (check_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index)) {
+	if (check_swp_active_dqs(DPAA2_PER_LCORE_DPIO)) {
 		while (!qbman_check_command_complete(
-		       get_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index)))
+		       get_swp_active_dqs(DPAA2_PER_LCORE_DPIO)))
 			;
-		clear_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index);
+		clear_swp_active_dqs(DPAA2_PER_LCORE_DPIO);
 	}
 	/* issue a volatile dequeue command for next pull */
 	while (1) {
@@ -1096,8 +1094,8 @@ dpaa2_qdma_dequeue(void *dev_private,
 	}
 
 	q_storage->active_dqs = dq_storage1;
-	q_storage->active_dpio_id = DPAA2_PER_LCORE_DPIO->index;
-	set_swp_active_dqs(DPAA2_PER_LCORE_DPIO->index, dq_storage1);
+	q_storage->active_dpio = DPAA2_PER_LCORE_DPIO;
+	set_swp_active_dqs(DPAA2_PER_LCORE_DPIO, dq_storage1);
 
 	if (fle_elem_nb > 0) {
 		rte_mempool_put_bulk(qdma_vq->fle_pool,
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
index 39d6405ade..904c79522e 100644
--- a/drivers/event/dpaa2/dpaa2_scheduler.c
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -55,30 +55,8 @@ static void
 dpaa2_scheduler_pull(struct dpaa2_sch_dev *sch_dev,
 	struct queue_storage_info_t *storage, uint16_t count)
 {
-	struct dpaa2_dpio_dev *dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
-	struct qbman_swp *swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-	struct qbman_pull_desc desc;
-	struct qbman_result *active;
-
-	if (check_swp_active_dqs(dpio->index)) {
-		active = get_swp_active_dqs(dpio->index);
-		while (!qbman_check_command_complete(active))
-			rte_pause();
-		clear_swp_active_dqs(dpio->index);
-	}
-	storage->toggle ^= 1;
-	active = storage->dq_storage[storage->toggle];
-	qbman_pull_desc_clear(&desc);
-	qbman_pull_desc_set_numframes(&desc, count);
-	qbman_pull_desc_set_channel(&desc, sch_dev->dpcon_dev->qbman_ch_id,
-		qbman_pull_type_prio);
-	qbman_pull_desc_set_storage(&desc, active,
-		storage->iova_dq_storage[storage->toggle], 1);
-	while (qbman_swp_pull(swp, &desc))
-		rte_pause();
-	storage->active_dqs = active;
-	storage->active_dpio_id = dpio->index;
-	set_swp_active_dqs(dpio->index, active);
+	dpaa2_dev_rx_active_dq_storage(storage, DPAA2_PER_LCORE_ETHRX_DPIO,
+		sch_dev->dpcon_dev->qbman_ch_id, count, true, qbman_pull_type_prio);
 }
 
 static __rte_always_inline uint16_t
@@ -114,8 +92,8 @@ dpaa2_scheduler_consume(struct dpaa2_sch_dev *sch_dev, unsigned int lcore,
 	if (!sch_dev->next_result[lcore]) {
 		while (!qbman_check_command_complete(result))
 			rte_pause();
-		if (get_swp_active_dqs(storage->active_dpio_id) == result)
-			clear_swp_active_dqs(storage->active_dpio_id);
+		if (get_swp_active_dqs(storage->active_dpio) == result)
+			clear_swp_active_dqs(storage->active_dpio);
 	}
 	result += sch_dev->next_result[lcore];
 	do {
@@ -165,20 +143,17 @@ dpaa2_scheduler_drain_pull(struct dpaa2_sch_dev *sch_dev,
 	uint32_t retry;
 	int ret;
 
-	if (check_swp_active_dqs(dpio->index)) {
-		active = get_swp_active_dqs(dpio->index);
+	if (check_swp_active_dqs(dpio)) {
+		active = get_swp_active_dqs(dpio);
 		while (!qbman_check_command_complete(active))
 			rte_pause();
-		clear_swp_active_dqs(dpio->index);
+		clear_swp_active_dqs(dpio);
 	}
 	storage->toggle ^= 1;
 	active = storage->dq_storage[storage->toggle];
-	qbman_pull_desc_clear(&desc);
-	qbman_pull_desc_set_numframes(&desc, dpio->max_pull_size);
-	qbman_pull_desc_set_channel(&desc, sch_dev->dpcon_dev->qbman_ch_id,
-		qbman_pull_type_active);
-	qbman_pull_desc_set_storage(&desc, active,
-		storage->iova_dq_storage[storage->toggle], 1);
+	dpaa2_dev_qbman_pull(&desc, sch_dev->dpcon_dev->qbman_ch_id,
+		dpio->max_pull_size, active, storage->iova_dq_storage[storage->toggle],
+		true, qbman_pull_type_active);
 	for (retry = 0; retry < DPAA2_SCH_DRAIN_PULL_RETRIES; retry++) {
 		ret = qbman_swp_pull(dpio->sw_portal, &desc);
 		if (ret != -EBUSY)
@@ -191,8 +166,8 @@ dpaa2_scheduler_drain_pull(struct dpaa2_sch_dev *sch_dev,
 			ret, dpio->hw_id);
 	}
 	storage->active_dqs = active;
-	storage->active_dpio_id = dpio->index;
-	set_swp_active_dqs(dpio->index, active);
+	storage->active_dpio = dpio;
+	set_swp_active_dqs(dpio, active);
 
 	return 0;
 }
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index b9eec185b2..5ddf17f231 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -682,11 +682,9 @@ dpaa2_clear_queue_active_dps(struct dpaa2_queue *q, int num_lcores)
 			continue;
 
 		if (qs->active_dqs) {
-			while (!qbman_check_command_complete(qs->active_dqs))
-				continue; /* wait */
-
-			clear_swp_active_dqs(qs->active_dpio_id);
+			(void)dpaa2_dev_rx_wait_active_dq(qs, NULL, NULL, true);
 			qs->active_dqs = NULL;
+			qs->active_dpio = NULL;
 		}
 	}
 }
@@ -1829,9 +1827,9 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	struct rte_dpaa2_device *dpaa2_dev;
 	struct rte_eth_dev_data *data = dev->data;
 	struct dpaa2_dev_priv *priv = data->dev_private;
-	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
+	struct fsl_mc_io *dpni = dev->process_private;
 	struct dpni_queue cfg;
-	struct dpni_error_cfg	err_cfg;
+	struct dpni_error_cfg err_cfg;
 	struct dpni_queue_id qid;
 	struct dpaa2_queue *dpaa2_q;
 	int ret, i, disable_ret;
@@ -1851,26 +1849,6 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	if (ret)
 		return ret;
 
-	/* napi: FQs are scheduled to their DPCON at rx_queue_setup, not here; just
-	 * select the channel burst (the worker subscribes its portal later)
-	 */
-	if (dev->data->dev_conf.intr_conf.rxq) {
-		for (i = 0; i < data->nb_rx_queues; i++) {
-			dpaa2_q = data->rx_queues[i];
-			/* the channel burst below derefs napi_dpcon, so every
-			 * rx queue must own a channel
-			 */
-			if (!dpaa2_q->napi_dpcon) {
-				DPAA2_PMD_ERR("napi: rxq %d has no DPCON channel", i);
-				return -ENODEV;
-			}
-		}
-		if (priv->flags & DPAA2_NO_PREFETCH_RX)
-			dev->rx_pkt_burst = dpaa2_dev_rx_channel;
-		else
-			dev->rx_pkt_burst = dpaa2_dev_prefetch_rx_channel;
-	}
-
 	if (data->nb_rx_queues) {
 		ret = dpaa2_dev_disable(dev);
 		if (ret)
@@ -1882,8 +1860,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 
 	ret = dpni_enable(dpni, CMD_PRI_LOW, priv->token);
 	if (ret) {
-		DPAA2_PMD_ERR("Failure in enabling dpni %d device: err=%d",
-			      priv->hw_id, ret);
+		DPAA2_PMD_ERR("Failure(%d) in enabling dpni.%d", ret, priv->hw_id);
 		return ret;
 	}
 
@@ -1896,8 +1873,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 				DPNI_QUEUE_RX, dpaa2_q->tc_index,
 				dpaa2_q->flow_id, &cfg, &qid);
 		if (ret) {
-			DPAA2_PMD_ERR("Error in getting flow information: "
-				      "err=%d", ret);
+			DPAA2_PMD_ERR("Error in getting flow information: err=%d", ret);
 			goto disable;
 		}
 		dpaa2_q->fqid = qid.fqid;
@@ -1905,10 +1881,9 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 
 	if (priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG) {
 		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
-				     DPNI_QUEUE_RX_ERR, 0, 0, &cfg, &qid);
+				DPNI_QUEUE_RX_ERR, 0, 0, &cfg, &qid);
 		if (ret) {
-			DPAA2_PMD_ERR("Error getting rx err flow information: err=%d",
-						ret);
+			DPAA2_PMD_ERR("Error getting rx err flow information: err=%d", ret);
 			goto disable;
 		}
 		dpaa2_q = priv->rx_err_vq;
@@ -1931,8 +1906,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	}
 	err_cfg.set_frame_annotation = true;
 
-	ret = dpni_set_errors_behavior(dpni, CMD_PRI_LOW,
-				       priv->token, &err_cfg);
+	ret = dpni_set_errors_behavior(dpni, CMD_PRI_LOW, priv->token, &err_cfg);
 	if (ret) {
 		DPAA2_PMD_ERR("Error to dpni_set_errors_behavior: code = %d",
 			      ret);
@@ -1948,8 +1922,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	    dev->data->dev_conf.intr_conf.lsc != 0) {
 		/* Registering LSC interrupt handler */
 		rte_intr_callback_register(intr_handle,
-					   dpaa2_interrupt_handler,
-					   (void *)dev);
+			dpaa2_interrupt_handler, dev);
 
 		/* enable vfio intr/eventfd mapping
 		 * Interrupt index 0 is required, so we can not use
@@ -3605,9 +3578,7 @@ dpaa2_napi_quiesce_vdq(struct dpaa2_queue *dpaa2_q)
 
 	if (!qs || !qs->active_dqs)
 		return 0;
-	dq = qs->active_dqs;
-	while (!qbman_check_command_complete(dq))
-		;
+	dq = dpaa2_dev_rx_wait_active_dq(qs, NULL, NULL, false);
 	/* a completed pull holding a frame must not be dropped: leave it. Inspect
 	 * without qbman_check_new_result(), which zeroes the token the next burst
 	 * needs to detect completion.
@@ -3617,10 +3588,11 @@ dpaa2_napi_quiesce_vdq(struct dpaa2_queue *dpaa2_q)
 		return -EAGAIN;
 	}
 	/* empty pull-complete: consume the token, drop the storage for a fresh pull */
+	(void)dpaa2_dev_rx_wait_active_dq(qs, dq, NULL, true);
 	while (!qbman_check_new_result(dq))
 		;
-	clear_swp_active_dqs(qs->active_dpio_id);
 	qs->active_dqs = NULL;
+	qs->active_dpio = NULL;
 	return 0;
 }
 
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index ddc9800e75..efc5e7c967 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -614,17 +614,36 @@ typedef int (*dpaa2_eth_eventq_cleanup_t)(struct rte_eth_dev *dev);
 __rte_internal
 void dpaa2_eth_eventq_cleanup_register(dpaa2_eth_eventq_cleanup_t cb);
 
-uint16_t dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
-
-uint16_t dpaa2_dev_loopback_rx(void *queue, struct rte_mbuf **bufs,
-				uint16_t nb_pkts);
+static __rte_always_inline void
+dpaa2_dev_qbman_pull(struct qbman_pull_desc *pulldesc, uint32_t id,
+	uint8_t numframes, struct qbman_result *v_storage, uint64_t p_storage,
+	bool by_channel, enum qbman_pull_type_e dct)
+{
+	qbman_pull_desc_clear(pulldesc);
+	qbman_pull_desc_set_numframes(pulldesc, numframes);
+	if (by_channel)
+		qbman_pull_desc_set_channel(pulldesc, id, dct);
+	else
+		qbman_pull_desc_set_fq(pulldesc, id);
+	qbman_pull_desc_set_storage(pulldesc, v_storage, p_storage, 1);
+}
 
-uint16_t dpaa2_dev_prefetch_rx(void *queue, struct rte_mbuf **bufs,
-			       uint16_t nb_pkts);
-uint16_t dpaa2_dev_prefetch_rx_channel(void *queue, struct rte_mbuf **bufs,
-				       uint16_t nb_pkts);
-uint16_t dpaa2_dev_rx_channel(void *queue, struct rte_mbuf **bufs,
-			      uint16_t nb_pkts);
+__rte_internal
+void
+dpaa2_dev_rx_active_dq_storage(struct queue_storage_info_t *q_storage,
+	struct dpaa2_dpio_dev *dpio, uint32_t id, uint8_t pull_size,
+	bool by_channel, enum qbman_pull_type_e dct);
+
+struct qbman_result *
+dpaa2_dev_rx_wait_active_dq(struct queue_storage_info_t *q_storage,
+	struct qbman_result *dq, struct dpaa2_dpio_dev *dpio, bool clear_active);
+
+uint16_t
+dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
+uint16_t
+dpaa2_dev_loopback_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
+uint16_t
+dpaa2_dev_prefetch_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
 void dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 void dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 9ba0afbeb7..cc30b125ff 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -13,6 +13,7 @@
 #include <ethdev_driver.h>
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
+#include <rte_pause.h>
 #include <rte_string_fns.h>
 #include <dev_driver.h>
 
@@ -38,6 +39,10 @@
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV6_TCP \
 	(DPAA2_FAST_PATH_PTYPE_ETH_IPV6 | RTE_PTYPE_L4_TCP)
 
+typedef void (*dpaa2_dev_rx_cb)(struct dpaa2_queue *rxq,
+	const struct qbman_fd *fd, struct qbman_fd *out_fd, struct rte_mbuf **mbuf);
+typedef void (*dpaa2_dev_dq_prefetch)(const struct qbman_result *dq);
+
 static void enable_tx_tstamp(struct qbman_fd *fd) __rte_unused;
 
 static inline rte_mbuf_timestamp_t *
@@ -326,7 +331,7 @@ dpaa2_dev_rx_parse_detailed(const void *fd_frc, struct rte_mbuf *m,
 	return packet_type;
 }
 
-static inline void
+static __rte_always_inline void
 dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 	const struct qbman_fd *fd, bool rx_rss_hash)
 {
@@ -346,7 +351,7 @@ dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 	}
 }
 
-static inline void __rte_hot
+static __rte_always_inline void __rte_hot
 dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
 	struct rte_mbuf *m, const struct qbman_fd *fd,
 	void *hw_annot_addr, bool is_vlan)
@@ -463,7 +468,7 @@ dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
 		frc_u.u16, m->packet_type, m->ol_flags);
 }
 
-static inline uint32_t __rte_hot
+static uint32_t
 dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 			struct dpaa2_annot_hdr *annotation, bool sp)
 {
@@ -540,7 +545,7 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 	return pkt_type;
 }
 
-static inline uint32_t __rte_hot
+static uint32_t
 dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
 	struct rte_mbuf *mbuf, void *hw_annot_addr)
 {
@@ -702,24 +707,104 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	return mbuf;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_rx_fd_to_mbuf)
-struct rte_mbuf *
-dpaa2_dev_rx_fd_to_mbuf(struct dpaa2_queue *rxq, const struct qbman_fd *fd)
+static __rte_always_inline void
+dpaa2_dev_rx_mbuf_cb(struct dpaa2_queue *rxq, const struct qbman_fd *fd,
+	struct qbman_fd *out_fd __rte_unused, struct rte_mbuf **mbuf)
+{
+	*mbuf = dpaa2_dev_fd_to_mbuf(rxq->eth_data->dev_private, fd);
+}
+
+static __rte_always_inline void
+dpaa2_dev_rx_mbuf_slow_cb(struct dpaa2_queue *rxq, const struct qbman_fd *fd,
+	struct qbman_fd *out_fd, struct rte_mbuf **mbuf)
 {
 	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
-	struct rte_mbuf *m;
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
-	m = dpaa2_dev_fd_to_mbuf(priv, fd);
+	dpaa2_dev_rx_mbuf_cb(rxq, fd, out_fd, mbuf);
 #if defined(RTE_LIBRTE_IEEE1588)
-	if (m->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST)
-		priv->rx_timestamp = *dpaa2_timestamp_dynfield(m);
+	if ((*mbuf)->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST)
+		priv->rx_timestamp = *dpaa2_timestamp_dynfield(*mbuf);
 #endif
-	dpaa2_dev_rx_print_mbuf_result(priv, m, rxq);
+	dpaa2_dev_rx_print_mbuf_result(priv, *mbuf, rxq);
+}
+
+static __rte_always_inline bool
+dpaa2_dev_rx_needs_slow_cb(const struct dpaa2_dev_priv *priv)
+{
+#if defined(RTE_LIBRTE_IEEE1588)
+	if (dpaa2_enable_ts[priv->port_id])
+		return true;
+#endif
+	return !!(priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG);
+}
+
+static __rte_always_inline void
+dpaa2_dev_rx_wait_active_dq_fast(struct qbman_result *dq,
+	struct dpaa2_dpio_dev *dpio, bool clear_active)
+{
+	if (!dq)
+		return;
+
+	while (!qbman_check_command_complete(dq))
+		rte_pause();
+	if (clear_active && dq == get_swp_active_dqs(dpio))
+		clear_swp_active_dqs(dpio);
+}
+
+struct qbman_result *
+dpaa2_dev_rx_wait_active_dq(struct queue_storage_info_t *q_storage,
+	struct qbman_result *dq, struct dpaa2_dpio_dev *dpio, bool clear_active)
+{
+	if (!dq && q_storage)
+		dq = q_storage->active_dqs;
+	if (!dpio && q_storage)
+		dpio = q_storage->active_dpio;
+	if (!dq)
+		return NULL;
+
+	dpaa2_dev_rx_wait_active_dq_fast(dq, dpio, clear_active);
+
+	return dq;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_rx_fd_to_mbuf)
+struct rte_mbuf *
+dpaa2_dev_rx_fd_to_mbuf(struct dpaa2_queue *rxq, const struct qbman_fd *fd)
+{
+	struct rte_mbuf *m;
+
+	dpaa2_dev_rx_mbuf_slow_cb(rxq, fd, NULL, &m);
 	rxq->rx_pkts++;
 	return m;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_rx_active_dq_storage)
+void
+dpaa2_dev_rx_active_dq_storage(struct queue_storage_info_t *q_storage,
+	struct dpaa2_dpio_dev *dpio, uint32_t id, uint8_t pull_size,
+	bool by_channel, enum qbman_pull_type_e dct)
+{
+	struct qbman_result *dq_storage;
+	struct qbman_pull_desc pulldesc;
+	struct qbman_swp *swp = dpio->sw_portal;
+	int ret;
+
+	q_storage->toggle = 0;
+	dq_storage = q_storage->dq_storage[q_storage->toggle];
+	q_storage->last_num_pkts = pull_size;
+	dpaa2_dev_qbman_pull(&pulldesc, id, pull_size, dq_storage,
+		q_storage->iova_dq_storage[q_storage->toggle], by_channel, dct);
+	dpaa2_dev_rx_wait_active_dq_fast(get_swp_active_dqs(dpio), dpio, true);
+	while ((ret = qbman_swp_pull(swp, &pulldesc))) {
+		DPAA2_PMD_DP_DEBUG("Failed(%d) to pull", ret);
+		rte_pause();
+	}
+	q_storage->active_dqs = dq_storage;
+	q_storage->active_dpio = dpio;
+	set_swp_active_dqs(dpio, dq_storage);
+}
+
 static int __rte_noinline __rte_hot
 eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 		  struct rte_mempool *sg_pool,
@@ -866,12 +951,17 @@ dpaa2_annotation_prefetch(const struct qbman_fd *fd)
 	rte_prefetch0(&annotation->word3);
 }
 
-static inline void
+static __rte_always_inline void
 dpaa2_dev_prefetch_next_psr(const struct qbman_result *dq)
 {
 	dpaa2_annotation_prefetch(qbman_result_DQ_fd(dq + 1));
 }
 
+static __rte_always_inline void
+dpaa2_dev_prefetch_next_psr_dummy(const struct qbman_result *dq __rte_unused)
+{
+}
+
 static void
 eth_mbuf_to_fd(struct rte_mbuf *mbuf,
 	       struct qbman_fd *fd,
@@ -997,120 +1087,170 @@ dpaa2_dev_free_unsent_copy(const struct qbman_fd *fd)
 	rte_pktmbuf_free_seg(m);
 }
 
-static void
-dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *dpaa2_q)
+static __rte_always_inline uint16_t
+dpaa2_dev_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
+	struct queue_storage_info_t *q_storage, struct rte_mbuf **bufs,
+	uint16_t nb_pkts, dpaa2_dev_rx_cb rx_cb, dpaa2_dev_dq_prefetch dq_prefetch)
 {
-	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	/* Function receive frames for a given device and VQ */
 	struct qbman_result *dq_storage;
-	uint32_t fqid = dpaa2_q->fqid;
-	int ret, num_rx = 0;
-	uint8_t pending, status;
+	uint32_t id;
+	uint16_t num_rx = 0, next_pull = nb_pkts, num_pulled;
+	int ret;
+	uint8_t max_pull_size, pull_size, pending, status;
 	struct qbman_swp *swp;
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
-	uint32_t lcore_id = rte_lcore_id();
-	void *v_addr, *hw_annot_addr;
-	struct dpaa2_fas *fas;
-	uint32_t fas_status;
-	struct rte_mbuf *mbuf;
-	char title[32];
+	bool by_channel = !!dpaa2_q->napi_dpcon;
 
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return;
-		}
-	}
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	dq_storage = dpaa2_q->q_storage[lcore_id]->dq_storage[0];
-	qbman_pull_desc_clear(&pulldesc);
-	qbman_pull_desc_set_fq(&pulldesc, fqid);
-	qbman_pull_desc_set_storage(&pulldesc, dq_storage,
-			(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-	qbman_pull_desc_set_numframes(&pulldesc, DPAA2_PER_LCORE_DPIO->max_pull_size);
+	if (unlikely(!nb_pkts))
+		return 0;
 
-	while (1) {
-		if (qbman_swp_pull(swp, &pulldesc)) {
-			DPAA2_PMD_DP_DEBUG("VDQ command is not issued.QBMAN is busy");
-			/* Portal was busy, try again */
-			continue;
+	if (by_channel) {
+		/* rx-interrupt path: synchronous volatile dequeue on the queue's DPCON channel
+		 * (no prefetch pipeline, so nothing is left in flight across an interrupt
+		 * sleep, and a channel VDQ -- unlike an FQ VDQ -- completes on a scheduled FQ).
+		 */
+		if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
+			ret = dpaa2_affine_qbman_ethrx_swp();
+			if (ret) {
+				DPAA2_PMD_ERR("Failure in affining portal");
+				return 0;
+			}
 		}
-		break;
+		swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
+		max_pull_size = DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size;
+	} else {
+		if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
+			ret = dpaa2_affine_qbman_swp();
+			if (ret) {
+				DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
+					rte_gettid());
+				return 0;
+			}
+		}
+		swp = DPAA2_PER_LCORE_PORTAL;
+		max_pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
 	}
+	id = by_channel ? dpaa2_q->napi_dpcon->qbman_ch_id : dpaa2_q->fqid;
 
-	/* Check if the previous issued command is completed. */
-	while (!qbman_check_command_complete(dq_storage))
-		;
-
-	pending = 1;
 	do {
-		/* Loop until the dq_storage is updated with
-		 * new token by QBMAN
-		 */
-		while (!qbman_check_new_result(dq_storage))
-			;
+		dq_storage = q_storage->dq_storage[0];
+		pull_size = RTE_MIN(next_pull, max_pull_size);
+		dpaa2_dev_qbman_pull(&pulldesc, id, pull_size, dq_storage,
+			q_storage->iova_dq_storage[0], by_channel, qbman_pull_type_active);
+		next_pull -= pull_size;
 
-		/* Check whether Last Pull command is Expired and
-		 * setting Condition for Loop termination
-		 */
-		if (qbman_result_DQ_is_pull_complete(dq_storage)) {
-			pending = 0;
-			/* Check for valid frame. */
-			status = qbman_result_DQ_flags(dq_storage);
-			if (unlikely((status &
-				QBMAN_DQ_STAT_VALIDFRAME) == 0))
+		while (1) {
+			if (qbman_swp_pull(swp, &pulldesc)) {
+				DPAA2_PMD_DP_DEBUG("VDQ command is not issued.QBMAN is busy");
+				/* Portal was busy, try again */
 				continue;
+			}
+			break;
 		}
-		fd = qbman_result_DQ_fd(dq_storage);
-		v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-		hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
-		fas = hw_annot_addr;
-		fas_status = fas->status;
 
-		if (priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG)
-			dpaa2_dev_rx_print_parser_result(priv, fd);
-		else
-			dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
-
-		mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
-
-		dpaa2_dev_rx_print_mbuf_result(priv, mbuf, dpaa2_q);
-
-		DPAA2_PMD_ERR("Err pkt on port[%d]:", priv->port_id);
-		DPAA2_PMD_ERR("FD offset: %d, FD err: %x, FAS status: %x",
-			DPAA2_GET_FD_OFFSET(fd), DPAA2_GET_FD_ERR(fd),
-			fas_status);
-
-		if (mbuf) {
-			__rte_mbuf_sanity_check(mbuf, 1);
-			if (mbuf->nb_segs > 1) {
-				struct rte_mbuf *seg = mbuf;
-				int i = 0;
-
-				while (seg) {
-					snprintf(title, sizeof(title), "Payload seg[%d]", i);
-					dpaa2_dump_hex_print(stderr, title,
-						rte_pktmbuf_mtod(seg, const uint8_t *),
-						seg->data_len);
-					seg = seg->next;
-					i++;
-				}
-			} else {
-				dpaa2_dump_hex_print(stderr, "Payload",
-					rte_pktmbuf_mtod(mbuf, const uint8_t *),
-					mbuf->data_len);
+		rte_prefetch0((void *)((size_t)(dq_storage + 1)));
+		/* Check if the previous issued command is completed. */
+		while (!qbman_check_command_complete(dq_storage))
+			;
+
+		num_pulled = 0;
+		pending = 1;
+		do {
+			/* Loop until the dq_storage is updated with
+			 * new token by QBMAN
+			 */
+			while (!qbman_check_new_result(dq_storage))
+				;
+			rte_prefetch0((void *)((size_t)(dq_storage + 2)));
+			/* Check whether Last Pull command is Expired and
+			 * setting Condition for Loop termination
+			 */
+			if (qbman_result_DQ_is_pull_complete(dq_storage)) {
+				pending = 0;
+				/* Check for valid frame. */
+				status = qbman_result_DQ_flags(dq_storage);
+				if (unlikely(!(status & QBMAN_DQ_STAT_VALIDFRAME)))
+					continue;
 			}
-			rte_pktmbuf_free(mbuf);
+
+			fd = qbman_result_DQ_fd(dq_storage);
+			dq_prefetch(dq_storage);
+			rx_cb(dpaa2_q, fd, fds ? &fds[num_rx] : NULL,
+				bufs ? &bufs[num_rx] : NULL);
+
+			dq_storage++;
+			num_rx++;
+			num_pulled++;
+		} while (pending);
+	/* Last VDQ provided all packets and more packets are requested */
+	} while (next_pull && num_pulled == max_pull_size);
+
+	return num_rx;
+}
+
+static void
+dpaa2_dev_err_rx_cb(struct dpaa2_queue *dpaa2_q, const struct qbman_fd *fd,
+	struct qbman_fd *out_fd __rte_unused, struct rte_mbuf **out_mbuf)
+{
+	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
+	void *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	void *hw_annot_addr = (char *)v_addr + DPAA2_FD_PTA_SIZE;
+	struct dpaa2_fas *fas = hw_annot_addr;
+	uint32_t fas_status = fas->status, i;
+	struct rte_mbuf *mbuf, *seg;
+	char title[32];
+
+	if (priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG)
+		dpaa2_dev_rx_print_parser_result(priv, fd);
+	else
+		dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
+
+	mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
+	*out_mbuf = mbuf;
+	dpaa2_dev_rx_print_mbuf_result(priv, mbuf, dpaa2_q);
+
+	DPAA2_PMD_ERR("Err pkt on port[%d]:", priv->port_id);
+	DPAA2_PMD_ERR("FD offset: %d, FD err: %x, FAS status: %x",
+		DPAA2_GET_FD_OFFSET(fd), DPAA2_GET_FD_ERR(fd), fas_status);
+
+	__rte_mbuf_sanity_check(mbuf, 1);
+	if (mbuf->nb_segs > 1) {
+		seg = mbuf;
+		i = 0;
+		while (seg) {
+			snprintf(title, sizeof(title), "Payload seg[%d]", i);
+			dpaa2_dump_hex_print(stderr, title,
+				rte_pktmbuf_mtod(seg, const uint8_t *), seg->data_len);
+			seg = seg->next;
+			i++;
 		}
-		dq_storage++;
-		num_rx++;
-	} while (pending);
+	} else {
+		dpaa2_dump_hex_print(stderr, "Payload",
+			rte_pktmbuf_mtod(mbuf, const uint8_t *), mbuf->data_len);
+	}
+}
+
+static void
+dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *err_rxq)
+{
+	struct rte_mbuf *mbufs[DPAA2_MAX_PULL_SIZE];
+	uint16_t num_rx;
+	int ret;
 
-	dpaa2_q->err_pkts += num_rx;
+	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
+		ret = dpaa2_affine_qbman_swp();
+		if (ret) {
+			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d", rte_gettid());
+			return;
+		}
+	}
+	num_rx = dpaa2_dev_rx_common(err_rxq, NULL, err_rxq->q_storage[rte_lcore_id()],
+		mbufs, DPAA2_PER_LCORE_DPIO->max_pull_size,
+		dpaa2_dev_err_rx_cb, dpaa2_dev_prefetch_next_psr_dummy);
+	err_rxq->err_pkts += num_rx;
+	rte_pktmbuf_free_bulk(mbufs, num_rx);
 }
 
 /* This function assumes that caller will be keep the same value for nb_pkts
@@ -1120,25 +1260,26 @@ dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *dpaa2_q)
  * the current nb_pkts or bufs space.
  */
 static __rte_always_inline uint16_t
-dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
-			     uint16_t nb_pkts, bool by_channel)
+dpaa2_dev_prefetch_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
+	struct rte_mbuf **bufs, uint16_t nb_pkts, dpaa2_dev_rx_cb rx_cb,
+	dpaa2_dev_dq_prefetch dq_prefetch)
 {
 	/* Function receive frames for a given device and VQ*/
-	struct dpaa2_queue *dpaa2_q = queue;
 	struct qbman_result *dq_storage, *dq_storage1 = NULL;
-	int ret, num_rx = 0, pull_size;
-	uint8_t pending, status;
+	int ret;
+	uint16_t num_rx = 0;
+	uint8_t pull_size, pending, status;
+	uint32_t id;
 	struct qbman_swp *swp;
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
 	struct queue_storage_info_t *q_storage;
-	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
-
-	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
+	bool by_channel = !!dpaa2_q->napi_dpcon;
 
-	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
-		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
+	if (unlikely(!nb_pkts))
+		return 0;
 
+	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
 	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
 		ret = dpaa2_affine_qbman_ethrx_swp();
 		if (ret) {
@@ -1147,47 +1288,12 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 		}
 	}
 
-	if (!by_channel && unlikely(!rte_dpaa2_bpid_info &&
-		     rte_eal_process_type() == RTE_PROC_SECONDARY))
-		rte_dpaa2_bpid_info = dpaa2_q->bp_array;
-
 	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
+	id = by_channel ? dpaa2_q->napi_dpcon->qbman_ch_id : dpaa2_q->fqid;
 	pull_size = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
 	if (unlikely(!q_storage->active_dqs)) {
-		q_storage->toggle = 0;
-		dq_storage = q_storage->dq_storage[q_storage->toggle];
-		q_storage->last_num_pkts = pull_size;
-		qbman_pull_desc_clear(&pulldesc);
-		qbman_pull_desc_set_numframes(&pulldesc,
-					      q_storage->last_num_pkts);
-		if (by_channel)
-			qbman_pull_desc_set_channel(&pulldesc,
-				dpaa2_q->napi_dpcon->qbman_ch_id,
-				qbman_pull_type_active);
-		else
-			qbman_pull_desc_set_fq(&pulldesc, dpaa2_q->fqid);
-		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
-			(uint64_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-		if (check_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)) {
-			while (!qbman_check_command_complete(
-			       get_swp_active_dqs(
-			       DPAA2_PER_LCORE_ETHRX_DPIO->index)))
-				;
-			clear_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index);
-		}
-		while (1) {
-			if (qbman_swp_pull(swp, &pulldesc)) {
-				DPAA2_PMD_DP_DEBUG("VDQ command is not issued."
-						  " QBMAN is busy (1)");
-				/* Portal was busy, try again */
-				continue;
-			}
-			break;
-		}
-		q_storage->active_dqs = dq_storage;
-		q_storage->active_dpio_id = DPAA2_PER_LCORE_ETHRX_DPIO->index;
-		set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index,
-				   dq_storage);
+		dpaa2_dev_rx_active_dq_storage(q_storage, DPAA2_PER_LCORE_ETHRX_DPIO,
+			id, pull_size, by_channel, qbman_pull_type_active);
 	}
 
 	dq_storage = q_storage->active_dqs;
@@ -1199,25 +1305,15 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 	 */
 	q_storage->toggle ^= 1;
 	dq_storage1 = q_storage->dq_storage[q_storage->toggle];
-	qbman_pull_desc_clear(&pulldesc);
-	qbman_pull_desc_set_numframes(&pulldesc, pull_size);
-	if (by_channel)
-		qbman_pull_desc_set_channel(&pulldesc,
-			dpaa2_q->napi_dpcon->qbman_ch_id,
-			qbman_pull_type_active);
-	else
-		qbman_pull_desc_set_fq(&pulldesc, dpaa2_q->fqid);
-	qbman_pull_desc_set_storage(&pulldesc, dq_storage1,
-		(uint64_t)(DPAA2_VADDR_TO_IOVA(dq_storage1)), 1);
+	dpaa2_dev_qbman_pull(&pulldesc, id, pull_size, dq_storage1,
+		q_storage->iova_dq_storage[q_storage->toggle],
+		by_channel, qbman_pull_type_active);
 
 	/* Check if the previous issued command is completed.
 	 * Also seems like the SWP is shared between the Ethernet Driver
 	 * and the SEC driver.
 	 */
-	while (!qbman_check_command_complete(dq_storage))
-		;
-	if (dq_storage == get_swp_active_dqs(q_storage->active_dpio_id))
-		clear_swp_active_dqs(q_storage->active_dpio_id);
+	dpaa2_dev_rx_wait_active_dq_fast(dq_storage, q_storage->active_dpio, true);
 
 	pending = 1;
 
@@ -1235,72 +1331,87 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 			pending = 0;
 			/* Check for valid frame. */
 			status = qbman_result_DQ_flags(dq_storage);
-			if (unlikely((status & QBMAN_DQ_STAT_VALIDFRAME) == 0))
+			if (unlikely(!(status & QBMAN_DQ_STAT_VALIDFRAME)))
 				continue;
 		}
-		if (priv->svr_family != SVR_LX2160A)
-			/** Packet type is parsed from FRC for LX2160A.*/
-			dpaa2_dev_prefetch_next_psr(dq_storage);
 
 		fd = qbman_result_DQ_fd(dq_storage);
-		dpaa2_dev_rx_print_parser_result(priv, fd);
-
-		bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
-#if defined(RTE_LIBRTE_IEEE1588)
-		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
-			priv->rx_timestamp =
-				*dpaa2_timestamp_dynfield(bufs[num_rx]);
-		}
-#endif
-		dpaa2_dev_rx_print_mbuf_result(priv, bufs[num_rx], dpaa2_q);
+		dq_prefetch(dq_storage);
+		rx_cb(dpaa2_q, fd, fds ? &fds[num_rx] : NULL,
+			bufs ? &bufs[num_rx] : NULL);
 
 		dq_storage++;
 		num_rx++;
 	} while (pending);
 
-	if (check_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)) {
-		while (!qbman_check_command_complete(
-		       get_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)))
-			;
-		clear_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index);
-	}
+	dpaa2_dev_rx_wait_active_dq_fast(get_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO),
+		DPAA2_PER_LCORE_ETHRX_DPIO, true);
 	/* issue a volatile dequeue command for next pull */
 	while (1) {
 		if (qbman_swp_pull(swp, &pulldesc)) {
-			DPAA2_PMD_DP_DEBUG("VDQ command is not issued."
-					  "QBMAN is busy (2)");
+			DPAA2_PMD_DP_DEBUG("QBMAN is busy (2)");
 			continue;
 		}
 		break;
 	}
 	q_storage->active_dqs = dq_storage1;
-	q_storage->active_dpio_id = DPAA2_PER_LCORE_ETHRX_DPIO->index;
-	set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index, dq_storage1);
-
-	dpaa2_q->rx_pkts += num_rx;
+	q_storage->active_dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO, dq_storage1);
 
 	return num_rx;
 }
 
-uint16_t __rte_hot
-dpaa2_dev_prefetch_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
+static void
+dpaa2_dev_rx_fd_cb(struct dpaa2_queue *dpaa2_q __rte_unused,
+	const struct qbman_fd *fd, struct qbman_fd *out_fd,
+	struct rte_mbuf **mbuf __rte_unused)
 {
-	return dpaa2_dev_prefetch_rx_common(queue, bufs, nb_pkts, false);
+	*out_fd = *fd;
 }
 
-/* rx interrupt/CDAN path: each Rx FQ is scheduled to its own DPCON channel,
- * which a CDAN notifies on empty->non-empty. A VDQ on a scheduled FQ never
- * completes, so the channel is drained by a volatile pull on the CHANNEL (not
- * the FQID); one FQ per channel, so no demux is needed. Same prefetch pipeline
- * as dpaa2_dev_prefetch_rx (one VDQ kept in flight to mask the ~700 cycle
- * latency); the portal's single in-flight VDQ (global_active_dqs) must be
- * quiesced before an interrupt sleep.
- */
 uint16_t __rte_hot
-dpaa2_dev_prefetch_rx_channel(void *queue, struct rte_mbuf **bufs,
-			      uint16_t nb_pkts)
+dpaa2_dev_prefetch_rx(void *queue, struct rte_mbuf **bufs,
+	uint16_t nb_pkts)
 {
-	return dpaa2_dev_prefetch_rx_common(queue, bufs, nb_pkts, true);
+	struct dpaa2_queue *dpaa2_q = queue;
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
+	dpaa2_dev_dq_prefetch dq_prefetch;
+	dpaa2_dev_rx_cb rx_cb;
+	uint16_t num_rx;
+
+	if (unlikely(!nb_pkts))
+		return 0;
+
+	if (unlikely(!rte_dpaa2_bpid_info &&
+		rte_eal_process_type() == RTE_PROC_SECONDARY))
+		rte_dpaa2_bpid_info = dpaa2_q->bp_array;
+	if (unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
+		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
+
+	/*
+	 * Keep both callbacks constant on the LX2160A fast path to allow
+	 * inlining of mbuf conversion and elimination of the no-op prefetch.
+	 * Merging this call with the fallback can leave per-packet indirect calls.
+	 */
+	if (likely(priv->svr_family == SVR_LX2160A &&
+		!dpaa2_dev_rx_needs_slow_cb(priv))) {
+		num_rx = dpaa2_dev_prefetch_rx_common(dpaa2_q, NULL, bufs, nb_pkts,
+			dpaa2_dev_rx_mbuf_cb, dpaa2_dev_prefetch_next_psr_dummy);
+	} else {
+		if (dpaa2_dev_rx_needs_slow_cb(priv))
+			rx_cb = dpaa2_dev_rx_mbuf_slow_cb;
+		else
+			rx_cb = dpaa2_dev_rx_mbuf_cb;
+		if (priv->svr_family == SVR_LX2160A)
+			dq_prefetch = dpaa2_dev_prefetch_next_psr_dummy;
+		else
+			dq_prefetch = dpaa2_dev_prefetch_next_psr;
+		num_rx = dpaa2_dev_prefetch_rx_common(dpaa2_q, NULL, bufs, nb_pkts,
+			rx_cb, dq_prefetch);
+	}
+
+	dpaa2_q->rx_pkts += num_rx;
+	return num_rx;
 }
 
 void __rte_hot
@@ -1375,268 +1486,97 @@ dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	qbman_swp_dqrr_consume(swp, dq);
 }
 
-static __rte_always_inline uint16_t
-dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
-		    bool by_channel)
+uint16_t
+dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
-	/* Function receive frames for a given device and VQ */
-	struct dpaa2_queue *dpaa2_q = queue;
-	struct qbman_result *dq_storage;
-	uint32_t fqid = dpaa2_q->fqid;
-	int ret, num_rx = 0, next_pull = nb_pkts, num_pulled;
-	uint8_t pending, status, max_pull_size;
-	struct qbman_swp *swp;
-	const struct qbman_fd *fd;
-	struct qbman_pull_desc pulldesc;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-
-	/* the error-queue drain runs on the regular portal (DPAA2_PER_LCORE_PORTAL);
-	 * the channel/interrupt path owns the ethrx portal, so skip it there
-	 */
-	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
-		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
-
-	if (by_channel) {
-		if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
-			ret = dpaa2_affine_qbman_ethrx_swp();
-			if (ret) {
-				DPAA2_PMD_ERR("Failure in affining portal");
-				return 0;
-			}
-		}
-		swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-		max_pull_size = DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size;
-	} else {
-		if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-			ret = dpaa2_affine_qbman_swp();
-			if (ret) {
-				DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
-					rte_gettid());
-				return 0;
-			}
-		}
-		swp = DPAA2_PER_LCORE_PORTAL;
-		max_pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
-	}
-
-	do {
-		dq_storage = dpaa2_q->q_storage[0]->dq_storage[0];
-		qbman_pull_desc_clear(&pulldesc);
-		if (by_channel)
-			qbman_pull_desc_set_channel(&pulldesc,
-				dpaa2_q->napi_dpcon->qbman_ch_id,
-				qbman_pull_type_active);
-		else
-			qbman_pull_desc_set_fq(&pulldesc, fqid);
-		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
-				(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-
-		if (next_pull > max_pull_size) {
-			qbman_pull_desc_set_numframes(&pulldesc,
-				max_pull_size);
-			next_pull -= max_pull_size;
-		} else {
-			qbman_pull_desc_set_numframes(&pulldesc, next_pull);
-			next_pull = 0;
-		}
-
-		while (1) {
-			if (qbman_swp_pull(swp, &pulldesc)) {
-				DPAA2_PMD_DP_DEBUG(
-					"VDQ command is not issued.QBMAN is busy");
-				/* Portal was busy, try again */
-				continue;
-			}
-			break;
-		}
-
-		rte_prefetch0((void *)((size_t)(dq_storage + 1)));
-		/* Check if the previous issued command is completed. */
-		while (!qbman_check_command_complete(dq_storage))
-			;
-
-		num_pulled = 0;
-		pending = 1;
-		do {
-			/* Loop until the dq_storage is updated with
-			 * new token by QBMAN
-			 */
-			while (!qbman_check_new_result(dq_storage))
-				;
-			rte_prefetch0((void *)((size_t)(dq_storage + 2)));
-			/* Check whether Last Pull command is Expired and
-			 * setting Condition for Loop termination
-			 */
-			if (qbman_result_DQ_is_pull_complete(dq_storage)) {
-				pending = 0;
-				/* Check for valid frame. */
-				status = qbman_result_DQ_flags(dq_storage);
-				if (unlikely((status &
-					QBMAN_DQ_STAT_VALIDFRAME) == 0))
-					continue;
-			}
-			if (priv->svr_family != SVR_LX2160A)
-				/** Packet type is parsed from FRC for LX2160A.*/
-				dpaa2_dev_prefetch_next_psr(dq_storage);
-
-			fd = qbman_result_DQ_fd(dq_storage);
-			dpaa2_dev_rx_print_parser_result(priv, fd);
-
-			bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
+	struct dpaa2_queue *rxq = queue;
+	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+	dpaa2_dev_dq_prefetch dq_prefetch;
+	dpaa2_dev_rx_cb rx_cb;
+	uint16_t num_rx;
 
-#if defined(RTE_LIBRTE_IEEE1588)
-		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
-			priv->rx_timestamp =
-				*dpaa2_timestamp_dynfield(bufs[num_rx]);
-		}
-#endif
-			dpaa2_dev_rx_print_mbuf_result(priv, bufs[num_rx], dpaa2_q);
+	if (unlikely(!nb_pkts))
+		return 0;
 
-			dq_storage++;
-			num_rx++;
-			num_pulled++;
-		} while (pending);
-	/* Last VDQ provided all packets and more packets are requested */
-	} while (next_pull && num_pulled == max_pull_size);
+	if (unlikely(dpaa2_dev_rx_needs_slow_cb(priv)))
+		rx_cb = dpaa2_dev_rx_mbuf_slow_cb;
+	else
+		rx_cb = dpaa2_dev_rx_mbuf_cb;
+	if (likely(priv->svr_family == SVR_LX2160A))
+		dq_prefetch = dpaa2_dev_prefetch_next_psr_dummy;
+	else
+		dq_prefetch = dpaa2_dev_prefetch_next_psr;
 
-	dpaa2_q->rx_pkts += num_rx;
+	if (unlikely(!rte_dpaa2_bpid_info &&
+		rte_eal_process_type() == RTE_PROC_SECONDARY))
+		rte_dpaa2_bpid_info = rxq->bp_array;
+	if (unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
+		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
 
+	num_rx = dpaa2_dev_rx_common(rxq, NULL, rxq->q_storage[0], bufs,
+		nb_pkts, rx_cb, dq_prefetch);
+	rxq->rx_pkts += num_rx;
 	return num_rx;
 }
 
-uint16_t
-dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
-{
-	return dpaa2_dev_rx_common(queue, bufs, nb_pkts, false);
-}
-
-/* rx-interrupt path: synchronous volatile dequeue on the queue's DPCON channel
- * (no prefetch pipeline, so nothing is left in flight across an interrupt
- * sleep, and a channel VDQ -- unlike an FQ VDQ -- completes on a scheduled FQ).
- */
-uint16_t __rte_hot
-dpaa2_dev_rx_channel(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
-{
-	return dpaa2_dev_rx_common(queue, bufs, nb_pkts, true);
-}
-
-uint16_t dpaa2_dev_tx_conf(void *queue)
+static __rte_always_inline void
+dpaa2_dev_tx_conf_cb(struct dpaa2_queue *dpaa2_q __rte_unused,
+	const struct qbman_fd *fd, struct qbman_fd *out_fd __rte_unused,
+	struct rte_mbuf **out_mbuf __rte_unused)
 {
-	/* Function receive frames for a given device and VQ */
-	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	struct qbman_result *dq_storage;
-	uint32_t fqid = dpaa2_q->fqid;
-	int ret, num_tx_conf = 0, num_pulled;
-	uint8_t pending, status;
-	struct qbman_swp *swp;
-	const struct qbman_fd *fd;
-	struct qbman_pull_desc pulldesc;
+	struct qbman_swp *swp = DPAA2_PER_LCORE_PORTAL;
 	struct qbman_release_desc releasedesc;
-	uint32_t bpid;
-	uint64_t buf;
+	uint32_t bpid = DPAA2_GET_FD_BPID(fd);
+	uint64_t buf = DPAA2_GET_FD_ADDR(fd);
+	int ret;
 #if defined(RTE_LIBRTE_IEEE1588)
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
+	void *v_addr = DPAA2_IOVA_TO_VADDR(buf);
+	struct rte_mbuf *mbuf = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
+		rte_dpaa2_bpid_info[bpid].meta_data_size);
 	struct dpaa2_annot_hdr *annotation;
-	void *v_addr;
-	struct rte_mbuf *mbuf;
+
+	/* Read the annotation before returning the buffer to hardware. */
+	if (mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+		annotation = (void *)((char *)v_addr + DPAA2_FD_PTA_SIZE);
+		priv->tx_timestamp = annotation->word2;
+	}
 #endif
 
+	qbman_release_desc_clear(&releasedesc);
+	qbman_release_desc_set_bpid(&releasedesc, bpid);
+	do {
+		ret = qbman_swp_release(swp, &releasedesc, &buf, 1);
+	} while (ret == -EBUSY);
+}
+
+uint16_t
+dpaa2_dev_tx_conf(void *queue)
+{
+	struct dpaa2_queue *dpaa2_q = queue;
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
+	dpaa2_dev_dq_prefetch dq_prefetch;
+	uint32_t num_tx_conf = 0;
+	uint16_t num_pulled;
+	uint8_t pull_size;
+	int ret;
+
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
 		ret = dpaa2_affine_qbman_swp();
 		if (ret) {
-			DPAA2_PMD_ERR(
-				"Failed to allocate IO portal, tid: %d",
+			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
 				rte_gettid());
 			return 0;
 		}
 	}
-	swp = DPAA2_PER_LCORE_PORTAL;
-
+	pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
+	dq_prefetch = priv->svr_family == SVR_LX2160A ?
+		dpaa2_dev_prefetch_next_psr_dummy : dpaa2_dev_prefetch_next_psr;
 	do {
-		dq_storage = dpaa2_q->q_storage[0]->dq_storage[0];
-		qbman_pull_desc_clear(&pulldesc);
-		qbman_pull_desc_set_fq(&pulldesc, fqid);
-		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
-				(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-
-		qbman_pull_desc_set_numframes(&pulldesc, DPAA2_PER_LCORE_DPIO->max_pull_size);
-
-		while (1) {
-			if (qbman_swp_pull(swp, &pulldesc)) {
-				DPAA2_PMD_DP_DEBUG("VDQ command is not issued."
-						   "QBMAN is busy");
-				/* Portal was busy, try again */
-				continue;
-			}
-			break;
-		}
-
-		rte_prefetch0((void *)((size_t)(dq_storage + 1)));
-		/* Check if the previous issued command is completed. */
-		while (!qbman_check_command_complete(dq_storage))
-			;
-
-		num_pulled = 0;
-		pending = 1;
-		do {
-			/* Loop until the dq_storage is updated with
-			 * new token by QBMAN
-			 */
-			while (!qbman_check_new_result(dq_storage))
-				;
-			rte_prefetch0((void *)((size_t)(dq_storage + 2)));
-			/* Check whether Last Pull command is Expired and
-			 * setting Condition for Loop termination
-			 */
-			if (qbman_result_DQ_is_pull_complete(dq_storage)) {
-				pending = 0;
-				/* Check for valid frame. */
-				status = qbman_result_DQ_flags(dq_storage);
-				if (unlikely((status &
-					QBMAN_DQ_STAT_VALIDFRAME) == 0))
-					continue;
-			}
-			if (priv->svr_family != SVR_LX2160A)
-				/** Packet type is parsed from FRC for LX2160A.*/
-				dpaa2_dev_prefetch_next_psr(dq_storage);
-
-			fd = qbman_result_DQ_fd(dq_storage);
-			bpid = DPAA2_GET_FD_BPID(fd);
-
-			/* Create a release descriptor required for releasing
-			 * buffers into QBMAN
-			 */
-			qbman_release_desc_clear(&releasedesc);
-			qbman_release_desc_set_bpid(&releasedesc, bpid);
-
-			buf = DPAA2_GET_FD_ADDR(fd);
-			/* feed them to bman */
-			do {
-				ret = qbman_swp_release(swp, &releasedesc,
-							&buf, 1);
-			} while (ret == -EBUSY);
-
-			dq_storage++;
-			num_tx_conf++;
-			num_pulled++;
-#if defined(RTE_LIBRTE_IEEE1588)
-			v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-			mbuf = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
-				rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
-
-			if (mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-				annotation = (struct dpaa2_annot_hdr *)((size_t)
-					DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd)) +
-					DPAA2_FD_PTA_SIZE);
-				priv->tx_timestamp = annotation->word2;
-			}
-#endif
-		} while (pending);
-
-	/* Last VDQ provided all packets and more packets are requested */
-	} while (num_pulled == DPAA2_PER_LCORE_DPIO->max_pull_size);
+		num_pulled = dpaa2_dev_rx_common(dpaa2_q, NULL, dpaa2_q->q_storage[0],
+			NULL, pull_size, dpaa2_dev_tx_conf_cb, dq_prefetch);
+		num_tx_conf += num_pulled;
+	} while (num_pulled == pull_size);
 
 	dpaa2_q->rx_pkts += num_tx_conf;
 
@@ -2386,26 +2326,26 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 /* This function loopbacks all the received packets.*/
 uint16_t
 dpaa2_dev_loopback_rx(void *queue,
-		      struct rte_mbuf **bufs __rte_unused,
-		      uint16_t nb_pkts)
+	struct rte_mbuf **bufs __rte_unused, uint16_t nb_pkts)
 {
 	/* Function receive frames for a given device and VQ*/
-	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
-	struct qbman_result *dq_storage, *dq_storage1 = NULL;
-	uint32_t fqid = dpaa2_q->fqid;
-	int ret, num_rx = 0, num_tx = 0, pull_size;
-	uint8_t pending, status;
+	struct dpaa2_queue *dpaa2_q = queue;
+	int ret;
+	uint16_t num_rx, num_tx = 0;
 	struct qbman_swp *swp;
-	struct qbman_fd *fd[DPAA2_LX2_DQRR_RING_SIZE];
-	struct qbman_pull_desc pulldesc;
+	struct qbman_fd tx_fd[DPAA2_MAX_PULL_SIZE];
 	struct qbman_eq_desc eqdesc;
-	struct queue_storage_info_t *q_storage;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	struct dpaa2_queue *tx_q = priv->tx_vq[0];
 	/* todo - currently we are using 1st TX queue only for loopback*/
 
-	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
+	if (unlikely(!nb_pkts))
+		return 0;
+
+	qbman_eq_desc_clear(&eqdesc);
+	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
+	qbman_eq_desc_set_response(&eqdesc, 0, 0);
+	qbman_eq_desc_set_fq(&eqdesc, tx_q->fqid);
 	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
 		ret = dpaa2_affine_qbman_ethrx_swp();
 		if (ret) {
@@ -2414,117 +2354,19 @@ dpaa2_dev_loopback_rx(void *queue,
 		}
 	}
 	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-	pull_size = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
-	if (unlikely(!q_storage->active_dqs)) {
-		q_storage->toggle = 0;
-		dq_storage = q_storage->dq_storage[q_storage->toggle];
-		q_storage->last_num_pkts = pull_size;
-		qbman_pull_desc_clear(&pulldesc);
-		qbman_pull_desc_set_numframes(&pulldesc,
-					      q_storage->last_num_pkts);
-		qbman_pull_desc_set_fq(&pulldesc, fqid);
-		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
-			(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-		if (check_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)) {
-			while (!qbman_check_command_complete(
-			       get_swp_active_dqs(
-			       DPAA2_PER_LCORE_ETHRX_DPIO->index)))
-				;
-			clear_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index);
-		}
-		while (1) {
-			if (qbman_swp_pull(swp, &pulldesc)) {
-				DPAA2_PMD_DP_DEBUG(
-					"VDQ command not issued.QBMAN busy");
-				/* Portal was busy, try again */
-				continue;
-			}
-			break;
-		}
-		q_storage->active_dqs = dq_storage;
-		q_storage->active_dpio_id = DPAA2_PER_LCORE_ETHRX_DPIO->index;
-		set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index,
-				   dq_storage);
-	}
-
-	dq_storage = q_storage->active_dqs;
-	rte_prefetch0((void *)(size_t)(dq_storage));
-	rte_prefetch0((void *)(size_t)(dq_storage + 1));
-
-	/* Prepare next pull descriptor. This will give space for the
-	 * prefetching done on DQRR entries
-	 */
-	q_storage->toggle ^= 1;
-	dq_storage1 = q_storage->dq_storage[q_storage->toggle];
-	qbman_pull_desc_clear(&pulldesc);
-	qbman_pull_desc_set_numframes(&pulldesc, pull_size);
-	qbman_pull_desc_set_fq(&pulldesc, fqid);
-	qbman_pull_desc_set_storage(&pulldesc, dq_storage1,
-		(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage1)), 1);
-
-	/*Prepare enqueue descriptor*/
-	qbman_eq_desc_clear(&eqdesc);
-	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
-	qbman_eq_desc_set_response(&eqdesc, 0, 0);
-	qbman_eq_desc_set_fq(&eqdesc, tx_q->fqid);
-
-	/* Check if the previous issued command is completed.
-	 * Also seems like the SWP is shared between the Ethernet Driver
-	 * and the SEC driver.
-	 */
-	while (!qbman_check_command_complete(dq_storage))
-		;
-	if (dq_storage == get_swp_active_dqs(q_storage->active_dpio_id))
-		clear_swp_active_dqs(q_storage->active_dpio_id);
-
-	pending = 1;
-
-	do {
-		/* Loop until the dq_storage is updated with
-		 * new token by QBMAN
-		 */
-		while (!qbman_check_new_result(dq_storage))
-			;
-		rte_prefetch0((void *)((size_t)(dq_storage + 2)));
-		/* Check whether Last Pull command is Expired and
-		 * setting Condition for Loop termination
-		 */
-		if (qbman_result_DQ_is_pull_complete(dq_storage)) {
-			pending = 0;
-			/* Check for valid frame. */
-			status = qbman_result_DQ_flags(dq_storage);
-			if (unlikely((status & QBMAN_DQ_STAT_VALIDFRAME) == 0))
-				continue;
-		}
-		fd[num_rx] = RTE_PTR_UNQUAL(qbman_result_DQ_fd(dq_storage));
-
-		dq_storage++;
-		num_rx++;
-	} while (pending);
-
+	num_rx = dpaa2_dev_prefetch_rx_common(dpaa2_q, tx_fd, NULL, nb_pkts,
+		dpaa2_dev_rx_fd_cb, dpaa2_dev_prefetch_next_psr_dummy);
 	while (num_tx < num_rx) {
-		num_tx += qbman_swp_enqueue_multiple_fd(swp, &eqdesc,
-				&fd[num_tx], 0, num_rx - num_tx);
-	}
-
-	if (check_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)) {
-		while (!qbman_check_command_complete(
-		       get_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index)))
-			;
-		clear_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index);
-	}
-	/* issue a volatile dequeue command for next pull */
-	while (1) {
-		if (qbman_swp_pull(swp, &pulldesc)) {
-			DPAA2_PMD_DP_DEBUG("VDQ command is not issued."
-					  "QBMAN is busy (2)");
+		ret = qbman_swp_enqueue_multiple(swp, &eqdesc, &tx_fd[num_tx],
+			NULL, num_rx - num_tx);
+		if (unlikely(ret <= 0)) {
+			if (ret < 0)
+				DPAA2_PMD_DP_DEBUG("Failed(%d) to enqueue loopback frames", ret);
+			rte_pause();
 			continue;
 		}
-		break;
+		num_tx += ret;
 	}
-	q_storage->active_dqs = dq_storage1;
-	q_storage->active_dpio_id = DPAA2_PER_LCORE_ETHRX_DPIO->index;
-	set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO->index, dq_storage1);
 
 	dpaa2_q->rx_pkts += num_rx;
 	dpaa2_q->tx_pkts += num_tx;
-- 
2.43.0


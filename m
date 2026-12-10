Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE3B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T8GtUxyk
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6816840E7C;
	Thu, 10 Dec 2026 13:29:55 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 476D1402B3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 21B6A60000B5;
 Thu, 10 Dec 2026 13:29:51 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tIcko0wPHfrd; Thu, 10 Dec 2026 13:29:48 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id A8A8F60000AA;
 Thu, 10 Dec 2026 13:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com A8A8F60000AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905788;
 bh=4mEeqjBxjzQPNk54aSGS4cLdoa83LBZ26onRfSjn/wU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=T8GtUxyk5Ysv9UAdW1I1Tc8FTWv34fqUlKXIZ0yVELl2Qm8vl/wImNkq3Q0k5Ky6V
 VOHXHbvCgWOEZlltiosOa6IFr8omg5i6ftPE/ak/zUUEe/cREkb3/XPobozUPKgWJy
 YxCdSb4U+SDa/i5wInEu8rgwzmh1eAKfQwng1EEoYzQM21GJX/r0R3JLoOxgzKWQiQ
 ketxIm5deJSnet3vKSWoFfDBbodTrWV8RZW60h+FCWIYk8bfisrx7uUGA+c7pbqZNL
 LWxGqJMPR09us3eKmbtw8kwvjcVYObLlgELFkIDhOt+EEaGtGygq5HL2ElonwM1NHq
 mBVPo/e0Mh/Lg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D64D71800229;
 Thu, 10 Dec 2026 20:29:46 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 03/60] drivers: use per-DPIO enqueue and pull limits
Date: Thu, 10 Dec 2026 17:58:44 +0530
Message-ID: <20261210122942.1609436-4-prashant.gupta_3@nxp.com>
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

Store maximum enqueue and volatile-dequeue batch sizes in each DPIO
instead of global EQCR/DQRR size variables. Update net, crypto, DMA
and Eventdev paths to use the active portal's limits.

Allocate dequeue storage for the largest supported pull before portal
binding, and use compile-time maximum enqueue sizes for Tx scratch
buffers.

Derive default port burst sizes from the cached SoC family, preserving
the existing per-SoC Rx and Tx defaults.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c    | 24 +++++--------
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h    | 11 ++----
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h     | 14 +++++---
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c |  9 ++---
 drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c |  8 ++---
 drivers/dma/dpaa2/dpaa2_qdma.c              |  6 ++--
 drivers/event/dpaa2/dpaa2_eventdev.c        |  5 ++-
 drivers/net/dpaa2/dpaa2_ethdev.c            |  6 ++--
 drivers/net/dpaa2/dpaa2_rxtx.c              | 37 ++++++++++-----------
 9 files changed, 51 insertions(+), 69 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 15052623c7..32652c0639 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -62,13 +62,6 @@ static struct dpio_dev_list dpio_dev_list
 	= TAILQ_HEAD_INITIALIZER(dpio_dev_list); /*!< DPIO device list */
 static uint32_t io_space_count;
 
-/* Variable to store DPAA2 DQRR size */
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dqrr_size)
-uint8_t dpaa2_dqrr_size;
-/* Variable to store DPAA2 EQCR size */
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eqcr_size)
-uint8_t dpaa2_eqcr_size;
-
 /* Variable to hold the portal_key, once created.*/
 static pthread_key_t dpaa2_portal_key;
 
@@ -473,6 +466,13 @@ dpaa2_create_dpio_device(int vdev_fd,
 
 	dpio_dev->dpio = NULL;
 	dpio_dev->hw_id = object_id;
+	if (soc_family == SVR_LX2160A) {
+		dpio_dev->max_pull_size = DPAA2_LX2_DQRR_RING_SIZE;
+		dpio_dev->max_eqcr_size = DPAA2_LX2_EQCR_RING_SIZE;
+	} else {
+		dpio_dev->max_pull_size = DPAA2_DQRR_RING_SIZE;
+		dpio_dev->max_eqcr_size = DPAA2_EQCR_RING_SIZE;
+	}
 	rte_atomic_store_explicit(&dpio_dev->ref_count, 0, rte_memory_order_relaxed);
 	/* Using single portal  for all devices */
 	dpio_dev->mc_portal = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
@@ -515,14 +515,6 @@ dpaa2_create_dpio_device(int vdev_fd,
 		goto err;
 	}
 
-	if (soc_family == SVR_LX2160A) {
-		dpaa2_dqrr_size = DPAA2_LX2_DQRR_RING_SIZE;
-		dpaa2_eqcr_size = DPAA2_LX2_EQCR_RING_SIZE;
-	} else {
-		dpaa2_dqrr_size = DPAA2_DQRR_RING_SIZE;
-		dpaa2_eqcr_size = DPAA2_EQCR_RING_SIZE;
-	}
-
 	if (soc_family == SVR_LX2160A)
 		reg_info.index = DPAA2_SWP_CENA_MEM_REGION;
 	else
@@ -665,7 +657,7 @@ dpaa2_alloc_dq_storage(struct queue_storage_info_t *q_storage)
 
 	for (i = 0; i < NUM_DQS_PER_QUEUE; i++) {
 		q_storage->dq_storage[i] = rte_zmalloc(NULL,
-			dpaa2_dqrr_size * sizeof(struct qbman_result),
+			DPAA2_MAX_PULL_SIZE * sizeof(struct qbman_result),
 			RTE_CACHE_LINE_SIZE);
 		if (!q_storage->dq_storage[i])
 			goto fail;
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 7e2271cc35..969a3e8f76 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2023 NXP
+ *   Copyright 2016-2023,2026 NXP
  *
  */
 
@@ -35,13 +35,6 @@ RTE_DECLARE_PER_LCORE(struct dpaa2_io_portal_t, _dpaa2_io);
 #define DPAA2_PER_LCORE_DQRR_MBUF(i) \
 	RTE_PER_LCORE(_dpaa2_io).dpio_dev->dpaa2_held_bufs.mbuf[i]
 
-/* Variable to store DPAA2 DQRR size */
-extern uint8_t dpaa2_dqrr_size;
-/* Variable to store DPAA2 EQCR size */
-extern uint8_t dpaa2_eqcr_size;
-
-extern struct dpaa2_io_portal_t dpaa2_io_portal[RTE_MAX_LCORE];
-
 /* Affine a DPIO portal to current processing thread */
 __rte_internal
 int dpaa2_affine_qbman_swp(void);
@@ -62,7 +55,7 @@ void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
 __rte_internal
 void dpaa2_dpio_affine_intr_to_core(int32_t dpio_id);
 
-/* allocate memory for FQ - dq storage */
+/* Allocate FQ dequeue storage for the largest supported pull, before DPIO binding. */
 __rte_internal
 int
 dpaa2_alloc_dq_storage(struct queue_storage_info_t *q_storage);
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 556e1b01c0..a07c4bd871 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2024 NXP
+ *   Copyright 2016-2026 NXP
  *
  */
 
@@ -34,15 +34,17 @@
 #define MAX_TX_RING_SLOTS			32
 #define MAX_EQ_RESP_ENTRIES			(MAX_TX_RING_SLOTS + 1)
 
-/* Maximum number of slots available in RX ring */
+/* Maximum number of slots available in EQCR */
 #define DPAA2_EQCR_RING_SIZE		8
-/* Maximum number of slots available in RX ring on LX2 */
+/* Maximum number of slots available in EQCR on LX2 */
 #define DPAA2_LX2_EQCR_RING_SIZE	32
 
-/* Maximum number of slots available in RX ring */
+/* Maximum frames per volatile dequeue command, not the portal DQRR depth */
 #define DPAA2_DQRR_RING_SIZE		16
-/* Maximum number of slots available in RX ring on LX2 */
+/* Maximum frames per volatile dequeue command on LX2 */
 #define DPAA2_LX2_DQRR_RING_SIZE	32
+#define DPAA2_MAX_PULL_SIZE \
+	RTE_MAX(DPAA2_DQRR_RING_SIZE, DPAA2_LX2_DQRR_RING_SIZE)
 
 /* EQCR shift to get EQCR size (2 >> 3) = 8 for LS2/LS2 */
 #define DPAA2_EQCR_SHIFT		3
@@ -122,6 +124,8 @@ struct dpaa2_dpio_dev {
 	struct fsl_mc_io *dpio; /** handle to DPIO portal object */
 	uint16_t token;
 	struct qbman_swp *sw_portal; /** SW portal object */
+	uint8_t max_pull_size; /**< Maximum frames per volatile dequeue command */
+	uint8_t max_eqcr_size; /**< Maximum enqueue batch size */
 	const struct qbman_result *dqrr[4];
 		/**< DQRR Entry for this SW portal */
 	void *mc_portal; /**< MC Portal for configuring this device */
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index 44c711ef4a..5b902df49b 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -1524,8 +1524,7 @@ dpaa2_sec_enqueue_burst(void *qp, struct rte_crypto_op **ops,
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	while (nb_ops) {
-		frames_to_send = (nb_ops > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_ops;
+		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			if (*dpaa2_seqn((*ops)->sym->m_src)) {
@@ -1876,8 +1875,7 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	while (nb_ops) {
-		frames_to_send = (nb_ops > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_ops;
+		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		if (!priv->en_loose_ordered) {
 			if (*dpaa2_seqn((*ops)->sym->m_src)) {
@@ -1984,8 +1982,7 @@ dpaa2_sec_dequeue_burst(void *qp, struct rte_crypto_op **ops,
 
 	qbman_pull_desc_clear(&pulldesc);
 	qbman_pull_desc_set_numframes(&pulldesc,
-				      (nb_ops > dpaa2_dqrr_size) ?
-				      dpaa2_dqrr_size : nb_ops);
+		RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_pull_size));
 	qbman_pull_desc_set_fq(&pulldesc, fqid);
 	qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 				    (dma_addr_t)DPAA2_VADDR_TO_IOVA(dq_storage),
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c
index fb0408f8ad..ba322367da 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2021-2022, 2024 NXP
+ * Copyright 2021-2022, 2024-2026 NXP
  */
 
 #include <cryptodev_pmd.h>
@@ -729,8 +729,7 @@ dpaa2_sec_raw_enqueue_burst(void *qp_data, uint8_t *drv_ctx,
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	while (vec->num) {
-		frames_to_send = (vec->num > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : vec->num;
+		frames_to_send = RTE_MIN(vec->num, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			/*Clear the unused FD fields before sending*/
@@ -857,8 +856,7 @@ dpaa2_sec_raw_dequeue_burst(void *qp_data, uint8_t *drv_ctx,
 
 	qbman_pull_desc_clear(&pulldesc);
 	qbman_pull_desc_set_numframes(&pulldesc,
-				      (nb_ops > dpaa2_dqrr_size) ?
-				      dpaa2_dqrr_size : nb_ops);
+		RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_pull_size));
 	qbman_pull_desc_set_fq(&pulldesc, fqid);
 	qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 				    (uint64_t)DPAA2_VADDR_TO_IOVA(dq_storage),
diff --git a/drivers/dma/dpaa2/dpaa2_qdma.c b/drivers/dma/dpaa2/dpaa2_qdma.c
index 86ddd57263..3cfa34686a 100644
--- a/drivers/dma/dpaa2/dpaa2_qdma.c
+++ b/drivers/dma/dpaa2/dpaa2_qdma.c
@@ -150,8 +150,7 @@ dpaa2_qdma_multi_eq(struct qdma_virt_queue *qdma_vq)
 	qbman_eq_desc_set_response(&eqdesc, 0, 0);
 
 	while (nb_fds > 0) {
-		num_to_send = (nb_fds > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_fds;
+		num_to_send = RTE_MIN(nb_fds, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		/* Enqueue the packet to the QBMAN */
 		enqueue_loop = 0;
@@ -1023,8 +1022,7 @@ dpaa2_qdma_dequeue(void *dev_private,
 	}
 	swp = DPAA2_PER_LCORE_PORTAL;
 
-	pull_size = (nb_cpls > dpaa2_dqrr_size) ?
-		dpaa2_dqrr_size : nb_cpls;
+	pull_size = RTE_MIN(nb_cpls, DPAA2_PER_LCORE_DPIO->max_pull_size);
 	rxq = &(dpdmai_dev->rx_queue[qdma_vq->vq_id]);
 	fqid = rxq->fqid;
 	q_storage = rxq->q_storage[0];
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 95d9154b11..40c8d6f568 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2017,2019-2022 NXP
+ * Copyright 2017,2019-2022,2026 NXP
  */
 
 #include <assert.h>
@@ -112,8 +112,7 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	evq_info = &dpaa2_portal->evq_info[queue_id];
 
 	while (nb_events) {
-		frames_to_send = (nb_events > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_events;
+		frames_to_send = RTE_MIN(nb_events, dpio_dev->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			const struct rte_event *event = &ev[num_tx + loop];
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index e41db161be..ab06ab74d6 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -453,9 +453,11 @@ dpaa2_dev_info_get(struct rte_eth_dev *dev,
 	dev_info->reta_size = DPAA2_RETA_SIZE;
 	dev_info->hash_key_size = 0;
 
-	dev_info->default_rxportconf.burst_size = dpaa2_dqrr_size;
+	dev_info->default_rxportconf.burst_size =
+		priv->svr_family == SVR_LX2160A ?
+		DPAA2_LX2_DQRR_RING_SIZE : DPAA2_DQRR_RING_SIZE;
 	/* same is rx size for best perf */
-	dev_info->default_txportconf.burst_size = dpaa2_dqrr_size;
+	dev_info->default_txportconf.burst_size = dev_info->default_rxportconf.burst_size;
 
 	dev_info->default_rxportconf.nb_queues = 1;
 	dev_info->default_txportconf.nb_queues = 1;
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index f1c176af3c..73d929ad62 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -719,7 +719,7 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 	qbman_pull_desc_set_fq(&pulldesc, fqid);
 	qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 			(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
-	qbman_pull_desc_set_numframes(&pulldesc, dpaa2_dqrr_size);
+	qbman_pull_desc_set_numframes(&pulldesc, DPAA2_PER_LCORE_DPIO->max_pull_size);
 
 	while (1) {
 		if (qbman_swp_pull(swp, &pulldesc)) {
@@ -846,7 +846,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 		rte_dpaa2_bpid_info = dpaa2_q->bp_array;
 
 	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-	pull_size = (nb_pkts > dpaa2_dqrr_size) ? dpaa2_dqrr_size : nb_pkts;
+	pull_size = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
 	if (unlikely(!q_storage->active_dqs)) {
 		q_storage->toggle = 0;
 		dq_storage = q_storage->dq_storage[q_storage->toggle];
@@ -1090,7 +1090,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 	struct qbman_result *dq_storage;
 	uint32_t fqid = dpaa2_q->fqid;
 	int ret, num_rx = 0, next_pull = nb_pkts, num_pulled;
-	uint8_t pending, status;
+	uint8_t pending, status, max_pull_size;
 	struct qbman_swp *swp;
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
@@ -1109,6 +1109,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 			}
 		}
 		swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
+		max_pull_size = DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size;
 	} else {
 		if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
 			ret = dpaa2_affine_qbman_swp();
@@ -1119,6 +1120,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 			}
 		}
 		swp = DPAA2_PER_LCORE_PORTAL;
+		max_pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
 	}
 
 	do {
@@ -1133,10 +1135,10 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 				(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
 
-		if (next_pull > dpaa2_dqrr_size) {
+		if (next_pull > max_pull_size) {
 			qbman_pull_desc_set_numframes(&pulldesc,
-				dpaa2_dqrr_size);
-			next_pull -= dpaa2_dqrr_size;
+				max_pull_size);
+			next_pull -= max_pull_size;
 		} else {
 			qbman_pull_desc_set_numframes(&pulldesc, next_pull);
 			next_pull = 0;
@@ -1201,7 +1203,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 			num_pulled++;
 		} while (pending);
 	/* Last VDQ provided all packets and more packets are requested */
-	} while (next_pull && num_pulled == dpaa2_dqrr_size);
+	} while (next_pull && num_pulled == max_pull_size);
 
 	dpaa2_q->rx_pkts += num_rx;
 
@@ -1264,7 +1266,7 @@ uint16_t dpaa2_dev_tx_conf(void *queue)
 		qbman_pull_desc_set_storage(&pulldesc, dq_storage,
 				(size_t)(DPAA2_VADDR_TO_IOVA(dq_storage)), 1);
 
-		qbman_pull_desc_set_numframes(&pulldesc, dpaa2_dqrr_size);
+		qbman_pull_desc_set_numframes(&pulldesc, DPAA2_PER_LCORE_DPIO->max_pull_size);
 
 		while (1) {
 			if (qbman_swp_pull(swp, &pulldesc)) {
@@ -1339,7 +1341,7 @@ uint16_t dpaa2_dev_tx_conf(void *queue)
 		} while (pending);
 
 	/* Last VDQ provided all packets and more packets are requested */
-	} while (num_pulled == dpaa2_dqrr_size);
+	} while (num_pulled == DPAA2_PER_LCORE_DPIO->max_pull_size);
 
 	dpaa2_q->rx_pkts += num_tx_conf;
 
@@ -1389,7 +1391,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	struct dpaa2_dev_priv *priv = eth_data->dev_private;
 	uint32_t flags[MAX_TX_RING_SLOTS] = {0};
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * dpaa2_dqrr_size];
+	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
 	uint32_t free_count = 0;
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
@@ -1437,8 +1439,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 		}
 
-		frames_to_send = (nb_pkts > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_pkts;
+		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			if (*dpaa2_seqn(*bufs)) {
@@ -1718,7 +1719,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	struct rte_eth_dev_data *eth_data;
 	struct dpaa2_dev_priv *priv;
 	struct dpaa2_queue *order_sendq;
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * dpaa2_dqrr_size];
+	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
 	uint32_t free_count = 0;
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
@@ -1732,8 +1733,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	}
 	swp = DPAA2_PER_LCORE_PORTAL;
 
-	frames_to_send = (nb_pkts > dpaa2_eqcr_size) ?
-		dpaa2_eqcr_size : nb_pkts;
+	frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 	for (loop = 0; loop < frames_to_send; loop++) {
 		dpaa2_q[loop] = (struct dpaa2_queue *)queue[loop];
@@ -1892,7 +1892,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	int32_t ret;
 	uint16_t num_tx = 0;
 	uint16_t bpid;
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * dpaa2_dqrr_size];
+	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
 	uint32_t free_count = 0;
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
@@ -1925,8 +1925,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 		}
 
-		frames_to_send = (nb_pkts > dpaa2_eqcr_size) ?
-			dpaa2_eqcr_size : nb_pkts;
+		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		if (!priv->en_loose_ordered) {
 			if (*dpaa2_seqn(*bufs) & DPAA2_ENQUEUE_FLAG_ORP) {
@@ -2129,7 +2128,7 @@ dpaa2_dev_loopback_rx(void *queue,
 		}
 	}
 	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-	pull_size = (nb_pkts > dpaa2_dqrr_size) ? dpaa2_dqrr_size : nb_pkts;
+	pull_size = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
 	if (unlikely(!q_storage->active_dqs)) {
 		q_storage->toggle = 0;
 		dq_storage = q_storage->dq_storage[q_storage->toggle];
-- 
2.43.0


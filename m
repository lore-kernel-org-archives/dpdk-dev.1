Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA01606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=lwT+DRoU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9D0B042F4D;
	Thu, 10 Dec 2026 13:30:42 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id D718F42D66
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:10 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id B31B66000287;
 Thu, 10 Dec 2026 13:30:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pir43ol-X7K; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 6B39F60000B5;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 6B39F60000B5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905804;
 bh=OxfEQu11a/ZXF1sVLHQvMfuNzqLzWXNxUAMNIbcWYa4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=lwT+DRoU4Gk7hVUL537ZHRWbJ9lI9UUxwK9G4pqu3bwDHUiX4nFYgswzfm2D8kXlY
 x7a3lFHZtbV4i0HpNxwwor1c7+HuyJAXN/AwR82uGUAuHl9uRuCN/FqQafjJ7iMVd+
 3t2dg1nAN3wYxbWawCWG6EIDT2Rh3XcG6INePv03PRmMehOJ+ROGw5kgZU+gCTKj2x
 xG82Yt8xIA5IWhQ4c7jpp+5UTiI4yofx93bopUTe60Gob7AiJpm3CnT7h1eAOQnKDl
 nQdetE9Q4mh3qTPbHgl+YYbpOZZ3gGWDc0Z1p57REiycWRI5JdZ5db/WlzYXQjLW8f
 Ny+IvrpLeK7Ug==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id E77DF18000B6;
 Thu, 10 Dec 2026 20:30:03 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 47/60] drivers: add push mode to DPAA2 Rx scheduler
Date: Thu, 10 Dec 2026 17:59:28 +0530
Message-ID: <20261210122942.1609436-48-prashant.gupta_3@nxp.com>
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

Add push-mode receive to the standalone DPCON Rx scheduler using a
dedicated DPIO per handle. Keep the scheduler isolated from the lcore's
ETHRX portal without requiring a DPCI.

Replace the boolean prefetch initialization argument with an enum
selecting plain pull, prefetch pull, or push mode. Preserve existing
pull paths and caller-serialized operation.

Connect the DPCON to a static dequeue channel at start and receive
packets from the dedicated DQRR using the existing FD-to-mbuf converter.
Bound each burst by the requested count and flush pending dequeue
consumption acknowledgments.

On destroy, disable push before draining, remove the static channel,
drain buffered DQRR packets, and release the dedicated DPIO. Keep
retryable teardown semantics unchanged.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  17 ++--
 doc/guides/rel_notes/release_27_03.rst |   3 +-
 drivers/event/dpaa2/dpaa2_scheduler.c  | 132 ++++++++++++++++++++-----
 drivers/net/dpaa2/rte_pmd_dpaa2.h      |  12 ++-
 4 files changed, 131 insertions(+), 33 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 7c6bb6dfb8..7ffd64a27c 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -815,13 +815,16 @@ configuring an event device. The DPAA2 event driver must be built and linked
 or loaded because it implements these APIs.
 
 Initialize a handle with ``rte_dpaa2_scheduler_init(mode)`` using
-``RTE_DPAA2_SCH_PULL`` for plain receive or ``RTE_DPAA2_SCH_PREFETCH_PULL``
-for prefetch. Add queues with priorities from zero (highest) through
-``rte_dpaa2_scheduler_max_prio(handle)`` inclusive,
-before or after start. Starting an empty scheduler is allowed; an add failure
+``RTE_DPAA2_SCH_PULL`` for plain pull, ``RTE_DPAA2_SCH_PREFETCH_PULL`` for
+prefetch pull, or ``RTE_DPAA2_SCH_PUSH``. Add queues with priorities from zero
+(highest) through ``rte_dpaa2_scheduler_max_prio(handle)`` inclusive, before
+or after start. Starting an empty scheduler is allowed; an add failure
 leaves existing queues attached. Start before receiving, and retry start or
 destroy the handle if start fails.
 
+Push reserves one dedicated DPIO per handle, independent of the lcore's
+ETHRX portal. All modes use one DPCON per handle and require no DPCI.
+
 Serialize all calls on a handle. Control operations run in the primary process;
 receive runs on a registered EAL lcore in that process. Attached queues must not
 be polled directly, released, reconfigured or closed until destruction succeeds.
@@ -831,9 +834,11 @@ Stop receive callers and attached ethdev ports before destroying the handle.
 Destroy frees buffered packets, drains hardware queues without prefetch, and
 restores destinations before releasing resources. On failure, retain the handle
 and retry destroy only; a drain burst-limit failure returns ``-EAGAIN``.
+Push teardown also disables push, removes its static channel and drains
+its DQRR before returning the DPIO.
 
-Both receive modes return at most the requested packet count. Excess prefetched
-results are retained for later calls; a zero-sized request issues no pull.
+All modes return at most the requested packet count. Excess prefetched results
+are retained for later calls; a zero-sized request performs no dequeue.
 
 Transmit queue mapping
 ----------------------
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 93869779ea..84123a6548 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -64,7 +64,8 @@ New Features
 * **Updated NXP DPAA2 event driver.**
 
   Added experimental standalone DPCON Rx scheduling for up to 64 configured
-  ethdev Rx queues without an event device, with plain or prefetch receive modes.
+  ethdev Rx queues without an event device, with per-handle plain pull,
+  prefetch pull or push modes. Push reserves a dedicated DPIO per handle.
   Failed destruction retains the handle and resources for retry.
   See :ref:`dpaa2_standalone_rx_scheduler`.
 
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
index e4648777e2..66444c5655 100644
--- a/drivers/event/dpaa2/dpaa2_scheduler.c
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -29,6 +29,10 @@
 
 struct dpaa2_sch_dev {
 	struct dpaa2_dpcon_dev *dpcon_dev;
+	struct dpaa2_dpio_dev *dpio_dev;
+	enum rte_dpaa2_sch_mode sch_mode;
+	uint8_t channel_index;
+	bool linked;
 	struct dpaa2_queue *port_queue[DPAA2_SCH_PORT_QUEUE_MAX_NUM];
 	uint16_t port_queue_num;
 	struct queue_storage_info_t q_storage[RTE_MAX_LCORE];
@@ -77,15 +81,31 @@ dpaa2_scheduler_pull(struct dpaa2_sch_dev *sch_dev,
 	set_swp_active_dqs(dpio->index, active);
 }
 
+static __rte_always_inline uint16_t
+dpaa2_scheduler_process_dq(const struct qbman_result *dq, struct rte_mbuf **mbuf)
+{
+	struct dpaa2_event_ctx *ev_ctx;
+	struct dpaa2_queue *rxq;
+	struct rte_mbuf *m;
+
+	if (unlikely(!(qbman_result_DQ_flags(dq) & QBMAN_DQ_STAT_VALIDFRAME)))
+		return 0;
+	ev_ctx = (void *)qbman_result_DQ_fqd_ctx(dq);
+	rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
+	m = dpaa2_dev_rx_fd_to_mbuf(rxq, qbman_result_DQ_fd(dq));
+	if (mbuf)
+		*mbuf = m;
+	else
+		rte_pktmbuf_free(m);
+	return 1;
+}
+
 static uint16_t
 dpaa2_scheduler_consume(struct dpaa2_sch_dev *sch_dev, unsigned int lcore,
 	struct rte_mbuf **mbufs, uint16_t count)
 {
 	struct queue_storage_info_t *storage = &sch_dev->q_storage[lcore];
 	struct qbman_result *result = storage->active_dqs;
-	struct dpaa2_event_ctx *ev_ctx;
-	struct dpaa2_queue *rxq;
-	struct rte_mbuf *m;
 	uint16_t received = 0;
 	bool complete;
 
@@ -102,16 +122,8 @@ dpaa2_scheduler_consume(struct dpaa2_sch_dev *sch_dev, unsigned int lcore,
 		while (!qbman_check_new_result(result))
 			rte_pause();
 		complete = qbman_result_DQ_is_pull_complete(result);
-		if (qbman_result_DQ_flags(result) & QBMAN_DQ_STAT_VALIDFRAME) {
-			ev_ctx = (void *)qbman_result_DQ_fqd_ctx(result);
-			rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
-			m = dpaa2_dev_rx_fd_to_mbuf(rxq, qbman_result_DQ_fd(result));
-			if (mbufs)
-				mbufs[received] = m;
-			else
-				rte_pktmbuf_free(m);
-			received++;
-		}
+		received += dpaa2_scheduler_process_dq(result,
+			mbufs ? &mbufs[received] : NULL);
 		result++;
 		sch_dev->next_result[lcore]++;
 		if (complete) {
@@ -122,6 +134,28 @@ dpaa2_scheduler_consume(struct dpaa2_sch_dev *sch_dev, unsigned int lcore,
 	return received;
 }
 
+static uint16_t
+dpaa2_scheduler_push_recv(struct dpaa2_sch_dev *sch_dev,
+	struct rte_mbuf **mbufs, uint16_t count)
+{
+	struct qbman_swp *swp = sch_dev->dpio_dev->sw_portal;
+	const struct qbman_result *dq;
+	uint16_t received = 0;
+	uint16_t i;
+
+	for (i = 0; i < count; i++) {
+		dq = qbman_swp_dqrr_next(swp);
+		if (!dq)
+			break;
+		qbman_swp_prefetch_dqrr_next(swp);
+		received += dpaa2_scheduler_process_dq(dq,
+			mbufs ? &mbufs[received] : NULL);
+		qbman_swp_dqrr_consume(swp, dq);
+	}
+	qbman_swp_dqrr_consume(swp, NULL);
+	return received;
+}
+
 static int
 dpaa2_scheduler_drain_pull(struct dpaa2_sch_dev *sch_dev,
 	struct queue_storage_info_t *storage, struct dpaa2_dpio_dev *dpio)
@@ -146,7 +180,7 @@ dpaa2_scheduler_drain_pull(struct dpaa2_sch_dev *sch_dev,
 	qbman_pull_desc_set_storage(&desc, active,
 		storage->iova_dq_storage[storage->toggle], 1);
 	for (retry = 0; retry < DPAA2_SCH_DRAIN_PULL_RETRIES; retry++) {
-		ret = qbman_swp_pull(DPAA2_PER_LCORE_ETHRX_PORTAL, &desc);
+		ret = qbman_swp_pull(dpio->sw_portal, &desc);
 		if (ret != -EBUSY)
 			break;
 		rte_pause();
@@ -167,20 +201,22 @@ static int
 dpaa2_scheduler_drain(struct dpaa2_sch_dev *sch_dev)
 {
 	struct queue_storage_info_t *storage = &sch_dev->q_storage[0];
-	struct dpaa2_dpio_dev *dpio;
+	struct dpaa2_dpio_dev *dpio = sch_dev->dpio_dev;
 	uint32_t drained = 0, received, i;
 	int ret;
 
 	if (!sch_dev->port_queue_num)
 		return 0;
-	if (!DPAA2_PER_LCORE_ETHRX_DPIO) {
-		ret = dpaa2_affine_qbman_ethrx_swp();
-		if (ret) {
-			return dpaa2_scheduler_error(ENODEV,
-				"Failed(%d) to allocate scheduler drain portal", ret);
+	if (!dpio) {
+		if (!DPAA2_PER_LCORE_ETHRX_DPIO) {
+			ret = dpaa2_affine_qbman_ethrx_swp();
+			if (ret) {
+				return dpaa2_scheduler_error(ENODEV,
+					"Failed(%d) to allocate scheduler drain portal", ret);
+			}
 		}
+		dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
 	}
-	dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
 	if (!storage->dq_storage[0]) {
 		ret = dpaa2_alloc_dq_storage(storage);
 		if (ret) {
@@ -196,10 +232,13 @@ dpaa2_scheduler_drain(struct dpaa2_sch_dev *sch_dev)
 	}
 
 	for (i = 0; i < DPAA2_SCH_DRAIN_MAX_BURSTS; i++) {
+		received = 0;
+		if (sch_dev->dpio_dev)
+			received = dpaa2_scheduler_push_recv(sch_dev, NULL, DPAA2_MAX_PULL_SIZE);
 		ret = dpaa2_scheduler_drain_pull(sch_dev, storage, dpio);
 		if (ret)
 			return ret;
-		received = dpaa2_scheduler_consume(sch_dev, 0, NULL, UINT16_MAX);
+		received += dpaa2_scheduler_consume(sch_dev, 0, NULL, UINT16_MAX);
 		drained += received;
 		if (!received) {
 			if (drained)
@@ -223,7 +262,9 @@ rte_dpaa2_scheduler_init(enum rte_dpaa2_sch_mode sch_mode)
 		dpaa2_scheduler_error(EPERM, "%s: requires primary process", __func__);
 		return NULL;
 	}
-	if (sch_mode != RTE_DPAA2_SCH_PULL && sch_mode != RTE_DPAA2_SCH_PREFETCH_PULL) {
+	if (sch_mode != RTE_DPAA2_SCH_PULL &&
+		sch_mode != RTE_DPAA2_SCH_PREFETCH_PULL &&
+		sch_mode != RTE_DPAA2_SCH_PUSH) {
 		dpaa2_scheduler_error(EINVAL, "Invalid scheduler mode %d", sch_mode);
 		return NULL;
 	}
@@ -245,6 +286,16 @@ rte_dpaa2_scheduler_init(enum rte_dpaa2_sch_mode sch_mode)
 		rte_free(sch_dev);
 		return NULL;
 	}
+	if (sch_mode == RTE_DPAA2_SCH_PUSH) {
+		sch_dev->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		if (!sch_dev->dpio_dev) {
+			dpaa2_scheduler_error(ENODEV, "No DPIO available for push scheduler");
+			rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
+			rte_free(sch_dev);
+			return NULL;
+		}
+	}
+	sch_dev->sch_mode = sch_mode;
 	sch_dev->prefetch = sch_mode == RTE_DPAA2_SCH_PREFETCH_PULL;
 	sch_dev->rx_lcore = LCORE_ID_ANY;
 	return sch_dev;
@@ -255,15 +306,29 @@ int
 rte_dpaa2_scheduler_start(void *sch_handle)
 {
 	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	struct dpaa2_dpio_dev *dpio;
 	int ret;
 
 	if (!sch_dev || sch_dev->destroying)
 		return dpaa2_scheduler_error(EINVAL, "Invalid or destroying scheduler");
 	if (sch_dev->started)
 		return 0;
+	dpio = sch_dev->dpio_dev;
+	if (dpio && !sch_dev->linked) {
+		ret = dpio_add_static_dequeue_channel(dpio->dpio, CMD_PRI_LOW,
+			dpio->token, sch_dev->dpcon_dev->dpcon_id, &sch_dev->channel_index);
+		if (ret) {
+			return dpaa2_scheduler_error(ret < 0 ? -ret : EIO,
+				"Failed(%d) to link scheduler DPCON %u to DPIO %d",
+				ret, sch_dev->dpcon_dev->dpcon_id, dpio->hw_id);
+		}
+		sch_dev->linked = true;
+	}
 	ret = rte_dpaa2_dpcon_start(sch_dev->dpcon_dev);
 	if (ret)
 		return ret;
+	if (dpio)
+		qbman_swp_push_set(dpio->sw_portal, sch_dev->channel_index, 1);
 	sch_dev->started = true;
 	return 0;
 }
@@ -321,6 +386,7 @@ int
 rte_dpaa2_scheduler_destroy(void *sch_handle)
 {
 	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	struct dpaa2_dpio_dev *dpio;
 	uint32_t i;
 	int ret;
 
@@ -333,6 +399,9 @@ rte_dpaa2_scheduler_destroy(void *sch_handle)
 				sch_dev->port_queue[i]->eth_data->port_id);
 		}
 	}
+	dpio = sch_dev->dpio_dev;
+	if (dpio && sch_dev->linked)
+		qbman_swp_push_set(dpio->sw_portal, sch_dev->channel_index, 0);
 	for (i = 0; i < RTE_MAX_LCORE; i++)
 		dpaa2_scheduler_consume(sch_dev, i, NULL, UINT16_MAX);
 	ret = dpaa2_scheduler_drain(sch_dev);
@@ -342,6 +411,19 @@ rte_dpaa2_scheduler_destroy(void *sch_handle)
 	if (ret)
 		return ret;
 	sch_dev->started = false;
+	if (dpio) {
+		if (sch_dev->linked) {
+			ret = dpio_remove_static_dequeue_channel(dpio->dpio, CMD_PRI_LOW,
+				dpio->token, sch_dev->dpcon_dev->dpcon_id);
+			if (ret) {
+				return dpaa2_scheduler_error(ret < 0 ? -ret : EIO,
+					"Failed(%d) to unlink scheduler DPCON %u from DPIO %d",
+					ret, sch_dev->dpcon_dev->dpcon_id, dpio->hw_id);
+			}
+			sch_dev->linked = false;
+		}
+		dpaa2_scheduler_push_recv(sch_dev, NULL, UINT16_MAX);
+	}
 	for (i = 0; i < sch_dev->port_queue_num; i++) {
 		if (!sch_dev->port_queue[i]->event_ctx.attached)
 			continue;
@@ -353,6 +435,8 @@ rte_dpaa2_scheduler_destroy(void *sch_handle)
 	}
 	for (i = 0; i < RTE_MAX_LCORE; i++)
 		dpaa2_free_dq_storage(&sch_dev->q_storage[i]);
+	if (dpio)
+		rte_dpaa2_free_dpio_device(dpio);
 	rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
 	rte_free(sch_dev);
 	return 0;
@@ -376,6 +460,8 @@ rte_dpaa2_scheduler_rx(void *sch_handle, struct rte_mbuf **mbufs, uint16_t nb_pk
 	}
 	if (!nb_pkts)
 		return 0;
+	if (sch_dev->sch_mode == RTE_DPAA2_SCH_PUSH)
+		return dpaa2_scheduler_push_recv(sch_dev, mbufs, nb_pkts);
 	storage = &sch_dev->q_storage[lcore];
 	if (!storage->dq_storage[0]) {
 		ret = dpaa2_alloc_dq_storage(storage);
diff --git a/drivers/net/dpaa2/rte_pmd_dpaa2.h b/drivers/net/dpaa2/rte_pmd_dpaa2.h
index 5e9bb01ed2..d33e3ba691 100644
--- a/drivers/net/dpaa2/rte_pmd_dpaa2.h
+++ b/drivers/net/dpaa2/rte_pmd_dpaa2.h
@@ -21,7 +21,8 @@
 /** Standalone DPCON Rx scheduling mode. */
 enum rte_dpaa2_sch_mode {
 	RTE_DPAA2_SCH_PULL = 0, /**< Pull without prefetch into per-lcore storage. */
-	RTE_DPAA2_SCH_PREFETCH_PULL = 1 /**< Pull with prefetch into per-lcore storage. */
+	RTE_DPAA2_SCH_PREFETCH_PULL = 1, /**< Pull with prefetch into per-lcore storage. */
+	RTE_DPAA2_SCH_PUSH = 2 /**< Push into a DPIO owned by the handle. */
 };
 
 /**
@@ -32,7 +33,11 @@ enum rte_dpaa2_sch_mode {
  * lcore in the same process. Do not poll, reconfigure, release or close attached
  * ethdev queues until destruction succeeds. Stop their ports before destruction.
  *
- * @param sch_mode RTE_DPAA2_SCH_PULL or RTE_DPAA2_SCH_PREFETCH_PULL.
+ * Push reserves a dedicated DPIO in addition to its DPCON, without using a DPCI
+ * or the lcore's ETHRX portal. All modes honor the requested packet count.
+ *
+ * @param sch_mode RTE_DPAA2_SCH_PULL, RTE_DPAA2_SCH_PREFETCH_PULL or
+ *   RTE_DPAA2_SCH_PUSH.
  * @return A handle, or NULL with rte_errno set on failure.
  */
 __rte_experimental
@@ -59,6 +64,7 @@ rte_dpaa2_scheduler_start(void *sch_handle);
  * free buffered packets and storage. On failure, retain the handle and retry
  * destroy only. Reaching the drain burst limit returns -EAGAIN; resources remain
  * owned until drain and detach succeed. On success, the handle is invalid.
+ * Push also removes its static channel and releases its dedicated DPIO.
  *
  * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
  * @return Zero on success, negative error code on failure.
@@ -102,7 +108,7 @@ rte_dpaa2_scheduler_add(void *sch_handle,
  * @param nb_pkts Maximum packets to return; zero performs no dequeue.
  * @return Number of packets, now owned by the caller. Zero also indicates an
  *   error, reported through rte_errno and the driver log. A burst may be shorter
- *   than requested even when more packets are available. Both modes honor
+ *   than requested even when more packets are available. All modes honor
  *   nb_pkts; excess prefetched results are retained for later calls.
  */
 __rte_experimental
-- 
2.43.0


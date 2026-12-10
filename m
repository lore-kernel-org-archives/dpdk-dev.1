Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A403606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=hKAA29/p
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5E23742FD9;
	Thu, 10 Dec 2026 13:30:49 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id EAEC942E15
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:11 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id BCDC06000491;
 Thu, 10 Dec 2026 13:30:11 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q8lgUhDulfvU; Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 0C3F7600049E;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 0C3F7600049E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905808;
 bh=B7FAYszRlXLOMOMLuerDyWUPSDKASv8SZOS2kveR0Rk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=hKAA29/pOAooUjiizNryN5rQZBEKJ4gPGDrC/MYWEsY2s7Kt6zk8GvFddTQmmCEH3
 kHu8guM6EF+20advX8/fwHJ0x8x7nxkk7AYBV6/YJwQx7MTm+Kh2HImiIo50227DEZ
 i7ECms40BPLBZUKXyl3T+8uxViJqugLC9pQ/KCsbTMgww46V790zrol4K6Jj21Rpz3
 uIzg3wL976WSJrYg6/7SXV0xpVDPlcK7R49iWurgWvKkDziQSF7nH8LBR5HecbO9I2
 v9a//co5QNDoSwU7FLTr+HDn4veYmfmTx26kBryx2n+NQKbAiJLgizcNGDY6i2PKA+
 sfgVtQOLmK7Lg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 8BF081800229;
 Thu, 10 Dec 2026 20:30:07 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 57/60] drivers: manage DPAA2 ordered enqueue responses per
 queue
Date: Thu, 10 Dec 2026 17:59:38 +0530
Message-ID: <20261210122942.1609436-58-prashant.gupta_3@nxp.com>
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

Move strict ORP enqueue response ownership from DPIO portals to Ethernet
Tx queues and crypto queue pairs. Allocate per-queue response storage
with free and pending MP/MC rings providing 127 usable slots.

Return unsubmitted reservations to the free ring and publish accepted
slots only after FD and mbuf bookkeeping completes. Copy rejected FDs
before recycling response slots and reclaim payloads through native
queue callbacks. Detach stale S/G tail links before freeing Ethernet
FD containers.

Drain responses with bounded polling before releasing dependent queue
resources. Retain storage on timeout and unwind unpublished queue setup
failures without exposing partially initialized resources.

Share explicit-sequence enqueue and ordered dequeue metadata helpers.
Encode strict mode in seqn bit 29 and exclude it from ORP ID decoding.
Select response handling from the source ordering metadata rather than
overriding it with the destination Tx device's policy. Require a response
slot output for strict submissions.

Use the caller-selected Ethernet Tx queue for ORP packets and document
the application's responsibility to keep one Tx queue per ORP ID across
bursts and lcores. Preserve metadata clear/restore timing and timestamp
tracking on the selected confirmation queue.

Add selftests for strict/loose encoding, response-slot requirements,
reservation cancellation and pending-response recycling.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |   7 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |  49 ----
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h      |   5 -
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       | 257 ++++++++++++++++--
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   | 173 ++++++------
 drivers/event/dpaa2/dpaa2_eventdev.c          |   2 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 104 +++++++
 drivers/net/dpaa2/dpaa2_ethdev.c              |  31 ++-
 drivers/net/dpaa2/dpaa2_ethdev.h              |   4 +-
 drivers/net/dpaa2/dpaa2_rxtx.c                | 131 +++------
 10 files changed, 508 insertions(+), 255 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index d463328e73..4f8c0163e0 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -318,7 +318,12 @@ Ethernet Tx checks sequence metadata while building frame descriptors.
 On encountering DCA or ORP metadata, it submits the ordinary packet prefix
 first, then routes the remaining packets through the shared DCA/ORP
 transmit path only if that prefix was fully accepted.
-ORP packets use Tx queue 0.
+The source ordered queue's strict/loose configuration is carried in sequence
+metadata and selects enqueue response handling; the destination Tx device's
+setting does not override it.
+ORP packets use the Tx queue selected by the caller.
+Packets for the same ORP ID must use one Tx queue across bursts and lcores;
+the application is responsible for maintaining this mapping.
 DCA and ordinary packets use the caller's Tx queue without ORP;
 valid DCA packets additionally request consumption of their DQRR context.
 Bursts without sequence metadata skip DCA validation and sequence
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index fb038351d6..2739e68229 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -900,18 +900,6 @@ dpaa2_create_dpio_device(int vdev_fd,
 	io_space_count++;
 	dpio_dev->index = io_space_count;
 
-	dpio_dev->eqresp = rte_zmalloc(NULL, MAX_EQ_RESP_ENTRIES *
-				     (sizeof(struct qbman_result) +
-				     sizeof(struct eqresp_metadata)),
-				     RTE_CACHE_LINE_SIZE);
-	if (!dpio_dev->eqresp) {
-		DPAA2_BUS_ERR("Memory allocation failed for eqresp");
-		goto err;
-	}
-	dpio_dev->eqresp_meta = (struct eqresp_metadata *)(dpio_dev->eqresp +
-				MAX_EQ_RESP_ENTRIES);
-
-
 	if (!dpaa2_portal_key) {
 		/* create the key, supplying a function that'll be invoked
 		 * when a portal affined thread will be deleted.
@@ -937,7 +925,6 @@ dpaa2_create_dpio_device(int vdev_fd,
 				   dpio_dev->token);
 		}
 
-		rte_free(dpio_dev->eqresp);
 		rte_free(dpio_dev->dpio);
 	}
 
@@ -1006,42 +993,6 @@ dpaa2_alloc_dq_storage(struct queue_storage_info_t *q_storage)
 	return -1;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_free_eq_descriptors)
-uint32_t
-dpaa2_free_eq_descriptors(void)
-{
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
-	struct qbman_result *eqresp;
-	struct eqresp_metadata *eqresp_meta;
-	struct dpaa2_queue *txq;
-
-	while (dpio_dev->eqresp_ci != dpio_dev->eqresp_pi) {
-		eqresp = &dpio_dev->eqresp[dpio_dev->eqresp_ci];
-		eqresp_meta = &dpio_dev->eqresp_meta[dpio_dev->eqresp_ci];
-
-		if (!qbman_result_eqresp_rspid(eqresp))
-			break;
-
-		if (qbman_result_eqresp_rc(eqresp)) {
-			txq = eqresp_meta->dpaa2_q;
-			txq->cb_eqresp_free(dpio_dev->eqresp_ci, txq);
-		}
-		qbman_result_eqresp_set_rspid(eqresp, 0);
-
-		dpio_dev->eqresp_ci + 1 < MAX_EQ_RESP_ENTRIES ?
-			dpio_dev->eqresp_ci++ : (dpio_dev->eqresp_ci = 0);
-	}
-
-	/* Return 1 less entry so that PI and CI are never same in a
-	 * case there all the EQ responses are in use.
-	 */
-	if (dpio_dev->eqresp_ci > dpio_dev->eqresp_pi)
-		return dpio_dev->eqresp_ci - dpio_dev->eqresp_pi - 1;
-	else
-		return dpio_dev->eqresp_ci - dpio_dev->eqresp_pi +
-			MAX_EQ_RESP_ENTRIES - 1;
-}
-
 static struct rte_dpaa2_object rte_dpaa2_dpio_obj = {
 	.dev_type = DPAA2_IO,
 	.create = dpaa2_create_dpio_device,
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index c4df29811d..6afcf94984 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -110,11 +110,6 @@ __rte_internal
 void
 dpaa2_free_dq_storage(struct queue_storage_info_t *q_storage);
 
-/* free the enqueue response descriptors */
-__rte_internal
-uint32_t
-dpaa2_free_eq_descriptors(void);
-
 /**
  * Allocate a DPIO and configure its stashing destination before interrupts.
  *
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 945291253b..b231a96348 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -10,6 +10,10 @@
 
 #include <rte_compat.h>
 #include <rte_bitset.h>
+#include <rte_malloc.h>
+#include <rte_mbuf.h>
+#include <rte_pause.h>
+#include <rte_ring.h>
 #include <rte_stdatomic.h>
 #include <rte_eventdev.h>
 #include <dpaax_iova_table.h>
@@ -34,7 +38,9 @@
 
 /* Maximum number of slots available in TX ring */
 #define MAX_TX_RING_SLOTS			32
-#define MAX_EQ_RESP_ENTRIES			(MAX_TX_RING_SLOTS + 1)
+#define DPAA2_EQRESP_MAX_ENTRIES		(MAX_TX_RING_SLOTS * 4)
+#define DPAA2_EQRESP_NO_SLOT		UINT16_MAX
+#define DPAA2_EQRESP_ENQUEUE_ERR_FMT	"DPAA2 EQRESP ring %s enqueue failed (%d)"
 
 /* Maximum number of slots available in EQCR */
 #define DPAA2_EQCR_RING_SIZE		8
@@ -55,9 +61,11 @@
 
 /* Flag to determine an ordered queue mbuf */
 #define DPAA2_ENQUEUE_FLAG_ORP		(1ULL << 30)
+#define DPAA2_EQCR_STRICT_SHIFT		29
+#define DPAA2_EQCR_STRICT_MASK		(1U << DPAA2_EQCR_STRICT_SHIFT)
 /* ORP ID shift and mask */
 #define DPAA2_EQCR_OPRID_SHIFT		16
-#define DPAA2_EQCR_OPRID_MASK		0x3FFF0000
+#define DPAA2_EQCR_OPRID_MASK		0x1FFF0000
 /* Sequence number shift and mask */
 #define DPAA2_EQCR_SEQNUM_SHIFT		0
 #define DPAA2_EQCR_SEQNUM_MASK		0x0000FFFF
@@ -158,13 +166,6 @@ dpaa2_orp_config_helper(struct opr_cfg *ocfg, bool strict, uint32_t svr_family)
 	ocfg->oloe = strict ? 0 : 1;
 }
 
-struct dpaa2_queue;
-
-struct eqresp_metadata {
-	struct dpaa2_queue *dpaa2_q;
-	struct rte_mempool *mp;
-};
-
 #define DPAA2_PORTAL_DEQUEUE_DEPTH	32
 struct dpaa2_portal_dqrr {
 	struct rte_mbuf *mbuf[DPAA2_PORTAL_DEQUEUE_DEPTH];
@@ -179,10 +180,6 @@ struct dpaa2_dpio_dev {
 	uint16_t index; /**< Index of a instance in the list */
 	RTE_ATOMIC(uint16_t) ref_count;
 		/**< How many thread contexts are sharing this.*/
-	uint16_t eqresp_ci;
-	uint16_t eqresp_pi;
-	struct qbman_result *eqresp;
-	struct eqresp_metadata *eqresp_meta;
 	struct fsl_mc_io *dpio; /** handle to DPIO portal object */
 	uint16_t token;
 	struct qbman_swp *sw_portal; /** SW portal object */
@@ -228,6 +225,38 @@ dpaa2_dq_atomic_save(const struct qbman_result *dq, struct rte_mbuf *mbuf,
 	held->dqrr_size++;
 }
 
+#define DPAA2_SEQN_SET_ORP(seqn, orpid, seqnum) do { \
+	(seqn) = DPAA2_ENQUEUE_FLAG_ORP; \
+	(seqn) |= (uint32_t)(orpid) << DPAA2_EQCR_OPRID_SHIFT; \
+	(seqn) |= (uint32_t)(seqnum) << DPAA2_EQCR_SEQNUM_SHIFT; \
+} while (0)
+
+#define DPAA2_SEQN_GET_ORP(seqn, orpid, seqnum) do { \
+	(orpid) = ((seqn) & DPAA2_EQCR_OPRID_MASK) >> DPAA2_EQCR_OPRID_SHIFT; \
+	(seqnum) = ((seqn) & DPAA2_EQCR_SEQNUM_MASK) >> DPAA2_EQCR_SEQNUM_SHIFT; \
+} while (0)
+
+static __rte_always_inline void
+dpaa2_mbuf_seq_order_set(struct rte_mbuf *mbuf, uint32_t orpid, uint32_t seqnum,
+	bool strict)
+{
+	struct dpaa2_seq_t *seq = dpaa2_seq(mbuf);
+
+	DPAA2_SEQN_SET_ORP(seq->seqn, orpid, seqnum);
+	if (strict)
+		seq->seqn |= DPAA2_EQCR_STRICT_MASK;
+	seq->seq_dpio_dq = NULL;
+	seq->generation = 0;
+}
+
+static __rte_always_inline void
+dpaa2_dq_order_save(const struct qbman_result *dq, struct rte_mbuf *mbuf,
+	enum dpaa2_queue_order_type order_type)
+{
+	dpaa2_mbuf_seq_order_set(mbuf, qbman_result_DQ_odpid(dq),
+		qbman_result_DQ_seqnum(dq), order_type == DPAA2_QUEUE_STRICT_ORP_ORDER);
+}
+
 static __rte_always_inline uint32_t
 dpaa2_eq_atomic_flags(const struct rte_mbuf *mbuf,
 	const struct dpaa2_seq_t *seq, const struct dpaa2_dpio_dev *dpio)
@@ -323,10 +352,18 @@ struct queue_storage_info_t {
 	uint8_t last_num_pkts;
 };
 
-struct dpaa2_queue;
+typedef struct rte_mbuf *dpaa2_eqresp_cb(const struct qbman_fd *fd, void *txq);
+
+/* Supply the logger at the call site rather than storing it in shared queue state. */
+typedef void dpaa2_eqresp_log_error_t(const char *ring_name, int ret);
 
-typedef void (dpaa2_queue_cb_eqresp_free_t)(uint16_t eqresp_ci,
-					struct dpaa2_queue *dpaa2_q);
+struct dpaa2_queue_eq_resp {
+	struct qbman_result *pool;
+	uint16_t pool_len;
+	struct rte_ring *free_ring;
+	struct rte_ring *pending_ring;
+	dpaa2_eqresp_cb *cb;
+};
 
 struct dpaa2_queue_napi {
 	struct dpaa2_dpcon_dev *dpcon;		/*!< notif channel, NULL = napi off */
@@ -406,7 +443,7 @@ struct __rte_cache_aligned dpaa2_queue {
 		struct qbman_result *cscn;
 	};
 	struct dpaa2_event_ctx event_ctx;
-	dpaa2_queue_cb_eqresp_free_t *cb_eqresp_free;
+	struct dpaa2_queue_eq_resp eq_resp;
 	struct dpaa2_bp_info *bp_array;
 	/*to store tx_conf_queue corresponding to tx_queue*/
 	struct dpaa2_queue *tx_conf_queue;
@@ -711,6 +748,192 @@ dpaa2_mem_va_to_iova_check(void *va, uint64_t size)
 #define DPAA2_IOVA_TO_VADDR_AND_CHECK(_iova, size) \
 	rte_fslmc_cold_mem_iova_to_vaddr(_iova, size)
 
+static __rte_always_inline int
+dpaa2_queue_eqresp_create(struct dpaa2_queue *queue, dpaa2_eqresp_cb *cb)
+{
+	struct dpaa2_queue_eq_resp *eq_resp = &queue->eq_resp;
+	struct rte_ring *free_ring, *pending_ring;
+	struct qbman_result *pool;
+	ssize_t ring_size;
+	size_t pool_size;
+	uint16_t i;
+	int ret;
+
+	ring_size = rte_ring_get_memsize(DPAA2_EQRESP_MAX_ENTRIES);
+	if (ring_size < 0)
+		return (int)ring_size;
+	pool_size = RTE_ALIGN_CEIL(DPAA2_EQRESP_MAX_ENTRIES * sizeof(*pool),
+		RTE_CACHE_LINE_SIZE);
+	pool = rte_zmalloc(NULL, pool_size + 2 * (size_t)ring_size, RTE_CACHE_LINE_SIZE);
+	if (!pool)
+		return -ENOMEM;
+	free_ring = (void *)((char *)pool + pool_size);
+	pending_ring = (void *)((char *)free_ring + ring_size);
+	ret = rte_ring_init(free_ring, "dpaa2_eqresp_free", DPAA2_EQRESP_MAX_ENTRIES, 0);
+	if (ret)
+		goto err;
+	ret = rte_ring_init(pending_ring, "dpaa2_eqresp_pending", DPAA2_EQRESP_MAX_ENTRIES, 0);
+	if (ret)
+		goto err;
+	for (i = 0; i < rte_ring_get_capacity(free_ring); i++) {
+		ret = rte_ring_enqueue(free_ring, &pool[i]);
+		if (ret)
+			goto err;
+	}
+	eq_resp->pool = pool;
+	eq_resp->pool_len = DPAA2_EQRESP_MAX_ENTRIES;
+	eq_resp->free_ring = free_ring;
+	eq_resp->pending_ring = pending_ring;
+	eq_resp->cb = cb;
+	return 0;
+err:
+	rte_free(pool);
+	return ret;
+}
+
+/* One locally owned slot leaves room in either ring. */
+static __rte_always_inline void
+dpaa2_eqresp_put(struct dpaa2_queue_eq_resp *eq_resp,
+	struct qbman_result *eqresp, bool pending, dpaa2_eqresp_log_error_t *log_error)
+{
+	struct rte_ring *ring = pending ? eq_resp->pending_ring : eq_resp->free_ring;
+	int ret;
+
+	ret = rte_ring_enqueue(ring, eqresp);
+	if (unlikely(ret && log_error))
+		log_error(ring->name, ret);
+}
+
+/* Publish after the caller has finished its FD/mbuf bookkeeping. */
+static __rte_always_inline void
+dpaa2_eqresp_finish(struct dpaa2_queue *queue, uint16_t slot, bool submitted,
+	dpaa2_eqresp_log_error_t *log_error)
+{
+	if (slot != DPAA2_EQRESP_NO_SLOT)
+		dpaa2_eqresp_put(&queue->eq_resp, &queue->eq_resp.pool[slot], submitted, log_error);
+}
+
+static __rte_always_inline void
+dpaa2_enq_rsp_process(struct dpaa2_queue *queue, uint16_t max_entries,
+	dpaa2_eqresp_log_error_t *log_error)
+{
+	struct dpaa2_queue_eq_resp *eq_resp = &queue->eq_resp;
+	struct qbman_result *eqresp;
+	struct rte_mbuf *to_free[MAX_TX_RING_SLOTS], *m;
+	struct qbman_fd fd;
+	dpaa2_eqresp_cb *cb;
+	uint16_t free_count = 0;
+	void *entry;
+
+	if (!eq_resp->pool_len)
+		return;
+	max_entries = RTE_MIN(max_entries, rte_ring_count(eq_resp->pending_ring));
+	while (max_entries) {
+		entry = NULL;
+		if (rte_ring_dequeue(eq_resp->pending_ring, &entry) || !entry)
+			break;
+		eqresp = entry;
+		max_entries--;
+		if (!qbman_result_eqresp_rspid(eqresp)) {
+			dpaa2_eqresp_put(eq_resp, eqresp, true, log_error);
+			continue;
+		}
+		cb = NULL;
+		if (qbman_result_eqresp_rc(eqresp) && eq_resp->cb) {
+			fd = *qbman_result_eqresp_fd(eqresp);
+			cb = eq_resp->cb;
+		}
+		qbman_result_eqresp_set_rspid(eqresp, 0);
+		dpaa2_eqresp_put(eq_resp, eqresp, false, log_error);
+		if (cb) {
+			m = cb(&fd, queue);
+			if (m) {
+				to_free[free_count++] = m;
+				if (free_count == MAX_TX_RING_SLOTS) {
+					rte_pktmbuf_free_bulk(to_free, free_count);
+					free_count = 0;
+				}
+			}
+		}
+	}
+	if (free_count)
+		rte_pktmbuf_free_bulk(to_free, free_count);
+}
+
+/* Producers must be quiesced; a timeout retains DMA-targeted storage. */
+static __rte_always_inline int
+dpaa2_queue_eqresp_free(struct dpaa2_queue *queue, dpaa2_eqresp_log_error_t *log_error)
+{
+	struct dpaa2_queue_eq_resp *eq_resp = &queue->eq_resp;
+	uint32_t retry;
+
+	if (!eq_resp->pool)
+		return 0;
+	for (retry = 0; retry < DPAA2_MAX_TX_RETRY_COUNT; retry++) {
+		dpaa2_enq_rsp_process(queue, eq_resp->pool_len, log_error);
+		if (rte_ring_count(eq_resp->free_ring) == eq_resp->pool_len - 1U) {
+			rte_free(eq_resp->pool);
+			eq_resp->pool = NULL;
+			eq_resp->pool_len = 0;
+			eq_resp->free_ring = NULL;
+			eq_resp->pending_ring = NULL;
+			return 0;
+		}
+		rte_pause();
+	}
+	return -ETIMEDOUT;
+}
+
+static __rte_always_inline int
+dpaa2_eq_set_order_desc(struct dpaa2_queue *txq, uint32_t seqn,
+	struct qbman_eq_desc *eqdesc, uint16_t *response_slot)
+{
+	struct dpaa2_queue_eq_resp *eq_resp = &txq->eq_resp;
+	struct qbman_result *eqresp;
+	uint16_t orpid, seqnum;
+	bool strict = !!(seqn & DPAA2_EQCR_STRICT_MASK);
+	void *entry;
+
+	DPAA2_SEQN_GET_ORP(seqn, orpid, seqnum);
+	qbman_eq_desc_set_fq(eqdesc, txq->fqid);
+	qbman_eq_desc_set_orp(eqdesc, strict ? 1 : 0, orpid, seqnum, 0);
+	if (!strict) {
+		qbman_eq_desc_set_response(eqdesc, 0, 0);
+		return 0;
+	}
+	if (!response_slot || !eq_resp->pool_len)
+		return -EINVAL;
+	if (rte_ring_dequeue(eq_resp->free_ring, &entry))
+		return -EBUSY;
+	eqresp = entry;
+	*response_slot = eqresp - eq_resp->pool;
+	qbman_eq_desc_set_response(eqdesc, DPAA2_VADDR_TO_IOVA(eqresp), 1);
+	qbman_eq_desc_set_token(eqdesc, 1);
+	return 0;
+}
+
+static __rte_always_inline int
+dpaa2_set_enqueue_desc(struct dpaa2_queue *txq, uint32_t seqn,
+	struct qbman_eq_desc *eqdesc, uint32_t dca_flags, uint16_t *response_slot)
+{
+	int ret;
+
+	qbman_eq_desc_clear(eqdesc);
+	if (response_slot)
+		*response_slot = DPAA2_EQRESP_NO_SLOT;
+	if (seqn & DPAA2_ENQUEUE_FLAG_ORP) {
+		ret = dpaa2_eq_set_order_desc(txq, seqn, eqdesc, response_slot);
+		if (ret)
+			return ret;
+	} else {
+		qbman_eq_desc_set_no_orp(eqdesc, DPAA2_EQ_RESP_ERR_FQ);
+		qbman_eq_desc_set_fq(eqdesc, txq->fqid);
+	}
+	if (dca_flags)
+		qbman_eq_desc_set_dca(eqdesc, 1, dca_flags & QBMAN_EQCR_DCA_IDXMASK, 0);
+	return 0;
+}
+
 static __rte_always_inline
 bool check_swp_active_dqs(struct dpaa2_dpio_dev *dpio)
 {
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index 56cb66ce4a..ee6f80895c 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -1509,44 +1509,9 @@ build_sec_fd(struct rte_crypto_op *op,
 }
 
 static void
-dpaa2_sec_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
-	struct rte_mbuf *m, struct qbman_eq_desc *eqdesc)
+dpaa2_sec_eqresp_log_error(const char *ring_name, int ret)
 {
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
-	struct eqresp_metadata *eqresp_meta;
-	struct dpaa2_sec_dev_private *priv = dpaa2_q->crypto_data->dev_private;
-	uint16_t orpid, seqnum;
-	uint32_t dca_flags;
-
-	if (*dpaa2_seqn(m) & DPAA2_ENQUEUE_FLAG_ORP) {
-		orpid = (*dpaa2_seqn(m) & DPAA2_EQCR_OPRID_MASK) >>
-			DPAA2_EQCR_OPRID_SHIFT;
-		seqnum = (*dpaa2_seqn(m) & DPAA2_EQCR_SEQNUM_MASK) >>
-			DPAA2_EQCR_SEQNUM_SHIFT;
-
-		if (!priv->en_loose_ordered) {
-			qbman_eq_desc_set_orp(eqdesc, 1, orpid, seqnum, 0);
-			qbman_eq_desc_set_response(eqdesc,
-				DPAA2_VADDR_TO_IOVA(&dpio_dev->eqresp[dpio_dev->eqresp_pi]), 1);
-			qbman_eq_desc_set_token(eqdesc, 1);
-
-			eqresp_meta = &dpio_dev->eqresp_meta[dpio_dev->eqresp_pi];
-			eqresp_meta->dpaa2_q = dpaa2_q;
-			eqresp_meta->mp = m->pool;
-
-			dpio_dev->eqresp_pi + 1 < MAX_EQ_RESP_ENTRIES ?
-				dpio_dev->eqresp_pi++ : (dpio_dev->eqresp_pi = 0);
-		} else {
-			qbman_eq_desc_set_orp(eqdesc, 0, orpid, seqnum, 0);
-		}
-	} else {
-		qbman_eq_desc_set_no_orp(eqdesc, DPAA2_EQ_RESP_ERR_FQ);
-		dca_flags = dpaa2_eq_atomic_flags(m, dpaa2_seq(m), dpio_dev);
-		if (dca_flags) {
-			qbman_eq_desc_set_dca(eqdesc, 1,
-				dca_flags & QBMAN_EQCR_DCA_IDXMASK, 0);
-		}
-	}
+	DPAA2_SEC_ERR(DPAA2_EQRESP_ENQUEUE_ERR_FMT, ring_name, ret);
 }
 
 static uint16_t
@@ -1554,16 +1519,15 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 	uint16_t nb_ops)
 {
 	/* Function to transmit the frames to given device and VQ*/
-	uint32_t loop;
 	int32_t ret;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	uint32_t frames_to_send, num_free_eq, retry_count, dca_flags[MAX_TX_RING_SLOTS];
+	uint32_t frames_to_send, retry_count, loop, sent, finish;
+	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	struct dpaa2_sec_qp *dpaa2_qp = qp;
 	struct qbman_swp *swp;
-	uint16_t num_tx = 0, bpid, response_pi[MAX_TX_RING_SLOTS];
+	uint16_t num_tx = 0, bpid, response_slot[MAX_TX_RING_SLOTS];
 	struct rte_mempool *mb_pool;
-	struct dpaa2_sec_dev_private *priv = dpaa2_qp->tx_vq.crypto_data->dev_private;
 	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
 	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
 	bool build_failed;
@@ -1588,33 +1552,17 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 	while (nb_ops) {
 		build_failed = false;
 		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
-		num_free_eq = 0;
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			mbufs[loop] = (*ops)->sym->m_src;
-			if (!priv->en_loose_ordered &&
-				(*dpaa2_seqn(mbufs[loop]) & DPAA2_ENQUEUE_FLAG_ORP)) {
-				if (!num_free_eq)
-					num_free_eq = dpaa2_free_eq_descriptors();
-				if (!num_free_eq) {
-					build_failed = true;
-					break;
-				}
-				num_free_eq--;
-			}
-			response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
+			dpaa2_enq_rsp_process(&dpaa2_qp->tx_vq, 1, dpaa2_sec_eqresp_log_error);
 			dca_flags[loop] = dpaa2_eq_atomic_flags(mbufs[loop],
 				dpaa2_seq(mbufs[loop]), DPAA2_PER_LCORE_DPIO);
-			/*Prepare enqueue descriptor*/
-			qbman_eq_desc_clear(&eqdesc[loop]);
-			qbman_eq_desc_set_fq(&eqdesc[loop], dpaa2_qp->tx_vq.fqid);
-
-			if (*dpaa2_seqn(mbufs[loop]) &
-				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA)) {
-				dpaa2_sec_set_enqueue_descriptor(&dpaa2_qp->tx_vq,
-					(*ops)->sym->m_src, &eqdesc[loop]);
-			} else {
-				qbman_eq_desc_set_no_orp(&eqdesc[loop], DPAA2_EQ_RESP_ERR_FQ);
+			ret = dpaa2_set_enqueue_desc(&dpaa2_qp->tx_vq, *dpaa2_seqn(mbufs[loop]),
+				&eqdesc[loop], dca_flags[loop], &response_slot[loop]);
+			if (ret) {
+				build_failed = true;
+				break;
 			}
 
 			/*Clear the unused FD fields before sending*/
@@ -1628,13 +1576,16 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 			if (ret) {
 				DPAA2_SEC_ERR("FD build failed: %d", ret);
 				free_fle(&fd_arr[loop], dpaa2_qp);
-				DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
 				build_failed = true;
 				break;
 			}
 			ops++;
 		}
 
+		if (loop < frames_to_send) {
+			dpaa2_eqresp_finish(&dpaa2_qp->tx_vq, response_slot[loop], false,
+				dpaa2_sec_eqresp_log_error);
+		}
 		frames_to_send = loop;
 		loop = 0;
 		retry_count = 0;
@@ -1649,15 +1600,20 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 			if (unlikely(ret <= 0)) {
 				retry_count++;
 				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+					sent = loop;
 					num_tx += loop;
 					nb_ops -= loop;
 					DPAA2_SEC_ERR("Enqueue made no progress");
-					DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
 					/* freeing the fle buffers */
 					while (loop < frames_to_send) {
 						free_fle(&fd_arr[loop], dpaa2_qp);
 						loop++;
 					}
+					for (finish = 0; finish < frames_to_send; finish++) {
+						dpaa2_eqresp_finish(&dpaa2_qp->tx_vq,
+							response_slot[finish], finish < sent,
+							dpaa2_sec_eqresp_log_error);
+					}
 					goto skip_tx;
 				}
 			} else {
@@ -1666,6 +1622,10 @@ dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
 			}
 		}
 
+		for (finish = 0; finish < frames_to_send; finish++) {
+			dpaa2_eqresp_finish(&dpaa2_qp->tx_vq, response_slot[finish],
+				true, dpaa2_sec_eqresp_log_error);
+		}
 		num_tx += loop;
 		nb_ops -= loop;
 		if (build_failed)
@@ -1977,22 +1937,19 @@ dpaa2_sec_dump(struct rte_crypto_op *op, FILE *f)
 
 }
 
-static void
-dpaa2_sec_free_eqresp_buf(uint16_t eqresp_ci,
-			  struct dpaa2_queue *dpaa2_q)
+static struct rte_mbuf *
+dpaa2_sec_eqresp_cb(const struct qbman_fd *fd, void *queue)
 {
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
+	struct dpaa2_queue *dpaa2_q = queue;
 	struct rte_crypto_op *op;
-	struct qbman_fd *fd;
 	struct dpaa2_sec_qp *dpaa2_qp;
 
 	dpaa2_qp = container_of(dpaa2_q, struct dpaa2_sec_qp, tx_vq);
-	fd = qbman_result_eqresp_fd(&dpio_dev->eqresp[eqresp_ci]);
 	op = dpaa2_sec_fd_to_mbuf(fd, dpaa2_qp);
 	/* Instead of freeing, enqueue it to the sec tx queue (sec->core)
 	 * after setting an error in FD. But this will have performance impact.
 	 */
-	rte_pktmbuf_free(op->sym->m_src);
+	return op->sym->m_src;
 }
 
 static uint16_t
@@ -2105,6 +2062,7 @@ dpaa2_sec_queue_pair_release(struct rte_cryptodev *dev, uint16_t queue_pair_id)
 {
 	struct dpaa2_sec_qp *qp =
 		(struct dpaa2_sec_qp *)dev->data->queue_pairs[queue_pair_id];
+	int ret;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -2112,6 +2070,12 @@ dpaa2_sec_queue_pair_release(struct rte_cryptodev *dev, uint16_t queue_pair_id)
 		DPAA2_SEC_ERR("Detach queue pair %u before release", queue_pair_id);
 		return -EBUSY;
 	}
+	ret = dpaa2_queue_eqresp_free(&qp->tx_vq, dpaa2_sec_eqresp_log_error);
+	if (ret) {
+		DPAA2_SEC_ERR("QP %u: EQRESP cleanup failed: %d; retaining resources",
+			queue_pair_id, ret);
+		return ret;
+	}
 	dpaa2_queue_storage_free(&qp->rx_vq, 1);
 	rte_mempool_free(qp->fle_pool);
 	rte_free(qp);
@@ -2172,11 +2136,10 @@ dpaa2_sec_queue_pair_setup(struct rte_cryptodev *dev, uint16_t qp_id,
 	retcode = dpaa2_queue_storage_alloc((&qp->rx_vq), 1);
 	if (retcode) {
 		dpaa2_queue_storage_free((&qp->rx_vq), 1);
+		rte_free(qp);
 		return retcode;
 	}
 
-	dev->data->queue_pairs[qp_id] = qp;
-
 	snprintf(str, sizeof(str), "sec_fle_pool_p%d_%d_%d",
 			getpid(), dev->data->dev_id, qp_id);
 	qp->fle_pool = rte_mempool_create((const char *)str,
@@ -2187,13 +2150,30 @@ dpaa2_sec_queue_pair_setup(struct rte_cryptodev *dev, uint16_t qp_id,
 			SOCKET_ID_ANY, MEMPOOL_F_SP_PUT | MEMPOOL_F_SC_GET);
 	if (!qp->fle_pool) {
 		DPAA2_SEC_ERR("Mempool (%s) creation failed", str);
+		dpaa2_queue_storage_free((&qp->rx_vq), 1);
+		rte_free(qp);
 		return -ENOMEM;
 	}
 
+	retcode = dpaa2_queue_eqresp_create(&qp->tx_vq, dpaa2_sec_eqresp_cb);
+	if (retcode) {
+		rte_mempool_free(qp->fle_pool);
+		dpaa2_queue_storage_free((&qp->rx_vq), 1);
+		rte_free(qp);
+		return retcode;
+	}
 	cfg.dest_cfg.dest_type = DPSECI_DEST_NONE;
-	retcode = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token,
-				      qp_id, &cfg);
-	return retcode;
+	retcode = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token, qp_id, &cfg);
+	if (retcode) {
+		/* The unpublished QP cannot have submitted a response. */
+		(void)dpaa2_queue_eqresp_free(&qp->tx_vq, dpaa2_sec_eqresp_log_error);
+		rte_mempool_free(qp->fle_pool);
+		dpaa2_queue_storage_free((&qp->rx_vq), 1);
+		rte_free(qp);
+		return retcode;
+	}
+	dev->data->queue_pairs[qp_id] = qp;
+	return 0;
 }
 
 /** Returns the size of the aesni gcm session structure */
@@ -4087,13 +4067,35 @@ dpaa2_sec_dev_stop(struct rte_cryptodev *dev)
 	}
 }
 
+static int
+dpaa2_sec_free_eqresp(const struct rte_cryptodev *dev)
+{
+	struct dpaa2_sec_qp *qp;
+	uint16_t i;
+	int ret;
+
+	if (!dev->data->queue_pairs)
+		return 0;
+	for (i = 0; i < dev->data->nb_queue_pairs; i++) {
+		qp = dev->data->queue_pairs[i];
+		if (!qp)
+			continue;
+		ret = dpaa2_queue_eqresp_free(&qp->tx_vq, dpaa2_sec_eqresp_log_error);
+		if (ret) {
+			DPAA2_SEC_ERR("QP %u: EQRESP cleanup failed: %d", i, ret);
+			return ret;
+		}
+	}
+	return 0;
+}
+
 static int
 dpaa2_sec_dev_close(struct rte_cryptodev *dev)
 {
 	PMD_INIT_FUNC_TRACE();
 
 	if (dpaa2_sec_all_qp_unattached(dev))
-		return 0;
+		return dpaa2_sec_free_eqresp(dev);
 
 	return -EBUSY;
 }
@@ -4239,19 +4241,15 @@ dpaa2_sec_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	struct rte_crypto_op *crypto_op;
 	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
 	struct dpaa2_sec_qp *qp;
+	const struct dpaa2_sec_dev_private *priv = rxq->crypto_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	qp = container_of(rxq, struct dpaa2_sec_qp, rx_vq);
 	dpaa2_event_header_set_from_ctx(ev_ctx, ev, RTE_EVENT_TYPE_CRYPTODEV);
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
 
-	*dpaa2_seqn(crypto_op->sym->m_src) = DPAA2_ENQUEUE_FLAG_ORP;
-	dpaa2_seq(crypto_op->sym->m_src)->seq_dpio_dq = NULL;
-	dpaa2_seq(crypto_op->sym->m_src)->generation = 0;
-	*dpaa2_seqn(crypto_op->sym->m_src) |= qbman_result_DQ_odpid(dq) <<
-		DPAA2_EQCR_OPRID_SHIFT;
-	*dpaa2_seqn(crypto_op->sym->m_src) |= qbman_result_DQ_seqnum(dq) <<
-		DPAA2_EQCR_SEQNUM_SHIFT;
+	dpaa2_dq_order_save(dq, crypto_op->sym->m_src, priv->en_loose_ordered ?
+		DPAA2_QUEUE_LOOSE_ORP_ORDER : DPAA2_QUEUE_STRICT_ORP_ORDER);
 
 	qbman_swp_dqrr_consume(swp, dq);
 	ev->event_ptr = crypto_op;
@@ -4351,8 +4349,6 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 		return ret;
 	}
 
-	if (enable_orp)
-		qp->tx_vq.cb_eqresp_free = dpaa2_sec_free_eqresp_buf;
 	ctx->order_type = order_type;
 	ctx->event_owner = event_owner;
 	ctx->attached = true;
@@ -4491,6 +4487,9 @@ dpaa2_sec_uninit(const struct rte_cryptodev *dev)
 	 */
 
 	/*Close the device at underlying layer*/
+	ret = dpaa2_sec_free_eqresp(dev);
+	if (ret)
+		return ret;
 	ret = dpseci_close(dpseci, CMD_PRI_LOW, priv->token);
 	if (ret) {
 		DPAA2_SEC_ERR("Failure closing dpseci device: err(%d)", ret);
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index e637da6d02..17a62bcd3d 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -2182,7 +2182,7 @@ dpaa2_eventdev_txa_enqueue_common(void *port,
 				done = fp_ops->tx_pkt_burst(fp_ops->txq.data[qid], m, burst);
 			}
 		} else {
-			done = dpaa2_dev_tx_multi_txq_ordered(txq, m, burst);
+			done = dpaa2_dev_tx_multi_txq_ordered(txq, m, burst, false);
 		}
 		for (i = 0; i < done; i++)
 			dpaa2_eventdev_release_context(dpio, held_index[i]);
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 970d86a8d8..e8f3d8e05d 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -5,6 +5,7 @@
 #include <errno.h>
 #include <unistd.h>
 
+#include <rte_byteorder.h>
 #include <rte_stdatomic.h>
 #include <rte_common.h>
 #include <rte_cycles.h>
@@ -164,6 +165,105 @@ test_event_queue_order_plans(void)
 	return 0;
 }
 
+static int
+test_ordered_seq_metadata(void)
+{
+	const enum dpaa2_queue_order_type modes[] = {
+		DPAA2_QUEUE_STRICT_ORP_ORDER,
+		DPAA2_QUEUE_LOOSE_ORP_ORDER,
+	};
+	struct rte_mbuf packet = {0};
+	struct qbman_result dq = {0};
+	struct dpaa2_queue txq = {0};
+	struct qbman_eq_desc desc;
+	uint16_t orpid, seqnum, response_slot;
+	uint32_t i, seqn;
+	int ret;
+
+	dq.dq.stat = QBMAN_DQ_STAT_VALIDFRAME | QBMAN_DQ_STAT_ODPVALID;
+	dq.dq.oprid = rte_cpu_to_le_16(0x1FFF);
+	dq.dq.seqnum = rte_cpu_to_le_16(UINT16_MAX);
+	for (i = 0; i < RTE_DIM(modes); i++) {
+		dpaa2_dq_order_save(&dq, &packet, modes[i]);
+		seqn = *dpaa2_seqn(&packet);
+		DPAA2_SEQN_GET_ORP(seqn, orpid, seqnum);
+		RTE_TEST_ASSERT_EQUAL(orpid, 0x1FFF, "Strict mode corrupted the ORP ID");
+		RTE_TEST_ASSERT_EQUAL(seqnum, UINT16_MAX, "Strict mode corrupted the sequence");
+		RTE_TEST_ASSERT_EQUAL(!!(seqn & DPAA2_EQCR_STRICT_MASK),
+			modes[i] == DPAA2_QUEUE_STRICT_ORP_ORDER, "Incorrect source ORP mode");
+		qbman_eq_desc_clear(&desc);
+		ret = dpaa2_eq_set_order_desc(&txq, seqn, &desc, &response_slot);
+		RTE_TEST_ASSERT_EQUAL(ret,
+			modes[i] == DPAA2_QUEUE_STRICT_ORP_ORDER ? -EINVAL : 0,
+			"Response mode did not follow the source sequence");
+		ret = dpaa2_set_enqueue_desc(&txq, seqn, &desc, 0, NULL);
+		RTE_TEST_ASSERT_EQUAL(ret,
+			modes[i] == DPAA2_QUEUE_STRICT_ORP_ORDER ? -EINVAL : 0,
+			"Strict response ownership was accepted without a slot output");
+	}
+	return 0;
+}
+
+static void
+dpaa2_eventdev_eqresp_log_error(const char *ring_name, int ret)
+{
+	DPAA2_EVENTDEV_ERR(DPAA2_EQRESP_ENQUEUE_ERR_FMT, ring_name, ret);
+}
+
+static int
+test_ordered_response_slots(void)
+{
+	struct dpaa2_queue queue = {0};
+	struct qbman_eq_desc desc;
+	uint16_t slot;
+	uint32_t seqn;
+	int ret, result = 0;
+
+	ret = dpaa2_queue_eqresp_create(&queue, NULL);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Response pool creation failed");
+	DPAA2_SEQN_SET_ORP(seqn, 1, 7);
+	seqn |= DPAA2_EQCR_STRICT_MASK;
+	ret = dpaa2_set_enqueue_desc(&queue, seqn, &desc, 0, &slot);
+	if (ret || slot >= queue.eq_resp.pool_len) {
+		DPAA2_EVENTDEV_ERR("Response reservation failed: %d", ret);
+		result = -1;
+		goto out;
+	}
+	dpaa2_eqresp_finish(&queue, slot, false, dpaa2_eventdev_eqresp_log_error);
+	if (rte_ring_count(queue.eq_resp.free_ring) != queue.eq_resp.pool_len - 1U) {
+		DPAA2_EVENTDEV_ERR("Unsubmitted response slot was not returned");
+		result = -1;
+		goto out;
+	}
+	ret = dpaa2_set_enqueue_desc(&queue, seqn, &desc, 0, &slot);
+	if (ret || slot >= queue.eq_resp.pool_len) {
+		DPAA2_EVENTDEV_ERR("Second response reservation failed: %d", ret);
+		result = -1;
+		goto out;
+	}
+	dpaa2_eqresp_finish(&queue, slot, true, dpaa2_eventdev_eqresp_log_error);
+	dpaa2_enq_rsp_process(&queue, 1, dpaa2_eventdev_eqresp_log_error);
+	if (rte_ring_count(queue.eq_resp.pending_ring) != 1) {
+		DPAA2_EVENTDEV_ERR("Incomplete response was not retained");
+		result = -1;
+	}
+	qbman_result_eqresp_set_rspid(&queue.eq_resp.pool[slot], 1);
+	dpaa2_enq_rsp_process(&queue, 1, dpaa2_eventdev_eqresp_log_error);
+	if (rte_ring_count(queue.eq_resp.free_ring) != queue.eq_resp.pool_len - 1U) {
+		DPAA2_EVENTDEV_ERR("Completed response slot was not recycled");
+		result = -1;
+	}
+out:
+	ret = dpaa2_queue_eqresp_free(&queue, dpaa2_eventdev_eqresp_log_error);
+	if (ret) {
+		DPAA2_EVENTDEV_ERR("Test response cleanup failed: %d", ret);
+		/* This fixture never submits DMA to hardware. */
+		rte_free(queue.eq_resp.pool);
+		result = -1;
+	}
+	return result;
+}
+
 static int
 test_event_priority_mapping(void)
 {
@@ -2036,6 +2136,10 @@ test_eventdev_dpaa2(void)
 			test_atomic_seq_metadata);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_event_queue_order_plans);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_ordered_seq_metadata);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_ordered_response_slots);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_event_priority_mapping);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 3d8046742d..b31867ffc4 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -1678,7 +1678,7 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	uint16_t channel_id, flow_id;
 	struct dpni_queue_id qid;
 	uint32_t tc_id, tx_fqid;
-	int ret;
+	int ret, eqresp_free_ret;
 	uint64_t iova;
 
 	PMD_INIT_FUNC_TRACE();
@@ -1755,7 +1755,11 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 			return ret;
 		}
 	}
-	dpaa2_q->cb_eqresp_free = dpaa2_dev_free_eqresp_buf;
+	ret = dpaa2_queue_eqresp_create(dpaa2_q, dpaa2_dev_eqresp_cb);
+	if (ret) {
+		DPAA2_PMD_ERR("TX queue %u: eqresp create failed: %d", tx_queue_id, ret);
+		return ret;
+	}
 
 	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
 		tc_id = dpaa2_tx_conf_q->tc_index;
@@ -1771,7 +1775,7 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 			DPAA2_PMD_ERR("Set TC[%d].TX[%d] conf flow err=%d",
 				dpaa2_tx_conf_q->tc_index,
 				dpaa2_tx_conf_q->flow_id, ret);
-			return ret;
+			goto err_eqresp;
 		}
 
 		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
@@ -1780,13 +1784,20 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 				flow_id, &tx_conf_cfg, &qid);
 		if (ret) {
 			DPAA2_PMD_ERR("Error in getting LFQID err=%d", ret);
-			return ret;
+			goto err_eqresp;
 		}
 		dpaa2_tx_conf_q->fqid = qid.fqid;
 	}
 	dpaa2_q->fqid = tx_fqid;
 	dev->data->tx_queues[tx_queue_id] = dpaa2_q;
 	return 0;
+
+err_eqresp:
+	/* No enqueue path has observed this newly allocated pool. */
+	eqresp_free_ret = dpaa2_queue_eqresp_free(dpaa2_q, NULL);
+	if (eqresp_free_ret)
+		DPAA2_PMD_ERR("Failed(%d) to cleanup EQRESP of TXQ", eqresp_free_ret);
+	return ret;
 }
 
 static void
@@ -2249,6 +2260,18 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	ret = dpaa2_quiesce_rx_intr_queues(dev);
 	if (ret)
 		return ret;
+
+	if (priv->q_base) {
+		for (i = 0; i < priv->nb_tx_queues; i++) {
+			if (!priv->tx_vq[i])
+				continue;
+			ret = dpaa2_queue_eqresp_free(priv->tx_vq[i], NULL);
+			if (ret) {
+				DPAA2_PMD_ERR("Failed(%d) to cleanup EQRESP of TXQ.%d", i, ret);
+				return ret;
+			}
+		}
+	}
 	cleanup_ret = dpaa2_unregister_rx_intr(dev);
 	if (dev->intr_handle && priv->q_base)
 		rte_intr_free_epoll_fd(dev->intr_handle);
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 22dc257302..d7af815951 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -717,9 +717,9 @@ uint16_t dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs,
 			      uint16_t nb_pkts);
 __rte_internal
 uint16_t dpaa2_dev_tx_multi_txq_ordered(void **queue,
-		struct rte_mbuf **bufs, uint16_t nb_pkts);
+		struct rte_mbuf **bufs, uint16_t nb_pkts, bool same_q);
 
-void dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci, struct dpaa2_queue *dpaa2_q);
+struct rte_mbuf *dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *dpaa2_q);
 void dpaa2_flow_clean(struct rte_eth_dev *dev);
 uint16_t dpaa2_dev_tx_conf(void *queue)  __rte_unused;
 
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index c4e215bc0a..66746fcb7f 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -44,6 +44,12 @@ typedef void (*dpaa2_dev_rx_cb)(struct dpaa2_queue *rxq,
 	const struct qbman_fd *fd, struct qbman_fd *out_fd, struct rte_mbuf **mbuf);
 typedef void (*dpaa2_dev_dq_prefetch)(const struct qbman_result *dq);
 
+static void
+dpaa2_dev_eqresp_log_error(const char *ring_name, int ret)
+{
+	DPAA2_PMD_ERR(DPAA2_EQRESP_ENQUEUE_ERR_FMT, ring_name, ret);
+}
+
 static __rte_always_inline bool
 dpaa2_dev_rx_dedicated_ready(struct dpaa2_queue *rxq)
 {
@@ -1587,11 +1593,8 @@ dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
-	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
-	dpaa2_seq(ev->mbuf)->seq_dpio_dq = NULL;
-	dpaa2_seq(ev->mbuf)->generation = 0;
-	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_odpid(dq) << DPAA2_EQCR_OPRID_SHIFT;
-	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_seqnum(dq) << DPAA2_EQCR_SEQNUM_SHIFT;
+	dpaa2_dq_order_save(dq, ev->mbuf, priv->en_loose_ordered ?
+		DPAA2_QUEUE_LOOSE_ORP_ORDER : DPAA2_QUEUE_STRICT_ORP_ORDER);
 
 	qbman_swp_dqrr_consume(swp, dq);
 }
@@ -1715,16 +1718,13 @@ static void enable_tx_tstamp(struct qbman_fd *fd)
 				DPAA2_ANNOT_FAEAD_UPD;
 }
 
-void
-dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
-	struct dpaa2_queue *dpaa2_q __rte_unused)
+struct rte_mbuf *
+dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *dpaa2_q)
 {
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
-	struct qbman_fd *fd;
 	struct rte_mbuf *m;
 	void *v_addr;
 
-	fd = qbman_result_eqresp_fd(&dpio_dev->eqresp[eqresp_ci]);
+	RTE_SET_USED(dpaa2_q);
 
 	v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	m = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
@@ -1735,56 +1735,12 @@ dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)m),
 		(void **)&m, 1, 1);
 #endif
-	rte_pktmbuf_free_seg(m);
-}
-
-static __rte_always_inline struct dpaa2_queue *
-dpaa2_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
-			     struct rte_mbuf *m, uint32_t dca_flags,
-			     struct qbman_eq_desc *eqdesc)
-{
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
-	struct eqresp_metadata *eqresp_meta;
-	uint16_t orpid, seqnum;
-
-	qbman_eq_desc_clear(eqdesc);
-	if (*dpaa2_seqn(m) & DPAA2_ENQUEUE_FLAG_ORP) {
-		dpaa2_q = priv->tx_vq[0];
-		qbman_eq_desc_set_fq(eqdesc, dpaa2_q->fqid);
-		orpid = (*dpaa2_seqn(m) & DPAA2_EQCR_OPRID_MASK) >>
-			DPAA2_EQCR_OPRID_SHIFT;
-		seqnum = (*dpaa2_seqn(m) & DPAA2_EQCR_SEQNUM_MASK) >>
-			DPAA2_EQCR_SEQNUM_SHIFT;
-
-		if (!priv->en_loose_ordered) {
-			qbman_eq_desc_set_orp(eqdesc, 1, orpid, seqnum, 0);
-			qbman_eq_desc_set_response(eqdesc, (uint64_t)
-				DPAA2_VADDR_TO_IOVA(&dpio_dev->eqresp[
-				dpio_dev->eqresp_pi]), 1);
-			qbman_eq_desc_set_token(eqdesc, 1);
-
-			eqresp_meta = &dpio_dev->eqresp_meta[
-				dpio_dev->eqresp_pi];
-			eqresp_meta->dpaa2_q = dpaa2_q;
-			eqresp_meta->mp = m->pool;
-
-			dpio_dev->eqresp_pi + 1 < MAX_EQ_RESP_ENTRIES ?
-				dpio_dev->eqresp_pi++ :
-				(dpio_dev->eqresp_pi = 0);
-		} else {
-			qbman_eq_desc_set_orp(eqdesc, 0, orpid, seqnum, 0);
-		}
-	} else {
-		qbman_eq_desc_set_no_orp(eqdesc, DPAA2_EQ_RESP_ERR_FQ);
-		qbman_eq_desc_set_fq(eqdesc, dpaa2_q->fqid);
-		if (dca_flags) {
-			qbman_eq_desc_set_dca(eqdesc, 1,
-				dca_flags & QBMAN_EQCR_DCA_IDXMASK, 0);
-		}
-	}
-	return dpaa2_q;
+	/* S/G tails may be shared or already released; recycle only the container. */
+	m->next = NULL;
+	m->nb_segs = 1;
+	m->data_len = 0;
+	m->pkt_len = 0;
+	return m;
 }
 
 static __rte_always_inline int
@@ -1873,13 +1829,13 @@ dpaa2_dev_tx_free_sent_bufs(struct sw_buf_free *buf_to_free,
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_tx_multi_txq_ordered)
 uint16_t
 dpaa2_dev_tx_multi_txq_ordered(void **queue,
-	struct rte_mbuf **bufs, uint16_t nb_pkts)
+	struct rte_mbuf **bufs, uint16_t nb_pkts, bool same_q)
 {
 	/* Function to transmit the frames to multiple queues respectively.*/
 	uint32_t loop, retry_count;
 	int32_t ret;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	uint32_t frames_to_send, num_free_eq_desc = 0;
+	uint32_t frames_to_send, finish;
 	struct rte_mempool *mp;
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	struct dpaa2_queue *dpaa2_q[MAX_TX_RING_SLOTS];
@@ -1892,15 +1848,16 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
 	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
 	uint32_t dca_flags[MAX_TX_RING_SLOTS];
-	uint16_t response_pi[MAX_TX_RING_SLOTS];
+	uint16_t response_slot[MAX_TX_RING_SLOTS];
 	bool copied[MAX_TX_RING_SLOTS];
 #ifdef RTE_LIBRTE_IEEE1588
-	struct dpaa2_queue *sendq;
 	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
 	struct dpaa2_dev_priv *ts_priv;
 	uint32_t i;
 #endif
 
+	if (!nb_pkts)
+		return 0;
 	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
 	if (unlikely(!dpio)) {
 		DPAA2_PMD_ERR("Failed to allocate IO portal");
@@ -1908,26 +1865,20 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	}
 
 	frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
+	if (same_q)
+		dpaa2_enq_rsp_process(queue[0], frames_to_send, dpaa2_dev_eqresp_log_error);
 
 	for (loop = 0; loop < frames_to_send; loop++) {
-		response_pi[loop] = dpio->eqresp_pi;
 		mbufs[loop] = *bufs;
 		copied[loop] = false;
 		dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
 			dpaa2_seq(*bufs), dpio);
-		dpaa2_q[loop] = (struct dpaa2_queue *)queue[loop];
+		dpaa2_q[loop] = queue[loop];
 		eth_data = dpaa2_q[loop]->eth_data;
 		priv = eth_data->dev_private;
-		if (!priv->en_loose_ordered) {
-			if (*dpaa2_seqn(*bufs) & DPAA2_ENQUEUE_FLAG_ORP) {
-				if (!num_free_eq_desc) {
-					num_free_eq_desc = dpaa2_free_eq_descriptors();
-					if (!num_free_eq_desc)
-						goto send_frames;
-				}
-				num_free_eq_desc--;
-			}
-		}
+		if (!same_q)
+			dpaa2_enq_rsp_process(dpaa2_q[loop], 1, dpaa2_dev_eqresp_log_error);
+		response_slot[loop] = DPAA2_EQRESP_NO_SLOT;
 
 		DPAA2_PMD_DP_DEBUG("===> eth_data =%p, fqid =%d",
 				   eth_data, dpaa2_q[loop]->fqid);
@@ -1942,19 +1893,17 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		}
 
 		/* Prepare enqueue descriptor */
-#ifdef RTE_LIBRTE_IEEE1588
-		sendq =
-#endif
-		dpaa2_set_enqueue_descriptor(dpaa2_q[loop], *bufs,
-			dca_flags[loop], &eqdesc[loop]);
+		if (dpaa2_set_enqueue_desc(dpaa2_q[loop], *dpaa2_seqn(*bufs), &eqdesc[loop],
+			dca_flags[loop], &response_slot[loop]))
+			goto send_frames;
 #ifdef RTE_LIBRTE_IEEE1588
 		timestamp_queue[loop] = NULL;
 		if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-			if (!sendq->tx_conf_queue) {
+			if (!dpaa2_q[loop]->tx_conf_queue) {
 				DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
 				goto send_frames;
 			}
-			timestamp_queue[loop] = sendq->tx_conf_queue;
+			timestamp_queue[loop] = dpaa2_q[loop]->tx_conf_queue;
 		}
 #endif
 
@@ -1997,8 +1946,10 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	}
 
 send_frames:
-	if (loop < frames_to_send)
-		dpio->eqresp_pi = response_pi[loop];
+	if (loop < frames_to_send) {
+		dpaa2_eqresp_finish(dpaa2_q[loop], response_slot[loop], false,
+			dpaa2_dev_eqresp_log_error);
+	}
 	frames_to_send = loop;
 	loop = 0;
 	retry_count = 0;
@@ -2027,10 +1978,12 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		}
 	}
 
-	if (loop < frames_to_send)
-		dpio->eqresp_pi = response_pi[loop];
 	dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
 	dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
+	for (finish = 0; finish < frames_to_send; finish++) {
+		dpaa2_eqresp_finish(dpaa2_q[finish], response_slot[finish],
+			finish < loop, dpaa2_dev_eqresp_log_error);
+	}
 	return loop;
 }
 
@@ -2066,7 +2019,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
 		for (loop = 0; loop < frames_to_send; loop++)
 			mq[loop] = dpaa2_q;
-		sent = dpaa2_dev_tx_multi_txq_ordered(mq, bufs, frames_to_send);
+		sent = dpaa2_dev_tx_multi_txq_ordered(mq, bufs, frames_to_send, true);
 		num_tx += sent;
 		nb_pkts -= sent;
 		bufs += sent;
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B2F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=lQDDMTVR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 41FA242E84;
	Thu, 10 Dec 2026 13:30:19 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 300C742831
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 0A22760000B1;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_ty7EBra45I; Thu, 10 Dec 2026 13:30:00 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id AEF676000499;
 Thu, 10 Dec 2026 13:29:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com AEF676000499
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905800;
 bh=Bq4lYTHRATNxlZuzpfRb4PAvuqY3boeq0XIc1JS69VE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=lQDDMTVR1vtXWQuknSDIqLPlZA/IHFPmfq/TbkdGFUZu0FIX+yBsHfG5b4EgDSHMY
 WbygWU8c2/LcdFQlRpJQaEaGuMHI7eQZYh9BOwcgiDfAlquSK3vBivZ9lZFYcz7n3E
 04aHzGmwFdVchmPYZXLQznizempLUX+EpMDiNgtVU9S7wVuK5FO3Si7rwsuTHQhw0+
 qds57rxTXPo9ZXiKXXkH6WlmNhMXf52Osej3NyKspurLh74hQ1tvamptxHu3hOAaJp
 hmCiojhZhf8aDGDfjS6/v0L2LoA2o3TaEeGxASZdh62ADfiMehWTJ8Ci3+f1KcCXo0
 U6DzyA11gWPKg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 39F4718000B6;
 Thu, 10 Dec 2026 20:29:59 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 32/60] drivers: track DCA ownership in DPAA2 mbuf metadata
Date: Thu, 10 Dec 2026 17:59:13 +0530
Message-ID: <20261210122942.1609436-33-prashant.gupta_3@nxp.com>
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

The enqueue portal may differ from the portal that dequeued an atomic
event. A bare DQRR index cannot identify its owner, so consuming it on
the enqueue portal can acknowledge an unrelated entry and corrupt
held-buffer accounting.

Replace the scalar sequence dynfield with metadata containing the
sequence value, originating DPIO and DQRR slot generation. Use explicit
DCA and ORP flags, and validate the owner, held entry and generation
before enabling DCA.

Update the net, crypto and event enqueue paths to clear the sequence
value before publishing buffers, update held state only for accepted
frames, and restore metadata for the unaccepted suffix. Release
outstanding DQRR entries without dereferencing payloads that another
core may have freed.

Keep DCA processing out of the ordinary Ethernet Tx descriptor loop.
Detect DCA or ORP while building descriptors, submit the ordinary prefix,
and pass the remaining packets to the shared DCA/ORP path only after the
prefix is fully accepted. Avoid a separate burst scan and additional
sequence writes in ordinary Rx.

Apply per-operation dispatch to crypto enqueue as well. Detect DCA or
ORP while building FDs instead of scanning the whole burst. Submit the
ordinary prefix before handing the remaining operations to the ordered
path, and do not hand off after an incomplete prefix submission.
Remove device-wide ordered enqueue selection from crypto device start.

Keep DCA on the caller's Tx queue with a no-ORP descriptor and DQRR
consumption; use Tx queue 0 and ORP descriptors for ORP packets. Share
descriptor setup, slow FD construction, enqueue metadata handling and
buffer cleanup between the single-queue and multi-queue ordered paths
using always-inline helpers. Add timestamp annotation setup to the
single-queue ordered path and track the actual confirmation queue for
accepted timestamp requests.

Preserve source buffers for unaccepted copy-based frames in the ordered
Tx paths and roll back unused ORP response reservations. Handle enqueue
backpressure and preparation failures in the metadata-aware paths.
Leave unrelated ordinary Tx error handling unchanged.

Add selftest coverage for owner mismatch, stale generations, partial
enqueue, sequence restoration and zero-sequence packets. Keep ORP
response storage per DPIO and retain the per-lcore portal model.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  23 +
 drivers/bus/fslmc/bus_fslmc_driver.h          |  25 +-
 drivers/bus/fslmc/fslmc_bus.c                 |   4 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |   1 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  93 +++
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   | 407 ++++-----
 drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h     |   1 -
 drivers/event/dpaa2/dpaa2_eventdev.c          |  71 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c |  78 +-
 drivers/net/dpaa2/dpaa2_ethdev.c              |  16 +-
 drivers/net/dpaa2/dpaa2_ethdev.h              |   1 -
 drivers/net/dpaa2/dpaa2_rxtx.c                | 785 +++++++++---------
 12 files changed, 875 insertions(+), 630 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 4ba2568421..6d334471b7 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -90,6 +90,29 @@ Parallel and atomic scheduling are supported. Ordered events retain the
 legacy parallel-queue path; the driver does not advertise ordered scheduling
 and does not provide ordered scheduling guarantees through that path.
 
+Event sequence metadata
+----------------------
+
+DPAA2 uses the sequence dynfield to identify DCA and ORP metadata;
+a zero sequence value indicates no event metadata.
+Enqueue clears the sequence value before publishing an event mbuf and
+restores the metadata only for an unaccepted mbuf.
+Sequence metadata does not use a dynamic flag in ``ol_flags``.
+
+Ethernet Tx checks sequence metadata while building frame descriptors.
+On encountering DCA or ORP metadata, it submits the ordinary packet prefix
+first, then routes the remaining packets through the shared DCA/ORP
+transmit path only if that prefix was fully accepted.
+ORP packets use Tx queue 0.
+DCA and ordinary packets use the caller's Tx queue without ORP;
+valid DCA packets additionally request consumption of their DQRR context.
+Bursts without sequence metadata skip DCA validation and sequence
+save/restore processing.
+
+With IEEE1588 support enabled, the shared path updates frame timestamp
+annotations and tracks the confirmation queue of the last accepted packet
+requesting a Tx timestamp, using the queue selected for that packet.
+
 Enabling logs
 -------------
 
diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index f7e976bf3f..bfccf1e5d9 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -43,21 +43,32 @@ struct dpaa2_dprtc_dev;
 
 #define DPAA2_INVALID_MBUF_SEQN        0
 
-typedef uint32_t dpaa2_seqn_t;
+struct dpaa2_dpio_dev;
+
+struct dpaa2_seq_t {
+	uint32_t seqn;
+	uint32_t generation;
+	struct dpaa2_dpio_dev *seq_dpio_dq;
+};
 extern int dpaa2_seqn_dynfield_offset;
 
 /**
- * Read dpaa2 sequence number from mbuf.
+ * Access DPAA2 sequence metadata.
  *
  * @param mbuf Structure to read from.
- * @return pointer to dpaa2 sequence number.
+ * @return pointer to the sequence value and atomic context owner.
  */
-__rte_internal
-static inline dpaa2_seqn_t *
-dpaa2_seqn(struct rte_mbuf *mbuf)
+static __rte_always_inline struct dpaa2_seq_t *
+dpaa2_seq(struct rte_mbuf *mbuf)
 {
 	return RTE_MBUF_DYNFIELD(mbuf, dpaa2_seqn_dynfield_offset,
-		dpaa2_seqn_t *);
+		struct dpaa2_seq_t *);
+}
+
+static __rte_always_inline uint32_t *
+dpaa2_seqn(struct rte_mbuf *mbuf)
+{
+	return &dpaa2_seq(mbuf)->seqn;
 }
 
 /** Device driver supports link state interrupt */
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index 0704daaab6..1a47519643 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -967,8 +967,8 @@ fslmc_bus_probe(struct rte_bus *bus)
 {
 	static const struct rte_mbuf_dynfield dpaa2_seqn_dynfield_desc = {
 		.name = DPAA2_SEQN_DYNFIELD_NAME,
-		.size = sizeof(dpaa2_seqn_t),
-		.align = alignof(dpaa2_seqn_t),
+		.size = sizeof(struct dpaa2_seq_t),
+		.align = alignof(struct dpaa2_seq_t),
 	};
 	int ret, cleanup_ret;
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 52b9d1d20b..4072f6e541 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -324,6 +324,7 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id, bool ethrx
 static void dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev)
 {
 	if (dpio_dev) {
+		dpaa2_dq_atomic_release(dpio_dev);
 		qbman_swp_dqrr_consume(dpio_dev->sw_portal, NULL);
 		/* rx-queue interrupts (net PMD) can arm a portal without the
 		 * event driver; tear it down unconditionally. Safe when never
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 55d81b67e0..394634c8ab 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -107,6 +107,7 @@ struct eqresp_metadata {
 #define DPAA2_PORTAL_DEQUEUE_DEPTH	32
 struct dpaa2_portal_dqrr {
 	struct rte_mbuf *mbuf[DPAA2_PORTAL_DEQUEUE_DEPTH];
+	uint32_t generation[DPAA2_PORTAL_DEQUEUE_DEPTH];
 	uint64_t dqrr_held;
 	uint8_t dqrr_size;
 };
@@ -144,6 +145,98 @@ struct dpaa2_dpio_dev {
 	struct dpaa2_portal_dqrr dpaa2_held_bufs;
 };
 
+static __rte_always_inline void
+dpaa2_dq_atomic_save(const struct qbman_result *dq, struct rte_mbuf *mbuf,
+	struct dpaa2_dpio_dev *dpio)
+{
+	struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
+	uint8_t index = qbman_get_dqrr_idx(dq);
+
+	dpaa2_seq(mbuf)->seqn = QBMAN_ENQUEUE_FLAG_DCA | index;
+	dpaa2_seq(mbuf)->seq_dpio_dq = dpio;
+	dpaa2_seq(mbuf)->generation = ++held->generation[index];
+	held->mbuf[index] = mbuf;
+	held->dqrr_held |= UINT64_C(1) << index;
+	held->dqrr_size++;
+}
+
+static __rte_always_inline uint32_t
+dpaa2_eq_atomic_flags(const struct rte_mbuf *mbuf,
+	const struct dpaa2_seq_t *seq, const struct dpaa2_dpio_dev *dpio)
+{
+	uint8_t index;
+	const struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
+
+	index = seq->seqn & QBMAN_EQCR_DCA_IDXMASK;
+	/* Never inspect the originating portal from a different thread. */
+	if (!(seq->seqn & QBMAN_ENQUEUE_FLAG_DCA) ||
+		(seq->seqn & DPAA2_ENQUEUE_FLAG_ORP) || seq->seq_dpio_dq != dpio ||
+		index >= RTE_DIM(held->mbuf))
+		return 0;
+	if (!(held->dqrr_held & (UINT64_C(1) << index)) ||
+		held->generation[index] != seq->generation || held->mbuf[index] != mbuf)
+		return 0;
+	return QBMAN_ENQUEUE_FLAG_DCA | index;
+}
+
+static __rte_always_inline void
+dpaa2_dq_atomic_release(struct dpaa2_dpio_dev *dpio)
+{
+	struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
+	uint32_t i;
+
+	for (i = 0; i < RTE_DIM(held->mbuf); i++) {
+		if (!(held->dqrr_held & (UINT64_C(1) << i)))
+			continue;
+		qbman_swp_dqrr_idx_consume(dpio->sw_portal, i);
+		/* The payload may already have been freed by another core. */
+		held->mbuf[i] = NULL;
+	}
+	held->dqrr_held = 0;
+	held->dqrr_size = 0;
+}
+
+static __rte_always_inline void
+dpaa2_eq_seq_prepare(struct rte_mbuf **mbufs, struct dpaa2_seq_t *saved,
+	uint32_t count)
+{
+	uint32_t i;
+
+	for (i = 0; i < count; i++) {
+		if (!mbufs[i])
+			continue;
+		if (!*dpaa2_seqn(mbufs[i])) {
+			mbufs[i] = NULL;
+			continue;
+		}
+		saved[i] = *dpaa2_seq(mbufs[i]);
+		*dpaa2_seqn(mbufs[i]) = DPAA2_INVALID_MBUF_SEQN;
+	}
+}
+
+static __rte_always_inline void
+dpaa2_eq_seq_finish(struct dpaa2_dpio_dev *dpio, struct rte_mbuf **mbufs,
+	const struct dpaa2_seq_t *saved, const uint32_t *dca_flags,
+	uint32_t count, int sent)
+{
+	uint32_t i, accepted = sent > 0 ? sent : 0, index;
+	struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
+
+	for (i = 0; i < accepted; i++) {
+		if (dca_flags[i] & QBMAN_ENQUEUE_FLAG_DCA) {
+			index = dca_flags[i] & QBMAN_EQCR_DCA_IDXMASK;
+			held->dqrr_held &= ~(UINT64_C(1) << index);
+			held->dqrr_size--;
+			held->mbuf[index] = NULL;
+		}
+	}
+	/* Accepted buffers may already be reclaimed; restore only the suffix. */
+	for (; i < count; i++) {
+		if (mbufs[i])
+			*dpaa2_seq(mbufs[i]) = saved[i];
+	}
+}
+
 struct dpaa2_dpbp_dev {
 	TAILQ_ENTRY(dpaa2_dpbp_dev) next;
 		/**< Pointer to Next device instance */
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index f58539863c..7da16ef68d 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -1508,25 +1508,197 @@ build_sec_fd(struct rte_crypto_op *op,
 	return ret;
 }
 
+static void
+dpaa2_sec_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
+	struct rte_mbuf *m, struct qbman_eq_desc *eqdesc)
+{
+	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
+	struct eqresp_metadata *eqresp_meta;
+	struct dpaa2_sec_dev_private *priv = dpaa2_q->crypto_data->dev_private;
+	uint16_t orpid, seqnum;
+	uint32_t dca_flags;
+
+	if (*dpaa2_seqn(m) & DPAA2_ENQUEUE_FLAG_ORP) {
+		orpid = (*dpaa2_seqn(m) & DPAA2_EQCR_OPRID_MASK) >>
+			DPAA2_EQCR_OPRID_SHIFT;
+		seqnum = (*dpaa2_seqn(m) & DPAA2_EQCR_SEQNUM_MASK) >>
+			DPAA2_EQCR_SEQNUM_SHIFT;
+
+		if (!priv->en_loose_ordered) {
+			qbman_eq_desc_set_orp(eqdesc, 1, orpid, seqnum, 0);
+			qbman_eq_desc_set_response(eqdesc,
+				DPAA2_VADDR_TO_IOVA(&dpio_dev->eqresp[dpio_dev->eqresp_pi]), 1);
+			qbman_eq_desc_set_token(eqdesc, 1);
+
+			eqresp_meta = &dpio_dev->eqresp_meta[dpio_dev->eqresp_pi];
+			eqresp_meta->dpaa2_q = dpaa2_q;
+			eqresp_meta->mp = m->pool;
+
+			dpio_dev->eqresp_pi + 1 < MAX_EQ_RESP_ENTRIES ?
+				dpio_dev->eqresp_pi++ : (dpio_dev->eqresp_pi = 0);
+		} else {
+			qbman_eq_desc_set_orp(eqdesc, 0, orpid, seqnum, 0);
+		}
+	} else {
+		qbman_eq_desc_set_no_orp(eqdesc, DPAA2_EQ_RESP_ERR_FQ);
+		dca_flags = dpaa2_eq_atomic_flags(m, dpaa2_seq(m), dpio_dev);
+		if (dca_flags) {
+			qbman_eq_desc_set_dca(eqdesc, 1,
+				dca_flags & QBMAN_EQCR_DCA_IDXMASK, 0);
+		}
+	}
+}
+
 static uint16_t
-dpaa2_sec_enqueue_burst(void *qp, struct rte_crypto_op **ops,
-			uint16_t nb_ops)
+dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
+	uint16_t nb_ops)
 {
 	/* Function to transmit the frames to given device and VQ*/
 	uint32_t loop;
 	int32_t ret;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
+	uint32_t frames_to_send, num_free_eq, retry_count, dca_flags[MAX_TX_RING_SLOTS];
+	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
+	struct dpaa2_sec_qp *dpaa2_qp = qp;
+	struct qbman_swp *swp;
+	uint16_t num_tx = 0, bpid, response_pi[MAX_TX_RING_SLOTS];
+	struct rte_mempool *mb_pool;
+	struct dpaa2_sec_dev_private *priv = dpaa2_qp->tx_vq.crypto_data->dev_private;
+	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	bool build_failed;
+
+	if (unlikely(!nb_ops))
+		return 0;
+
+	if (ops[0]->sess_type == RTE_CRYPTO_OP_SESSIONLESS) {
+		DPAA2_SEC_ERR("sessionless crypto op not supported");
+		return 0;
+	}
+
+	if (!DPAA2_PER_LCORE_DPIO) {
+		ret = dpaa2_affine_qbman_swp();
+		if (ret) {
+			DPAA2_SEC_ERR("Failure in affining portal");
+			return 0;
+		}
+	}
+	swp = DPAA2_PER_LCORE_PORTAL;
+
+	while (nb_ops) {
+		build_failed = false;
+		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
+		num_free_eq = 0;
+
+		for (loop = 0; loop < frames_to_send; loop++) {
+			mbufs[loop] = (*ops)->sym->m_src;
+			if (!priv->en_loose_ordered &&
+				(*dpaa2_seqn(mbufs[loop]) & DPAA2_ENQUEUE_FLAG_ORP)) {
+				if (!num_free_eq)
+					num_free_eq = dpaa2_free_eq_descriptors();
+				if (!num_free_eq) {
+					build_failed = true;
+					break;
+				}
+				num_free_eq--;
+			}
+			response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
+			dca_flags[loop] = dpaa2_eq_atomic_flags(mbufs[loop],
+				dpaa2_seq(mbufs[loop]), DPAA2_PER_LCORE_DPIO);
+			/*Prepare enqueue descriptor*/
+			qbman_eq_desc_clear(&eqdesc[loop]);
+			qbman_eq_desc_set_fq(&eqdesc[loop], dpaa2_qp->tx_vq.fqid);
+
+			if (*dpaa2_seqn(mbufs[loop]) &
+				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA)) {
+				dpaa2_sec_set_enqueue_descriptor(&dpaa2_qp->tx_vq,
+					(*ops)->sym->m_src, &eqdesc[loop]);
+			} else {
+				qbman_eq_desc_set_no_orp(&eqdesc[loop], DPAA2_EQ_RESP_ERR_FQ);
+			}
+
+			/*Clear the unused FD fields before sending*/
+			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
+			mb_pool = (*ops)->sym->m_src->pool;
+			if (mb_pool->ops_index == rte_dpaa2_mpool_get_ops_idx())
+				bpid = mempool_to_bpid(mb_pool);
+			else
+				bpid = MAX_BPID;
+			ret = build_sec_fd(*ops, &fd_arr[loop], bpid, dpaa2_qp);
+			if (ret) {
+				DPAA2_SEC_ERR("FD build failed: %d", ret);
+				free_fle(&fd_arr[loop], dpaa2_qp);
+				DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+				build_failed = true;
+				break;
+			}
+			ops++;
+		}
+
+		frames_to_send = loop;
+		loop = 0;
+		retry_count = 0;
+		while (loop < frames_to_send) {
+			dpaa2_eq_seq_prepare(&mbufs[loop], &saved[loop],
+				frames_to_send - loop);
+			ret = qbman_swp_enqueue_multiple_desc(swp,
+					&eqdesc[loop], &fd_arr[loop],
+					frames_to_send - loop);
+			dpaa2_eq_seq_finish(DPAA2_PER_LCORE_DPIO, &mbufs[loop],
+				&saved[loop], &dca_flags[loop], frames_to_send - loop, ret);
+			if (unlikely(ret <= 0)) {
+				retry_count++;
+				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+					num_tx += loop;
+					nb_ops -= loop;
+					DPAA2_SEC_ERR("Enqueue made no progress");
+					DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+					/* freeing the fle buffers */
+					while (loop < frames_to_send) {
+						free_fle(&fd_arr[loop], dpaa2_qp);
+						loop++;
+					}
+					goto skip_tx;
+				}
+			} else {
+				loop += ret;
+				retry_count = 0;
+			}
+		}
+
+		num_tx += loop;
+		nb_ops -= loop;
+		if (build_failed)
+			break;
+	}
+
+skip_tx:
+	dpaa2_qp->tx_vq.tx_pkts += num_tx;
+	dpaa2_qp->tx_vq.err_pkts += nb_ops;
+	return num_tx;
+}
+
+static uint16_t
+dpaa2_sec_enqueue_burst(void *qp, struct rte_crypto_op **ops, uint16_t nb_ops)
+{
+	/* Function to transmit the frames to given device and VQ*/
+	uint32_t loop;
+	int32_t ret = 0;
+	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
 	uint32_t frames_to_send, retry_count;
 	struct qbman_eq_desc eqdesc;
-	struct dpaa2_sec_qp *dpaa2_qp = (struct dpaa2_sec_qp *)qp;
+	struct dpaa2_sec_qp *dpaa2_qp = qp;
 	struct qbman_swp *swp;
 	uint16_t num_tx = 0;
 	uint32_t flags[MAX_TX_RING_SLOTS] = {0};
 	/*todo - need to support multiple buffer pools */
 	uint16_t bpid;
 	struct rte_mempool *mb_pool;
+	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	bool build_failed, ordered = false;
 
-	if (unlikely(nb_ops == 0))
+	if (unlikely(!nb_ops))
 		return 0;
 
 	if (ops[0]->sess_type == RTE_CRYPTO_OP_SESSIONLESS) {
@@ -1542,65 +1714,63 @@ dpaa2_sec_enqueue_burst(void *qp, struct rte_crypto_op **ops,
 	if (!DPAA2_PER_LCORE_DPIO) {
 		ret = dpaa2_affine_qbman_swp();
 		if (ret) {
-			DPAA2_SEC_ERR(
-				"Failed to allocate IO portal, tid: %d",
-				rte_gettid());
+			DPAA2_SEC_ERR("Failed to allocate IO portal, tid: %d", rte_gettid());
 			return 0;
 		}
 	}
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	while (nb_ops) {
+		build_failed = false;
 		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
-			if (*dpaa2_seqn((*ops)->sym->m_src)) {
-				if (*dpaa2_seqn((*ops)->sym->m_src) & QBMAN_ENQUEUE_FLAG_DCA) {
-					DPAA2_PER_LCORE_DQRR_SIZE--;
-					DPAA2_PER_LCORE_DQRR_HELD &= ~(UINT64_C(1) <<
-						*dpaa2_seqn((*ops)->sym->m_src) &
-					QBMAN_EQCR_DCA_IDXMASK);
-				}
-				flags[loop] = *dpaa2_seqn((*ops)->sym->m_src);
-				*dpaa2_seqn((*ops)->sym->m_src) = DPAA2_INVALID_MBUF_SEQN;
+			if (*dpaa2_seqn((*ops)->sym->m_src) &
+				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA)) {
+				ordered = true;
+				break;
 			}
+			mbufs[loop] = (*ops)->sym->m_src;
+			flags[loop] = dpaa2_eq_atomic_flags(mbufs[loop],
+				dpaa2_seq(mbufs[loop]), DPAA2_PER_LCORE_DPIO);
 
 			/*Clear the unused FD fields before sending*/
 			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
 			mb_pool = (*ops)->sym->m_src->pool;
-			if (mb_pool->ops_index ==
-				rte_dpaa2_mpool_get_ops_idx())
+			if (mb_pool->ops_index == rte_dpaa2_mpool_get_ops_idx())
 				bpid = mempool_to_bpid(mb_pool);
 			else
 				bpid = MAX_BPID;
 			ret = build_sec_fd(*ops, &fd_arr[loop], bpid, dpaa2_qp);
 			if (ret) {
-				DPAA2_SEC_DP_DEBUG("FD build failed");
-				frames_to_send = loop + 1;
-				for (loop = 0; loop < frames_to_send; loop++)
-					free_fle(&fd_arr[loop], dpaa2_qp);
-				goto skip_tx;
+				DPAA2_SEC_ERR("FD build failed: %d", ret);
+				free_fle(&fd_arr[loop], dpaa2_qp);
+				build_failed = true;
+				break;
 			}
 			ops++;
 		}
 
+		frames_to_send = loop;
 		loop = 0;
 		retry_count = 0;
 		while (loop < frames_to_send) {
+			dpaa2_eq_seq_prepare(&mbufs[loop], &saved[loop],
+				frames_to_send - loop);
 			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
-							 &fd_arr[loop],
-							 &flags[loop],
-							 frames_to_send - loop);
-			if (unlikely(ret < 0)) {
+				&fd_arr[loop], &flags[loop], frames_to_send - loop);
+			dpaa2_eq_seq_finish(DPAA2_PER_LCORE_DPIO, &mbufs[loop],
+				&saved[loop], &flags[loop], frames_to_send - loop, ret);
+			if (unlikely(ret <= 0)) {
 				retry_count++;
 				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
 					num_tx += loop;
 					nb_ops -= loop;
-					DPAA2_SEC_DP_DEBUG("Enqueue fail");
+					DPAA2_SEC_ERR("Enqueue made no progress");
+					ordered = false;
 					/* freeing the fle buffers */
 					while (loop < frames_to_send) {
-						free_fle(&fd_arr[loop],
-								dpaa2_qp);
+						free_fle(&fd_arr[loop], dpaa2_qp);
 						loop++;
 					}
 					goto skip_tx;
@@ -1613,9 +1783,13 @@ dpaa2_sec_enqueue_burst(void *qp, struct rte_crypto_op **ops,
 
 		num_tx += loop;
 		nb_ops -= loop;
+		if (build_failed || ordered)
+			break;
 	}
 skip_tx:
 	dpaa2_qp->tx_vq.tx_pkts += num_tx;
+	if (ordered && ret >= 0)
+		return num_tx + dpaa2_sec_enqueue_burst_ordered(qp, ops, nb_ops);
 	dpaa2_qp->tx_vq.err_pkts += nb_ops;
 	return num_tx;
 }
@@ -1821,165 +1995,6 @@ dpaa2_sec_free_eqresp_buf(uint16_t eqresp_ci,
 	rte_pktmbuf_free(op->sym->m_src);
 }
 
-static void
-dpaa2_sec_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
-			     struct rte_mbuf *m,
-			     struct qbman_eq_desc *eqdesc)
-{
-	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
-	struct eqresp_metadata *eqresp_meta;
-	struct dpaa2_sec_dev_private *priv = dpaa2_q->crypto_data->dev_private;
-	uint16_t orpid, seqnum;
-	uint8_t dq_idx;
-
-	if (*dpaa2_seqn(m) & DPAA2_ENQUEUE_FLAG_ORP) {
-		orpid = (*dpaa2_seqn(m) & DPAA2_EQCR_OPRID_MASK) >>
-			DPAA2_EQCR_OPRID_SHIFT;
-		seqnum = (*dpaa2_seqn(m) & DPAA2_EQCR_SEQNUM_MASK) >>
-			DPAA2_EQCR_SEQNUM_SHIFT;
-
-
-		if (!priv->en_loose_ordered) {
-			qbman_eq_desc_set_orp(eqdesc, 1, orpid, seqnum, 0);
-			qbman_eq_desc_set_response(eqdesc, (uint64_t)
-				DPAA2_VADDR_TO_IOVA(&dpio_dev->eqresp[
-				dpio_dev->eqresp_pi]), 1);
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
-		dq_idx = *dpaa2_seqn(m) - 1;
-		qbman_eq_desc_set_dca(eqdesc, 1, dq_idx, 0);
-		DPAA2_PER_LCORE_DQRR_SIZE--;
-		DPAA2_PER_LCORE_DQRR_HELD &= ~(UINT64_C(1) << dq_idx);
-	}
-	*dpaa2_seqn(m) = DPAA2_INVALID_MBUF_SEQN;
-}
-
-
-static uint16_t
-dpaa2_sec_enqueue_burst_ordered(void *qp, struct rte_crypto_op **ops,
-			uint16_t nb_ops)
-{
-	/* Function to transmit the frames to given device and VQ*/
-	uint32_t loop;
-	int32_t ret;
-	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	uint32_t frames_to_send, num_free_eq_desc, retry_count;
-	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
-	struct dpaa2_sec_qp *dpaa2_qp = (struct dpaa2_sec_qp *)qp;
-	struct qbman_swp *swp;
-	uint16_t num_tx = 0;
-	uint16_t bpid;
-	struct rte_mempool *mb_pool;
-	struct dpaa2_sec_dev_private *priv =
-				dpaa2_qp->tx_vq.crypto_data->dev_private;
-
-	if (unlikely(nb_ops == 0))
-		return 0;
-
-	if (ops[0]->sess_type == RTE_CRYPTO_OP_SESSIONLESS) {
-		DPAA2_SEC_ERR("sessionless crypto op not supported");
-		return 0;
-	}
-
-	if (!DPAA2_PER_LCORE_DPIO) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_SEC_ERR("Failure in affining portal");
-			return 0;
-		}
-	}
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	while (nb_ops) {
-		frames_to_send = RTE_MIN(nb_ops, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
-
-		if (!priv->en_loose_ordered) {
-			if (*dpaa2_seqn((*ops)->sym->m_src)) {
-				num_free_eq_desc = dpaa2_free_eq_descriptors();
-				if (num_free_eq_desc < frames_to_send)
-					frames_to_send = num_free_eq_desc;
-			}
-		}
-
-		for (loop = 0; loop < frames_to_send; loop++) {
-			/*Prepare enqueue descriptor*/
-			qbman_eq_desc_clear(&eqdesc[loop]);
-			qbman_eq_desc_set_fq(&eqdesc[loop], dpaa2_qp->tx_vq.fqid);
-
-			if (*dpaa2_seqn((*ops)->sym->m_src))
-				dpaa2_sec_set_enqueue_descriptor(
-						&dpaa2_qp->tx_vq,
-						(*ops)->sym->m_src,
-						&eqdesc[loop]);
-			else
-				qbman_eq_desc_set_no_orp(&eqdesc[loop],
-							 DPAA2_EQ_RESP_ERR_FQ);
-
-			/*Clear the unused FD fields before sending*/
-			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
-			mb_pool = (*ops)->sym->m_src->pool;
-			if (mb_pool->ops_index ==
-				rte_dpaa2_mpool_get_ops_idx())
-				bpid = mempool_to_bpid(mb_pool);
-			else
-				bpid = MAX_BPID;
-			ret = build_sec_fd(*ops, &fd_arr[loop], bpid, dpaa2_qp);
-			if (ret) {
-				DPAA2_SEC_DP_DEBUG("FD build failed");
-				frames_to_send = loop + 1;
-				for (loop = 0; loop < frames_to_send; loop++)
-					free_fle(&fd_arr[loop], dpaa2_qp);
-				goto skip_tx;
-			}
-			ops++;
-		}
-
-		loop = 0;
-		retry_count = 0;
-		while (loop < frames_to_send) {
-			ret = qbman_swp_enqueue_multiple_desc(swp,
-					&eqdesc[loop], &fd_arr[loop],
-					frames_to_send - loop);
-			if (unlikely(ret < 0)) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
-					num_tx += loop;
-					nb_ops -= loop;
-					DPAA2_SEC_DP_DEBUG("Enqueue fail");
-					/* freeing the fle buffers */
-					while (loop < frames_to_send) {
-						free_fle(&fd_arr[loop],
-								dpaa2_qp);
-						loop++;
-					}
-					goto skip_tx;
-				}
-			} else {
-				loop += ret;
-				retry_count = 0;
-			}
-		}
-
-		num_tx += loop;
-		nb_ops -= loop;
-	}
-
-skip_tx:
-	dpaa2_qp->tx_vq.tx_pkts += num_tx;
-	dpaa2_qp->tx_vq.err_pkts += nb_ops;
-	return num_tx;
-}
-
 static uint16_t
 dpaa2_sec_dequeue_burst(void *qp, struct rte_crypto_op **ops,
 	uint16_t nb_ops)
@@ -3986,10 +4001,6 @@ dpaa2_sec_dev_start(struct rte_cryptodev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
-	/* Change the tx burst function if ordered queues are used */
-	if (priv->en_ordered)
-		dev->enqueue_burst = dpaa2_sec_enqueue_burst_ordered;
-
 	memset(&attr, 0, sizeof(struct dpseci_attr));
 
 	ret = dpseci_enable(dpseci, CMD_PRI_LOW, priv->token);
@@ -4177,7 +4188,6 @@ dpaa2_sec_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd, const struct qbman_result *dq,
 	struct dpaa2_queue *rxq, struct rte_event *ev)
 {
-	uint8_t dqrr_index;
 	struct dpaa2_sec_qp *qp;
 	struct rte_crypto_op *crypto_op;
 
@@ -4191,11 +4201,7 @@ dpaa2_sec_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	ev->priority = rxq->ev.priority;
 
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
-	dqrr_index = qbman_get_dqrr_idx(dq);
-	*dpaa2_seqn(crypto_op->sym->m_src) = QBMAN_ENQUEUE_FLAG_DCA | dqrr_index;
-	dpio_dev->dpaa2_held_bufs.dqrr_size++;
-	dpio_dev->dpaa2_held_bufs.dqrr_held |= UINT64_C(1) << dqrr_index;
-	dpio_dev->dpaa2_held_bufs.mbuf[dqrr_index] = crypto_op->sym->m_src;
+	dpaa2_dq_atomic_save(dq, crypto_op->sym->m_src, dpio_dev);
 	ev->event_ptr = crypto_op;
 }
 
@@ -4219,6 +4225,8 @@ dpaa2_sec_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
 
 	*dpaa2_seqn(crypto_op->sym->m_src) = DPAA2_ENQUEUE_FLAG_ORP;
+	dpaa2_seq(crypto_op->sym->m_src)->seq_dpio_dq = NULL;
+	dpaa2_seq(crypto_op->sym->m_src)->generation = 0;
 	*dpaa2_seqn(crypto_op->sym->m_src) |= qbman_result_DQ_odpid(dq) <<
 		DPAA2_EQCR_OPRID_SHIFT;
 	*dpaa2_seqn(crypto_op->sym->m_src) |= qbman_result_DQ_seqnum(dq) <<
@@ -4294,7 +4302,6 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 			return ret;
 		}
 		qp->tx_vq.cb_eqresp_free = dpaa2_sec_free_eqresp_buf;
-		priv->en_ordered = 1;
 	}
 
 	ret = dpseci_set_rx_queue(dpseci, CMD_PRI_LOW, priv->token,
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h b/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
index a0bbdde9be..ac8262fc7d 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h
@@ -40,7 +40,6 @@ struct dpaa2_sec_dev_private {
 	uint16_t token; /**< Token required by DPxxx objects */
 	unsigned int max_nb_queue_pairs;
 	/**< Max number of queue pairs supported by device */
-	uint8_t en_ordered;
 	uint8_t en_loose_ordered;
 	enum dpaa2_sec_dump_levels dump_level;
 };
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index bac876acff..23cdcafb6b 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -54,9 +54,21 @@
 /* Retain failed-probe resources independently of the vdev lifetime. */
 static struct dpaa2_eventdev *dpaa2_pending_cleanup;
 
+static __rte_always_inline struct rte_mbuf *
+dpaa2_eventdev_mbuf(const struct rte_event *ev)
+{
+	const struct rte_crypto_op *op;
+
+	if (ev->event_type == RTE_EVENT_TYPE_CRYPTODEV) {
+		op = ev->event_ptr;
+		return op->sym->m_src;
+	}
+	return ev->mbuf;
+}
+
 static uint16_t
 dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
-			     uint16_t nb_events)
+	uint16_t nb_events)
 {
 	struct dpaa2_port *dpaa2_portal = port;
 	struct dpaa2_dpio_dev *dpio_dev;
@@ -71,6 +83,10 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	uint8_t channel_index;
 	const struct rte_event *event;
 	struct dpaa2_queue *dpci_txq;
+	struct rte_event *ev_tx[MAX_TX_RING_SLOTS];
+	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS], *mbuf;
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	bool invalid_event = false;
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
@@ -143,15 +159,20 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 			qbman_eq_desc_set_no_orp(&eqdesc[loop], 0);
 			qbman_eq_desc_set_response(&eqdesc[loop], 0, 0);
 
-			if (event->sched_type == RTE_SCHED_TYPE_ATOMIC
-				&& *dpaa2_seqn(event->mbuf)) {
-				uint8_t dqrr_index =
-					*dpaa2_seqn(event->mbuf) - 1;
-
+			mbufs[loop] = NULL;
+			dca_flags[loop] = 0;
+			if (event->sched_type == RTE_SCHED_TYPE_ATOMIC) {
+				mbuf = dpaa2_eventdev_mbuf(event);
+				if ((*dpaa2_seqn(mbuf) & QBMAN_ENQUEUE_FLAG_DCA) &&
+					!(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP)) {
+					mbufs[loop] = mbuf;
+					dca_flags[loop] = dpaa2_eq_atomic_flags(mbuf,
+						dpaa2_seq(mbuf), dpio_dev);
+				}
+			}
+			if (dca_flags[loop]) {
 				qbman_eq_desc_set_dca(&eqdesc[loop], 1,
-						      dqrr_index, 0);
-				DPAA2_PER_LCORE_DQRR_SIZE--;
-				DPAA2_PER_LCORE_DQRR_HELD &= ~(1 << dqrr_index);
+					dca_flags[loop] & QBMAN_EQCR_DCA_IDXMASK, 0);
 			}
 
 			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
@@ -164,13 +185,12 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 						sizeof(struct rte_event), 0);
 
 			if (!ev_temp) {
-				if (!loop)
-					return num_tx;
-				frames_to_send = loop;
 				DPAA2_EVENTDEV_ERR(
 					"Unable to allocate event object");
+				invalid_event = true;
 				goto send_partial;
 			}
+			ev_tx[loop] = ev_temp;
 			rte_memcpy(ev_temp, event, sizeof(struct rte_event));
 			DPAA2_SET_FD_ADDR((&fd_arr[loop]), (size_t)ev_temp);
 			DPAA2_SET_FD_LEN((&fd_arr[loop]),
@@ -181,14 +201,21 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 		loop = 0;
 		retry_count = 0;
 		while (loop < frames_to_send) {
+			dpaa2_eq_seq_prepare(&mbufs[loop], &saved[loop],
+				frames_to_send - loop);
 			ret = qbman_swp_enqueue_multiple_desc(swp,
 					&eqdesc[loop], &fd_arr[loop],
 					frames_to_send - loop);
-			if (unlikely(ret < 0)) {
+			dpaa2_eq_seq_finish(dpio_dev, &mbufs[loop], &saved[loop],
+				&dca_flags[loop], frames_to_send - loop, ret);
+			if (unlikely(ret <= 0)) {
 				retry_count++;
 				if (retry_count > DPAA2_EV_TX_RETRY_COUNT) {
 					num_tx += loop;
 					nb_events -= loop;
+					for (i = loop; i < (int)frames_to_send; i++)
+						rte_free(ev_tx[i]);
+					DPAA2_EVENTDEV_ERR("Event enqueue made no progress");
 					return num_tx;
 				}
 			} else {
@@ -252,16 +279,12 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 {
 	struct rte_event *ev_temp =
 		(struct rte_event *)(size_t)DPAA2_GET_FD_ADDR(fd);
-	uint8_t dqrr_index = qbman_get_dqrr_idx(dq);
 
 	RTE_SET_USED(rxq);
 
 	*ev = *ev_temp;
 	rte_free(ev_temp);
-	*dpaa2_seqn(ev->mbuf) = dqrr_index + 1;
-	dpio_dev->dpaa2_held_bufs.dqrr_size++;
-	dpio_dev->dpaa2_held_bufs.dqrr_held |= UINT64_C(1) << dqrr_index;
-	dpio_dev->dpaa2_held_bufs.mbuf[dqrr_index] = ev->mbuf;
+	dpaa2_dq_atomic_save(dq, dpaa2_eventdev_mbuf(ev), dpio_dev);
 }
 
 static uint16_t
@@ -319,16 +342,8 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 
 skip_linking:
 	/* Check if there are atomic contexts to be released */
-	while (DPAA2_PER_LCORE_DQRR_SIZE) {
-		if (DPAA2_PER_LCORE_DQRR_HELD & (1 << i)) {
-			qbman_swp_dqrr_idx_consume(swp, i);
-			DPAA2_PER_LCORE_DQRR_SIZE--;
-			*dpaa2_seqn(DPAA2_PER_LCORE_DQRR_MBUF(i)) =
-				DPAA2_INVALID_MBUF_SEQN;
-		}
-		i++;
-	}
-	DPAA2_PER_LCORE_DQRR_HELD = 0;
+	if (dpio_dev->dpaa2_held_bufs.dqrr_held)
+		dpaa2_dq_atomic_release(dpio_dev);
 
 	do {
 		dq = qbman_swp_dqrr_next(swp);
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index b1e4bf6855..512aaa5567 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -1,7 +1,9 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2019 NXP
+ * Copyright 2018-2019, 2026 NXP
  */
 
+#include <errno.h>
+
 #include <rte_stdatomic.h>
 #include <rte_common.h>
 #include <rte_cycles.h>
@@ -20,6 +22,7 @@
 #include <bus_vdev_driver.h>
 #include <rte_test.h>
 #include <bus_fslmc_driver.h>
+#include <dpaa2_hw_pvt.h>
 
 #include "dpaa2_eventdev.h"
 #include "dpaa2_eventdev_logs.h"
@@ -38,6 +41,77 @@ static int unsupported;
 static int evdev;
 static struct rte_mempool *eventdev_test_mempool;
 
+static int
+test_atomic_seq_metadata(void)
+{
+	struct dpaa2_dpio_dev owner = {0}, other = {0};
+	struct rte_mbuf packets[2] = {0};
+	struct rte_mbuf *mbufs[] = {&packets[0], &packets[1]};
+	struct dpaa2_seq_t saved[2];
+	uint32_t flags[2], i;
+
+	for (i = 0; i < RTE_DIM(mbufs); i++) {
+		*dpaa2_seq(mbufs[i]) = (struct dpaa2_seq_t){
+			.seqn = QBMAN_ENQUEUE_FLAG_DCA | i,
+			.generation = 1,
+			.seq_dpio_dq = &owner,
+		};
+		owner.dpaa2_held_bufs.mbuf[i] = mbufs[i];
+		owner.dpaa2_held_bufs.generation[i] = 1;
+		owner.dpaa2_held_bufs.dqrr_held |= UINT64_C(1) << i;
+		owner.dpaa2_held_bufs.dqrr_size++;
+		flags[i] = dpaa2_eq_atomic_flags(mbufs[i], dpaa2_seq(mbufs[i]), &owner);
+		RTE_TEST_ASSERT_EQUAL(flags[i], QBMAN_ENQUEUE_FLAG_DCA | i,
+			"Matching DPIO rejected DCA");
+		RTE_TEST_ASSERT_EQUAL(dpaa2_eq_atomic_flags(mbufs[i],
+			dpaa2_seq(mbufs[i]), &other), 0, "Cross-DPIO DCA accepted");
+	}
+
+	owner.dpaa2_held_bufs.generation[0]++;
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eq_atomic_flags(mbufs[0], dpaa2_seq(mbufs[0]),
+		&owner), 0, "Stale DQRR generation accepted");
+	owner.dpaa2_held_bufs.generation[0]--;
+	dpaa2_eq_seq_prepare(mbufs, saved, RTE_DIM(mbufs));
+	RTE_TEST_ASSERT_EQUAL(*dpaa2_seqn(mbufs[0]), 0, "Metadata not cleared");
+	dpaa2_eq_seq_finish(&owner, mbufs, saved, flags, RTE_DIM(mbufs), -EBUSY);
+	RTE_TEST_ASSERT_EQUAL(*dpaa2_seqn(mbufs[0]), flags[0],
+		"Failed enqueue did not restore metadata");
+	RTE_TEST_ASSERT_EQUAL(owner.dpaa2_held_bufs.dqrr_size, 2,
+		"Failed enqueue released context");
+
+	dpaa2_eq_seq_prepare(mbufs, saved, RTE_DIM(mbufs));
+	mbufs[0] = NULL; /* Accepted payload must not be accessed after enqueue. */
+	dpaa2_eq_seq_finish(&owner, mbufs, saved, flags, RTE_DIM(mbufs), 1);
+	RTE_TEST_ASSERT_EQUAL(owner.dpaa2_held_bufs.dqrr_size, 1,
+		"Partial enqueue released the wrong number of contexts");
+	RTE_TEST_ASSERT_EQUAL(owner.dpaa2_held_bufs.dqrr_held, UINT64_C(2),
+		"Unsent context was released");
+	RTE_TEST_ASSERT_EQUAL(*dpaa2_seqn(mbufs[1]), flags[1],
+		"Unsent metadata was not restored");
+
+	*dpaa2_seqn(mbufs[1]) = DPAA2_ENQUEUE_FLAG_ORP | (3U << DPAA2_EQCR_OPRID_SHIFT) | 7;
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eq_atomic_flags(mbufs[1], dpaa2_seq(mbufs[1]),
+		&owner), 0, "ORP treated as DCA");
+	flags[1] = 0;
+	dpaa2_eq_seq_prepare(&mbufs[1], &saved[1], 1);
+	dpaa2_eq_seq_finish(&owner, &mbufs[1], &saved[1], &flags[1], 1, 0);
+	RTE_TEST_ASSERT_EQUAL(*dpaa2_seqn(mbufs[1]), saved[1].seqn,
+		"ORP retry lost sequence metadata");
+
+	*dpaa2_seqn(mbufs[1]) = DPAA2_INVALID_MBUF_SEQN;
+	mbufs[1]->ol_flags = RTE_MBUF_F_TX_IPV4;
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eq_atomic_flags(mbufs[1], dpaa2_seq(mbufs[1]),
+		&owner), 0, "Zero sequence treated as DCA");
+	dpaa2_eq_seq_prepare(&mbufs[1], &saved[1], 1);
+	RTE_TEST_ASSERT_NULL(mbufs[1], "Ordinary mbuf entered metadata rollback");
+	dpaa2_eq_seq_finish(&owner, &mbufs[1], &saved[1], &flags[1], 1, 0);
+	RTE_TEST_ASSERT_EQUAL(packets[1].ol_flags, RTE_MBUF_F_TX_IPV4,
+		"Ordinary mbuf offload flags changed after failed enqueue");
+	RTE_TEST_ASSERT_EQUAL(*dpaa2_seqn(&packets[1]), DPAA2_INVALID_MBUF_SEQN,
+		"Ordinary mbuf sequence changed after failed enqueue");
+	return 0;
+}
+
 struct event_attr {
 	uint32_t flow_id;
 	uint8_t event_type;
@@ -797,6 +871,8 @@ test_eventdev_dpaa2(void)
 {
 	testsuite_setup();
 
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_atomic_seq_metadata);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_simple_enqdeq_atomic);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index a2262cd2f2..fe29044436 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -522,15 +522,12 @@ dpaa2_dev_rx_burst_mode_get(struct rte_eth_dev *dev,
 
 static int
 dpaa2_dev_tx_burst_mode_get(struct rte_eth_dev *dev,
-			__rte_unused uint16_t queue_id,
-			struct rte_eth_burst_mode *mode)
+	__rte_unused uint16_t queue_id, struct rte_eth_burst_mode *mode)
 {
 	eth_tx_burst_t pkt_burst = dev->tx_pkt_burst;
 
 	if (pkt_burst == dpaa2_dev_tx)
-		snprintf(mode->info, sizeof(mode->info), "%s", "Scalar");
-	else if (pkt_burst == dpaa2_dev_tx_ordered)
-		snprintf(mode->info, sizeof(mode->info), "%s", "Ordered");
+		snprintf(mode->info, sizeof(mode->info), "%s", "Scalar and Ordered");
 	else if (pkt_burst == rte_eth_pkt_burst_dummy)
 		snprintf(mode->info, sizeof(mode->info), "%s", "Dummy");
 	else
@@ -1702,10 +1699,6 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	 */
 	dpaa2_dev_set_link_up(dev);
 
-	/* Change the tx burst function if ordered queues are used */
-	if (priv->en_ordered)
-		dev->tx_pkt_burst = dpaa2_dev_tx_ordered;
-
 	for (i = 0; i < dev->data->nb_rx_queues; i++)
 		dev->data->rx_queue_state[i] = RTE_ETH_QUEUE_STATE_STARTED;
 	for (i = 0; i < dev->data->nb_tx_queues; i++)
@@ -2970,8 +2963,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		cfg.destination.hold_active = 1;
 	}
 
-	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED &&
-			!eth_priv->en_ordered) {
+	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
 		struct opr_cfg ocfg;
 
 		/* Restoration window size = 256 frames */
@@ -2995,8 +2987,6 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 			DPAA2_PMD_ERR("Error setting opr: ret: %d", ret);
 			return ret;
 		}
-
-		eth_priv->en_ordered = 1;
 	}
 
 	options |= DPNI_QUEUE_OPT_USER_CTX;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index a0a2b7dfa8..9e4d0444c1 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -436,7 +436,6 @@ struct dpaa2_dev_priv {
 	uint16_t fs_entries;
 	uint8_t dist_queues;
 	uint8_t num_channels;
-	uint8_t en_ordered;
 	uint8_t en_loose_ordered;
 	uint8_t max_cgs;
 	uint8_t cgid_in_use[MAX_RX_QUEUES];
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 09fe4479b5..14af5c504c 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -779,6 +779,10 @@ eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 			rte_pktmbuf_free(temp);
 			return -ENOSPC;
 		}
+#ifdef RTE_LIBRTE_IEEE1588
+		/* Confirmation reads the timestamp request from the FD buffer. */
+		temp->ol_flags |= mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST;
+#endif
 		DPAA2_SET_ONLY_FD_BPID(fd, mempool_to_bpid(sg_pool));
 		DPAA2_SET_FD_OFFSET(fd, temp->data_off);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
@@ -959,7 +963,7 @@ eth_copy_mbuf_to_fd(struct rte_eth_dev_data *eth_data,
 	m->data_off = mbuf->data_off;
 	m->data_len = mbuf->data_len;
 	m->pkt_len = mbuf->pkt_len;
-	m->ol_flags = mbuf->ol_flags;
+	m->ol_flags = mbuf->ol_flags & ~(RTE_MBUF_F_INDIRECT | RTE_MBUF_F_EXTERNAL);
 	m->packet_type = mbuf->packet_type;
 	m->tx_offload = mbuf->tx_offload;
 
@@ -983,6 +987,19 @@ eth_copy_mbuf_to_fd(struct rte_eth_dev_data *eth_data,
 return 0;
 }
 
+static void
+dpaa2_dev_free_unsent_copy(const struct qbman_fd *fd)
+{
+	void *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	struct rte_mbuf *m = DPAA2_INLINE_MBUF_FROM_BUF(addr,
+		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
+
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	rte_mempool_check_cookies(m->pool, (void **)&m, 1, 1);
+#endif
+	rte_pktmbuf_free_seg(m);
+}
+
 static void
 dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 {
@@ -1327,7 +1344,6 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	struct dpaa2_queue *rxq, struct rte_event *ev)
 {
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
-	uint8_t dqrr_index;
 
 	if (priv->svr_family != SVR_LX2160A)
 		dpaa2_annotation_prefetch(fd);
@@ -1344,11 +1360,7 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
-	dqrr_index = qbman_get_dqrr_idx(dq);
-	*dpaa2_seqn(ev->mbuf) = dqrr_index + 1;
-	dpio_dev->dpaa2_held_bufs.dqrr_size++;
-	dpio_dev->dpaa2_held_bufs.dqrr_held |= UINT64_C(1) << dqrr_index;
-	dpio_dev->dpaa2_held_bufs.mbuf[dqrr_index] = ev->mbuf;
+	dpaa2_dq_atomic_save(dq, ev->mbuf, dpio_dev);
 }
 
 void __rte_hot
@@ -1375,6 +1387,8 @@ dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
+	dpaa2_seq(ev->mbuf)->seq_dpio_dq = NULL;
+	dpaa2_seq(ev->mbuf)->generation = 0;
 	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_odpid(dq) << DPAA2_EQCR_OPRID_SHIFT;
 	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_seqnum(dq) << DPAA2_EQCR_SEQNUM_SHIFT;
 
@@ -1674,260 +1688,6 @@ static void enable_tx_tstamp(struct qbman_fd *fd)
 				DPAA2_ANNOT_FAEAD_UPD;
 }
 
-/*
- * Callback to handle sending packets through WRIOP based interface
- */
-uint16_t
-dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
-{
-	/* Function to transmit the frames to given device and VQ*/
-	uint32_t loop, retry_count;
-	int32_t ret;
-	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	struct rte_mbuf *mi;
-	uint32_t frames_to_send;
-	struct rte_mempool *mp;
-	struct qbman_eq_desc eqdesc;
-	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
-	struct qbman_swp *swp;
-	uint16_t num_tx = 0;
-	uint16_t bpid;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	uint32_t flags[MAX_TX_RING_SLOTS] = {0};
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
-	uint32_t free_count = 0;
-
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR(
-				"Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
-		}
-	}
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	DPAA2_PMD_DP_DEBUG("===> eth_data =%p, fqid =%d",
-			eth_data, dpaa2_q->fqid);
-
-#ifdef RTE_LIBRTE_IEEE1588
-	/* IEEE1588 driver need pointer to tx confirmation queue
-	 * corresponding to last packet transmitted for reading
-	 * the timestamp
-	 */
-	if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-		priv->next_tx_conf_queue = dpaa2_q->tx_conf_queue;
-		dpaa2_dev_tx_conf(dpaa2_q->tx_conf_queue);
-		priv->tx_timestamp = 0;
-	}
-#endif
-
-	/*Prepare enqueue descriptor*/
-	qbman_eq_desc_clear(&eqdesc);
-	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
-	qbman_eq_desc_set_fq(&eqdesc, dpaa2_q->fqid);
-
-	/*Clear the unused FD fields before sending*/
-	while (nb_pkts) {
-		/*Check if the queue is congested*/
-		retry_count = 0;
-		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
-			retry_count++;
-			/* Retry for some time before giving up */
-			if (retry_count > CONG_RETRY_COUNT) {
-				if (dpaa2_q->tm_sw_td)
-					goto sw_td;
-				goto skip_tx;
-			}
-		}
-
-		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
-
-		for (loop = 0; loop < frames_to_send; loop++) {
-			if (*dpaa2_seqn(*bufs)) {
-				uint8_t dqrr_index = *dpaa2_seqn(*bufs) - 1;
-
-				flags[loop] = QBMAN_ENQUEUE_FLAG_DCA |
-						dqrr_index;
-				DPAA2_PER_LCORE_DQRR_SIZE--;
-				DPAA2_PER_LCORE_DQRR_HELD &= ~(UINT64_C(1) << dqrr_index);
-				*dpaa2_seqn(*bufs) = DPAA2_INVALID_MBUF_SEQN;
-			}
-
-			if (likely(RTE_MBUF_DIRECT(*bufs))) {
-				mp = (*bufs)->pool;
-				/* Check the basic scenario and set
-				 * the FD appropriately here itself.
-				 */
-				if (likely(mp && mp->ops_index ==
-				    priv->mem_ops_index &&
-				    (*bufs)->nb_segs == 1 &&
-				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
-					DPAA2_MBUF_TO_CONTIG_FD((*bufs),
-					&fd_arr[loop], mempool_to_bpid(mp));
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-					rte_mempool_check_cookies
-						(rte_mempool_from_obj((void *)*bufs),
-						(void **)bufs, 1, 0);
-#endif
-					bufs++;
-#ifdef RTE_LIBRTE_IEEE1588
-					enable_tx_tstamp(&fd_arr[loop]);
-#endif
-					continue;
-				}
-			} else {
-				mi = rte_mbuf_from_indirect(*bufs);
-				mp = mi->pool;
-			}
-
-			if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					mp = (*bufs)->pool;
-					if (eth_mbuf_to_sg_fd(*bufs,
-							      priv->tx_sg_pool,
-							      &fd_arr[loop],
-							      buf_to_free,
-							      &free_count,
-							      loop,
-							      mempool_to_bpid(mp)))
-						goto send_n_return;
-				} else {
-					eth_mbuf_to_fd(*bufs,
-							&fd_arr[loop],
-							buf_to_free,
-							&free_count,
-							loop, 0);
-				}
-				bufs++;
-#ifdef RTE_LIBRTE_IEEE1588
-				enable_tx_tstamp(&fd_arr[loop]);
-#endif
-				continue;
-			}
-
-			/* Not a hw_pkt pool allocated frame */
-			if (unlikely(!mp)) {
-				DPAA2_PMD_ERR("Tx packet has no mempool");
-				goto send_n_return;
-			}
-
-			if (mp->ops_index != priv->mem_ops_index) {
-				DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					DPAA2_PMD_ERR("S/G support not added"
-						" for non hw offload buffer");
-					goto send_n_return;
-				}
-				if (eth_copy_mbuf_to_fd(eth_data, *bufs,
-							&fd_arr[loop])) {
-					goto send_n_return;
-				}
-				/* free the original packet */
-				rte_pktmbuf_free(*bufs);
-			} else {
-				bpid = mempool_to_bpid(mp);
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					if (eth_mbuf_to_sg_fd(*bufs,
-							priv->tx_sg_pool,
-							&fd_arr[loop],
-							buf_to_free,
-							&free_count,
-							loop,
-							bpid))
-						goto send_n_return;
-				} else {
-					eth_mbuf_to_fd(*bufs,
-							&fd_arr[loop],
-							buf_to_free,
-							&free_count,
-							loop, bpid);
-				}
-			}
-#ifdef RTE_LIBRTE_IEEE1588
-			enable_tx_tstamp(&fd_arr[loop]);
-#endif
-			bufs++;
-		}
-
-		loop = 0;
-		retry_count = 0;
-		while (loop < frames_to_send) {
-			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
-					&fd_arr[loop], &flags[loop],
-					frames_to_send - loop);
-			if (unlikely(ret < 0)) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
-					num_tx += loop;
-					nb_pkts -= loop;
-					goto send_n_return;
-				}
-			} else {
-				loop += ret;
-				retry_count = 0;
-			}
-		}
-
-		num_tx += loop;
-		nb_pkts -= loop;
-	}
-	dpaa2_q->tx_pkts += num_tx;
-
-	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	return num_tx;
-
-send_n_return:
-	/* send any already prepared fd */
-	if (loop) {
-		unsigned int i = 0;
-
-		retry_count = 0;
-		while (i < loop) {
-			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
-							 &fd_arr[i],
-							 &flags[i],
-							 loop - i);
-			if (unlikely(ret < 0)) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT)
-					break;
-			} else {
-				i += ret;
-				retry_count = 0;
-			}
-		}
-		num_tx += i;
-	}
-skip_tx:
-	dpaa2_q->tx_pkts += num_tx;
-	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	return num_tx;
-sw_td:
-	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	/* free the pending buffers */
-	rte_pktmbuf_free_bulk(bufs, nb_pkts);
-
-	num_tx += nb_pkts;
-	dpaa2_q->tx_pkts += num_tx;
-
-	return num_tx;
-}
-
 void
 dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
 	struct dpaa2_queue *dpaa2_q)
@@ -1943,9 +1703,9 @@ dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
 	rte_pktmbuf_free(m);
 }
 
-static void
+static __rte_always_inline struct dpaa2_queue *
 dpaa2_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
-			     struct rte_mbuf *m,
+			     struct rte_mbuf *m, uint32_t dca_flags,
 			     struct qbman_eq_desc *eqdesc)
 {
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
@@ -1953,11 +1713,11 @@ dpaa2_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
 	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
 	struct eqresp_metadata *eqresp_meta;
 	uint16_t orpid, seqnum;
-	uint8_t dq_idx;
-
-	qbman_eq_desc_set_fq(eqdesc, dpaa2_q->fqid);
 
+	qbman_eq_desc_clear(eqdesc);
 	if (*dpaa2_seqn(m) & DPAA2_ENQUEUE_FLAG_ORP) {
+		dpaa2_q = priv->tx_vq[0];
+		qbman_eq_desc_set_fq(eqdesc, dpaa2_q->fqid);
 		orpid = (*dpaa2_seqn(m) & DPAA2_EQCR_OPRID_MASK) >>
 			DPAA2_EQCR_OPRID_SHIFT;
 		seqnum = (*dpaa2_seqn(m) & DPAA2_EQCR_SEQNUM_MASK) >>
@@ -1982,12 +1742,90 @@ dpaa2_set_enqueue_descriptor(struct dpaa2_queue *dpaa2_q,
 			qbman_eq_desc_set_orp(eqdesc, 0, orpid, seqnum, 0);
 		}
 	} else {
-		dq_idx = *dpaa2_seqn(m) - 1;
-		qbman_eq_desc_set_dca(eqdesc, 1, dq_idx, 0);
-		DPAA2_PER_LCORE_DQRR_SIZE--;
-		DPAA2_PER_LCORE_DQRR_HELD &= ~(UINT64_C(1) << dq_idx);
+		qbman_eq_desc_set_no_orp(eqdesc, DPAA2_EQ_RESP_ERR_FQ);
+		qbman_eq_desc_set_fq(eqdesc, dpaa2_q->fqid);
+		if (dca_flags) {
+			qbman_eq_desc_set_dca(eqdesc, 1,
+				dca_flags & QBMAN_EQCR_DCA_IDXMASK, 0);
+		}
+	}
+	return dpaa2_q;
+}
+
+static __rte_always_inline int
+dpaa2_dev_tx_build_slow_fd(struct rte_eth_dev_data *eth_data, struct rte_mbuf *m,
+	struct rte_mempool *mp, struct qbman_fd *fd,
+	struct sw_buf_free *buf_to_free, uint32_t *free_count,
+	uint32_t pkt_id, bool *copied)
+{
+	const struct dpaa2_dev_priv *priv = eth_data->dev_private;
+	uint16_t bpid;
+	int ret;
+
+	if (unlikely(!mp)) {
+		DPAA2_PMD_ERR("Tx packet has no mempool");
+		return -EINVAL;
+	}
+
+	if (mp->ops_index != priv->mem_ops_index) {
+		DPAA2_PMD_WARN("Non DPAA2 buffer pool");
+		if (unlikely(m->nb_segs > 1)) {
+			DPAA2_PMD_ERR("S/G not supp for non hw offload buffer");
+			return -ENOTSUP;
+		}
+		ret = eth_copy_mbuf_to_fd(eth_data, m, fd);
+		if (ret)
+			return ret;
+		*copied = true;
+		buf_to_free[*free_count].seg = m;
+		buf_to_free[(*free_count)++].pkt_id = pkt_id;
+	} else {
+		bpid = mempool_to_bpid(mp);
+		if (unlikely(m->nb_segs > 1))
+			return eth_mbuf_to_sg_fd(m, priv->tx_sg_pool, fd,
+				buf_to_free, free_count, pkt_id, bpid);
+		eth_mbuf_to_fd(m, fd, buf_to_free, free_count, pkt_id, bpid);
+	}
+	return 0;
+}
+
+static __rte_always_inline int
+dpaa2_dev_tx_enqueue_ordered(struct qbman_swp *swp,
+	struct qbman_eq_desc *eqdesc, struct qbman_fd *fd,
+	struct rte_mbuf **mbufs, struct dpaa2_seq_t *saved,
+	const uint32_t *dca_flags, uint32_t count)
+{
+	int ret;
+
+	dpaa2_eq_seq_prepare(mbufs, saved, count);
+	ret = qbman_swp_enqueue_multiple_desc(swp, eqdesc, fd, count);
+	dpaa2_eq_seq_finish(DPAA2_PER_LCORE_DPIO, mbufs, saved,
+		dca_flags, count, ret);
+	return ret;
+}
+
+static __rte_always_inline void
+dpaa2_dev_tx_free_copies(struct qbman_fd *fd, const bool *copied,
+	uint32_t sent, uint32_t count)
+{
+	uint32_t i;
+
+	for (i = sent; i < count; i++) {
+		if (copied[i])
+			dpaa2_dev_free_unsent_copy(&fd[i]);
+	}
+}
+
+static __rte_always_inline void
+dpaa2_dev_tx_free_sent_bufs(struct sw_buf_free *buf_to_free,
+	uint32_t free_count, uint32_t sent)
+{
+	uint32_t i;
+
+	for (i = 0; i < free_count; i++) {
+		if (buf_to_free[i].pkt_id < sent)
+			rte_pktmbuf_free_seg(buf_to_free[i].seg);
 	}
-	*dpaa2_seqn(m) = DPAA2_INVALID_MBUF_SEQN;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_tx_multi_txq_ordered)
@@ -1996,7 +1834,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
 	/* Function to transmit the frames to multiple queues respectively.*/
-	uint32_t loop, i, retry_count;
+	uint32_t loop, retry_count;
 	int32_t ret;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
 	uint32_t frames_to_send, num_free_eq_desc = 0;
@@ -2004,13 +1842,16 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	struct dpaa2_queue *dpaa2_q[MAX_TX_RING_SLOTS];
 	struct qbman_swp *swp;
-	uint16_t bpid;
 	struct rte_mbuf *mi;
 	struct rte_eth_dev_data *eth_data;
 	struct dpaa2_dev_priv *priv;
-	struct dpaa2_queue *order_sendq;
 	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
 	uint32_t free_count = 0;
+	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	uint32_t dca_flags[MAX_TX_RING_SLOTS];
+	uint16_t response_pi[MAX_TX_RING_SLOTS];
+	bool copied[MAX_TX_RING_SLOTS];
 
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
 		ret = dpaa2_affine_qbman_swp();
@@ -2026,6 +1867,11 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
 	for (loop = 0; loop < frames_to_send; loop++) {
+		response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
+		mbufs[loop] = *bufs;
+		copied[loop] = false;
+		dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
+			dpaa2_seq(*bufs), DPAA2_PER_LCORE_DPIO);
 		dpaa2_q[loop] = (struct dpaa2_queue *)queue[loop];
 		eth_data = dpaa2_q[loop]->eth_data;
 		priv = eth_data->dev_private;
@@ -2053,19 +1899,8 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		}
 
 		/* Prepare enqueue descriptor */
-		qbman_eq_desc_clear(&eqdesc[loop]);
-
-		if (*dpaa2_seqn(*bufs) && priv->en_ordered) {
-			order_sendq = (struct dpaa2_queue *)priv->tx_vq[0];
-			dpaa2_set_enqueue_descriptor(order_sendq,
-						     (*bufs),
-						     &eqdesc[loop]);
-		} else {
-			qbman_eq_desc_set_no_orp(&eqdesc[loop],
-							 DPAA2_EQ_RESP_ERR_FQ);
-			qbman_eq_desc_set_fq(&eqdesc[loop],
-						     dpaa2_q[loop]->fqid);
-		}
+		dpaa2_set_enqueue_descriptor(dpaa2_q[loop], *bufs,
+			dca_flags[loop], &eqdesc[loop]);
 
 		if (likely(RTE_MBUF_DIRECT(*bufs))) {
 			mp = (*bufs)->pool;
@@ -2086,95 +1921,71 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			mi = rte_mbuf_from_indirect(*bufs);
 			mp = mi->pool;
 		}
-		/* Not a hw_pkt pool allocated frame */
-		if (unlikely(!mp)) {
-			DPAA2_PMD_ERR("Tx packet has no mempool");
+		if (dpaa2_dev_tx_build_slow_fd(eth_data, *bufs, mp, &fd_arr[loop],
+			buf_to_free, &free_count, loop, &copied[loop]))
 			goto send_frames;
-		}
-
-		if (mp->ops_index != priv->mem_ops_index) {
-			DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-			if (unlikely((*bufs)->nb_segs > 1)) {
-				DPAA2_PMD_ERR(
-					"S/G not supp for non hw offload buffer");
-				goto send_frames;
-			}
-			if (eth_copy_mbuf_to_fd(eth_data, *bufs,
-						&fd_arr[loop])) {
-				goto send_frames;
-			}
-			/* free the original packet */
-			rte_pktmbuf_free(*bufs);
-		} else {
-			bpid = mempool_to_bpid(mp);
-			if (unlikely((*bufs)->nb_segs > 1)) {
-				if (eth_mbuf_to_sg_fd(*bufs,
-						      priv->tx_sg_pool,
-						      &fd_arr[loop],
-						      buf_to_free,
-						      &free_count,
-						      loop,
-						      bpid))
-					goto send_frames;
-			} else {
-				eth_mbuf_to_fd(*bufs,
-						&fd_arr[loop],
-						buf_to_free,
-						&free_count,
-						loop, bpid);
-			}
-		}
 
 		bufs++;
 	}
 
 send_frames:
+	if (loop < frames_to_send)
+		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
 	frames_to_send = loop;
 	loop = 0;
 	retry_count = 0;
 	while (loop < frames_to_send) {
-		ret = qbman_swp_enqueue_multiple_desc(swp, &eqdesc[loop],
-				&fd_arr[loop],
-				frames_to_send - loop);
+		ret = dpaa2_dev_tx_enqueue_ordered(swp, &eqdesc[loop],
+			&fd_arr[loop], &mbufs[loop], &saved[loop],
+			&dca_flags[loop], frames_to_send - loop);
 		if (likely(ret > 0)) {
 			loop += ret;
 			retry_count = 0;
 		} else {
 			retry_count++;
-			if (retry_count > DPAA2_MAX_TX_RETRY_COUNT)
+			if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+				DPAA2_PMD_ERR("Enqueue made no progress");
 				break;
+			}
 		}
 	}
 
-	for (i = 0; i < free_count; i++) {
-		if (buf_to_free[i].pkt_id < loop)
-			rte_pktmbuf_free_seg(buf_to_free[i].seg);
-	}
+	if (loop < frames_to_send)
+		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+	dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
+	dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
 	return loop;
 }
 
-/* Callback to handle sending ordered packets through WRIOP based interface */
+/* Handle DCA/ORP and mixed bursts through WRIOP. */
 uint16_t
 dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
 	/* Function to transmit the frames to given device and VQ*/
-	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
+	struct dpaa2_queue *dpaa2_q = queue;
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	struct dpaa2_queue *order_sendq = (struct dpaa2_queue *)priv->tx_vq[0];
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	struct rte_mbuf *mi;
+	struct rte_mbuf *mi, *mbufs[MAX_TX_RING_SLOTS];
 	struct rte_mempool *mp;
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	struct qbman_swp *swp;
-	uint32_t frames_to_send, num_free_eq_desc;
-	uint32_t loop, retry_count;
+	uint32_t frames_to_send, num_free_eq_desc, loop, retry_count, free_count = 0;
 	int32_t ret;
 	uint16_t num_tx = 0;
-	uint16_t bpid;
 	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
-	uint32_t free_count = 0;
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	uint32_t dca_flags[MAX_TX_RING_SLOTS];
+	uint16_t response_pi[MAX_TX_RING_SLOTS];
+	bool copied[MAX_TX_RING_SLOTS], build_failed;
+#ifdef RTE_LIBRTE_IEEE1588
+	struct dpaa2_queue *sendq;
+	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
+	uint32_t i;
+#endif
 
+	if (!nb_pkts)
+		return 0;
 	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
 		ret = dpaa2_affine_qbman_swp();
 		if (ret) {
@@ -2193,6 +2004,8 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	 * of packet can be enqueued when ordered queues are being used.
 	 */
 	while (nb_pkts) {
+		build_failed = false;
+		free_count = 0;
 		/*Check if the queue is congested*/
 		retry_count = 0;
 		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
@@ -2207,33 +2020,211 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
 
-		if (!priv->en_loose_ordered) {
-			if (*dpaa2_seqn(*bufs) & DPAA2_ENQUEUE_FLAG_ORP) {
-				num_free_eq_desc = dpaa2_free_eq_descriptors();
-				if (num_free_eq_desc < frames_to_send)
-					frames_to_send = num_free_eq_desc;
-			}
-		}
+		num_free_eq_desc = 0;
 
 		for (loop = 0; loop < frames_to_send; loop++) {
+			response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
+			mbufs[loop] = *bufs;
+			copied[loop] = false;
+			dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
+				dpaa2_seq(*bufs), DPAA2_PER_LCORE_DPIO);
+			if (!priv->en_loose_ordered &&
+				(*dpaa2_seqn(*bufs) & DPAA2_ENQUEUE_FLAG_ORP)) {
+				if (!num_free_eq_desc)
+					num_free_eq_desc = dpaa2_free_eq_descriptors();
+				if (!num_free_eq_desc)
+					goto send_n_return;
+				num_free_eq_desc--;
+			}
 			/*Prepare enqueue descriptor*/
-			qbman_eq_desc_clear(&eqdesc[loop]);
+#ifdef RTE_LIBRTE_IEEE1588
+			sendq =
+#endif
+				dpaa2_set_enqueue_descriptor(dpaa2_q, *bufs,
+					dca_flags[loop], &eqdesc[loop]);
+#ifdef RTE_LIBRTE_IEEE1588
+			timestamp_queue[loop] = NULL;
+			if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+				if (!sendq->tx_conf_queue) {
+					DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
+					goto send_n_return;
+				}
+				timestamp_queue[loop] = sendq->tx_conf_queue;
+			}
+#endif
 
-			if (*dpaa2_seqn(*bufs)) {
-				/* Use only queue 0 for Tx in case of atomic/
-				 * ordered packets as packets can get unordered
-				 * when being transmitted out from the interface
+			if (likely(RTE_MBUF_DIRECT(*bufs))) {
+				mp = (*bufs)->pool;
+				/* Check the basic scenario and set
+				 * the FD appropriately here itself.
 				 */
-				dpaa2_set_enqueue_descriptor(order_sendq,
-							     (*bufs),
-							     &eqdesc[loop]);
+				if (likely(mp && mp->ops_index ==
+				    priv->mem_ops_index &&
+				    (*bufs)->nb_segs == 1 &&
+				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
+					DPAA2_MBUF_TO_CONTIG_FD((*bufs), &fd_arr[loop],
+						mempool_to_bpid(mp));
+					goto fd_ready;
+				}
+			} else {
+				mi = rte_mbuf_from_indirect(*bufs);
+				mp = mi->pool;
+			}
+			if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
+				if (unlikely((*bufs)->nb_segs > 1)) {
+					mp = (*bufs)->pool;
+					if (eth_mbuf_to_sg_fd(*bufs,
+						priv->tx_sg_pool, &fd_arr[loop],
+						buf_to_free, &free_count, loop,
+						mempool_to_bpid(mp)))
+						goto send_n_return;
+				} else {
+					eth_mbuf_to_fd(*bufs, &fd_arr[loop],
+						buf_to_free, &free_count, loop, 0);
+				}
+				goto fd_ready;
+			}
+			if (dpaa2_dev_tx_build_slow_fd(eth_data, *bufs, mp, &fd_arr[loop],
+				buf_to_free, &free_count, loop, &copied[loop]))
+				goto send_n_return;
+fd_ready:
+#ifdef RTE_LIBRTE_IEEE1588
+			enable_tx_tstamp(&fd_arr[loop]);
+			if (timestamp_queue[loop])
+				dpaa2_dev_tx_conf(timestamp_queue[loop]);
+#endif
+			bufs++;
+		}
+
+		goto send_frames;
+send_n_return:
+		build_failed = true;
+		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+send_frames:
+		frames_to_send = loop;
+		loop = 0;
+		retry_count = 0;
+		while (loop < frames_to_send) {
+			ret = dpaa2_dev_tx_enqueue_ordered(swp, &eqdesc[loop],
+				&fd_arr[loop], &mbufs[loop], &saved[loop],
+				&dca_flags[loop], frames_to_send - loop);
+			if (unlikely(ret <= 0)) {
+				retry_count++;
+				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+					DPAA2_PMD_ERR("Enqueue made no progress");
+					break;
+				}
 			} else {
-				qbman_eq_desc_set_no_orp(&eqdesc[loop],
-							 DPAA2_EQ_RESP_ERR_FQ);
-				qbman_eq_desc_set_fq(&eqdesc[loop],
-						     dpaa2_q->fqid);
+#ifdef RTE_LIBRTE_IEEE1588
+				for (i = loop; i < loop + (uint32_t)ret; i++) {
+					if (timestamp_queue[i]) {
+						priv->next_tx_conf_queue = timestamp_queue[i];
+						priv->tx_timestamp = 0;
+					}
+				}
+#endif
+				loop += ret;
+				retry_count = 0;
 			}
+		}
 
+		num_tx += loop;
+		nb_pkts -= loop;
+		if (loop < frames_to_send)
+			DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+		dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
+		free_count = 0;
+		dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
+		if (build_failed || loop < frames_to_send)
+			break;
+	}
+skip_tx:
+	dpaa2_q->tx_pkts += num_tx;
+	return num_tx;
+sw_td:
+	/* free the pending buffers */
+	rte_pktmbuf_free_bulk(bufs, nb_pkts);
+
+	num_tx += nb_pkts;
+	dpaa2_q->tx_pkts += num_tx;
+
+	return num_tx;
+}
+
+/*
+ * Callback to handle sending packets through WRIOP based interface
+ */
+uint16_t
+dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
+{
+	/* Function to transmit the frames to given device and VQ*/
+	uint32_t loop, retry_count;
+	int32_t ret;
+	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
+	struct rte_mbuf *mi;
+	uint32_t frames_to_send;
+	struct rte_mempool *mp;
+	struct qbman_eq_desc eqdesc;
+	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
+	struct qbman_swp *swp;
+	uint16_t num_tx = 0;
+	uint16_t bpid;
+	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
+	struct dpaa2_dev_priv *priv = eth_data->dev_private;
+	uint32_t flags[MAX_TX_RING_SLOTS] = {0};
+	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
+	uint32_t free_count = 0;
+	uint32_t batch_free_start;
+	uint32_t prefix_sent = 0;
+	bool ordered = false;
+
+	if (!nb_pkts)
+		return 0;
+
+	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
+		ret = dpaa2_affine_qbman_swp();
+		if (ret) {
+			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
+				rte_gettid());
+			return 0;
+		}
+	}
+	swp = DPAA2_PER_LCORE_PORTAL;
+
+	/*Prepare enqueue descriptor*/
+	qbman_eq_desc_clear(&eqdesc);
+	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
+	qbman_eq_desc_set_fq(&eqdesc, dpaa2_q->fqid);
+
+	/*Clear the unused FD fields before sending*/
+	while (nb_pkts) {
+		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
+		batch_free_start = free_count;
+
+		/*Check if the queue is congested*/
+		retry_count = 0;
+		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
+			retry_count++;
+			/* Retry for some time before giving up */
+			if (retry_count > CONG_RETRY_COUNT) {
+				if (dpaa2_q->tm_sw_td)
+					goto sw_td;
+				goto skip_tx;
+			}
+		}
+
+		for (loop = 0; loop < frames_to_send; loop++) {
+			if (unlikely(*dpaa2_seqn(*bufs) &
+				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA)))
+				goto send_ordered;
+#ifdef RTE_LIBRTE_IEEE1588
+			if (!num_tx && !loop &&
+				((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST)) {
+				priv->next_tx_conf_queue = dpaa2_q->tx_conf_queue;
+				dpaa2_dev_tx_conf(dpaa2_q->tx_conf_queue);
+				priv->tx_timestamp = 0;
+			}
+#endif
 			if (likely(RTE_MBUF_DIRECT(*bufs))) {
 				mp = (*bufs)->pool;
 				/* Check the basic scenario and set
@@ -2246,13 +2237,38 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 					DPAA2_MBUF_TO_CONTIG_FD((*bufs),
 						&fd_arr[loop],
 						mempool_to_bpid(mp));
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+					rte_mempool_check_cookies
+						(rte_mempool_from_obj((void *)*bufs),
+						(void **)bufs, 1, 0);
+#endif
 					bufs++;
+#ifdef RTE_LIBRTE_IEEE1588
+					enable_tx_tstamp(&fd_arr[loop]);
+#endif
 					continue;
 				}
 			} else {
 				mi = rte_mbuf_from_indirect(*bufs);
 				mp = mi->pool;
 			}
+			if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
+				if (unlikely((*bufs)->nb_segs > 1)) {
+					mp = (*bufs)->pool;
+					if (eth_mbuf_to_sg_fd(*bufs, priv->tx_sg_pool,
+						&fd_arr[loop], buf_to_free, &free_count,
+						loop, mempool_to_bpid(mp)))
+						goto send_n_return;
+				} else {
+					eth_mbuf_to_fd(*bufs, &fd_arr[loop],
+						buf_to_free, &free_count, loop, 0);
+				}
+				bufs++;
+#ifdef RTE_LIBRTE_IEEE1588
+				enable_tx_tstamp(&fd_arr[loop]);
+#endif
+				continue;
+			}
 			/* Not a hw_pkt pool allocated frame */
 			if (unlikely(!mp)) {
 				DPAA2_PMD_ERR("Tx packet has no mempool");
@@ -2276,12 +2292,12 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				bpid = mempool_to_bpid(mp);
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					if (eth_mbuf_to_sg_fd(*bufs,
-							      priv->tx_sg_pool,
-							      &fd_arr[loop],
-							      buf_to_free,
-							      &free_count,
-							      loop,
-							      bpid))
+							priv->tx_sg_pool,
+							&fd_arr[loop],
+							buf_to_free,
+							&free_count,
+							loop,
+							bpid))
 						goto send_n_return;
 				} else {
 					eth_mbuf_to_fd(*bufs,
@@ -2291,14 +2307,17 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 							loop, bpid);
 				}
 			}
+#ifdef RTE_LIBRTE_IEEE1588
+			enable_tx_tstamp(&fd_arr[loop]);
+#endif
 			bufs++;
 		}
 
 		loop = 0;
 		retry_count = 0;
 		while (loop < frames_to_send) {
-			ret = qbman_swp_enqueue_multiple_desc(swp,
-					&eqdesc[loop], &fd_arr[loop],
+			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
+					&fd_arr[loop], &flags[loop],
 					frames_to_send - loop);
 			if (unlikely(ret < 0)) {
 				retry_count++;
@@ -2317,6 +2336,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		nb_pkts -= loop;
 	}
 	dpaa2_q->tx_pkts += num_tx;
+
 	for (loop = 0; loop < free_count; loop++) {
 		if (buf_to_free[loop].pkt_id < num_tx)
 			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
@@ -2324,33 +2344,44 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 	return num_tx;
 
+send_ordered:
+	/* Do not submit the event suffix until the ordinary prefix is accepted. */
+	frames_to_send = loop;
+	ordered = true;
 send_n_return:
 	/* send any already prepared fd */
 	if (loop) {
-		unsigned int i = 0;
-
 		retry_count = 0;
-		while (i < loop) {
-			ret = qbman_swp_enqueue_multiple_desc(swp,
-				       &eqdesc[i], &fd_arr[i], loop - i);
-			if (unlikely(ret < 0)) {
+		while (prefix_sent < loop) {
+			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
+				&fd_arr[prefix_sent], &flags[prefix_sent],
+				loop - prefix_sent);
+			if (unlikely(ret < 0 || (ordered && !ret))) {
 				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT)
+				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+					if (ordered)
+						DPAA2_PMD_ERR("Enqueue made no progress");
 					break;
+				}
 			} else {
-				i += ret;
+				prefix_sent += ret;
 				retry_count = 0;
 			}
 		}
-		num_tx += i;
+		num_tx += prefix_sent;
 	}
 skip_tx:
 	dpaa2_q->tx_pkts += num_tx;
 	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
+		if (ordered ?
+			(loop < batch_free_start || buf_to_free[loop].pkt_id < prefix_sent) :
+			buf_to_free[loop].pkt_id < num_tx)
 			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
 	}
 
+	if (ordered && prefix_sent == frames_to_send)
+		return num_tx + dpaa2_dev_tx_ordered(queue, bufs,
+			nb_pkts - frames_to_send);
 	return num_tx;
 sw_td:
 	for (loop = 0; loop < free_count; loop++) {
-- 
2.43.0


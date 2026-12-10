Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3B5606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=LgaL8o5F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A4E2742F08;
	Thu, 10 Dec 2026 13:30:38 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 364C24279C
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:10 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 1354660000B1;
 Thu, 10 Dec 2026 13:30:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7VT-CykLzmTF; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 6F0FA600049C;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 6F0FA600049C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905807;
 bh=9IEtKVuMpjLG1L+aDl0HqGMCPibCw4xaycxFbryo1fA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=LgaL8o5FGr+7FiaR8YviIpo8Us/ZdnbemFlC7Z95/NFH9t6+qsbYzom+NWNELkhwh
 EqyTzLOGeleL1MpCJwXRFkqeivD0yfWIYcmo+bj7Bj4aSwgcYWSkxuF1dPhPj5pZyE
 xo5NscUNhr444q6AeXO1Yuj2E2zZ6vCIxqr49lkP+sQmw/cZyfh1bwC6zKWVgAl1Cl
 14OaBbxHNz/ApYKwxQ5ll4y8cufS9heinBynN2nPFFW0ODykO8dpwCg5vq0kvAHCnf
 2TAayrNt7ELm9tnnBcE+xau5sC6XdfAI5mE8G6Y6ljNER6+K0qhGtOMqzsui/bDbYc
 Gh7SxEUY+pY4w==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id EEB8E18000B6;
 Thu, 10 Dec 2026 20:30:06 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 55/60] net/dpaa2: share ordered Tx path and timestamp handling
Date: Thu, 10 Dec 2026 17:59:36 +0530
Message-ID: <20261210122942.1609436-56-prashant.gupta_3@nxp.com>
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

Reuse dpaa2_dev_tx_multi_txq_ordered() for the single queue
ordered Tx path to eliminate duplicated enqueue and frame
preparation logic.

While doing so, update IEEE1588 Tx timestamp handling to use
the private data associated with the selected Tx confirmation
queue. This ensures timestamp state is updated for the correct
device when timestamp offload is requested.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_rxtx.c | 256 ++++++++++-----------------------
 1 file changed, 78 insertions(+), 178 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 991f098f04..c4e215bc0a 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1802,6 +1802,14 @@ dpaa2_dev_tx_build_slow_fd(struct rte_eth_dev_data *eth_data, struct rte_mbuf *m
 		return -EINVAL;
 	}
 
+	if (unlikely(RTE_MBUF_HAS_EXTBUF(m))) {
+		if (m->nb_segs > 1)
+			return eth_mbuf_to_sg_fd(m, priv->tx_sg_pool, fd,
+				buf_to_free, free_count, pkt_id, 0);
+		eth_mbuf_to_fd(m, fd, buf_to_free, free_count, pkt_id, 0);
+		return 0;
+	}
+
 	if (mp->ops_index != priv->mem_ops_index) {
 		DPAA2_PMD_WARN("Non DPAA2 buffer pool");
 		if (unlikely(m->nb_segs > 1)) {
@@ -1825,7 +1833,7 @@ dpaa2_dev_tx_build_slow_fd(struct rte_eth_dev_data *eth_data, struct rte_mbuf *m
 }
 
 static __rte_always_inline int
-dpaa2_dev_tx_enqueue_ordered(struct qbman_swp *swp,
+dpaa2_dev_tx_enqueue_ordered(struct dpaa2_dpio_dev *dpio,
 	struct qbman_eq_desc *eqdesc, struct qbman_fd *fd,
 	struct rte_mbuf **mbufs, struct dpaa2_seq_t *saved,
 	const uint32_t *dca_flags, uint32_t count)
@@ -1833,9 +1841,8 @@ dpaa2_dev_tx_enqueue_ordered(struct qbman_swp *swp,
 	int ret;
 
 	dpaa2_eq_seq_prepare(mbufs, saved, count);
-	ret = qbman_swp_enqueue_multiple_desc(swp, eqdesc, fd, count);
-	dpaa2_eq_seq_finish(DPAA2_PER_LCORE_DPIO, mbufs, saved,
-		dca_flags, count, ret);
+	ret = qbman_swp_enqueue_multiple_desc(dpio->sw_portal, eqdesc, fd, count);
+	dpaa2_eq_seq_finish(dpio, mbufs, saved, dca_flags, count, ret);
 	return ret;
 }
 
@@ -1866,7 +1873,7 @@ dpaa2_dev_tx_free_sent_bufs(struct sw_buf_free *buf_to_free,
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_tx_multi_txq_ordered)
 uint16_t
 dpaa2_dev_tx_multi_txq_ordered(void **queue,
-		struct rte_mbuf **bufs, uint16_t nb_pkts)
+	struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
 	/* Function to transmit the frames to multiple queues respectively.*/
 	uint32_t loop, retry_count;
@@ -1876,7 +1883,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	struct rte_mempool *mp;
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
 	struct dpaa2_queue *dpaa2_q[MAX_TX_RING_SLOTS];
-	struct qbman_swp *swp;
+	struct dpaa2_dpio_dev *dpio;
 	struct rte_mbuf *mi;
 	struct rte_eth_dev_data *eth_data;
 	struct dpaa2_dev_priv *priv;
@@ -1887,26 +1894,27 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	uint16_t response_pi[MAX_TX_RING_SLOTS];
 	bool copied[MAX_TX_RING_SLOTS];
+#ifdef RTE_LIBRTE_IEEE1588
+	struct dpaa2_queue *sendq;
+	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
+	struct dpaa2_dev_priv *ts_priv;
+	uint32_t i;
+#endif
 
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR(
-				"Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
-		}
+	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
+	if (unlikely(!dpio)) {
+		DPAA2_PMD_ERR("Failed to allocate IO portal");
+		return 0;
 	}
-	swp = DPAA2_PER_LCORE_PORTAL;
 
-	frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
+	frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
 
 	for (loop = 0; loop < frames_to_send; loop++) {
-		response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
+		response_pi[loop] = dpio->eqresp_pi;
 		mbufs[loop] = *bufs;
 		copied[loop] = false;
 		dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
-			dpaa2_seq(*bufs), DPAA2_PER_LCORE_DPIO);
+			dpaa2_seq(*bufs), dpio);
 		dpaa2_q[loop] = (struct dpaa2_queue *)queue[loop];
 		eth_data = dpaa2_q[loop]->eth_data;
 		priv = eth_data->dev_private;
@@ -1934,8 +1942,21 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		}
 
 		/* Prepare enqueue descriptor */
+#ifdef RTE_LIBRTE_IEEE1588
+		sendq =
+#endif
 		dpaa2_set_enqueue_descriptor(dpaa2_q[loop], *bufs,
 			dca_flags[loop], &eqdesc[loop]);
+#ifdef RTE_LIBRTE_IEEE1588
+		timestamp_queue[loop] = NULL;
+		if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+			if (!sendq->tx_conf_queue) {
+				DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
+				goto send_frames;
+			}
+			timestamp_queue[loop] = sendq->tx_conf_queue;
+		}
+#endif
 
 		if (likely(RTE_MBUF_DIRECT(*bufs))) {
 			mp = (*bufs)->pool;
@@ -1949,9 +1970,16 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 				DPAA2_MBUF_TO_CONTIG_FD((*bufs),
 					&fd_arr[loop],
 					mempool_to_bpid(mp));
+#ifdef RTE_LIBRTE_IEEE1588
+				enable_tx_tstamp(&fd_arr[loop]);
+				if (timestamp_queue[loop])
+					dpaa2_dev_tx_conf(timestamp_queue[loop]);
+#endif
 				bufs++;
 				continue;
 			}
+		} else if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
+			mp = (*bufs)->pool;
 		} else {
 			mi = rte_mbuf_from_indirect(*bufs);
 			mp = mi->pool;
@@ -1959,21 +1987,35 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		if (dpaa2_dev_tx_build_slow_fd(eth_data, *bufs, mp, &fd_arr[loop],
 			buf_to_free, &free_count, loop, &copied[loop]))
 			goto send_frames;
+#ifdef RTE_LIBRTE_IEEE1588
+		enable_tx_tstamp(&fd_arr[loop]);
+		if (timestamp_queue[loop])
+			dpaa2_dev_tx_conf(timestamp_queue[loop]);
+#endif
 
 		bufs++;
 	}
 
 send_frames:
 	if (loop < frames_to_send)
-		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+		dpio->eqresp_pi = response_pi[loop];
 	frames_to_send = loop;
 	loop = 0;
 	retry_count = 0;
 	while (loop < frames_to_send) {
-		ret = dpaa2_dev_tx_enqueue_ordered(swp, &eqdesc[loop],
+		ret = dpaa2_dev_tx_enqueue_ordered(dpio, &eqdesc[loop],
 			&fd_arr[loop], &mbufs[loop], &saved[loop],
 			&dca_flags[loop], frames_to_send - loop);
 		if (likely(ret > 0)) {
+#ifdef RTE_LIBRTE_IEEE1588
+			for (i = loop; i < loop + (uint32_t)ret; i++) {
+				if (timestamp_queue[i]) {
+					ts_priv = timestamp_queue[i]->eth_data->dev_private;
+					ts_priv->next_tx_conf_queue = timestamp_queue[i];
+					ts_priv->tx_timestamp = 0;
+				}
+			}
+#endif
 			loop += ret;
 			retry_count = 0;
 		} else {
@@ -1986,7 +2028,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	}
 
 	if (loop < frames_to_send)
-		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
+		dpio->eqresp_pi = response_pi[loop];
 	dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
 	dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
 	return loop;
@@ -1996,51 +2038,19 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 uint16_t
 dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
-	/* Function to transmit the frames to given device and VQ*/
 	struct dpaa2_queue *dpaa2_q = queue;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	struct rte_mbuf *mi, *mbufs[MAX_TX_RING_SLOTS];
-	struct rte_mempool *mp;
-	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
-	struct qbman_swp *swp;
-	uint32_t frames_to_send, num_free_eq_desc, loop, retry_count, free_count = 0;
-	int32_t ret;
-	uint16_t num_tx = 0;
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
-	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
-	uint32_t dca_flags[MAX_TX_RING_SLOTS];
-	uint16_t response_pi[MAX_TX_RING_SLOTS];
-	bool copied[MAX_TX_RING_SLOTS], build_failed;
-#ifdef RTE_LIBRTE_IEEE1588
-	struct dpaa2_queue *sendq;
-	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
-	uint32_t i;
-#endif
+	struct dpaa2_dpio_dev *dpio;
+	void *mq[MAX_TX_RING_SLOTS];
+	uint32_t frames_to_send, loop, retry_count;
+	uint16_t num_tx = 0, sent;
 
 	if (!nb_pkts)
 		return 0;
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
-			   eth_data, dpaa2_q->fqid);
+	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
+	if (unlikely(!dpio))
+		return 0;
 
-	/* This would also handle normal and atomic queues as any type
-	 * of packet can be enqueued when ordered queues are being used.
-	 */
 	while (nb_pkts) {
-		build_failed = false;
-		free_count = 0;
 		/*Check if the queue is congested*/
 		retry_count = 0;
 		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
@@ -2053,124 +2063,14 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 		}
 
-		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
-
-		num_free_eq_desc = 0;
-
-		for (loop = 0; loop < frames_to_send; loop++) {
-			response_pi[loop] = DPAA2_PER_LCORE_DPIO->eqresp_pi;
-			mbufs[loop] = *bufs;
-			copied[loop] = false;
-			dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
-				dpaa2_seq(*bufs), DPAA2_PER_LCORE_DPIO);
-			if (!priv->en_loose_ordered &&
-				(*dpaa2_seqn(*bufs) & DPAA2_ENQUEUE_FLAG_ORP)) {
-				if (!num_free_eq_desc)
-					num_free_eq_desc = dpaa2_free_eq_descriptors();
-				if (!num_free_eq_desc)
-					goto send_n_return;
-				num_free_eq_desc--;
-			}
-			/*Prepare enqueue descriptor*/
-#ifdef RTE_LIBRTE_IEEE1588
-			sendq =
-#endif
-				dpaa2_set_enqueue_descriptor(dpaa2_q, *bufs,
-					dca_flags[loop], &eqdesc[loop]);
-#ifdef RTE_LIBRTE_IEEE1588
-			timestamp_queue[loop] = NULL;
-			if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-				if (!sendq->tx_conf_queue) {
-					DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
-					goto send_n_return;
-				}
-				timestamp_queue[loop] = sendq->tx_conf_queue;
-			}
-#endif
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
-					DPAA2_MBUF_TO_CONTIG_FD((*bufs), &fd_arr[loop],
-						mempool_to_bpid(mp));
-					goto fd_ready;
-				}
-			} else {
-				mi = rte_mbuf_from_indirect(*bufs);
-				mp = mi->pool;
-			}
-			if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					mp = (*bufs)->pool;
-					if (eth_mbuf_to_sg_fd(*bufs,
-						priv->tx_sg_pool, &fd_arr[loop],
-						buf_to_free, &free_count, loop,
-						mempool_to_bpid(mp)))
-						goto send_n_return;
-				} else {
-					eth_mbuf_to_fd(*bufs, &fd_arr[loop],
-						buf_to_free, &free_count, loop, 0);
-				}
-				goto fd_ready;
-			}
-			if (dpaa2_dev_tx_build_slow_fd(eth_data, *bufs, mp, &fd_arr[loop],
-				buf_to_free, &free_count, loop, &copied[loop]))
-				goto send_n_return;
-fd_ready:
-#ifdef RTE_LIBRTE_IEEE1588
-			enable_tx_tstamp(&fd_arr[loop]);
-			if (timestamp_queue[loop])
-				dpaa2_dev_tx_conf(timestamp_queue[loop]);
-#endif
-			bufs++;
-		}
-
-		goto send_frames;
-send_n_return:
-		build_failed = true;
-		DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
-send_frames:
-		frames_to_send = loop;
-		loop = 0;
-		retry_count = 0;
-		while (loop < frames_to_send) {
-			ret = dpaa2_dev_tx_enqueue_ordered(swp, &eqdesc[loop],
-				&fd_arr[loop], &mbufs[loop], &saved[loop],
-				&dca_flags[loop], frames_to_send - loop);
-			if (unlikely(ret <= 0)) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
-					DPAA2_PMD_ERR("Enqueue made no progress");
-					break;
-				}
-			} else {
-#ifdef RTE_LIBRTE_IEEE1588
-				for (i = loop; i < loop + (uint32_t)ret; i++) {
-					if (timestamp_queue[i]) {
-						priv->next_tx_conf_queue = timestamp_queue[i];
-						priv->tx_timestamp = 0;
-					}
-				}
-#endif
-				loop += ret;
-				retry_count = 0;
-			}
-		}
-
-		num_tx += loop;
-		nb_pkts -= loop;
-		if (loop < frames_to_send)
-			DPAA2_PER_LCORE_DPIO->eqresp_pi = response_pi[loop];
-		dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
-		free_count = 0;
-		dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
-		if (build_failed || loop < frames_to_send)
+		frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
+		for (loop = 0; loop < frames_to_send; loop++)
+			mq[loop] = dpaa2_q;
+		sent = dpaa2_dev_tx_multi_txq_ordered(mq, bufs, frames_to_send);
+		num_tx += sent;
+		nb_pkts -= sent;
+		bufs += sent;
+		if (sent < frames_to_send)
 			break;
 	}
 skip_tx:
-- 
2.43.0


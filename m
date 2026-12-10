Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454E6606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=C+hYlled
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A9DE140E13;
	Thu, 10 Dec 2026 13:30:35 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 4082C42D96;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 1F437600049D;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cFrvWhGL9MBE; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 803B8600048F;
 Thu, 10 Dec 2026 13:30:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 803B8600048F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905806;
 bh=hZ8UARY85532dztS7vnuEHR/+GyImIrzj4HRoBPWocs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=C+hYlledMoe+RWhFbBz9gDiwNwqEfnww2xbvVTCxx93ZLV5DMWGcmKj9H5PfaprEB
 WS6JwM1fnYHBby0JzWUx1tbBQPJ14aK+7gP89j3Px+CPYxLMs+uniquFsuYb+ZZIeT
 CvVRbEKMiT6FDALQopNR7SFNN3LNI8v6Xdpm2SeGxWfOfocq4PqqIf/sT78Gx0oN+2
 JXFFnIzwzTwZFzzQTnXGUeJucekuHcybq/gAGOvfvsHwsCsgYoXDBn6ZKzTy8Lqi5l
 IWBTjP12jLB47Yk/J3snOFHjHcJLD61Mb8bme43MwkMOmeM8WSDj8Mu1DcybxK6MoK
 LzySEAiEGeCrg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 8FF8D1800224;
 Thu, 10 Dec 2026 20:30:05 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 52/60] net/dpaa2: fix scatter-gather conversion in event Rx
Date: Thu, 10 Dec 2026 17:59:33 +0530
Message-ID: <20261210122942.1609436-53-prashant.gupta_3@nxp.com>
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

The parallel, atomic and ordered event Rx callbacks use the
single-buffer FD converter regardless of descriptor format.
For scatter-gather frames, this treats the SG table buffer as
packet data instead of reconstructing the mbuf chain.

Make the common FD converter handle both descriptor formats,
sharing metadata initialization, parser handling and FLC offloads.
Keep SG chain construction in a noinline helper and remove duplicate
format selection from polling, scheduler and error Rx paths.

Prefetch the SG table and VLAN packet data before use, and release
the SG table buffer only after consuming its annotation.

Decouple enqueue-response buffer release from Rx conversion to
avoid applying Rx SG ownership rules to Tx descriptors. Preserve
the existing single-buffer release scope.

Fixes: b677d4c6d281 ("net/dpaa2: add API for event Rx adapter")
Fixes: 2d3788631862 ("net/dpaa2: support atomic queues")
Fixes: 16c4a3c46ab7 ("bus/fslmc: add enqueue response read in qbman")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_rxtx.c | 170 ++++++++++++++-------------------
 1 file changed, 73 insertions(+), 97 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index ba2e083c25..9ba0afbeb7 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -584,113 +584,84 @@ dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
 	return dpaa2_dev_rx_parse_slow(mbuf, annotation, priv->sp_protocol);
 }
 
-static inline struct rte_mbuf *__rte_hot
-dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
-	const struct qbman_fd *fd)
+static __rte_noinline struct rte_mbuf *
+dpaa2_dev_rx_build_sg_chain(const struct qbman_fd *fd, uint8_t *v_addr, bool is_vlan)
 {
 	struct qbman_sge *sgt, *sge;
-	size_t sg_addr, fd_addr;
-	int i = 0;
-	bool is_vlan = false;
-	void *hw_annot_addr;
-	struct rte_mbuf *first_seg, *next_seg, *cur_seg, *temp;
-
-	if (unlikely(priv->svr_family == SVR_LX2160A &&
-		(DPAA2_GET_FD_FRC_PARSE_SUM(fd) & DPAA2_PKT_TYPE_VLAN)))
-		is_vlan = true;
-
-	fd_addr = (size_t)DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-	hw_annot_addr = (void *)(fd_addr + DPAA2_FD_PTA_SIZE);
-
-	/* Get Scatter gather table address */
-	sgt = (struct qbman_sge *)(fd_addr + DPAA2_GET_FD_OFFSET(fd));
-
-	sge = &sgt[i++];
-	sg_addr = (size_t)DPAA2_IOVA_TO_VADDR(DPAA2_GET_FLE_ADDR(sge));
-
-	/* First Scatter gather entry */
-	first_seg = DPAA2_INLINE_MBUF_FROM_BUF(sg_addr,
+	struct rte_mbuf *mbuf, *cur_seg, *next_seg;
+	uint16_t i = 1;
+	uint8_t *sg_addr;
+
+	sgt = (void *)(v_addr + DPAA2_GET_FD_OFFSET(fd));
+	sge = sgt;
+
+	rte_prefetch0(sgt);
+	sg_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FLE_ADDR(sge));
+	if (unlikely(is_vlan))
+		rte_prefetch0(sg_addr + DPAA2_GET_FLE_OFFSET(sge));
+	mbuf = DPAA2_INLINE_MBUF_FROM_BUF(sg_addr,
 		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
-	/* Prepare all the metadata for first segment */
-	first_seg->buf_addr = (uint8_t *)sg_addr;
-	first_seg->ol_flags = 0;
-	first_seg->data_off = DPAA2_GET_FLE_OFFSET(sge);
-	first_seg->data_len = sge->length  & 0x1FFFF;
-	first_seg->pkt_len = DPAA2_GET_FD_LEN(fd);
-	first_seg->nb_segs = 1;
-	first_seg->next = NULL;
-	first_seg->port = priv->port_id;
-	rte_mbuf_refcnt_set(first_seg, 1);
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-	rte_mempool_check_cookies(rte_mempool_from_obj((void *)first_seg),
-			(void **)&first_seg, 1, 1);
-#endif
-	cur_seg = first_seg;
+	mbuf->buf_addr = sg_addr;
+	mbuf->data_off = DPAA2_GET_FLE_OFFSET(sge);
+	mbuf->data_len = sge->length & 0x1FFFF;
+	mbuf->nb_segs = 1;
+	mbuf->next = NULL;
+	cur_seg = mbuf;
 	while (!DPAA2_SG_IS_FINAL(sge) && i < DPAA2_MAX_SGS) {
 		sge = &sgt[i++];
-		sg_addr = (size_t)DPAA2_IOVA_TO_VADDR(
-				DPAA2_GET_FLE_ADDR(sge));
+		sg_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FLE_ADDR(sge));
 		next_seg = DPAA2_INLINE_MBUF_FROM_BUF(sg_addr,
 			rte_dpaa2_bpid_info[DPAA2_GET_FLE_BPID(sge)].meta_data_size);
-		next_seg->buf_addr  = (uint8_t *)sg_addr;
-		next_seg->data_off  = DPAA2_GET_FLE_OFFSET(sge);
-		next_seg->data_len  = sge->length  & 0x1FFFF;
-		first_seg->nb_segs += 1;
+		next_seg->buf_addr = sg_addr;
+		next_seg->data_off = DPAA2_GET_FLE_OFFSET(sge);
+		next_seg->data_len = sge->length & 0x1FFFF;
+		mbuf->nb_segs++;
 		rte_mbuf_refcnt_set(next_seg, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 		rte_mempool_check_cookies(rte_mempool_from_obj((void *)next_seg),
-				(void **)&next_seg, 1, 1);
+			(void **)&next_seg, 1, 1);
 #endif
 		cur_seg->next = next_seg;
 		next_seg->next = NULL;
 		cur_seg = next_seg;
 	}
-	if (priv->svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(priv, first_seg, fd, hw_annot_addr, is_vlan);
-	else
-		first_seg->packet_type = dpaa2_dev_rx_parse(priv, first_seg, hw_annot_addr);
-	dpaa2_dev_rx_mbuf_flc_offload(first_seg, fd,
-		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
 
-	temp = DPAA2_INLINE_MBUF_FROM_BUF(fd_addr,
-		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
-	rte_mbuf_refcnt_set(temp, 1);
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-		rte_mempool_check_cookies(rte_mempool_from_obj((void *)temp),
-				(void **)&temp, 1, 1);
-#endif
-	rte_pktmbuf_free_seg(temp);
-
-	return (void *)first_seg;
+	return mbuf;
 }
 
-static inline struct rte_mbuf *__rte_hot
+static __rte_always_inline struct rte_mbuf *__rte_hot
 dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	const struct qbman_fd *fd)
 {
-	void *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-	void *hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
+	uint8_t *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	void *hw_annot_addr = v_addr + DPAA2_FD_PTA_SIZE;
 	struct rte_mbuf *mbuf = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
-		     rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
+		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
+	struct rte_mbuf *sg_table = NULL;
 	bool is_vlan = false;
 
 	if (unlikely(priv->svr_family == SVR_LX2160A &&
 		(DPAA2_GET_FD_FRC_PARSE_SUM(fd) & DPAA2_PKT_TYPE_VLAN))) {
-		rte_prefetch0((char *)v_addr + DPAA2_GET_FD_OFFSET(fd));
 		rte_prefetch0(hw_annot_addr);
 		is_vlan = true;
+		if (DPAA2_FD_GET_FORMAT(fd) != qbman_fd_sg)
+			rte_prefetch0(v_addr + DPAA2_GET_FD_OFFSET(fd));
+	}
+
+	if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)) {
+		sg_table = mbuf;
+		mbuf = dpaa2_dev_rx_build_sg_chain(fd, v_addr, is_vlan);
+	} else {
+		mbuf->buf_addr = v_addr;
+		mbuf->data_off = DPAA2_GET_FD_OFFSET(fd);
+		mbuf->data_len = DPAA2_GET_FD_LEN(fd);
+		mbuf->nb_segs = 1;
+		mbuf->next = NULL;
 	}
 
-	/* need to repopulated some of the fields,
-	 * as they may have changed in last transmission
-	 */
-	mbuf->nb_segs = 1;
 	mbuf->ol_flags = 0;
-	mbuf->data_off = DPAA2_GET_FD_OFFSET(fd);
-	mbuf->data_len = DPAA2_GET_FD_LEN(fd);
-	mbuf->pkt_len = mbuf->data_len;
+	mbuf->pkt_len = DPAA2_GET_FD_LEN(fd);
 	mbuf->port = priv->port_id;
-	mbuf->next = NULL;
 	mbuf->hash.sched.color = DPAA2_GET_FD_DROPP(fd);
 	rte_mbuf_refcnt_set(mbuf, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
@@ -709,8 +680,17 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	else
 		mbuf->packet_type = dpaa2_dev_rx_parse(priv, mbuf, hw_annot_addr);
 
-	dpaa2_dev_rx_mbuf_flc_offload(mbuf, fd,
-		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+	dpaa2_dev_rx_mbuf_flc_offload(mbuf, fd, !!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+
+	/* The SG table buffer holds the annotation used above. */
+	if (unlikely(sg_table)) {
+		rte_mbuf_refcnt_set(sg_table, 1);
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+		rte_mempool_check_cookies(rte_mempool_from_obj((void *)sg_table),
+			(void **)&sg_table, 1, 1);
+#endif
+		rte_pktmbuf_free_seg(sg_table);
+	}
 
 	DPAA2_PMD_DP_DEBUG("to mbuf - mbuf =%p, mbuf->buf_addr =%p, off = %d,"
 		"fd_off=%d fd =%" PRIx64 ", meta = %d  bpid =%d, len=%d",
@@ -730,10 +710,7 @@ dpaa2_dev_rx_fd_to_mbuf(struct dpaa2_queue *rxq, const struct qbman_fd *fd)
 	struct rte_mbuf *m;
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
-	if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
-		m = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
-	else
-		m = dpaa2_dev_fd_to_mbuf(priv, fd);
+	m = dpaa2_dev_fd_to_mbuf(priv, fd);
 #if defined(RTE_LIBRTE_IEEE1588)
 	if (m->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST)
 		priv->rx_timestamp = *dpaa2_timestamp_dynfield(m);
@@ -1099,10 +1076,7 @@ dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *dpaa2_q)
 		else
 			dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
 
-		if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
-			mbuf = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
-		else
-			mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
+		mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 
 		dpaa2_dev_rx_print_mbuf_result(priv, mbuf, dpaa2_q);
 
@@ -1271,10 +1245,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 		fd = qbman_result_DQ_fd(dq_storage);
 		dpaa2_dev_rx_print_parser_result(priv, fd);
 
-		if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
-			bufs[num_rx] = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
-		else
-			bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
+		bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
 			priv->rx_timestamp =
@@ -1512,10 +1483,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 			fd = qbman_result_DQ_fd(dq_storage);
 			dpaa2_dev_rx_print_parser_result(priv, fd);
 
-			if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
-				bufs[num_rx] = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
-			else
-				bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
+			bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
 
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
@@ -1699,17 +1667,25 @@ static void enable_tx_tstamp(struct qbman_fd *fd)
 
 void
 dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
-	struct dpaa2_queue *dpaa2_q)
+	struct dpaa2_queue *dpaa2_q __rte_unused)
 {
-	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
 	struct qbman_fd *fd;
 	struct rte_mbuf *m;
+	void *v_addr;
 
 	fd = qbman_result_eqresp_fd(&dpio_dev->eqresp[eqresp_ci]);
 
-	m = dpaa2_dev_fd_to_mbuf(priv, fd);
-	rte_pktmbuf_free(m);
+	v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	m = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
+		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
+	m->ol_flags = 0;
+	rte_mbuf_refcnt_set(m, 1);
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	rte_mempool_check_cookies(rte_mempool_from_obj((void *)m),
+		(void **)&m, 1, 1);
+#endif
+	rte_pktmbuf_free_seg(m);
 }
 
 static __rte_always_inline struct dpaa2_queue *
-- 
2.43.0


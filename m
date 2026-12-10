Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E069B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=KoT537ck
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 99DAD41611;
	Thu, 10 Dec 2026 13:29:59 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 0527840E2C
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id D691660000B5;
 Thu, 10 Dec 2026 13:29:51 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0PzIXO9z8Yv; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 0757B60000B1;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 0757B60000B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905790;
 bh=FcI+kp3FOw9rMEkFOGxqfuKvdJ+hT7hF4/P8NRYjR2s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=KoT537ckmXOxHzZ4qlVK6DyxAcF7dHfSemrgmst5sGJpOstk1bHohlO4quIq7ZsJP
 3TonVsLMneCLEMF2Dq+fEoDrAt1QC1YJDnspdhNxbUtnU3R4Hm/SigTWCaQlJP1MUY
 8YzsaP/pVzfjbeR7mbmF4XM6XAX4H+Ic5kQiAdsIBC6omK9zAspK1S0SViqUtLrPW8
 JBYK80ArB1+etnoF7fnIPCdV5Ao8aBfUWGTt5TjsvHRH5EpKAqXAP1VjGSOYIDXa75
 QmTCfU4QbNmqXsHY5yt05grbOt9IV9ZPkQbd46NvBecE7fzWxll39zoqlqvOXEJzcL
 hf5c7uRCRmYOQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7DA701800226;
 Thu, 10 Dec 2026 20:29:49 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 11/60] net/dpaa2: replace shared ethdev back-pointer with port
 ID
Date: Thu, 10 Dec 2026 17:58:52 +0530
Message-ID: <20261210122942.1609436-12-prashant.gupta_3@nxp.com>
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

The ethdev back-pointer stored in shared device private data is set
by the primary process, but points to a process-local rte_eth_dev
object. Dereferencing it in a secondary process is unsafe because
the local ethdev array is not guaranteed to have the same virtual
address in both processes.

Cache the port ID during primary probe and remove the ethdev
back-pointer. Use the caller's local ethdev where available, and
resolve it through the current process's ethdev array when only the
private context is available.

Pass the private context to Rx conversion helpers so they can access
the port ID and SoC family without separate arguments. Use the cached
port ID consistently for current-device identification, including Tx
response buffer conversion, while preserving explicit flow action
destination IDs.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_ethdev.c | 23 +++++++-------
 drivers/net/dpaa2/dpaa2_ethdev.h |  2 +-
 drivers/net/dpaa2/dpaa2_flow.c   |  4 +--
 drivers/net/dpaa2/dpaa2_rxtx.c   | 51 ++++++++++++++------------------
 4 files changed, 38 insertions(+), 42 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 1801381000..6f65f44353 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -836,13 +836,13 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 			DPAA2_PMD_ERR("Error to register timestamp field/flag");
 			return -rte_errno;
 		}
-		dpaa2_enable_ts[dev->data->port_id] = true;
+		dpaa2_enable_ts[priv->port_id] = true;
 	}
 
 #if defined(RTE_LIBRTE_IEEE1588)
 	/* By default setting ptp correction offset for Ethernet SYNC packets */
 	ptp_correction_offset = RTE_ETHER_HDR_LEN + 8;
-	rte_pmd_dpaa2_set_one_step_ts(dev->data->port_id, ptp_correction_offset, 0);
+	rte_pmd_dpaa2_set_one_step_ts(priv->port_id, ptp_correction_offset, 0);
 #endif
 	if (tx_offloads & RTE_ETH_TX_OFFLOAD_IPV4_CKSUM)
 		tx_l3_csum_offload = true;
@@ -1314,7 +1314,7 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 {
 	struct dpaa2_queue *dpaa2_q = dev->data->rx_queues[rx_queue_id];
 	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
-	struct fsl_mc_io *dpni = priv->eth_dev->process_private;
+	struct fsl_mc_io *dpni = dev->process_private;
 	uint8_t options = 0;
 	int ret;
 	struct dpni_queue cfg;
@@ -2468,11 +2468,12 @@ dpaa2_dev_link_update(struct rte_eth_dev *dev,
 		link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
 
 	ret = rte_eth_linkstatus_set(dev, &link);
-	if (ret < 0)
+	if (ret < 0) {
 		DPAA2_PMD_DEBUG("No change in status");
-	else
-		DPAA2_PMD_INFO("Port %d Link is %s", dev->data->port_id,
-			       link.link_status ? "Up" : "Down");
+	} else {
+		DPAA2_PMD_INFO("Port %d Link is %s",
+			priv->port_id, link.link_status ? "Up" : "Down");
+	}
 
 	return ret;
 }
@@ -2531,9 +2532,9 @@ dpaa2_dev_set_link_up(struct rte_eth_dev *dev)
 		dev->data->dev_link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
 
 	if (state.up)
-		DPAA2_PMD_DEBUG("Port %d Link is Up", dev->data->port_id);
+		DPAA2_PMD_DEBUG("Port %d Link is Up", priv->port_id);
 	else
-		DPAA2_PMD_DEBUG("Port %d Link is Down", dev->data->port_id);
+		DPAA2_PMD_DEBUG("Port %d Link is Down", priv->port_id);
 	return ret;
 }
 
@@ -3805,7 +3806,7 @@ rte_pmd_dpaa2_get_one_step_ts(uint16_t port_id, bool mc_query)
 {
 	struct rte_eth_dev *dev = &rte_eth_devices[port_id];
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	struct fsl_mc_io *dpni = priv->eth_dev->process_private;
+	struct fsl_mc_io *dpni = dev->process_private;
 	struct dpni_single_step_cfg ptp_cfg;
 	int err;
 
@@ -3876,7 +3877,7 @@ rte_dpaa2_probe(struct rte_dpaa2_driver *dpaa2_drv,
 		}
 		eth_dev->data->dev_private = (void *)dev_priv;
 		/* Store a pointer to eth_dev in dev_private */
-		dev_priv->eth_dev = eth_dev;
+		dev_priv->port_id = eth_dev->data->port_id;
 	} else {
 		eth_dev = rte_eth_dev_attach_secondary(dpaa2_dev->device.name);
 		if (!eth_dev) {
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index e5ba583a91..5aeaca9a66 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -412,6 +412,7 @@ struct dpaa2_dev_priv {
 	int32_t qdid;
 	int32_t mem_ops_index;
 	uint16_t token;
+	uint16_t port_id;
 	uint8_t nb_tx_queues;
 	uint8_t nb_rx_queues;
 	uint32_t options;
@@ -460,7 +461,6 @@ struct dpaa2_dev_priv {
 	 */
 	struct dpaa2_queue *next_tx_conf_queue;
 
-	struct rte_eth_dev *eth_dev; /**< Pointer back to holding ethdev */
 	rte_spinlock_t lpbk_qp_lock;
 
 	bool sp_protocol;
diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index b05aaaf28f..3015fa58a2 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -4278,7 +4278,7 @@ dpaa2_flow_redirect_dev(struct dpaa2_dev_priv *priv,
 			return NULL;
 		dest_dev = &rte_eth_devices[idx];
 	} else {
-		dest_dev = priv->eth_dev;
+		dest_dev = &rte_eth_devices[priv->port_id];
 	}
 
 	return dest_dev;
@@ -4545,7 +4545,7 @@ dpaa2_configure_fs_rss_table(struct dpaa2_dev_priv *priv,
 	if (rss_dist)
 		return 0;
 
-	uint16_t nb_rxq = priv->eth_dev->data->nb_rx_queues;
+	uint16_t nb_rxq = rte_eth_devices[priv->port_id].data->nb_rx_queues;
 	uint16_t first = tc_id * dist_size;
 
 	tc_cfg.enable = true;
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 46b598e154..7e3fd0439b 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -329,8 +329,8 @@ dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 }
 
 static inline struct rte_mbuf *__rte_hot
-eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
-		  int port_id, uint32_t svr_family)
+dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
+	const struct qbman_fd *fd)
 {
 	struct qbman_sge *sgt, *sge;
 	size_t sg_addr, fd_addr;
@@ -358,12 +358,11 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 	first_seg->pkt_len = DPAA2_GET_FD_LEN(fd);
 	first_seg->nb_segs = 1;
 	first_seg->next = NULL;
-	first_seg->port = port_id;
-	if (svr_family == SVR_LX2160A)
+	first_seg->port = priv->port_id;
+	if (priv->svr_family == SVR_LX2160A)
 		dpaa2_dev_rx_parse_new(first_seg, fd, hw_annot_addr);
 	else
-		first_seg->packet_type =
-			dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
+		first_seg->packet_type = dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
 
 	rte_mbuf_refcnt_set(first_seg, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
@@ -403,8 +402,8 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 }
 
 static inline struct rte_mbuf *__rte_hot
-eth_fd_to_mbuf(const struct qbman_fd *fd,
-	       int port_id, uint32_t svr_family)
+dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
+	const struct qbman_fd *fd)
 {
 	void *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	void *hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
@@ -419,7 +418,7 @@ eth_fd_to_mbuf(const struct qbman_fd *fd,
 	mbuf->data_off = DPAA2_GET_FD_OFFSET(fd);
 	mbuf->data_len = DPAA2_GET_FD_LEN(fd);
 	mbuf->pkt_len = mbuf->data_len;
-	mbuf->port = port_id;
+	mbuf->port = priv->port_id;
 	mbuf->next = NULL;
 	mbuf->hash.sched.color = DPAA2_GET_FD_DROPP(fd);
 	rte_mbuf_refcnt_set(mbuf, 1);
@@ -434,7 +433,7 @@ eth_fd_to_mbuf(const struct qbman_fd *fd,
 	 * the private - sw annotation area
 	 */
 
-	if (svr_family == SVR_LX2160A)
+	if (priv->svr_family == SVR_LX2160A)
 		dpaa2_dev_rx_parse_new(mbuf, fd, hw_annot_addr);
 	else
 		mbuf->packet_type = dpaa2_dev_rx_parse(mbuf, hw_annot_addr);
@@ -721,7 +720,6 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 	struct qbman_swp *swp;
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	uint32_t lcore_id = rte_lcore_id();
 	void *v_addr, *hw_annot_addr;
 	struct dpaa2_fas *fas;
@@ -790,13 +788,13 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 			dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
 
 		if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
-			mbuf = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
+			mbuf = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
 		else
-			mbuf = eth_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
+			mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 
 		dpaa2_dev_rx_print_mbuf_result(priv, mbuf, dpaa2_q);
 
-		DPAA2_PMD_ERR("Err pkt on port[%d]:", eth_data->port_id);
+		DPAA2_PMD_ERR("Err pkt on port[%d]:", priv->port_id);
 		DPAA2_PMD_ERR("FD offset: %d, FD err: %x, FAS status: %x",
 			DPAA2_GET_FD_OFFSET(fd), DPAA2_GET_FD_ERR(fd),
 			fas_status);
@@ -848,8 +846,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
 	struct queue_storage_info_t *q_storage;
-	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
-	struct dpaa2_dev_priv *priv = eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 
 	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
 
@@ -963,9 +960,9 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 		dpaa2_dev_rx_print_parser_result(priv, fd);
 
 		if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
-			bufs[num_rx] = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
+			bufs[num_rx] = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
 		else
-			bufs[num_rx] = eth_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
+			bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
 			priv->rx_timestamp =
@@ -1044,7 +1041,7 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 	ev->priority = rxq->ev.priority;
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	qbman_swp_dqrr_consume(swp, dq);
@@ -1072,7 +1069,7 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 	ev->priority = rxq->ev.priority;
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	dqrr_index = qbman_get_dqrr_idx(dq);
@@ -1103,7 +1100,7 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 	ev->priority = rxq->ev.priority;
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	ev->mbuf = dpaa2_dev_fd_to_mbuf(priv, fd);
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
@@ -1222,11 +1219,9 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 			dpaa2_dev_rx_print_parser_result(priv, fd);
 
 			if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
-				bufs[num_rx] = eth_sg_fd_to_mbuf(fd,
-							eth_data->port_id, priv->svr_family);
+				bufs[num_rx] = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
 			else
-				bufs[num_rx] = eth_fd_to_mbuf(fd,
-							eth_data->port_id, priv->svr_family);
+				bufs[num_rx] = dpaa2_dev_fd_to_mbuf(priv, fd);
 
 #if defined(RTE_LIBRTE_IEEE1588)
 		if (bufs[num_rx]->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST) {
@@ -1675,16 +1670,16 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 void
 dpaa2_dev_free_eqresp_buf(uint16_t eqresp_ci,
-			  __rte_unused struct dpaa2_queue *dpaa2_q)
+	struct dpaa2_queue *dpaa2_q)
 {
+	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	struct dpaa2_dpio_dev *dpio_dev = DPAA2_PER_LCORE_DPIO;
 	struct qbman_fd *fd;
 	struct rte_mbuf *m;
 
 	fd = qbman_result_eqresp_fd(&dpio_dev->eqresp[eqresp_ci]);
 
-	/* Setting port id does not matter as we are to free the mbuf */
-	m = eth_fd_to_mbuf(fd, 0, qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family);
+	m = dpaa2_dev_fd_to_mbuf(priv, fd);
 	rte_pktmbuf_free(m);
 }
 
-- 
2.43.0


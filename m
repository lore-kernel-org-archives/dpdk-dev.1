Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53A0606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=RIiFrzlf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C72C2427C2;
	Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id C845D40E27
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 9C23260000B1;
 Thu, 10 Dec 2026 13:29:51 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBJRaXSuKKXB; Thu, 10 Dec 2026 13:29:48 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 4DEF26000482;
 Thu, 10 Dec 2026 13:29:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 4DEF26000482
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905788;
 bh=KPIA9b99IkSEo32mMK6XfUI7gCq6lpDhqkjBBjQUzfY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=RIiFrzlf3LxikINqu1AwzYzRfwDSSmKJ8O3mC3+KBGKSPd4hWmgGkU527STVawLew
 vbZw/mJo1wnhleB3Zq6DC5Av+hrGqytxchoZOLOFqJhTpcrW29gJMyHb7HwKni6NEe
 7sjkFmwy9plEq6Ur4qh8SZ3BRktbq9oUS4fDga3I79R4q5SAe5Vq3obn6reReZ2sR/
 fDMMBzKPs/E1X3CXeC9WHReQ6U5RAKUC0SE0f5kVkK4KouSPre9HvimBQ/debMoWJF
 bF8f3NdaDsrTtVZdU33hEfOpS/uFS5VnwzTGH2UqJUlzUWvZR0qV7vemj4gabzMCYX
 pfBtsjnSMk0fQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 77B8918000B6;
 Thu, 10 Dec 2026 20:29:47 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 05/60] net/dpaa2: support mempools per Rx traffic class
Date: Thu, 10 Dec 2026 17:58:46 +0530
Message-ID: <20261210122942.1609436-6-prashant.gupta_3@nxp.com>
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

Build the complete DPNI buffer pool configuration at port start.
Associate each distinct DPBP with its Rx TC mask and merge masks
when multiple TCs share a pool. Require queues within one TC to
use the same mempool.

Preserve the legacy all-TC mapping when only one pool is used.

Remove the per-port buffer pool cache. Identify DPAA2 buffers
through the mempool ops index and obtain the Tx copy pool from
the destination port's first Rx queue. Use standard mbuf
allocation, initialize packet lengths and reject oversized copies.

Document the TC pool constraints and deferred hardware setup.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  14 +++
 doc/guides/rel_notes/release_27_03.rst |   5 +
 drivers/net/dpaa2/base/dpaa2_hw_dpni.c | 101 +++++++++++++-------
 drivers/net/dpaa2/dpaa2_ethdev.c       | 122 +++++++++++++++----------
 drivers/net/dpaa2/dpaa2_ethdev.h       |   6 +-
 drivers/net/dpaa2/dpaa2_rxtx.c         |  84 ++++++++---------
 drivers/net/dpaa2/mc/fsl_dpni.h        |   2 +-
 7 files changed, 207 insertions(+), 127 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index cd3ef67a8e..c33c312c4f 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -409,6 +409,20 @@ Features of the DPAA2 PMD are:
 - Rx queue interrupts
 - :ref:`dpaa2_dptmapi`
 
+Rx traffic-class mempools
+^^^^^^^^^^^^^^^^^^^^^^^^
+
+Rx queues in different hardware traffic classes (TCs) may use different
+DPAA2 mempools. All queues in one TC must use the same mempool;
+queue setup rejects conflicting pools. Multiple TCs may share a pool.
+The existing queue-to-TC mapping is unchanged.
+
+The driver programs the complete pool-to-TC mapping when starting the port.
+Pool configuration errors are reported by port start.
+Stop the port before changing pools, and keep each pool alive while any
+configured Rx queue uses it. Tx copies from non-DPAA2 pools use the first
+configured Rx queue's pool and reject packets that do not fit its buffers.
+
 
 Supported DPAA2 SoCs
 --------------------
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index bf154d22f0..dccbe2de42 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -61,6 +61,11 @@ New Features
   Added type-level device argument matching, with object-level arguments
   taking precedence.
 
+* **Updated NXP DPAA2 Ethernet driver.**
+
+  Added per-Rx-traffic-class mempool selection. Queues in the same traffic
+  class must share a mempool; hardware pool configuration is applied at port start.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
index 83694133f1..9d87e25612 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
@@ -465,32 +465,78 @@ dpaa2_distset_to_dpkg_profile_cfg(
 }
 
 int
-dpaa2_attach_bp_list(struct dpaa2_dev_priv *priv,
-	struct fsl_mc_io *dpni, void *blist)
+dpaa2_dev_set_rx_pools(struct rte_eth_dev *dev)
 {
-	/* Function to attach a DPNI with a buffer pool list. Buffer pool list
-	 * handle is passed in blist.
-	 */
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct fsl_mc_io *dpni = dev->process_private;
+	struct dpaa2_bp_list *tc_pools[MAX_TCS] = {0};
+	struct dpaa2_bp_list *bp_list;
+	struct dpni_pools_cfg bpool_cfg = {
+		.pool_options = DPNI_POOL_ASSOC_QPRI,
+	};
+	struct dpaa2_queue *rxq;
+	uint32_t buffer_size;
+	uint16_t queue_id, tot_size, out_min_hdr_room, in_min_hdr_room;
+	uint8_t tc, pool;
 	int32_t retcode;
-	struct dpni_pools_cfg bpool_cfg;
-	struct dpaa2_bp_list *bp_list = (struct dpaa2_bp_list *)blist;
 	struct dpni_buffer_layout layout;
-	int tot_size;
 
-	/* ... rx buffer layout .
-	 * Check alignment for buffer layouts first
-	 */
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		rxq = dev->data->rx_queues[queue_id];
+		if (!rxq || !rxq->mb_pool) {
+			DPAA2_PMD_ERR("Rx queue %u has no mempool", queue_id);
+			return -EINVAL;
+		}
+		tc = rxq->tc_index;
+		if (tc >= priv->num_rx_tc || tc >= MAX_TCS) {
+			DPAA2_PMD_ERR("Rx queue %u has invalid TC %u", queue_id, tc);
+			return -EINVAL;
+		}
+		bp_list = mempool_to_bpinfo(rxq->mb_pool)->bp_list;
+		if (tc_pools[tc] && tc_pools[tc] != bp_list) {
+			DPAA2_PMD_ERR("Rx TC %u queues must use the same mempool", tc);
+			return -EINVAL;
+		}
+		tc_pools[tc] = bp_list;
+
+		for (pool = 0; pool < bpool_cfg.num_dpbp; pool++) {
+			if (bpool_cfg.pools[pool].dpbp_id ==
+				bp_list->buf_pool.dpbp_node->dpbp_id)
+				break;
+		}
+		if (pool == bpool_cfg.num_dpbp) {
+			if (pool == DPNI_MAX_DPBP) {
+				DPAA2_PMD_ERR("Too many Rx buffer pools for DPNI.%d", priv->hw_id);
+				return -ENOSPC;
+			}
+			buffer_size = RTE_ALIGN_CEIL(bp_list->buf_pool.size,
+				DPAA2_PACKET_LAYOUT_ALIGN);
+			if (buffer_size > UINT16_MAX) {
+				DPAA2_PMD_ERR("Rx TC %u buffer size %u exceeds MC limit",
+					tc, buffer_size);
+				return -EINVAL;
+			}
+			bpool_cfg.pools[pool].dpbp_id = bp_list->buf_pool.dpbp_node->dpbp_id;
+			bpool_cfg.pools[pool].buffer_size = buffer_size;
+			bpool_cfg.num_dpbp++;
+		}
+		bpool_cfg.pools[pool].priority_mask |= RTE_BIT32(tc);
+	}
+	if (!bpool_cfg.num_dpbp) {
+		DPAA2_PMD_ERR("No Rx buffer pool configured for DPNI.%d", priv->hw_id);
+		return -EINVAL;
+	}
+	/* A zero mask preserves the legacy all-TC mapping for a shared pool. */
+	if (bpool_cfg.num_dpbp == 1)
+		bpool_cfg.pools[0].priority_mask = 0;
 
 	/* ... rx buffer layout ... */
 	if (priv->flags & DPAA2_TX_DYNAMIC_CONF_ENABLE) {
-		int out_min_hdr_room, in_min_hdr_room;
 		/** Additional headroom layout for IPSec with TX configure
 		 * dynamic enabled.
 		 */
-		in_min_hdr_room = DPAA2_RX_MIN_FD_OFFSET +
-			DPAA2_SEC_SIMPLE_FD_IB_MIN;
-		out_min_hdr_room = DPAA2_DYN_TX_MIN_FD_OFFSET +
-			DPAA2_SEC_SIMPLE_FD_OB_MIN;
+		in_min_hdr_room = DPAA2_RX_MIN_FD_OFFSET + DPAA2_SEC_SIMPLE_FD_IB_MIN;
+		out_min_hdr_room = DPAA2_DYN_TX_MIN_FD_OFFSET + DPAA2_SEC_SIMPLE_FD_OB_MIN;
 		tot_size = RTE_MAX(in_min_hdr_room, out_min_hdr_room);
 		if (tot_size < RTE_PKTMBUF_HEADROOM)
 			tot_size = RTE_PKTMBUF_HEADROOM;
@@ -515,30 +561,19 @@ dpaa2_attach_bp_list(struct dpaa2_dev_priv *priv,
 	layout.data_head_room = tot_size - DPAA2_FD_PTA_SIZE -
 				DPAA2_MBUF_HW_ANNOTATION;
 	retcode = dpni_set_buffer_layout(dpni, CMD_PRI_LOW, priv->token,
-					 DPNI_QUEUE_RX, &layout);
+				DPNI_QUEUE_RX, &layout);
 	if (retcode) {
-		DPAA2_PMD_ERR("Error configuring buffer pool Rx layout (%d)",
-			     retcode);
+		DPAA2_PMD_ERR("Failed(%d) to set buffer layout on DPNI.%d",
+			retcode, priv->hw_id);
 		return retcode;
 	}
 
-	/*Attach buffer pool to the network interface as described by the user*/
-	memset(&bpool_cfg, 0, sizeof(struct dpni_pools_cfg));
-	bpool_cfg.num_dpbp = 1;
-	bpool_cfg.pools[0].dpbp_id = bp_list->buf_pool.dpbp_node->dpbp_id;
-	bpool_cfg.pools[0].backup_pool = 0;
-	bpool_cfg.pools[0].buffer_size = RTE_ALIGN_CEIL(bp_list->buf_pool.size,
-						DPAA2_PACKET_LAYOUT_ALIGN);
-	bpool_cfg.pools[0].priority_mask = 0;
-
 	retcode = dpni_set_pools(dpni, CMD_PRI_LOW, priv->token, &bpool_cfg);
-	if (retcode != 0) {
-		DPAA2_PMD_ERR("Error configuring buffer pool on interface."
-			      " bpid = %d error code = %d",
-			      bpool_cfg.pools[0].dpbp_id, retcode);
+	if (retcode) {
+		DPAA2_PMD_ERR("Failed(%d) to set buffer pools on DPNI.%d",
+			retcode, priv->hw_id);
 		return retcode;
 	}
 
-	priv->bp_list = bp_list;
 	return 0;
 }
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index ab06ab74d6..eb4306094e 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -933,11 +933,11 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = dev->process_private;
 	bool dpcon_allocated = false;
-	struct dpaa2_queue *dpaa2_q;
+	struct dpaa2_queue *dpaa2_q, *other_q;
 	struct dpni_queue cfg;
 	uint8_t options = 0;
 	uint8_t flow_id;
-	uint32_t bpid;
+	uint16_t queue_id;
 	int i, ret;
 
 	PMD_INIT_FUNC_TRACE();
@@ -945,6 +945,28 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	DPAA2_PMD_DEBUG("dev =%p, queue =%d, pool = %p, conf =%p",
 			dev, rx_queue_id, mb_pool, rx_conf);
 
+	if (!mb_pool || mb_pool->ops_index != priv->mem_ops_index || !mb_pool->pool_data) {
+		DPAA2_PMD_ERR("Rx queue %u requires a DPAA2 mempool", rx_queue_id);
+		return -EINVAL;
+	}
+	dpaa2_q = priv->rx_vq[rx_queue_id];
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		other_q = dev->data->rx_queues[queue_id];
+		if (queue_id == rx_queue_id || !other_q ||
+			other_q->tc_index != dpaa2_q->tc_index)
+			continue;
+		if (other_q->mb_pool != mb_pool) {
+			DPAA2_PMD_ERR("Rx queues %u and %u in TC %u must use the same mempool",
+				rx_queue_id, queue_id, dpaa2_q->tc_index);
+			return -EINVAL;
+		}
+	}
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		ret = rte_dpaa2_bpid_info_init(mb_pool);
+		if (ret)
+			return ret;
+	}
+
 	total_nb_rx_desc += nb_rx_desc;
 	if (total_nb_rx_desc > MAX_NB_RX_DESC_IN_PEB &&
 	    (priv->options & DPNI_OPT_V1_PFDR_IN_PEB)) {
@@ -956,21 +978,6 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 			       nb_rx_desc);
 	}
 
-	if (!priv->bp_list || priv->bp_list->mp != mb_pool) {
-		if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
-			ret = rte_dpaa2_bpid_info_init(mb_pool);
-			if (ret)
-				return ret;
-		}
-		bpid = mempool_to_bpid(mb_pool);
-		ret = dpaa2_attach_bp_list(priv, dpni,
-				rte_dpaa2_bpid_info[bpid].bp_list);
-		if (ret)
-			return ret;
-	}
-	dpaa2_q = priv->rx_vq[rx_queue_id];
-	dpaa2_q->mb_pool = mb_pool; /**< mbuf pool to populate RX ring. */
-	dpaa2_q->bp_array = rte_dpaa2_bpid_info;
 	dpaa2_q->offloads = rx_conf->offloads;
 
 	/* NAPI: grab a DPCON channel so dev_start can bind this FQ statically.
@@ -1117,6 +1124,8 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		}
 	}
 
+	dpaa2_q->mb_pool = mb_pool;
+	dpaa2_q->bp_array = rte_dpaa2_bpid_info;
 	dev->data->rx_queues[rx_queue_id] = dpaa2_q;
 	return 0;
 
@@ -1317,6 +1326,8 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 	/* keep the DPCON on the FQ across a reconfigure; freed at dev_close */
 	if (dpaa2_q->napi_dpcon)
 		dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
+
+	dpaa2_q->mb_pool = NULL;
 }
 
 static int
@@ -1455,6 +1466,33 @@ dpaa2_eth_setup_irqs(struct rte_eth_dev *dev, int enable)
 	return err;
 }
 
+static int
+dpaa2_dev_disable(struct rte_eth_dev *dev)
+{
+	struct fsl_mc_io *dpni = dev->process_private;
+	const struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	int ret, enabled, retries = 10;
+
+	do {
+		ret = dpni_disable(dpni, 0, priv->token);
+		if (ret) {
+			DPAA2_PMD_ERR("DPNI.%d disable failed: %d", priv->hw_id, ret);
+			return ret;
+		}
+		ret = dpni_is_enabled(dpni, 0, priv->token, &enabled);
+		if (ret) {
+			DPAA2_PMD_ERR("DPNI.%d enable check failed: %d", priv->hw_id, ret);
+			return ret;
+		}
+		if (!enabled)
+			return 0;
+		rte_delay_ms(CHECK_INTERVAL);
+	} while (--retries);
+
+	DPAA2_PMD_ERR("DPNI.%d is still enabled after disable retries", priv->hw_id);
+	return -ETIMEDOUT;
+}
+
 static int
 dpaa2_dev_start(struct rte_eth_dev *dev)
 {
@@ -1494,6 +1532,15 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 			dev->rx_pkt_burst = dpaa2_dev_prefetch_rx_channel;
 	}
 
+	if (data->nb_rx_queues) {
+		ret = dpaa2_dev_disable(dev);
+		if (ret)
+			return ret;
+		ret = dpaa2_dev_set_rx_pools(dev);
+		if (ret)
+			return ret;
+	}
+
 	ret = dpni_enable(dpni, CMD_PRI_LOW, priv->token);
 	if (ret) {
 		DPAA2_PMD_ERR("Failure in enabling dpni %d device: err=%d",
@@ -2418,14 +2465,10 @@ static int
 dpaa2_dev_set_link_down(struct rte_eth_dev *dev)
 {
 	int ret = -EINVAL;
-	struct dpaa2_dev_priv *priv;
 	struct fsl_mc_io *dpni;
-	int dpni_enabled = 0;
-	int retries = 10;
 
 	PMD_INIT_FUNC_TRACE();
 
-	priv = dev->data->dev_private;
 	dpni = dev->process_private;
 
 	if (!dpni) {
@@ -2436,33 +2479,10 @@ dpaa2_dev_set_link_down(struct rte_eth_dev *dev)
 	/*changing  tx burst function to avoid any more enqueues */
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
 
-	/* Loop while dpni_disable() attempts to drain the egress FQs
-	 * and confirm them back to us.
-	 */
-	do {
-		ret = dpni_disable(dpni, 0, priv->token);
-		if (ret) {
-			DPAA2_PMD_ERR("dpni disable failed (%d)", ret);
-			return ret;
-		}
-		ret = dpni_is_enabled(dpni, 0, priv->token, &dpni_enabled);
-		if (ret) {
-			DPAA2_PMD_ERR("dpni enable check failed (%d)", ret);
-			return ret;
-		}
-		if (dpni_enabled)
-			/* Allow the MC some slack */
-			rte_delay_ms(CHECK_INTERVAL);
-	} while (dpni_enabled && --retries);
-
-	if (!retries) {
-		DPAA2_PMD_WARN("Retry count exceeded disabling dpni");
-		/* todo- we may have to manually cleanup queues.
-		 */
-	} else {
-		DPAA2_PMD_INFO("Port %d Link DOWN successful",
-			       dev->data->port_id);
-	}
+	ret = dpaa2_dev_disable(dev);
+	if (ret)
+		return ret;
+	DPAA2_PMD_INFO("Port %d Link DOWN successful", dev->data->port_id);
 
 	dev->data->dev_link.link_status = 0;
 
@@ -3442,6 +3462,12 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+		priv->mem_ops_index = rte_dpaa2_mpool_get_ops_idx();
+		if (priv->mem_ops_index < 0)
+			return priv->mem_ops_index;
+	}
+
 	dpni_dev = rte_malloc(NULL, sizeof(struct fsl_mc_io), 0);
 	if (!dpni_dev) {
 		DPAA2_PMD_ERR("Memory allocation failed for dpni device");
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index b0ddde6a26..ee6c3727f4 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -413,13 +413,13 @@ struct dpaa2_dev_priv {
 	void *hw;
 	int32_t hw_id;
 	int32_t qdid;
+	int32_t mem_ops_index;
 	uint16_t token;
 	uint8_t nb_tx_queues;
 	uint8_t nb_rx_queues;
 	uint32_t options;
 	void *rx_vq[MAX_RX_QUEUES];
 	void *tx_vq[MAX_TX_QUEUES];
-	struct dpaa2_bp_list *bp_list; /**<Attached buffer pool list */
 	void *tx_conf_vq[MAX_TX_QUEUES * DPAA2_MAX_CHANNELS];
 	void *rx_err_vq;
 	uint32_t flags; /*dpaa2 config flags */
@@ -509,8 +509,8 @@ int dpaa2_setup_flow_dist_size(struct rte_eth_dev *eth_dev,
 int dpaa2_remove_flow_dist(struct rte_eth_dev *eth_dev,
 			   uint8_t tc_index);
 
-int dpaa2_attach_bp_list(struct dpaa2_dev_priv *priv,
-	struct fsl_mc_io *dpni, void *blist);
+/* Program all configured Rx TC pools while the DPNI is disabled. */
+int dpaa2_dev_set_rx_pools(struct rte_eth_dev *dev);
 
 __rte_internal
 int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 73d929ad62..682bd4e6c9 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -643,29 +643,44 @@ eth_mbuf_to_fd(struct rte_mbuf *mbuf,
 }
 
 static inline int __rte_hot
-eth_copy_mbuf_to_fd(struct rte_mbuf *mbuf,
-		    struct qbman_fd *fd, uint16_t bpid)
+eth_copy_mbuf_to_fd(struct rte_eth_dev_data *eth_data,
+	struct rte_mbuf *mbuf, struct qbman_fd *fd)
 {
+	struct dpaa2_queue *rxq = eth_data->nb_rx_queues ? eth_data->rx_queues[0] : NULL;
+	struct rte_mempool *mp;
+	uint16_t data_room_size;
 	struct rte_mbuf *m;
-	void *mb = NULL;
 
-	if (rte_dpaa2_mbuf_alloc_bulk(
-		rte_dpaa2_bpid_info[bpid].bp_list->mp, &mb, 1)) {
-		DPAA2_PMD_DP_DEBUG("Unable to allocated DPAA2 buffer");
-		return -1;
+	if (!rxq || !rxq->mb_pool) {
+		DPAA2_PMD_ERR("Port %u has no Rx mempool for Tx copies", eth_data->port_id);
+		return -EINVAL;
+	}
+	mp = rxq->mb_pool;
+	data_room_size = rte_pktmbuf_data_room_size(mp);
+	if (mbuf->data_off > data_room_size ||
+		mbuf->pkt_len > (uint32_t)(data_room_size - mbuf->data_off)) {
+		DPAA2_PMD_ERR("Packet length %u at offset %u exceeds Tx copy pool %s buffer size %u",
+			mbuf->pkt_len, mbuf->data_off, mp->name, data_room_size);
+		return -ENOSPC;
+	}
+	m = rte_pktmbuf_alloc(mp);
+	if (!m) {
+		DPAA2_PMD_ERR("Unable to allocate Tx copy buffer from pool %s", mp->name);
+		return -ENOMEM;
 	}
-	m = (struct rte_mbuf *)mb;
 	memcpy((char *)m->buf_addr + mbuf->data_off,
 	       (void *)((char *)mbuf->buf_addr + mbuf->data_off),
 		mbuf->pkt_len);
 
 	/* Copy required fields */
 	m->data_off = mbuf->data_off;
+	m->data_len = mbuf->data_len;
+	m->pkt_len = mbuf->pkt_len;
 	m->ol_flags = mbuf->ol_flags;
 	m->packet_type = mbuf->packet_type;
 	m->tx_offload = mbuf->tx_offload;
 
-	DPAA2_MBUF_TO_CONTIG_FD(m, fd, bpid);
+	DPAA2_MBUF_TO_CONTIG_FD(m, fd, mempool_to_bpid(mp));
 
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)m),
@@ -1458,7 +1473,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				 * the FD appropriately here itself.
 				 */
 				if (likely(mp && mp->ops_index ==
-				    priv->bp_list->dpaa2_ops_index &&
+				    priv->mem_ops_index &&
 				    (*bufs)->nb_segs == 1 &&
 				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
 					if (unlikely((*bufs)->ol_flags
@@ -1510,8 +1525,8 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 
 			/* Not a hw_pkt pool allocated frame */
-			if (unlikely(!mp || !priv->bp_list)) {
-				DPAA2_PMD_ERR("Err: No buffer pool attached");
+			if (unlikely(!mp)) {
+				DPAA2_PMD_ERR("Tx packet has no mempool");
 				goto send_n_return;
 			}
 
@@ -1520,20 +1535,15 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				if (ret)
 					goto send_n_return;
 			}
-			if (mp->ops_index != priv->bp_list->dpaa2_ops_index) {
+			if (mp->ops_index != priv->mem_ops_index) {
 				DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-				/* alloc should be from the default buffer pool
-				 * attached to this interface
-				 */
-				bpid = priv->bp_list->buf_pool.bpid;
-
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					DPAA2_PMD_ERR("S/G support not added"
 						" for non hw offload buffer");
 					goto send_n_return;
 				}
-				if (eth_copy_mbuf_to_fd(*bufs,
-							&fd_arr[loop], bpid)) {
+				if (eth_copy_mbuf_to_fd(eth_data, *bufs,
+							&fd_arr[loop])) {
 					goto send_n_return;
 				}
 				/* free the original packet */
@@ -1783,7 +1793,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			 * the FD appropriately here itself.
 			 */
 			if (likely(mp && mp->ops_index ==
-				priv->bp_list->dpaa2_ops_index &&
+				priv->mem_ops_index &&
 				(*bufs)->nb_segs == 1 &&
 				rte_mbuf_refcnt_read((*bufs)) == 1)) {
 				if (unlikely((*bufs)->ol_flags
@@ -1803,25 +1813,20 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			mp = mi->pool;
 		}
 		/* Not a hw_pkt pool allocated frame */
-		if (unlikely(!mp || !priv->bp_list)) {
-			DPAA2_PMD_ERR("Err: No buffer pool attached");
+		if (unlikely(!mp)) {
+			DPAA2_PMD_ERR("Tx packet has no mempool");
 			goto send_frames;
 		}
 
-		if (mp->ops_index != priv->bp_list->dpaa2_ops_index) {
+		if (mp->ops_index != priv->mem_ops_index) {
 			DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-			/* alloc should be from the default buffer pool
-			 * attached to this interface
-			 */
-			bpid = priv->bp_list->buf_pool.bpid;
-
 			if (unlikely((*bufs)->nb_segs > 1)) {
 				DPAA2_PMD_ERR(
 					"S/G not supp for non hw offload buffer");
 				goto send_frames;
 			}
-			if (eth_copy_mbuf_to_fd(*bufs,
-						&fd_arr[loop], bpid)) {
+			if (eth_copy_mbuf_to_fd(eth_data, *bufs,
+						&fd_arr[loop])) {
 				goto send_frames;
 			}
 			/* free the original packet */
@@ -1960,7 +1965,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				 * the FD appropriately here itself.
 				 */
 				if (likely(mp && mp->ops_index ==
-				    priv->bp_list->dpaa2_ops_index &&
+				    priv->mem_ops_index &&
 				    (*bufs)->nb_segs == 1 &&
 				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
 					if (unlikely((*bufs)->ol_flags
@@ -1980,25 +1985,20 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				mp = mi->pool;
 			}
 			/* Not a hw_pkt pool allocated frame */
-			if (unlikely(!mp || !priv->bp_list)) {
-				DPAA2_PMD_ERR("Err: No buffer pool attached");
+			if (unlikely(!mp)) {
+				DPAA2_PMD_ERR("Tx packet has no mempool");
 				goto send_n_return;
 			}
 
-			if (mp->ops_index != priv->bp_list->dpaa2_ops_index) {
+			if (mp->ops_index != priv->mem_ops_index) {
 				DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-				/* alloc should be from the default buffer pool
-				 * attached to this interface
-				 */
-				bpid = priv->bp_list->buf_pool.bpid;
-
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					DPAA2_PMD_ERR(
 						"S/G not supp for non hw offload buffer");
 					goto send_n_return;
 				}
-				if (eth_copy_mbuf_to_fd(*bufs,
-							&fd_arr[loop], bpid)) {
+				if (eth_copy_mbuf_to_fd(eth_data, *bufs,
+							&fd_arr[loop])) {
 					goto send_n_return;
 				}
 				/* free the original packet */
diff --git a/drivers/net/dpaa2/mc/fsl_dpni.h b/drivers/net/dpaa2/mc/fsl_dpni.h
index 8913b408e7..047fa2b62b 100644
--- a/drivers/net/dpaa2/mc/fsl_dpni.h
+++ b/drivers/net/dpaa2/mc/fsl_dpni.h
@@ -260,7 +260,7 @@ struct dpni_pools_cfg {
 	uint8_t num_dpbp;
 	uint8_t pool_options;
 	struct {
-		int		dpbp_id;
+		uint32_t	dpbp_id;
 		uint8_t		priority_mask;
 		uint16_t	buffer_size;
 		int		backup_pool;
-- 
2.43.0


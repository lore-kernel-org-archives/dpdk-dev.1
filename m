Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBFB606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z5TwEAL8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5F18042EAF;
	Fri, 11 Dec 2026 20:30:41 +0100 (CET)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mails.dpdk.org (Postfix) with ESMTPS id BED1842E9B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:37 +0100 (CET)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4c734afb8deso1791040b6e.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017436; x=1797622236; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jkTJ4aF0MGr19CHbUKLXH6dEdqGHKofIb7/63O/HLoI=;
 b=Z5TwEAL8pT+tSYa7tOtL8GwP16EshM1Rza+l9aKQFud2lMRkpQi1o7G3uONDPegFeJ
 IisqNDFjfpA2qgb4mO4PVZsfwAL5owjVZUXcgjw0r8weC5sU8U+MyKHzR1Cn3l408QO0
 vGCfuRTVmv/tdgpCnnRwKuENcoExwUfWfOCEHmfq6+tnJ7TPGY8S/1cZSgWEuIdoxP7T
 1mzI4YfEVIPqrOeRH+fqcV43qkAHlE/OLOzfGlz8ypE5a6CkrSTTAVYQ+OawVm6lqbSz
 kNaZriJ2Rqtis6jFqQ0wEX/NOA/VgW/9eoJTUvbP5FQkVNMi03DQmBHJyJANQzOUxeVv
 /vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017436; x=1797622236;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jkTJ4aF0MGr19CHbUKLXH6dEdqGHKofIb7/63O/HLoI=;
 b=wrwpBpgNf/o7LGaqb1vIZzvCTxlRVgwcOmTvWutSZk9b+lhjN28brLev2M6Zxy4vBK
 sd7G5kDRyeq+b7t/g2eRLhrLzUTVNP9I9QL+KYAd3lLUr/LE28AvNdTg3U1n9wRWfDHR
 SsEGLLl9qkw5vy16gFW8zv+ZjxZNJBv9rwezwYhLbWEGPvccWerhvpBHMvTApXQh+AK0
 SplP3uMkGxlmESUThiKaUif4izlJTJSJ6OUw3rKmHWZczdman4sNfmdz1JvZqwjrA3I7
 3GE7kPpW1oufpe8Tsr3Ee798JZT2cA8FCKB/DKnAyl7Zhgeso/RjVNoSLkjZGNR15MvX
 E+0Q==
X-Gm-Message-State: APuU4Z++5nFTXonE7mNYBNXv+2pJn+7YjE0+TqNa6X6WNYspTNh8MOZe
 FZLiRWPdP+182IO5KbZqb1h1Wz9nBQtY8wgr0Im7/kcGrRRUfa3aMl3IDEWvfu0IHoQ3Da7enB5
 OPfnsXAsbK9QxLg==
X-Received: from jahd23.prod.google.com ([2002:a05:6638:86d7:b0:624:4ecc:508d])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe3:b0:57f:4406:a223 with SMTP id
 5614622812f47-57fc5c97a08mr4315136b6e.0.1797017436285; 
 Fri, 11 Dec 2026 11:30:36 -0800 (PST)
Date: Fri, 11 Dec 2026 11:30:04 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-13-joshwash@google.com>
Subject: [PATCH v2 12/12] net/gve: support scattered Rx for DQO
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jasper Tran O'Leary <jtranoleary@google.com>

Add scattered RX offload support for the DQO descriptor format.

When a received frame exceeds the size of a single RX buffer in DQO
mode, the device slices the packet across multiple RX buffers and clears
the end-of-packet indicator on all but the final completion descriptor.

- Advertise scattered RX for DQO and allow RX buffers smaller than the
  device maximum frame size when scatter RX is enabled, while still
  rejecting them at queue setup, port start, and MTU updates when
  scatter is disabled.
- Chain segments across burst boundaries on the RX queue context, apply
  packet type, checksum, RSS hash, and hardware timestamp metadata from
  the end-of-packet completion descriptor, and free partial chains on
  error or queue teardown.
- Update the GVE feature matrix and documentation for scattered RX.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v2:
- Replace dead RTE_MAX(mtu, priv->max_mtu) with priv->max_mtu for DQO
  in gve_rx_check_scatter() and log "Max MTU" for DQO.
- Validate frag_len <= rxq->rx_buf_len in gve_rx_seg_invalid_dqo().
---
 doc/guides/nics/features/gve.ini       |  2 +-
 doc/guides/nics/gve.rst                | 18 ++++++
 doc/guides/rel_notes/release_27_03.rst |  4 ++
 drivers/net/gve/gve_ethdev.c           | 34 ++++++----
 drivers/net/gve/gve_rx_dqo.c           | 89 +++++++++++++++++++-------
 5 files changed, 111 insertions(+), 36 deletions(-)

diff --git a/doc/guides/nics/features/gve.ini b/doc/guides/nics/features/gve.ini
index 909858d8f0..3a746d73ef 100644
--- a/doc/guides/nics/features/gve.ini
+++ b/doc/guides/nics/features/gve.ini
@@ -6,7 +6,7 @@
 [Features]
 Speed capabilities   = Y
 MTU update           = Y
-Scattered Rx         = P
+Scattered Rx         = Y
 TSO                  = Y
 RSS hash             = Y
 RSS key update       = Y
diff --git a/doc/guides/nics/gve.rst b/doc/guides/nics/gve.rst
index 5a1efad05b..13634a178c 100644
--- a/doc/guides/nics/gve.rst
+++ b/doc/guides/nics/gve.rst
@@ -68,6 +68,7 @@ Supported features of the GVE PMD are:
 - Multiple queues for Tx and Rx
 - TSO offload
 - Link state information
+- Rx multi-segments (Scattered Rx)
 - Tx multi-segments (Scatter Tx)
 - Tx UDP/TCP/SCTP Checksum
 - RSS hash configuration
@@ -80,6 +81,23 @@ It'll be added in a future DPDK release.
 Also, only GQI_QPL queue format is in use on GCP
 since GQI_RDA hasn't been released in production.
 
+Scattered Rx
+^^^^^^^^^^^^
+
+The driver supports receiving a frame into multiple chained mbufs
+via the standard ``RTE_ETH_RX_OFFLOAD_SCATTER`` offload capability.
+
+**Limitations**
+
+- The device delivers frames up to its maximum MTU
+  (``max_mtu`` reported by ``rte_eth_dev_info_get()``),
+  regardless of the MTU configured on the port.
+- With the DQO queue format,
+  if ``RTE_ETH_RX_OFFLOAD_SCATTER`` is not enabled,
+  each Rx buffer must be large enough to hold a frame of the device maximum MTU,
+  i.e. ``max_mtu`` plus the 14-byte Ethernet header.
+  Rx queue setup, port start, and MTU update fail otherwise.
+
 RSS
 ^^^
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 3083ea794c..790cebdc39 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,10 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated Google gve driver.**
+
+  Added scattered Rx support on DQO queues.
+
 * **Updated Huawei hinic3 ethernet driver.**
 
   * Added vport statistics, including CIR drop, and VF link
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index dcb270d269..9a0e1d7bb7 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -462,25 +462,36 @@ gve_start_queues(struct rte_eth_dev *dev)
 	return ret;
 }
 
-/* GQI chains a frame larger than one Rx buffer into a multi-segment
- * mbuf. No Rx offload is per-queue here, so check the port offloads.
+/* A frame larger than one Rx buffer is chained into a multi-segment
+ * mbuf, which requires Rx scatter to be enabled. No Rx offload is
+ * per-queue here, so check the port offloads.
  */
 static int
 gve_rx_check_scatter(struct rte_eth_dev *dev, uint16_t mtu)
 {
 	struct gve_priv *priv = dev->data->dev_private;
+	uint16_t check_mtu;
 	uint16_t i;
 
-	if (!gve_is_gqi(priv) ||
-	    (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER))
+	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER)
 		return 0;
 
+	check_mtu = gve_is_gqi(priv) ? mtu : priv->max_mtu;
 	for (i = 0; i < dev->data->nb_rx_queues; i++) {
 		struct gve_rx_queue *rxq = dev->data->rx_queues[i];
+		bool needs_scatter;
 
-		if (rxq != NULL && gve_rx_gqi_needs_scatter(mtu, rxq->rx_buf_len)) {
-			PMD_DRV_LOG(ERR, "MTU %u needs Rx scatter with %u byte Rx buffers",
-				    mtu, rxq->rx_buf_len);
+		if (rxq == NULL)
+			continue;
+
+		needs_scatter = gve_is_gqi(priv) ?
+			gve_rx_gqi_needs_scatter(check_mtu, rxq->rx_buf_len) :
+			gve_rx_dqo_needs_scatter(check_mtu, rxq->rx_buf_len);
+		if (needs_scatter) {
+			PMD_DRV_LOG(ERR,
+				    "%s %u needs Rx scatter with %u byte Rx buffers",
+				    gve_is_gqi(priv) ? "MTU" : "Max MTU",
+				    check_mtu, rxq->rx_buf_len);
 			return -EINVAL;
 		}
 	}
@@ -950,12 +961,9 @@ gve_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->max_mtu = priv->max_mtu;
 	dev_info->min_mtu = RTE_ETHER_MIN_MTU;
 
-	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_RSS_HASH;
-	/* GQI receives a frame larger than one Rx buffer as a chain of
-	 * buffers (gve_rx_burst follows GVE_RXF_PKT_CONT).
-	 */
-	if (gve_is_gqi(priv))
-		dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_SCATTER;
+	dev_info->rx_offload_capa =
+		RTE_ETH_RX_OFFLOAD_RSS_HASH |
+		RTE_ETH_RX_OFFLOAD_SCATTER;
 	if (priv->clk_read_type != GVE_DEV_CLK_UNSUPPORTED &&
 	    priv->nic_ts_report_mz != NULL)
 		dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_TIMESTAMP;
diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index 067dc95c06..8b0bae5ee1 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -155,6 +155,21 @@ gve_rx_set_mbuf_ptype(struct gve_priv *priv, struct rte_mbuf *rx_mbuf,
 	}
 }
 
+static inline bool
+gve_rx_seg_invalid_dqo(volatile struct gve_rx_compl_desc_dqo *rx_desc,
+		       struct gve_rx_queue *rxq, bool is_eop,
+		       uint16_t frag_len)
+{
+	bool is_first_seg = (rxq->ctx.mbuf_head == NULL);
+	bool unexpected_multiseg = is_first_seg && !is_eop && !rxq->scatter;
+	bool max_segs_exceeded = rxq->ctx.mbuf_head != NULL &&
+				 rxq->ctx.mbuf_head->nb_segs >= RTE_MBUF_MAX_NB_SEGS;
+	bool len_exceeded = frag_len > rxq->rx_buf_len;
+
+	return rx_desc->rx_error != 0 || unexpected_multiseg ||
+	       max_segs_exceeded || len_exceeded;
+}
+
 uint16_t
 gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 {
@@ -162,9 +177,10 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 	struct gve_rx_queue *rxq;
 	uint64_t last_sync = 0;
 	struct gve_priv *priv;
+	struct rte_mbuf *pkt;
 	struct rte_mbuf *rxm;
 	uint16_t rx_buf_id;
-	uint16_t pkt_len;
+	uint16_t frag_len;
 	uint16_t rx_id;
 	uint16_t nb_rx;
 	uint64_t bytes;
@@ -201,6 +217,7 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 
 		rx_buf_id = rte_le_to_cpu_16(rx_desc->buf_id);
 		is_eop = rx_desc->end_of_packet != 0;
+		frag_len = rte_le_to_cpu_16(rx_desc->packet_len);
 		rxm = NULL;
 
 		if (unlikely(rx_buf_id >= rxq->nb_rx_desc)) {
@@ -228,7 +245,8 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		}
 
 		if (!rxq->ctx.drop_pkt &&
-		    unlikely(rx_desc->rx_error != 0 || !is_eop)) {
+		    unlikely(gve_rx_seg_invalid_dqo(rx_desc, rxq, is_eop,
+						    frag_len))) {
 			rxq->stats.errors++;
 			rxq->ctx.drop_pkt = true;
 		}
@@ -236,19 +254,38 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		if (unlikely(rxq->ctx.drop_pkt)) {
 			if (rxm != NULL)
 				rte_pktmbuf_free(rxm);
+			if (rxq->ctx.mbuf_head != NULL) {
+				rte_pktmbuf_free(rxq->ctx.mbuf_head);
+				rxq->ctx.mbuf_head = NULL;
+				rxq->ctx.mbuf_tail = NULL;
+			}
 			if (is_eop)
 				gve_rx_ctx_clear(&rxq->ctx);
 			continue;
 		}
 
-		pkt_len = rte_le_to_cpu_16(rx_desc->packet_len);
-		rxm->pkt_len = pkt_len;
-		rxm->data_len = pkt_len;
-		rxm->port = rxq->port_id;
-		gve_rx_set_mbuf_ptype(rxq->hw, rxm, rx_desc);
-		rxm->ol_flags = RTE_MBUF_F_RX_RSS_HASH;
-		gve_parse_csum_ol_flags(rxm, rx_desc);
-		rxm->hash.rss = rte_le_to_cpu_32(rx_desc->hash);
+		rxm->data_len = frag_len;
+		if (rxq->ctx.mbuf_head == NULL) {
+			rxq->ctx.mbuf_head = rxm;
+			rxq->ctx.mbuf_tail = rxm;
+			rxm->nb_segs = 1;
+			rxm->pkt_len = frag_len;
+			rxm->port = rxq->port_id;
+		} else {
+			rxq->ctx.mbuf_head->nb_segs++;
+			rxq->ctx.mbuf_head->pkt_len += frag_len;
+			rxq->ctx.mbuf_tail->next = rxm;
+			rxq->ctx.mbuf_tail = rxm;
+		}
+
+		if (!is_eop)
+			continue;
+
+		pkt = rxq->ctx.mbuf_head;
+		gve_rx_set_mbuf_ptype(priv, pkt, rx_desc);
+		pkt->ol_flags = RTE_MBUF_F_RX_RSS_HASH;
+		gve_parse_csum_ol_flags(pkt, rx_desc);
+		pkt->hash.rss = rte_le_to_cpu_32(rx_desc->hash);
 
 		if (last_sync != 0 &&
 		    (rx_desc->ts_sub_nsecs_low & GVE_DQO_RX_HWTSTAMP_VALID) &&
@@ -256,12 +293,14 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			uint32_t ts = rte_le_to_cpu_32(rx_desc->ts);
 			uint64_t full_ts = gve_reconstruct_ts(last_sync, ts);
 
-			*RTE_MBUF_DYNFIELD(rxm, priv->mbuf_timestamp_offset, uint64_t *) = full_ts;
-			rxm->ol_flags |= priv->mbuf_timestamp_mask;
+			*RTE_MBUF_DYNFIELD(pkt, priv->mbuf_timestamp_offset,
+					   uint64_t *) = full_ts;
+			pkt->ol_flags |= priv->mbuf_timestamp_mask;
 		}
 
-		rx_pkts[nb_rx++] = rxm;
-		bytes += pkt_len;
+		rx_pkts[nb_rx++] = pkt;
+		bytes += pkt->pkt_len;
+		gve_rx_ctx_clear(&rxq->ctx);
 	}
 
 	rxq->rx_tail = rx_id;
@@ -286,6 +325,8 @@ gve_release_rxq_mbufs_dqo(struct gve_rx_queue *rxq)
 		}
 	}
 
+	if (rxq->ctx.mbuf_head != NULL)
+		rte_pktmbuf_free(rxq->ctx.mbuf_head);
 	gve_rx_ctx_clear(&rxq->ctx);
 
 	rxq->nb_avail = rxq->nb_rx_desc;
@@ -366,6 +407,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	struct gve_rx_queue *rxq;
 	uint16_t free_thresh;
 	uint16_t rx_buf_len;
+	uint64_t offloads;
 	int err = 0;
 
 	/* Ring size is required to be a power of two. */
@@ -375,15 +417,16 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 		return -EINVAL;
 	}
 
-	/* Without Rx scatter support on DQO, each Rx buffer must fit any
+	/* Without Rx scatter enabled, each DQO Rx buffer must fit any
 	 * incoming frame up to the device maximum MTU.
 	 */
+	offloads = dev->data->dev_conf.rxmode.offloads | conf->offloads;
 	rx_buf_len = gve_rx_buf_len_dqo(pool);
-	if (gve_rx_dqo_needs_scatter(hw->max_mtu, rx_buf_len)) {
+	if (!(offloads & RTE_ETH_RX_OFFLOAD_SCATTER) &&
+	    gve_rx_dqo_needs_scatter(hw->max_mtu, rx_buf_len)) {
 		PMD_DRV_LOG(ERR,
-			    "Max MTU %u needs at least %u byte Rx buffers (got %u)",
-			    hw->max_mtu, hw->max_mtu + RTE_ETHER_HDR_LEN,
-			    rx_buf_len);
+			    "Max MTU %u needs Rx scatter with %u byte Rx buffers",
+			    hw->max_mtu, rx_buf_len);
 		return -EINVAL;
 	}
 
@@ -404,8 +447,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	}
 
 	/* Setup hardware timestamping if enabled */
-	if ((conf->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP) ||
-	    (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP))
+	if (offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)
 		rxq->timestamp_enabled = true;
 
 	/* check free_thresh here */
@@ -413,7 +455,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 			conf->rx_free_thresh : GVE_DEFAULT_RX_FREE_THRESH;
 	if (free_thresh >= nb_desc) {
 		PMD_DRV_LOG(ERR, "rx_free_thresh (%u) must be less than nb_desc (%u).",
-			    free_thresh, rxq->nb_rx_desc);
+			    free_thresh, nb_desc);
 		err = -EINVAL;
 		goto free_rxq;
 	}
@@ -423,6 +465,9 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->queue_id = queue_id;
 	rxq->port_id = dev->data->port_id;
 	rxq->ntfy_id = hw->num_ntfy_blks / 2 + queue_id;
+	rxq->scatter = !!(offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
+	if (rxq->scatter)
+		dev->data->scattered_rx = 1;
 
 	rxq->mpool = pool;
 	rxq->hw = hw;
-- 
2.56.1.987.g2ec0ab4260-goog


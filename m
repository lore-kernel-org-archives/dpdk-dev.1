Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C3D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YQV+tlDh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 909D140245;
	Tue, 15 Dec 2026 08:49:40 +0100 (CET)
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mails.dpdk.org (Postfix) with ESMTPS id 8264840249
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:39 +0100 (CET)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71c3a6df7e9so420799eaf.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320978; x=1797925778; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8PZEOlopUEJbbIAz664h6jplzQNXaBvI6ONI7cxSBgc=;
 b=YQV+tlDhSh4zv00ouGqxsI1lMyywTtenwF0HyZe3wKacZtpbkvzuKt/7WZ7awlWDQd
 m03PN+Bci6nDiOzJReRPXI7iExN1y0bNFrs+7GBFsWSKmrAdJA0aUyuhH10h80Zdvrpz
 IU9n6VNj8Q2Bj+LNl64S73ME6vgB8No+SM92vIjSRSFLf0xBL/FtuVTHpGMd3AOlDQwG
 BnxzwOWlVoJo6ZbsO9D17KSCLr0/UKOvrDUtFwR6SaAxMeGOJDgxMw9kfdYGRNXApc20
 YnVESrZnIAl8gWqQg+777YtV0gM6HvGymucyYpokVrWxdSKgsQTG6SBDWtY0G71hEEN9
 zXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320978; x=1797925778;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8PZEOlopUEJbbIAz664h6jplzQNXaBvI6ONI7cxSBgc=;
 b=0YJBudzyBzmRVm5PqPBF1Y2EKmzc5jV3rHuPDn9j+CqDgXPDjZ1f+hpJQpW73WebBs
 pggk4Y6/a6/7hKEBFI8j7OEaruMzoOxQjDV3KGt2PDahV3kHcMsU3AAChvLzzGtnD0YI
 GsWBqkT5zqVp7IqxJMZcFbMY5IP/2apuryXBePFIF1V73qOTcSlyezOofNagZclRQK1e
 qJuLZ6+z2tDD6JDcxVjlZieWRAm8ViBVun9y+CgqfbniWXVAD9Xmeh9ufzP6jBNuFpCz
 aOJminh56w/PIzFIotZcE4icuhPUFG5eKGHGl7vat8LG9sXClJgiS71TBSpmx3jchILz
 2wbg==
X-Gm-Message-State: APuU4Z+KeVmQ0OQDeU/bYoy7I6hRKC1NXmk4A3girPAotpANROtKLCQ3
 qDcAUI6RH6uvG+1Em+o42YnGN790a2eL+NiUfKTU2VqIK6uNVK/DJcCk4Fv6kkR6EdXSCagIx2e
 TH/TsR/BNssRZWg==
X-Received: from iogk21-n1.prod.google.com
 ([2002:a05:6602:c495:10b0:9c7:75ad:5e7b])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:200b:b0:71b:d1db:4af6 with SMTP id
 006d021491bc7-71dfa20a9e6mr865313eaf.83.1797320978106; 
 Mon, 14 Dec 2026 23:49:38 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:58 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-13-joshwash@google.com>
Subject: [PATCH v3 12/12] net/gve: support scattered Rx for DQO
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org, "Jasper Tran O'Leary" <jtranoleary@google.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jasper Tran O'Leary <jtranoleary@google.com>

Add scattered Rx offload support for the DQO descriptor format.

When a received frame exceeds the size of a single Rx buffer in DQO
mode, the device slices the packet across multiple Rx buffers and clears
the end-of-packet indicator on all but the final completion descriptor.

- Advertise scattered Rx for DQO and allow Rx buffers smaller than the
  configured port MTU when scattered Rx is enabled, while still
  rejecting them at queue setup, port start, and MTU updates when
  scatter is disabled.
- Chain segments across burst boundaries on the Rx queue context, apply
  packet type, checksum, RSS hash, and hardware timestamp metadata from
  the end-of-packet completion descriptor, and free partial chains on
  error or queue teardown.
- Update the GVE feature matrix and documentation for scattered Rx.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v3:
- Check DQO Rx buffer sizes against configured port MTU rather than
  max_mtu in gve_rx_check_scatter() and gve_rx_queue_setup_dqo(), and
  update doc/guides/nics/gve.rst.
- Rebase onto latest dpdk-next-net/for-main (release_27_03.rst).

Changes in v2:
- Replace dead RTE_MAX(mtu, priv->max_mtu) with priv->max_mtu for DQO
  in gve_rx_check_scatter() and log "Max MTU" for DQO.
- Validate frag_len <= rxq->rx_buf_len in gve_rx_seg_invalid_dqo().
---
 doc/guides/nics/features/gve.ini       |  2 +-
 doc/guides/nics/gve.rst                | 15 +++++
 doc/guides/rel_notes/release_27_03.rst |  4 ++
 drivers/net/gve/gve_ethdev.c           | 29 +++++----
 drivers/net/gve/gve_rx_dqo.c           | 89 +++++++++++++++++++-------
 5 files changed, 104 insertions(+), 35 deletions(-)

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
index 5a1efad05b..40cde665f4 100644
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
@@ -80,6 +81,20 @@ It'll be added in a future DPDK release.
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
+  When ``RTE_ETH_RX_OFFLOAD_SCATTER`` is not enabled,
+  frames larger than a single Rx buffer are dropped.
+
 RSS
 ^^^
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index ed342b8308..19a15f1b27 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -63,6 +63,10 @@ New Features
   * Added Rx L4 checksum status reported by the kernel, and Rx IPv4 header
     checksum verification.
 
+* **Updated Google gve driver.**
+
+  Added scattered Rx support on DQO queues.
+
 * **Updated Huawei hinic3 ethernet driver.**
 
   * Added vport statistics, including CIR drop, and VF link
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 10cf630ea1..90cd58b90f 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -462,8 +462,9 @@ gve_start_queues(struct rte_eth_dev *dev)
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
@@ -471,15 +472,22 @@ gve_rx_check_scatter(struct rte_eth_dev *dev, uint16_t mtu)
 	struct gve_priv *priv = dev->data->dev_private;
 	uint16_t i;
 
-	if (!gve_is_gqi(priv) ||
-	    (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER))
+	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER)
 		return 0;
 
 	for (i = 0; i < dev->data->nb_rx_queues; i++) {
 		struct gve_rx_queue *rxq = dev->data->rx_queues[i];
+		bool needs_scatter;
 
-		if (rxq != NULL && gve_rx_gqi_needs_scatter(mtu, rxq->rx_buf_len)) {
-			PMD_DRV_LOG(ERR, "MTU %u needs Rx scatter with %u byte Rx buffers",
+		if (rxq == NULL)
+			continue;
+
+		needs_scatter = gve_is_gqi(priv) ?
+			gve_rx_gqi_needs_scatter(mtu, rxq->rx_buf_len) :
+			gve_rx_dqo_needs_scatter(mtu, rxq->rx_buf_len);
+		if (needs_scatter) {
+			PMD_DRV_LOG(ERR,
+				    "MTU %u needs Rx scatter with %u byte Rx buffers",
 				    mtu, rxq->rx_buf_len);
 			return -EINVAL;
 		}
@@ -950,12 +958,9 @@ gve_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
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
index 171d060886..3cc8b3f10e 100644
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
@@ -375,16 +417,17 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 		return -EINVAL;
 	}
 
-	/* Without Rx scatter support on DQO, each Rx buffer must fit the
+	/* Without Rx scatter enabled, each DQO Rx buffer must fit the
 	 * configured port MTU. Larger frames delivered by the device are
 	 * dropped in the Rx datapath.
 	 */
+	offloads = dev->data->dev_conf.rxmode.offloads | conf->offloads;
 	rx_buf_len = gve_rx_buf_len_dqo(pool);
-	if (gve_rx_dqo_needs_scatter(dev->data->mtu, rx_buf_len)) {
+	if (!(offloads & RTE_ETH_RX_OFFLOAD_SCATTER) &&
+	    gve_rx_dqo_needs_scatter(dev->data->mtu, rx_buf_len)) {
 		PMD_DRV_LOG(ERR,
-			    "MTU %u needs at least %u byte Rx buffers (got %u)",
-			    dev->data->mtu, dev->data->mtu + RTE_ETHER_HDR_LEN,
-			    rx_buf_len);
+			    "MTU %u needs Rx scatter with %u byte Rx buffers",
+			    dev->data->mtu, rx_buf_len);
 		return -EINVAL;
 	}
 
@@ -405,8 +448,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	}
 
 	/* Setup hardware timestamping if enabled */
-	if ((conf->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP) ||
-	    (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP))
+	if (offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)
 		rxq->timestamp_enabled = true;
 
 	/* check free_thresh here */
@@ -414,7 +456,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 			conf->rx_free_thresh : GVE_DEFAULT_RX_FREE_THRESH;
 	if (free_thresh >= nb_desc) {
 		PMD_DRV_LOG(ERR, "rx_free_thresh (%u) must be less than nb_desc (%u).",
-			    free_thresh, rxq->nb_rx_desc);
+			    free_thresh, nb_desc);
 		err = -EINVAL;
 		goto free_rxq;
 	}
@@ -424,6 +466,9 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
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


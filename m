Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626B0606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb1f4QUO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F014642E5F;
	Fri, 11 Dec 2026 20:30:27 +0100 (CET)
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com
 [209.85.167.200])
 by mails.dpdk.org (Postfix) with ESMTPS id 942E3427DF
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:26 +0100 (CET)
Received: by mail-oi1-f200.google.com with SMTP id
 5614622812f47-4e778acdbc6so1405608b6e.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017425; x=1797622225; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Aofhg0nrZXbrip3eRoKBqFlS9RjGQ3JsOBV23XFdKDc=;
 b=fb1f4QUOSz4vH9geYeSZCSKvSREM5FdSwN3qkLJVrkFMfRscFMHt5tTZK37zfhCE0R
 9rL0U4+G6uVD5rstk2dqSuO0cuAsB3PdyXO2pF1e8gtqboak2ugmEilm6rukMvLG4L7n
 5fMp3cyRD+5UNdrBhhPbAX1dMVydAIkl13L/tICug0p+dT7xsYwEhXNR5yy9SsRz3E2P
 sZlx2o1d18ikfGEhiqtA8iysXfLf0DXKxbGSUzvp2q/CMUMliMRr/3BaLnB9+kXdCytr
 /onhSg55ynUpHteq8V7oUQiXSQ7yjGeHBPjG9ROgO+5e2nD/W8pr6urroWlr3W6b5nhO
 gbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017425; x=1797622225;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Aofhg0nrZXbrip3eRoKBqFlS9RjGQ3JsOBV23XFdKDc=;
 b=IgbCODe3qVuCpXJMcSv0D9t0vSk9RsIUVBUyfcwlW2f2lC28Pw8H6TG/Chr3sbnPFb
 JelK0qFnTH2juDzJwSeHGL8vLceVv8nyrV/R43yft8TUYRBz26NHQwgTK0W2vCxDI6hQ
 5Nfd14UNhJZBi82CcPYErF6POGGj5uBk0FIsM02HJaaJX/Na9tFDBVqAcAj+9CAbqDVa
 LxPoQtOCH+LqgggofPKKiE9e0gLlY8Uk/3ZunyJFiszEEjKt68AXe8HNJL1CLcz7+829
 eXFjiatJJtwymNedPOIKNt4/wTApfi3QFaMVC08J2nMJGhvIGudJ4hwbjgrQzOYbGNr1
 eINg==
X-Gm-Message-State: APuU4Z9pf7SF+2t5xsQx8BT+ovKWAvzQxHa7ClC7UpKXVooO9oSYHM/X
 Zv4mw7NhNj2vqz/lTviThDZ9pTZeR9it+Av8dqPIz3bHUK3qJ2ypKj9CvAd9yneChrf5RVn58cC
 5aejNg6eD9Nn/Wg==
X-Received: from iohk12-n1.prod.google.com
 ([2002:a05:6602:a60c:10b0:9e3:4b87:936d])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6c88:b0:57f:2520:a55e with SMTP id
 5614622812f47-57fc625e802mr3907437b6e.44.1797017425224; 
 Fri, 11 Dec 2026 11:30:25 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:59 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-8-joshwash@google.com>
Subject: [PATCH v2 07/12] net/gve: drop multi-seg Rx packets if scatter is off
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Jeroen de Borst <jeroendb@google.com>, Rushil Gupta <rushilg@google.com>, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: dev@dpdk.org, blasko@google.com, stable@dpdk.org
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

Lowering the guest MTU does not lower the host receive filter below the
VPC MTU. Sending the AdminQ command that sets the driver MTU does not
restrict that host filter.

For example, if an application starts on a jumbo-MTU VPC with a
1500-byte guest MTU, default 2 KB mbufs, and scatter RX disabled, then
the device can still split incoming frames larger than the receive
buffer length (rx_buf_len) across multiple RX buffers.

While GQI already drops multi-buffer frames when scatter RX is disabled,
DQO still delivers each fragment as a separate corrupt mbuf. Fix DQO by
rejecting RX buffers smaller than the device maximum frame size at queue
setup, and by checking the end-of-packet indicator during burst
processing to drop multi-buffer frames across bursts. Count one RX error
and free all associated mbufs per dropped packet, track the device-level
scatter flag, and clear partial packet context on queue reset and
teardown for both GQI and DQO.

Fixes: 496d4d2c8b54 ("net/gve: support jumbo frame for GQI")
Fixes: 45da16b5b181 ("net/gve: support basic Rx data path for DQO")
Fixes: 52e58f2ab666 ("net/gve: free context mbuf on later segment drop")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v2:
- Guard against NULL rxm / duplicate rx_buf_id in gve_rx_burst_dqo()
  before pushing to completed_buf_list or dereferencing rxm.
- Remove redundant rxq->ctx cleanup in gve_release_rxq_mbufs() already
  handled by patch 02/12.
---
 drivers/net/gve/gve_ethdev.c |  3 ++
 drivers/net/gve/gve_ethdev.h | 17 +++++++-
 drivers/net/gve/gve_rx.c     | 30 ++++++-------
 drivers/net/gve/gve_rx_dqo.c | 82 +++++++++++++++++++++++++++---------
 4 files changed, 95 insertions(+), 37 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 39921c14c8..f27932aa89 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -255,6 +255,9 @@ gve_dev_configure(struct rte_eth_dev *dev)
 		priv->rss_config.alg = GVE_RSS_HASH_TOEPLITZ;
 	}
 
+	dev->data->scattered_rx =
+		!!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
+
 	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP) {
 		err = rte_mbuf_dyn_rx_timestamp_register(&priv->mbuf_timestamp_offset,
 							 &priv->mbuf_timestamp_mask);
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index f13ce31223..46e4d1edc0 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -210,6 +210,15 @@ struct gve_rx_ctx {
 	bool drop_pkt;
 };
 
+static inline void
+gve_rx_ctx_clear(struct gve_rx_ctx *ctx)
+{
+	ctx->mbuf_head = NULL;
+	ctx->mbuf_tail = NULL;
+	ctx->total_frags = 0;
+	ctx->drop_pkt = false;
+}
+
 struct gve_rx_queue {
 	volatile struct gve_rx_desc *rx_desc_ring;
 	volatile union gve_rx_data_slot *rx_data_ring;
@@ -263,7 +272,7 @@ struct gve_rx_queue {
 	struct rte_mbuf **refill_bufs;
 
 	uint8_t is_gqi_qpl;
-	/* the port enabled RTE_ETH_RX_OFFLOAD_SCATTER (GQI) */
+	/* the port enabled RTE_ETH_RX_OFFLOAD_SCATTER */
 	bool scatter;
 	bool timestamp_enabled;
 };
@@ -466,6 +475,12 @@ gve_rx_gqi_needs_scatter(uint16_t mtu, uint16_t rx_buf_len)
 	return (uint32_t)mtu + RTE_ETHER_HDR_LEN + GVE_RX_PAD > rx_buf_len;
 }
 
+static inline bool
+gve_rx_dqo_needs_scatter(uint16_t mtu, uint16_t rx_buf_len)
+{
+	return (uint32_t)mtu + RTE_ETHER_HDR_LEN > rx_buf_len;
+}
+
 static inline bool
 gve_get_admin_queue_ok(struct gve_priv *priv)
 {
diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 1985e9ad02..9f2e9e0ea3 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -138,10 +138,10 @@ gve_rx(struct gve_rx_queue *rxq, volatile struct gve_rx_desc *rxd, uint16_t rx_i
 	bool is_first_frag = ctx->total_frags == 0;
 	struct rte_mbuf *rxe;
 
-	if (ctx->drop_pkt)
+	if (unlikely(ctx->drop_pkt))
 		goto drop_frag;
 
-	if (rxd->flags_seq & GVE_RXF_ERR) {
+	if (unlikely(rxd->flags_seq & GVE_RXF_ERR)) {
 		ctx->drop_pkt = true;
 		rxq->stats.errors++;
 		goto drop_frag;
@@ -150,7 +150,7 @@ gve_rx(struct gve_rx_queue *rxq, volatile struct gve_rx_desc *rxd, uint16_t rx_i
 	/* The device chains a frame larger than one Rx buffer whatever MTU
 	 * it was given, so drop it unless the application enabled scatter.
 	 */
-	if (is_first_frag && !is_last_frag && !rxq->scatter) {
+	if (unlikely(is_first_frag && !is_last_frag && !rxq->scatter)) {
 		ctx->drop_pkt = true;
 		rxq->stats.errors++;
 		goto drop_frag;
@@ -188,26 +188,19 @@ gve_rx(struct gve_rx_queue *rxq, volatile struct gve_rx_desc *rxd, uint16_t rx_i
 		}
 	}
 
-	goto finish_frag;
+	ctx->total_frags++;
+	return is_last_frag;
 
 drop_frag:
 	/* The refill puts a new mbuf in this slot, so free the old one. */
-	rte_pktmbuf_free(rxq->sw_ring[rx_id]);
-	rxq->sw_ring[rx_id] = NULL;
-finish_frag:
+	if (rxq->sw_ring[rx_id] != NULL) {
+		rte_pktmbuf_free_seg(rxq->sw_ring[rx_id]);
+		rxq->sw_ring[rx_id] = NULL;
+	}
 	ctx->total_frags++;
 	return is_last_frag;
 }
 
-static void
-gve_rx_ctx_clear(struct gve_rx_ctx *ctx)
-{
-	ctx->mbuf_head = NULL;
-	ctx->mbuf_tail = NULL;
-	ctx->drop_pkt = false;
-	ctx->total_frags = 0;
-}
-
 uint16_t
 gve_rx_burst(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 {
@@ -228,7 +221,7 @@ gve_rx_burst(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		if (gve_rx(rxq, rxd, rx_id)) {
 			if (!ctx->drop_pkt)
 				rx_pkts[nb_rx++] = ctx->mbuf_head;
-			else
+			else if (ctx->mbuf_head != NULL)
 				rte_pktmbuf_free(ctx->mbuf_head);
 			rxq->nb_avail += ctx->total_frags;
 			gve_rx_ctx_clear(ctx);
@@ -279,6 +272,7 @@ gve_reset_rxq(struct gve_rx_queue *rxq)
 	rxq->next_avail = 0;
 	rxq->nb_avail = rxq->nb_rx_desc;
 	rxq->expected_seqno = 1;
+	gve_rx_ctx_clear(&rxq->ctx);
 }
 
 static inline void
@@ -402,6 +396,8 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 
 	rxq->rx_buf_len = rx_buf_len;
 	rxq->scatter = !!(offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
+	if (rxq->scatter)
+		dev->data->scattered_rx = 1;
 
 	/* Allocate software ring */
 	rxq->sw_ring = rte_zmalloc_socket("gve rx sw ring", sizeof(struct rte_mbuf *) * nb_desc,
diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index 03c62edee6..bb94a5c7d5 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -168,6 +168,7 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 	uint16_t rx_id;
 	uint16_t nb_rx;
 	uint64_t bytes;
+	bool is_eop;
 
 	bytes = 0;
 	nb_rx = 0;
@@ -192,7 +193,6 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 
 		rte_io_rmb();
 
-		rxq->nb_rx_hold++;
 		rx_id++;
 		if (rx_id == rxq->nb_rx_desc) {
 			rx_id = 0;
@@ -200,19 +200,44 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		}
 
 		rx_buf_id = rte_le_to_cpu_16(rx_desc->buf_id);
+		is_eop = rx_desc->end_of_packet != 0;
+		rxm = NULL;
+
 		if (unlikely(rx_buf_id >= rxq->nb_rx_desc)) {
-			PMD_DRV_DP_LOG(ERR, "Invalid buf_id %d", rx_buf_id);
-			continue;
+			PMD_DRV_DP_LOG(ERR, "Invalid rx_buf_id %u on queue %u",
+				       rx_buf_id, rxq->queue_id);
+			if (!rxq->ctx.drop_pkt) {
+				rxq->stats.errors++;
+				rxq->ctx.drop_pkt = true;
+			}
+		} else {
+			rxm = rxq->sw_ring[rx_buf_id];
+			if (unlikely(rxm == NULL)) {
+				PMD_DRV_DP_LOG(ERR,
+					       "Duplicate rx_buf_id %u on queue %u",
+					       rx_buf_id, rxq->queue_id);
+				if (!rxq->ctx.drop_pkt) {
+					rxq->stats.errors++;
+					rxq->ctx.drop_pkt = true;
+				}
+			} else {
+				rxq->sw_ring[rx_buf_id] = NULL;
+				gve_completed_buf_list_push(rxq, rx_buf_id);
+				rxq->nb_rx_hold++;
+			}
 		}
 
-		rxm = rxq->sw_ring[rx_buf_id];
-		gve_completed_buf_list_push(rxq, rx_buf_id);
-		rxq->sw_ring[rx_buf_id] = NULL;
-
-		/* Free buffer and report error. */
-		if (unlikely(rx_desc->rx_error)) {
+		if (!rxq->ctx.drop_pkt &&
+		    unlikely(rx_desc->rx_error != 0 || !is_eop)) {
 			rxq->stats.errors++;
-			rte_pktmbuf_free(rxm);
+			rxq->ctx.drop_pkt = true;
+		}
+
+		if (unlikely(rxq->ctx.drop_pkt)) {
+			if (rxm != NULL)
+				rte_pktmbuf_free(rxm);
+			if (is_eop)
+				gve_rx_ctx_clear(&rxq->ctx);
 			continue;
 		}
 
@@ -239,9 +264,8 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		bytes += pkt_len;
 	}
 
+	rxq->rx_tail = rx_id;
 	if (nb_rx > 0) {
-		rxq->rx_tail = rx_id;
-
 		rxq->stats.packets += nb_rx;
 		rxq->stats.bytes += bytes;
 	}
@@ -262,6 +286,8 @@ gve_release_rxq_mbufs_dqo(struct gve_rx_queue *rxq)
 		}
 	}
 
+	gve_rx_ctx_clear(&rxq->ctx);
+
 	rxq->nb_avail = rxq->nb_rx_desc;
 }
 
@@ -316,6 +342,17 @@ gve_reset_rx_ring_state_dqo(struct gve_rx_queue *rxq)
 
 	rxq->rx_tail = 0;
 	rxq->cur_gen_bit = 1;
+	gve_rx_ctx_clear(&rxq->ctx);
+}
+
+static uint16_t
+gve_rx_buf_len_dqo(struct rte_mempool *pool)
+{
+	uint32_t mbuf_len =
+		rte_pktmbuf_data_room_size(pool) - RTE_PKTMBUF_HEADROOM;
+
+	return RTE_MIN((uint16_t)GVE_RX_MAX_BUF_SIZE_DQO,
+		       RTE_ALIGN_FLOOR(mbuf_len, GVE_RX_BUF_ALIGN_DQO));
 }
 
 int
@@ -328,9 +365,21 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	const struct rte_memzone *mz;
 	struct gve_rx_queue *rxq;
 	uint16_t free_thresh;
-	uint32_t mbuf_len;
+	uint16_t rx_buf_len;
 	int err = 0;
 
+	/* Without Rx scatter support on DQO, each Rx buffer must fit any
+	 * incoming frame up to the device maximum MTU.
+	 */
+	rx_buf_len = gve_rx_buf_len_dqo(pool);
+	if (gve_rx_dqo_needs_scatter(hw->max_mtu, rx_buf_len)) {
+		PMD_DRV_LOG(ERR,
+			    "Max MTU %u needs at least %u byte Rx buffers (got %u)",
+			    hw->max_mtu, hw->max_mtu + RTE_ETHER_HDR_LEN,
+			    rx_buf_len);
+		return -EINVAL;
+	}
+
 	/* Free memory if needed */
 	if (dev->data->rx_queues[queue_id]) {
 		gve_rx_queue_release_dqo(dev, queue_id);
@@ -371,12 +420,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->mpool = pool;
 	rxq->hw = hw;
 	rxq->ntfy_addr = &hw->db_bar[rte_be_to_cpu_32(hw->irq_dbs[rxq->ntfy_id].id)];
-
-	mbuf_len =
-		rte_pktmbuf_data_room_size(rxq->mpool) - RTE_PKTMBUF_HEADROOM;
-	rxq->rx_buf_len =
-		RTE_MIN((uint16_t)GVE_RX_MAX_BUF_SIZE_DQO,
-			RTE_ALIGN_FLOOR(mbuf_len, GVE_RX_BUF_ALIGN_DQO));
+	rxq->rx_buf_len = rx_buf_len;
 
 	/* Allocate software ring */
 	rxq->sw_ring = rte_zmalloc_socket("gve rx sw ring",
-- 
2.56.1.987.g2ec0ab4260-goog


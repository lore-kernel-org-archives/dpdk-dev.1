Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E544C606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1f+p3xs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 275F940696;
	Fri,  4 Dec 2026 00:26:59 +0100 (CET)
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69])
 by mails.dpdk.org (Postfix) with ESMTPS id 64FE7406BA
 for <dev@dpdk.org>; Fri,  4 Dec 2026 00:26:57 +0100 (CET)
Received: by mail-oo1-f69.google.com with SMTP id
 006d021491bc7-71b793871dcso352029eaf.2
 for <dev@dpdk.org>; Thu, 03 Dec 2026 15:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796340416; x=1796945216; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9BSxWNDL5cT8GBDDy1lGbPRLOKMp0HxmmEv9tQh65AM=;
 b=c1f+p3xsmlCq6bOLw7O0HqDhb8MX189tYc8v09jWSWxn07wiB7unfSPDx/eSo+T+YI
 YJUj7lCdoRSzjyXMjpwxO/zzgL9kN1b1mwztRlWOfFX6X0VH2OgHQNTCTqD9GVKUeD+s
 nErL9rDAOhRBCZg2WM+mCSlD9/oMPkJtXT5i66oYVkcMUDxZ24oajrAvy7UBREDxw8bI
 kr3rWNRc0TsMpe9K9S/SUj2NLZfuVS+3ZLe3JlJPyB6dapJlL+C4gNJTwjl5EvbMpLRn
 AQSOL+4HGvaHHZB1bSW6yLbHtSTA2ha93FyDKlRCkj29GIpl/OHiP9J9/zaj2cioB3n/
 PkNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340416; x=1796945216;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9BSxWNDL5cT8GBDDy1lGbPRLOKMp0HxmmEv9tQh65AM=;
 b=ff3qJ2vjlK4cvinuam6xBvQjXU38wIrFMz6VXgIu9p7NXZik9yEP075SHhonU7MEi9
 +y8vbnZzfuaui9V0wsVbdjiehyBeqiWiRaKFXv9N8PvhtL5/E9aJOEVRgGvDvZgB0FPA
 DY/YTTnD3DVfwlQOaOB0M2pJnZM7HCFyqFE+Y7gFHMLqdnw+otYP64aP7S5soUDIlw9S
 NVG6/oI5awTUMxY3nIi2g8CTNVe0Rt4vdrCiL/I/ruVbU8QnZS5nEl7QcrQXyDibbnGw
 D1OJDEL0aU40YlwN87OIgNv5PxR9FkZFgUXrO+jY+0Ubrd+jFDQz1Hd8G6VrI2Kxjdvr
 krdQ==
X-Gm-Message-State: APuU4Z9Mrs+CoTmdUoEMsaiOP4+He/GFdLiL3/24PR/n9dER82abSeMU
 aZ69PjeHrL1PXBYROJYrr3tKS2Am6I6k5aum2Z4Dp1/1huMW2NRfwi+5kXqyvyEfJYsatoDhzEI
 Y7dLqgpUsHddlzg==
X-Received: from jabt5.prod.google.com ([2002:a05:6638:b0c5:b0:620:2968:9641])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:169e:b0:71b:d0d7:7286 with SMTP id
 006d021491bc7-71bf1ad0206mr223411eaf.2.1796340415899; 
 Thu, 03 Dec 2026 15:26:55 -0800 (PST)
Date: Thu,  3 Dec 2026 15:26:30 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203232637.1044501-8-joshwash@google.com>
Subject: [PATCH 07/12] net/gve: drop multi-seg Rx packets if scatter is off
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Rushil Gupta <rushilg@google.com>,
 Junfeng Guo <junfengg@nvidia.com>, Jeroen de Borst <jeroendb@google.com>, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: dev@dpdk.org, stable@dpdk.org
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
 drivers/net/gve/gve_ethdev.c |  3 ++
 drivers/net/gve/gve_ethdev.h | 17 ++++++++-
 drivers/net/gve/gve_rx.c     | 34 ++++++++---------
 drivers/net/gve/gve_rx_dqo.c | 72 ++++++++++++++++++++++++++----------
 4 files changed, 89 insertions(+), 37 deletions(-)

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
index 1985e9ad02..05430621de 100644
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
@@ -296,6 +290,10 @@ gve_release_rxq_mbufs(struct gve_rx_queue *rxq)
 		}
 	}
 
+	if (rxq->ctx.mbuf_head != NULL)
+		rte_pktmbuf_free(rxq->ctx.mbuf_head);
+	gve_rx_ctx_clear(&rxq->ctx);
+
 	rxq->nb_avail = rxq->nb_rx_desc;
 }
 
@@ -402,6 +400,8 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 
 	rxq->rx_buf_len = rx_buf_len;
 	rxq->scatter = !!(offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
+	if (rxq->scatter)
+		dev->data->scattered_rx = 1;
 
 	/* Allocate software ring */
 	rxq->sw_ring = rte_zmalloc_socket("gve rx sw ring", sizeof(struct rte_mbuf *) * nb_desc,
diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index 03c62edee6..0d6665307b 100644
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
@@ -200,19 +200,34 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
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
+			rxq->sw_ring[rx_buf_id] = NULL;
+			gve_completed_buf_list_push(rxq, rx_buf_id);
+			rxq->nb_rx_hold++;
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
 
@@ -239,9 +254,8 @@ gve_rx_burst_dqo(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 		bytes += pkt_len;
 	}
 
+	rxq->rx_tail = rx_id;
 	if (nb_rx > 0) {
-		rxq->rx_tail = rx_id;
-
 		rxq->stats.packets += nb_rx;
 		rxq->stats.bytes += bytes;
 	}
@@ -262,6 +276,8 @@ gve_release_rxq_mbufs_dqo(struct gve_rx_queue *rxq)
 		}
 	}
 
+	gve_rx_ctx_clear(&rxq->ctx);
+
 	rxq->nb_avail = rxq->nb_rx_desc;
 }
 
@@ -316,6 +332,17 @@ gve_reset_rx_ring_state_dqo(struct gve_rx_queue *rxq)
 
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
@@ -328,9 +355,21 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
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
@@ -371,12 +410,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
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
2.56.1.915.g69d5ec7298-goog


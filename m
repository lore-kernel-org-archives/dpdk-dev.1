Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8FE606A32D
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pr16ZBML
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 454CE40A82;
	Fri,  4 Dec 2026 00:26:52 +0100 (CET)
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by mails.dpdk.org (Postfix) with ESMTPS id 96E9B40A79
 for <dev@dpdk.org>; Fri,  4 Dec 2026 00:26:50 +0100 (CET)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-4dab94dc3e7so580925b6e.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 15:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796340409; x=1796945209; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CxHejfw1OgGoC7rprazRLwD+/TXxriMZmvx4AOmbaqA=;
 b=pr16ZBMLLPGnjPi7hy3MPf/L58eqvmHG+7t4fFavP1nhdQwBLErJfChaOFcj4eAu3Y
 3VOZdUmVFQdCykmaf3BqEt7mI/UaYfAddp10DEif6Y8sfF3kHEKZlmJ/mOlxCND6BOyb
 cW8BNrwTX8L35fCaEm9KwsHXGwoESWm36E6TtZ+g6+JKmUb0nePIBxD8vt/2zBK1Go1n
 Is5wSwFiTt430qPH00bJUn+QSifQ3aYjQSDK8JumjGz3e+kd5deiDM5SNdIpo91N0PzQ
 h8gWKDV83XsleLD+MESfTvnLcY3KAfr83wlpx6pwsJ9YxSV6+0qPtuGfWuXGXMEjqaZf
 KOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340409; x=1796945209;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CxHejfw1OgGoC7rprazRLwD+/TXxriMZmvx4AOmbaqA=;
 b=y5F6NvRZLmDLxmIp9WhjJLk26bvJv9u3k3174ldU1+3mnRZyq8uh/IO8bBh6RpPxpb
 ucc0p9X3+vqhbZZRCYKFe7Mo/aT/yDkpfr1jt05eoGQgvzr0eXjP39QaSTG9M4CmhEJ+
 YDx3rNRSlZ+wqE76YFZfeUjRoPbU5rYiQs/W45m7fsVLrOSS39YomXFJCsmm5MX60iFi
 BJsgIvbYzN+YoseQQ1Ov5tHDqcpbfGpwUPM9jOxD32i8ztRPDf11tgkIHxvLpnUwC8r/
 i79MDfhzZ0BM3ecbkBemq/MiR/kXMebqCC7Tr6Thm3VMQMQEEzNTL92eUfjKcmt10ifB
 T/4w==
X-Gm-Message-State: APuU4Z87Iyzn3yeUOZNlKkl73mYAPuYC03X+a2HzmGnyjDDlk/z36lo3
 dtAQfwR4wS9V/PzDYEvFrr2jVguKPWI4CXdBDJAKP9c3vyaHzNzcKOpkiHpwl86dYlaai4cirSD
 6GIpKWuCzfHks1g==
X-Received: from ioit14-n1.prod.google.com
 ([2002:a05:6602:89ce:10b0:9e9:db36:fd4])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:859a:20b0:71a:f259:6359 with SMTP id
 006d021491bc7-71bf22e325cmr117276eaf.90.1796340409142; 
 Thu, 03 Dec 2026 15:26:49 -0800 (PST)
Date: Thu,  3 Dec 2026 15:26:27 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203232637.1044501-5-joshwash@google.com>
Subject: [PATCH 04/12] net/gve: fix integer truncation in GQI QPL Tx path
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Xiaoyun Li <xiaoyun.li@intel.com>,
 Junfeng Guo <junfengg@nvidia.com>
Cc: dev@dpdk.org, stable@dpdk.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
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

In the GQ QPL Tx path, header length and payload length are computed as
uint32_t, but gve_tx_alloc_from_fifo() takes a uint16_t length. A
packet or TSO payload of 65536 bytes or greater truncates the higher
order bits, causing the FIFO to allocate a smaller size before copying
the full 32-bit length and overflowing the FIFO.

Additionally, GQI Tx descriptors only support 16-bit packet and segment
lengths, and packets exceeding sw_ring or FIFO capacity previously
stalled the queue indefinitely on backpressure checks.

Widen the length parameter of gve_tx_alloc_from_fifo() from uint16_t to
uint32_t, and validate each packet up front before consuming ring or
FIFO resources. Drop, free, and count in invalid_pkts and errors any
packet that is empty, exceeds UINT16_MAX bytes, lacks TSO headers or
payload (hlen == 0 || pkt_len <= hlen), exceeds sw_ring capacity
(nb_segs > nb_tx_desc - 1), or requires more FIFO space than fifo_size.

Fixes: a46583cf43c8 ("net/gve: support Rx/Tx")
Cc: stable@dpdk.org

Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Jasper Tran O'Leary <jtranoleary@google.com>
---
 drivers/net/gve/gve_tx.c | 59 ++++++++++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 14 deletions(-)

diff --git a/drivers/net/gve/gve_tx.c b/drivers/net/gve/gve_tx.c
index bf778a86e6..aa4fba07fd 100644
--- a/drivers/net/gve/gve_tx.c
+++ b/drivers/net/gve/gve_tx.c
@@ -233,7 +233,7 @@ gve_tx_reclaim_fifo_qpl(struct gve_tx_queue *txq, uint32_t tx_tail,
 }
 
 static inline uint64_t
-gve_tx_alloc_from_fifo(struct gve_tx_queue *txq, uint16_t tx_id, uint16_t len)
+gve_tx_alloc_from_fifo(struct gve_tx_queue *txq, uint16_t tx_id, uint32_t len)
 {
 	uint32_t head = txq->fifo_head;
 	uint32_t size = txq->fifo_size;
@@ -268,6 +268,34 @@ gve_tx_alloc_from_fifo(struct gve_tx_queue *txq, uint16_t tx_id, uint16_t len)
 	return fifo_addr;
 }
 
+static inline bool
+gve_tx_validate_pkt_limits_qpl(const struct gve_tx_queue *txq,
+			       const struct rte_mbuf *tx_pkt,
+			       uint64_t ol_flags, uint32_t hlen)
+{
+	uint32_t fifo_needed;
+
+	if (unlikely(tx_pkt->pkt_len == 0 || tx_pkt->pkt_len > UINT16_MAX))
+		return false;
+
+	if (unlikely(tx_pkt->nb_segs > txq->nb_tx_desc - 1))
+		return false;
+
+	if (ol_flags & RTE_MBUF_F_TX_TCP_SEG) {
+		if (unlikely(hlen == 0 || tx_pkt->pkt_len <= hlen))
+			return false;
+		fifo_needed = RTE_ALIGN(hlen, RTE_CACHE_LINE_SIZE) +
+			RTE_ALIGN(tx_pkt->pkt_len - hlen, RTE_CACHE_LINE_SIZE);
+	} else {
+		fifo_needed = RTE_ALIGN(tx_pkt->pkt_len, RTE_CACHE_LINE_SIZE);
+	}
+
+	if (unlikely(fifo_needed > txq->fifo_size))
+		return false;
+
+	return true;
+}
+
 static inline uint16_t
 gve_tx_burst_qpl(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 {
@@ -303,6 +331,22 @@ gve_tx_burst_qpl(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 		tx_pkt = *tx_pkts++;
 		ol_flags = tx_pkt->ol_flags;
 
+		tx_offload.l2_len = tx_pkt->l2_len;
+		tx_offload.l3_len = tx_pkt->l3_len;
+		tx_offload.l4_len = tx_pkt->l4_len;
+		tx_offload.tso_segsz = tx_pkt->tso_segsz;
+
+		hlen = ol_flags & RTE_MBUF_F_TX_TCP_SEG ?
+			(uint32_t)(tx_offload.l2_len + tx_offload.l3_len + tx_offload.l4_len) :
+			tx_pkt->pkt_len;
+
+		if (unlikely(!gve_tx_validate_pkt_limits_qpl(txq, tx_pkt, ol_flags, hlen))) {
+			txq->stats.invalid_pkts++;
+			txq->stats.errors++;
+			rte_pktmbuf_free(tx_pkt);
+			continue;
+		}
+
 		if (txq->sw_nb_free < tx_pkt->nb_segs) {
 			gve_tx_clean_swr_qpl(txq);
 			if (txq->sw_nb_free < tx_pkt->nb_segs)
@@ -317,25 +361,12 @@ gve_tx_burst_qpl(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 		if (txq->nb_free < nb_used)
 			goto end_of_tx;
 
-		tx_offload.l2_len = tx_pkt->l2_len;
-		tx_offload.l3_len = tx_pkt->l3_len;
-		tx_offload.l4_len = tx_pkt->l4_len;
-		tx_offload.tso_segsz = tx_pkt->tso_segsz;
-
 		first = tx_pkt;
 		txd = &txr[tx_id];
-		hlen = ol_flags & RTE_MBUF_F_TX_TCP_SEG ?
-			(uint32_t)(tx_offload.l2_len + tx_offload.l3_len + tx_offload.l4_len) :
-			tx_pkt->pkt_len;
 
 		if (ol_flags & RTE_MBUF_F_TX_TCP_SEG) {
 			uint32_t data_len, need;
 
-			if (unlikely(tx_pkt->pkt_len <= hlen)) {
-				rte_pktmbuf_free(tx_pkt);
-				txq->stats.errors++;
-				continue;
-			}
 			data_len = tx_pkt->pkt_len - hlen;
 			need = RTE_ALIGN(hlen, RTE_CACHE_LINE_SIZE) +
 			       RTE_ALIGN(data_len, RTE_CACHE_LINE_SIZE);
-- 
2.56.1.915.g69d5ec7298-goog


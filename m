Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303F4606A327
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4n8K5tF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 79FCE42E4D;
	Fri, 11 Dec 2026 20:30:20 +0100 (CET)
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199])
 by mails.dpdk.org (Postfix) with ESMTPS id C761F42E4A
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:18 +0100 (CET)
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-4c7f887ac6bso2577951b6e.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017417; x=1797622217; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zq1sReSgQQp94vSfjiif2rIEHcvJv0crD5BEWwyEHGk=;
 b=h4n8K5tFNrHcAjftGi3AFIU+5XipQP4JEk/NLX/jSaKsFFZVt1Hpor8cKDxqD4wi6b
 TvgHjmgp3VtsvAsozOpBOjxjcWwK0QJ8yDXPu6BGFkahHVpPFTOlRd/n7SvaXb07RMzt
 U7Cak/iVg1FD6HqpWI+ljAwFr00XDwBK1q3gp1fy1FQFXVgSCzoxfNuuIpM3sw3WEwrK
 v+UTFrW3/Sf3Dv+jCTpTuVjipTnAZ9MjOV2MMomzm+BeS5sqdrSIgxDgpGuC1unNd1Na
 pkKig4ghUnYs86D0jdo6gjxoKKOhZyIA1ba6iDoh03y3+4y1CnUqp6oJW3GKP/jFUBrG
 Lekw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017417; x=1797622217;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zq1sReSgQQp94vSfjiif2rIEHcvJv0crD5BEWwyEHGk=;
 b=Y+6idKiYNzzrrYI+JM59X2MANC9qd91iXiWivg3q+IYQUTuB52O+U6Rrx1KLUPuI+D
 Yez8VmQQzK+xe2SrN27iHB7yCERpfGjoBROEglqAf8ouHxVHmPVu4bC5gHgQBu78G+2P
 EA3Fe7WmL5Apvbd/Z+9fM0GuM3T5xwYDJg+RLVLfAxNQr93de0dqi33eBwN0VA5VQm/4
 5F9yjmxm5/kxTSrtQr1S4ogcsU2z3aZZ+gEtMOq/WRtq6gPK9gRZlVGiSlLom4THybn5
 E2mE5vHMU0Ey3JcqPm4SYmEGednhFREPE1/xYYgl7pLhmE7Mn9hT6zFePBcw7oTUmzOj
 oSrA==
X-Gm-Message-State: APuU4Z98Ot2leTxcexDUskH94W21gj1vSaARA07PPStbpEjYyil9ZDYD
 bkawYcbDMZeq9fpH0tm6nOfS0aobarn3tSB2FXE59mnKbX2ZG2eSDle5a+F6H2ADPygxWcJjZDK
 j76yKjN9vBKN3ww==
X-Received: from ilcjd6.prod.google.com ([2002:a05:6e02:84c6:b0:534:4ea9:ab3b])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id
 5614622812f47-57fc5e791b8mr4033174b6e.6.1797017417345; 
 Fri, 11 Dec 2026 11:30:17 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:56 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-5-joshwash@google.com>
Subject: [PATCH v2 04/12] net/gve: fix integer truncation in GQI QPL Tx path
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Xiaoyun Li <xiaoyun.li@intel.com>,
 Junfeng Guo <junfengg@nvidia.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com, stable@dpdk.org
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
2.56.1.987.g2ec0ab4260-goog


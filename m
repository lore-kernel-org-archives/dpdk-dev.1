Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563B7606A33B
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 16:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND1TIOxS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 84BFA40A80;
	Fri,  4 Dec 2026 17:01:36 +0100 (CET)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 2494E40A6D
 for <dev@dpdk.org>; Fri,  4 Dec 2026 17:01:35 +0100 (CET)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-386c336eab8so2844414eec.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400093; x=1797004893; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=ND1TIOxSXL7x/WzOSYRHl5k+FJd2U+Wds4GSm15u3QQFidZivwWEz+M0i1SQfxliCG
 OAvYHxdSOcJxidoYOVnqRMSOc8O8rqIE4JLZEhfCvGtIzD1pPSKKdO+Wf5fKMYV+bTRR
 CSENIYovzCNz8r6eoL5JRznivgIT4CfSPuUygULB4gd/TCaEsV4/uEKdjamCw7RGSjzV
 HKSD3LtHpp1wmS7H5oPDFQ+P2Jga0EuExtGb77L73yeW/enCigcw6h27Wg0B2LeIJtae
 Rq0+5FU8J01vYqoPSZDJCG7PieG44/lkRwzNccv4qdRP3T70TnYZVfel2+f02+Dq8CCS
 JWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400093; x=1797004893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=hYgFE7b7QJXyWCoJvfz8wS8Zo0gZOQQatJ9cIUgWrXusowH4PdAPIenLJMcAOAeUqL
 B8f1EgVij0ItCfPDCL376vb3e6k2iVSGoPWlQmSS+vAH+4/H8CdhwuG20AMBmXfG8ckD
 9o9NxZuubgHcM2GFa0kBNATRch9lyFlCKpWIAQBRCRjtqdSj4V10zFu7v5sGyj8jJxZ9
 Nr6pghOwoYeZFGohIgTPt3g4T3mVbPQoYHZ9yMIdaE5uBSFgulgrADCVxtLVKxYQq5h1
 fqu8devCMC9oUa1eEoY3/JWUR12SDewxCTiKr7gAvKF3b+m+nFNwz8f/dlcqgDD+g50O
 0BbA==
X-Gm-Message-State: APuU4Z8cUgheMpaK+G66srRiAbrRzmWMZ8or4s38273Os9bMmzakai9Q
 p8tZlX5mexhhsf04h5TCk/wLAzbsb8vjSvF6f/lCgtEA+xg7JjmXsteY7oOgoQ==
X-Gm-Gg: AZFdTZd9DqZXpo7wC0E4fbc8/70H8Kt19DvqKbpifVfbCgaOz814Sym56VwZqreCxfN
 zPH7BqM5nqfJRI2bU4hBmdCPSka3eAjJ/dKd0+09PjY9RTCyQtk3FU9U6XMXN6dMzVTuKuk+zFb
 Cf6EiUlrtUhEuhg3m9yJCjwecYbYdmGKbZsumF7cwnK0j+/a5C1QFk+nMXFwpR/GmntyZ7J42kQ
 xA5eWQHZz/jeHtRbypZ6ACDmZKmvdmz3ZReoFUNWPEgrWF1LFpbZMkTVZM1hqTy585YcumnAIaG
 Y2JGOpMrDtJ0jde75sgv6SJoXco4dvlZJFIfR1oicgEwa07zHMkzUZrGlt5c4T48derIuUzTLXf
 a58XFNcTNz+pxrtTO9rBk3qA4HYTkTUO3F+FgvCIdIpbnT4msU3Hapjr61SpvJF2JCBYDH8/Ex7
 DXWoiJnrRmkS9ZBKt5f+EsnbIcBihxae+XqKbouESdcYmPpWtOupBRJr9J/0FfpB+wMYJzmsfoy
 1HFQpLyMXdlUXDMCZNmjt5M6KoFyj7l0by1o2Ecw4Y3B0OPuKbOrcgbHfenQRfGg9kouB9DxOx9
 aGVf7YOuSLeTpQuJTBnGcPTK/pyNKHNkoE33yHRcdXxJkd2R0BDAYQhi6KZNxi/wg6eD5ZiT22G
 dDuZdwuQ7zCIOao7acvtJVjUxdQ6A+kvrZs9+ILYeeK9D3xrweMZf
X-Received: by 2002:a05:701a:cc8f:10b0:1b5:337a:6456 with SMTP id
 a92af1059eb24-1b5ced4f268mr4370623c88.5.1796400092997; 
 Fri, 04 Dec 2026 08:01:32 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642de41sm7687604c88.3.2026.12.04.08.01.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 08:01:32 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v10 1/8] net/af_packet: fix frame status memory ordering
Date: Fri,  4 Dec 2026 08:01:21 -0800
Message-ID: <20261204160128.17277-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
References: <20261203164211.48531-1-scott.k.mitch1@gmail.com>
 <20261204160128.17277-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tp_status hands each ring frame between the kernel and the driver, but
it was read and written with plain accesses. On weakly ordered CPUs, RX
could read frame data older than the status it just saw, and TX could
publish SEND_REQUEST before the frame contents were visible to the
kernel.

Load tp_status with acquire and store it with release, as libpcap does
for the same ring.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index fbaea57615..9b997478c6 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -9,6 +9,7 @@
 #include <rte_common.h>
 #include <rte_string_fns.h>
 #include <rte_mbuf.h>
+#include <rte_stdatomic.h>
 #include <ethdev_driver.h>
 #include <ethdev_vdev.h>
 #include <rte_malloc.h>
@@ -174,6 +175,21 @@ eth_af_packet_rx_scatter(struct rte_mempool *mb_pool, struct rte_mbuf *mbuf,
 	return 0;
 }
 
+/* tp_status hands a frame between the kernel and us; order frame accesses */
+static inline uint32_t
+tpacket_read_status(struct tpacket2_hdr *ppd)
+{
+	return rte_atomic_load_explicit((uint32_t __rte_atomic *)&ppd->tp_status,
+			rte_memory_order_acquire);
+}
+
+static inline void
+tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
+{
+	rte_atomic_store_explicit((uint32_t __rte_atomic *)&ppd->tp_status, status,
+			rte_memory_order_release);
+}
+
 static uint16_t
 eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
@@ -187,6 +203,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	unsigned long num_rx_bytes = 0;
 	unsigned int framecount, framenum;
 	uint32_t pkt_len;
+	uint32_t tp_status;
 
 	if (unlikely(nb_pkts == 0))
 		return 0;
@@ -200,7 +217,8 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	for (i = 0; i < nb_pkts; i++) {
 		/* point at the next incoming frame */
 		ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
-		if ((ppd->tp_status & TP_STATUS_USER) == 0)
+		tp_status = tpacket_read_status(ppd);
+		if ((tp_status & TP_STATUS_USER) == 0)
 			break;
 
 		/* skip outgoing frames if ignore_outgoing is set */
@@ -243,7 +261,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		rte_pktmbuf_pkt_len(mbuf) = pkt_len;
 
 		/* check for vlan info */
-		if (ppd->tp_status & TP_STATUS_VLAN_VALID) {
+		if (tp_status & TP_STATUS_VLAN_VALID) {
 			uint16_t tpid;
 
 			mbuf->vlan_tci = ppd->tp_vlan_tci;
@@ -252,7 +270,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			if (pkt_q->vlan_strip) {
 				mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN_STRIPPED;
 			} else {
-				tpid = (ppd->tp_status & TP_STATUS_VLAN_TPID_VALID) ?
+				tpid = (tp_status & TP_STATUS_VLAN_TPID_VALID) ?
 					ppd->tp_vlan_tpid : RTE_ETHER_TYPE_VLAN;
 				if (rte_vlan_insert_tpid(&mbuf, tpid) != 0) {
 					PMD_LOG(ERR, "Failed to reinsert VLAN tag");
@@ -280,7 +298,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 release_frame:
 		/* release incoming frame and advance ring buffer */
-		ppd->tp_status = TP_STATUS_KERNEL;
+		tpacket_write_status(ppd, TP_STATUS_KERNEL);
 		if (++framenum >= framecount)
 			framenum = 0;
 	}
@@ -355,7 +373,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		}
 
 		/* point at the next incoming frame */
-		if (!tx_ring_status_available(ppd->tp_status)) {
+		if (!tx_ring_status_available(tpacket_read_status(ppd))) {
 			if (poll(&pfd, 1, -1) < 0)
 				break;
 
@@ -378,7 +396,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		 *
 		 * This results in poll() returning POLLOUT.
 		 */
-		if (!tx_ring_status_available(ppd->tp_status))
+		if (!tx_ring_status_available(tpacket_read_status(ppd)))
 			break;
 
 		/* copy the tx frame data */
@@ -397,7 +415,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		ppd->tp_snaplen = mbuf->pkt_len;
 
 		/* release incoming frame and advance ring buffer */
-		ppd->tp_status = TP_STATUS_SEND_REQUEST;
+		tpacket_write_status(ppd, TP_STATUS_SEND_REQUEST);
 		if (++framenum >= framecount)
 			framenum = 0;
 		ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
-- 
2.54.0 (Apple Git-157)


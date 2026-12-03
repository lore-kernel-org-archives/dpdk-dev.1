Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFC0606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXUSyAhY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EBF6440691;
	Thu,  3 Dec 2026 17:43:34 +0100 (CET)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 7FA8B40658
 for <dev@dpdk.org>; Thu,  3 Dec 2026 17:43:32 +0100 (CET)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso12382579eec.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 08:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796316211; x=1796921011; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=IXUSyAhYOZWwecwkreIa8YyU3tNSLOhJC+Y/P+mFG9zl3/Jzr9P0Og6TrqudDsleG3
 fvu5Zo1cd5Y1W47JcuhAqSB62wJXpyWca7hoNjUT9lgXmcNIzfYw9MX8EZil1z54h5ou
 sokMtQ6rRakqdtJ/YCZj6MFunAGkuqw2gJ/siju72M7aieajZfkyxwNx1TWwF+bl0aPI
 fE1YMUjXo0gBqcl2Yi6IW1VVlYAS4QhfC6mtZEKFTRDZ3LKqm/cNnsIvDTcB2d3liyO+
 OOUOWcQ2yZE8n8vQ7q+KotaXEX0qNvtjZN4LazTogX042ctM4feCznLiA5uK9/tc+QfB
 4QtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796316211; x=1796921011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=nLlMcjCCStuRNunJAiLEhZI306hkv7YelAAfqQFMt+7OEW7d5Ohrw8f5W9LbyXdLf4
 +lLF8mQxJXzxvoKi8lWt6SK1NgseM+Jjpw3z08PzApCBwFy8pNiRN/sxeIGIiqHELWv/
 0pgv8rkCAd5AvML1QcoiUwn8w2xehYfIG/nzV8dnqe4ow06IcoFQGkMPT/7bx3TI0pUw
 HcRt9smlVVNMP9F3vd59hPoYQRToEY6JEpACchF0HdeYMoG5P6iCfTXtem2riSKY+aux
 qpqIy+Iit0Covo5l+lSWToHFGAwQPakp8SLDZDr4F2F5XlcZfzQ4LBnC6qO+MhuGlUBX
 72rw==
X-Gm-Message-State: APuU4Z89kgXKylAJjuyC2I2esOvg/sqL2gD21oBuG0HWf7hkn8TIGfNQ
 tssZSkfEyCMXjmQ21GnPc79Zi+YihhDy4z75VtavXWKlnXQTl0nzyftUm2YFnA==
X-Gm-Gg: AZFdTZcBMUBIZepzV/O3o3chvUvhNEyg5k0kq4uGgf9F7ww3ITI2RJEndJBQY/ADb7f
 XUKftaDMZMdl3ozRTWuxGbspJG5iUoJZ4h676YcGbFw4ltpxfzip66aA41YIgRfLOMy1vPMvB1E
 GvD3F0WCiW0apYFhfGtl11Ux6shcIcKtBKgWsuY8bKlDN8qRawUj7fYK3YwvSfT+eTjbZI6q+Za
 jTOKbPUtBsMa4Can9CvLojENrKegYYdSUKJOpOcZEldpS71i4qTkGTJ7b8vyw7H4JwEqUY6sKfT
 X8tkMy38PihijZouNACgk9zi6Cw1F2t4zI5ZHB3MeytFEhkvycXiMFB1g2lg0VYgXWhjFF2IK5c
 EDbNLHKcog3mcg3nqgVJz4tK/0ynrkflIeIS2eSQin4dZ6P5dUUAKbfBYJ+BPpdrAfgscWDiTMg
 2CeTR81kxfu/Ki70zNOXk3tWTh13Xl/KTkq3K1r/7jV+/dU5GsoHaZz9jfUfR5op3ai0QtcAeB0
 68JCOwPEBAKTb/y8V/KsuzKzq9kva8l+Up36t+IroP46o1OgdYtUrHzF1cKa3ZF/EzuZ5o4Jkaq
 p4CxRJRCfWPOWWId+uAxxxX8vicoUhdjEJ5aDOzO/KL1u30v8FswT/of57ZbI2Nmr8Zj6vUfmYQ
 U8b8XqSVNxXMvioUhmi6i9vACIxlaIM39WLDcptM9zldWW4gIm1yS3olsuH8=
X-Received: by 2002:a05:693c:62cc:b0:387:4409:ad1 with SMTP id
 5a478bee46e88-38744090ee0mr2158623eec.32.1796316210840; 
 Thu, 03 Dec 2026 08:43:30 -0800 (PST)
Received: from mr55p01nt-relayp03.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c0c1dsm146280665eec.21.2026.12.03.08.43.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 08:43:30 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v9 1/8] net/af_packet: fix frame status memory ordering
Date: Thu,  3 Dec 2026 08:42:04 -0800
Message-ID: <20261203164211.48531-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164211.48531-1-scott.k.mitch1@gmail.com>
References: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261203164211.48531-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


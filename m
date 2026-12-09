Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC27606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2nsAoS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7472E40687;
	Wed,  9 Dec 2026 07:33:05 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 4ACD14021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:03 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso5339125ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797982; x=1797402782; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=ig2nsAoSDnf+XQaUT92HOKkdneAuue3NVn3avlirEz8zEpLhi3PnMgNsU6z7S9aEQc
 PFDIXLcs2+twWdX4C3xWMfVnQZzgCASNNscfiiJYcwruQfocogARhNsOYPjg3uOdJ5Og
 nVT2afbvK4sUqX01LwXRT8fXqVmR7ucbtJgfwr5MlIJf7bXbfIYtg2Zl80GdF7nOf1aW
 xckB4NegxaA7zFzQXV1HyjGizNe5xeKnhhjIUSwCg1ty/jAf+ctZ40N9/Wg5qXHmGEkt
 N503pn8j1N+IWF/GhLyzexwY4h76B2oC4M9SAg0S/G5IuglJteHYrL4MCXj+OjRYBkGD
 MSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797982; x=1797402782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=q/n2OCzKqB2fQVluQK0M+H1uECkoLg50L7lplZdZJ8FmTR0gpB0Gk2Ccee5Pm8to/t
 lbMZJIHx+zHpHjS2QmamwsZ9/+/zJz8YPzzrEj626EUsp2ITOdVUsMOYXMwIbhSMN+5d
 GlYIG2qewP7RWznVL3Atq3nFRNcgQU/2rHh0S/t54IIczJyIxfdQGAHSem6Po5DZJRAp
 +Zc/RYKGvib0/jjTUYgmQOjMMatZRcih2V/e5ATwG3Z1FP9hi2S9tpBPiuAfW24ENd9z
 zm79rMwRq1aTMd9wrS+3ODGi4vql8WziBoIi47kb8EFda0ieNoCZnqeCe3qvLRiEipjR
 nlFA==
X-Gm-Message-State: AB4q+uFJ6pM5g7RDvsw9EFWzrkgKP3TB9vIINGfcbGd4RrkImIvWw513
 RXPKKa29UraWir7Zy2aZfQbzjni6xIPm+9RRGiQMlpi5WGZztrDBt9aYo4+RkQ==
X-Gm-Gg: AZFdTZdDSskd2RSzQ+vxzB2UHHQQWGi4H1NNM1G3thpBP8+pRPDDNMbIeUo8fGt3OAg
 1W+BJvLP4DRZLCHizxzWlUZimZVQ4WBTdKZKK/3FiCo8SHWa9/PSmi0rySXSBsPcmjEl0YcVExJ
 uxVCbAjC6q3CVebJvAAqYPer+DGhkw1MI4fSQQRg8K8QMacX9mXHAsXh+Mg1JN8QC/s3L2StMhH
 kLIDc2/LIXlzKi7i8l9wYcgSQOAcgkE76A/Eq4bZNcMe4HCjB2reBorKNz1nyO5tax9z5a6gKEz
 FC/HXFDizEsjLPi1lD8Z3O1pVFmx/KCQMsHA2lFxPxk5A9SE4eUAhHi91ybvBar1holcsQzZuJu
 zHhfU9l5J0xNCMZWxEO2JSq9qYQ/4cANAzCoCsl6M5iRncDNS4PTdIB5PVPGWPHGZyYtbpaXSBc
 38sGgs5G/3adgzR/6yvoNlrjrC/v+Y8JMxempMEiahun21E1ScLqisiaAuruwQ9U17px58IdBWN
 M83cPQDt1F4qExzQhntkLjJp1latiJ51ZVaPvu9f8165IplpbNMWMSOlIAGCWGPJQDqXC+zHkYR
 hNJvhCJEZNn8flkCDhptYW4XQk3ZMNVoVXoaG9iOW27kiZ39qjCKmdTqCYgcQBJy2HS061OvySx
 IY6scyUxaY4k2Vv4o8+3KQNzGa0Qrymohnho5ZsalthHRCqWzt7ZRjbgV21BC
X-Received: by 2002:a17:903:41cb:b0:2ef:ddd6:716a with SMTP id
 d9443c01a7336-2f42c5487dcmr20672535ad.50.1796797981768; 
 Tue, 08 Dec 2026 22:33:01 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:01 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v12 1/7] net/af_packet: fix frame status memory ordering
Date: Tue,  8 Dec 2026 22:32:52 -0800
Message-ID: <20261209063258.56468-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209063258.56468-1-scott.k.mitch1@gmail.com>
References: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261209063258.56468-1-scott.k.mitch1@gmail.com>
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


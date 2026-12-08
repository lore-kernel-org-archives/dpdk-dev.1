Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D6F606A688
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dpr6B5ky
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ED6EC410E4;
	Tue,  8 Dec 2026 09:25:12 +0100 (CET)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 8C9F5410CF
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:11 +0100 (CET)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38431138772so6031482eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718310; x=1797323110; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=Dpr6B5kytpQc+tm7SSDOxZl1le2Sy89uwlzZAO6I/okMxeWsHkHwnTMN38Xg2Cjv+C
 1aCAp15N8wf7J+bzoJZtnzvZpqXl2bHuUd3GBddrD1YoK+cDoR0h8301Uqras0w6fDtP
 CB5nGfuCrBg1gJnjh//mKVaFl64csipoR/P0o5DtDgZ6/haCGHdg2yYeyFbqbMAa7jqj
 qiAASX39kt2Ue3RYs1gEXdGQjY1W6f3mS9gpKhW8zg0EukP81jWb4zyVllRdou6Ebkj6
 BRfrby0FtKBwZib71t+Kb+XfWkkG0pOr07zid+WWKB00kvARjcRHVymGLNhO/fjwWoO3
 kIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718310; x=1797323110;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xaXraXssCAL9++xgz697FXfyrQgosWRiXYVRCN4R/WA=;
 b=hEWR3vthKMNsrWWma1Z5UmXpLa76fY7P9Jnc/Ce1xuRElZXrtc+P+Hudsl1pr2h+ZV
 CZB0WuoTrOA7veWlgEkC9JWS8a6nldV96Cew4usoqxa1XAsfNikwrPctHzcnxpYrdcH8
 xdDOv6CYaO3a+dKO7aeR9/S1DAcKVj3IguTHuexN0luHHIQi3WT2kETSJPcfbXG5orkT
 u3CyXfaiIYnS1C+AbdEWv6Qi19KAwcuWK+vmqA2XauE7JQ26a1ULME8kgGy93tfVAPXH
 KHf3TL0VjnOXbkiVFB4rP3aLQ7W1bZZ80DBcqghRAowxmQjMT+urmSI4epZ9dXyUkUDy
 EQtw==
X-Gm-Message-State: AB4q+uG7p3sbnvoq+GNsqH7ytuALX1qX0RcqxPjvPHswGqy1aqjSckL5
 VWNeAV/ioU0zZIMYQ59bytJdEYmk7+9X3iewykhS0zH+hxWDutvi4gyh2hiNow==
X-Gm-Gg: AZFdTZcmnv9PscvEgNDmyZPyHs9nioOouGVtYUp6Lk9ij7L1N10nzdB3DuVsQ5zpRQz
 S5h3zE8xBC0ziNvRgyY7QsaLKIOs8z4lWla4kXg8sVNE7GoaONU+2uUKl27x24Z/UULIqzAvieM
 93WeM/t+N5RImBeXy+MVBDZBx5HSjvZ7EGDGThVVUa4u14+V0zweTSGOuH9iOGmWnxvt8hd/9Ci
 Op9CT1kok0I4Mo7svDkU9J1Ua3OMIc9EIJ7FMzICKSfkgjGrJZJeEf+zI/B/06DVCdyLQntMu0g
 wbQ2GNsmGejkPTyRWvXlq0ogPoLiAOtx+yXFXluMfWLA7hgdlU6z4T/jQiuzbPfBiWcuw+1GlaE
 +3F1kgMnUJz9mfprQAGudlU3FmlBTHnerc+ZJNK5YhY+DO/j2aUIxn28DDsRitNNGkln5oYDEzG
 Dj9pB4Ef7M3htwEcadK5QTP4Hy7Jd1Itoqo7JEgu8ydYz2wFyjuF+oDY4IZkouXHjiensKjeR4a
 9LnjDelvEjwidmrzmebAvurK5I4iwKcFGvp8UGVusJX+U2hi57Pl+rzZFSjR1ipDv5vMKP8UAsF
 2FujH+d0XVjx4NpaVykckvcDs1pl7Gqv3LJMkle4ca1fHI8zQP+RB6ZTm7AstQhv0CdyCjWCGhe
 UMLSiHsj6wDgsvdfv11R7Pp1vM0XhpCM=
X-Received: by 2002:a05:7301:d804:b0:387:312c:1d5f with SMTP id
 5a478bee46e88-387521b150bmr13922466eec.21.1796718309639; 
 Tue, 08 Dec 2026 00:25:09 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:09 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v11 1/8] net/af_packet: fix frame status memory ordering
Date: Tue,  8 Dec 2026 00:24:52 -0800
Message-ID: <20261208082459.27417-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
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


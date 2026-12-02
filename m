Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3E2606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7byx6/h
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CD03140655;
	Wed,  2 Dec 2026 18:19:25 +0100 (CET)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mails.dpdk.org (Postfix) with ESMTPS id B8FA6402E1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:24 +0100 (CET)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-14394530ec6so9200822c88.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231963; x=1796836763; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KGnTWgeiaWhN9rIUlFpbp7vUcJHGwp+wSU4P+b7XZ2I=;
 b=F7byx6/hicm/ktkg4XqaW+4CW0YjrkJQglIXoFKFxD9JFUZdBLRuDtuMaV/JTccnmQ
 Cjrl0dkCfEIBL98FkCyx4wsVCJAX2PYHT7gGE9i90YZwJT1HJGb4JW41P8Jkl9NjIfK4
 hNReUqhGIDN6qNo5OnLuTuGtJLC7GWCqODtMwJnGaC80dyj8PprDVAxVBW8N4O/gKemH
 Qfbv1QidWiP16v9gF85vn2aS0JdhL7NIfuUIPR6Ux8ZT3YT+v7K1d+1ZjmuszWf1dvDd
 +A8N1sSV/Qotlim5JxEj/TNu9LKp2+EfzExQNlVJf8ciCZTjFIqIBT69A+B0ABxqOG87
 m7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231963; x=1796836763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KGnTWgeiaWhN9rIUlFpbp7vUcJHGwp+wSU4P+b7XZ2I=;
 b=OBOK6gLGNrwMDJ8SSVtXyhs4lEqZKfhfLDvgK8ZQMZEoJ3TdWriQnuTwmAVbiaXiBO
 2entTzGhefAOi9fJdvP1SiaEb8bniroYmFSQ8HhGdeyiMTM5wFUpm+4Miu6mk/BuSOgv
 mgbWCfblKa44GDFeqVHnLIHJAUF4m/Y9qsmpdH4uR7wf+DnZapqCV6Y1GLGxAgQvX/Bs
 tmsdu0wO37OEXCcnaWu9aMmg/1tuOZDOrj/xR8usxCaWlFkM981D7QnsQy2J5xI8ERMc
 km36RpHz3b1YvUKUU8y+WNya92lerHFWCUZ5nO0ZlVo/o3Q8HlBmeVzXN43XgaDmxtq8
 On/w==
X-Gm-Message-State: APuU4Z/m2oEuouvHLPrUgoU3n0WwMiLfVGnhTzgI1p0460bnSjSH/ZSu
 FaHmUk6WTY49mw6XIsBRFzmtOpPGBGdKT/4qSCfEkCS1gkoEd0pd5vvAUnFPyg==
X-Gm-Gg: AZFdTZeyYh6xc5tHgB03/Ak86wKDzroJW6FPrWXiOk0G5MHbyfqJLxWVvYUnIRwknQg
 2ll0xX43LN2BSSIW5BNcJMsbvEoBMuH4h4AzP8DP+nRcOkpKIIREokKp0NlOvEdBzjxQP5/PRtH
 7R5I53g7+cFXWu3WgJZ2kK63yQo7YcTnkrntL4JXiSkIaGfz5EOJXMR/NcU+xdXSejz8W9qUPH4
 KsI7LqbotneZtDCLZ01qWXKrIVAI+8KhPW89ADMD7y8aXfbJVaKLf2/RkRvay9XMK91MKoVNTqW
 /AjxQQsOjblQqaNwBkWgIRmGOErQDYRhHHCxRD69fVFXq4SxvyIt6jE/5i36sxsR3xnXT3iQHMR
 c0cQ2fu/F0wxBRg00TUF/GMP+9IvV7OaX9Q7RvYLZCEoVLZ4qT700yAEhTmCOZIs53sKssZAZag
 5SnmxuQadIPeoyrkSQ5TZ/2DEBcPUP0IcHmmeQmclbWoHnS/tymCUL7ZxNs2lWQM9l9CFDmqDc5
 qoKnK+0OShwB/tLiAEvefZxqTKiPnDanIw80CqGcU7V2CymyW8csmEQrDYG6Y0ax747O2+m74F2
 IF8iSPbhEfTEbtgFvCLndxlfBdHt/uMgZ2vTeDSQz2CQX4HG96XKW2UXWrppz7zv95F1fyb0Rg=
 =
X-Received: by 2002:a05:7022:3f07:b0:138:30b1:4c00 with SMTP id
 a92af1059eb24-1b5567b5685mr45788874c88.3.1796231962818; 
 Wed, 02 Dec 2026 09:19:22 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:22 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v8 1/8] net/af_packet: fix frame status memory ordering
Date: Wed,  2 Dec 2026 09:17:57 -0800
Message-ID: <20261202171804.50287-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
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
index fbaea57615..4a8afe08c7 100644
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
+	return rte_atomic_load_explicit((RTE_ATOMIC(uint32_t) *)&ppd->tp_status,
+			rte_memory_order_acquire);
+}
+
+static inline void
+tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
+{
+	rte_atomic_store_explicit((RTE_ATOMIC(uint32_t) *)&ppd->tp_status, status,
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4F7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnbU64gI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0145A42686;
	Tue,  8 Dec 2026 09:25:39 +0100 (CET)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by mails.dpdk.org (Postfix) with ESMTPS id EB4B840EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:37 +0100 (CET)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-385c497bf94so4296335eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718336; x=1797323136; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PvCRaGMKPoMSlhAYzaJH+EpO+jbRM/UfeEux7hPQA7s=;
 b=bnbU64gID/tAd3ak9x5sbK/kXV1DER2uxZe7uO0iVQKCMVGi/kDWfhgWqDwl/SUZqP
 mLZkwqfuqwcJtPMHgd4b5eu2wm0Z9+gMLwjb2fY4raAYYzfjVxVz/URVDQ1d1YhLzdGt
 a9UzaywXvY+i0fpjB6OFd23d5q2tY9syNM+9wlG0TLA/nYqGE/s1i391KybXJZjVcmMh
 lQ6Psz6M4+qCRN4ZMtYkP0TKqJHwIC+zCHYZr5SzL/9kPTw8gacnMc3erC1CWpVq7r50
 fOb6e5Wgc8nalENq9M2MetaKo6Dbab0N9VAn4kgivNSlDAfNLcTOXQu3UKFKrzqpwyvg
 9oSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718336; x=1797323136;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PvCRaGMKPoMSlhAYzaJH+EpO+jbRM/UfeEux7hPQA7s=;
 b=zExsvwA0n0eC5UtmnTGf2F7X6MuMq/x/ncecq2OTTVABbYTDcNFXkp1pnxjMuS2fh8
 KX6eab02Xgs4g4pl9Zfzj0ARGTlDyggsMOXP1x460OkkQHT79bimIkQ7d63PHdryp8q/
 2G/IGUDZ1X1kgHeQ3MwzjmyzC6qCAoHxh49ReuNg4lVlAngw4XGDpysM7UOKY9xLvbEW
 FfDdS5g3Ae+5+BS/HuQcRQew4XeZisCqIQyMZBOkH+L6tvUoPuQ8DSA6pRO7Smtz1xZ7
 X/YEVrBY629RCfPZ43P8hdL9E1AH1ITKi9H86SGhYkl4+ssSHsp53o8/QQ8mSOzdzaSn
 UK3w==
X-Gm-Message-State: AB4q+uG4a321LRKsgnuvR6Dm+gsfBQr374fpgVoAt4ILgegZE22Xc1Xi
 cVJY9k6o4O+bN6UzYhx/oV+407drDti1aiaXJxutIbHoMq0IeSD75uCcK5wAGA==
X-Gm-Gg: AZFdTZePOu3faCwFy1Q7X6EbOWePY5tRKb6NvvonpaAiLTHxeT4HZnVkdbMsr4sqEoY
 KQlvvE6K0O6L5bbD9yUkda+JXeZHhzq6HRGiWY48/0VSnt/+Jmu00THuiVq04u5UbqhXTMiDadA
 Zdd2ZSXAhnkdcljrhA0K4b6Q4vrSiST91JuBuHWkDWzThiII/faEYttpKKlCgvAELhMfx0R4iSw
 PHxNyjMLhAIj23wnBIkKZxCHaqoGA9KtcgvOX9Bg2BpBApmNhAp8tkIx+aLyVHgYare2knk6U7B
 IxT0zSytdgs3tgM0etsp7uSzn1y9zqzLR62xC8DThXVMs8pRffYDL9FM8EKiut9Uk4NM5YvPGoF
 FYNWxPhiDsTmlAu7sSNBVboaPlgSFwMbRcd1ASY7/3b+zTfbA5TLPrsKb7Ciqz0yRGktsYiLGiA
 WChzWLHyiG8s9C4obLf4YswVQao5kCQ5fXh9RrqPKhM8EA4WlE4j49jgnnwC9HsSqinRh8acv1v
 TI9zKVMvIw+bsQhqTRCK6ptobyokhHVxAUVJiVo8XSXIBRvx7T5Kcs6fboWdLvp4zTrDAIX9IlH
 WtHuuzQ/viOgiqdYAyJRaACaiCfBahHXRaB1ryKC/3fM7845xOqVGBcEqIdSnSEDyH58mTILmUR
 9yrmzCBZ1b2uBY+T2k7AIqknKaXzCbEM=
X-Received: by 2002:a05:7301:4307:b0:386:c850:1f25 with SMTP id
 5a478bee46e88-387521ae7aamr13890050eec.21.1796718336070; 
 Tue, 08 Dec 2026 00:25:36 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:35 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v11 6/8] net/af_packet: do not block in Tx when the ring is
 full
Date: Tue,  8 Dec 2026 00:24:57 -0800
Message-ID: <20261208082459.27417-7-scott.k.mitch1@gmail.com>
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

When the TX ring was full, tx_burst called poll() with no timeout and
could block the lcore indefinitely. Return the number of packets queued
instead, as other ethdev drivers do, and let the caller retry the rest.

The kick on every non-empty burst keeps the kernel processing frames
left in SEND_REQUEST, so a full ring drains on later bursts once the
kernel can send again.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 32 +----------------------
 1 file changed, 1 insertion(+), 31 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 3235588b74..00a71f59dd 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -31,7 +31,6 @@
 #include <string.h>
 #include <sys/mman.h>
 #include <unistd.h>
-#include <poll.h>
 
 /* Added in Linux 4.20. Older kernels reject it with ENOPROTOOPT. */
 #ifndef PACKET_IGNORE_OUTGOING
@@ -349,7 +348,6 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	struct rte_mbuf *mbuf;
 	uint8_t *pbuf;
 	unsigned int framecount, framenum;
-	struct pollfd pfd;
 	struct pkt_tx_queue *pkt_q = queue;
 	uint16_t num_tx = 0;
 	unsigned long num_tx_bytes = 0;
@@ -358,11 +356,6 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	if (unlikely(nb_pkts == 0))
 		return 0;
 
-	memset(&pfd, 0, sizeof(pfd));
-	pfd.fd = pkt_q->sockfd;
-	pfd.events = POLLOUT;
-	pfd.revents = 0;
-
 	framecount = pkt_q->framecount;
 	framenum = pkt_q->framenum;
 	ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
@@ -383,30 +376,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			continue;
 		}
 
-		/* point at the next incoming frame */
-		if (!tx_ring_status_available(tpacket_read_status(ppd))) {
-			if (poll(&pfd, 1, -1) < 0)
-				break;
-
-			/* poll() can return POLLERR if the interface is down */
-			if (pfd.revents & POLLERR)
-				break;
-		}
-
-		/*
-		 * poll() will almost always return POLLOUT, even if there
-		 * are no extra buffers available
-		 *
-		 * This happens, because packet_poll() calls datagram_poll()
-		 * which checks the space left in the socket buffer and,
-		 * in the case of packet_mmap, the default socket buffer length
-		 * doesn't match the requested size for the tx_ring.
-		 * As such, there is almost always space left in socket buffer,
-		 * which doesn't seem to be correlated to the requested size
-		 * for the tx_ring in packet_mmap.
-		 *
-		 * This results in poll() returning POLLOUT.
-		 */
+		/* ring full: return short, the caller retries the rest */
 		if (!tx_ring_status_available(tpacket_read_status(ppd)))
 			break;
 
-- 
2.54.0 (Apple Git-157)


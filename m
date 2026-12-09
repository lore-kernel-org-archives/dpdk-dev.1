Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9F6606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+U7Ld6Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 435B7427A5;
	Wed,  9 Dec 2026 07:33:11 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 0C20242686
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:09 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f02f04a426so5774945ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797987; x=1797402787; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wojvtwzo9dTbxBGjiNqi/ZY+6j5MgEyFFTysMjgw9fI=;
 b=o+U7Ld6QI3OWHnPfreTOl3beJtb8LYtdBCAim8Apz0TOXRRI60NSckBFWb5o4eNjEz
 qtGV3rwHiLiVRnbiKTEVAuCoGv2e957t8hw4k43uhr8LToBeVXjv9a8gW4uVJDjnzovb
 w+mIAww4FDiWpBwpix3mJopF8zljpLIPbQh2zIrWbFvLfUawdMLuQ0b5hqCkAQ+gbQkl
 iLKs3bRS/JwVhhnuN3nbIC4SJpJiiCbTiH9B+eOaqRUminWuZDcnsrV+dH+IA83aCgUI
 qsWXDOHPdjZHJrPIa0CYQpj1V0xa0g6AZ3opKp9iLp4dSWGy7/BY2mC/QkytGKBI8kIa
 R+/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797987; x=1797402787;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wojvtwzo9dTbxBGjiNqi/ZY+6j5MgEyFFTysMjgw9fI=;
 b=byKyLfX9qozovdyJXU5j4+XNcuMLPXEWsLPk/C5vXWGNf+fDugupSWXA1wSE6pZqTp
 0d06GrfacK9TVTnAGnQ1GeJ3JHnAkFxUW74voX4jxeXfIB01TXWQRKesK6/QRf+nuWq8
 DXncQNFpNsLJddkXCm9qoz25UIIBaARXCRtKtQC8PLQP5DZeeuGGNTpYeOEkxGiQuro9
 UhLztySiU6vhu6mXC54S3q0IhVHssciP5H//l4DwwTjTMif4NyanJMQzYHmJonwjf+YX
 MNhvVxRZcaxVl637T4cfaqksK7Vtro20Xa9EEbGvfAy6PVyBbn2EecHAq3hxwG3/qYlB
 OQrw==
X-Gm-Message-State: AB4q+uF114OMkUfIp14xvH8sZfOtVKxQZdd9F6S4WI3VXYfe54IxBJFW
 FQBrM9L7tS9VODy0bz50xKzuDDiPx3U8cx6397lHxNrcD1bhXkZLBmsNsohsOw==
X-Gm-Gg: AZFdTZdB/1qCpVmffTjHqJQmIb15j73y0Vbl6v7NdOPcrIqz/VJ06fVs0gMot4uVPrk
 J6lpGNCO7iSUGg+ZHPytCR5QA+/DpI5rR7NBMC4PJ9YD/iScgP82dowj4uwzb3XwhqQ1WoHAzAC
 0aF2nCFv5/BXdEM9JkTL6IhMx1mlMhcVFtHXoK1ekGb/H4yTFdNXmKyot+Vuj3L25o+FrzzlpUh
 36K+8+X0LZVC//Q+y9clj35dkQMGonbxevKxGl0kqmB2pOKO0/ioUGdIEh2ltlqNh06WwbPmcZs
 tSbmRMNbz0QQAOx5300pCBhV1/5WoJ1XyygtEnF/HVRrRmIGr7qfu6f2IVSRuinW/PuOk3YEZTJ
 gF9nlWvbWEBgYR7x1BHQggz8ZVlm7MZLksL8NV+ZS8oXfS3cQW2Bzwi1kYc5+f0/NDO2ESu9Go/
 cyrQZGADlBBYrA6K3ND+RxfsRniVUTdxYdOebuBemR72Owh0MdlaPmD1LlTIE9qYYEBczL8PcxK
 Xn6eo3Si+4SQwhuODnejG9kKMWFOC64kQ9VDNTUWfh+1e7POr24k4xCKnxLl7hoTepljXlRBAte
 cWIdV+PfG/E5J24nYsl20Jdw10IsF6AJ9oBxlcmKlCZs4HqCJTylteNRaXpLh/PSS1X1KhHzVtN
 4F8YeDMq3QGGXz2ugqaip+nJylcteY+HU8rnEhay//84KTHF3RxxWxdkTH/bm
X-Received: by 2002:a17:903:3c63:b0:2f1:9351:eefd with SMTP id
 d9443c01a7336-2f42c54f847mr20408505ad.32.1796797987485; 
 Tue, 08 Dec 2026 22:33:07 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:06 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v12 6/7] net/af_packet: do not block in Tx when the ring is
 full
Date: Tue,  8 Dec 2026 22:32:57 -0800
Message-ID: <20261209063258.56468-7-scott.k.mitch1@gmail.com>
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
index ee720410d7..202ad73f66 100644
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


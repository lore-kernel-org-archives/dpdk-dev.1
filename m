Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8231E606A685
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 16:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIfZQQ6w
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8BCA040BA5;
	Fri,  4 Dec 2026 17:01:39 +0100 (CET)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mails.dpdk.org (Postfix) with ESMTPS id D913E40B8C
 for <dev@dpdk.org>; Fri,  4 Dec 2026 17:01:36 +0100 (CET)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-18818daa3e7so1304318c88.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400095; x=1797004895; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C7n5kc8n1DiGIvWrCfBBsNOcUHrLhqXCUJu+XNToV64=;
 b=XIfZQQ6w4recP4gezg4czuQ3Xdw0MgtSz+wGBnJnqyqeB3ESTNUidEKB4JCdvuSkVy
 6HxRSFwx9Y2H/keZ9ounFvknbcyVr/MT2piZDKaijDZk3tgbEuC4wVA2QA104/ZlzrVA
 WM+qT/BzYar2D0JRVnSGszNOpUq/NJTxog9aLjC22l8Si++vloXpE8rUKvz8nh8ZsNhB
 euSmdJe5KA9bKr/7WqVcipmzecA9sixpfKb8x+6NX7s9ZwuZK3dkHqzkdnwmx0weq2cr
 WpRF7Pwizy7cwvTIC/mFGEPzrthCwS0V9zxgFQrG/6PfXhT8ZwkSnPs5OiV+MVVNAIDs
 jqhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400095; x=1797004895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C7n5kc8n1DiGIvWrCfBBsNOcUHrLhqXCUJu+XNToV64=;
 b=MMJJ/pglbJkFMwhAinlukjnQWpcOrmz6hbFfXAuMX5GpHyu5zXO54zrE8D9reYO5J6
 RJnIUaQguQgPcSpimKG48Z1Nx5zAFbppJ6Ao2Vz12UcXvuRPi3AAku+X+7Q2jZSpuINS
 RYwPBKnnB6nL42kekNQNcyet1UfuMP5H5l57WdWiQgBvdtVTkIyK8iDKdq16YqgxiB7i
 +ObMTPTQS8fS98hSRBJkzjx8KRgKHYMvcePQU5HUtlgfekd2yuEavDiJOJjLLVEwDToY
 BTbJKf1NSTS5Z7phfdZbattQ1f3/Bb8ikqOwxA8AU2a+kb8nxq/aUWWsQv7fEoYZecIK
 02Dg==
X-Gm-Message-State: APuU4Z9cNiaBAhPFgEVa4SZkFY24CF2GD40KpDkhPytQGbE5ypMmuXll
 XKKtPSDjdJfiDPhh0PkpSEUPKS95Q6V57mHiY77WtjMZJYTgmWnN/13tH6Ug0w==
X-Gm-Gg: AZFdTZcIr2/8jyRRrJa1jGFHOcW4xsxWWBbaWYRgJGjV4my+cJxbL2oXwGn9rENAEM3
 7D19JZLJDlOldqMLqQC3KC7K3HpUJixSVy30yGW5/cc3GtIjBsKZraLHfzgFMrBQ+GQperew7x6
 FmFQxwHOo0fr+Vyg6RFApkjQLFFYTPguQo0GD7G2d+0KUV7vvIL7YyYUpuixbsh1IaLaKrdNG6B
 nrwgYZaDAeN7TrIeP7FSrSG44fdk7Ykzum7QdZ1V480PupmNxnCvOYTrIKr0DhQNckpeW/8jd3S
 9su3U48yCTqiEpw8hGSsHQAneLUd/KiG+/jV1vfPbGlcV2qFJp7kX2bscSaWkxKEr8D9gVTBLYG
 aqLY1nAs64Sm3eisuA3R8C3gleu4Nu4wyk1a7x4EN0hDNpiNoaT0j3ciBZhX+DnRy+N7Ggxyvws
 4bTytapd94yqHsW1AoAyiTCJHT7ZL4Hz0tUOWfSlVdIYwW0hCKwyCBQ66r9e2rcYjc88zJNdLaG
 y7vz7Q2TiBMz9YH9Afrd16aDDB7E2GbNp8joJap19lTVpei4PmyFjM7htbKZL9Qkr43MQHuz8TV
 4utZa+JqpSBEziyQk/fVGs+FIEaJBAtZ3oi9m+fJW33XsJ+B9a5KvRAfctL3xfPsk2iBUjRxC0s
 xZlKS5ALUXWtqrjd+FcuAXOYjzIHngd4=
X-Received: by 2002:a05:701b:4181:10b0:1ab:90a8:87a2 with SMTP id
 a92af1059eb24-1b5ced893b0mr4800005c88.11.1796400094917; 
 Fri, 04 Dec 2026 08:01:34 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642de41sm7687604c88.3.2026.12.04.08.01.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 08:01:34 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v10 3/8] net/af_packet: fix maximum Rx packet length
Date: Fri,  4 Dec 2026 08:01:23 -0800
Message-ID: <20261204160128.17277-4-scott.k.mitch1@gmail.com>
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

The kernel writes a received packet at tp_mac, which tpacket_rcv()
places past the frame header and aligns: 66 bytes into the frame for
Ethernet. The driver used the Tx offset of 32 bytes, so it advertised
a maximum Rx packet length and MTU 34 bytes too large, and the kernel
silently truncated packets between the two sizes.

Use the Rx offset for the maximum Rx packet length, the MTU and the Rx
scatter check. Reject frame sizes that can't hold a minimum Ethernet
frame at that offset, which would make the maximum Rx length wrap.

Fixes: b5a8868bde2f ("net/af_packet: guard against buffer overruns in Rx path")
Fixes: 220a5c7b75c9 ("net/af_packet: support jumbo frames")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 2c7175adc5..2e75175aad 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -55,6 +55,10 @@
 #define DFLT_FRAME_SIZE		(1 << 11)
 #define DFLT_FRAME_COUNT	(1 << 9)
 
+/* RX data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
+#define ETH_AF_PACKET_RX_FRAME_OVERHEAD \
+	(TPACKET_ALIGN(TPACKET2_HDRLEN + 16) - RTE_ETHER_HDR_LEN)
+
 static uint64_t timestamp_dynflag;
 static int timestamp_dynfield_offset = -1;
 
@@ -506,7 +510,7 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->if_index = internals->if_index;
 	dev_info->max_mac_addrs = 1;
 	dev_info->max_rx_pktlen = internals->req.tp_frame_size -
-		TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+		ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 	dev_info->max_mtu = dev_info->max_rx_pktlen -
 		RTE_ETHER_HDR_LEN - RTE_ETHER_CRC_LEN;
 	dev_info->max_rx_queues = (uint16_t)internals->nb_queues;
@@ -692,8 +696,7 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 
 	buf_size = rte_pktmbuf_data_room_size(pkt_q->mb_pool) -
 		RTE_PKTMBUF_HEADROOM;
-	data_size = internals->req.tp_frame_size;
-	data_size -= TPACKET2_HDRLEN - sizeof(struct sockaddr_ll);
+	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	scatter_enabled = !!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
 
@@ -735,7 +738,7 @@ eth_dev_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
 	int ret;
 	int s;
 	unsigned int data_size = internals->req.tp_frame_size -
-				 TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+				 ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	/* ethdev layer validates mtu <= max_mtu before calling this */
 	RTE_ASSERT(mtu <= data_size);
@@ -1368,6 +1371,13 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		return -1;
 	}
 
+	/* A frame must hold a minimum Ethernet frame after the Rx offset */
+	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN) {
+		PMD_LOG(ERR, "%s: framesz %u below minimum %zu", name, framesize,
+			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
+		return -1;
+	}
+
 	blockcount = framecount / (blocksize / framesize);
 	if (!blockcount) {
 		PMD_LOG(ERR,
-- 
2.54.0 (Apple Git-157)


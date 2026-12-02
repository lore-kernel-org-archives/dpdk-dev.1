Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A35606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxvBqehv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C79494067A;
	Wed,  2 Dec 2026 18:19:28 +0100 (CET)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mails.dpdk.org (Postfix) with ESMTPS id D372E4064F
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:26 +0100 (CET)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so21548944c88.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231965; x=1796836765; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1WKBf7dZfkbZu/qeN3UGlKwZmd0sA6nq4kZ6YvrCPng=;
 b=NxvBqehvTt35S23S4jYcAQ0X0V+SnFrfxMqGZMJhd28boSsooekW/8Vh6YOCziAuUZ
 +I+reVM0F6D0NdxiAOnV9lWM8sLQVeJvHwQxKQPGrFy5T4+jlEWFEDH9LVLmNwtV9qAJ
 6oodYzcFkdAz6u1JFZ5pmMCr12fYhezJPur+jVhFBRk0HYkaAk7n9XjBSQtlh/KXm/hV
 l9v+PpcUG0eEBQunzC2tdWEH3eq+T+VLCFnOLccVypAYQVZUtquxc6ESNNgL+owSZ66H
 HSkPwcy4DrKONSc/HT8bkVQrdZsJSb+mU2Xujq8lHB8yYAJnHtCYaIrjeVUsfUmxxViB
 VfoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231965; x=1796836765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1WKBf7dZfkbZu/qeN3UGlKwZmd0sA6nq4kZ6YvrCPng=;
 b=jqhr56T2bM3DGJEeHlXMY1DQCkxCiONkdNjXyi9nmtXMXT5HI0+Uub/6qT7WVMJDiF
 PVCYC7Bs6rSvarJj6VMRmYiQnxglAosvSGWB+sYNTQtEBtBcBiJOUX81ZDn1SoKJaRG+
 bLQC9wp7F7nIJQDR/jOnIvT/UoSTHqFu3fUSihCpdgbWKwTLBrqr7fctpb/5En9JPEFh
 aqjgI/UHQUKOKb7EgBQrKgg9eubUtryOk1LLEs77J8EkLaWTF7XZ6tg+k4QUOfjXXu6X
 6YGMVTdlfjUsj0ktlL+aHqMs2SniQDtv67wvjGuFaTKn35ZHM64ts/Rz9GYZpI+DNLtE
 hG2A==
X-Gm-Message-State: APuU4Z/fAh9Enfu6yHpyl7wNsWcvrKO59kYpkcbm8NlENf2hY37RulQE
 Tt90J+WHBrGbxuoB/WwKIwTXtXKxlwPh4DRUnAKPFOQPkmYxsqq0TXg07eC2dQ==
X-Gm-Gg: AZFdTZeMtR8TbHFpr170HNkHz7rOS2p6FqxsjzINdn5EXNJaNi5OWdJ7W99p58is3xl
 8EyK74uvsVpjW7Lzwn6ofkhjwCpXSnFxiPHvnu/LPf5ZXIt3SzAjFIYm+djsD0hqcIgSJMVkNcs
 L9fdk2UeVcvd0iGxRPEqXMDYX/rq1CIdH3haTzVQaSCfIp8fDs8Wwi//W+DxJ+NPepzIgpWZWFb
 S2uP16NQBuxgQIFSw0aedkk3Q1bMYOMWHZprFZZaTArn9NGfnX6tNFffW/o5o0YLcjRsnxh1+k4
 6zYGkF4RGt04LZkYHh5HAnyDR2IR9nB/ZV4cFuLi7annNfQYwxMNkkmQlBs7hOnEVU5YRk24iBP
 emvD271P70nmsBunOMYh+Y9TqK1vOa3GopakT9rRBumHiefdWHdKkcJHi1uyNGlTnrX+pKEIJna
 ZqgizES39rCNyF81Jolyag8f8C1ecHa/8RZbQ3EiB33kEftdFWjUc/Gh8+Qd0gvlmeE849+avR/
 H1V5yIosF/T4M84qKK6lyQfOOjlBdpBjavqvZi373J6vUEodpFBTrLvzTpRPwtkTaPsWAfl0aDg
 DRjtP7JwyDHKeVim8CzPctBEXvhi8TbImVpOJjUzTVCnhO+qDzkdomaWh/WnnGrGPWSMoXQDldj
 KuehLYIImBEnx+UfIa1M=
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id
 a92af1059eb24-1b5567b4783mr33280048c88.4.1796231965125; 
 Wed, 02 Dec 2026 09:19:25 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:24 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v8 3/8] net/af_packet: fix maximum Rx packet length
Date: Wed,  2 Dec 2026 09:17:59 -0800
Message-ID: <20261202171804.50287-4-scott.k.mitch1@gmail.com>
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

The kernel writes a received packet at tp_mac, which tpacket_rcv()
places past the frame header and aligns: 66 bytes into the frame for
Ethernet. The driver used the Tx offset of 32 bytes, so it advertised
a maximum Rx packet length and MTU 34 bytes too large, and the kernel
silently truncated packets between the two sizes.

Use the Rx offset for the maximum Rx packet length, the MTU and the Rx
scatter check.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 11913e656d..4b60a9b0ba 100644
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
-- 
2.54.0 (Apple Git-157)


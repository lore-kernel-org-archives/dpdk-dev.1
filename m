Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2459C606A338
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6a9lYQB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9071E40B9A;
	Fri,  4 Dec 2026 17:01:38 +0100 (CET)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mails.dpdk.org (Postfix) with ESMTPS id 40ECC40A6D
 for <dev@dpdk.org>; Fri,  4 Dec 2026 17:01:36 +0100 (CET)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so1459847c88.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400094; x=1797004894; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=i6a9lYQBBoTUacKEHReUNp7I/vps1QmcGNlxN9tccH1/BIVEL7chLtm3L/S3+zKfs8
 Q1ydA8un4JvDhZ78oekD84hbruFbNiQDmWqr4Ag1JFewmpu1sOdqNwYRSkmZNKiFIbu0
 PzjvbgnUqDgHHpqvJBKdTzroHSAR+uGIB8HOvsaHHi4tD/6LZ0T+bkZG2G2R0GEa7m+V
 F0bAgbPkhz7QMO1G8T4buGq5J+Ssd4rjstXnI0w9tu3KZyRd9D0ZahpQ4iIzs+XRN5Vq
 qdZQDK2OiBx4YSvUeqXUK1Bg510h66irKJYX9DQKK9CS/6lD4VksW2IbLolnbC+Vj39/
 veXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400094; x=1797004894;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=v1eQDNm0w63kGwUTFAyeDH6M+U8DOn8y9YTm1Cp1+cALOSx/bLAvVT1/ea/8FUbjmo
 3HjNqKajCvEnOFgzz1vDps3qWsAp9l9C5B5Kq2tqysdEYs+pz605A20p49oSNBs3csL4
 FO0IJZFHnLKu2Cf0dP8AJ9UQgNUamL/zmxqB2+Qoe4Pf0C9Su2bupU7LnpctT59bJBGm
 V/+RTwIvXIPlisdYswKm8XdMDREcBlmYA0TsGxqs4nbnsEcmmolfo+IT0PJpRGt+IA66
 KqTwGLJMdXcjrkRHTrWIWTzk0on+VDk9sEpFF9AUjdCGyYwWhcd3Fsq0aDe+TsSN7dGx
 G6yA==
X-Gm-Message-State: APuU4Z+FabTTkTj2VnkFQQChHD59mkw5FvPA+CmxziJA/JoTWmQfCqCl
 5jjAEXY5gI+dYCiEJCWUJlR+hT08uffosujAUAD+S/nPD8O/t+0Baa278rUgOg==
X-Gm-Gg: AZFdTZd0jZcznbuwBkFHtt8bo/Fjb+PYkIaDDVIi+cjSbqHOv3NWmIF+HU9pPUzDMM3
 ou5vaggBMq/Yqj4hDLB/AtiEC0OQA3jNgdhwoBZF1bYIIjytbw2BSET7rDDA+iQHJ15gWgP16yO
 vUXY4m4FC1UY1M34s7lrbQ0ZxK/bZOsvBslF/HDQq179wv1KotpnkAC7V7ld7j1L5dX6IMkfx0Q
 B2p8C5LIifXi8DRPlp8QtptG0pQzFvR1WXwZPXNQFrNF0lk1TMdd3i0FkuMc2K3h96J8it/5Npx
 Fx1HyQlr7/WIZUSkdkIM1J3aLGfNGhJzqHyatiyo4McM0RGXzhEzpN+/569fDK5MKHKxc//SXk7
 FpS4hsWpAhOd7oKdf3zteDCCRGyZ3szQ95ZdfTJmeNUDCpApBizXQHmuBnskwX1+a+T47tK2YHl
 hYHcq/se2oxiosdu9m0Ls6qC1YudvfkPwzIcCrmUc4nHttzDVOZmWoF7u9MXCS2CBgrkAHjDxdI
 cBt61vU0bO0ZdJluPhuPCiC61erKGRKaYtvSYFcBNoW2f39j+14cVwxbCV5HAh8Aa6HwZWCuwPj
 0Bj1f3jGm6iYqom836Ee9UvtoqLfOOftxI6RfmT+I/ngtz+hC3pqIuBIGCEy5cJwzhthqUlFuUV
 J8dRtfiMIgITbko5pkSpG2PssSbHnoYE=
X-Received: by 2002:a05:701b:4508:10b0:1b1:251f:d732 with SMTP id
 a92af1059eb24-1b5d7108c0fmr2207477c88.31.1796400093967; 
 Fri, 04 Dec 2026 08:01:33 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642de41sm7687604c88.3.2026.12.04.08.01.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 08:01:33 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v10 2/8] net/af_packet: fix frame address with unused block
 tail
Date: Fri,  4 Dec 2026 08:01:22 -0800
Message-ID: <20261204160128.17277-3-scott.k.mitch1@gmail.com>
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

The kernel lays out ring frames per block (packet_lookup_frame()), so
when the block size is not a multiple of the frame size each block ends
with unused space. The driver assumed frames were contiguous across the
whole ring, so every frame after the first block was read and written
at the wrong offset.

Compute frame addresses the same way the kernel does.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 9b997478c6..2c7175adc5 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -909,6 +909,16 @@ get_fanout(const char *fanout_mode, int if_index)
 		return PACKET_FANOUT_INVALID;
 }
 
+/* Address of ring frame i, as computed by the kernel's packet_lookup_frame() */
+static uint8_t *
+tpacket_frame_addr(uint8_t *map, const struct tpacket_req *req, unsigned int i)
+{
+	unsigned int frames_per_block = req->tp_block_size / req->tp_frame_size;
+
+	return map + (size_t)(i / frames_per_block) * req->tp_block_size +
+		(size_t)(i % frames_per_block) * req->tp_frame_size;
+}
+
 static int
 rte_pmd_init_internals(struct rte_vdev_device *dev,
 		       const int sockfd,
@@ -1132,7 +1142,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 		if (rx_queue->rd == NULL)
 			goto error;
 		for (i = 0; i < req->tp_frame_nr; ++i) {
-			rx_queue->rd[i].iov_base = rx_queue->map + (i * framesize);
+			rx_queue->rd[i].iov_base = tpacket_frame_addr(rx_queue->map, req, i);
 			rx_queue->rd[i].iov_len = req->tp_frame_size;
 		}
 		rx_queue->sockfd = qsockfd;
@@ -1149,7 +1159,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 		if (tx_queue->rd == NULL)
 			goto error;
 		for (i = 0; i < req->tp_frame_nr; ++i) {
-			tx_queue->rd[i].iov_base = tx_queue->map + (i * framesize);
+			tx_queue->rd[i].iov_base = tpacket_frame_addr(tx_queue->map, req, i);
 			tx_queue->rd[i].iov_len = req->tp_frame_size;
 		}
 		tx_queue->sockfd = qsockfd;
-- 
2.54.0 (Apple Git-157)


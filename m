Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326CA606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2htJL3G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5081C406B7;
	Wed,  9 Dec 2026 07:33:06 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id A211E402EE
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:04 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f03920c477so3381645ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797983; x=1797402783; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=H2htJL3GIAPUk0824eDBU/GgkkZn7wo55hhXiTFUlh/nrAXL2wPdqX+lzF81OX0qfN
 qfvJ1EbMoFzr74ikbIWnER6Hub2W9gHktBcQRSI8mnAMroRfM2wzdzlowVRN9a1JjA8a
 1zDqnwCaoHv3yc3++A332bbr8iGz66mu/t527VfGfKkzdi0Mjan6ZBwiVGP/Mz6mDE6I
 Z2FlMfBtUvPRHGYL9nrktk0OSiXhTJaudV6E1T5FZvyBXwOgc7x8P/b32PjgstO1XNFk
 vdlg0UJndove+mweXeZcz5mQX/3n6jYEmkO0Ka/vz9DqrqVNY/2LXrcID/RpU1ownarf
 u8vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797983; x=1797402783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=tMxckSxWryqfqDPtQiYsAtpIWVT67RGlR1Wz/RNi+nn/e453rTQjkaCC4Nab3gd95H
 A1AN7ZeOGN5anxQlIFt960ZjMWG+DYAxRZdu85+U9wn5R9JmSYauWQjITPdij3BxgNV/
 EwZjt6L6tpDeNhpTMKz7Uwk4v5RzfHVy2mQamI7zGKLAf5vXeKjD4iuljHuf2w7MCzGY
 z8XorouuYLCELDoYvOFGrsjUAB7X1ZDtfpuyFEv0DNA6Hp4anLRv/Xx5AhMq/xiG7jdH
 kHZtO/Tgv+E4CdKHdHlxYjkO+yqDZIluNHuHL0j+uZJ71PcSHjkjvCLS9Z17a+CiAHER
 v54g==
X-Gm-Message-State: AB4q+uGPZwUFtW/t+L5sdiMqjK9BRzJlCl5b4hLNMG7ytWa03lYQLM/z
 X6Um8FCInQI5rkoW9Xd1g/rrDTkfOWsNmNA3hgLUHxJEIAgKARhCrtVY1ALW0A==
X-Gm-Gg: AZFdTZcVcnVU1qF9gWH5Bty1sTXBf/DYVQIFSl4lx1Ajj8IlMBf+uMcJmI1cm77fhtG
 qt3Y55EQw1ZYYX34MNmN1b7dmbG+IZrE62vKFO21xKPGafrSoCspjEluGdxpYlONVAGNdH8SSME
 cxfbvo2ptMAp8VDSgbV5rzlz9UgoXmTGUXgBrDLntP2/CP86e8GYpjgYFnh9zvg5WHoiSTjfTTO
 MpGzom3/1Jqd70GWeCKRDEJsEZRUpORKoozCFCfHjqeZ9FLbSMv658Bdf/LBrzSw8+8zeBADYGx
 M+4QqkwK0y2e76unBAVqpe+0VKAajpGNeJYHk1Iujale17q6794LUoSLtebO7HmxKk9cY4Psl81
 uRbE9XcTwriFbv+rHPJm8Q20Shr9h/iMCltMx1KmL5fwtvzkxJOs/kIQfwI+DosYvXX66jctezw
 bNrIX5Ajt2tiYsvLTHbpYvucwqejHZ3xIM68kK8a7QAFVlHU1C2BJXoIbEF0z0i3/i4LdRAMZDv
 MdYj5ai0KNVp1XmxH8IrgtD9I7z+WZIiiDUXW9/MrUYYFRNoTipVQRz+wQGebJ6n2Rw/KiegeQN
 YxarxZNYPsgwnLKHmvADMCQwEjAkwxPvqjACJ2+1OwPFMPxWi3+/emaQJ/Rb4Xi9o9HmcttsbPQ
 j9NOX6SGEGByJBdHx5Bp2cUa3J2tr3YqCLbUcDXgrh6BGwqurwdo0RcXXtMEo
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id
 d9443c01a7336-2f42c53be18mr20273115ad.56.1796797982931; 
 Tue, 08 Dec 2026 22:33:02 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:02 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v12 2/7] net/af_packet: fix frame address with unused block
 tail
Date: Tue,  8 Dec 2026 22:32:53 -0800
Message-ID: <20261209063258.56468-3-scott.k.mitch1@gmail.com>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D645606A31F
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQv90Zwd
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 59D2B40235;
	Wed, 23 Dec 2026 17:32:37 +0100 (CET)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by mails.dpdk.org (Postfix) with ESMTPS id A1B2C400D7
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:32:36 +0100 (CET)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f76bb5e893so15229565ad.2
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798043555; x=1798648355; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1SPR/MSPmPcXoeSiDx3kEweeh+4BJFLttkFmXuJkBe8=;
 b=QQv90ZwdjE9cJ2iFf5S2lv52TvrtcByS0S3xbBqZCMEifH/moM9IVdtxLPKeOytFwg
 goKvSLCWGuOVfRwSXG/b/PaRuLZd9bEpt122Bndg5DUoPz89BYHEHi2FvVhhUvksRjLv
 ZvQOrWyQFyb1s/b25YPhybjYnPV7+SPNubomM7MCwjlRdefgELEKbrSPv2NTxrfJ6T8n
 r3OC32GwW6NOHi9ZbB0xF7F8IEbDZuIlWjPjADvWDQEQP9Ctovc4wzX2d8AIPDVQy1Jz
 UAQr6K+CgfH3C5EwszpmOZr2t9+Gyom6Bdq29X+g/mfBOkP4lYrVDRGbnSpFXk0xlTKQ
 o+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043555; x=1798648355;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1SPR/MSPmPcXoeSiDx3kEweeh+4BJFLttkFmXuJkBe8=;
 b=bvKHiOYFeuSpeivNGJ4aow6vzW1MkHls7w1RMAyScTZE3XcXAP6GzIlrJnUmlkWw5l
 P/4bngOi4GBZNG8FrUhxJDFJaSzvZmCS0uvZdGXoCs435f4TO69uIk1O/c14x2W0UCbV
 CurjGXhVXaQSXVprqQvCKuX5Dwi65Rc8NvUjAeeqy8V/il65Lx7eIzSwV8VNGOW5MYol
 Gq4a1rJP9KDn+Lf6yG+4l6ywHy3XZcX7ZejQZdtxmv47HvBZf90LYu86ZNvzFFXmwaE8
 LxhyoBiDmM37vgEcduAJxqhno2f1llycNYG5zBULxEP1aNVYr6KZNoUmPhQBiurIrJIo
 IVPw==
X-Gm-Message-State: AB4q+uEPxiBBdx7QRHRKI59XseW/5lmrFQwGnk20qX7nazEvJk+wcTr/
 H1O/zqLQYiltY0EfZeqFx7C9bJQEfa8nqHCu30FrtoONHs2hgrrX3CH4
X-Gm-Gg: AZFdTZcKkqTKbrGhZAxvlzvj6e17vbt/Aw9JG6ZJ+fMHKxdIxDy9jibLc8ZYBJap0cU
 Sz5lJoxlDYrdNd/I7PJHv87ZGWICze9XbC8DParrT44bMCnooys8xb/46pmkGSoQ/PNDsh24v5w
 oLeD9oEKWywKJmm/3G7vIFbXJWiifV1V1vD4D6UPAViRzCBrT3TdOGf7SmI+t4/lg0PacUHEAKl
 fhrI8gVHEjP2vReTtuSdKXzkZvOX46lfo3sZA1IoI3wVG7YvRtMZRwVK1JwxGTmuifwTFq5Ylzn
 sJy41OWO/2bm8fN0IYb3g4cPgG+1I/WJoolFOm8kJXCo2W5vtQC2GEdp5dqkTZ2PDGamILkLAZO
 BJGEOzk8mrjSC4kR0igZj/3B50tMU88l9aI5TjPEyz7dOZsyS8n49zylzFtQjbkwXQOwCV8pbzu
 8u6bFpLrCtKLRfdwZMVFb7Ka/G/2Y5+GVhICIG0Gy93Qt8TMuN3/WNaSz9TBZvZ78S+GHz4zwra
 jYZqMkToBIZRHcQOsx+l7g+n+LmijpQnPxr4z0oYt7n87sKfAYZdiOE9PenbXYsuKjHoXr+0DhG
 k5n6mgoBME1VRNslLZ2qMUD3C9PofaMQSGm6zibp+dtfV8IMII/U/RtNc6sy
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id
 d9443c01a7336-2f772385ad3mr61154835ad.50.1798043554640; 
 Wed, 23 Dec 2026 08:32:34 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76c346984sm46787785ad.43.2026.12.23.08.32.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:32:34 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH] net/txgbe: fix unintended modification of FDIR input mask
Date: Thu, 24 Dec 2026 00:32:15 +0800
Message-ID: <20261223163215.42260-1-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When the packet type and both port masks are zero, programming the
FDIR input mask sets the L4 protocol mask bit in the saved global
mask. Subsequent rules with the same mask then fail the comparison
against the saved mask and are rejected.

Set the bit in the local register value instead, keeping the saved
mask intact without changing the value written to hardware.

Fixes: 8d10841e5acd ("net/txgbe: fix packet type for FDIR filter")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_fdir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/txgbe/txgbe_fdir.c b/drivers/net/txgbe/txgbe_fdir.c
index 8e397c995c..5a4addae64 100644
--- a/drivers/net/txgbe/txgbe_fdir.c
+++ b/drivers/net/txgbe/txgbe_fdir.c
@@ -199,7 +199,7 @@ txgbe_fdir_set_input_mask(struct rte_eth_dev *dev)
 	/* use the L4 protocol mask for raw IPv4/IPv6 traffic */
 	if (info->mask.pkt_type_mask == 0 && info->mask.dst_port_mask == 0 &&
 	    info->mask.src_port_mask == 0)
-		info->mask.pkt_type_mask |= TXGBE_FDIRMSK_L4P;
+		fdirm |= TXGBE_FDIRMSK_L4P;
 
 	fdirm |= info->mask.pkt_type_mask;
 	wr32(hw, TXGBE_FDIRMSK, fdirm);
-- 
2.53.0


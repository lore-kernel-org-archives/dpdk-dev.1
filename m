Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1F1606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T9FUbMLC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9BDAB40EDD;
	Sun, 29 Nov 2026 21:51:15 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id D4E7E40E4B
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:11 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b413997581so6811116a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985470;
 x=1796590270; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6BnNh+8bpvQNEGWHBgJgW3WLlrsg5hJgvOvcgMiozk8=;
 b=T9FUbMLCwHUSFMIoYBDydFIHam7hdzJ1HDqACLMzBEuoTjLCwrUcJzoutAUkfRU4MJ
 Q2BlchzJ09LQ8GP4lN/fiF7PmBHllbdv2y9dCflu/wHPEnb7H6l3vMOwtAHdlLZEJsv2
 7AmhDE/Yr69vB1Swx2SbrwmPfcE1watAElxxFVyayb4lFkBaDPf/wVnLhYIKi6pW7Ikd
 5oOxME5lazgYXY1sWBdXBbug+HxbN2HkZgFE8fNhkv341eXIV493BRPhlHt74oICNmUH
 kxx72HBUaWlFeZU7i4dhpcbIji5HJa44474qYDH13jrlF/M753Gz+tFIxKhE8MyVFNc6
 DFaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985470; x=1796590270;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6BnNh+8bpvQNEGWHBgJgW3WLlrsg5hJgvOvcgMiozk8=;
 b=gfMyh/vjOq8eM4fT2OxXAimjKnr/jJ1YlQ3dCm+iRepNcGNvw+A25pf+QjkkLObRqk
 qza6qRapvmf80vhMyudvWX2CXDwifdjr38xDXbcYh3raDXDd+rUSh0aBhLpzo3IBikws
 henXwztHkYNRemyx9jdQVL56Pon22hukrIGy7u49iTShnRt5UErosiyobRWre/sNhQJg
 5XYlA65WJ3AAkJzA0GqYEzdx5wA3xKKI9qd4gzGclTXfsCl0CYi9QozgppCi/P8JIjIW
 LkIDn71xFrKjlRnr2ke2sjD0zk3a1UOoXr/6r7o+epfTHx51NeWTwBUagv1nsBw/BEIb
 1l4w==
X-Gm-Message-State: APuU4Z99pCdy2mUsOKTYTqpNkopZeR+sNr/0IzEjRqtnZmPOrpwRj2qv
 l+vwpEWy8xg8jD4cmymdc0C7L/KGKgHa4SU4+m2DodRlwY3PB6Bs+eCI28gquPzxZjFEmVdws/b
 TJZKUAf4=
X-Gm-Gg: AZFdTZfGyBp3F5uyAarwVntsPq8ZRb4t7qsD9QAt0ysn1h1DqKiFir47a6YSzcOsxZp
 0WeQeilqi56Ob77o/y8fGfA2Xw00cxIeL17OHo+cNS8lqRBZCSkIk0ZunkRkReAhqgQ+y4bCILo
 1L1xvgQajmbBbU8RBqA1qjpn5UktpvjxufczrkuXk3dtzYz+fid0cpPxtVGfPWVlic4Q00XpLC0
 bpDYSj7WHSp7vQ2HJN6geHwR0PVOS72bD157R3XyR3Oit09cDL2fOV0hHh6w+eCqt58R6yiNbIG
 OTisHFnTYCDY/o6UuTLac8xvT6RZSpsaxiZMUeuigKApVJpkOZuKUmkvqq9GfTSciBHym4jUQwp
 9+s9Xls+uob2wnLcWIu+VKWz4ARWk59qKSqec8qlGlfUlLPQXIH4SqcDfU8q72dw11IEpm8FqDZ
 V3OJY6TtFMOiDmbKcAi47ynMxh2MLq0x43Ur7PKLEdtOkR/GHTNbPDQQEOTn2iyTYwYgrOj/P6j
 PH3TuBH1/aj9EfkiFXfTtZ0P1i6StsuDkF7LTv8FC5JevkM45qdIaiN8G2h5+H4GPL6FCeUOb7k
 S/1/bnc4RvA4jpUoNZdZromJUkp3oYHedHo7PPsNXqRGITpGoOEwUIGIeuqv1b8XyALP
X-Received: by 2002:a17:90b:3f0f:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b41c9120c3mr33530391a91.23.1795985470304; 
 Sun, 29 Nov 2026 12:51:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH 42/45] net/cnxk: make inline inbound mode setter static
Date: Sun, 29 Nov 2026 12:49:27 -0800
Message-ID: <20261129205006.1440292-43-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cnxk_nix_inb_mode_set() is only called from cnxk_ethdev.c.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cnxk/cnxk_ethdev.c | 2 +-
 drivers/net/cnxk/cnxk_ethdev.h | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/cnxk/cnxk_ethdev.c b/drivers/net/cnxk/cnxk_ethdev.c
index c0ce326475..f2895fffcc 100644
--- a/drivers/net/cnxk/cnxk_ethdev.c
+++ b/drivers/net/cnxk/cnxk_ethdev.c
@@ -189,7 +189,7 @@ cnxk_ethdev_rx_offload_cb_register(cnxk_ethdev_rx_offload_cb_t cb)
 	cnxk_ethdev_rx_offload_cb = cb;
 }
 
-int
+static int
 cnxk_nix_inb_mode_set(struct cnxk_eth_dev *dev, bool use_inl_dev)
 {
 	struct roc_nix *nix = &dev->nix;
diff --git a/drivers/net/cnxk/cnxk_ethdev.h b/drivers/net/cnxk/cnxk_ethdev.h
index f358a32311..b3cae5d227 100644
--- a/drivers/net/cnxk/cnxk_ethdev.h
+++ b/drivers/net/cnxk/cnxk_ethdev.h
@@ -790,8 +790,6 @@ int cnxk_nix_lookup_mem_metapool_clear(struct cnxk_eth_dev *dev);
 int cnxk_nix_lookup_mem_bufsize_set(struct cnxk_eth_dev *dev, uint64_t size);
 int cnxk_nix_lookup_mem_bufsize_clear(struct cnxk_eth_dev *dev);
 
-int cnxk_nix_inb_mode_set(struct cnxk_eth_dev *dev, bool use_inl_dev);
-
 __rte_internal
 void cnxk_ethdev_rx_offload_cb_register(cnxk_ethdev_rx_offload_cb_t cb);
 
-- 
2.53.0


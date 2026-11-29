Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E452606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UkJCMd1s
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9A49E40E25;
	Sun, 29 Nov 2026 21:50:50 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 9FC6940E13
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:47 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so4624195b3a.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985446;
 x=1796590246; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Jz5MiCWhBtxK4n8shH5dqZVrfEtwwYEfQwbnSvbuyc=;
 b=UkJCMd1stSKZJP/k33DGF0nOnSxpCxHswYeO6sK6RyKr1jLVsWAbHrBJ6qypmTE2ch
 DZR/U4YO3gvuCiVD0VoiSj2OSOu5wxWS2byfi5FI0vT2+hLrox/dDL4fd1psGN0Y5J3q
 /X0tuSMCjdYnaYnUfo/AeaAX5zCaL+fGN8T/hn5QzOUtBbli9E6u0r+wSA89mUz1QC5c
 DlzbBLVtaMoZSFfcYM+uW3HIUZPT+YKcLBrt8JzdHsvq7nBGSoIIMQNGxO8lEhz16Dih
 gDj2R0DQUbENIKVIS0YBq+LPAeBvBWwQo5imu0HRn8vkr7P4ujpkXZdplWl9nK/3slT+
 NlnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985446; x=1796590246;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Jz5MiCWhBtxK4n8shH5dqZVrfEtwwYEfQwbnSvbuyc=;
 b=OieWwi8jV7u9ZBycb5edFdLVZ9Cb6P7ws2L+d7RKxcUt/5ZmpQrCuKMRjOd784e4oE
 ZEvqgixiSo8Z4SPE43IJoE21Jaum3tUPq8DHIDKgLYClhKQbHKA+UP1h7X5KiZ4nRuaL
 D4GDO88t3kHWnGgjbcnDdDesQUpCEwmex8NznVseYfKLxH9wkGKRdA4frr+jDlth93Ed
 eY6bfmyfPkru5rUlCD/5KpIq1tl4satnLsIxBkJSbyTbIbrXGjnT7BBls6kj9aFNBk1i
 rTl8y0upy+F7VSaM1ABh3jn2hL8zwfCcrSeMxv/xIMC6WqriK2WNysPzMhQstUWBTF2Z
 dL/Q==
X-Gm-Message-State: APuU4Z8SIrhlefFJHCZUYSdoY1iZxnni96aDb7jKLsMChgFyDPkfu204
 tiLFqEQZ/km420mrSdPnZ45rNSDMgkQKq7lN9lzgjW4ajy4r84Nvt+oEsfib+WY6fHdEdvAmH62
 zfnVyZ74=
X-Gm-Gg: AZFdTZcbsx0+O6jp3zv1jGCoWufO+sYq2/I9SzGG7FdRboc/aUsjwJU+KX4UlSBVWSh
 7t3a2p434dlC3pfYI7N271afpe6tXMIl3CiMrOvmEg/FqA3NvZMd6c+HXn+24UQ+mOlVGLkSQIp
 TbPK/DW1uTcZv1sSeU2axshS55Gxo8IGy8UNUdQQxJzwt1FGxfnZBhv6gefriri6/9M8wztUjrB
 vva+52EkTQ8BdXzliDdsN8QVtpMVdsSv8fGgmaRMnIqBQD0p6fxbCWAgbqU93xOUg0KaoEFZiqg
 2PGOHZqfPP4qm9ccz9tIjtwfMKfVtyuuVcxrNtXynOloqUgo1dGQ9P4owGymHE8sPeMix661zZc
 /cTs5dwFfbMtumEMaXj/2tjaB+sWOswXlYMkvHZGc998QBjmPcN5l6p848MzF3rKOCDyCcyrHHE
 Eihbeb80MWpv19hHaFZZfTWsRPYWTh3ZuGKGYpBWOa2A8JwqM3bTnNCcwaS7H9COMG0GZofLwOG
 HvrdYODA1OnlNn+KxDm6U+MhPhG9pBBbpSvC2eJ1kYxk5k2PTruURP52pJYhigoA9bNlDDNRzos
 EZVYVWJYDqEaKw5lHJeXTYEje7w1DHDq8Ifd9PlTIwS8+T/lhQUFVdmc9B42s23tV6Bl
X-Received: by 2002:a17:90b:2c84:b0:3b3:c18f:d8e3 with SMTP id
 98e67ed59e1d1-3b41c98a445mr23419343a91.20.1795985446104; 
 Sun, 29 Nov 2026 12:50:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH 24/45] net/cnxk: do not export inline inbound mode setter
Date: Sun, 29 Nov 2026 12:49:09 -0800
Message-ID: <20261129205006.1440292-25-stephen@networkplumber.org>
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

cnxk_nix_inb_mode_set() is only called from cnxk_ethdev.c in the
same driver.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cnxk/cnxk_ethdev.c | 1 -
 drivers/net/cnxk/cnxk_ethdev.h | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/net/cnxk/cnxk_ethdev.c b/drivers/net/cnxk/cnxk_ethdev.c
index 0bd0302d6a..c0ce326475 100644
--- a/drivers/net/cnxk/cnxk_ethdev.c
+++ b/drivers/net/cnxk/cnxk_ethdev.c
@@ -189,7 +189,6 @@ cnxk_ethdev_rx_offload_cb_register(cnxk_ethdev_rx_offload_cb_t cb)
 	cnxk_ethdev_rx_offload_cb = cb;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(cnxk_nix_inb_mode_set)
 int
 cnxk_nix_inb_mode_set(struct cnxk_eth_dev *dev, bool use_inl_dev)
 {
diff --git a/drivers/net/cnxk/cnxk_ethdev.h b/drivers/net/cnxk/cnxk_ethdev.h
index f99bfdb89c..f358a32311 100644
--- a/drivers/net/cnxk/cnxk_ethdev.h
+++ b/drivers/net/cnxk/cnxk_ethdev.h
@@ -790,7 +790,6 @@ int cnxk_nix_lookup_mem_metapool_clear(struct cnxk_eth_dev *dev);
 int cnxk_nix_lookup_mem_bufsize_set(struct cnxk_eth_dev *dev, uint64_t size);
 int cnxk_nix_lookup_mem_bufsize_clear(struct cnxk_eth_dev *dev);
 
-__rte_internal
 int cnxk_nix_inb_mode_set(struct cnxk_eth_dev *dev, bool use_inl_dev);
 
 __rte_internal
-- 
2.53.0


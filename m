Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EACC606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fNq/XFlH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3897D40DC9;
	Sun, 29 Nov 2026 21:50:35 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 89FE340C35
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:33 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f03920c4a0so59140515ad.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985432;
 x=1796590232; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2qzdbWT9Kv4QuBC5cflGHwd2NJTaq4LbYtKW1a5PBpw=;
 b=fNq/XFlHXp8BoBZ3QUSc5m4GfDVjwAWXvcw8lx1uJqgdUO0CMo6v+nqZY/n0l6cKml
 Kn20NiMR4UUSbsL0w+RYLGQInI+g/nexA2gyg6cfplslTh5yKulPXxDj+WhHVPWijsMM
 kjQXkWfDSq8OAQnna6ylGx8wp3FN66F4mPikkrcYdMuHdRce4RALxSblxfRCFWrjM3LO
 PszeYprQXUkfnKKcQQsvC2w6hyY2J8Du9hRXRb1wGD2vgKbXxFpJ3rOKaQNikKIISmpX
 2f2uqzLJwKqHHcV0SJe3Ukem4qyaumPrYL5SQ7D13XFNE2vTbB8bifLmzlv3TIxH5cdV
 /sGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985432; x=1796590232;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2qzdbWT9Kv4QuBC5cflGHwd2NJTaq4LbYtKW1a5PBpw=;
 b=0ZJp1ym0Euq37+SR6Zg/mMfIf0zqqfSF1e5zqnnUa8z33C7+zib8mL5eXC8QI/OjBE
 ZpRpHdnlOMVqJ1dWo8RSKfpEawi1OqILMWrem+g0c39wQAjQfVd3gU+iyY1CN+h+I33X
 TE47zHO9n7R5kvOc7zkEP73/VvJc385mmYkJ2gd0mXwpsPPYT+wMgjGqa4ot2uXVkQSl
 kX+JgUOcl+Jn3EyrYte1vJePwjp6xLe9hJL5Yj0rb46g7LQbKGV87QH/Z6iSkaL4mAqw
 CTJweTSIA/wY8Ih7F9CgFUn2x/EpDkYUjQ/qxGtdRJAAcP1AHUkPdaT1Gk086M7/USck
 1k7Q==
X-Gm-Message-State: APuU4Z/pqNY2NRIMWuDtAdgbRgyUHI6sbguVAN0PKaVBajDVCuVorhYg
 oXNT0UbvvqiI56+oROt86I4Nkku7mgxEkMe7AaY4enRLmIYnFQD4HXj4E9/748B44GQ4J0ZRbKD
 sWO7u0yY=
X-Gm-Gg: AZFdTZfEG5aeXkQm6STDfeGRAP43kgjPaG6/f/s5SnvLOquyM/d801KH5xzplLmoHy9
 jRH1U1FLwtWriJUo0Th2ejF816mPQDhB0O6CjsBM0Y+TZYe00mOyMxbv5DgPstGkyIHMKIgXT/+
 PqfxMEqFFz6sfoLy5YoUYDWnqB32S29oWKLu/0QqwvzLqIT4qGJHAd0V6lAfAx5xMGdNLib7ugH
 WOr4SoR1nnoXwQQ27IztwJGgX3wnY73ys5iHlyB4bbcboZLiylrllv7t+5nG2LIfxFitKKxQyMB
 NJVURI5Rnsbd8k9bLlpF/d2lx56hHCLZY3vuKlSbwhxZcbymU24rqc0awIXL8iJvfArJ3BsaO9z
 HGAn082VCwbsM1TfahbVHei/d4utZhbSK52NDsIVqfkuZ5xe6em39p83ExXnNxncWrvo/rIfQcf
 0Snje+pGLYSqi1GT2xP2C+28C6Sw9IqqWSxqzOXJ7U8ht2iyBQRVwL5qaKDPCZwUWWwNMMYmsZz
 UFY65owIwcM9M4LNv3YSGB62OQy1bfb6JZe4agHFMt/tIlve07aHmyWG+KHnjO/rKoQqczpe1w8
 tQdpbjny08n8Czts676GFdhfzi/LSMJnnyG465i/uaqqjuAQDIDklEJ8+rLyXVlNgvTt
X-Received: by 2002:a17:90a:e7c6:b0:3b5:a3:4423 with SMTP id
 98e67ed59e1d1-3b500a34682mr14751405a91.28.1795985431993; 
 Sun, 29 Nov 2026 12:50:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Martin Spinler <spinler@cesnet.cz>
Subject: [PATCH 15/45] net/nfb: do not export MDIO speed capability helper
Date: Sun, 29 Nov 2026 12:49:00 -0800
Message-ID: <20261129205006.1440292-16-stephen@networkplumber.org>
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

nfb_mdio_cl45_pma_get_speed_capa() is called from nfb_ethdev.c in the
same driver, so it does not need to be an exported internal symbol.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfb/nfb_mdio.c | 1 -
 drivers/net/nfb/nfb_mdio.h | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/net/nfb/nfb_mdio.c b/drivers/net/nfb/nfb_mdio.c
index a4a827e734..5d352ef1ea 100644
--- a/drivers/net/nfb/nfb_mdio.c
+++ b/drivers/net/nfb/nfb_mdio.c
@@ -7,7 +7,6 @@
 
 #include "nfb_mdio.h"
 
-RTE_EXPORT_INTERNAL_SYMBOL(nfb_mdio_cl45_pma_get_speed_capa)
 void
 nfb_mdio_cl45_pma_get_speed_capa(struct mdio_if_info *info, uint32_t *capa)
 {
diff --git a/drivers/net/nfb/nfb_mdio.h b/drivers/net/nfb/nfb_mdio.h
index 7cafe17dc5..0df34839ca 100644
--- a/drivers/net/nfb/nfb_mdio.h
+++ b/drivers/net/nfb/nfb_mdio.h
@@ -33,7 +33,6 @@ static inline int nfb_mdio_if_write_pma(struct mdio_if_info *if_info, uint16_t a
 	return if_info->mdio_write(if_info->dev, if_info->prtad, NFB_MDIO_DEV_PMA, addr, val);
 }
 
-__rte_internal
 void nfb_mdio_cl45_pma_get_speed_capa(struct mdio_if_info *if_info, uint32_t *capa);
 
 #endif /* _NFB_MDIO_H_ */
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E03606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QhCnn7jh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 30DEC40DD8;
	Mon, 30 Nov 2026 01:28:23 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 2793F40B98
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:18 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so3612115a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998496;
 x=1796603296; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xbg7hWPCv6NWahery34DF51fXDUP/DXK/riOCTWrJfs=;
 b=QhCnn7jh+VWkT9fRCD1LqKx/fzK08CfZW8MQOU61F2SuMR7/jRriNR0YfIm/To4Dpg
 5RjR0x5alPhsFrlLXQSj17zZiKfXHsqlGirhNaG0xC7AmePmlqj6bX6HDRWNfd/7lELj
 Ph45shTBuRtR455kGHnQLvylsDcNKL/RcHSpC9HC115nnDJIrUSweJndvQjrjuCyihRI
 cjuaqf6xh2Cx/GA8hJNXBhg5Yvm9sO2T8BH9B42jEnqWgs2GK+B3J41gSdVNPvymivnG
 pPaOZ13Y8WQKMckukGZksohNcgI/U7C71/dwF4AFA3v/4dK+O+NC5is9eG7gUZdw9ay1
 WDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998496; x=1796603296;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xbg7hWPCv6NWahery34DF51fXDUP/DXK/riOCTWrJfs=;
 b=UA5r/6ktiXz+mbu2ST9lZLCQ30vh4LCA+XzR4VwdaNYJuZlIqyM6PQyoTsbgK66DLw
 qU/Iv22GQa4Af9Seibh9VkGr1esuEtiligFJxq+a5A/NHywWgue+hZ3f+I+B3yZBnemj
 PB6cUsMWhXnYa1M235POS2m6VpLIxEJr/ZKjNSSwPsbQm5TXCqd0IWDIxtPI1gaE4frM
 d8aUIvWYQCZMXpZ7CCQr9uhjfXAZi++vRP1NC31B594UMrLmBjrxYYY4YPUtPr8VIbzO
 ygRaQIzTsGoedv2ZHDaagyDXI8X6dPJi3TSxnwyx16SZ8KOFQmykF4q4cabxQRu3AX7E
 yb9w==
X-Gm-Message-State: APuU4Z9AxDA3q+DLoQgd0ktHMbk19oxLrYr1WUMPDrCV4n9O7NOCcJkJ
 6ixPW+Z/p7W9FWZjBwTR48SqBrCOG4mkZkp1WuSvkwNVF07dGIe0fQb5/xQM4ufeymDaHaWwPZR
 FLBcqvv4=
X-Gm-Gg: AZFdTZce4TldDb+WvYlKqSz9xGIIdioxf5OAQWXIyG1C96uX7kRgby7D3qQQSeA5fAd
 BCxGGOpX0lVygV83nMkX0IeB5IhfSEWKCxSKxecqOmMTAoSza75FkLJtmnoYy6k5z+ffq6S77h2
 N8XO63IMHxeIvhLNnYhKc/M1zl0yrf/BLL70gJzDBsS//72GG+7T4SCswrjXlWa+BqlcGJeUpbA
 oEhDzZ9RSL/+O4E1zXB3A8oDLTYPRjFWDu+j8La+bByLIhg5czlFQ+IocYDDx1rZh4ITZ6MwwJu
 Yrw/YJr3Zqxki98b7WJvOdE6fDBGpy84UCINKnlqENw2ukhi/AM+0NnlTbstuJZV0mkEP0ITTsX
 n4zXwtI/yG13yDdSon3bFlvgmIa4qruP1HdakSOOcRww27pBhdsaFYZfDyZm0+cO3fUCCY+ONz4
 h00DnKSaHv2O34tF6P+yiZISRodPQ8/CYPYI0ksoTnAp4LGKgX7WEkCxEwfC55Lx1DQ70MC6H0i
 EnMnnQPS0AUEI564F2dBFm9JJs73cXzC0u3mD0Rn1xwj8R28W2+hoSpW7MRntG3rhcH8bO2J5R9
 EShresD6yo4q9lgJI3nZvBoSDf8Mg8YoOeq0XRBNG5EYBif3+PTAYiWXNTwTEJLzTpP8
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr16180756a91.34.1795998496541; 
 Sun, 29 Nov 2026 16:28:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH 20/37] net/txgbe: disable unreachable code checks
Date: Sun, 29 Nov 2026 16:27:05 -0800
Message-ID: <20261130002752.2342213-21-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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

There is unreachable code in the base/ files imported from the
vendor. Disable the check for the base code only, using
base_cflags, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/txgbe/base/meson.build | 3 +++
 drivers/net/txgbe/meson.build      | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/txgbe/base/meson.build b/drivers/net/txgbe/base/meson.build
index a9a02577ce..b8cc9ce3c9 100644
--- a/drivers/net/txgbe/base/meson.build
+++ b/drivers/net/txgbe/base/meson.build
@@ -15,3 +15,6 @@ base_sources = files(
         'txgbe_e56.c',
         'txgbe_e56_bp.c',
 )
+
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
diff --git a/drivers/net/txgbe/meson.build b/drivers/net/txgbe/meson.build
index dea50bfe14..c10db31e0c 100644
--- a/drivers/net/txgbe/meson.build
+++ b/drivers/net/txgbe/meson.build
@@ -23,6 +23,7 @@ sources = files(
 
 deps += ['hash', 'security']
 
+# warnings in the base code imported from the vendor
 cflags += no_wvla_cflag
 cflags += no_shadow_cflag
 
-- 
2.53.0


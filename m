Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A173A60A381F
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us/USA12
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 47CE2402DD;
	Wed,  2 Dec 2026 18:29:09 +0100 (CET)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com
 [209.85.217.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 138BE402DD
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:29:08 +0100 (CET)
Received: by mail-vs1-f54.google.com with SMTP id
 ada2fe7eead31-7cc81984fceso5522720137.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232547; cv=none;
 d=google.com; s=arc-20260327;
 b=bZ+GlMZZPjty5n7C2/PBOFYjU4kas5aAMmKoo8pd7tlNeR7gr2+Mz97VcFmuG0NBAl
 WwITVk4Et1rV/g0Rkr20FR8xm4egNnbxnL78gqxIUUIWuDTiDzTg9gBc+kIZrDCUsFQb
 U+7FtN6Vi8EOYDxF7P3qVvGTCtBzGKQ3Wn53wzY8IMEnNokB0kV/e6717oKky7xJ1pWF
 hYOdEhY7RXoAkA9fJNyHxBx4KsneFf6hvKv+T/2PBL+AsjRP32IgVX9hkdiAHOVVh6TK
 AICJUg1/385swJlJok/od1nvvQsFzRBo0bNbinw7NpzXWjC2OOGBLLIJxaho5HtWn8cA
 OJHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=jso34S41WRbEZi18+k2AKhygmQUqaDPWjMA1V9F84cg=;
 fh=akl7JLQ2FknIMbXPabXHUJz5Wci5gp61H+FOwxUPcgs=;
 b=ojSkKe+qu3iqesLShN66QmwBncyOBzegzTFzJ6TCWd9vvMYfIJqbPawwNy6ptuzzH/
 igVxSgtSydVeo/HJWFRWFHdTF3VZfy7P9AHKV/eGWtGEU30ayaodxgURjSR8m972XMvT
 MREF6bLfCbwHdfq/Duk2TTqDs77b6xpnD9tfNfVnyXeC3iRFZetHvvtUEMzFAtvpOGm2
 ayNBwmueSEF6dVosFUfHs1mChiFxWzMBHIxmeH9BES+0ZjpU2SXbcx52hwVO3RZ4v3r5
 tECRSDGULtTH3gHitixhCEPuGZgulFScDSk21KbPqayiRPSJ1+G3krYC46htM+09xPK9
 e0oA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796232547; x=1796837347; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jso34S41WRbEZi18+k2AKhygmQUqaDPWjMA1V9F84cg=;
 b=Us/USA12EkEvLKSKoi8W13yB6MMYLV3oz1uoGZYWHaNbfLf2PrtrWsvbxUaaZsckz/
 gCxCeq3aonwIGoF3ACno5x7PSH3O4fl9LEpTPqlU655G5hRS29r8HVRHF4chrm6BXCGp
 TY4OARMtN+E5dUPUbl6L+xSnsYsAlp/B4+2m1Jroq8GOQfxJJywRT0EwcMAvqu5BOC4m
 cVMMoHxyo4t1ylWtWuO1GnJUjZl6hV4QVVon2NsSuPIemKiQmKX7raygBun9zZBiE/TH
 JciA1iHniDQ6EFh13mO4FXxadvri3rIls488aVkOQHwmg23I8APP8KofSnB3muTmTDdu
 skhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232547; x=1796837347;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jso34S41WRbEZi18+k2AKhygmQUqaDPWjMA1V9F84cg=;
 b=JotoXsAgw5I0JAmX/SHe+9Yi/6r/AxAVQpsf3/KW3n7tLp7atVemT7H9K3wSARK4v9
 nsYg3Mz7i4b2enjZEwsd+capSLaG/oqbo8IwCdL+pCz+CbpP2RACt/1xIlxLmPPGfgMm
 3xWw4mJX5ZSmJJask3rie1mz/dzSNpvAalmoKT+voE9PbI2GwJX40CRKqwe/TBw09qHl
 tkCKy59Lc4YlTJu8W74hMFrxrlEFuyLl7UbRCOXEJFppcZZnJwFFCIujJLM+lLWiD58N
 /lOPXtX+Ff7At0pCrrauiXN0Bld8Px/e7nJnJdhZ+E5+K261Mc8o8toEArsdOil0EoWz
 l5+g==
X-Gm-Message-State: APuU4Z+I5przGTzGHilfO7ShY1uLiT+QyDNi5dA7mgLlYaiVA5CHjpkb
 oG9AItL1J/CRS/Uu9pT9m/CczH2YM+RC7hd6Wp1bpsjlmp+1yUsQvNWBf8brT66Q7FqNnQccEMF
 8euCh2ROfDsJezD0sSFBQsbrE0k+vmNvW/xlJ
X-Gm-Gg: AZFdTZetm33a4JWoDGwc+HyvVeCuIdM+OIFiVMGf5V3bMpF3Jo/mu4Jdjlbqzx6qAS7
 KohehjaSYqvoMCuyMOl0AMIfF2qBwDbY++tpiG/ziYcX01Mfhs0AQe4JnMxnmg28Unl9+CyKCrY
 UONmEwBdvkXK7cU9W9kgsdIas+iAjXdCrUhAbC8QtCD3RBxKdYMgFNV2XJ96K4ctGbNF8Gv+KGL
 4BughLaEWnmnVgYFpjG8tRwmZ2MVkFRcePojcxSjtoqJJqYG6UPfqWOts/c1UskbwdCvbz+TSOJ
 M7yszYPNtXBctSyHKQMbCOclB8K85Gkqu9mBbVzBhM4Hiu7cGWEL25QqNxqQ+rqaAiMM1BVDEZN
 JRbi3pwjntxv72ET8vSKYhVbxYHNP1bUoDQFdBjQNN9BLHv57eIamdGfBuayMWj/k
X-Received: by 2002:a05:6102:4414:b0:7d0:3ed0:c61c with SMTP id
 ada2fe7eead31-7d739457f53mr23376477137.16.1796232546638; Wed, 02 Dec 2026
 09:29:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260202044841.90945-1-scott.k.mitch1@gmail.com>
 <20261201201801.23189-1-scott.k.mitch1@gmail.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B4B@smartserver.smartshare.dk>
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B4B@smartserver.smartshare.dk>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 09:28:55 -0800
X-Gm-Features: Aa3M54pMhXTh1jzUXbdFJT4ubnpNK1JLUr0UAprIUlTgj8EesqktU7wiooAbZeg
Message-ID: <CAFn2buDT_Y_C2ec4J5DwHC1EWAXDudbK3SxE5tJx5xYoKebRdQ@mail.gmail.com>
Subject: Re: [PATCH v20] eal: add may_alias to unaligned typedefs
To: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: dev@dpdk.org, Thomas Monjalon <thomas@monjalon.net>, 
 David Marchand <david.marchand@redhat.com>,
 Stephen Hemminger <stephen@networkplumber.org>, 
 Cyril Chemparathy <cchemparathy@ezchip.com>, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Morten. v21 says "may be used to", and moves the
__rte_may_alias definition up and uses it in the typedefs.

On placement: v19 put the attribute in the typedef lines
(https://patches.dpdk.org/project/dpdk/patch/20260202044841.90945-2-scott.k.mitch1@gmail.com/),
and David pointed out that checkpatch's check_aligned_attributes flags
any added line using __rte_aligned outside a struct/union
(https://mails.dpdk.org/archives/test-report/2026-February/955237.html).
Placing it next to __rte_aligned(1), or between the type and the name,
changes those lines the same way. So v21 keeps it as a leading
attribute on its own line, leaving the __rte_aligned(1) lines
unchanged:

__rte_may_alias
typedef uint64_t unaligned_uint64_t __rte_aligned(1);
I checked that the leading form takes effect with a TBAA probe (store
a float, store through the typedef, read the float back). Without
may_alias the reload is folded to a constant; with it, the reload
stays, with gcc 11 and clang 21 and 23. Alignment stays 1.

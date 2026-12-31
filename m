Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD668606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 18:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DRNllUWe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 53FC34023D;
	Thu, 31 Dec 2026 19:35:43 +0100 (CET)
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by mails.dpdk.org (Postfix) with ESMTPS id BAA2140203
 for <dev@dpdk.org>; Thu, 31 Dec 2026 19:35:41 +0100 (CET)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b9c2ca9474so3791502a91.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798742140;
 x=1799346940; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2Vbtv3/m3Abhi9cwFCmjMVJEu0pCISM6sWB4wv1i0iE=;
 b=DRNllUWeiWKMNPxuMDj9nuOX4j6qLHtJwhodBOYcxRpfOImtX116FFdkShEaT4GqxJ
 BW4JhbAd2wi6IhVO1xm26IY+UMF4aTtV00cUZRLpFJ6pXmaWOKtixz+rihAhXSmLiRX+
 SYbzkpiE5klBIMGKutHzRPqcizzUiVBLG8/oTaXrfzYNX9tJBp4lAoUyj/4vMOaSC9zw
 E4lUklkmZ6Z/hMM8lvW1ve4cW3iQjVY8vX2bC6vGmNQghqKTTg4/XnGlK2UeC/ufzYFx
 7rE28KE+smLkfBGKeBtwpBb0PueHMwbl2rVOqditdEvA4cIi4qnvGgylo0yYgu+2MB1H
 HpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798742140; x=1799346940;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2Vbtv3/m3Abhi9cwFCmjMVJEu0pCISM6sWB4wv1i0iE=;
 b=Z0bE4TGC8VKYQLCGY7u9uYEE3Q8EYLeTCAe43xsCHQsd/gch2vR1Pri6YwlyBq9Pe5
 mXVwTBAt7IVni9picC0tagk15sHBrtUdRxcbR+irvZcIOtfxnZxZKDBPcssETCKKnctU
 2A0lXvjAncEP0MZ2QxomsWmyQVubIUAZrKERn+Do1dssYhXkbQmnInatnwOsqarPsLB/
 ns2JPHgVsADEiDX/YLX2D4OAru46DsCaJAgVaVWBBxLTB48e3z6hRZVcW3PNb8KaCpJx
 AZMIT0NVQo8RQWamO/Z/kkQUDaW6iCsRHLZKwraFENak98O9uVc4RjzxkT3jkDQfvMR7
 TEww==
X-Gm-Message-State: AB4q+uFc0WFK25OeEYAGZ2b33WvpqW531ZLRplM8JuM61H9khDcHtx8v
 pn53mvV+E26/sGDguWCuhwrX8WWlQNYtYPaIXmQqJgjbxobFKWiuce2SLs7qofEbLD0=
X-Gm-Gg: AZFdTZelFahihHohQyeVsA/aWvL9Qpluudisz6baNiMv0nw3RB6ywxGH1fdys6k1Ggo
 C7wCumOwnKW7fiufb4Gp8xEzu7OrOo+ML7HJrOba/yelSFiY55wYtkGGMSMqVFX4/AVe1J3wEpq
 ZL2kA5corDNbTXzNGjLNxMqFoKr9RTnUeDXV/pFClXCEc2oiqEA7HIZ9dnAW6RHQEgC/92I+/Bg
 Wdul5tR45US7KbV/UgEn9PFoXZhZJU0F+OM5537aam5FMEN2KM6Xjvu6zzDSQ56dyqJXSlybUWH
 Sp13/04yuPjxPJfHTwE6J1kyndtkPkw51DDDU+YBuO1aMfmAYyKYlgGMt1DurHLAionu33dY9G6
 H3Vda3Q8JqltQ99ac4R+wXi5XVkV4BgTqvO1cJCn7NlfqlW36CUtY7Pyv7/uGPZ6X2vp1WTl52P
 y7JVnLwEGU43g5EtlUcfAnbVYeVbU5MEKOe1FgE4tBHzanidxbofvhIz0e4pIj1cETMmJMmKod6
 ZUZosHy9p/SA1Zb+Eq4xZLg0AhpcUD7T7AanntTQ9fheL92NEoVyDo4UzzhW782Ibd8CSFdbixi
 ChZVpqgOuAWCrG4D5P0VXSbl7hlw57Czb1ABfp31Uzy9RB7cwxWNb2xSCwtfNAKH/24EuVKRhQ+
 wo2MbxOX7By4KsZc/2sunahjADHEO1b48Zal0AQ==
X-Received: by 2002:a17:90b:448c:b0:3bb:f583:be05 with SMTP id
 98e67ed59e1d1-3bbf583ce0bmr19144397a91.40.1798742139955; 
 Thu, 31 Dec 2026 10:35:39 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm61505551a91.13.2026.12.31.10.35.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 10:35:39 -0800 (PST)
Date: Thu, 31 Dec 2026 10:35:37 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Bing Zhao <bingz@nvidia.com>
Cc: <dev@dpdk.org>, <thomas@monjalon.net>, <david.marchand@redhat.com>,
 <scott.k.mitch1@gmail.com>, <stable@dpdk.org>
Subject: Re: [PATCH] eal: restore GCC 11 pointer arithmetic macros
Message-ID: <20261231103537.094d8259@phoenix.local>
In-Reply-To: <20261231074859.97159-1-bingz@nvidia.com>
References: <20261231074859.97159-1-bingz@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 09:48:59 +0200
Bing Zhao <bingz@nvidia.com> wrote:

> GCC 11 rejects the current pointer arithmetic macros after preprocessing
> because their _Pragma expansions become #pragma directives inside nested
> statement expressions. Restore the pre-47cdad82a14e uintptr_t
> implementations for GCC 11 only. GCC 12 and later, Clang, and MSVC keep
> the unmodified upstream implementations.
> 
> Fixes: 47cdad82a14e ("eal: improve pointer add/sub/align macros")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Bing Zhao <bingz@nvidia.com>

GCC 11 is no longer supported upstream, as of July 19, 2024

I would not bother fixing DPDK

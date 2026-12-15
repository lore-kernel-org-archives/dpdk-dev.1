Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E821606A321
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NcI00APX
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2CB044021E;
	Tue, 15 Dec 2026 16:11:20 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 54194401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:11:18 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so424756b3a.3
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797347477;
 x=1797952277; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=W5lVo0mCDCoVFMvbBM3UuRuTyjBpCGPwF0ovHjQEaj4=;
 b=NcI00APXjsANEqCBvjd2ohpib+FeIIvAo6CglmY0NRlLbhwlKDJnsRhO2mVd9g0CQz
 A2mnGc7WTjytyoJM+MerEtXZ7uZvhaWzUKbTNhhfNiJgIkG+TRMVMTh2OVa77bVwGA88
 RXj2Wns5pDtp4Ukw6l1+7dbSGqw2PC9f4LePrScbviBTLjLr6s13wJ3+fJ2aszedBFT2
 xTWxPdToeRngfuRSPvawz7PKqjoBQN/iWZATdO/V2LdK/xZWVhCd4eVzsHHbKhnOfMgt
 mDNMjvDH2oiGuo92sYyi5GTPjhKK6GA87D6SxSKbazWwHtrzLajceJgajem5MOvob+dT
 Usqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347477; x=1797952277;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W5lVo0mCDCoVFMvbBM3UuRuTyjBpCGPwF0ovHjQEaj4=;
 b=JXp8MxjKE5h2pT/YiSWql6AFEi3M73p12N1x4ot+/qypzPc5QoSIvATq1DBJ4D2lBg
 NYyQ8rw2xFBCnuG39tSkcoHT/dAOuwZoTQYckY7dCNGeAgbubPl5LZZQqZ0H1OoEKPoe
 hqIQdSgEeaFFa65aX4AJgiyVjyd+Lh9wo6l1wbuGNpbzsw73TcSmLZ4L4jpUzR6HjUpQ
 pKZcYcqIyiD/GB/mKl4AI98SA3AqO1/ARkx5d9D2pWFP744JY306Nrx6O7HbUDWDIkjB
 CVYZ0Xo/IsKdu74uJ5T0Qx7lFAV/jj/wrmhMX8RTAA9kRjYmduGlFSkbCMt8kak7tuU1
 Pt0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFwfGFF1zgtMpk2jzskQR8wGj1Ljbxe2MeezbBxzuCsoO3bY2Z9sgV76xTRnnlbXfdAyAM=@dpdk.org
X-Gm-Message-State: AB4q+uE7Cv+IEbCrjzwOaRd3v70yYuNZkSB8Fo/nAKC3OBvq9OH1tFvy
 S0tF667CkZQwBVTjAuooboqHA4Rpq2FB7TKVctOMsk4Wlz6QLhMQyHUgd2DzQkBzYZ0=
X-Gm-Gg: AZFdTZdeYEMiNz96xGLCj40uhDefZ45p6QNrrQG73RPsN6xIjRlMZpx/kJA3I0aHaSh
 fegWYWaBQek4tyg9rAhenpKqxadBlasmHv+m1tKERfBD/JAxY3bu/OzPEXKcZD0rqo81KHxdrn7
 0MtNKLxTHq8FFvfaIJe27HnLJ9hKRd9Z4Rvvqc8BTVybTUJL7sKEAfMY+RP2+tD+uJiXoiHnnDZ
 PscwpsnH77MFZyylGAi7rIb+dzAgCeKmvC14yrP4RMKy9sk2KmgBjP+RrhP6tXxqZ004xDyiSxl
 cHWAqyZUbUXRzJyjAEivvuQSpwshIm/ke9EuGfON4S8TFBitrbiiSLdHvVmxMaxyz1rWzFg8R84
 uo+NN9x9j8ysKOv4aZJjnSICEFFo8sCDfjX1MLBGttHJ74BGlwJVDBKY2U6ZIFrrCZm5AxpwkzZ
 J7o+N4F1OYTB0PkLpJn7mN2AngqKlkNPxDeSH8UZlSPlEB4dRSAaqTnweaQfE+jechdfRCOS/8y
 9NCvhFMJXFbCrhODyaVN7UqkdankIPPJuZUCUAflfAEaL6liF0rKo/uZBQWdJtj+6e62fu2AQTS
 DQfOGyVqYO48NAl5W+f5ny5/NFeC2sUGndmKUYwOX1MEYSpvHaMcHVd0WbNx1vt1UpZmM/IXb0l
 i+CGKwYrTh4hKqOwc
X-Received: by 2002:a17:90b:5630:b0:3b7:e593:8b10 with SMTP id
 98e67ed59e1d1-3b931af4adcmr2189125a91.9.1797347476236; 
 Tue, 15 Dec 2026 07:11:16 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc2f8sm4621244a91.11.2026.12.15.07.11.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:11:16 -0800 (PST)
Date: Tue, 15 Dec 2026 07:11:14 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Mark Bulatov <ms.bulatov7@gmail.com>
Cc: Long Wu <long.wu@corigine.com>, Chaoyong He <chaoyong.he@corigine.com>,
 Peng Zhang <peng.zhang@corigine.com>, dev@dpdk.org, stable@dpdk.org, Alexey
 Simakov <bigalex934@gmail.com>
Subject: Re: [PATCH v2] net/nfp: fix bad copy paste
Message-ID: <20261215071114.70fc51fb@phoenix.local>
In-Reply-To: <20261214172200.5977-1-ms.bulatov7@gmail.com>
References: <20261111165515.6157-1-ms.bulatov7@gmail.com>
 <20261214172200.5977-1-ms.bulatov7@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 20:22:00 +0300
Mark Bulatov <ms.bulatov7@gmail.com> wrote:

> The nfp_net_flow_merge_ipv6() function contains two blocks: the first
> iterates over ipv6->src_ipv6_mask, and the second over ipv6->src_ipv6.
> However, in the first block, ipv6->src_ipv6 is passed as an argument
> to sizeof() instead of ipv6->src_ipv6_mask.
> 
> Fixing this by replacing ipv6->src_ipv6 with ipv6->src_ipv6_mask.
> 
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Fixes: 9f27cb889246 ("net/nfp: support IPv6 flow item")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
> v2 changes: Correction of the 'Fixes' tag

Applied to next-net, but dropped the stable cc.
This changes nothing in code and therefore putting it in LTS is just churn

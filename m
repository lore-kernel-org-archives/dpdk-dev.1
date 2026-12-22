Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C441606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KCryWgMZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 42A43401DB;
	Tue, 22 Dec 2026 18:00:49 +0100 (CET)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by mails.dpdk.org (Postfix) with ESMTPS id 5B55B401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:00:47 +0100 (CET)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f402a5e13bso6530735ad.0
 for <dev@dpdk.org>; Tue, 22 Dec 2026 09:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797958846;
 x=1798563646; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Yx8FO8Oj5czNYeqWVyyFAd5NXfnNXZ8fbG7lAA5esaw=;
 b=KCryWgMZsx96smML1X9T4zysTwtVYKRN+KQcBTdXZjChwgrPkXBTU54Epec0MxvwYX
 gQ13ViLcD/JH6Ni9Orn9UTpeQj0QikKOziHcYiXUxHhvkyTumFm05FbWupDE8QaG4ngh
 iPLy0StdA0NJYZxVVB7AhGejsfxteKHdk0FKoEJBbIn18NiMPan/CHh16Iv4v+ANO/7u
 EC5UCUnbg3RI+VjQ8j0X8eNPcT1mcLls0mTdYtlb57zBd1DS+IX6ASf+uhBOz0FT95Po
 W7iddjn7oZHHXBXr6Db52LAGn2fqVpdR6ybbZUWsjpZp8EuACrGpDv1Gh5CMeE1n3hp1
 yAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958846; x=1798563646;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yx8FO8Oj5czNYeqWVyyFAd5NXfnNXZ8fbG7lAA5esaw=;
 b=TcffS10v+fGlbzxrVvCbJkDZ9lfCujo1PDdriEfgvvmaIw0f2uNzInn94egim2pDhu
 jUmwfwJMglxKmHuTs/IZb+XXTA7TJs2564xWJZIkqhiEFbkhDO7tN2t7CylN+HYoK8O6
 l2WCTP64MxUbmkq9QnniuEy04D7D6IxeBqKKATX2ai/Ev7bGe7NPAbZGxsPIlvYvR32D
 wXufEsyP6qltW4rjra1dIAqW9SghY/YGtHKsKipJa1Sd7xZTlQM+ho4bKukErmqucpDa
 fE4HqLESBzfVpmU8CfeBhnWOjcU3/x50ByQpXsGtXmCXKOdtW2tXNoUqiN/uRf+QXPv9
 716w==
X-Gm-Message-State: AB4q+uHu6FX46emqyD7omhKcr9661/OUyKrtGJltSik2mU55tSZsIldi
 8ig8E2g3iuLwOgKd5QngoDXWmYC1c+QjzP1bI6M1/eqyqHMUtE/DTXNOMGQFH/ch+GEyhkKDC8d
 hH2O7NDE=
X-Gm-Gg: AZFdTZdMmrICx6MzOJWrJQpvCSVLOVbYdpaBJifqMpbQ8hDmvcTJ4cQOH7YNZoHANUj
 7bXEOZ23chctmLpm1LAU+MlvFh0JHwtyPAsOtD5cp/4nrQ4cw3bIZcMC02kHq/3nmYev5ir+hkq
 NFq3JR5Fyba0ncw30wd5snnLQYc8CaLui/UWAubeGl8119tvY4yURhKTy0tFdkU1RHcPXXW5zEn
 lOCHTH+8Nera5ne6kVvTBcqO7GUycESWiBRjdaFWYaNpdSBLNjWaNu2cYGNwxLVwd0kFXw3pJ27
 A4pfWySLzx80VtijaStyCyUrqbO3VX5S1Jop6Jy/gE0V3M0fN7WEnTrXGx1YJZEnLAvnC3PAgIm
 fv5U8maAbO5SC81YMWRE5f3ifn9aYcJqvDVaBGPzi7OMG5dOhiEIE7uG3iyIA35vKgyQuMROkiG
 9xIUNbdoQrgKKQPz10bPmzvnFYso1PmPkCv5tGGmP2CRViiZsbvMHpBisxfDzFtdlYusX0NQRLi
 y3YeDKpcZI68rRvUI1pu39gKMD3G/sK3Nfmm/3bNMkGjDwqPFh0ACInPOH3MrTUPY0s2y0LHIxx
 IWQRYLwhYo8BqGQi+szOhytmKov+onYmLczK/ChPL4OggqU5ZwUzktnRVQrxKJz3F26iCADnCMW
 0Y/88/rISmYyyxk/n
X-Received: by 2002:a17:902:e551:b0:2f7:41d6:7994 with SMTP id
 d9443c01a7336-2f771d4a54bmr24125015ad.6.1797958845834; 
 Tue, 22 Dec 2026 09:00:45 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19d09asm74591995ad.7.2026.12.22.09.00.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:00:45 -0800 (PST)
Date: Tue, 22 Dec 2026 09:00:42 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Roman Khromenok <roma55592@yandex.ru>
Cc: dev@dpdk.org, bruce.richardson@intel.com, konstantin.v.ananyev@yandex.ru
Subject: Re: [PATCH] build: add meson options for compile-time limits
Message-ID: <20261222090042.213c682b@phoenix.local>
In-Reply-To: <20261222161031.1013320-1-roma55592@yandex.ru>
References: <20261222161031.1013320-1-roma55592@yandex.ru>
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

On Tue, 22 Dec 2026 18:10:31 +0200
Roman Khromenok <roma55592@yandex.ru> wrote:

> Several compile-time limits are hardcoded in rte_config.h and public
> headers. Changing them currently requires editing those files on every
> DPDK update.
> 
> Add meson options max_memseg_lists, max_memseg_per_type,
> max_mem_mb_per_type, memzone_namesize, mp_max_param_len,
> ip_frag_max_frag and ip_frag_tbl_stat. Default values are unchanged.
> 
> These values are part of the ABI of a given build. Primary and
> secondary processes must use the same values.
> 
> Signed-off-by: Roman Khromenok <roma55592@yandex.ru>
> ---

Not sure about all of these.
The point of rte_config.h was to make some values hard to change
since changing them has big impact and other values are not tested.

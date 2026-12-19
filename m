Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2310606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 14:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPvlOdTG
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DA0144002B;
	Sat, 19 Dec 2026 15:49:19 +0100 (CET)
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by mails.dpdk.org (Postfix) with ESMTPS id 269A840024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 15:49:19 +0100 (CET)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-50a3033c316so1778212fac.0
 for <dev@dpdk.org>; Sat, 19 Dec 2026 06:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797691758; x=1798296558; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=21xllPMVrhs/CyFyN0dsRG8VeUgiswUoSd7mYe6gllM=;
 b=dPvlOdTGJtcHw5FGVJGGp0XWe3iZsUPHNHztyUjUw/QYNh/ye8Rd5nVn8/ihYOeuIj
 rZgDgT0vjlK+H365iGi1HxG9baB6SVURZJimEqx9ERvejpVCvbLAAq6mRQo953iD+aOf
 4jlUxgE1M+4xCvEZIh/676dGJ5vxl1G4pzo93BAiVR+fClZV+QbQTvEPaCwtmSNdCPxz
 tw+Jicb9EXrbcD9UUKTU3bKA9Y5feuG/sSrnpoOj5fYDl6YDtnUqR7kMuh8aMUTpKCdl
 BZI95UC0a7TUkbps/603KNjjLiIWTo31bvEPbdz01AP5iBHbXWdDbbN820AVbs/rkSi+
 3fBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691758; x=1798296558;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=21xllPMVrhs/CyFyN0dsRG8VeUgiswUoSd7mYe6gllM=;
 b=UiqgLoM85iOX03nIrco8cpvvzQmnv2fDhpIvQ46+KbNf+BUkIOgScErZZrTxPcfxOZ
 rLK/Q0EkYwRiKRvsU+N3rvR4nF3zrzCsnt2nhkZteG3kw5ZLZpt1RjOwjhJrRm38bkKT
 o5ZFLQQyhJp1JmdXEz1Pu1tIcfGwP5m2RbSg6K+nSYvIA69hSMcTLQJalzI8/LOtxeM1
 k7U/3vXDEn1W7niD6JSJjgniVnHtKf+JgxLx3dltOltLJz6xWRhQPYMo5qnkk6qSkh3c
 K8WD9Q3koCndTcTaAUaDKojmAT8pU0ABfCYxWH9RcUDgTwUclHItYDA88WW0fSsepQss
 1hPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHd0tx5E6Z4QH+OFCiXxVCQLsGUTtNAe28rlYyXto0n47eNxwjhtJIJGi0CXjZS8eeKsDQ=@dpdk.org
X-Gm-Message-State: AB4q+uEQ2FM0P/aN26k/HiRFnZbeMlupYz9coTV3edK5u0jS0/T7mhsZ
 qT1Fe/IpHDVgV/pSc1AQzM/jx4swMn0L15crRjcpRYAes9Jpnh1FNQ5/
X-Gm-Gg: AZFdTZdgSfLSNdGb8Yiu7MpCyfrHIZrPhuhlhwaCTulUP6o/r/09dhXxJU+gHDdY55j
 PsAou0KM3PqrbOQl48vVHQkCX+MCXmwgNX6pTbWvKnvHQhlz0lnRwOxLgZMZm/HBUAqty0Ak0GI
 RjfUgtJjaiO/Hx8ZBptFjDI27AmQXECnZEgmbfAf3McjHkbz4sl2Ws0uBSLGEhAs6UQEl09d7tY
 jgB2HPl65YIJzqPGHxIFTbqcMi4tfZFFYgWOd2mh0XNfJIXtaeySGLn117oaGsUOEUepARr7iIn
 gtuirdrUXpPck2JQMGiP5VNpojOO5Ykg+q3AnIt1ioh8GIX1QlHf3LHEKc7z2NEkKvu4bgOm4Ff
 dPHaiStsUaXddIfBC18D+XWEkDUpkmAdOznkAcOtC50c+UU8AMYPoSmw1xiCQkRKrS6f3fCMr+r
 iE+m7E2YP47ZgEglj+GbwBRDeUxv9y3FAihLU2+fc0qes4edV3HMFfNwIP6Yw+fTCQzc9IrKV+A
 4IQcnVfPLwYi76SvjNOAs0TpbdNAucq5f9OiuU7ja9kgoSu80OX2rq4ff/s5mTrWoPUx7aZwtwy
 xL2g2mnQ1AU+wt4Ae5Z/HN7USYj6jcLyW8ecEeShKocnJReackrqPlSj0BTYGlAh61mfz/by2LX
 JMN44K+Mb3hNvMgbpZg1ohR+ne0dHGEKT87W896rGdFl5cLEDiG1FgDpmGEY8yRwiMjQmmN8vvy
 z6ptE9FDmC
X-Received: by 2002:a05:6870:9107:b0:50c:7168:6bd5 with SMTP id
 586e51a60fabf-5121e80cedemr1229161fac.10.1797691757736; 
 Sat, 19 Dec 2026 06:49:17 -0800 (PST)
Received: from
 runnervmee2he.3b4wc3fagohudi4az1glf5o5me.gx.internal.cloudapp.net
 ([130.131.205.186]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512098aed69sm1893922fac.4.2026.12.19.06.49.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:49:17 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: bruce.richardson@intel.com
Cc: thomas@monjalon.net, chenbox@nvidia.com, nipun.gupta@amd.com,
 shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com, dev@dpdk.org, stephen@networkplumber.org
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Date: Sat, 19 Dec 2026 14:49:15 +0000
Message-ID: <20261219144915.2319-1-2girishkumar@gmail.com>
In-Reply-To: <ayQIW35efsTp-rcu@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
 <ayQIW35efsTp-rcu@bricha3-mobl1.ger.corp.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bruce,

Thanks for the review. I am taking care of all of your other comments
for v5 (details inline below). One open question before I send v5:
FreeBSD's kern_mmap() strips sub-page offset bits, so bit 0 (1 << 0)
never reaches nic_uio. Between keeping bit 40 and switching to
PAGE_SIZE << 4 (BAR index 16+, fits in 32 bits), do you have a
preference?

On Thu, Dec 17, 2026 at 04:05:47PM +0000, Bruce Richardson wrote:
> This sort of detail seems too low-level for a GSG. I think we need to find
> somewhere better for it. If the WC flag only really applies to one PMD,
> then maybe it should go in the docs for that PMD?

Agreed. Only ENA needs it on FreeBSD today, so v5 drops the GSG text and
documents it in the nic_uio step of ena.rst.

> As a general rule, we try to avoid using spaces for indentation. Sometimes
> they are used to align opening braces, but that doesn't seem to apply here,
> so just use double indent please.

Will do; v5 uses double-tab indents on continuation lines throughout.

> Is this setting really necessary? Is it purely for debugging purposes? It's
> not a major issue, but if there is little practical benefit to having it, I
> would tend to not support it.

It was only a debugging kill switch. v5 drops the sysctl so WC is
controlled solely by the driver's RTE_PCI_DRV_WC_ACTIVATE flag.

> While correct, I think this would be more readable (and slightly faster) to
> drop the "!sc->bar_wc[i]" check, and instead just do:
>
> 	if (paddr >= .....)
> 		return sc->bar_wc[i];

Done in v5: the loop returns immediately on finding the BAR containing
the address.

> ENOTSUP rather than EINVAL??

Yes. v5 returns ENOTSUP when a BAR is not WC-capable (or on an
unsupported architecture). Older nic_uio still returns EINVAL for the
flagged offset, so the bus falls back to uncached on either.

> Just to note that DPDK allows line lengths up to 100 characters, so feel
> free to use the extra width to cut down on line breaks.

Thanks, v5 uses the 100-column limit throughout.

> No need to make changes just for the line wrapping, which is fine in
> original code.

Right, reverted in v5.

> Is this the only place "wc" is used in the function? If so, just drop the
> var and call the macro directly here instead.

Done.

> Why not just use 1 i.e. 1 << 0, as the flag? That removes the need for any
> masking and casting in the macros, since bit 0 is valid for all int sizes,
> not just 64-bit ones, and the division operation just removes the bit
> without any masking.

I checked this in FreeBSD's kern_mmap() (sys/vm/vm_mmap.c) and verified
it live on FreeBSD 14.5: kern_mmap() strips the sub-page offset
(pageoff = pos & PAGE_MASK; pos -= pageoff;) before calling
d_mmap_single() and adds pageoff back to the returned user address. So
bit 0 never reaches nic_uio. With offset 1 (or 2*PAGE_SIZE + 1), both
upstream nic_uio and this patch succeed, map the BAR uncached, and
return a misaligned address ending in 0x001 instead of failing.

Because of that, the flag has to be a multiple of PAGE_SIZE. v5 keeps
bit 40, which fits off_t (64-bit on FreeBSD) and fails cleanly with
EINVAL on older nic_uio. A smaller alternative is PAGE_SIZE << 4 (BAR
index 16+), which fits in 32 bits and also fails with EINVAL on older
nic_uio via bar >= MAX_BARS, though it still needs one mask to decode.
Let me know if you prefer PAGE_SIZE << 4 over bit 40.

Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA5A606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6GcAdro
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 33916401C6;
	Tue, 15 Dec 2026 09:18:02 +0100 (CET)
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
 by mails.dpdk.org (Postfix) with ESMTPS id 88A69401C5
 for <dev@dpdk.org>; Tue, 15 Dec 2026 09:18:01 +0100 (CET)
Received: by mail-yx2-f1.google.com with SMTP id
 956f58d0204a3-6800aa7dbd4so175340d50.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 00:18:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322680; cv=none;
 d=google.com; s=arc-20260327;
 b=XyMefz2Hk56F0Iw1MTXaDyPhrJWUkgSnzHThz0D7sTSIZGptuZG89rTwlLDJExzo34
 i0MqBLQVf8QZ7FHQ4U+/Dk6q6w824puqPN9FQ+BslBazFmGnxFBr15uKKfoglCBrNa/+
 uT/kOymcjtWISezxuskKHcQiphMnLAr174xWHPnaB7olYpCdlwPgOGUmPZ92mT0yWFWl
 lGFK5JnvurCJX3GeJjMdSXhm57pfbKK1m3odHsH1Rc2oaOU1RWGG2qrE3NrTAm8hJIcT
 /oQfQ3tLDPBQw8cJg7zEKSbDVPRqyr3k5tgwYby7O4+ddQteprCk5QuVwCAxS9OFKqHI
 VsHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7kyrcujc7dhcQESRDWsbXX2lUjlDe07xK240LEBDHgM=;
 fh=T3m65VlOTDTUsYO07wH8eAX06bZUp8TMay3OuOwWoQA=;
 b=WjMyg2sxdSxlL2d2WVPlOJpbZF/5LmMURJe/gGIo5d47YrFoemVfcyV4LtfowYQa6W
 iW1Ixs2uaT5LjFUVdbxuQJHR3Q6gY0E4W4PmSDDtva/I3f6FPXSAFzGySxtbiDl3GJEV
 Wpi+O6cukuuPaPSkvThAYpvODM7k5Dla+s7jt4rtxJQIHWBtC1WvpU1fH5jb5o1NE5DC
 vxJGeA6ybXRn01yLsHizwYNLACffKiEsvY/q8cGgfYPZ4PaVx7LHBp0JKpYZJRlOaauX
 4AWmhwHgFm7yNdgmfM5knyOKpzXqQUHG8qcJExf/e0G7+OcfbYxtTUT9ZCIVSDcL6y/U
 8Pgg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797322680; x=1797927480; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7kyrcujc7dhcQESRDWsbXX2lUjlDe07xK240LEBDHgM=;
 b=D6GcAdro9J71fS3foesgXGifoydFlbWx83BfiBkzE9CneyvtvCfpuoE59ei8/GBWXu
 UorAmToC7Vih10W9KfGoyWCn8mwQrlp4OgzsusEM4d7x+0m+FUQ7jM48O7JtPa8E0PUF
 H++mvGwJQC68r0ES60bdMsEZwX7nzr9M0FdD79Zv+FMXuhdkP/tUd6J/P1CfYXZArgG+
 FEs015uWxosKswjxFxk1w7UXKFtBDBnqXWEWSqAyIBqUDmxj9XxqxqowsBm4gNg+Za0H
 RRBfaR/RfPBB338x3yv4xwGX4CVwXnkxxsIV6HmUlaabM/hExJM3DK6rBSh3VEjfvkug
 8K6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322680; x=1797927480;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7kyrcujc7dhcQESRDWsbXX2lUjlDe07xK240LEBDHgM=;
 b=RBBKeN0E5v4nK2rVWhVQmJXaBJ2JUKIgH3KlUVG0Rz+71GftHHXZ4vTxPCHnRiUpqa
 pn+YTHGbuIVwJQyjxrTsH71fvbgPM7ETl4cuJfDGCbOeMm3uWlXXfEaahgs6varNaWQP
 F7ekRa+g8ixd4CMyTOYRv2EMAbGkK3AuhhMO1E03J3sEtGj8YXQ+UIv+FL5RyW+ydlN5
 WV9bkbyN8ASa3khMMYQIEB1Arnu1an+6M+VXNtxB7+r9pn9kUlp7pu+VRMo46LUKJzmQ
 FYqOnLhN5hKem/H1kYIuD6zL1uDSeUEvyMHP2qHJWbWabFgCDRYGGOEh8IdAQLva0BBl
 3XXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFvGIe7TffcDspd0MJ64VdF4D3awKq/K6KeqPuxkuMFPOIQRDKYNgO5aoUWfkAPPNnAn+A=@dpdk.org
X-Gm-Message-State: AB4q+uFw7Ym2eSKT+e7/D7bcVCHoMk2/8pspXUlzGKS9vVRpwFAtlYpe
 ZfWw/BZ7vgLtYFOfgXpEo88rFMBQFjpmSuc7wWTxIXT6DVXTJH81mOH7fk6Kt1HgSDAN9pgAdOI
 ZuCyqLUC8Nvppm82EPeKw6jl9cPJlpww=
X-Gm-Gg: AZFdTZdZSDZIPFedWYFwIgv01EzLNSfmCQnA9bWHFaAoDrAsA6XJc9fH3S4PozGJI+m
 JVVaZMHniQmj6Zm9QXwisrt6CubsWAF4QLXI0oClhJLy+k905OM2laLYTQkkpHq4H3JP9m4ds7z
 jJz0WufskZgWHkZBlJH88NamtqGcJ1kvdcohdGt+9OTWKqCnEQFELmqn0/+gLHH1aNVqXlmTIeD
 T2rTI5EpMxKoYOTb3vnvYnK+xg8C7+StgDz+1dyd/RI3m45W5/b69SF+dKqEKYtVQh+pr4zmDa6
 hk4ZJzoPypIzn4sEUa2Iex95G2gX1I+uRgqWP/ShlAq3k5euM1NyeYZVdGjRrPjA+33lD9kd05F
 /kQ7v/W8Gh++Dw26FHo4izoaW58oiRkdYbf/mt5M5RU94ztEU5cPYde+/Xn5/Zr2muw2z9isx++
 9Qp/1lgh8LIlyZCT2o0o8z8Ajz6evgV6xjm6EpCTl1IEAa
X-Received: by 2002:a05:690e:804:20b0:680:95af:9bb5 with SMTP id
 956f58d0204a3-68095afa006mr269429d50.4.1797322680255; Tue, 15 Dec 2026
 00:18:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
 <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
In-Reply-To: <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
From: sugarbliss <sugarbliss1206@gmail.com>
Date: Tue, 15 Dec 2026 16:17:47 +0800
X-Gm-Features: Aa3M54qJN6QlJQeOHsUynDHuEvdz8pNiaGlu_BFXTNsdN-Kop3lnlL8O80LXejM
Message-ID: <CABXoRw_e=dO4eJvbqT=LXnQk_Y5g67XMXUvQF4pX+11WQ1TopA@mail.gmail.com>
Subject: Re: [PATCH 1/4] eal: add per-level cache line size macros
To: fengchengwen@huawei.com
Cc: mb@smartsharesystems.com, wathsala.vithanage@arm.com, 
 bruce.richardson@intel.com, thomas@monjalon.net, dev@dpdk.org, 
 david.marchand@redhat.com, olivier.matz@6wind.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chengwen,

Thanks again for suggesting the explicit L1/L2/L3 names. I initially
agreed with your proposal.

After considering Morten's follow-up, I see his point that these
macros correspond directly to the existing rte_prefetch0(),
rte_prefetch1() and rte_prefetch2() APIs. Using the same 0-based
numbering would avoid mixing 0-based and 1-based naming for closely
related interfaces.

I therefore propose keeping:
- RTE_CACHE0_LINE_SIZE for rte_prefetch0() (L1D)
- RTE_CACHE1_LINE_SIZE for rte_prefetch1() (L2)
- RTE_CACHE2_LINE_SIZE for rte_prefetch2() (L3)

I'll make the mapping explicit in the comments. The inheritance
remains unchanged: L3 defaults to RTE_CACHE_LINE_SIZE, L2 inherits L3,
and L1 inherits L2.

Would this naming be acceptable from your perspective?

Regards,
Mingyang

On Tue, 15 Dec 2026 15:22:19 +0800, fengchengwen
<fengchengwen@huawei.com> wrote:
> On 12/15/2026 9:53 AM, Mingyang Wang wrote:
> > Allow platforms to specify different cache line sizes for the levels
> > targeted by rte_prefetch0(), rte_prefetch1() and rte_prefetch2().
> >
> > Default the L3 line size to RTE_CACHE_LINE_SIZE and let each inner
> > level inherit from the next outer level unless explicitly configured.
> >
> > Suggested-by: Morten Br=C3=B8rup <mb@smartsharesystems.com>
> > Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
> > ---
> > .mailmap | 1 +
> > config/rte_config.h | 11 +++++++++++
> > 2 files changed, 12 insertions(+)
> >
> > diff --git a/.mailmap b/.mailmap
> > index a0096fb..0d0203b 100644
> > --- a/.mailmap
> > +++ b/.mailmap
> > @@ -1169,6 +1169,7 @@ Minghuan Lian <minghuan.lian@nxp.com>
> > Mingjin Ye <mingjinx.ye@intel.com>
> > Mingshan Zhang <mingshan.zhang@intel.com>
> > Mingxia Liu <mingxia.liu@intel.com>
> > +Mingyang Wang <sugarbliss1206@gmail.com>
> > Miroslaw Walukiewicz <miroslaw.walukiewicz@intel.com>
> > Mit Matelske <mit@pt.net>
> > Mitch Williams <mitch.a.williams@intel.com>
> > diff --git a/config/rte_config.h b/config/rte_config.h
> > index c2593d1..69ac3d6 100644
> > --- a/config/rte_config.h
> > +++ b/config/rte_config.h
> > @@ -39,6 +39,17 @@
> > /****** library defines ********/
> >
> > /* EAL defines */
> > +/* Line sizes for L3, L2 and L1 data prefetches, respectively. */
> > +#ifndef RTE_CACHE2_LINE_SIZE
> > +#define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
> > +#endif
> > +#ifndef RTE_CACHE1_LINE_SIZE
> > +#define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
> > +#endif
> > +#ifndef RTE_CACHE0_LINE_SIZE
> > +#define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
> > +#endif
>
> I suggest naming them starting from L1 for consistency with Linux kernel =
and existing DPDK convention (e.g. L1_CACHE_BYTES in cxgbe_compat.h).
>
> - RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
> - RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
> - RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()
>
> The inheritance rule remains the same: L3 defaults to RTE_CACHE_LINE_SIZE=
, L2 inherits L3, L1 inherits L2.
>
> Thanks
>
> > +
> > #define RTE_CACHE_GUARD_LINES 1
> > #define RTE_MAX_HEAPS 32
> > #define RTE_MAX_LCORE_VAR 131072

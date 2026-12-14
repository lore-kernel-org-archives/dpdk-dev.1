Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12819606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SysM1Tg2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C537401CD;
	Tue, 15 Dec 2026 11:20:36 +0100 (CET)
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com
 [74.125.224.139])
 by mails.dpdk.org (Postfix) with ESMTPS id E2DE7400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 15:12:50 +0100 (CET)
Received: by mail-yx2-f11.google.com with SMTP id
 956f58d0204a3-67da3aca3b8so1333993d50.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 06:12:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257570; cv=none;
 d=google.com; s=arc-20260327;
 b=chcLXwNzFgX/j1UD+KQXxtyAtfxoDUF/eFqLR5bNc+ZVb4gzZ7ez60L6oSKk+6KNkX
 MzwVJxfnTtL3O/8oXFcRBt36xsYUAkfqyxLzFnYwYRrffhQXKZJ4skfO92AK+t0JvBkJ
 5qzj8/C112BLEHvswnxysrFVk/XjqISEqFAlibgrRY2D8hm2oBtZWJUB3tNxyVW0C0R0
 pImnJchHXphAWnUQAtahXBu3+aHtI5DrpDRQhyTc9petBIE7GXalHm3HjpmJJez5DGEf
 fZnBuCX2YbbAYQrB09JFdSPPnwYAuUy/WPVNmDw03BK+LAOEXsBdVm4Dwaz5iThBVJ5s
 xG5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:references:in-reply-to:dkim-signature;
 bh=Npc4xwts4TrcJQyr0+2yrS3JyUP4PtBPBpCo1a1H0dA=;
 fh=dgvedikv7i6mfzwR6AfnX+CFYZRT+pT3s6iGXanVQ8o=;
 b=C2EhenGVUMkhGWsoUvTCgpw6slQBm3r++7QhfESl7KwzNGNr73NNNwn1vUqLFZUseQ
 /QfFNmpyxtqVHKH9vl1AQC8aNe9jy2DI8fl/KSkhZ7aEwnpxtvKxboQC7lou6PC/roNV
 l2LifzryeqUC9oWfFeEZzoP5VGtsd6PQrzvUKWUmLnZ39a1ruzKIiLRPwp420BtuMwKs
 uP7qGUztG2nHzcyFpPCkv9fzIzJ2vq9tN1zZOAckLSURF196TtispH/3/Y2bbshDjesl
 AsQxWwj0fgris1LbKVX3RNN4p5oaSViUcSzFb+iZzLtuh/quwafq52hq+1OKxfvYo8iV
 8rkw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797257570; x=1797862370; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:references:in-reply-to:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Npc4xwts4TrcJQyr0+2yrS3JyUP4PtBPBpCo1a1H0dA=;
 b=SysM1Tg2WlTXxVipAwduvO8fSc/6gxPcxKd7DOxP6kAm96qA660CbGrRcpNfq8WmCu
 klHG9IOSsJ1Mv2qGkJetedzuPipGpTAgSX6DY47JiLJRTHYZY8jJmX/KyCXjWBb8ClhH
 HJt08MSu7ERjS3TaD5ECaNiNLfQA9ymQhdF6XkSi9oFab3zqsx6IjMCSLJ6fdtzuA2Qu
 shpugdMf6VrjZ3Mk4LlnA3RfbFM+jCBrEtJvCtX8yJHvaLudzu/ILrFLVWPGRiJeBSwA
 5ADqnA8KSAXkqJD6c7GtbOBbd3PQ9sf+iqQjxP3GaUiwLcw7yYByk3lwOTYEJl8jUuHz
 gWKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797257570; x=1797862370;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:references:in-reply-to:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Npc4xwts4TrcJQyr0+2yrS3JyUP4PtBPBpCo1a1H0dA=;
 b=Jpj1Ek7y+9dg4nFmKu7ay0SXH0YAx9rcnIgatENz2tMkhtYMLgF8bvIipQ/TAjVPKm
 YM9XmT/kf/znwK3pzllIUc9CLQoBUNV5HxkX3pZpPmd5h54s5DBDmfc02R0HuA4rT2Rg
 oOcf7G4uVk7Z/wfbG0tX5s2RwQI6oflTrWSQjdWMTL0MisCKaFAqywnAPtvI8GS9vq2t
 iQPY7PIjqy3FHT0qdFdBmW5ITDzXb18Mrgv5Tz4CO2ZQOk8THxq2edj866x0MzJ4Sets
 hd9IOSAJirirWhrMRiWxfF+jd4cKWE1orjwt2xwF7eAuFU8pZZtBcQ5v36Zd0Dti3uH7
 jHPw==
X-Forwarded-Encrypted: i=1;
 AL+hErGDpiECij7DYqXAnGmY3I1i9jwtaa3LGIAnlfKcOIf9ZCPXHIKC2TcPN/Seucy73OftLcg=@dpdk.org
X-Gm-Message-State: AB4q+uGFEot1c34156zzwLu/rHdRSjz6PIypx4+UjjUS1RMnoc7G7GwY
 sanpvDAj2uu9xFRDtEBRHS1C9ifLw1pmqrv7gXpul/htMjxvxKxIPQ0rpNd446KGj8oeS2Mt4dr
 CEtX16fOBj2sQeFgqArskbJ22HfIDz8E=
X-Gm-Gg: AZFdTZcXU6KlvJzJlONgICs9BKRMUNgX6fl93VPGfqQGxU9hVGxP5Uw1ur9i3Z3FHT5
 qFBAwpD52vimDTreoAXFqkGSlC6ZeRNJYpumynkJ4q9b4Kv86RkriO2OynggV+rWZETjlQyXZdl
 I2f1CaXNPrMZm/fBROZ6IJqw4RpZ32bQU8kvn1CtE/c0eHUxWIngOLykzy7+cKfYy+E6qQxZyer
 V/edXGMUIKR2JtkzK8eJm5+56mJkeovv9KkVlqb1g4cTHYDqX6zdCqolKYxvrZ1Q4FH0azPMgQj
 1TxboMJGRYPRNaY7saSYUZJSV8GuLSiNLn9p5cuUSU/g2JcxVzza2B4f5FoIAV5OVNsh/ekRYs9
 Mt/FSNwn0Fg+02bHxDJOQA+tWAy00aSmZfhN3zYcPcKDlh3Ja9xBSlXrle1o5Om684B+aY4Dep4
 AqxHWdye19HEB6
X-Received: by 2002:a05:690e:1699:b0:67d:c7c7:f8f3 with SMTP id
 956f58d0204a3-68064511dd4mr2901177d50.40.1797257568182; Mon, 14 Dec 2026
 06:12:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 06:12:47 -0800
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
References: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: sugarbliss <sugarbliss1206@gmail.com>
Date: Mon, 14 Dec 2026 06:12:47 -0800
X-Gm-Features: Aa3M54oDT6F7s8-nGgls4r8wLYHXXz-pZL4RbU1zmCq8UK-3MUhhlc1eAci6bQ8
Message-ID: <CABXoRw9jVQfeYOG7ONjjfUsfe3faaN5Y92E8tOeJH7HKG6YTYw@mail.gmail.com>
Subject: RE: [RFC] rte_mbuf_prefetch_part2() is a no-op on Kunpeng 920 with
 RTE_CACHE_LINE_SIZE=128
To: mb@smartsharesystems.com, dev@dpdk.org
Cc: wathsala.vithanage@arm.com, bruce.richardson@intel.com, 
 thomas@monjalon.net, david.marchand@redhat.com, fengchengwen@huawei.com, 
 olivier.matz@6wind.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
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

Hi Morten,

Thanks for the detailed proposal.

The cache-level-specific line sizes with cascading defaults look like
a good approach to preserve existing behavior without introducing
runtime overhead.

I'll prepare a patch following your proposal and validate it on Kunpeng 920=
.

Thanks!

On Mon, 14 Dec 2026 13:00:39 +0100, "Morten Br=C3=B8rup"
<mb@smartsharesystems.com> wrote:
> > From: sugarbliss [mailto:sugarbliss1206@gmail.com]
> > Sent: Monday, 14 December 2026 11.15
> >
> > Hello DPDK developers,
> >
> > I would like to clarify the intended semantics of
> > rte_mbuf_prefetch_part1() and rte_mbuf_prefetch_part2() on platforms
> > where cache-line sizes differ across cache levels.
> >
> > Platform and source versions
> > ----------------------------
> >
> > - Hardware: HiSilicon Kunpeng 920 7270Z (TSV110; MIDR implementer
> > 0x48, part number 0xd01).
> > - Cache-line sizes: L1 data cache 64 bytes, L2 64 bytes, and L3
> > 128 bytes.
> > - Project source under review: DPDK 24.0-based tree. For comparison,
> > I also checked upstream v24.03, v26.11, and the current main branch
> > (27.03.0-rc0); the helper logic described below is unchanged.
> > - Build environment: openEuler 22.03 LTS SP1, GCC 10.3.1.
> > - I have not run a performance benchmark for this change. This is
> > currently a source/configuration-level observation; I cannot claim
> > a measured throughput or latency improvement or regression.
> >
> > Relevant history
> > ----------------
> >
> > The mbuf prefetch helpers were introduced in 2016 by commit
> > e89880957f47 ("mbuf: add prefetch helpers"). The commit message
> > specifically cites 128-byte cache-line architectures such as Power8
> > and explains that drivers should not assume that the second 64-byte
> > part must always be prefetched separately.
> >
> > The HiSilicon ARM configuration setting RTE_CACHE_LINE_SIZE to 128
> > was added in 2021 by commit 7cf32a22b240 ("config/arm: add Hisilicon
> > kunpeng"). The setting was added at implementer_hisilicon scope,
> > covering the Kunpeng 920 and Kunpeng 930 configurations in that patch.
> >
> > There was also an explicit discussion during the March 2021 review:
> > https://mails.dpdk.org/archives/dev/2021-March/203064.html
> >
> > In that discussion, the hardware was described as having 64-byte
> > L1/L2 cache lines and a 128-byte L3 cache line. The explanation given
> > was that RTE_CACHE_LINE_SIZE is not defined for a particular cache
> > level, and data can be prefetched into different cache levels using
> > different APIs. Therefore, the 128-byte setting should not be
> > described as an explicit L3-only setting; it is the DPDK configuration
> > value selected for the HiSilicon implementation.
> >
> > Observed behavior
> > -----------------
> >
> > On ARM64, rte_prefetch0() uses the PRFM PLDL1KEEP hint, which targets
> > the L1 data cache:
> >
> > static inline void rte_prefetch0(const volatile void *p)
> > {
> > asm volatile ("PRFM PLDL1KEEP, [%0]" : : "r" (p));
> > }
> >
> > However, rte_mbuf_prefetch_part2() is compiled as a no-op whenever
> > RTE_CACHE_LINE_SIZE is not 64:
> >
> > static inline void
> > rte_mbuf_prefetch_part2(struct rte_mbuf *m)
> > {
> > #if RTE_CACHE_LINE_SIZE =3D=3D 64
> > rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
> > #else
> > RTE_SET_USED(m);
> > #endif
> > }
> >
> > Consequently, with the HiSilicon configuration
> > (RTE_CACHE_LINE_SIZE=3D128), part2 issues no second explicit L1 prefetc=
h
> > for the next 64-byte portion of the mbuf. The question is whether the
> > single prefetch in part1 is intended to be sufficient for both
> > portions on this platform, given that its L1D line size is 64 bytes.
> >
> > Questions
> > ---------
> >
> > 1. Is the current helper intentionally assuming that
> > RTE_CACHE_LINE_SIZE matches the cache-line size of the cache level
> > targeted by rte_prefetch0()? If not, what is the intended
> > interpretation of the part1/part2 comments and behavior?
> >
> > 2. What would be the preferred way to make these helpers account for
> > the cache level they target, without introducing an inappropriate
> > assumption for generic ARM64 builds? For example, should the helper
> > use a separate L1D cache-line configuration, or should a generic
> > build choose a conservative policy or select the behavior once at
> > initialization? An unconditional second 64-byte prefetch may be
> > likely cheap but is not free on platforms with a 128-byte L1D line,
> > so I would appreciate guidance on the preferred trade-off.
> >
> > I would appreciate your feedback on the intended API semantics and
> > the most appropriate direction for a portable implementation.
>
> I propose the following approach:
>
> 1. In the CPU implementation specifications, config/$arch/meson.build, in=
 addition to 'RTE_CACHE_LINE_SIZE' (last level cache), add optional line si=
ze flags specific to the cache level:
>
> RTE_CACHE0_LINE_SIZE // L1D cache line size
> RTE_CACHE1_LINE_SIZE // L2D cache line size
> RTE_CACHE2_LINE_SIZE // L3D cache line size
>
> 2. Automatically set these values to default values, if not set in the CP=
U implementation specifications.
>
> /* 2nd level cache (L3D) line size */
> #ifndef RTE_CACHE2_LINE_SIZE
> #define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
> #endif
>
> /* 1st level cache (L2D) line size */
> #ifndef RTE_CACHE1_LINE_SIZE
> #define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
> #endif
>
> /* 0th level cache (L1D) line size */
> #ifndef RTE_CACHE0_LINE_SIZE
> #define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
> #endif
>
> 3. Update rte_mbuf_prefetch_part2() to consider the cache line size of th=
e cache level being prefetched into:
>
> static inline void
> rte_mbuf_prefetch_part2(struct rte_mbuf *m)
> {
> - #if RTE_CACHE_LINE_SIZE =3D=3D 64
> + #if RTE_CACHE_LINE0_SIZE =3D=3D 64
> rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
> #else
> RTE_SET_USED(m);
> #endif
> }
>
> 4. In the Kunpeng 920 definition, add:
> + # 128-byte cache lines for last level cache (L3D)
> ['RTE_CACHE_LINE_SIZE', 128],
> + # 64-byte cache lines for 1st level cache (L2D) and below (L1D)
> + ['RTE_CACHE_LINE1_SIZE', 64],
>
> -Morten

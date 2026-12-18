Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F26B606A680
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGF2pR0X
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3EDFA400D7;
	Fri, 18 Dec 2026 09:09:09 +0100 (CET)
Received: from mail-yx2-x07.google.com (mail-yx2-x07.google.com
 [IPv6:2607:f8b0:4864:41::7])
 by mails.dpdk.org (Postfix) with ESMTPS id 5E24F4003C
 for <dev@dpdk.org>; Fri, 18 Dec 2026 09:09:07 +0100 (CET)
Received: by mail-yx2-x07.google.com with SMTP id
 956f58d0204a3-680a7dc3eb6so592774d50.1
 for <dev@dpdk.org>; Fri, 18 Dec 2026 00:09:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797581346; cv=none;
 d=google.com; s=arc-20260327;
 b=H15almnxpiBevVqw2w9EsatRvElvhsmkJkeqt2ekVtslqI8fOiEN0hoWkIBnfY6YV2
 cafIb1WZsEzE/IhmkIgap+XaCVfHJjRfFXRVVL5NxNTvSe0pAIxoZlqA7RWWxr/dGTU9
 z/C2IOLz0F963U1R4+w325Agl96FmN7eOoXtjoh7QqZPgjRyM5tdn76LnP2A12CbMnzP
 klY/SHqNZwrKZn9C6n1oPLlBDRQ6YcNy6p3EmApRnq/rmRGrIbrgQoS5HzbxJ9R+9cjj
 ziezQ1nPcLWd/wBPkmdQolYiHSBoLRC72IGdLxDNbPqk2NmIiUU+j6C0QInOUi2JemzG
 sIWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:dkim-signature;
 bh=XuZ8Un+FXRGh4EsWL9csi3csmr2hIvFqVy+IYcMUZDw=;
 fh=uMz8KQrDD5bwj2BG3pi1cNteSKvoXtKjQV0j8A2yysQ=;
 b=meBPrqHDJ0gWDb1ZwhdhoBQOGv0yvXxlXWC+DXpsEV4nMmgaGtj77DxkTiMrgeT0B/
 L0EvATJWL5w7D+F19mDoHV4Giai5RETTGflfsE2ZUULKuJuTGbQdHJEBtWFRThk/0sMP
 r3WW9yqT3nGgF3d6/TRx/t7TuvczVYsFuxmbIn3qZBgkPXuq0qaCNLEXNIkD5YJm2FTr
 nbM6LCFQq3w1l+oq6jA4f03Zzpp2Q9kbNg1dRhJzV8eOceW93GOaeQngyugV8gOdpkJX
 goIFLPYsR0n3OoUMESmlbHsaAiq69CqTRQ27Or12lgN88uOjV6V+dKoBNLoaLHk3OTIV
 xtrg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797581346; x=1798186146; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:references
 :in-reply-to:mime-version:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XuZ8Un+FXRGh4EsWL9csi3csmr2hIvFqVy+IYcMUZDw=;
 b=MGF2pR0X7QkMQnPYiu83yedU79fkGIr09rNP5OvT6HDRgs/WuRuoP1em8TQF2tRXq+
 anwKvIDtqp9S9wRw/v9ZeKrZVvz++EvkzRnUnOZtYlPh+z1B4U1qH4Wqgd954qhfJae1
 BCvEfzGv4JyRLRHTi5b2+zmchlb8MZP3LrlSqnFpihjk38a2Z0pDOc4wyaXSAtA8nEIZ
 Szl5Fi+ArogI2E9Z20H6vWsJAVGtqohoN4g2Tmo3EZF6AxMwBXl9CUeozd2H6EUchReM
 SBOblsKaln0/4ikvY907vfWbyW8nXYUAAXpJyftlmR/MGgc7KXqQpENXziU2KJlxyxUp
 2HYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581346; x=1798186146;
 h=content-type:cc:to:subject:message-id:date:from:references
 :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XuZ8Un+FXRGh4EsWL9csi3csmr2hIvFqVy+IYcMUZDw=;
 b=ALrEF37kS/V8FuTdE8KVqL1Zd3IVTuL1ANNAgicOKS6WinxmnWyVb4YIogf4GsrrhN
 LzZkGQgDpGDDeU0c3PkmkG1YAp95Mtxq9PVtAAKRCfUGnhMse0GNfSs89qB6JxjfdsSJ
 CIgdLO83iBOMNfYh3B24dWIHtNYLKv+pAxwDBrtzv2Wdp89RX8IbViBGmRy8i+VtZ7VI
 FlOjdvQ+O5YqUgFblueLM0t4Ovu302axaCIX4lHBcHMUOj3dBS4KGFJ4zvPDRVvarRGo
 FKNWivFCnhbKZV/UYZvB3DGtPYB2IGw2G/vDvFaFfS7X1r644D03zjIKVpoI2HqAFqGV
 SllA==
X-Gm-Message-State: AB4q+uH7r/zVxjUpz3QIIMggDFJIQY6b25GnkZO6AfwiOS+qGGaccZi0
 FT3F+qMpbImnlOISgKVuVK2DvtLkGOCO9hzs6CYcV8PRi20XvvBFRBtm4eWFT4rdUB/9jvG7PVx
 zlLEAouielClHasz9SiowBggiVO27O9Srl5wD0wE=
X-Gm-Gg: AZFdTZcDNxI1bd5xvfKLlZy4uC5yeu95iukRifeLjxBV+dc5aTpZjzuIiVkm2ysSjSZ
 ZqC9oxCoOocQEVwFUSpnhDp43dQg1zqSJzTyPYqdlUmt1neVkcvobLyGOrcW2Wy42VjGM/MaMVj
 1xPVysYj+ba5uSvrhBvuKEzjxhuvf+1VUEz/pKT8rZUQaOYMKGnKDcPu2pIsxAXEqtbnb4dteXK
 TxREnNHUg0qE8nD2e3m/lvitcZDc5M6Gx+tvdFB4PAASIbpE6AtNqB5EcrEpbv7Qa0WXERHA5/e
 SgqPMgEzm5lc7czsD6sQH3L5q8KJWpyMujCAuoN1Znvbb0KT+I/LeTFunTehdL+kMOJmN96zw7r
 wu85DVQ8u3yLrWfigDr9pW1CFIuqnPsDEf10llpby1YwndMXqAgu13OUARpN/pUWgQXQu6Wa+yD
 ESKqUEyEgMqCky+gZArEe5U/pJJlBTFToKXw==
X-Received: by 2002:a05:690e:1304:b0:680:cc44:9925 with SMTP id
 956f58d0204a3-680cc449bb1mr976934d50.35.1797581345667; Fri, 18 Dec 2026
 00:09:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Fri, 18 Dec 2026 00:09:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <179739496301.1623892.10726513679133708769@163.com>
References: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
 <20261216024609.4018417-1-sugarbliss1206@gmail.com>
 <179739496301.1623892.10726513679133708769@163.com>
From: sugarbliss <sugarbliss1206@gmail.com>
X-Google-Nh-Sender: AW_J_UrQIPANvohO-iS4cXtZBF5efdtTVDbrFv1BBy1jrRvRtKvC9posN4M7L1R1rf8Mq0hEXswcWOJZcKJ0-heTD0F7dWWqD3A0z4hdQq_WdARX5emwiK80YpFA0Tqre6WFFLeCI0vsnkdowjUgeOOIGOJRWnaypemSk-XK2GYW7b-a4Q8MoQLz6rJTqY-C6lCUzl9-h4DDGwxBkHKgqK4ldiW78XPd4rWM5exgofrkrhTfUDtbYEgVcTW0lOda7bqeGA
Date: Fri, 18 Dec 2026 00:09:05 -0800
X-Gm-Features: Aa3M54qRR2lRWcikcdpjfxvefUwBMqDSTII1hgI_dwJ2XLAoitspXHpUdcIoqmY
Message-ID: <nh-7c6f66e9-8959-4554-b60c-171f254122da@google.com>
Subject: Re: [PATCH v2 0/4] mbuf: use L1D cache line size for part2 prefetch
To: tang_junfeng803@163.com
Cc: dev@dpdk.org, mb@smartsharesystems.com, fengchengwen@huawei.com, 
 bruce.richardson@intel.com, wathsala.vithanage@arm.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junfeng,

Thanks for the detailed review.

I agree that RTE_CACHE_LINE_SIZE serves two different purposes here.
It is primarily used for alignment and coherency, while
rte_mbuf_prefetch_part2() uses it to determine whether a second
prefetch is needed. This distinction is the motivation for the series.

I will spell this out in the commit message of patch 1 and add a
release notes entry for the new macros.

Your Linux references are particularly relevant. In Linux 4.18,
arm64 reverted L1_CACHE_SHIFT to 6 (64 bytes) following a
performance regression in network packet allocation [1], while
retaining a 128-byte ARCH_DMA_MINALIGN [2].

The same principle of separating the L1D line size from alignment
requirements applies here.

Regarding the global default, I would prefer to retain the cascading
defaults for backward compatibility, so that architectures with
larger L1D lines, such as POWER, preserve their existing behaviour
without requiring explicit overrides.

I agree that v2 leaves the issue unresolved for generic arm64 builds
running on systems with 64-byte L1D lines.

Looking at config/arm/meson.build, I noticed a few differences from
the platform list in your reply:

- cn10k and cn20k use implementer 0x41 and already inherit
  RTE_CACHE_LINE_SIZE = 64. Interestingly, cn10k also explicitly
  sets RTE_MEMPOOL_ALIGN to 128.
- thunderxt88, thunderxt83 and cn9k (implementer 0x43) retain a
  128-byte RTE_CACHE_LINE_SIZE. Their L1D line sizes should be
  confirmed before changing the default.
- With the two Kunpeng targets covered by v2, the other targets
  worth checking are hip10, hip12 and cobalt100, as well as the
  generic arm64 build.

Setting RTE_CACHE_L1_LINE_SIZE to 64 in flags_common could be a
reasonable alternative to cover generic and future arm64 targets,
with explicit overrides for CPUs with 128-byte L1D lines.

I would prefer setting RTE_CACHE_L1_LINE_SIZE directly rather than
RTE_CACHE_L2_LINE_SIZE, to avoid assuming a 64-byte L2 line size
across all arm64 platforms.

One consequence is that defining RTE_CACHE_L1_LINE_SIZE in
flags_common would bypass the L2-to-L1 fallback in rte_config.h
for arm64 targets. Any platform requiring a different L1D line
size would then need to override it explicitly.

Wathsala, would you prefer an arm64-wide L1D default of 64 bytes
with per-platform overrides, or keeping the current per-platform
approach?

Chengwen, do hip10 and hip12 also use 64-byte L1D and L2 cache
lines?

I also agree with changing the condition in patch 2 to

    #if RTE_CACHE_L1_LINE_SIZE < 2 * RTE_CACHE_LINE_MIN_SIZE

as this expresses more directly whether a single L1D cache line
can cover both halves of the mbuf.

Regarding L2 and L3, the three-level cascading model was originally
proposed by Morten, with the naming suggested by Chengwen and
supported by Bruce.

Morten, Chengwen, would you prefer to keep all three levels with
the cascading defaults from RTE_CACHE_LINE_SIZE, or introduce
L2/L3 only when there is a concrete consumer?

I will wait for further feedback before submitting v3.

[1] https://git.kernel.org/linus/d93277b9839b
[2] https://git.kernel.org/linus/ebc7e21e0fa2

Thanks,
Mingyang

On Wed, 16 Dec 2026 12:22:43 +0800, tang_junfeng803@163.com wrote:
> On Wed, 16 Dec 2026 at 03:46, Mingyang Wang wrote:
> > As Tang Junfeng pointed out, other Arm platforms may also have smaller
> > L1D lines. This series preserves the existing behaviour for generic
> > builds and platforms without an override. Defaulting to 64 bytes or
> > always issuing a second prefetch would add an instruction on systems
> > where one L1D line already covers the mbuf.
>
> Hi Mingyang,
>
> Four comments.
>
> 1) For most arm64 builds, the "existing behaviour" being preserved is the
>    bug.
>
> The series keeps, for every platform without an entry:
>
>     RTE_CACHE_L3_LINE_SIZE = RTE_CACHE_LINE_SIZE   (arm64: 128)
>     RTE_CACHE_L2_LINE_SIZE = RTE_CACHE_L3_LINE_SIZE
>     RTE_CACHE_L1_LINE_SIZE = RTE_CACHE_L2_LINE_SIZE
>
> so rte_mbuf_prefetch_part2() still compiles to nothing. Which platforms
> are those? In config/arm/meson.build, flags_common sets
> RTE_CACHE_LINE_SIZE to 128, and only implementer_arm (0x41), ampere
> (0x50/0xc0), ionic (0x75), phytium (0x70) and qualcomm (0x51) override it
> to 64. Everything else inherits the 128: hisilicon (0x48, including hip10
> and hip12), cavium/marvell (0x43: thunderxt88, thunderxt83, octeontx*,
> cn9k, cn10k, cn20k; only thunderx2 overrides it to 64), microsoft (0x6d,
> Cobalt 100), plus the generic build.
>
> Those cores all have 64-byte L1D lines. So the series fixes two parts out
> of many, and the cover letter's "Generic Armv8-A retains one" is exactly
> the statement that the generic arm64 build is still wrong.
>
> 2) RTE_CACHE_LINE_SIZE carries two different meanings in the tree, and
>    that is the root cause -- it may be worth spelling out in the commit
>    message of patch 1.
>
>   - an alignment / coherency unit:
>     __rte_cache_aligned, RTE_CACHE_LINE_ROUNDUP, RTE_CACHE_LINE_SIZE_LOG2,
>     the cache guard, RTE_MEMPOOL_ALIGN, rte_memcpy_64.h, and
>     mlx4_fill_tx_data_seg() (which only uses it to decide whether a
>     barrier is needed);
>   - the number of bytes a single rte_prefetch0() covers:
>
>     a grep for RTE_CACHE_LINE_SIZE shows rte_mbuf_prefetch_part2() is the
>     only user that takes it with the second meaning; every other user in
>     the tree is alignment or memory ordering.
>
> The two coincided only when the helper was added (e89880957f47, 2016):
> x86 was 64/64 and Power8 was 128/128. They diverged on arm64 for exactly
> the reason this series fixes. (I would not propose renaming
> RTE_CACHE_LINE_SIZE itself: it is used by every DPDK application.)
>
> 3) Suggested change: make the default the safe value.
>
>     #ifndef RTE_CACHE_L1_LINE_SIZE
>     #define RTE_CACHE_L1_LINE_SIZE RTE_CACHE_LINE_MIN_SIZE  /* 64 */
>     #endif
>
> Then:
>   - x86, arm64, riscv and loongarch are correct with no per-SoC entry;
>   - a platform whose L1D really is 128 bytes (POWER, see L1_CACHE_SHIFT 7
>     in arch/powerpc/include/asm/cache.h) can opt up explicitly and pays
>     one extra prefetch instruction;
>   - a platform that forgets an entry gets one redundant prefetch instead
>     of silently losing the second one. Note struct rte_mbuf is
>     __rte_cache_aligned, so on a 128-byte L1D both prefetches target the
>     same line: same line, no extra memory traffic, one instruction slot.
>
> Linux separates the same two things and takes the conservative default:
>   - arch/arm64/include/asm/cache.h hardcodes L1_CACHE_SHIFT to 6 (64 B)
>     even though the coherency line on these SoCs is 128 B;
>   - include/linux/prefetch.h derives PREFETCH_STRIDE from L1_CACHE_BYTES
>     only;
>   - SMP_CACHE_BYTES (include/vdso/cache.h) and INTERNODE_CACHE_BYTES
>     (include/linux/cache.h, commented "inter-node cacheline sizes/L3
>     cacheline size etc.") are the alignment / coherency units, and ARCH_DMA_MINALIGN(128).
>   There is no per-level prefetch line size in the kernel at all.
>
> If the per-SoC approach is kept, would it be acceptable to put the value
> in the shared arm flags instead of two SoC entries?
>
>     ['RTE_CACHE_LINE_SIZE', 128],
>     ['RTE_CACHE_L2_LINE_SIZE', 64],
>
> That covers every core listed in config/arm/meson.build at once.
>
> 4) Minor: the condition is still "== 64" while the comment says "larger
>    than 64 bytes"; and only RTE_CACHE_L1_LINE_SIZE has a consumer today,
>    so L2/L3 could wait until something reads them.
>
>     #if RTE_CACHE_L1_LINE_SIZE < 2 * RTE_CACHE_LINE_MIN_SIZE
>         /* one L1D line does not cover both 64-byte halves of the mbuf */
>
> Regards,
> Tang Junfeng

Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F81606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POEYk0lC
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DD8D040116;
	Tue, 15 Dec 2026 08:40:51 +0100 (CET)
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
 by mails.dpdk.org (Postfix) with ESMTPS id A5894400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:40:50 +0100 (CET)
Received: by mail-yx2-f6.google.com with SMTP id
 00721157ae682-8b4c97d6130so1525117b3.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:40:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797320449; cv=none;
 d=google.com; s=arc-20260327;
 b=CUwARTvpsXkJknengFbBEiYH8SWr98foH5r2xY+EZhPAISKwtmGshcABVKWKxnSALG
 spLcwfiOc/nkPbtQfH9J+R82JptMCbI6VB61b6Df5GAOde4/Tyr2J5Jq11WZ2A5ncmN0
 A8OEBpREDIWHREV6Ug71/nyJDVY2Q1wvDK835U5tCONrSsc1p5yvLyDs02DK/3lsru8I
 dqHpgp72kczq8nwcJdqH1PDhwFMTVOB7kMvLdOUJhCG3htO5FlzAvxA73VNRfz1Pv0Df
 KVIJOoSaCeaW2zJXioPnkuIw5NxHl4XkkRJRyfzeRDZ5IsSZ49NMK1mxe/IkffYn4ehn
 dqXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:references:in-reply-to:dkim-signature;
 bh=LjIC/S/A687RMbJo2/rkLNe3g6d0oJszj56CRfFFbjI=;
 fh=5XaK+pfOK0PSXHiVCRpqTxE6NQfhf43Wjg5InQY1GXA=;
 b=PQ/tTqiCrMTIzC9ubKprbfMNT+1EuIK4x5OvN75Fl8wXFLGLRoEY509549ftNAnAGf
 NvindUhkHIFdCeYsr9k4e89QwT5Ot0za2n/XB/vd1cFgBszEgh/PWYqx8iyEQP0PVaMb
 RHOgK3Q2j/EUoNkJ9rBKaclWedbuCW3cDGY24ldqYRBf+JIteGtAlkjnVdwyaVZqygTp
 ZNTilX8rp8/ZcMomuqEifyq/RMKBfTCV5PKanwsLGYIb5wJYjLO3b1TbrglC5iyjaCwB
 lr4cLu0guXm4lQ/9HAZ9xkZBJApgzjT/inznqnLfH5MYrEYAefzV2WCT/bKoGBa6FSj3
 7uxQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797320449; x=1797925249; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:references:in-reply-to:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LjIC/S/A687RMbJo2/rkLNe3g6d0oJszj56CRfFFbjI=;
 b=POEYk0lC813GkLflpO4zEd/rVeTxl2trOoWQnURaK1LwmeMyUaQ4KIezCbi7Y4s2ZR
 RfWiLbkqdDqefARa4AC7+m2/wfu2+FTfJNj1gCTXAyHFM0Z1cGr9RSBIrFOFM+UO5wJ0
 g5d2bj4X7KHRtHyxKz9Kr7PvM+lp1HkzIBZURx/yHinRPmVviA8wfYf32guohPbxZgYW
 miSk55JiRtECMlktnsdfHETWHSaBJ+bjWX261thGKnEkwCs/N6Bp4zIVmqs27+uE8nBJ
 ghfExZnWQF5NXH85X1u6FanAxWz7Culsa2SvPLu8HpNTIn2P2MQfOSLASRptjL8ImXl7
 oWpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320449; x=1797925249;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:references:in-reply-to:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LjIC/S/A687RMbJo2/rkLNe3g6d0oJszj56CRfFFbjI=;
 b=utRs9YCTgM9xUjponIRAHkaJHuid43/0NJI31F+N+PvJQG8Fs5mYutp9cbG2wMCgwR
 T9PlL8QqyTNhlcf/cC/71DF0tM22kXWGF58LPbmU7RoSJZiJ2dxehNxDerDOiML8oL6Y
 PR8khmsXpjbf1eE3sQISJxmXgAYcvzMHwmlAYy//wXGP6pS247p9bRbJKM5HpTYFruNN
 baXSwMKO5IJ3ziBtb9sTC2xxz6I/QA/VAdn9X8zT9/NTXRqnf2a8ul7pdqYXXS03O4vR
 iPUt6kIDe8mE1ij0I7imFZzT2qm3zCs/dTREZ4ElANtTlXZw4MUKve/aCMZgUdtYyFNk
 pO1w==
X-Forwarded-Encrypted: i=1;
 AL+hErGf1phf9sCXbwitHDJPGmz64v237Yh2gicBMSGToDy34jWWfjmQwXtmzNIQSmmTk0OIkXQ=@dpdk.org
X-Gm-Message-State: AB4q+uEnRElQM1XkUtei/ywg+M62UlwnwjlQwDrfTcGKzY92chrtOT7P
 DDGfYzwFIYuxy6GO6NEecpQxGVJb++r0jj06VS6hGnaiCcCmnwD6YECSTX91J5VZYFj2cVmgnjp
 mMechPMsNJLP2fM3xOf6cscv38mHto0s=
X-Gm-Gg: AZFdTZeifvbMblDEjIVR6lF5RRFDQ52PbDkHj0AiF4sWDXNE9fkod3NLE9y+1UBXLzs
 XHOUPrixM8/HnUgeKuFN4+kJQP0fAqht0i4i4EwkjFzb8qUNPFk9KUJmeNaEQSngHLImiDYz0Qz
 uNx3qm9KPjHAdHcCSG2vlLjYcAJwgzsTp9Nz6SvzmQVVs3I1yOwvF7L8eD/MPwpeu0LPOAMCKnc
 7O+gVz6CvhGzWrz/1D3jCL5FN/ehBaL+8PfhVIPxk7urKemnDqbjjLn16+XDxsQgF/i1gNmX6ej
 jZlSKx6mdPU5gSs3UwRETUiFeHyGpVU3Awy+3TDVcjAWED+8mKoDalxFJFAq0j9S/Umi5sTyM6s
 MKsaPHAMHC8u4aWXgxsVzF8OEKWXV00qIlLK3wtXyZSwnhJO8ps2pXGz0te5yGwy7O453d3u4j+
 xtNCiji+L9hUPY
X-Received: by 2002:a05:690e:118a:b0:67c:642:8f7b with SMTP id
 956f58d0204a3-68067dc658amr2798781d50.37.1797320449238; Mon, 14 Dec 2026
 23:40:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 23:40:48 -0800
In-Reply-To: <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
 <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: sugarbliss <sugarbliss1206@gmail.com>
Date: Mon, 14 Dec 2026 23:40:48 -0800
X-Gm-Features: Aa3M54rvdXhqGXBN1x5ShHJokPtHkKHDj0pRRViKGzwqb7f4LydxJ1y6msQuOGQ
Message-ID: <CABXoRw8u4=Z34J2yJKLMCR7WHxMQNzOHwvLqb3bs1U8Ayi4v4Q@mail.gmail.com>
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

Thanks for the suggestion. I agree with using the explicit L1/L2/L3
names for consistency with the Linux kernel and existing DPDK
conventions.

I'll rename the macros as follows:
- RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
- RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
- RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()

The inheritance remains unchanged: L3 defaults to RTE_CACHE_LINE_SIZE,
L2 inherits L3, and L1 inherits L2.

I'll update the patch series accordingly.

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

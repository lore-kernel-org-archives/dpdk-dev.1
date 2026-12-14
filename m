Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3C2606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8oRcJ2v
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 382CC401D9;
	Mon, 14 Dec 2026 14:52:46 +0100 (CET)
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
 by mails.dpdk.org (Postfix) with ESMTPS id 0EF0140034
 for <dev@dpdk.org>; Mon, 14 Dec 2026 11:15:09 +0100 (CET)
Received: by mail-yx2-f6.google.com with SMTP id
 956f58d0204a3-67a1a96329cso1038086d50.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 02:15:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797243308; cv=none;
 d=google.com; s=arc-20260327;
 b=oJOhveaC2G1oVibx4WVxFh+ketjAhWwKPeRtUwlxKUL7BtRis0BSOvx1o3polpKAp+
 CsI7A30Vk0jPxYyB2fDEY/8N2v7TOCjLOC2L6gBq4hKzNVBm7GzxJsi/1vjTIzKQ66vf
 wwF5wgrvE/aPlZ/OQERtXsQqjqoByK9rCDp67/jT/rPDx/uk7WgUpbsSiMorX/hggmul
 4Gpv/+Q6ZKiWOX8v9A3QX8+K/DDWUXn4KbPvCR2YPrEDFYmaZlpo/Z06vN9nE1j4gBwW
 m7/CNuyhQ5a0++ouOu5dxG6yHlOlt9A7B+Q6ecgyfPgLds//4ZbL8PlN60fbQu8zUf77
 XFBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=QWM11ydMJJ7CbphGQaLyjVWHreJpm58XSkcnZiwS3AA=;
 fh=cpVLGEkNwCWho9ATzSCiLyN3NXMUY6i/tCZQ5+kwDc0=;
 b=aPql3eF4kLpaSCcZ8aPnhlj8AssYc7wMNZR7tNG6cnhh6/4BSAdHUVoGMfYd5if37u
 Z2jGNRLNLvAXrt8n1TASeI0YVaO/ou7kDKqouy0LA/3IFwI7Z9kPxhaGfrchpmN5Hd3q
 rDO8CUcjPrQNRGq6yoSVLv9/UzJdVff9nVUfXxgMROm7yPcbXK38iOObjOxwl0l1ML9Z
 dSNAgOiOVVrSwXB4Bu5BdC8AVYIbbcalt3wWUjGmBEDgiBb7Y6wUTZ2DrdU/AdJa6+hm
 l+4Ta8sSBsypVX1/8CO4AgZzTGGUd/DP5ARotdXUzS3bZPIvBA+XRMvKnE/yI/m87FC7
 C8gg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797243308; x=1797848108; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QWM11ydMJJ7CbphGQaLyjVWHreJpm58XSkcnZiwS3AA=;
 b=s8oRcJ2vpM4n8YaV95H1hsZixkzC53QxczJfX4MPszgE7bQStYAzjn7xI0vF+QxltO
 XiyOlprLOv0tJ5QUtxx5FrAc2vfh7hQ2h4cnw8996Rnza+WaMu9twQvmmf8cIQhXNqFF
 w7Ts+x5pW0PDCvd+1iJ64jCKLCbShr/XTwACplYgTygDneAfZ+JAyZyLLKikEeOY2w78
 GrE9Zb8GtzfiSX31tw9zW9e5gyDPlG7zfH8hn/qoyuEVRSlBYgu6Ev4Vr3zcWXd8R994
 AwJMI2rBrI3q957HUY6T+VmTKdr6r0JZ+25niD1yTwaQ09j54Sh4PsrterUbuq8pQqfO
 c/Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243308; x=1797848108;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QWM11ydMJJ7CbphGQaLyjVWHreJpm58XSkcnZiwS3AA=;
 b=FewSBg1uptPvlpw7K6UA8PWcFyjsVe+TgmFumVGK2WwIX6XNu505n5NfxFUBSQ7YpE
 Aqo7SuC68H8OTq2qx2BHILBHZ6wNzSX6uoDVThhHVQPKHV8a67Jg4q7CzvDxXe2xrACs
 01tZfBkmSAP/Vh0kyr6XP+0oBAn5KC7G1nchQcPCKaU4Tco7YPwbsx4hj+wuMsNmBCup
 uKF6KZ1/Oe8b4z+8e2OKCxSFE4g6s8XKp5iYxoBf5GrHVB/GeEUJB7mYyDuKXfozILXt
 uGvclG9WGr0X7ZCC9yHxfgQzLFGKrCRTZDX3eBL7UpKvTx64KUgy0OjELTSw2t9UMZ6z
 JLmQ==
X-Gm-Message-State: AB4q+uH0cineyoN7lUNWiyroCS8QIpRd2hSBz68AFkS7jTJktYP3/jnT
 FDRyaqR2MRVWmdpNgQSKBRCrMdDSeE6wslHj+Z1SU1i3FcyU9iNEZ7NoagZm1tYFirFVwLtSJSQ
 BPt11/kQJjDX+iKrL+2SqOIWP/xGa5i+KCi7dxvs=
X-Gm-Gg: AZFdTZewOaQxuxiHFPTXGtsr32ymuxJBgOHDzTlwR0RExIYr2XCGx/trsE+iTsT/sx4
 daMvcyNzuf5OB2EKE9N8j2w3mxqWom4LotRVIp6yeaFxoTtWTM+OXSZh10ePHH6gXz8aQBU1BN+
 KdONZFt5QVddUdhAHy2xTSlQYoa4gvv6HQCINpDm1KM8OwLxUahP5N6GGyBiEyiBaJ5c8hnpVqF
 in4WMe2cSyAOPNBq4ul4/4bWyh8zjhLsO50z7MEaTzfgsW708WAGaWqCOYX0XvNiw7bV9lH8QhL
 PtrKLDLRLOh36EgaonDx+CO9VeI1JY63ODIyWCIS0fiB5AxFghbvbJa2NgTd4rk+TqpIl1pDXQh
 JCobxuuhR21xC0aaBA+KaxkMh/JwFLuxZGDvrTrDw/+mxQRsWXIrrg6wDe5zls5lmL9W1OBNeLp
 90qKbdUNGa+FOA
X-Received: by 2002:a05:690e:4147:b0:67d:c50e:566d with SMTP id
 956f58d0204a3-68067e136d0mr1968236d50.19.1797243307838; Mon, 14 Dec 2026
 02:15:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 04:15:07 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 02:13:10 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 02:10:27 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 04:01:36 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: sugarbliss <sugarbliss1206@gmail.com>
Date: Mon, 14 Dec 2026 04:15:07 -0600
X-Gm-Features: Aa3M54q4gnAMNAqDGoKpxTownOMQI8wTnsW5vMW9pPfSka3nVW0pzSjo4WIA0gc
Message-ID: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
Subject: [RFC] rte_mbuf_prefetch_part2() is a no-op on Kunpeng 920 with
 RTE_CACHE_LINE_SIZE=128
To: dev@dpdk.org
Cc: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>, 
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Bruce Richardson <bruce.richardson@intel.com>, 
 Thomas Monjalon <thomas@monjalon.net>,
 David Marchand <david.marchand@redhat.com>, 
 Xingui Yang <yangxingui@huawei.com>, Chengwen Feng <fengchengwen@huawei.com>, 
 Olivier Matz <olivier.matz@6wind.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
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

Hello DPDK developers,

I would like to clarify the intended semantics of
rte_mbuf_prefetch_part1() and rte_mbuf_prefetch_part2() on platforms
where cache-line sizes differ across cache levels.

Platform and source versions
----------------------------

- Hardware: HiSilicon Kunpeng 920 7270Z (TSV110; MIDR implementer
  0x48, part number 0xd01).
- Cache-line sizes: L1 data cache 64 bytes, L2 64 bytes, and L3
  128 bytes.
- Project source under review: DPDK 24.0-based tree. For comparison,
  I also checked upstream v24.03, v26.11, and the current main branch
  (27.03.0-rc0); the helper logic described below is unchanged.
- Build environment: openEuler 22.03 LTS SP1, GCC 10.3.1.
- I have not run a performance benchmark for this change. This is
  currently a source/configuration-level observation; I cannot claim
  a measured throughput or latency improvement or regression.

Relevant history
----------------

The mbuf prefetch helpers were introduced in 2016 by commit
e89880957f47 ("mbuf: add prefetch helpers"). The commit message
specifically cites 128-byte cache-line architectures such as Power8
and explains that drivers should not assume that the second 64-byte
part must always be prefetched separately.

The HiSilicon ARM configuration setting RTE_CACHE_LINE_SIZE to 128
was added in 2021 by commit 7cf32a22b240 ("config/arm: add Hisilicon
kunpeng"). The setting was added at implementer_hisilicon scope,
covering the Kunpeng 920 and Kunpeng 930 configurations in that patch.

There was also an explicit discussion during the March 2021 review:
https://mails.dpdk.org/archives/dev/2021-March/203064.html

In that discussion, the hardware was described as having 64-byte
L1/L2 cache lines and a 128-byte L3 cache line. The explanation given
was that RTE_CACHE_LINE_SIZE is not defined for a particular cache
level, and data can be prefetched into different cache levels using
different APIs. Therefore, the 128-byte setting should not be
described as an explicit L3-only setting; it is the DPDK configuration
value selected for the HiSilicon implementation.

Observed behavior
-----------------

On ARM64, rte_prefetch0() uses the PRFM PLDL1KEEP hint, which targets
the L1 data cache:

    static inline void rte_prefetch0(const volatile void *p)
    {
        asm volatile ("PRFM PLDL1KEEP, [%0]" : : "r" (p));
    }

However, rte_mbuf_prefetch_part2() is compiled as a no-op whenever
RTE_CACHE_LINE_SIZE is not 64:

    static inline void
    rte_mbuf_prefetch_part2(struct rte_mbuf *m)
    {
    #if RTE_CACHE_LINE_SIZE == 64
        rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
    #else
        RTE_SET_USED(m);
    #endif
    }

Consequently, with the HiSilicon configuration
(RTE_CACHE_LINE_SIZE=128), part2 issues no second explicit L1 prefetch
for the next 64-byte portion of the mbuf. The question is whether the
single prefetch in part1 is intended to be sufficient for both
portions on this platform, given that its L1D line size is 64 bytes.

Questions
---------

1. Is the current helper intentionally assuming that
   RTE_CACHE_LINE_SIZE matches the cache-line size of the cache level
   targeted by rte_prefetch0()? If not, what is the intended
   interpretation of the part1/part2 comments and behavior?

2. What would be the preferred way to make these helpers account for
   the cache level they target, without introducing an inappropriate
   assumption for generic ARM64 builds? For example, should the helper
   use a separate L1D cache-line configuration, or should a generic
   build choose a conservative policy or select the behavior once at
   initialization? An unconditional second 64-byte prefetch may be
   likely cheap but is not free on platforms with a 128-byte L1D line,
   so I would appreciate guidance on the preferred trade-off.

I would appreciate your feedback on the intended API semantics and
the most appropriate direction for a portable implementation.

Best regards

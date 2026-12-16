Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A36606A321
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 04:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RejpTRGy
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 46BC140240;
	Wed, 16 Dec 2026 05:26:16 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by mails.dpdk.org (Postfix) with ESMTPS id 0D27E40051
 for <dev@dpdk.org>; Wed, 16 Dec 2026 05:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=LxMl/52f9/uaiRIB1WliRTjsUWoA5/b1+72LwqgHdpk=;
 b=RejpTRGyWugzfHHWXrKjJjBvFPJFac8Ub0on30EKac7qE8Vsr91RUhIo7IADFI
 UdLs/Og5RFC9Z7J2sWiYdGbaEjvCr/6UfiqGdQkrUrBKamo3MKug/j+l5URTEFnT
 zgxRaKuzJEoxYAIaiacOdYthQTPvVMgN/1DFkbzi0O2Eo=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD3H0ThEiJrMrEwQA--.55089S2; 
 Wed, 16 Dec 2026 12:26:09 +0800 (CST)
From: tang_junfeng803@163.com
To: dev@dpdk.org
Cc: Mingyang Wang <sugarbliss1206@gmail.com>,
 Morten =?utf-8?q?Br=C3=B8rup?= <mb@smartsharesystems.com>,
 fengchengwen <fengchengwen@huawei.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: Re: [PATCH v2 0/4] mbuf: use L1D cache line size for part2 prefetch
Date: Wed, 16 Dec 2026 12:22:43 +0800
Message-ID: <179739496301.1623892.10726513679133708769@163.com>
In-Reply-To: <20261216024609.4018417-1-sugarbliss1206@gmail.com>
References: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
 <20261216024609.4018417-1-sugarbliss1206@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3H0ThEiJrMrEwQA--.55089S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr15Aw1ktr1fWFWxWF1fXrb_yoWrCF48pF
 ZxGw15Jr1DCw1xC3yxZF4jkw1Fvrs3J3W5Ca48GryUuw1avrnagw1kKr15ur95Aw48KrWx
 KFW29ay3uF4UW3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uga9hUUUUU=
X-CM-SenderInfo: 5wdqwsxmxqwvtqjyiji6rwjhhfrp/xtbC+QEgq2siEuEHXgAA3Q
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
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 03:46, Mingyang Wang wrote:
> As Tang Junfeng pointed out, other Arm platforms may also have smaller
> L1D lines. This series preserves the existing behaviour for generic
> builds and platforms without an override. Defaulting to 64 bytes or
> always issuing a second prefetch would add an instruction on systems
> where one L1D line already covers the mbuf.

Hi Mingyang,

Four comments.

1) For most arm64 builds, the "existing behaviour" being preserved is the
   bug.

The series keeps, for every platform without an entry:

    RTE_CACHE_L3_LINE_SIZE =3D RTE_CACHE_LINE_SIZE   (arm64: 128)
    RTE_CACHE_L2_LINE_SIZE =3D RTE_CACHE_L3_LINE_SIZE
    RTE_CACHE_L1_LINE_SIZE =3D RTE_CACHE_L2_LINE_SIZE

so rte_mbuf_prefetch_part2() still compiles to nothing. Which platforms
are those? In config/arm/meson.build, flags_common sets
RTE_CACHE_LINE_SIZE to 128, and only implementer_arm (0x41), ampere
(0x50/0xc0), ionic (0x75), phytium (0x70) and qualcomm (0x51) override it
to 64. Everything else inherits the 128: hisilicon (0x48, including hip10
and hip12), cavium/marvell (0x43: thunderxt88, thunderxt83, octeontx*,
cn9k, cn10k, cn20k; only thunderx2 overrides it to 64), microsoft (0x6d,
Cobalt 100), plus the generic build.

Those cores all have 64-byte L1D lines. So the series fixes two parts out
of many, and the cover letter's "Generic Armv8-A retains one" is exactly
the statement that the generic arm64 build is still wrong.

2) RTE_CACHE_LINE_SIZE carries two different meanings in the tree, and
   that is the root cause -- it may be worth spelling out in the commit
   message of patch 1.

  - an alignment / coherency unit:
    __rte_cache_aligned, RTE_CACHE_LINE_ROUNDUP, RTE_CACHE_LINE_SIZE_LOG2,
    the cache guard, RTE_MEMPOOL_ALIGN, rte_memcpy_64.h, and
    mlx4_fill_tx_data_seg() (which only uses it to decide whether a
    barrier is needed);
  - the number of bytes a single rte_prefetch0() covers:

    a grep for RTE_CACHE_LINE_SIZE shows rte_mbuf_prefetch_part2() is the
    only user that takes it with the second meaning; every other user in
    the tree is alignment or memory ordering.

The two coincided only when the helper was added (e89880957f47, 2016):
x86 was 64/64 and Power8 was 128/128. They diverged on arm64 for exactly
the reason this series fixes. (I would not propose renaming
RTE_CACHE_LINE_SIZE itself: it is used by every DPDK application.)

3) Suggested change: make the default the safe value.

    #ifndef RTE_CACHE_L1_LINE_SIZE
    #define RTE_CACHE_L1_LINE_SIZE RTE_CACHE_LINE_MIN_SIZE  /* 64 */
    #endif

Then:
  - x86, arm64, riscv and loongarch are correct with no per-SoC entry;
  - a platform whose L1D really is 128 bytes (POWER, see L1_CACHE_SHIFT 7
    in arch/powerpc/include/asm/cache.h) can opt up explicitly and pays
    one extra prefetch instruction;
  - a platform that forgets an entry gets one redundant prefetch instead
    of silently losing the second one. Note struct rte_mbuf is
    __rte_cache_aligned, so on a 128-byte L1D both prefetches target the
    same line: same line, no extra memory traffic, one instruction slot.

Linux separates the same two things and takes the conservative default:
  - arch/arm64/include/asm/cache.h hardcodes L1_CACHE_SHIFT to 6 (64 B)
    even though the coherency line on these SoCs is 128 B;
  - include/linux/prefetch.h derives PREFETCH_STRIDE from L1_CACHE_BYTES
    only;
  - SMP_CACHE_BYTES (include/vdso/cache.h) and INTERNODE_CACHE_BYTES
    (include/linux/cache.h, commented "inter-node cacheline sizes/L3
    cacheline size etc.") are the alignment / coherency units, and ARCH_DMA_M=
INALIGN(128).
  There is no per-level prefetch line size in the kernel at all.

If the per-SoC approach is kept, would it be acceptable to put the value
in the shared arm flags instead of two SoC entries?

    ['RTE_CACHE_LINE_SIZE', 128],
    ['RTE_CACHE_L2_LINE_SIZE', 64],

That covers every core listed in config/arm/meson.build at once.

4) Minor: the condition is still "=3D=3D 64" while the comment says "larger
   than 64 bytes"; and only RTE_CACHE_L1_LINE_SIZE has a consumer today,
   so L2/L3 could wait until something reads them.

    #if RTE_CACHE_L1_LINE_SIZE < 2 * RTE_CACHE_LINE_MIN_SIZE
        /* one L1D line does not cover both 64-byte halves of the mbuf */

Regards,
Tang Junfeng


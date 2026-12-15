Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11D6606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YJM6jYFf
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0C0AB40169;
	Tue, 15 Dec 2026 10:53:38 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by mails.dpdk.org (Postfix) with ESMTPS id 6F3C5400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 10:53:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=gazPDZiGwPyiaUI6gxfYRvPBs2wVeRumDIi+CzuHnpI=;
 b=YJM6jYFf5QpZ36yVb9sDt6afg33bvqSFWsBpATNHsSJQrqz+cIuQ6U+PHTMjcE
 tOIQUaD7gwA8rbha3YL2bPFtn41tzeCfN15UGMJBZVicyPj5dVrGYRKcHe8NWR9x
 99RJtSbFROFjQnlcbSKhJIGrB31N1nA4hH/C6mgy+khOE=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wA3_84ZDiFrzQ58Og--.4087S2; 
 Tue, 15 Dec 2026 17:53:30 +0800 (CST)
From: tang_junfeng803@163.com
To: dev@dpdk.org
Cc: Morten =?utf-8?q?Br=C3=B8rup?= <mb@smartsharesystems.com>,
 Mingyang Wang <sugarbliss1206@gmail.com>,
 fengchengwen <fengchengwen@huawei.com>
Subject: Re: [RFC] rte_mbuf_prefetch_part2() is a no-op on Kunpeng 920 with
 RTE_CACHE_LINE_SIZE=128
Date: Tue, 15 Dec 2026 17:52:05 +0800
Message-ID: <179732832502.1605148.6590959509403246825@163.com>
In-Reply-To: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
References: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wA3_84ZDiFrzQ58Og--.4087S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyrtr4UJw1fXF4rJFyDtrb_yoW5Ar1kpF
 WfGr43G3WkZ34fA3ykXr48Gw15Zrsaq3WYkrWkGr1DCwnxWr9a9rn7Kr4DZFykGr4FyrWF
 grsFvr1xua1Uu3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRzVb9UUUUU=
X-CM-SenderInfo: 5wdqwsxmxqwvtqjyiji6rwjhhfrp/xtbC+hytOWshDhwt-QAA36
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

Hello all,

I have the same observation on HiSilicon Kunpeng 920 (MIDR implementer 0x48,
part 0xd01; L1D 64 B, L2 64 B, L3 128 B) and would like to add two points to
the discussion.

First, the "level" in rte_prefetch{0,1,2}() is a prefetch API concept, not
the hardware cache hierarchy:

  rte_prefetch0() - prefetch to all cache levels
  rte_prefetch1() - prefetch to all cache levels except level 0 (L1)
  rte_prefetch2() - prefetch to all cache levels except levels 0 and 1

(doc: https://doc.dpdk.org/api/rte__prefetch_8h.html)

So "level 2" already means "L3 and above". A platform with a fourth cache
level (L4 / SLC) is covered by level 2; there is no prefetch instruction
that targets L4 specifically, so no fourth macro is needed. The set is
bounded by the API (three), not by the number of cache levels in the
silicon. That is also an argument for naming them
RTE_PREFETCH{0,1,2}_LINE_SIZE, so a reader sees "line size targeted by
rte_prefetchN()" instead of "line size of hardware cache level N".

Second, the default direction of the inheritance in the current series
leaves most arm64 SoCs broken:

  config/arm/meson.build sets RTE_CACHE_LINE_SIZE=128 in flags_common for
  all aarch64, because the L3 coherency line is 128 B. With the inner
  levels inheriting from it, every arm64 SoC whose L1D line is 64 B stays
  wrong unless its meson.build is edited:

    - HiSilicon (fixed by patches 3 and 4)
    - Marvell octeontx / cn9k / cn10k / cn20k
    - Microsoft Cobalt 100
    - any future SoC

  A platform that forgets the entry fails silently: no build error, just a
  missing prefetch.

I see two ways out, and would be happy to hear which one is preferred.

Option A: keep the configuration, but default to the safe value.

  #ifndef RTE_PREFETCH0_LINE_SIZE
  #define RTE_PREFETCH0_LINE_SIZE RTE_CACHE_LINE_MIN_SIZE
  #endif

  An unconfigured build is then correct by default; the only platform that
  could care about the extra prefetch (L1D >= 128 B, e.g. POWER) opts up
  explicitly. The condition in part2 can state the actual question, "does
  one L1D line cover both 64-byte halves of the mbuf":

  #if RTE_PREFETCH0_LINE_SIZE < 2 * RTE_CACHE_LINE_MIN_SIZE
      rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
  #else
      RTE_SET_USED(m);
  #endif

Option B: drop the knobs and always prefetch.

  rte_mbuf_prefetch_part2() has one consumer class (the chained-mbuf path
  in a few PMD Rx functions). Since struct rte_mbuf is __rte_cache_aligned,
  on a machine with a 128 B L1D line the second prefetch targets the line
  rte_mbuf_prefetch_part1() has just brought in: same line, no extra memory
  traffic, one instruction slot. An unconditional

  rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));

  fixes every L1D=64 platform by construction, needs no per-SoC meson edits
  at all, and costs nothing on 128 B L1D machines. One-line change instead
  of a new configuration surface.

Regards,
Tang Junfeng


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D60F606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fNGlD/19
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 35AA140116;
	Tue, 15 Dec 2026 08:25:03 +0100 (CET)
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com
 [113.46.200.227])
 by mails.dpdk.org (Postfix) with ESMTPS id BA9BC400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:25:01 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=c002MDDSIyciE8exItrikVTVD4VlgOlSv3VaUtZx6o4=;
 b=fNGlD/19LYP8eAYPsUbB2pyyf+HmVMTkpTnuNyFXBqY/PSZogMOPx4BImen4YPaOikS5h2O7d
 aVaIbVvZVeUh772Uluw9NaXff006HlOa0XlX9UE4TqJy8C7B1HtQw+mx/woA1czWQX8IbgMea48
 +JlCyjVaejIaNyJhWzEsfDY=
Received: from mail.maildlp.com (unknown [172.19.163.214])
 by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpT6W3BPqznTVJ;
 Tue, 15 Dec 2026 15:23:15 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id C3F204056C;
 Tue, 15 Dec 2026 15:24:55 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 15:24:55 +0800
Message-ID: <cee26452-41ae-4ba2-ab46-4babb1aa8fa1@huawei.com>
Date: Tue, 15 Dec 2026 15:24:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mbuf: use L1D cache line size for part2 prefetch
To: Mingyang Wang <sugarbliss1206@gmail.com>, <mb@smartsharesystems.com>,
 <wathsala.vithanage@arm.com>, <bruce.richardson@intel.com>,
 <thomas@monjalon.net>
CC: <dev@dpdk.org>, <david.marchand@redhat.com>, <yangxingui@huawei.com>,
 <olivier.matz@6wind.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo500009.china.huawei.com (7.202.194.199)
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mingyang,

On 12/15/2026 9:53 AM, Mingyang Wang wrote:
> On Kunpeng, rte_prefetch0() targets L1D, where cache lines are 64
> bytes. The global cache line size is 128 bytes, so the current mbuf
> helper skips the prefetch for the second 64 bytes.
> 
> Following Morten Brørup's suggestion, let each cache level inherit its
> line size from the next outer level, starting with RTE_CACHE_LINE_SIZE.
> Use the configured L1D line size in rte_mbuf_prefetch_part2().
> 
> Patch 3 configures Kunpeng 920 (0xd01). The test machine reports part
> 0xd02 (MIDR_EL1 0x480fd020), which DPDK maps to Kunpeng 930. Linux
> reports 64/64/128-byte L1D/L2/L3 lines on this machine, so patch 4
> configures that part separately.
> 
> Tested on 0xd02 with GCC 10.3.1. Calling both helpers now generates
> two PRFM PLDL1KEEP instructions for m and m + 64 in the native build.
> The Kunpeng 920 build also emits two, while generic Armv8-A retains
> one. The native mbuf size and alignment remain 128 bytes.
> Both prefetch_autotest and mbuf_autotest passed.
> 
> Mingyang Wang (4):
>   eal: add per-level cache line size macros
>   mbuf: use L1D cache line size for part2 prefetch
>   config/arm: set L2 cache line size for Kunpeng 920
>   config/arm: set L2 cache line size for Kunpeng 930

I received patches 1–3, but patch 4 is missing. Could you resend it?

Thanks

> 
>  .mailmap               |  1 +
>  config/arm/meson.build |  2 ++
>  config/rte_config.h    | 11 +++++++++++
>  lib/mbuf/rte_mbuf.h    | 11 +++++------
>  4 files changed, 19 insertions(+), 6 deletions(-)
> 


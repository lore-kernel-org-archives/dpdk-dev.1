Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E27B606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ju+mOGsb
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9C2E4401BD;
	Tue, 22 Dec 2026 01:40:44 +0100 (CET)
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com
 [113.46.200.221])
 by mails.dpdk.org (Postfix) with ESMTPS id D1300401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:40:42 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=8IqZxpaLogqBUY2IT6MARJiQmXvL1sf+3pO9KUvEn/o=;
 b=ju+mOGsbIrCB8Nz8ipOrxGzuyP8FDPJ+VHpoLFnzpOolqzSPZm8tcU29b3e1Cncq2+60jfJnB
 5ZiomFwQKo1anBYFP72ppEV8kYPooJ2z2bjZJRn5CQbIz6MY8KvtHKK7u0nQ9J1F+b3/BuMAJGo
 S25Ir1t+JvY3EJgYinxDyKo=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtbpv48qwzRhR2;
 Tue, 22 Dec 2026 08:39:03 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 0717D40561;
 Tue, 22 Dec 2026 08:40:40 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 08:40:39 +0800
Message-ID: <4fdbd0e0-e0c6-43de-a027-a28f1520a09e@huawei.com>
Date: Tue, 22 Dec 2026 08:40:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] mbuf: use L1D cache line size for part2 prefetch
To: sugarbliss <sugarbliss1206@gmail.com>, <tang_junfeng803@163.com>
CC: <dev@dpdk.org>, <mb@smartsharesystems.com>, <bruce.richardson@intel.com>, 
 <wathsala.vithanage@arm.com>
References: <CABXoRw_m9z=fzwQ=FfKPruqR1x0NvO7XX5xncd6SJJOfM+rWMQ@mail.gmail.com>
 <20261216024609.4018417-1-sugarbliss1206@gmail.com>
 <179739496301.1623892.10726513679133708769@163.com>
 <nh-7c6f66e9-8959-4554-b60c-171f254122da@google.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <nh-7c6f66e9-8959-4554-b60c-171f254122da@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/2026 4:09 PM, sugarbliss wrote:
> Hi Junfeng,
> 
> Thanks for the detailed review.
> 
> I agree that RTE_CACHE_LINE_SIZE serves two different purposes here.
> It is primarily used for alignment and coherency, while
> rte_mbuf_prefetch_part2() uses it to determine whether a second
> prefetch is needed. This distinction is the motivation for the series.
> 
> I will spell this out in the commit message of patch 1 and add a
> release notes entry for the new macros.
> 
> Your Linux references are particularly relevant. In Linux 4.18,
> arm64 reverted L1_CACHE_SHIFT to 6 (64 bytes) following a
> performance regression in network packet allocation [1], while
> retaining a 128-byte ARCH_DMA_MINALIGN [2].
> 
> The same principle of separating the L1D line size from alignment
> requirements applies here.
> 
> Regarding the global default, I would prefer to retain the cascading
> defaults for backward compatibility, so that architectures with
> larger L1D lines, such as POWER, preserve their existing behaviour
> without requiring explicit overrides.
> 
> I agree that v2 leaves the issue unresolved for generic arm64 builds
> running on systems with 64-byte L1D lines.
> 
> Looking at config/arm/meson.build, I noticed a few differences from
> the platform list in your reply:
> 
> - cn10k and cn20k use implementer 0x41 and already inherit
>   RTE_CACHE_LINE_SIZE = 64. Interestingly, cn10k also explicitly
>   sets RTE_MEMPOOL_ALIGN to 128.
> - thunderxt88, thunderxt83 and cn9k (implementer 0x43) retain a
>   128-byte RTE_CACHE_LINE_SIZE. Their L1D line sizes should be
>   confirmed before changing the default.
> - With the two Kunpeng targets covered by v2, the other targets
>   worth checking are hip10, hip12 and cobalt100, as well as the
>   generic arm64 build.
> 
> Setting RTE_CACHE_L1_LINE_SIZE to 64 in flags_common could be a
> reasonable alternative to cover generic and future arm64 targets,
> with explicit overrides for CPUs with 128-byte L1D lines.
> 
> I would prefer setting RTE_CACHE_L1_LINE_SIZE directly rather than
> RTE_CACHE_L2_LINE_SIZE, to avoid assuming a 64-byte L2 line size
> across all arm64 platforms.
> 
> One consequence is that defining RTE_CACHE_L1_LINE_SIZE in
> flags_common would bypass the L2-to-L1 fallback in rte_config.h
> for arm64 targets. Any platform requiring a different L1D line
> size would then need to override it explicitly.
> 
> Wathsala, would you prefer an arm64-wide L1D default of 64 bytes
> with per-platform overrides, or keeping the current per-platform
> approach?
> 
> Chengwen, do hip10 and hip12 also use 64-byte L1D and L2 cache
> lines?

Yes

> 
> I also agree with changing the condition in patch 2 to
> 
>     #if RTE_CACHE_L1_LINE_SIZE < 2 * RTE_CACHE_LINE_MIN_SIZE
> 
> as this expresses more directly whether a single L1D cache line
> can cover both halves of the mbuf.
> 
> Regarding L2 and L3, the three-level cascading model was originally
> proposed by Morten, with the naming suggested by Chengwen and
> supported by Bruce.
> 
> Morten, Chengwen, would you prefer to keep all three levels with
> the cascading defaults from RTE_CACHE_LINE_SIZE, or introduce
> L2/L3 only when there is a concrete consumer?

I prefer later

Thanks,
Chengwen



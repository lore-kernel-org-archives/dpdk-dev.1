Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE594606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=lLUd+jNY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1158F40116;
	Tue, 15 Dec 2026 08:22:33 +0100 (CET)
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com
 [113.46.200.219])
 by mails.dpdk.org (Postfix) with ESMTPS id 4B05B400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:22:31 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=kEDRD/6cDlEiByTXEqD5jX5r+qv5ebGIU+kBqDMu+L0=;
 b=lLUd+jNYXqWuwH6LkoWlSM4OqUeEEKwGlANmv+BHt56vveayxDsQE+upPPnLrzjAvrUoOSUlv
 qvmS7BKpxQsGj/oPMeHdNfNn4aaoMty+PPbA3k2sEzwITCcIQlwVzuYBGXMnnfjoTqWyDs7wNRx
 RQ13X3wS788SHiTc4Jrorfo=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jpT3h6Vlvz1prRC;
 Tue, 15 Dec 2026 15:20:48 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 9B116203C1;
 Tue, 15 Dec 2026 15:22:20 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 15:22:19 +0800
Message-ID: <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
Date: Tue, 15 Dec 2026 15:22:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] eal: add per-level cache line size macros
To: Mingyang Wang <sugarbliss1206@gmail.com>, <mb@smartsharesystems.com>,
 <wathsala.vithanage@arm.com>, <bruce.richardson@intel.com>,
 <thomas@monjalon.net>
CC: <dev@dpdk.org>, <david.marchand@redhat.com>, <yangxingui@huawei.com>,
 <olivier.matz@6wind.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261215015339.3359462-2-sugarbliss1206@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/2026 9:53 AM, Mingyang Wang wrote:
> Allow platforms to specify different cache line sizes for the levels
> targeted by rte_prefetch0(), rte_prefetch1() and rte_prefetch2().
> 
> Default the L3 line size to RTE_CACHE_LINE_SIZE and let each inner
> level inherit from the next outer level unless explicitly configured.
> 
> Suggested-by: Morten Brørup <mb@smartsharesystems.com>
> Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
> ---
>  .mailmap            |  1 +
>  config/rte_config.h | 11 +++++++++++
>  2 files changed, 12 insertions(+)
> 
> diff --git a/.mailmap b/.mailmap
> index a0096fb..0d0203b 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -1169,6 +1169,7 @@ Minghuan Lian <minghuan.lian@nxp.com>
>  Mingjin Ye <mingjinx.ye@intel.com>
>  Mingshan Zhang <mingshan.zhang@intel.com>
>  Mingxia Liu <mingxia.liu@intel.com>
> +Mingyang Wang <sugarbliss1206@gmail.com>
>  Miroslaw Walukiewicz <miroslaw.walukiewicz@intel.com>
>  Mit Matelske <mit@pt.net>
>  Mitch Williams <mitch.a.williams@intel.com>
> diff --git a/config/rte_config.h b/config/rte_config.h
> index c2593d1..69ac3d6 100644
> --- a/config/rte_config.h
> +++ b/config/rte_config.h
> @@ -39,6 +39,17 @@
>  /****** library defines ********/
>  
>  /* EAL defines */
> +/* Line sizes for L3, L2 and L1 data prefetches, respectively. */
> +#ifndef RTE_CACHE2_LINE_SIZE
> +#define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
> +#endif
> +#ifndef RTE_CACHE1_LINE_SIZE
> +#define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
> +#endif
> +#ifndef RTE_CACHE0_LINE_SIZE
> +#define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
> +#endif

I suggest naming them starting from L1 for consistency with Linux kernel and existing DPDK convention (e.g. L1_CACHE_BYTES in cxgbe_compat.h).

- RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
- RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
- RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()

The inheritance rule remains the same: L3 defaults to RTE_CACHE_LINE_SIZE, L2 inherits L3, L1 inherits L2.

Thanks

> +
>  #define RTE_CACHE_GUARD_LINES 1
>  #define RTE_MAX_HEAPS 32
>  #define RTE_MAX_LCORE_VAR 131072


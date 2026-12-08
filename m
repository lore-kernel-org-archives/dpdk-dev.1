Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84978606A330
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 00:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sy4Q3ygn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BFE05402A3;
	Tue,  8 Dec 2026 01:49:07 +0100 (CET)
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com
 [113.46.200.216])
 by mails.dpdk.org (Postfix) with ESMTPS id 535D840278
 for <dev@dpdk.org>; Tue,  8 Dec 2026 01:49:06 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=Z01jaIsfUVbiIO7vY4RfC7NYK71HnR2/58meHHO1WZA=;
 b=sy4Q3ygnEbvaS6O2xWoGGn/xuEIwCoYZWoa1nVtYMFOkiI5Ri0BzWiZLawdi4KHNhOj+2nyub
 1Xao3WhqF8dq3MdMW7qYGakeHE0q26qehDneO20EP6XoOgrqEIKcsIVpv7DOddoOhxZHGJH1pJM
 8zDgQDYCfNAa2lOXeHxPzhg=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jk0gZ5nvwz1T4HF;
 Tue,  8 Dec 2026 08:47:54 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id A6B554057D;
 Tue,  8 Dec 2026 08:49:02 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 08:49:02 +0800
Message-ID: <66ba0058-b29c-4315-b572-533fcdf075fb@huawei.com>
Date: Tue, 8 Dec 2026 08:49:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 9/9] power: add uncore frequency telemetry
To: Shuaisong Yang <yangshuaisong@h-partners.com>, <dev@dpdk.org>, Anatoly
 Burakov <anatoly.burakov@intel.com>, Sivaprasad Tummala
 <sivaprasad.tummala@amd.com>
CC: <liuyonglong@huawei.com>, <tangchengchang@huawei.com>, Huisong Li
 <lihuisong@huawei.com>
References: <20261202122629.3631041-1-yangshuaisong@h-partners.com>
 <20261203124721.2988238-1-yangshuaisong@h-partners.com>
 <20261203124721.2988238-10-yangshuaisong@h-partners.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261203124721.2988238-10-yangshuaisong@h-partners.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shuaisong,

On 12/3/2026 8:47 PM, Shuaisong Yang wrote:
> From: Huisong Li <lihuisong@huawei.com>
> 
> The uncore power management API exposes frequency information that is
> useful for runtime monitoring, but currently can only be queried through
> application code calling the API directly. This makes it inconvenient
> for operators to inspect uncore frequency status on a running DPDK
> application.
> 
> Add telemetry endpoints to the power library so that uncore frequency
> information can be queried externally via the standard DPDK telemetry
> interface (e.g. dpdk-telemetry tool), without writing dedicated
> application code.
> 
> Two commands are registered:
> - /power/uncore/curr_freq: returns the current frequency index for a
>   given package and die.
> - /power/uncore/avail_freqs: returns the available frequencies for a
>   given package and die.
> 
> Both commands take "pkg,die" as parameters and require the uncore power
> environment to be initialized.
> 
> Documentation is updated to describe the new telemetry commands.
> 
> Signed-off-by: Huisong Li <lihuisong@huawei.com>
> Signed-off-by: Shuaisong Yang <yangshuaisong@h-partners.com>
> ---

...

> +
> +RTE_INIT(power_uncore_init_telemetry)
> +{
> +	rte_telemetry_register_cmd("/power/uncore/curr_freq", handle_power_uncore_curr_freq,
> +			"Returns the current frequency index of an uncore domain. "
> +			"Parameters: int pkg, int die");
> +	rte_telemetry_register_cmd("/power/uncore/avail_freqs", handle_power_uncore_avail_freqs,
> +			"Returns the available frequencies of an uncore domain. "
> +			"Parameters: int pkg, int die");

How about add one endpoint to query how many pkg and die info?

Thanks

> +}


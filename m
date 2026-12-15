Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5165A606A324
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aJkedTYU
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0AA24401E1;
	Tue, 15 Dec 2026 09:08:11 +0100 (CET)
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com
 [113.46.200.221])
 by mails.dpdk.org (Postfix) with ESMTPS id C5585401D4
 for <dev@dpdk.org>; Tue, 15 Dec 2026 09:08:09 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=btUlpAlxgBDEK8sD5MIwjByl4TiXY2K023zVIVOvlFI=;
 b=aJkedTYUcbr9I0Jq2AG2P5LqnO9lJ3XFVqDC4WrRnvgt0dZWWlhbE4HBFl85jSjLdjGqjE5HO
 hF24cPfeGcf13LMQq86lcK7k/4PUUGvyUDoJV+NICEu8qt2p1bb2gv0nCSeV01Kar4du+7h5qNg
 MRp7QKx0qH6XpCeCiTvheDQ=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jpV4V6HHRzRhrV;
 Tue, 15 Dec 2026 16:06:34 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 5376540577;
 Tue, 15 Dec 2026 16:08:07 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:08:06 +0800
Message-ID: <7f6e99c8-cbd6-44fe-8fc0-0ae6615b5b71@huawei.com>
Date: Tue, 15 Dec 2026 16:08:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/19] ethdev: validate flow rule basics before calling
 driver
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Bruce Richardson <bruce.richardson@intel.com>, Ori Kam <orika@nvidia.com>, 
 Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261211183019.955767-3-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261211183019.955767-3-stephen@networkplumber.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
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

Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/12/2026 2:28 AM, Stephen Hemminger wrote:
> The ethdev layer had almost no validation of flow rules and that
> forced extra checks and potential bugs in drivers.
> 
> Do the device independent checks once in rte_flow_validate(),
> and rte_flow_create() before the rule reaches the driver:
> 
>  - attr, pattern and actions must be present
>  - item and action types must be known
>  - at least one direction attribute, unless the rule is a transfer rule
>    where ingress and egress do not apply
>  - reserved attribute bits must be zero
>  - check that pattern and action list are END terminated.
>  - add upper bounds on actions and patterns to allow for validation.
>    (see RTE_FLOW_MAX_PATTERN and RTE_FLOW_MAX_ACTION in rte_config.h)
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>


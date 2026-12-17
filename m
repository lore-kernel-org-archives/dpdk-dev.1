Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468D8606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=h-partners.com header.i=@h-partners.com header.a=rsa-sha256 header.s=dkim header.b=NeIq7pF1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DD242402C4;
	Thu, 17 Dec 2026 14:21:19 +0100 (CET)
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com
 [113.46.200.226])
 by mails.dpdk.org (Postfix) with ESMTPS id 74B3A402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 14:21:18 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=h-partners.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=Ji21t5U3Vx6srnoFunQOT3ejZk0gjRIjjzsYQ/qeiCg=;
 b=NeIq7pF1biuhOGsrQB8De0r1aZwlYS5OpzosNhEhwVVAPu70uayO+nHCJQUpDS5VV5PRTvY2M
 r212IcF3agAYCJuyK9U7ffooiJ5nFQZhaTzTub2dWLq+/1OXCwu0OyhGTruwzySRRZJFeWOgQe4
 +nt3mav8+KXRblnV7CzAMI8=
Received: from mail.maildlp.com (unknown [172.19.163.200])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jqrwk3d1tzKm4Q;
 Thu, 17 Dec 2026 21:19:34 +0800 (CST)
Received: from dggpemr100003.china.huawei.com (unknown [7.185.36.150])
 by mail.maildlp.com (Postfix) with ESMTPS id 00FA240563;
 Thu, 17 Dec 2026 21:21:09 +0800 (CST)
Received: from [10.67.121.46] (10.67.121.46) by dggpemr100003.china.huawei.com
 (7.185.36.150) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:21:08 +0800
Message-ID: <06cc1125-9e80-4615-b5d5-acbd7ac7aeed@h-partners.com>
Date: Thu, 17 Dec 2026 21:21:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/9] support uncore power management on Hisilicon
 platforms
CC: <stephen@networkplumber.org>, <tangchengchang@huawei.com>,
 <liuyonglong@huawei.com>, Anatoly Burakov <anatoly.burakov@intel.com>,
 Sivaprasad Tummala <sivaprasad.tummala@amd.com>
References: <20261216123623.3280901-1-yangshuaisong@h-partners.com>
 <20261217125950.1196893-1-yangshuaisong@h-partners.com>
Content-Language: en-GB
To: "dev@dpdk.org" <dev@dpdk.org>, Fengchengwen <fengchengwen@huawei.com>
From: Shuaisong Yang <yangshuaisong@h-partners.com>
In-Reply-To: <20261217125950.1196893-1-yangshuaisong@h-partners.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 dggpemr100003.china.huawei.com (7.185.36.150)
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

Hi all,

v6 only fixes the -Werror=format-truncation build failure reported by
the compilation CI on v5 [1]: the buffer holding the "pkg_%u_dies"
telemetry key was 16 bytes, four bytes short of the longest possible
key, so it is enlarged to 20 bytes. No functional change is
introduced; v6 is otherwise identical to v5.

Chengwen, since you acked v5 and the delta is build-only, your
Series-acked-by should still apply. Please let me know if you prefer
to re-review.

[1] https://patches.dpdk.org/project/dpdk/patch/20261216123623.3280901-10-yangshuaisong@h-partners.com/

Best regards,
Shuaisong

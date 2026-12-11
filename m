Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195DA606A336
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 09:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nl1wSz+F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A1CD4402A4;
	Fri, 11 Dec 2026 10:10:22 +0100 (CET)
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com
 [113.46.200.219])
 by mails.dpdk.org (Postfix) with ESMTPS id 1C59840285
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:10:21 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=YD/Se2WVtq5C3UVgXDeorUBev9ODo/1YFHh7h/IvfnE=;
 b=nl1wSz+FpG70fN5gm5JR2hcIM1vYf06apMpZvZXnLrGkcBPgYWt3VsDSJa/R335a5Vz/0DSTl
 2ltXSVT8iQ0jwjiV+AnE/Psp8eYTHA3XWGGVfJIO3Sf4V8I7NhqxY7rfZY6ayRfmzh+kOtbJCvf
 PnVQZXxoQSGJ+FoxgbRVYfs=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jm3f55tQNz1prPw;
 Fri, 11 Dec 2026 17:08:45 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 3481B40575;
 Fri, 11 Dec 2026 17:10:15 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:10:14 +0800
Message-ID: <7d4d4574-017a-40f3-84f1-2b05250080b1@huawei.com>
Date: Fri, 11 Dec 2026 17:10:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] ipc: check message parameter sizes at build time
To: Thomas Monjalon <thomas@monjalon.net>, <dev@dpdk.org>
CC: Hemant Agrawal <hemant.agrawal@nxp.com>, Sachin Saxena
 <sachin.saxena@nxp.com>, Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>, Kai Ji <kai.ji@intel.com>, Ciara Loftus
 <ciara.loftus@intel.com>, Maryam Tahhan <mtahhan@redhat.com>, Shai Brandes
 <shaibran@amazon.com>, Evgeny Schemeilin <evgenys@amazon.com>, Amit Bernstein
 <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>, Xingui Yang
 <yangxingui@huawei.com>, Wei Hu <weh@microsoft.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, Jakub Grajciar <jgrajcia@cisco.com>, Jie
 Liu <liujie5@linkdatatechnology.com>, Stephen Hemminger
 <stephen@networkplumber.org>, Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>, Anatoly Burakov <anatoly.burakov@intel.com>, 
 Reshma Pattan <reshma.pattan@intel.com>
References: <20261103170717.1243319-1-thomas@monjalon.net>
 <20261209160138.1144689-1-thomas@monjalon.net>
 <20261209160138.1144689-4-thomas@monjalon.net>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261209160138.1144689-4-thomas@monjalon.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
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

For hns3 part,
Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/9/2026 11:18 PM, Thomas Monjalon wrote:
> Check that each IPC parameter structure fits in rte_mp_msg.param
> by adding static asserts after message parameters definitions.
> 
> Note there is already check_input() function doing the same check at
> runtime. It is still useful in case the message is modified.
> 
> The static asserts validate any change of RTE_MP_MAX_PARAM_LEN.
> 
> Signed-off-by: Thomas Monjalon <thomas@monjalon.net>


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0192D606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=h-partners.com header.i=@h-partners.com header.a=rsa-sha256 header.s=dkim header.b=T+5OqPJy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9509240276;
	Wed,  9 Dec 2026 13:22:59 +0100 (CET)
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com
 [113.46.200.223])
 by mails.dpdk.org (Postfix) with ESMTPS id 28ECC4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:22:58 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=h-partners.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=VFbXSBqQoQgSuxIYCk2iXL5AZPN+FwZkDkIj8p/tUdg=;
 b=T+5OqPJyAcXWmrj5/6yfMccdiaFSh6FRW2PNGnSgsOAvpI75r54/Odz2C3n1nNo+jkFFuapBQ
 LBQ4MbtLIr546WFoV3v6AAL86Zp/l5SXmDkEeslveW+6Ogu2qI0kzBJIyHl0IkD2aJnfYexwgfk
 2UN3AzQM6xveJLmZ2dt8ttg=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jkw1B21PKzmV7n;
 Wed,  9 Dec 2026 20:21:18 +0800 (CST)
Received: from dggpemr100003.china.huawei.com (unknown [7.185.36.150])
 by mail.maildlp.com (Postfix) with ESMTPS id 4B17C40565;
 Wed,  9 Dec 2026 20:22:53 +0800 (CST)
Received: from [10.67.121.46] (10.67.121.46) by dggpemr100003.china.huawei.com
 (7.185.36.150) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 20:22:52 +0800
Message-ID: <c9695fce-7b33-4a00-b97d-6c9fc3bcf754@h-partners.com>
Date: Wed, 9 Dec 2026 20:22:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 9/9] power: add uncore frequency telemetry
To: fengchengwen <fengchengwen@huawei.com>, <dev@dpdk.org>, Anatoly Burakov
 <anatoly.burakov@intel.com>, Sivaprasad Tummala <sivaprasad.tummala@amd.com>
CC: <liuyonglong@huawei.com>, <tangchengchang@huawei.com>
References: <20261202122629.3631041-1-yangshuaisong@h-partners.com>
 <20261203124721.2988238-1-yangshuaisong@h-partners.com>
 <20261203124721.2988238-10-yangshuaisong@h-partners.com>
 <66ba0058-b29c-4315-b572-533fcdf075fb@huawei.com>
Content-Language: en-GB
From: Shuaisong Yang <yangshuaisong@h-partners.com>
In-Reply-To: <66ba0058-b29c-4315-b572-533fcdf075fb@huawei.com>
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

Hi Chengwen,

Thanks for the suggestion.

On 2026/12/8 8:49, fengchengwen wrote:
> How about add one endpoint to query how many pkg and die info?

Added a new /power/uncore/topology endpoint in v4, which takes no
parameters and returns the number of packages and the number of dies
on each package. So the valid pkg,die pairs for the other two commands
can be discovered via telemetry directly:

  --> /power/uncore/topology
  {"/power/uncore/topology": {"num_pkgs": 2, "0": 1, "1": 1}}

The command description and the programmer's guide are updated
accordingly.

Thanks,
Shuaisong

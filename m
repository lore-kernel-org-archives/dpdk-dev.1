Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB03A606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XW4SNfPY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2126540116;
	Tue, 15 Dec 2026 04:10:44 +0100 (CET)
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com
 [113.46.200.218])
 by mails.dpdk.org (Postfix) with ESMTPS id 058F4400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:10:42 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=efGrOx9oDVzjlGLgpT3XDiGl57OUZYNEnewB7vIv+Pc=;
 b=XW4SNfPY0JJzZGc1ub/4XD5sIL35zn5NTWxFXz20KxUh32M4Sh2nZkIN2wjdi+IcPeDzW16RU
 ug9RNLnTQDRFFN/umzqPGZGSDDrjoMR7tqnEVr87i6j241kvxJMx3eVcS+sihtYq2nKBu/gyf9B
 1olfbzP1DJbMB2hhwvdkJCI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jpMT33bRszpSvZ;
 Tue, 15 Dec 2026 11:08:55 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 0A593203C1;
 Tue, 15 Dec 2026 11:10:33 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:10:32 +0800
Message-ID: <c4173546-5fbe-4f19-a6b3-625334ccecbf@huawei.com>
Date: Tue, 15 Dec 2026 11:10:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] argparse: do not read leading zero as octal
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Bruce Richardson <bruce.richardson@intel.com>
References: <20261208212246.946406-1-stephen@networkplumber.org>
 <20261208212246.946406-6-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261208212246.946406-6-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is recommended that this restriction be added to the document.

Thanks

On 12/9/2026 5:22 AM, Stephen Hemminger wrote:
> The parsers pass base 0 to the strto*() family, which selects octal for
> a value with a leading zero. So "--count=010" was accepted as eight, and
> "--count=08" was rejected outright as an invalid octal digit.
> 
> No argument in the tree is documented as taking octal. Choose the base
> from the prefix instead, hexadecimal only for an 0x or 0X prefix and
> decimal everywhere else. "010" is now ten and "08" is now eight.
> 
> This changes what the library accepts, so it is not a candidate for
> backport. The library is still experimental.
> 
> Note the kvargs numeric helpers make the same choice for devargs, for
> the same reason. The two parsers are kept separate because argparse
> reports errors against the argument name, which kvargs cannot see.
> 
> Fixes: 31ed9f9f43bb ("argparse: parse parameters")
> Fixes: 5357c248c960 ("argparse: parse unsigned integers")
> 
> Reported-by: Bruce Richardson <bruce.richardson@intel.com>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  lib/argparse/rte_argparse.c | 30 +++++++++++++++++++++++++-----
>  1 file changed, 25 insertions(+), 5 deletions(-)


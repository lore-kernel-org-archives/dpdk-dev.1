Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638BF606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 01:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=d67YylYP
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 757B240138;
	Thu, 31 Dec 2026 02:25:27 +0100 (CET)
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com
 [113.46.200.221])
 by mails.dpdk.org (Postfix) with ESMTPS id 8BBF640117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 02:25:25 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=DGA0+YsHl8C0Q50UnFp2UQ0pkLHNfpHpN+1bXQpClPw=;
 b=d67YylYP2eF872nR3Ptf5nfaJpGGRhsQHRXuUX61L8bHMu1qctGaP2qSB6GcuCmnoC+JSGllA
 54tXR+IXTc2rSaexiBtGHYeEu41x2POJ2317GHvKlJVBKvWg2qCG/5PUzY0bbm4BYIbfIqnLGD7
 7O3OEH0oG8W3x8rNo6Htaww=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4k08N95yCzzRhWQ;
 Thu, 31 Dec 2026 09:23:37 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 8445D40587;
 Thu, 31 Dec 2026 09:25:19 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 09:25:19 +0800
Message-ID: <0d9cf0a9-ffd0-4db3-9e5a-435377dffe53@huawei.com>
Date: Thu, 31 Dec 2026 09:25:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] test/dma: fix return value of auto free test
To: Cheryl Bansal <cheryl.bansal@altera.com>, <dev@dpdk.org>
CC: <kevin.laatz@intel.com>, <bruce.richardson@intel.com>
References: <20261229081540.218927-1-cheryl.bansal@altera.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261229081540.218927-1-cheryl.bansal@altera.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/29/2026 4:15 PM, Cheryl Bansal wrote:
> test_m2d_auto_free() assigns the return value of rte_dma_copy() to ret.
> On success rte_dma_copy() returns the ring index rather than zero, so
> ret holds a non-zero value after the enqueue loop and the caller treats
> a passing run as a failure.
> 
> Check rte_dma_copy() directly instead of overwriting ret, and set
> ret = -1 only on error.
> 
> Fixes: 877cb3e37426 ("dmadev: add buffer auto free offload")
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>


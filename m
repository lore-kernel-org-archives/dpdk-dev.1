Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC2B606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 03:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T7wF5i1/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1C0FB401E6;
	Thu, 31 Dec 2026 04:10:46 +0100 (CET)
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com
 [113.46.200.219])
 by mails.dpdk.org (Postfix) with ESMTPS id E631A40117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 04:10:43 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=K+ss0k15IaBwbNlYfnMl5k+ymVzmUFoqXka6VG3DMFQ=;
 b=T7wF5i1/fPqxv7MH7cK2nzqd0lU04R2in6+8GjTDO5F1D5wa9L3gQsg+PH0A0E/4Yff9KGQPJ
 8p+8/O6Z1yumYRrt/P6SVa+Ur9pllTVhbyaHRxP/68CLBgbRs9ghK00B0395xP+y4gqOzkqd7gY
 Ej/SChEpIXJ4jIkYnpjspsQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4k0Bjl4h03z1prMf;
 Thu, 31 Dec 2026 11:08:59 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id AB77340587;
 Thu, 31 Dec 2026 11:10:40 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 11:10:40 +0800
Message-ID: <8fee0eeb-0df7-4492-b921-e926d6d2ce72@huawei.com>
Date: Thu, 31 Dec 2026 11:10:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] examples/dma: free Rx to Tx ring in all copy modes
To: Cheryl Bansal <cheryl.bansal@altera.com>, <dev@dpdk.org>
CC: <kevin.laatz@intel.com>, <bruce.richardson@intel.com>
References: <20261229081559.219296-1-cheryl.bansal@altera.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261229081559.219296-1-cheryl.bansal@altera.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/29/2026 4:15 PM, Cheryl Bansal wrote:
> assign_rings() creates a ring for each port regardless of the copy mode,
> but the ring is freed only in software copy mode, so it is leaked when
> DMA copy mode is used.
> 
> Free the ring for every port at exit.
> 
> Fixes: 81ce0906ea2a ("examples/ioat: use always same lcore for enqueue/dequeue")
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>


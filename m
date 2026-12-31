Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57814606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 03:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F2W1P5GZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 01A40401E6;
	Thu, 31 Dec 2026 04:08:05 +0100 (CET)
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com
 [113.46.200.219])
 by mails.dpdk.org (Postfix) with ESMTPS id 286F540117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 04:08:04 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=uC6OnGNIkQ/BmJk9TkK22o6aXC5WJk4/xAqvAgCe3Ak=;
 b=F2W1P5GZGMbShN7frF1lSrhzI2zcCRNXcPoMsV9MjYR9Ae2ej8sWMTof29Mgf2zOS3Rnpoi67
 nAWvBXZjDUM3EPu+oPqanwMccC/P0xPyOHj3YUo6FWzI4RGNg3OhNzmF1fjJQg7Pn04hOs+FiYo
 iss+2lVXkecHsKLh+2Hb5+Y=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4k0Bfg2Q7Nz1prQK;
 Thu, 31 Dec 2026 11:06:19 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 5FF94202E6;
 Thu, 31 Dec 2026 11:08:00 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 11:07:59 +0800
Message-ID: <1ed4cec9-5e63-469d-a252-802ff3a76ab5@huawei.com>
Date: Thu, 31 Dec 2026 11:07:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] app/dma-perf: free operation buffer on teardown
To: Cheryl Bansal <cheryl.bansal@altera.com>, <dev@dpdk.org>
CC: <honest.jiang@foxmail.com>
References: <20261229081549.218997-1-cheryl.bansal@altera.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261229081549.218997-1-cheryl.bansal@altera.com>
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
> setup_memory_env() allocates the rte_dma_op structures as one block
> and stores pointers into it in the dma_ops array. teardown_memory_env()
> frees only the pointer array, so the block itself is leaked on every
> test run that uses operations.
> 
> Free the first entry, which points to the start of the block, before
> freeing the array.
> 
> Fixes: e1bfc8d5b89b ("app/dma-perf: measure enqueue/dequeue operations")
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>


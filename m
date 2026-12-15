Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CAF606A322
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oTw+xTUn
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B8B36401C5;
	Tue, 15 Dec 2026 09:06:14 +0100 (CET)
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com
 [113.46.200.222])
 by mails.dpdk.org (Postfix) with ESMTPS id 1FEE140169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 09:06:12 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=u8cPcmV3gid4/9dy/3k8OXlUwannQYoyrIa9Fqe3AqY=;
 b=oTw+xTUnNxsOo9+aduTK2KDA4Jp4zhXxMSGWFcqwTh6rAsqvJFuBR6GTfG/N3eKxhM1Q7IFSN
 2F0eSqYXd1Ba2bEJvl16PB0UfKTPYGjYAGNZncgG0XwJl7JI5ymHMhZF4b2dmLjs5NUNlbtLjfi
 UfrrmuBPhV1T1OgxEsT6bKE=
Received: from mail.maildlp.com (unknown [172.19.163.214])
 by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jpV263jx6zLlrZ;
 Tue, 15 Dec 2026 16:04:30 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id B1BE84056C;
 Tue, 15 Dec 2026 16:06:08 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:06:08 +0800
Message-ID: <ac64232b-4af4-4680-9af7-de292c5beaf9@huawei.com>
Date: Tue, 15 Dec 2026 16:06:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/19] ethdev: mark flow error reporting as cold
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Ori Kam <orika@nvidia.com>, Thomas Monjalon <thomas@monjalon.net>, Andrew
 Rybchenko <andrew.rybchenko@oktetlabs.ru>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261211183019.955767-2-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261211183019.955767-2-stephen@networkplumber.org>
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
> rte_flow_error_set() is only called when a rule is rejected, and there
> are over three thousand such calls in the tree. Marking it cold lets
> the compiler lay out every one of those branches out of line, without
> each caller having to say unlikely() at the test.
> 
> rte_log() is already marked this way for the same reason.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>


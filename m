Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0048606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 00:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JN/ZhPRt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AFAB1402A3;
	Tue,  8 Dec 2026 01:31:11 +0100 (CET)
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com
 [113.46.200.227])
 by mails.dpdk.org (Postfix) with ESMTPS id 9502A40278
 for <dev@dpdk.org>; Tue,  8 Dec 2026 01:31:10 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=V2HaLNFGYGkkwQyo/rbb7TlMhH+NvTqRZh21zrXTN7k=;
 b=JN/ZhPRtftpwc9J3Ox0kgfYolZvYQZ5biWTV6deneAuwiqpMEqhem5v+sXEKlx0Zatrmy7PJJ
 rJu5NL6w1hCVW0vPUescGqG01drwX8j1xb8J+nNBdEcmOsMlQKufOQh8zkOW3tWWQDfE7wLJk/v
 CaBW0phUwTWIxbn1J9IHFuc=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jk0HP6RcMznTWL;
 Tue,  8 Dec 2026 08:30:25 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 9300E40565;
 Tue,  8 Dec 2026 08:31:07 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 08:31:07 +0800
Message-ID: <c57242d6-e138-4370-b399-add749562ac4@huawei.com>
Date: Tue, 8 Dec 2026 08:31:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 45/68] net/hns3: use kvargs numeric helpers
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Xingui Yang <yangxingui@huawei.com>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-46-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261205205221.1131118-46-stephen@networkplumber.org>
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

Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/6/2026 4:50 AM, Stephen Hemminger wrote:
> hns3_parse_mbx_time_limit() checks neither errno nor the end pointer, so
> a malformed value such as "abc" is taken as zero and then silently
> ignored by the range test that follows.
> 
> The range test is now part of the conversion, which keeps the existing
> behaviour of leaving the default in place when the value is out of
> range.
> 
> The device capability mask parser is converted separately, later in this
> series, since it needs the hexadecimal handler rather than a decimal one.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>


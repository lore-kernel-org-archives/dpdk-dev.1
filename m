Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64064606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aEJpUOyK
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E73EC40116;
	Tue, 15 Dec 2026 04:13:40 +0100 (CET)
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com
 [113.46.200.225])
 by mails.dpdk.org (Postfix) with ESMTPS id 276A2400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:13:39 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=gklstd8aNopCCjnmA9t+PuErpkUzvYUtlhuk0UQ14Rg=;
 b=aEJpUOyKn6ZqlmtaV/+qlLj+/RgrmTalMTkyiwurNoO4Td7e5F6ukvbsHlQbUb5dX/2aK87JF
 ZmhtOkuRvJbbns8DlyaceBbIJJvZXCf60VRBzBEdUd8EG/fgj5nMlETioQ+NLD+EBdoceltRB3y
 SdJbM/xfUN8/iv5o5Ke+1mQ=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jpMXg68xcz1K9Bd;
 Tue, 15 Dec 2026 11:12:03 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 674B640565;
 Tue, 15 Dec 2026 11:13:35 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:13:35 +0800
Message-ID: <9f0e34f5-707f-43d9-a8f9-b677c8e397f0@huawei.com>
Date: Tue, 15 Dec 2026 11:13:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] test/argparse: add numeric parsing cases
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
References: <20261208212246.946406-1-stephen@networkplumber.org>
 <20261208212246.946406-7-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261208212246.946406-7-stephen@networkplumber.org>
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

On 12/9/2026 5:22 AM, Stephen Hemminger wrote:
> The existing cases cover out of range and trailing garbage values. Add
> the ones which were accepted when they should not have been: an empty
> or blank value, a negative value for an unsigned type, and a leading
> zero read as octal. Also check that a signed type still takes a
> negative, that 0x and a leading plus still work, and that a rejected
> int leaves the caller's variable untouched.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  app/test/test_argparse.c | 71 ++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 71 insertions(+)
> 
> diff --git a/app/test/test_argparse.c b/app/test/test_argparse.c
> index fdc6dd113c..41998e79f3 100644
> --- a/app/test/test_argparse.c
> +++ b/app/test/test_argparse.c
> @@ -1076,6 +1076,76 @@ test_argparse_parse_type(void)
>  	return 0;
>  }
>  
> +static int
> +test_argparse_parse_type_numeric(void)
> +{
> +	char *str_empty = test_strdup("");
> +	char *str_blank = test_strdup("  ");
> +	char *str_negative = test_strdup("-1");
> +	char *str_leading_zero = test_strdup("010");
> +	char *str_eight = test_strdup("08");
> +	char *str_hex = test_strdup("0x10");
> +	char *str_plus = test_strdup("+5");
> +	char *str_int_erange = test_strdup("99999999999999999999");

Suggest add "0x" "0X" "0x10" "0x10 " "+0x10" "-0x10",

Thanks




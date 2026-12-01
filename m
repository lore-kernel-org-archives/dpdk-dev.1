Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BF606A6A4
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pPmrdaVW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 79C8D402BD;
	Tue,  1 Dec 2026 20:38:01 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id E944F402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 20:38:00 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so2895701a91.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 11:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796153879;
 x=1796758679; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uwc1gZYlFeLcfjnfSuRwG4RvOyz6OCeaSRuLGnpRBYM=;
 b=pPmrdaVWVeGAxBoXr+Fj3qW1QP/YbVC+Gd2awbZgOFGaRs+k3ybFnwJUwfkbchFyjS
 1VTtVrf25pug+QSXmIIAvhQrNehVAL5/oA9zO1uKTCPLEYGGY5uzePnbEXeo4rRl0s42
 ZIHTBc5KmtTgk7QfviXxITWr0dDhHQ1Y63Peg09/Ma8sRWshh2okBRyE6gWL/p66rg/H
 obwmYuo4T+jh1oDAzBvNElE9Tf3ZBX6RhTiWVmWud0NKKSRvW83dzwRGEWTEzE3rJGnq
 40gm/CLm6HHoJnm1SuwNQGo1qXLauYTK0BC9Y2UevYevtqqSI/+I6NPZl312W4CpL2lb
 GShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796153879; x=1796758679;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uwc1gZYlFeLcfjnfSuRwG4RvOyz6OCeaSRuLGnpRBYM=;
 b=L9xQtqrlzFwOEuwarzMT6j/6UEenubeboPC3Q2rnKLdkTQnpIXUnQkxHRAt9589ncZ
 XZ8MtFPZGFKY/VtXuASaKR72e6cDcAyaOiEfPIOt//nT7Fb7q9NwMhfZ8Kgqk94IpmC5
 RGilFN23CIp53iKwuKHcV5zNVgvHt9AaXH2ZeML+37Hlc5bJZ0DfzqbIZzln4Ae5a3y1
 IxU663WMkhC33AyafTH5laclyO2pkRAsSGIiUvh+1OaG8cNGngy2RK2jygnvtAuANJNH
 ns0BEUg0ugeJL9RQnjPSSMqq5vLa6OP+ftb67zcqxlopyC5Wu59r0fXSXlDRPWMLe/KH
 5Sqw==
X-Gm-Message-State: APuU4Z/eiORNzgovr9VqwyeHfR9e9r68z+r8pmjvlQIsVZO9hh2HM56t
 mQgUTkcKGCboFrQAPMg0KPrhGGoGikTpyL9sQb3KNjiC2DprG170uYcHAShlljCt+v4=
X-Gm-Gg: AZFdTZcBRpaYXMGyhDGHeZpuYXCsM43nAqFeHaf49jUtYHBomn4weZ/S8diXfzuSNz2
 OtOPMsmYYxypXrKHV9ZCQEJzrUKaFGFDZYHKJuq3WxUiwdIBJoHn5K0SGJBtuU9O4bogurvTK/E
 uTb42XtD1GI8Muxj5Vlkq/bqrsNcX1qVGxsUNxeAhYtQ1eP9b9xro+r8PHafKvHCszAM94HTwzQ
 18eDYOLa/wo7fojnAQkiWqP0W3LO9ebzIb130jGlWewGeLz8mu0/MoZ4/kQ+ZGxfd2ZkIaCkA64
 SXL7HuYrX0XWjZ+or8O2jxN8RnVb2/6pUr/uJUsvDOioZBd6EBsxk60gBCv8ewBgws9f1+NYoQG
 vklZ/6thED3PW1f5TAZ4ETOzZXdwqNJEQNVamEXFEqWBykLqSkfLaB5q6qJTHllMGwzq8MqB1b6
 W/fWrQvGYlbQ2MRr/2jefL43s+NwLviJMxioFL2Q7V+xm5/hRMIQGhQKnxsQD5toQ4KyZ+VRWnv
 UrJlpW3b7dxFghUOrN94XiL+hd6IzmsD17AF79O6+DNAJwK6G5miEPGdL8KWl+ME+4NF8WWvbT9
 Hbck7nnpnSAgr030C8uMb9lsAOc8oaejFdEub3LnpgmAn+cSNYnEYj6nl0ihksdBKHel8a7Tdx3
 mTgCeuYcRkMI8+hU=
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id
 98e67ed59e1d1-3b41c8fe3b0mr38484760a91.21.1796153879076; 
 Tue, 01 Dec 2026 11:37:59 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm65853999a91.8.2026.12.01.11.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:37:58 -0800 (PST)
Date: Tue, 1 Dec 2026 11:37:56 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Bruce Richardson <bruce.richardson@intel.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v2 1/6] eal: add macros for local variable-length
 structure buffers
Message-ID: <20261201113756.7b6d2613@phoenix.local>
In-Reply-To: <20261201182249.2520829-2-bruce.richardson@intel.com>
References: <20261116160932.1006354-1-bruce.richardson@intel.com>
 <20261201182249.2520829-1-bruce.richardson@intel.com>
 <20261201182249.2520829-2-bruce.richardson@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  1 Dec 2026 18:22:44 +0000
Bruce Richardson <bruce.richardson@intel.com> wrote:

> + */
> +#define RTE_DEFINE_FLEX_BYTES(type, name, size) \
> +	static_assert((size) >= sizeof(type), "buffer smaller than " RTE_STR(type)); \
> +	union { \
> +		uint8_t raw[size]; /* first member, so "{0}" zeroes the whole buffer */ \
> +		type obj; \
> +	} name ## _u = {0}; \
> +	type * const name = &name ## _u.obj
> +

Agree with Martin no VLA.

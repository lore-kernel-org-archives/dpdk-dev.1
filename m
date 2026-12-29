Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE476606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 14:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kad1y+Zg
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2924940214;
	Tue, 29 Dec 2026 15:45:38 +0100 (CET)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by mails.dpdk.org (Postfix) with ESMTPS id A3E1F40214
 for <dev@dpdk.org>; Tue, 29 Dec 2026 15:45:35 +0100 (CET)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f738ca2c22so37588065ad.2
 for <dev@dpdk.org>; Tue, 29 Dec 2026 06:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798555534;
 x=1799160334; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nRsYJq5c2xUOj4NIDYRq71N8Y07zQ3ofa4kx+UOSxpQ=;
 b=Kad1y+ZglvIBtmmDXhK7qQpruxXjcuvHfuHgbm+TGr37YKUcGXpODHkGcqVmpqK4wv
 woYjgH3AqFUE7PZzoC4Ldd1OptzZ94iDLtI39khT55TQSE5w5uJJbdafF1HB5W38tYfx
 W9xy6WNT6g9Xcewh5NweAo9x/w8cmlxM9hl6zGimK7CYvEPqzJ4ckKo/KyJ6SlVm5zEt
 l4acsp3sX+lICm0nB4Ilo48eMFs7SmV7GYaE3JkWfkciOTHOXU2Jb8+u6kdaPBcTZgd1
 Lcx9TjB0KWxwxmwxgGPQOQExfmguHvgQe0H2NqGtoHgY9ImTCevarB/KVSL+ACdiAKfs
 4KAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798555534; x=1799160334;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nRsYJq5c2xUOj4NIDYRq71N8Y07zQ3ofa4kx+UOSxpQ=;
 b=KtxkO6WnvOVxryu0cx8+oHr7hkHybkxy70t952r24ND1JWijZjEIdzThnp+cYlEGme
 v5LzZwZNfqVOHoX8eykucJoQ+kdR7k0ezFwhf6aCK6ePY0NtmaU4PNLydyhzwoXkYEf3
 C5ZSkWf+Ictpw4fw+o/YKtWQmAmWruggtgi2Q9Z/Of8YMLc6GvM96JoCrGKHoK4fm2/F
 Rrfh2Mx3r5M4O+0mA/6OsBMxzUB/n25hn+kB5EnTymwQGhwo+Q5YiL0jk3FlOvDqio/x
 ZWm77eYes9eyr8raBTcziKhk/O410viLYc/uL6NybZ3Th6GkCep9Tm5maqnoqxPMTBtr
 O8YQ==
X-Gm-Message-State: AB4q+uEp60N7rcvQQAghCzbfa99ElptlLbtoj0jKpH2D6mA3b7Ufw6lr
 WsbI24jz4fMkW8t8pISUBOx8Pw9/kitUYUNkbHlsSaZFwYIRZxZVaBBrz40U66CyT/0Zd4PaXFn
 xm9kTAck=
X-Gm-Gg: AZFdTZfGlwVsq8Zf+3dhninNav+MRa/kdyD7TD2Ld0fnCLqWLQ8VSVpUqIu3vD95QGV
 cRCQERAzuhln1u1kcmlRL0AypXbjqMdVPZahJYJ4m9EZkjPFgomVsc06D/nvB/IXAaHkeevQU7l
 YmUx2NePgyNaJ7C3jj26Jsh2mxiLGrlSURAkSP3Y7TASKNrsBsh+jnqXIc5kEC+XAZRIj/qayYs
 0qvo3RzxtbzR+Uv4WtEUb2UudPA6VGRB/0UOYESeNgnpD73LnAX/gqtT24w4GV6zAyfY4RPH/D5
 qwow7WtaFB8qPyf9f87C4RtlGb17PLqiquWOSoH/PTUsa7xC7WeJB/i7Gw8Bhvqv9+lS7++3Dcr
 voXMQBL5TsGHn0j+B/L9+uqc0d9L79dceP84FYQxn0wXVqf4BfWhWTAR3EQIUUTLiK3j8M17IEB
 3HNIb9zY/3UtLbCIKiPUCha2N/mno8MIjukUdMe9aaJ5ACzIyqChsv/pMHqfnfEHSX+FgaUndre
 kijIR3ah6RSgZ8GMbh+bt8UVAGVnKn8uBO8c9i/8XDU5kq28YzGKV/M5y7HNP3qJhNuV6+fYQ+/
 QOBCC7ma0hbQ2N1xvjk26qMnItv2dzAhgD77gK2Eogp7f3beosq7UNFBG8evXc9xASefaTJPV1C
 m+CgDYe31PZTm8tbq
X-Received: by 2002:a17:902:e80a:b0:2f7:61a8:1092 with SMTP id
 d9443c01a7336-2f7723345d5mr187426725ad.44.1798555534125; 
 Tue, 29 Dec 2026 06:45:34 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f746e6667esm180392635ad.62.2026.12.29.06.45.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:45:33 -0800 (PST)
Date: Tue, 29 Dec 2026 06:41:13 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen
 <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v3 1/1] net/nbl: add Draco hardware xstats
Message-ID: <20261229064059.06c57e41@phoenix.local>
In-Reply-To: <20261229020916.768389-2-dimon.zhao@nebula-matrix.com>
References: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
 <20261229020916.768389-1-dimon.zhao@nebula-matrix.com>
 <20261229020916.768389-2-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 10:09:16 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> Expose Draco 64-bit Ethernet counters through the xstats API.
> 
> Draco GET_ETH_STATS replies start with 48 per-priority packet, byte and
> drop counters. Their 32-bit packet/drop and 48-bit byte values are not
> extended to 64-bit totals, so this patch skips them and exposes the
> 64-bit Ethernet counters that follow.
> 
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

Applied to next-net

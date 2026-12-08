Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C697606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bjH4M5rP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 10A304028D;
	Tue,  8 Dec 2026 21:40:08 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id A6ECF4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 21:40:06 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so389765ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 12:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796762405;
 x=1797367205; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MAF4AlFU2fkGhWsuEo/YCPa7L31VnsdeGy20PeJt+ew=;
 b=bjH4M5rP0QLer+8AnckNg8W4hz7fQyH0I6+SiG70zuoEhd9lKtJ+3/9+GDgMlzTjmJ
 4J2rLUEDpqZhxsteZ1vNlNBoKdz+an0wR/pp1hsfI9NDojw4JqZTaqHDXAMhMyStZXwU
 x/7IDbwCFRU0N85JaI2igJgdFqSg0H5iLUBLzrLZXjbiRgr/OXy4uSxNTPGsrnsI6K7N
 4f451fuXLuYmSnWsfs+VpkaFTKHrEYGcGSJCmIJoUpygyAPJStAG5nG7s6AubtvgWS4k
 mHeKIW5yrOxx94q1LwWHam+qlxd31G4lIWr8JdF4CJwNh7SAmIij9Ayq1f9K62Y6WWJf
 YpGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796762405; x=1797367205;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MAF4AlFU2fkGhWsuEo/YCPa7L31VnsdeGy20PeJt+ew=;
 b=DRTApzJF4ay9htjQUemqC4SFOwzUtGXeH/k2/ITAAALRynecEamQvcN7r77L9xmzNj
 HobJCUDZEX9Vo7rraYOeJw63iIaIu05Y/CLHoFv+YkYwPCMYisurGkPYukqjtsbrEAix
 jEgQZ/jM9D0O09+8GFprVX4nab9jYzENMdjk5qbnOmojZTp6GOwOSwmoUQeT5JzSptJm
 Phn2RbL4fhiCtKMSA9ytTx/Kdn//uIUePPU7rKuuQ3zNY59eLPQs1dgMPsNu8vDyV6vp
 awE88VVFfmnY+qNNhVLgSPVjGW6XsjaqLl9H+SMMDqx4nuM/Z7ofq3dmhP0i/W3bfa9h
 Ybsw==
X-Gm-Message-State: AB4q+uFOhrCUWKBJGwgdzUK526gVwgiPDOGRDek+tPkhnCyUMb4jmV40
 A+vTcmROZNhsn1Sf4bPfMm6ixxfBNg0O22cdMMIyjY+yYyo0qxrYfW9lH43Om4ADwUE=
X-Gm-Gg: AZFdTZdNvufU/heC2Fnjk/83b9BLhUZSY18Uoz5K9PLoO2haYxjjNEW9hxWHpeKrfz7
 /K8ian621wVYfLwrI9JQbfJxnLUJTDJUPJG+yDwtr8yptRcGidHM77Ic3Au9ppIujXMk+H4crBq
 l8ZZUbIfLWB7MMyaLKC77KE9sRL8tbZaTMYy13NN4ZET/+ttws+XJ4IndtfXMsQI6SvdtcGpQK8
 5NtRAcG/IF0FXG6U3RKG4Li0xQGJs+uJBHUrnnX3SiFh/avFEWvUvrHOJedC2yeMn6fvm/pn1Hm
 sU+Rfwzo13HSbvnB6aY1UUZoPp/vkyjwvmZN9y5gV1XvPbLi4UEO7NOtPtaWo4d0NXglA78wpGg
 GTIjCd8Oto3oIPmZK39MAoxppJQ3yoI4XIQzJQuQ3cIZzqEAuuu8xYJ1BdD2cSP3vIVpDPXnaff
 W9UqKfKE/M+EyQdhUuvWC+yy6yoPb5b/mXulqvCP6DdupJKYwPn6T48+6V0vS8anRsFfHUN4eoO
 TpmCKQMaEOFnrbHbNb2Z7lM0TaOO3CRSipQcwC25Q+QLhTLvLJgacGDRBcVf2tRkFT8xhXQp78B
 F6k38IuE35TqdH22oVDUJH79Px52wMTxhktXJhf79wTcaeHtWhecHcmxoJ0Xtvar1BbhGQ==
X-Received: by 2002:a17:902:e745:b0:2f1:4efb:5636 with SMTP id
 d9443c01a7336-2f42c550e0cmr4200285ad.61.1796762404768; 
 Tue, 08 Dec 2026 12:40:04 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3de24fsm1828205ad.51.2026.12.08.12.40.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:40:04 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:01 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
Cc: dev@dpdk.org
Subject: Re: [PATCH v5 09/68] kvargs: add numeric conversion helpers
Message-ID: <20261208124001.76ded484@phoenix.local>
In-Reply-To: <d940a692-2088-4650-9cdf-a24e593c711f@yandex.ru>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-10-stephen@networkplumber.org>
 <d940a692-2088-4650-9cdf-a24e593c711f@yandex.ru>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 10:03:57 +0000
Konstantin Ananyev <konstantin.v.ananyev@yandex.ru> wrote:

> > +
> > +	base = kvargs_get_base(&str);
> > +	if (base == 0)
> > +		return -EINVAL;	/* doubled 0x prefix */  
> 
> Stupid q: why just not use strtoul/strol() for base detection too?
> 
> I.E. start with base==10.
> 
> If *endptr == 'x' or 'X' (or 'b'/'B' if we also want to support binary 
> numbers),
> 
> then give it another try with adjusted base?
> 
> Probably the same can be done for sign.

The longer answer from AI was:


Not a stupid question, and the retry would work. The reason for doing it
up front is that the obvious way to write the retry is to hand the string
back to strtoul() with base 0, and base 0 means a leading zero selects
octal:

	strtol("010", &end, 0)	== 8

That has been a recurring surprise in devargs: no driver documents octal,
and "010" meaning eight is not what anyone types. kvargs_get_base()
returns 10 or 16 and never 0, so there is no code path where the C
library can pick octal for us:

	static int
	kvargs_get_base(const char **str)
	{
		if (!kvargs_skip_hex_prefix(str))
			return 10;

		return kvargs_has_hex_prefix(*str) ? 0 : 16;
	}

(the 0 there is an error signal for a doubled "0x0x" prefix, not a base).

So "010" is ten:

	rte_kvargs_to_uint("010")	= 10
	rte_kvargs_to_uint("0x10")	= 16
	rte_kvargs_to_uint("0X1F")	= 31
	rte_kvargs_to_uint("0x0x1")	= -EINVAL

On the sign, consuming it first is what lets the unsigned helpers reject
a negative instead of wrapping it. strtoul() applies the minus sign to
the unsigned result, so dev_caps_mask=-1 silently enables everything.
Parsing the magnitude unsigned and applying the sign ourselves gives:

	rte_kvargs_to_uint("-1")	= -EINVAL
	rte_kvargs_to_int("-1")		= -1

It also sidesteps INT64_MIN, whose magnitude is one past INT64_MAX, so
strtoll() cannot represent it. There is a comment in rte_kvargs_to_int()
about that.

A retry would need the sign stripped before the prefix anyway, to handle
"-0x10", so it ends up doing the same two steps in two passes rather
than one.

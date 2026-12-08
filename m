Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B9606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D8lz4UkK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B460B4028D;
	Tue,  8 Dec 2026 20:36:32 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id C3CE14028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 20:36:31 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f01f296937so1858855ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 11:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796758590;
 x=1797363390; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ls0QHkVTJlAzMyXrG2NDFotL1wjANjLTbNmvvh9FECY=;
 b=D8lz4UkKK78nBV1OjR2Ku8KCeDPLYe3CcHYNd6i4Z6iLRi7ti1DWXmdJl3A+OvnKvW
 QlHfRHW2E4qpzHbLusp0/mTti37PWo37aPV9IbYrLhUnnaB7ETU141XDuPp834gTaimk
 s0GbsTKH8t8g0LUemMyvGhQ7jMhnLHPTZC4GfZkRcuE+xpsqVUInBxopdpYKO1egkJCn
 efmMWJUtbie2b1QrP5x7mS/lvn6aFLHV6IWx0etexGjDhJoi/FtXF088cmUpGiH99Wcy
 clWpSFYi/Miuv/77BliqYDIg0VKjoJoN7XglbwCpBHQRZuds9+gVlcMphmuDKdkQsBmP
 ak9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758590; x=1797363390;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ls0QHkVTJlAzMyXrG2NDFotL1wjANjLTbNmvvh9FECY=;
 b=jKsDkR2bvH/R/mSBLqDuv0zH6TZEs54F38NENe4e6VJ86wIDw2g8O7j4jF6kKF3ox0
 ITNZAHoJ4xAcNdQM2EofrC3dqY4eFMqQ5JoIToR9zKVFg1Ce4CyWPq6PSRDTMgVJHUo3
 /VHdJ1iTUoqIKxJ59L5aXqin3lLt7TCQlzlEfyFiGmmx04+2iFMnm50cl5vPahBNjW2e
 PkrDpUVpzqt5dnJwz6KTAHhbe50H9OdnlTIVwRicJhMsiNi5Dv6qcMFQ3E/dLwLzC6d5
 5H9ntlbItu/EBceFGX5eoIulVc4pb5orGlkdmYYVIj1opv6Sz0mI9+KXkvc8BXYv4xm5
 kQ5A==
X-Gm-Message-State: AB4q+uFGXNjqEzm0j1tOhQNmg6bQIOT+NdEoGlaPAVbnNwW6gQhtsW0M
 1hHsBHUsDPCuPUPJSZkHlhXpwhcY8QyHreVY23o8/jnTxL7WHJvPkwGd13IXxKgfEjI=
X-Gm-Gg: AZFdTZdbN5GoLGoxvx928rS/E1FqhAxWSVjoU5RxS84pgg6Mg9aazSuzIDpHguW3da8
 5AeCWSFDgde+7NmeCB3Zgw7mYJn7EjoFGx5TeOg510sfBGRDRvsQQ534a82H0Cl+UFX7hV2UIP7
 ZSTWlUBgmKnz+CNUwFGfEnP5sAzKGjJbobhdZCqwuMS4x4q9UU8uxWxLe5FsGOg+ovIwz1SbZXs
 XXtdPlqchWg935mr1fp1lHq78Pjw+4b5JuKeBTXa9fRwNcNgY2i0veIXRLJYZ9zSYPDQfYaNuO6
 QwWFqhH7smfLceHmkAYtRx7a6va7R03TkQUBNE4/6AjGM/n/vp+I0J5/TLo/ITD4pMAST9OQBlM
 qwzpEe4HR6+5mV8bvWKJ/Ye5vpmUM9API3BFCIUkCVZzkvSLesIww/lXmZXTeAcX+3UcgoiMHPN
 eoQN3miHOrY3UwNCf9pj3mSPhWp4eGLIRX5YQAQVELmUWEra83EdmEozBEVC7HCzphD7AYD0Q/I
 lvLdoPdFEpim/IcCY6cY6xO+VvSvRA1ODctZBhG5lC2leO3mGhUxjq0TMvV8hXGLKjiEOU/x22d
 3xx9KxSL/fTtoE7sTcJwPcRX8AI102odIjRUBxp74zaIQmI5ZeATNT3nchNwDYknzZUdJQ==
X-Received: by 2002:a17:903:32cf:b0:2f1:8f60:3b8e with SMTP id
 d9443c01a7336-2f42c57ca4cmr2247375ad.51.1796758590139; 
 Tue, 08 Dec 2026 11:36:30 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3b59f9sm1134485ad.14.2026.12.08.11.36.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:36:29 -0800 (PST)
Date: Tue, 8 Dec 2026 11:36:25 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
Cc: dev@dpdk.org
Subject: Re: [PATCH v5 09/68] kvargs: add numeric conversion helpers
Message-ID: <20261208113625.43839e2f@phoenix.local>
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

> > +	base = kvargs_get_base(&str);
> > +	if (base == 0)
> > +		return -EINVAL;	/* doubled 0x prefix */  
> 
> Stupid q: why just not use strtoul/strol() for base detection too?

This is all about avoiding strtoul/strtol default handling of leading
zero as octal.


> 
> I.E. start with base==10.
> 
> If *endptr == 'x' or 'X' (or 'b'/'B' if we also want to support binary 
> numbers),
> 
> then give it another try with adjusted base?
> 
> Probably the same can be done for sign.
> 


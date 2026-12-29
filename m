Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F731606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 15:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ou6TAtnf
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6FEA5401F7;
	Tue, 29 Dec 2026 16:01:18 +0100 (CET)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by mails.dpdk.org (Postfix) with ESMTPS id 5464F40034
 for <dev@dpdk.org>; Tue, 29 Dec 2026 16:01:17 +0100 (CET)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3bca87acdd7so861379a91.0
 for <dev@dpdk.org>; Tue, 29 Dec 2026 07:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798556476;
 x=1799161276; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Bs/KRR/ywrsRbIPb9EEXFS6y96jYwKjsiO+h+fzyUyk=;
 b=ou6TAtnf8mKbVPBE8EhadPeB8ahMmWa4oDJl8EOhPp9HCYYekdf9dt9OXZXkY24TSU
 SF0qdOz3BxQvl032QBE5nS8QPtlibG2jsa78gvt4sKYNyGXP5a6bfeom5zwEk/OwxYB4
 ILCjPDAXWtowI0S/1yXMMU9ZgeB7QXl7lxniVcyTaGU/PyxV9QIc4ItGCk71+U/vDhgL
 afn1wayh08lpNM8O105RUcGDcwYcT04agL0+CkbNbzHW0beSSQssckV/CjC3II7ev4SL
 icoLZW0U0154CAmoyZ3RQJCzXaDnng7dWM2jZhBWzOvpf5DCt/8R2t9iadwEc2AdNaa/
 e7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798556476; x=1799161276;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Bs/KRR/ywrsRbIPb9EEXFS6y96jYwKjsiO+h+fzyUyk=;
 b=23buJGodUzAYwx+PZ30dPKxNCZqqUggjdoBBMv/KpcXbF+MxbBwmi6dlJUO3cjl+QZ
 2/N4p8Hpyr4dO9ZvBfHl/c6w11qKqm6k0JyD9tHE6+h/8+aQwH8n9LDH69VWL6HfPajZ
 EsBqYsaI0rXpC19/NxTYtd5GpDTpJU1PV5/hii3/n5/qvgeWhwEukubwHdXDR6ZZlgb3
 UCozayiZoo6+GV5zVgCRL4CkuBA+H3x4A20ZITA/yJQLXcE0oQ0E46wQrCQG2hYZ0aCa
 //fZxZbDSKmQzht6hrfeOjhPhw6U440jkBWx2AfjDDHbcrCNp6ajUJ94Bb/XW/9a6esA
 FWHg==
X-Gm-Message-State: AB4q+uF01HPZzbN4qC04eIQWleomO1ucOQs00f0S+Moh1Ng3Sibu+CFf
 HJOucD9ZcLatzEl8lRwg5OjjQsWncCohcD3TvK5udlMl/3c9X2oG3V9kGrl15heAPG3nXw+BK52
 BnOl+u6E=
X-Gm-Gg: AZFdTZePubfAFvO5yMvOPEzpkZ+gqCn6uXqhfBIHcdCnJrAYewmj7JasyOnpTqpWwwz
 pYe9OTipdWJs5rXXtrz2KOiFUMMvPaPPU05przcO64UsEdSRkgwP/OPb/f0Y7V2gaTp+7s7qcNo
 5tB+hw8heBZe1YhuQcKL6mhpGvHtyR8ShWdit2HRFKGEVF72zIIO08JuZ3EWNskQbUeCs+qnznV
 pwbbRKbloFrzhVeAcIauX/+vAVqMLOxRIj7QNjQIwqYWA3iLRh7Q5naBC5P6ckx56aAPo/Wl9nA
 c5o7CmOIaCJOz1IYUoibvrYdeVkHlrWDv6+L7Qz2fpn4LdZ0hJqtAXakASRXqq7pgIMk27DNjuf
 CVZ121Q5z36FvxQBsJB57yQWJFiNOemQWW8yK3LvaxQiQhoIyvmcsvxwgK8gq26KkHtFkbzn16K
 Tv7TurfSFu7DW3GFiWHwL0We7SAyfitEMAGu6FpKIwUJNS+FjHly3/RpXDO+2UZ2JmgLfwiTrqf
 wn5TgEerH1Rd446UVELXUqF0S77EVhthEaJCNOc32+zyo5uy7Dwx+gV9oIcJ72eW7EGrl/7D1Up
 QQ9OwkCzhsW2arTrYDVY4KdHmGIU0s9bU50v05o3fK7Qn8VdnwNeFx63AdhQKsGsx/Rjo1ZOIbt
 ootewMO5biUD1XNrM
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3bbbaead3b1mr11790226a91.1.1798556475416; 
 Tue, 29 Dec 2026 07:01:15 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc659bf16fsm8513797a91.4.2026.12.29.07.01.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:01:14 -0800 (PST)
Date: Tue, 29 Dec 2026 07:01:12 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: stable@dpdk.org, Chaoyong He <chaoyong.he@corigine.com>, Niklas
 =?UTF-8?B?U8O2ZGVybHVuZA==?= <niklas.soderlund@corigine.com>
Subject: Re: [PATCH 2/2] net/nfp: fix out of range port id in flow action
Message-ID: <20261229070112.52cc76ad@phoenix.local>
In-Reply-To: <20261228231733.1506248-3-stephen@networkplumber.org>
References: <20261228231733.1506248-1-stephen@networkplumber.org>
 <20261228231733.1506248-3-stephen@networkplumber.org>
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

On Mon, 28 Dec 2026 15:16:19 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> The id of a PORT_ID flow action is 32 bit wide while a DPDK port id is
> 16 bit. nfp_flow_action_check_port() passes it to
> rte_eth_dev_is_valid_port(), which takes a uint16_t, so an id of
> 0x10000 is narrowed to 0 and accepted as port 0.
> 
> The action is then compiled by nfp_flow_action_output(), which uses the
> id unnarrowed to index rte_eth_devices[] and reads dev_private from
> whatever that lands on.
> 
> Check the range before narrowing. REPRESENTED_PORT carries a uint16_t
> and is unaffected.
> 
> Fixes: 4d946034bf9c ("net/nfp: support basic flow actions")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---

Recheck-request: ci/iol-broadcom-Functional

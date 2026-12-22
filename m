Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B295E606A333
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Off6rDJy
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A7DC6401DB;
	Tue, 22 Dec 2026 18:12:10 +0100 (CET)
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by mails.dpdk.org (Postfix) with ESMTPS id 31DD6401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:12:09 +0100 (CET)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ccca948203aso442100a12.3
 for <dev@dpdk.org>; Tue, 22 Dec 2026 09:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797959528;
 x=1798564328; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CZ63vLNk0UDR3HDHh3Y6gT2Ie81gqMIlqYnYB1WdXcw=;
 b=Off6rDJy8gph7AJPzWx6ZxwDvuI8Mh/Ukzz6GV+Di8I2xvDO5Y+Vx7XSbv6iNxYaFK
 vhXwnOnCFq2ZjGNejL0ZF0Km+yZd4Y3LJU9idvYSGxcW8FBD+VdU0Os5fFvNEDKIIOI/
 lLNVMDcWfsa2tAOlkdnl/mkpfc0CNgnnkHedQqyXRWu73RCIhDcbc2228o8b1N5TKPGb
 W/z0XRJEwJnv3XwwH+TM2n/hxuTWHRJfukDoUxCeFrJRpRqk6qbWvjRHQrny/SHBcPtQ
 CjL52KrH23uVh/pilWANv+sKNXaFDpc1ZA6VTRj9XQLVdlN0qHq5p2j10hMeDjQHB1VT
 dxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959528; x=1798564328;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CZ63vLNk0UDR3HDHh3Y6gT2Ie81gqMIlqYnYB1WdXcw=;
 b=CeVeG6fWDS8QyrJq8gMEhiVL2UC5dVla8RnXTnZpjNfD5ybdVV045gIB+DEy8SpC8C
 I0nTjEOvIffDnlgO6wAFRG+GwfOg2MLBCHS7bpbjJzaXI8wy0yNLgaBTkVwpUGhFsh08
 QWnCnatn0I+0LRJ7hcqu6w88p/9tXWhAeRcRS9scRLO91e1CV+ru+/RR+tkJdNsLPECZ
 YUCiGJMBP+vHFe59pS8RW7vsBvGZCsfckJFWESQp1l6I8q0F8fmyr8LRdtqX0sXhZEv6
 d8u5t6Z+qwT33ptwqvav9LxjL3t8GHuK49X6Hb5P58amsMLROWEpDNZCjJRuVLnRtgGt
 TAvg==
X-Gm-Message-State: AB4q+uG0pkPzrnDIatofFQfTD09wHZPCXQ/BEYBI8GNcWqLW+/OV+FTG
 cdDZOTFarP1IMqvmSWp905opTI4VcXKgd6oG1uXiXSirk7U1AAWLLQUTOJ4QbCLMnCQ=
X-Gm-Gg: AZFdTZfHn/qS6wxX5HKVabgQiihvSIiFwBz18EVgD+oi1nY3po0dKJfQd9uOh3nYH6G
 PYWSV2H70kp3KcMfZEP1HvEV0+Br6Dy6NPke1AEHGWihmX0nrv1AC1G4FhDZcpNAIdfTdM5kL1j
 Z7tiJm7E0Dky18jFtHilQNO8P5QWSnZxUt/15yK4bvDzuueklQs/krx1I4cvgNP5howhNKbkOlL
 QfKMgyqV4wUtGT/6OJMTI1B6Mh91sbq/Mhdu/eTT6qqbJ9WoSirBjvFl3UPGmDz4iBx9QkygE4Z
 Yz2m4nvJvSH1SyFeJnNQwRO8D8FSG5ngVAjke1UYN7a9O2k+mCnp9J1cjKS7yZATKL+IJgbykqn
 0fcTMJiuhndN+hxuDnMvqSWaT7fmFRuFZPOiI4mYszuB8K7jLO4D1ajSAjDT4Li1B1Lw51TLN9F
 J1AkhYD1/jUBIfBrlo3AJodyrRgplv63z0oGWblGHVTy18w2ELYrP/nphvVFzDHiQPsYd+kN3la
 qoI8AMuWp9A1ZKi19dihtFcdb7fbw5JP1gizb0P95KsOdtI93oPsNOEZuELaHTWfkVQT5k/lEPE
 myiEj0V8kEHjKlb4ARvQqqkPxageF5hbaKwJhYs1tKety8R7o1B9lDlPyyz2Efb5DUNHZxl0jt3
 hmGpf/rDGcFYX8eaI
X-Received: by 2002:a05:6a20:e210:b0:40a:4e89:ede3 with SMTP id
 adf61e73a8af0-430de1f5679mr2580605637.79.1797959527651; 
 Tue, 22 Dec 2026 09:12:07 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d143aa9sm9242340a12.13.2026.12.22.09.12.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:12:07 -0800 (PST)
Date: Tue, 22 Dec 2026 09:02:17 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: dev@dpdk.org, orika@nvidia.com, aman.deep.singh@intel.com, Joey Xing
 <joey.xing@jaguarmicro.com>
Subject: Re: [PATCH] app/testpmd: fix cmdline use-after-free on SIGINT
Message-ID: <20261222090203.63a0cc8e@phoenix.local>
In-Reply-To: <20261222071009.812-1-linda.wang@jaguarmicro.com>
References: <20261222071009.812-1-linda.wang@jaguarmicro.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 15:10:09 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> The signal handler calls prompt_exit(), which quits the interactive
> cmdline object through the global testpmd_cl. A SIGINT or SIGTERM that
> arrives after prompt() has already torn the cmdline down with
> cmdline_stdin_exit() reaches the handler with testpmd_cl still pointing
> at the freed object, and cmdline_quit() then touches freed memory.
> 
> Publish the cmdline pointer with release semantics, clear it before the
> object is freed, and let prompt_exit() quit only a live cmdline.
> 
> Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
> Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
> ---

If you follow previous idea, testpmd_cl needs to be volatile.
PS: it is funny that AI can find atomic bugs and understands things most
of the time and then sometimes forgets the basics.

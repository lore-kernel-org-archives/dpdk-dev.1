Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667AA606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 00:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuPY+nt
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 347D1400FE;
	Tue, 15 Dec 2026 01:37:56 +0100 (CET)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 065D5400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 01:37:55 +0100 (CET)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce1b324c772so49717a12.2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 16:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797295073;
 x=1797899873; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lcjrz7bn/zRxIfk112VTCmZs0eot6xWztG/y5OPGAQU=;
 b=pfuPY+ntAAIkaT09mYKsbLj7eYjLTEkwmwjSCb0fUsEHPEEzinfq5r7OrGYJtyYI84
 bDqqUM/jOz01UoL4A0FXXVZlZDN7APxXP1tuwLAcgib/Raz768HEuzBsnN4mLCjqKywK
 3DJaQ9cAQ09yzzEYK/zaRrxwwF6nPv4OdjLmho00f/BirbNAcewWChkVP8NZWRGYK1pk
 9Lx42inRMg1Yihthq1lpOUBMKj9ZFTpugzY4KeybuwOMK6olM5mn5BCv3WZ0LW+C5qzU
 WzRS0kcdPEDSxcb6lQqX2rwNtZlsDDh66kZ+3Apxa3OtS2WXroX+QFFrTuvAKjJEAvD7
 Korw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797295073; x=1797899873;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lcjrz7bn/zRxIfk112VTCmZs0eot6xWztG/y5OPGAQU=;
 b=GIn836tQE10ZaGtpC11aSHqZply5Ikn1wyW7iz5cd02YgevKBqrz9io043xqBfYJTi
 02sfIEjI15xumaVHf6E2Qbn9VMNcYu8aFKE0y/dT2AtiazTr7SiSNMBqI0wmHNtH+tYx
 ezaNiMHMwLLJzCimXJhmxT6FOWNV4gXgJdRKOXWB6T2NPRwUKV9O4eCqXMnb4tzW7N2N
 QWGgGeDp186XV5Ye8DuqFmQMgxdO0cyo0SYYVXJqXpH3OghytYkyRKAkiGcRcFZRqEcV
 H7HlIBquq5HQypQN64bWDB1pHV72i3y82MynLJk27Oxwah335unN8dZSEHP0VVfbk26B
 I3Uw==
X-Gm-Message-State: AB4q+uHUs8ZPKbjK32SSNSwfNxX/gTFFWL+CvfOyy8si4m0sfWL1VgFc
 X60gTLAxdfbuLqIfdetszJDZlm0WEJxKlpfUfCYT1N0ZGS8FVFCtWNh2XychsWIQ/BM=
X-Gm-Gg: AZFdTZdQcdwdS4O1RhAbHIlG4jyjJdMm5q1c9TwBS2GslzqLpk65ZB78yNi24c7o6sV
 MhUUbAZWuIRPEYb/NFXng7AU6x/AHPU1685P+hFFiEZhfS8taRo2ecEKSIm2/9U5yxCYbVmDFz8
 w8W1UNohWnRaMruqbOsUqZdm/q/DLgOdjhx6MUGH24+BtzGGV9lVPwsKNus1kURLO+Vh9ijpJGd
 Xk8/bmAm7UW/XLvo/EA8CuUz1ReilKxJ5oBUy46/zy3O8kfDjEKIAf1amrBuODQGdrcrUn1gt5f
 2r+S30/RhiB7pirljNaxpQ3sp1kycJjBWeOc1/H0g3buUOCAI6g5R7wTIYqvv8I9U3vGZBRMrSl
 X17fuId7kMItPCvl2u5serKhc0SzLU1JvJRmellvMoYPrYMw1rhmxthV2vTHj/BIAPjw5rbi0W0
 PLRJmPF/gsXaiYmALnZE/iXbjdP5V4lFEkW87aSLjTfZnY1DzgpQ4TqiyaMx4VQZNw7PYdEeqrF
 gA/jMGcgEsJWMo+21BH8hw/NLj4haVvxX2Eb4KsseXT1DlbAskRQAd4gpYiJga2GNpR/mXAeHFd
 GQQEFhYQ+b2XTutNq3AJyx55HvkIkwnLDyjWCnQJSG3eyMZ44zsOgwL92h1id7Fg9c2d8rE=
X-Received: by 2002:a17:90a:d60f:b0:3b5:29e:11a1 with SMTP id
 98e67ed59e1d1-3b8ea024c80mr6262879a91.53.1797295073310; 
 Mon, 14 Dec 2026 16:37:53 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8eb8sm51108b3a.24.2026.12.14.16.37.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 16:37:53 -0800 (PST)
Date: Mon, 14 Dec 2026 16:37:50 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH] doc: add release note for rte_eal_init() errno values
Message-ID: <20261214163750.44a7c62a@phoenix.local>
In-Reply-To: <20261214112921.2700303-1-cheryl.bansal@altera.com>
References: <20261214061313.2579684-1-cheryl.bansal@altera.com>
 <20261214112921.2700303-1-cheryl.bansal@altera.com>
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

On Mon, 14 Dec 2026 16:59:21 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> rte_eal_init() now sets rte_errno for shared configuration, runtime
> directory and, on FreeBSD, kqueue failures, and ENOTSUP and EPROTO
> have new meanings for that function. Announce the change in the 27.03
> release notes under API Changes.
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---

I appreciate getting correct errno's but this is an API that only gets
used once at startup. If application won't start looking at the log is
way more important than the errno.

My conclusion:
- accept the fix as a low priority thing for 27.03
- do *not* cause code churn on stable releases over trivial stuff like this.
- not worth clutter in release notes with these kind of things.
  any application that depended on rte_errno is doing this the hard way.

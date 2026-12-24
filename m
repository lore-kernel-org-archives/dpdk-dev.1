Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C007606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 18:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FUuVgRSn
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 99C384026F;
	Thu, 24 Dec 2026 19:31:13 +0100 (CET)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by mails.dpdk.org (Postfix) with ESMTPS id CA8BB40084
 for <dev@dpdk.org>; Thu, 24 Dec 2026 19:31:11 +0100 (CET)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f7470ce351so29829995ad.1
 for <dev@dpdk.org>; Thu, 24 Dec 2026 10:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798137070;
 x=1798741870; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zTUg9n9gnMMLcSPUd+jfGlIZ+rMuic9eWaJwyS9xe3Y=;
 b=FUuVgRSnScuKcedXu+bYB6CSqWGnOWycJ+etIHCkakTmKvGz97BW+tJRpe1FYXUhmU
 Akf3tvuzjVfXQzt6lgBs7c+JARZWS+qC0bQjewuxSh0F3+GX/8EJCsSFZ8jqUs/VULs8
 6xWVY1h0mIg2Pzp+sAjOi3LZn+TXUSTlutqgmxNnXIUPqcBD0qlAfZNNrVMnZtHeeLcN
 dlNLzj9T/5VzHDweMJhJjwpeJMZnIMOqJ2D59Q363O/UYzqWOHKm7FYDnTZj3mbjgXr5
 rTdrUyNikWgovUyCWgCtbk3qeANYKcTDt4xzIUbr44RS+UjvIRUDqMWpF98eDica9XJO
 1GVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798137070; x=1798741870;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zTUg9n9gnMMLcSPUd+jfGlIZ+rMuic9eWaJwyS9xe3Y=;
 b=T6+4F1eQa9SxDIa9313BP4crJroIe3/J2c+kix2x/xjTPow9/m06liXPuM48SGcN1w
 osQYxulSHf3ub/jX9smw4foDtmQM99Ld+t1wBKjMUQXXG0AYM+atC7NWCG+d+H4UczSq
 sNUjqrEmatybq+jnhQ/SZdIsJVDlG6ghthD1hlsVY8HURdRTnszEwNeSdBfIR11Km+dl
 1mM6iu59Az6Q3vXJl4VGuM/OMKmh29GzhB/fszXdn7jzUdvyCkXiuaymueGLrRW1g3qy
 lFXYAH1aR7tNFA0pl9NRPOAcYyafxbwtsu6q9LQVkgeTgrbjzMgEY/JDh/1KGZRTMR4N
 tG9A==
X-Gm-Message-State: AB4q+uGwY9vW7j3vQLW+fFNx/f6iY+9dcTCusUXtFYOinRrcKd4xV14i
 vmt7vzfae+Twu2iGetGA35+18S4MQmoTrO1q/E+fJxW7OwAsL6zBe1KNQzrPPjmkLG1JBlXieC2
 RZVwjdOc=
X-Gm-Gg: AZFdTZdj//ouAgvNowoQwbBx0dstAZbhxNmihZHkzqpLJm2oxfbsLiigP+67yje5dBT
 VUrknJy6t23BJnubr5fHjdz7NP239zLV/wUZzgv0arFapEqmICo1frmaLkm1EM4mDLpzxFaXykZ
 DiB1AFv5/nfjdAeHI/vcKoFgh0LH2Y0mP0+VRs9f3amxLM8ScyZhhKnyNoko+mHDxVMAeJWmW2R
 FLbqDFjXzpcpbOT00Bf1FySTUWmAnqBxQ9Ub5wKPC0GL7A1TAaCRHAUrA6vJ2r7yMW3rjl37ijc
 OKvA136T2PcFmWUynHdroNAmz942YzP3GF3wHxTjBOnyWB3CqebIFxFADJNqSrjGgwxj36eXCkb
 rsLwczesuNvmuZzTWc53yA/iNvbcE90CUP/RC1JwcSmLTQfK/f7NCKc8o3nnGMjSQL/v0Qx4dMZ
 8XBjj4v+39gNryl6sijk4Hn/BHsdrh3+40EDnppb5XdxANf2GmO47j0Ttiog5KDr0J37DHIU689
 Bpb2QxbohJ4gNPJGaS+0C4z0tDr1fLLLClf9VWB957KwssyNkN05+oRvV1KVvMn9eWU3wQX3kQ1
 megbMaxlx1KoL8xbB5uCpTIq4ck3/6pfK7bRP5XtisKAKyHoKLlReZhSx1HPGxIGrV0orkp2GpS
 oAxmt6c+1/AUiwIZz
X-Received: by 2002:a17:903:2284:b0:2f0:45a7:5d10 with SMTP id
 d9443c01a7336-2f77210dbf6mr91605775ad.8.1798137070095; 
 Thu, 24 Dec 2026 10:31:10 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a50fcf3sm120560685ad.52.2026.12.24.10.31.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:31:09 -0800 (PST)
Date: Thu, 24 Dec 2026 10:31:07 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v8 00/11] net/nbl: add Draco support
Message-ID: <20261224103107.618aac27@phoenix.local>
In-Reply-To: <20261224022246.2272959-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261224022246.2272959-1-dimon.zhao@nebula-matrix.com>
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

On Thu, 24 Dec 2026 10:22:33 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> This series adds support for Nebulamatrix Draco adapters to the NBL PMD.
> 
> Tested on physical Leonis and Draco adapters. Leonis testing covered
> both PFs in coexistence mode, PF1 in standalone mode, and VFs from
> both PFs in standalone mode. Draco testing for this revision covered
> both PFs in coexistence mode. Draco VF Tx and Rx in standalone mode
> were also verified on physical hardware during development.
> 
> Tests covered probe, Tx and Rx with 1024 descriptors, four-queue RSS,
> packet and queue statistics, VLAN stripping and insertion on supported
> ports, MTU up to 9000, promiscuous mode on supported ports, and device
> information. Leonis hardware xstats were checked for counting and reset.
> 
> Changes in v8:
> - Encode initial Rx, Rx refill and Tx doorbells as little endian in
>   the shared helper.
> - Defer Draco port hardware xstats to a follow-up. Keep standard
>   statistics and queue xstats for Draco, and retain Leonis hardware
>   xstats.

Applied this to next-net, AI review came back clean.

I did ask it to check the documentation vs code and it mentioned:

[PATCH v8 11/11] doc: update nbl driver guide for draco

The release note and features file match the code. Two gaps in
nbl.rst:

Warning: the Prerequisites section still says to bind the device to
vfio-pci. A Draco PF bound to vfio-pci fails probe with -ENOTSUP,
because the driver only treats a PF as coexistence when it finds the
nbl_core char device or mdev and the kernel netdev. "Draco PFs
support coexistence mode only" does not tell the user what to do.
Suggest:

  Draco PFs support coexistence mode only. Keep Draco PFs bound
  to nbl_core; a Draco PF bound to vfio-pci fails probe.
  Draco VFs are bound to vfio-pci.

Warning: Draco needs nbl_core support for the new mailbox descriptor
layout, the sfid field in GET_VSI_ID, and message types
CFG_RX_VLAN_PARSE (500) and CFG_RSS_HASH (502). The guide only links
the openEuler and Anolis nbl_core pull requests. State the minimum
nbl_core (or firmware) version that supports Draco.



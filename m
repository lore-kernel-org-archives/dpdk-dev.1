Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12256606A32F
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nW2fOW5X
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D18940245;
	Wed, 16 Dec 2026 19:17:53 +0100 (CET)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by mails.dpdk.org (Postfix) with ESMTPS id 8188E40240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 19:17:52 +0100 (CET)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f53ee71e36so457375ad.2
 for <dev@dpdk.org>; Wed, 16 Dec 2026 10:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797445071;
 x=1798049871; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=okN0B1UJ3eGUXW1kmyCIyd3MpeWCEI9N13HSJBywqHk=;
 b=nW2fOW5XT1lKDDsqeIGrHaqAKEEpUJmoo+5ZLVVO0rotq0uTCG4olRQrf0gDRLPGWw
 86sYhjTzM08KfrRFCiBZimP3WsvXc9Llotf5INw2OJHelNSrX312yqVS269TfMmlVXo9
 x8gz9R1S+f+6k2oj3dIQVZ4Sy3ABOlUHC1ojOEadZIaiQCpxLLonYvhHyL3xeEBlmFDF
 nBJ3bFmlBg+uIYZRX5hsZjN3mD8Q0o4WdI8z6UetZqc1ns01pddvOsxualLLPU4+1Iw4
 6AuxE00/oFdk+SqcWhXhgUzt5ImwV9QN9lvdlGQNGQcveV82L9II9ZUkXVDcXyn9Op1p
 DqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445071; x=1798049871;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=okN0B1UJ3eGUXW1kmyCIyd3MpeWCEI9N13HSJBywqHk=;
 b=VJYW/nX9EP8RGLJ8/HrzLTTWM8WgzNi0166OjmJeA1xSsAS4qliPlVIY3sJr4iy22W
 XzmiyOZEZ+9uzGk1VvdTq/lZHDEmmv9+IeFkWqTmR4fcZov7R5YmREyOBBd2uw7qG4Fw
 UMpM1AiroW/Ulu9spHwvzgyVq2ikfybuwIN19b/onJMLJHDFcdTXPuUGX5no+2d46M5x
 +KorOZC/wM6lPIfwuIO+bl89XutDlOIXrMtZ3sDy4bgweMjufm5AhNmyBAp1ph/J7gNj
 R/UWfDWsf/qxm0u/5AsJ/oHSOOH8GnKijsJL57t44TbPCrtZNEmL941mUbZUk+QOG3/o
 3qJg==
X-Gm-Message-State: AB4q+uE5kdhwI87cs+PxdsLsmnXd6EPdxIOvnfU01CZQXTkl0/GrDkjJ
 CUVfnh1RJAHnhPVqQaLE+5/cCFsl1zHoxlRpZ7WZ6XtYT/3vD/mTpOs0IuVmzWbZfrOJbzcVltF
 kb5MRU3Q=
X-Gm-Gg: AZFdTZfGBiY/Tkz/fun5n0bg51LW7IETDWGzPBaoNvXMKu3Lj7ukEP1COEy3I9/V8y3
 /fXgPhQuyKzxMSG5EEGllK6Fc4Ws9nuV3zKMpF3nmiRy/0rOrptY7LGBEGh0huyhxuPkxtoRU5c
 w9xW+8Bt9w5JiQV2260urlsYm5OZfVSJSd0pcYcyi5DOkUrRDrDYdiNqEVL48dt3bB+N5QQWRn5
 GvXAlCREW5oqfslxlv8lpg2vn6c7fu3llnuK+43rDYg9rZZX0qbRtSrjoxCvmF0LGDh32kLslW/
 wW06vPeYLwCwgJH/fWqhypmSLVLeZnYxVtCKURNF84kNwsMBjf8hrUh8v/704EqV/Qo27TbnIcR
 WDbf/IBbQYYEGwhtXrlPxr/hHx8xXvyLRY7JP+4g7tUqEETa46WUkN7cubAoSKyanssCMmShWFB
 Pws++TTAj37a/hzltFVR2w1PdYxP4yf4aqdEU8C27r9DbNWOxHAzq2DnpZk9AzHGEms0bwDlvXE
 1A/hBmdia56I61BGc1jIwlDfcx7HKeo7AhdB5crwk4sBd38b1a4ncgYebnukAAyuF65Asg8QgdT
 zIHj5+zSte31xhSmGcXu1N8ARMVD2adC29c3gNeeYQc7b4pJgI8bohNUvXXOkt8Cl3kEqABazNc
 pkmixPWYtI4746//Z
X-Received: by 2002:a17:902:e550:b0:2f5:30b9:108c with SMTP id
 d9443c01a7336-2f530b913demr23260555ad.32.1797445070799; 
 Wed, 16 Dec 2026 10:17:50 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc6895sm53548475ad.64.2026.12.16.10.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:17:50 -0800 (PST)
Date: Wed, 16 Dec 2026 09:46:30 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v3 0/2] net/nbl: update Leonis mailbox writes and Rx
 startup encoding
Message-ID: <20261216094630.345d2889@phoenix.local>
In-Reply-To: <20261216031631.1723200-1-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
 <20261216031631.1723200-1-dimon.zhao@nebula-matrix.com>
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

On Wed, 16 Dec 2026 11:16:28 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> Flush posted writes once per Leonis mailbox queue configuration
> table. Keep the 400 us wait after the queue control update and the
> original mailbox doorbell delays.
> 
> Place the Rx startup wrap flag in bit 15 of the tail field. Initial
> provisioning leaves the producer index and wrap flag at zero, so
> startup still writes the queue ID alone.
> 
> Tested on Leonis M18120 with firmware 1.5.19 (build 20261118).
> The tests covered both PFs in coexistence mode, native PF1, and
> a native VF from each PF. Native mailbox queue bring-up and reset
> were exercised twice per configuration, with zero mailbox timeouts.
> 
> Changes in v3
> - Describe the Rx startup tail change as an encoding cleanup and
>   explain why both expressions write the queue ID alone at startup.
> 
> Changes in v2
> - Flush the mailbox configuration writes once per table and retain
>   the wait for queue state changes.
> - Include the Rx startup tail encoding and explain the initial
>   doorbell value.
> - Keep Tx and Rx runtime doorbell notifications in the Draco
>   datapath series.
> 
> Dimon Zhao (2):
>   net/nbl: flush Leonis mailbox writes once per table
>   net/nbl: align Leonis Rx startup tail encoding


Applied to next-net

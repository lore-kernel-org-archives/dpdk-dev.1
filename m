Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC6C606A691
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Hxen18hp
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 08D884062C;
	Fri, 18 Dec 2026 17:47:25 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 6CCF74060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 17:47:23 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b931543721so1333322a91.3
 for <dev@dpdk.org>; Fri, 18 Dec 2026 08:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797612441;
 x=1798217241; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MRt3HClO3EH1U7YWO79i1dIwGLREC5mWlz99ofKLfOM=;
 b=Hxen18hpu7aC7Oe6h/0xZ4uJuFqFIE1ySJu68m7vNHX3Bk11y+NvGshWvN2KQiesMb
 puEPTbRap4PwFt4Cpy9EQsnB6zV/F4v6oPnwWA6F4ktHpov0bSKV5kHARXC+A9WqfzkY
 oYPY3CKFfk1G/CwfhujvatIOiJfds+XOHXULX0MqlcdWAOo0cVSdazg6y/qTeDmxYyai
 T6RzUgpniJf9ZyzDJgfwLoxNFKWhor5hjD434umxilRzQfelx2zJTe29e8KMgAZsH6B7
 MwKTA16Z05AHnt4A5PheYOgVXYFBUJeVBN8OKqUeChuFqWkJv5A7fa7Us54xiel8xjH8
 dMUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612441; x=1798217241;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MRt3HClO3EH1U7YWO79i1dIwGLREC5mWlz99ofKLfOM=;
 b=0ktscnY+5B1nmDfrgGFAwBMXecC3lwR4eWlzIcSFxaMDSlqCPBFIQhfz5je6Cja1SQ
 CHxbNTsp2j/ga4Bl3OlmeZTP6X6H0CGW2UxLS/t9+y9m3rJOGUruYxwlkICmcR8JCbon
 ZLYxK2ZMtmguFaazBWVIrT+9ohTduEUrs7dIKOTiRQ8loAhyIoVn5Vexs6SuFBE3syQ9
 aT6cV+CygK3c6ie/k723UsnHwoNJsakA+Q1xczQNxcgk2XalCNSFJx88FPNZilUP8suz
 GIYIOloT9C72tdMJFhYauqUxo4Wxn+7a3woDOvtmsbuhrZA8YRr8sZM/G3+2yC5pQu70
 4eSA==
X-Gm-Message-State: AB4q+uEmeOfPZyzZ4BikNTwWMAE2VwAQ2Rg3qB4mRHFPIa3rJsN/8+Wa
 EistStxSwd55XqvIaKBliAeireyKh6SxmAm/PL76nfw3CMvhJ8ErSv/4M1HEkXf9ils=
X-Gm-Gg: AZFdTZfwA5R3v1QKkT9ktHIglt1tB3rv7tyYIE0RI32k1l0CMqpPXdwbmfQE6EMgjg1
 xbqfYVoFRNFmzopgwUkS/nc1llP/GHBdTA/NbsHpYrZR6MZzdkDX4AiHrjqtvBBgspCK3zom8yy
 +f0JSlzQo2SOfcsQIooy7f6kavpCDmvhWOolCKOmrtsA6uNpGbvdT5vbN+vQNn3Aq7sPynGh4Tu
 6Sd6ySeTyBsaZvaNFkyNZlsBceQ5vT9PBjrLy6ckLO2P6uByxvtz2j3fGBQcwucxiXxfTkWndLD
 u4wOMCMxDpegovkcIXtxN+O8gAkNs1N5j8Ln+dPTsFAtDZOZrs/JOjPSzFpVh/8mqn8Q7P9hpJO
 eb/wE1gC7Ya++dSMbyMbPO8WOPCZsIyvs82xOtlZQqLHbCECUoLnWYT0GqTIfQWAeaxJ8vcpST9
 7elhuvUj6RnGUqXIMqUgphom+XDRXJcJsM2IlgH/tvlMKzbTSCe/6tzreKHgvwxXt/Bg87XZBOg
 rtEj46h2LlX9Xi+4D6sAII/EGIu+OFJRxe3uhO74sWYUPuNMbfH4WtNt7tB0kUV03alNcgLEMag
 rL4OLaVpr9pAhfC6pQoYG6pPgaVMh7vlvdZlH6HmCaZn1de7eRhlVl8ObchRYg8WI13WxqA4uGQ
 AkG5SgVeUpd96RgfM
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id
 98e67ed59e1d1-3b98f6733bdmr2610158a91.16.1797612441291; 
 Fri, 18 Dec 2026 08:47:21 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a6ae3csm313153a91.7.2026.12.18.08.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:47:21 -0800 (PST)
Date: Fri, 18 Dec 2026 08:47:19 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Anatoly Burakov <anatoly.burakov@intel.com>
Cc: dev@dpdk.org, Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: Re: [PATCH v1 9/9] net/iavf: advertise flow keep capability
Message-ID: <20261218084719.533907e0@phoenix.local>
In-Reply-To: <19a4eb89b86d1d463a7b815778c9beb4eeb8044e.1797602094.git.anatoly.burakov@intel.com>
References: <cover.1797602093.git.anatoly.burakov@intel.com>
 <19a4eb89b86d1d463a7b815778c9beb4eeb8044e.1797602094.git.anatoly.burakov@intel.com>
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

On Fri, 18 Dec 2026 13:56:02 +0000
Anatoly Burakov <anatoly.burakov@intel.com> wrote:

> The iavf driver's rte_flow implementation has always endeavored to keep
> flows across device restart, however it never advertised this
> capability.  Advertise it explicitly.t
> 
> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
> ---

OK but in general I prefer to keep bug fixes out of release notes.
The release notes are getting long on each release.

Also, not sure if this is covered for drivers in the existing feature
matrix. If not it would be worth having.

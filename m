Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D39606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 18:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hLNFYkCY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 09F0B4006C;
	Sat, 19 Dec 2026 19:35:58 +0100 (CET)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com
 [IPv6:2607:f8b0:4864:20::535])
 by mails.dpdk.org (Postfix) with ESMTPS id 6DB214006B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 19:35:56 +0100 (CET)
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so2617183a12.0
 for <dev@dpdk.org>; Sat, 19 Dec 2026 10:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797705355;
 x=1798310155; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oqNPj/YM0SE9TC4nfX96mJ0x7BQAY5TvAQgvhAskFBo=;
 b=hLNFYkCYKf6gUTh8V+99kRsj4ljVSxfJp4DyawHB65FklF+XcCOLHlH3JCNtXjC9AU
 RT266jl4i0PECDnOQZWOxSaYvF6Ks3Jgd0sztgWPGlSYjK6edwPRzulQgdCwBTawRGrn
 knSG4GyCF23yOTiXpE4m4jyVW+4NqG3gKISRwGD5BdVgUq0+a/uEReL0yoEcYmyzM49s
 id3jjwazylYgRMHpbswkIReiWz0ltpiN6dhsY5sDwY/lZPeM5upNFsqfeyLibQEfdaeI
 tWI0EWE7KqeAlmhCRLSE6BdBtgvfdbZ7Es0MyGYXhFRiWpWCdyF9cJ2tRdidNCpbOEmA
 oVUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705355; x=1798310155;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oqNPj/YM0SE9TC4nfX96mJ0x7BQAY5TvAQgvhAskFBo=;
 b=gYqD2itY7BXOD4ko5WkENjZQZUcMUrz7vORzguDlvCfHneDg+g0qshsoAPP/k/4efG
 bK7dySlDnf0RratC4lgyY3UnLCdWN7uVHPX9aYyYzGrtyy7aBp/si0vHxJEWRhp/LjSd
 ygZX/M4qD/JyWl+EGz8JTEnfXqw+l0HtpWc0HLv4oxHoz7m6p+crS3ogKUOYNTfOuM31
 YQiNQ0byzscl06zRNveldkTEkLL9t5W3x+pH7bCoKBCpE65fNdzC3xIig+mHvZA3N4y8
 D8SBUIWjAQPBzbN8Lrx9pZSAehWJrC9286jqr0jJYqU5o9UhtdqB8wxBZu/vEOIlqxjN
 /0Jg==
X-Gm-Message-State: AB4q+uFvLPlYq4JuveBuW36y7/tQ1o7aTtV0ZePnu15VcGJxzRiRFDqU
 6E14UxdFNWD2zotyWmI7CFFye6EcWRppw4JGBe7Ud/8xJy3yNZE1dvK8lex4KcOjKppjUfDQYWZ
 rpMuJsy4=
X-Gm-Gg: AZFdTZc6DgEu9laKvApZfDyID2z2EAxi/yUYWbXTD0qHIypJO/1EH/PkDVSEZVMD5A1
 dSH6jmTVvLE9eME/S2YycN2Ds470PtpyxBbfOx4oPzR3G8Y9Q3TuEYbhuDL2IH8eH1bTUxTYV4I
 b9vxH6PriqsbZLheKh7260KnDrSpgegRP+DJ+yGtXBIe7kGHM7I2rYsCFOaEPjpzT2aFrfsmlpO
 LbZLIEWftetWG3CZT3MZ1p37EhkXKOSt0VIQBUZLYriDcEn/k8rAhbyGhewqfCCCWZXVY9QzeK6
 ysy2uPZ5//Yd95MAeBumbBA/WTfdyBRAaMaBw2+vjLXKX14SWWhm4nAMyQlUPJj0xb//Ra/lL2T
 NI1vXODp9mi8HxcokMsmkD0gFQSNvNTRNyj/Lf0NxxF+FiCOtdwtF5zgsusd2bXL+GhrII8KeEi
 Yk656pQIg2RSFFjxL809610kku2Fm5iZ8hwaLpBjPybw3OFBm6FWFX6W0/o2/JsuqNrsN6vODaU
 cfh4Iy3KT/RKTVavsqXjp9fbBfUJKMFRycmSy+sUG4AEsZfdPtfxjuWuTLojiwqhVVU52sgFDpk
 3XpbNzg7TNLioHNtli+gwIlawa1zwqgakqgnDpv5RXZ113oGPofBRvt9BAJVCAz0jMjMKKb2PTI
 f+klh0iN6eeE1hyaiQ6Ct4/hDv95d8N5ib1MKGA==
X-Received: by 2002:a05:6a21:4eb8:b0:428:2012:4cf with SMTP id
 adf61e73a8af0-42cb689cbebmr2131035637.36.1797705354771; 
 Sat, 19 Dec 2026 10:35:54 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc77sm1891232a12.24.2026.12.19.10.35.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:35:54 -0800 (PST)
Date: Sat, 19 Dec 2026 10:35:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Liron Himi <lironh@marvell.com>
Subject: Re: [PATCH v2 22/22] net/mvpp2: remove redundant flow argument check
Message-ID: <20261219103552.5959ff37@phoenix.local>
In-Reply-To: <20261217202845.1535754-23-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
 <20261217202845.1535754-23-stephen@networkplumber.org>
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

On Thu, 17 Dec 2026 12:27:34 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> The checking of flow API args is now done in ethdev.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---

Recheck-request: ci/iol-mellanox-Functional

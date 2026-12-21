Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3E260BE704
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 17:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zj2Ew43N
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D8BD40041;
	Mon, 21 Dec 2026 18:40:48 +0100 (CET)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com
 [IPv6:2607:f8b0:4864:20::42a])
 by mails.dpdk.org (Postfix) with ESMTPS id 71AF34002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 18:40:47 +0100 (CET)
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8f2417f38baso1884657b3a.0
 for <dev@dpdk.org>; Mon, 21 Dec 2026 09:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797874846;
 x=1798479646; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q7/Ofulzfjt5OSN9emsnv7c10ZvzW/JRy541RbDyh3g=;
 b=Zj2Ew43N2tzxZYEIYgAtVvMDIKu0GLkjLLVXJJDUnIHwVc3ZfWJuf15s2lzy0xpUIk
 m6QTU50VPe0FkjNstT1rh9eySL97mm3XqwVoqZm+uQqROmJM1vm6qRY8IadaL0s+RFFf
 mDamU0MCPzuqH05xftg6Ja+Z44RPDMgd0fQjCBxp77TbzdLl9ijKH3T8bwMPG8firdlA
 NhqVsTXJoEKhpaffAoqhmoQsIztU9kHJHMKIZsznurnJpnbFs8YwDalRvmLn7kIH4gbT
 7jVNSHKNFxI11ArjHOebwNhYniiGJ+KJqdJU1FK2JVYlFXCrsciHa7F35Ys9pGyQA2Kj
 yptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874846; x=1798479646;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q7/Ofulzfjt5OSN9emsnv7c10ZvzW/JRy541RbDyh3g=;
 b=Nz40ynLqbL62HA/tQ/UI3bZtAcVbedh0FiajyhqtUcIILljrCJ2G+0IHA6fEPwGGkK
 trMRKG6727ES7Xll0CwI/2ufQlMIrK4+iS/g9SgBzp33MHZRbAPcoNneDcSfifeszgY4
 jTE3GXt3JjtECDU7fq6nSxnPZBtbpUBH5l9FXsfQsxgEC8G3t+rQrJR4+l/DPW4Xg1QI
 vutKD7CvvfoX7ef15+Cht0uDwKWDVVhRC2hd4E7CqB0TRYog132QzAQMG4ELLDO6DiRF
 vNaVQW9vO8X2EHPFplkdZxgQx0qngextcRMtMGX4u+rpc6Qwtk8aWjQOzwrGqLd/7Uy8
 4XEw==
X-Forwarded-Encrypted: i=1;
 AL+hErGaNxyYlNrnlAfwgIGmfkl2vPMBlZZh9Ta2KHJyIvdgB+aT/UsjH5if/ShMIlwMROzGiuc=@dpdk.org
X-Gm-Message-State: AB4q+uHBzQaao8zAPEuLl5pcNiL7BuKLbVtIUc4mP8DywTU7gZorgbIX
 l4IDMz8z0JAEhmrzunmOZxpMhKNfigN6a9kBB2hG0/DxFEQCmfHqNcifE3D8GYTxR5Y=
X-Gm-Gg: AZFdTZd6IJTt6+fXARScjYQa1lxgOUoHOJVwouE9Cg86otrXzbDk98IeB/yykvCsGKb
 amB0YrpedzI7wVBffH2/IffZUlf2s8RHZ1gq6cQbKafQQtu0Zav2YvABSOFCG/RsdBu56EculCa
 mcgurxh5ywk95b2tef+bz5FNGnIbmPXjrRkPxt9Bsrlz7bSNmlmPiQZBm8gpjAc8b7NPL7Fal7n
 xAC+9ObkjJA1ek0cWuzIBB1n+RYQW1VR3trCgy6mzE+lGhBjDRP+kim1jdcT+AU2yYJtzD+2S25
 w0GOhwkjZCH65nNXO0x0b05IBlCu8KORRtvJUTJypyNN2vwelScyhXx9p993hM5Vtl/ly22ClYl
 S61hclk2QHv/mOKBOJ11/yx9xgqo1S9A+r/tTIi2ehGzgqSRz1pc3w9E32crcZqjxQQbOT4+iaR
 +cv9OQwWmmS3/b1qjxTTcAw01Wdzrm+qg/fF6huNg3g3T8KV47nE71GQvHq77DhHbdemPbF8A9r
 VBi7avBR1DBFXu3/JpnVIJy91L98d/ZwQtKLXJEeVcyTcFZMsfPBo5uLgHt32C5eFu4SAjy0HRB
 BnSZBmGzll2h6DopsRPl668Jvu52yh1pmNX6zjrGV6LJXybFQXWBxwnr2G0j0jeGFtfZgcFi8Gu
 5xXo4t1yUXgQ1NCyR5Q==
X-Received: by 2002:a17:90b:4990:b0:3bb:7744:67d2 with SMTP id
 98e67ed59e1d1-3bb774467ffmr4031416a91.54.1797874845616; 
 Mon, 21 Dec 2026 09:40:45 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afba3asm13571479a91.6.2026.12.21.09.40.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:40:45 -0800 (PST)
Date: Mon, 21 Dec 2026 09:40:42 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Thomas Monjalon <thomas@monjalon.net>
Cc: Wenbo Cao <caowenbo@mucse.com>, dev@dpdk.org, Anatoly Burakov
 <anatoly.burakov@intel.com>, yaojun@mucse.com, dong100@mucse.com
Subject: Re: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Message-ID: <20261221094042.022ad5a4@phoenix.local>
In-Reply-To: <gYKtQaJLQMO_Au9J0swo_g@monjalon.net>
References: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
 <20261219103358.2d2d93f4@phoenix.local>
 <471ACFF84FC71E71+20261221024025.1868692-1-caowenbo@mucse.com>
 <gYKtQaJLQMO_Au9J0swo_g@monjalon.net>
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

On Mon, 21 Dec 2026 11:52:32 +0100
Thomas Monjalon <thomas@monjalon.net> wrote:

> > 
> > Our preference is to retain two independent PMDs, net/rnp and
> > net/rnpgbe, with separate resource management, MAC operations and Rx/Tx
> > datapaths for each architecture.
> > 
> > Would this approach address your concerns?  
> 
> It looks reasonnable.
> Something even better would be to keep both PMDs in the same directory.
> You can register different drivers from the same directory.
> This way you simplify how code is shared.


Agreed look at e1000 for example of two drivers in same directory

Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E847606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 23:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kYFoOV//
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EF2C540259;
	Thu, 24 Dec 2026 00:58:50 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 82CFB4024D
 for <dev@dpdk.org>; Thu, 24 Dec 2026 00:58:49 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so2048110b3a.0
 for <dev@dpdk.org>; Wed, 23 Dec 2026 15:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798070328;
 x=1798675128; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lGmfsqU09+pDODxUyIV88f3HuEJcCjHxQy8Z2dcShcg=;
 b=kYFoOV//EyMx6J5wkdzrqNMvBodlnhaulft5Cks8kZryp36BAqp8tEOjLZYI10+FgK
 HZ7PPY1ljIqIpoMuVKBzt2GRtMQzWqDgrkVAj0cofuUXaaAU7cLfZwtM1DnTBGcN5j20
 l8mKD0v90/58jbS8VmAWw94ZHDm3H5b0fQZHKkAa9+VjeYF4Gqv4YVjQOkX13ng4UbV4
 ZKE/TPjnMCIlxMFLsLeUnLifl38SfGVLDphiW1llvId80/sHwLKSaOEclsIgNv4V+8m/
 hDAA9bz+xjcABgiLqpG7ENvPvd3k+UcxUw+p5gqDLj/mZvDY8YBikj20VJIxsD2712nk
 SttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070328; x=1798675128;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lGmfsqU09+pDODxUyIV88f3HuEJcCjHxQy8Z2dcShcg=;
 b=fC/vyoOqcBwf+o1YJtYPbPQw3pPTQHmOT0ODSVF9fmR5o2nPyEYu4PjNawHh8VGHo1
 1kWGSweT0z8KLqLGomvgHCa+OPVBU47ADCdn8bqFo9bxpekU+HP/kstTcX8RXb2Ib01m
 ulfeHK0J9qcRmCdauAdcwCnlqD5YZbpyhXqtmaUDB1Xc3bL1gvlnrXEfcoEcQ6urOpRV
 gBDrcYsOyCIjqATc19LvXi9ndj5YtFX6OJrBpjag/Q5xPEvxjlOPV5Vi5nvJosHeNMz8
 fe+pQCNtoKMemwClDP99ZbVt3zxrgFSuLC2YEVba5OWXuPTlBZr7+RRphGfohMjKMtYg
 8DWA==
X-Forwarded-Encrypted: i=1;
 AL+hErGqjYjrv+xxWfwQp6aRnzsFCNHluDgKwlsV9goJqDwe5SEd6iQ3LPQTh4Q5gAR3WKSosz8=@dpdk.org
X-Gm-Message-State: AB4q+uHHyu6JkcxXO7QLNbNrkQwSs4VlHhWRP9SOXNgTbVQB+CG2kaR1
 Es6n16XIIx2i6Qve1HzXDdqf9/OI4Z3PzKsc6d3BIYy0CsXdrVLmKj+veDKyukuu3XY=
X-Gm-Gg: AZFdTZcoNy3Xn3CdEsNySVszeyda2En2KI99CoTu+c3d2UHFDCRymKCoHuJ8JUXDo+i
 MyI2yiRw8Wmk6w0DeEcPHe+7AjA7yRvekZXkjgz1RQHkV9f+uCbQ+uUswA7HeHpUeCKRmOtAr6U
 pgFOXkzy7MvBVOhqDHAbcDrv6X7a5R4lKcQCVwh3FslaVY4/QpsoY5TeJHw4Td5Lw2A8dcxm94E
 M4U7UoTyVDnLMpmv1hcYYGyA0NuolQ6sfjNY5hjVUsLAGRw3cSj55SFduml8DfCeoH9WF5D0hja
 L/hyFMGNHIItiBb3JHMYERxN+bUTh+PhSWduCH94Rkw1je998m9ZhTfmHIQE4nkBFhVe6Yf6roq
 o6Q0YQvtt6diyY6tVbjqN1OL1Y1dqTw4FVtOxBm1JTQJp50OwxweoOcBTfn+8r9wRAeY78yUZqa
 4qFZvc1kZcpqM/v4yN6qoz2Cja4cVvqDt1EZKw//lcV1JpGw2VCV4sAx8K5fVW9KC9wbhNeovdA
 3wox4Lrct9CZVoDgcXXARJIOXeJyefgJA7JR2bVxZkbLfEOu6GWBCAVTFcICl2pm8TyIMIoSC2E
 rZQdc2Klvo5xGtjLtRz9vgRuZzSzJtkHCZsuzC7TbN2pKvm3byz2VXq4GoANG9zVUg2uBRHSSWb
 zFBM1W6ULe55W4ZZN
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id
 98e67ed59e1d1-3bbbb7c6cfemr6284837a91.53.1798070327780; 
 Wed, 23 Dec 2026 15:58:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d08f7c0sm12421943a12.1.2026.12.23.15.58.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:58:47 -0800 (PST)
Date: Wed, 23 Dec 2026 15:53:38 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Zhang Tengfei <zhtfdev@gmail.com>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang
 <zaiyuwang@trustnetic.com>, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH 1/2] net/txgbe: fix missing validation of FDIR device
 arguments
Message-ID: <20261223155338.2cfcba57@phoenix.local>
In-Reply-To: <20261223163636.43118-2-zhtfdev@gmail.com>
References: <20261223163636.43118-1-zhtfdev@gmail.com>
 <20261223163636.43118-2-zhtfdev@gmail.com>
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

On Thu, 24 Dec 2026 00:36:35 +0800
Zhang Tengfei <zhtfdev@gmail.com> wrote:

> An invalid packet buffer allocation can cause an invalid shift when
> sizing the FDIR hash table. A drop queue outside the range 0 to 127
> can be truncated when stored or programmed into the device.
> 
> Check both arguments during parsing and log an error before using
> the default for each invalid argument. Advertise the supported drop
> queue range in the parameter string.
> 
> Fixes: 7e18be9beef2 ("net/txgbe: add device arguments for FDIR")
> Cc: stable@dpdk.org
> Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
> ---

This patch is good. AI review comes up clear.

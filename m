Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390A7606A333
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q1BOA9Vj
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D8005401DB;
	Tue, 22 Dec 2026 18:11:36 +0100 (CET)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by mails.dpdk.org (Postfix) with ESMTPS id B6953401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:11:35 +0100 (CET)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f76bb5e893so7169725ad.2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797959494;
 x=1798564294; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Hfv2LSiVe7tY8rrwaP6/Z8gmrzjPYBQnLP5N1l1iWwo=;
 b=q1BOA9VjiYUlHzfRzG0PYu5e7mZ7BaaOKlKlJIhP1aWYMx1JjutSs1jSOLWjPlbr+p
 pjkW+oD9ubb6az+AzVmBORHgo6AUOjnCMkXh+B4gq8AA+1Md2awfzJwgc3B0U6tsyKSA
 +Drmn5qnY79zQtwOpyb0b5G2C7g2qZAdBak5Iso27xX6iNvuXIRxxYeZlBnJBX208fqF
 qEkh2FOWAZD3r7j4KBlWFnUAPARQy9z+dIfXA3Y5u78n3LGBOmy9RYGGY5aFnByBzBkT
 EAZ8zz3ELQ3nDlbkotG6b7anz51P2LEV1CmBs/y1FkVG1Gnl5aahdugZGC9EKPqeGOY7
 qt7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959494; x=1798564294;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hfv2LSiVe7tY8rrwaP6/Z8gmrzjPYBQnLP5N1l1iWwo=;
 b=RzjxYaQnlWZpIxGQRsQfx8GoktCLExReFYuNhMrI9XS1nLe2ENyXVTML0IkchA8Zza
 blc8dL7f17PVfUn+B3R6HLdjre5FA3eCMjMyjVIzqxDx59tFre9by7X9s0H0CGZb2VXk
 oHD63UR0W0uS6de7QWM1xPh0H6OclPtLlHnUcFCLPoYVqavTmD/jRLqdHwU9prayalOX
 TnjBVUNm8giBgXjKPZbmHHGblHU2u1O5Tf16y7PGIt60p9dkr2YdnzAbE6CaMVWK0nd7
 w894jaG/cswLuIGi+ceJJGBfajS4fIGjVEZJh+DJ8+4cl2aYzI6vIMQ9pvSmMrXPU27a
 wMag==
X-Gm-Message-State: AB4q+uEcfXk87vUQJtrn3je8G/UaeWcijVfBSl3rqetVMKBCwSLBac7+
 yfYRf+pPp7Td1KXHUAmxv7/UwVBQosXLdw6m3gpZJpj6MTaXnLlb3ODIGcw7zO09vpA=
X-Gm-Gg: AZFdTZeRX9bbllk94+egrXnFs9qaX2mc3oFv04m9Gk7D/jjSulOTqtS9iJjEPibjWb1
 8Uu6q+OR1DFaL7bSy4HpMme7r2eMVdt2SJ9nHlm6hS3rjktCGSf3oZko8gftqKTiuEhvR/SnNnA
 u3aKs+ATcxfCLwhNrA9b6I2cG+tryYr60IOYNFkqfSEeIx1Ctv/rzpfb097OpyYZoNB10DbxBZN
 EYU+cXzwG9BUgz0DjbIoRvuQjge8kHda03CXYmLXIHM2gWPPx9orzZOMQyJNf8NmxvnhehWwF8h
 vX/3b8vUvtrtFGjcK5IWvY+SCwrKSaeX4+0116dD/H08+Kxd6YhgSAZ7tFweAHaTPmwZ8K1YmPE
 S5bBhqgOvGpia46Beo2xuf9+7rIFCA7aGIiBE4Bkz229lxSS0syXHOYrXnxgsTEvOCZbTrbKm/u
 2wk5x51ciB/pUYTU9J7butn69rzrUycKyNsXc/nEBcOc9Ifn5D4dboFvTAlXxHYbRADNQ+R/yQO
 c1sKgu3pJaEJ4Suoj/LaY1uEsT9qJ21dMSg3Da+szv8jHHVI8ZFqSZGIzg931tNsDh+VJq9TMvg
 u0zsuiDIo0Nd0qgjFFM5NQfAusi70cTWE0SYt4Idb4IURixUKgHTes4RR49YJfYLuknmfMOQBnB
 f4Y8M6IjaUY9yCoz5
X-Received: by 2002:a17:903:166e:b0:2f7:5745:b753 with SMTP id
 d9443c01a7336-2f772387381mr26459255ad.55.1797959493873; 
 Tue, 22 Dec 2026 09:11:33 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628b576sm8903301b3a.44.2026.12.22.09.11.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:11:33 -0800 (PST)
Date: Tue, 22 Dec 2026 09:11:32 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: dev@dpdk.org, orika@nvidia.com, aman.deep.singh@intel.com, Joey Xing
 <joey.xing@jaguarmicro.com>
Subject: Re: [PATCH] app/testpmd: clear sample actions on parse failure
Message-ID: <20261222091132.471fba59@phoenix.local>
In-Reply-To: <20261222073602.966-1-linda.wang@jaguarmicro.com>
References: <20261222073602.966-1-linda.wang@jaguarmicro.com>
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

On Tue, 22 Dec 2026 15:36:02 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> set sample_actions stores the parsed actions into
> raw_sample_confs[idx].data while walking the list, and clears the buffer
> first. When the command is rejected in the middle of the walk, for
> example on an unsupported action, the actions stored so far stay in the
> profile, so a following "flow create ... sample index N" uses a
> truncated action list even though the set command reported an error.
> 
> The action count check has the same problem: the profile is already
> cleared and some actions are stored before it fires. Check the count
> before the buffer is touched, as actions_n includes the terminating END
> action, and clear the profile on the unsupported action path, so that a
> rejected command never leaves a partial list behind.
> 
> This is a follow-up to "app/testpmd: fix buffer overflow in sample
> action parsing" which is in next-net.
> 
> Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
> Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
> ---

Applied to next-net with minor cleanups: added Fixes tag, dropped
unneeded cast in memset, shortened the comment and commit message.

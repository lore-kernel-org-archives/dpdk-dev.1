Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106EB606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 23:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fbcUij4P
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EED00402A7;
	Thu,  3 Dec 2026 00:43:46 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id CA1E14028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 00:43:44 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso67826965ad.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 15:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796255023;
 x=1796859823; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d1pE6IBQBy1/KBU9FOiz4DDK1znKFC874HJcLDJyugc=;
 b=fbcUij4PSX5mesT0X7sfeKyxiQxx8Wmf9RiS9fP3KQK1dSqen7oJmSx8eEYLQQWKVu
 Nmu5eCHbvEi+X+My3Vsi5rWD2Gwv8bhkZ+Mn4a0j68LPaHeibk2caHqtZ9kqU7FVTKba
 sg58xYSM8AScAKv8B3nTi176NRcs2DcQLF7BbYDAtRjkAD/ly+tuHVmZFQfIbrG63cil
 d7VngPY1sV3vQZLbfbkQ05kpEoSu5AcVyOlTGjkkIUjXCnyxBJxC/zU9Zn+59qR5f6wl
 PfiyXp09Mq/W38gY3/LI37m+XKcOHWH0JyLyokikxLpdHt00UlZZXG4afuqzKbTcqfku
 mkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255023; x=1796859823;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d1pE6IBQBy1/KBU9FOiz4DDK1znKFC874HJcLDJyugc=;
 b=Botc5IUgPepMkjxo4JKIQhnwYlaKGz0ClvEZdkRFN7v1KfmVWFw+iUB2H8kyj4QiMs
 HXN1Py9f1BxraYv/lYRYog6AZPDYTy20POoL3FepLaGKflpBO+vhCLVqt9+/gDP39y22
 SzO90/+RLKS/w960zdvn4OE7MW/IPRWJZ02a8wte9nLQRfUDeoeMhZj+i2mh3S0xfJXj
 E8SrJBQFyg9Bov0Yo5/xX6+xqmdfNig015OsciGKCdq5b3FOWcyz9XnLUAbbD1LtS4yc
 u9PuZ9bp1qkFLkvC5mQrG/fZ+xmZxiWXKItpp5YIuj2lDGNxBCmRMEjn8wK0ApWCzoEb
 hgAQ==
X-Gm-Message-State: APuU4Z/6UDU5iKzUCI348wOYEzQ7OM9D1ZUEiPDomBCbNDZCIOLVds6h
 6CxAKBPctWhFPdg9q7TUt2qcXfMEr4f/gX6eoPboczV5hn0i9SWFlefp0yDAy12Clt4=
X-Gm-Gg: AZFdTZePpN60Sz6s5BqRHlms/Ay74kcrET4hz9fKTJQ4oJztJgTX78Bg5Yr6Mh5eCVy
 dGlSIs+LdPgJSezRfW0MTE7XOEfC4HPzLZAOFthh5yErN4FutnNfSypVcYAK9QC8JLAGidae97t
 41YzqpmEgeDkALCaicFGtR+e8lgu7SfTKLd30cELP+WcptMbPaPQs8lWzZOgbH/QsRM0eau4Jhn
 8gT6LBTCVC5krFHLAurX0I/aNtOewDS1YI/pBNIXO+MSc08Bz/CyOGWIBfuPg5/p4eryylQhava
 YQ4sL6Gxrxg82i0wBLfOztAFLUsBPFIQ1Jw9b2ddm77mOGmSGRppUqn45PxPzwxxaQksEBiGtAy
 GuQ4s4w7TMtdF0VjYXnyGo3JBFhdCQVb66J65bWelv2omx/XqtiVc/UPQE7MAS7MJeZ7Nw2OStj
 nEBy1i8BP3ac6nxetvdK7EtuVM53o0UXAksKgofS9g9yfzST8zneFDx4NxwdhPLsGzNqVQ2cxT9
 xDAcXUDArw1OBTNkW/m76FRE5b85UqUfwXRRsA13uZgnxlKr5F/hIlzzzAvQf8q84owYcBRiXgy
 spVSjLwVehrdjDLPS97RqFgeZRSvXDNLJRj3kStlX7mYwDI2qo/ANtgTXmqJLYc4Df42Ba8=
X-Received: by 2002:a17:90b:4d86:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b41c93b159mr35871795a91.28.1796255022824; 
 Wed, 02 Dec 2026 15:43:42 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce103a1ce7asm3067614a12.0.2026.12.02.15.43.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:43:42 -0800 (PST)
Date: Wed, 2 Dec 2026 15:43:40 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v3 2/2] net/af_packet: add iouring Tx acceleration
Message-ID: <20261202154340.187472ba@phoenix.local>
In-Reply-To: <20261202185420.17858-3-scott.k.mitch1@gmail.com>
References: <20261201223626.97745-1-scott.k.mitch1@gmail.com>
 <20261202185420.17858-1-scott.k.mitch1@gmail.com>
 <20261202185420.17858-3-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 10:54:20 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> +/* Helper: Count this process's io_uring SQPOLL threads (comm "iou-sqp-<pid>"), or -1. */
> +static int
> +count_sqpoll_threads(void)
> +{
> +	char path[PATH_MAX], comm[32];
> +	struct dirent *de;
> +	DIR *dir;
> +	FILE *f;
> +	int n = 0;
> +
> +	dir = opendir("/proc/self/task");
> +	if (dir == NULL)
> +		return -1;
> +	while ((de = readdir(dir)) != NULL) {
> +		if (de->d_name[0] == '.')
> +			continue;
> +		snprintf(path, sizeof(path), "/proc/self/task/%s/comm", de->d_name);
> +		f = fopen(path, "r");
> +		if (f == NULL)
> +			continue;
> +		if (fgets(comm, sizeof(comm), f) != NULL && strncmp(comm, "iou-sqp-", 8) == 0)
> +			n++;
> +		fclose(f);
> +	}
> +	closedir(dir);
> +	return n;
> +}

NAK
Depending on internals like this is recipe for future disaster.

The test should not be looking at how ring is implemented.

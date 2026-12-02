Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E28606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXBWds1Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5A70D402E7;
	Wed,  2 Dec 2026 18:00:05 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id C4621402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:00:03 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so116659935ad.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796230802;
 x=1796835602; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kkcIBfC7ZZLvckcC1W9ixnfAGC2xaldsvMx4L9+UixQ=;
 b=sXBWds1QkblY2yuoHkpM72OHr2LS3hhPEuqQQpW/tIwKMIo2vqySsWXVclH+Xb6EBW
 omYMO9ESvbd51tMjstGn3Au4d0NA3UA3b7yv7L7eIohMBkoWlpUhgdx4ATupBWQjNTuu
 piIQbnvtJ22b7E49fuOizMQx38bgbp6+VcYBenGUi4HlC5iwcUes59SzV7ziKKC2uIy0
 LXvOQJznLx0APuezm43/+zfsXhIXe//gZ+umP4AMqr8EXaKdhb+HXXTSoy/K5nCM40q8
 a5feiHshFlKk7/t2NPDnTptKfFXscTyUIhzIly6oEWMmf5JLgZQ+q+jyNUUhe692jwZW
 ECnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230802; x=1796835602;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kkcIBfC7ZZLvckcC1W9ixnfAGC2xaldsvMx4L9+UixQ=;
 b=OowYhOacAI+5qqltN99SUj41IPx7Wsf2r+F9XlN4/0ib1kM8hLU8NfBYM4DTh6Qelj
 fU0wpkhsKDEb4gENuj/wugumLznLebg9AaBJsicL0FYZadJHfMBX0k3tGo3Lz5ko+Jj9
 YgCzYJHc0ieCW40C6+zlTwJOMWPWOZY1m197Fkd+Yx6FkCoHNT9Ow8rVWz9+ZgdunEAm
 Ccs5x/J5bN51w4dkeHOPAFwbTi0don9vTXOW50XFpZ66sVgegBha6ZJz9pCZqV3Vy0Gf
 GFeqqn78ae1UgZlqK/sDUShRMHVULSreWBq2srZokfqA9j3Mrv3f12G5s1M6w5uowIFV
 X1KA==
X-Gm-Message-State: APuU4Z/I2wDlE4Nm6vYQV1+ArAnZdspIqY1RJDOaEWIe4J0h5+xqiiaN
 eLB/y6Pkj4KGktkO7bkDmx7qs6JknNp1By4+QeWx7239vKT5Z9WxV+SnvcaGM5AOUu0=
X-Gm-Gg: AZFdTZezf53+jE9ijHH+RRb58AQRNw/fG42SI9SdhoiniLT3BXaz7yOkNOdpa8xslBa
 PbDRbYN9v9j0quYb8dx1S8WNYN8xpXQTHEkUApB7x4G00Jqw52DfpKW3ix+wxfpnfvEEO9CDDn+
 1TVbBNHYS/9IG6gMU4SwAEn22UMyqtCsV2UQob0JZZ56+frDC+CZPBy6FJJYGINbbtpR4rDwZHj
 +qPUvRJ9LrNtktE4H/NDpSD0zVN3w0IXnKH7AotDc3ehaNUhrhK5h4HUhbw+boQzTCVs4Gz29vD
 lrRXJSuDr86VdMwwXjqWjYrU46v7mc4hPBnYtHNivNRay3sV1f0qx7A4+o7//AwbmOz5ZcVF3zM
 UlRqX1X7bB2pmD9VjHoxBJm6Jlcgl2XzHktI5qTCDd8ffuE85/iQoIOFSZMxMqmRv4READH4pBU
 iE662DVdsXvxpuWlXZ0+mPF5fpnPN5eUVUj9sgY6y2vdyoKRKyDCluUST87P24JL4Gl3Dav9K2p
 cbKqQcwXpj9iI93I91ZcLLVvTGgxco9XH9WXopzWxDQHM0JyZ2k0hw0x6/MDiIQ/ckkBv0S3szj
 NOvXdPCfU789AszwRE/EZ0WkoajnhaiuVeIjJPvBQwSU20mdhg3yMiK83kwHY+6FG/ypqw==
X-Received: by 2002:a17:903:3783:b0:2ed:379:1596 with SMTP id
 d9443c01a7336-2f03f1cf700mr483149665ad.19.1796230802197; 
 Wed, 02 Dec 2026 09:00:02 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0b58fce71sm152878675ad.45.2026.12.02.09.00.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:00:01 -0800 (PST)
Date: Wed, 2 Dec 2026 08:59:59 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: scott.k.mitch1@gmail.com
Cc: dev@dpdk.org
Subject: Re: [RFC v1] net/af_packet: add io_uring TX acceleration
Message-ID: <20261202085959.396b26b1@phoenix.local>
In-Reply-To: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
References: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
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

On Wed,  4 Feb 2026 08:12:02 -0800
scott.k.mitch1@gmail.com wrote:

> +	RTE_SET_USED(internals);
> +	RTE_SET_USED(numa_node);
> +	RTE_SET_USED(nb_queues);
> +	RTE_SET_USED(tx_io_uring_kq_cores_size);
> +	RTE_SET_USED(tx_io_uring_wq_num);

My personal preference is to use __rte_unused attribute on the parameters
rather than these kind of macros.

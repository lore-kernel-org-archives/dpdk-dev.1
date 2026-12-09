Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DBA606A687
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qbPDdj60
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4AC64406BB;
	Wed,  9 Dec 2026 17:44:04 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 36FEE4028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:44:02 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso10135a91.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 08:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796834640;
 x=1797439440; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UYCTa2+p/jzgOPwtLB2Qa3U4rMsOC3oF/p9Qxd5wRSo=;
 b=qbPDdj60RXAGn873wk8uF6aqJ/CVYqG88kAw9vOic1CLmdLoh99zjr1ASMr6CwmWB2
 D2cwPGSU04SwKcFrNcTXvXdX7k9Evp4e7OGOsDxkIj6rMgBoG5Oe0yZeU/kCtNhmjmuV
 H+Q8ug7BA0PgRZnedGOSzMPqeBcEJkQY5X9OxONEcWwLxI/8TsX/tZO71D37A9Eox7g7
 cMWO2pnXPfDm7oCCqDF6Pyg9/kebL9swsPTb8HCGdqKCkB7N5JTSBb3pfUUT6ngDpru6
 yCiFp7bbX+Jju6m6uK7bUMfVMdZHcWOk2jqd0z9xusez3BfRha2phDtJj1YJha1hPWFs
 3bxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834640; x=1797439440;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UYCTa2+p/jzgOPwtLB2Qa3U4rMsOC3oF/p9Qxd5wRSo=;
 b=hOkF3m5Oxjl13HyHq5o7OXIGI1++r9WQ+72vrmJ/yJj80aDe4myyrlDr23m5S+yqVT
 KJehhsi3XskMuxN0oPMwol6hrLrxdT/BxfI0FRsN10RPx+j7uV0rpThf9OPCSNolyAO2
 9++nPDbQQyTaNM3lgDDzMJdI2PgcYAmU5fyyRK5SLulFcxrvtgfQBoTsIEbpb7RakUtQ
 5dITnqer9ZTy4LFWWeY0gu668nfm52LJaBvsOxjCm+qHqpvZVCzgtgWo7yZO9Y+cwHDL
 3nUhZe8XTgW6MzgF4QHOG88DUnaWp9QF+8/yjWq3k9hMhM/AHokPdyY9YT3YVGWpkeSm
 G++A==
X-Forwarded-Encrypted: i=1;
 AL+hErFoSj+LumVcXiyXNZpADbSK3746o2GYDNZqnvq9Y7EA92gGNP8Xso8N6PhONgUN/GBW/Bs=@dpdk.org
X-Gm-Message-State: AB4q+uGqKWJskQuZt9cHfGwcM4UIhZY3hnpYgRzr1r/sMTJzAMvAXJVn
 l1iS9Lt8p95sBPJuZ3M8XeaDOPk6TpS17ZJVBByiD5NMIFl31r299cMZe/Oz0VNH3ug=
X-Gm-Gg: AZFdTZeHx3OfBImcBZIkoFGrU0EclhmW3/VU4b5kHssjh/oPruuXkxMSJth/F8ljzo6
 cBo4Cf28QxRBfyz5zdFzsD4BvCNbB8mckiRaZDrspbGuwcDui6RkX+cigjagjvNGC8bzaXYQIfH
 Y2kiz8xAJVGiG+kDH2oPhSr892FbxPl1KHxx+UcL8oDYcG86NvsNGREvifxjVPCOofX4+BNahKm
 sj276RwSEfTD/y15k04ccrCOXIQCQxJWq9+6PT3fj9jNz2CiE8YD1qYk3AG1W5eyxW7Ghbyo6rq
 d1yc7QI+anVqG0wT/sYQPpqg+OhcsoxevFCIyxFbP9ft45DHTEgGlLxPBz+x7zntj788JPfvICS
 WbQmXt1KTNGzfPZlYzO5wfQK7QojV7qBbFdd1XpqWON4JeqViORq05h3VHUmTF+eiHt30XvwyhZ
 wfrsrPgl0UH4NQm+fsdjIg+xSrnmvE6Pw2l95O96kiAN279MraCk0t6zGwbznCiGE1+4OFuJDWl
 NnVa6hH058DUqH3GPaQ3PGW1xJrdbjWt5XTXAmDTLUZTUPWmmLgBJRT9/hkY4JWU5tE2vFrZTVo
 wGq72elfApzCVWzI7xdrPh2keoJFROXGKfx3GyZVlXSOKZTkScIPvQD9Uk9pEt7gRAsbXw==
X-Received: by 2002:a17:90b:3d4e:b0:3b0:a757:e370 with SMTP id
 98e67ed59e1d1-3b89d162276mr11558a91.42.1796834640352; 
 Wed, 09 Dec 2026 08:44:00 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d2104bbsm12990a91.1.2026.12.09.08.43.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:44:00 -0800 (PST)
Date: Wed, 9 Dec 2026 08:43:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: marcel@telka.sk
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH] ethdev: fix race in rte_eth_dev_get_name_by_port()
Message-ID: <20261209084352.67d1273d@phoenix.local>
In-Reply-To: <20261209145337.663357-1-marcel@telka.sk>
References: <20261209145337.663357-1-marcel@telka.sk>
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

On Wed,  9 Dec 2026 15:53:36 +0100
marcel@telka.sk wrote:

> From: Marcel Telka <marcel@telka.sk>
> 
> RTE_ETH_VALID_PORTID_OR_ERR_RET() checks port_id before
> rte_mcfg_ethdev_get_lock() is acquired, so it races with a concurrent
> rte_eth_dev_close() -> rte_eth_dev_release_port(), which performs the
> following under that same lock: sets state to RTE_ETH_DEV_UNUSED,
> zeroes the port's rte_eth_dev_data, and, if it was the last allocated
> port, frees the whole shared memzone and sets eth_dev_shared_data
> itself to NULL.
> 
> If the unsynchronized check passes an instant before such a close
> completes, the subsequent read under the lock observes data that has
> already changed: either this port's own name has been zeroed (the
> function wrongly returns success with an empty name instead of
> -ENODEV), or, when it was the last port, eth_dev_shared_data is NULL
> and the read crashes.
> 
> Re-check port validity inside the lock, right before the read, since
> the state write and the later data invalidation both happen within
> rte_eth_dev_release_port()'s single locked section: a lock holder that
> observes one is guaranteed to also observe the other.
> 
> Bugzilla ID: 2176
> Fixes: 5fa337858df6 ("ethdev: protect shared memory accesses under one lock")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Marcel Telka <marcel@telka.sk>
> ---

I would go ahead remove the earlier port_id check as well.
This is not fast path code and the overhead of getting the lock is
trivial here.

Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B10E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KF4Z7bYn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4FEB940DFD;
	Thu, 10 Dec 2026 18:58:28 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id C03E940041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 18:58:26 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so578467b3a.0
 for <dev@dpdk.org>; Thu, 10 Dec 2026 09:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796925505;
 x=1797530305; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BqmJCp91ynam8eijGSssGeWNXCeP63eLnsbEs95Tp5w=;
 b=KF4Z7bYnnQ6+YTzQ/FIxDk6rkHYvep4AYKa93bV5rIrFK0v1u3WSy7yy4rYA1gNJAy
 BDluTix3GifKfYwExSOHmaz5GdqwMGx+7ApvSlzNCj8zWjdEs0aZaCrEKG8gnJDNlJ2R
 939MgNhGVkAATMP/POKLPDHQVM98IkW+PVvOxgteA9rQ9sqJbnndPPhKhSE0RCKXzVbp
 Jl7dPTXgF/1ydznMZY6y/Cp7Q5XfjYxDGE2kM1mPniFY+5HO45GToEMi+OiQ29Kn/dg4
 R4nQY9X2D563Piy4+jQFN1P7yIw0BAwh5v7/Ek2tfaj5+DlgS4Q+SiDLyaHRAwwUnSEV
 hUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796925505; x=1797530305;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BqmJCp91ynam8eijGSssGeWNXCeP63eLnsbEs95Tp5w=;
 b=ySqKJIcWmlG9Dirad8cL9q9/xIp8RulbJ1aauD74W3HU2s/PDZ1LGmkztUMbyAN9Ia
 ERpjkkc2JEB3fgYFsLliJPIpSSfvus7HXjem/UibEKI83oxjPBGRXPvqkseVyiVJcFSh
 eJcX3q9i7LytiOf1J3F3J/JtE82DTgDi4m16m87QDD9V9+guzTsr8Tfkflgz+9rZYNVe
 Fqd2M83ozrOvXrBgWuY5hgXvKKr4rhLBaUtWvYPiNos0HHGHRVGJxgwLUWol5vpzzi2B
 fTvh8pyxGJCkZeeTOl3Lu4t3ev/QFj7N/lKkQkD98Fg6GxxizIsY7OvZCKnPF/e9zAgm
 K7kw==
X-Forwarded-Encrypted: i=1;
 AL+hErE2FWBOvGjuMfRYXCinnmIG9HMHO0TQssO9SiQ0vTNs1E/8VjsjAwU0tmMiW6pAWXOfKLw=@dpdk.org
X-Gm-Message-State: AB4q+uFmPk9JKq6IFIi3mMcKh19kArHROcX3nlbk1HHJGIym2bF9Y7py
 +U1VBjPO6+wY8rCHXrbrIo4VhLvJAEn3VIhpWlj29uOf5pUfmlQzH+XpD+z86SQgCKM=
X-Gm-Gg: AZFdTZe/KYC7daJ+5OwNMwduaUPxKk1Y/3gk+vvNJKk6QYOEQ7OCZV5eh7DzLzqtx4e
 kD8gB829+OCjKcUhy9DsJ9CnTRqFKgZ/RQ826xmppX7BoLLenUNTAo/hdPew/mf6D+YYKuR1Rua
 qEWc03XJUYGl72WXq3MBmIjEuvXbpi9j+xtnZw0PpDeQQOAjgvs0rDWUfqLH0S8TIAw7McYTWlk
 jBskJLZr9mS46iWrivkZWD0gzPhxcUGRaGgtgYRJri06Ewvu2Fppa4TrzbzxIlGom9Hk2hlAm6K
 xxysFse0RSryyEB95OKsbbAiPT1/bKskD1W9sp2GOpYg9prk5k8FcuVi6NtwalPb/A2a8qbl5GW
 tX2oA+kZTYWvyvc/nN6ECNXmgfmcUaspe0IC2B5gX4JHeM8iAu0ZhuuBAEaXa2GtyIkj5PMMtoD
 9EEfsEAr3rcl/pEC5QS60aIm0PPachgDRyXqemZuu3+Fb1FYOapCWDGWn14OTxtBcJh8e6gbsns
 fOnbsmEUjsGsYlbOX1JYpjrtW+Sbw7X6p7sH+q8pTvuUzJkq356dxjydITis6UPbpehhiC19s5k
 96x0pOfiimhzYnvM43oI+Nlh3N2AwH27R9pzR+cMbs72k+67c2dMp0qikCSC9WfEnpHIWUg=
X-Received: by 2002:a17:90b:57c6:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b86f746243mr6979428a91.46.1796925505173; 
 Thu, 10 Dec 2026 09:58:25 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b951b65fsm37227a91.7.2026.12.10.09.58.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:58:24 -0800 (PST)
Date: Thu, 10 Dec 2026 09:58:22 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Marcel Telka <marcel@telka.sk>
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH] ethdev: fix race in rte_eth_dev_get_name_by_port()
Message-ID: <20261210095822.3691d3db@phoenix.local>
In-Reply-To: <20261210102004.142164-2-marcel@telka.sk>
References: <20261209084352.67d1273d@phoenix.local>
 <20261210102004.142164-2-marcel@telka.sk>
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

On Thu, 10 Dec 2026 11:20:05 +0100
Marcel Telka <marcel@telka.sk> wrote:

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

This change is small and only makes the existing locked section
consistent, so I will take it in next-net.N

But an application that has a close racing with other use of the
port is still in troubled waters and likely to have other issues.
For example, the name returned might refer to a port that is closed
by the time the caller looks at it. The ethdev control path is not
thread safe (see doc/guides/prog_guide/thread_safety.rst) and this
patch does not change that.

It also only helps within one process. Port state is per-process,
so a secondary does not see a close done by the primary and the
recheck passes there.

Please do not send more patches of this kind that add locking to
other ethdev control functions. Those will be rejected.

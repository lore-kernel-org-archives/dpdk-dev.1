Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B580E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a0lsOluO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1963F4029E;
	Thu, 10 Dec 2026 18:44:10 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id C22F340041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 18:44:08 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso8440975ad.0
 for <dev@dpdk.org>; Thu, 10 Dec 2026 09:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796924647;
 x=1797529447; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LWqgCdPAf9jnbk4FX5gCSbJtKSL4/4A7conF2eLUtiE=;
 b=a0lsOluO9XYmN8SMbpoTKcHmOu8uC9oSlAU67Gz+MH7G1rlUv3ssfafrdQES4NuE2s
 sAHP7luVEvRNJpNvMoOGHWqU/HaXKFl1AQmQfscd9tABmQTxrcY2cASw7dHimb+9ZpLp
 4HgHvkXu/r2Po7gYknJlo4Lp54Zew8WM6CX5z6l3QQeeVkUuoVaAS39dsrT8otPKCRex
 AM7kxEpt37fA0vlzf4zLQ1AEJAjmA5B2TUhUggrLEfp/1r8HIuLKm7rBVf298vGFg97P
 Uo6NHh9Z3XYLtBN3V/bHCgm/UaJ70ol7kMh/JjY69E7E+M+yvJRn3eXhZP0xitSa4GFN
 Mf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796924647; x=1797529447;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LWqgCdPAf9jnbk4FX5gCSbJtKSL4/4A7conF2eLUtiE=;
 b=iY9J6QqPZTL0h3F9kZESiReBvtVirlKzNAB8fghfOEFN/hJOErSCKCNE18e4+a9R7H
 utwtR4lkIRVF/py7rMChgCmsAZlxm37jBmZvQ31X4MWyEp40FXYAYpr/ENltlek0Gm0N
 KbL0jSkBGswPBEyk/XlNz1kU7xZiUuKnStddTHkrKgWyMgC0lGwvRXqnjbwzu5C9byI+
 Smks3gwr0iZ60XPHPF6a0CDzwaVwfnuRl3wczVCyEf8nWzjMJZ/zlyywx5QO+PiRdn/H
 YnOAsHcVoBkKUzU1OZxGqxTjSQt5h1BWZLb075HrEsDeMXenFTisVCuuyZqmr/Xy6a5R
 16Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErE12FRPEIOFVfrqq+U7JzfFhQ+nWElA0tJCS2O3mh3H3TYhAs2oNVR/oKoPycQLdzsdKa4=@dpdk.org
X-Gm-Message-State: AB4q+uEKbFrIUxkT4WqW5pE5O8eY7MbtIIswQKLOyf1KeFe4puyA+Yzg
 by1FFigwLYtq7UohBchTIeHWdSrbT7fuQ9y+fTc3pD4VEX0mK9hyBBqMRy3q/TScQhkICoMoak4
 dlhgikns=
X-Gm-Gg: AZFdTZd6icqRWHAx7HloMtYO7KAJkld8SZ6fRoosZ4/7U9nvLie/Iwck5BsMnNWo8JX
 73nz6JHYtIY+qVgBt8p6fU5MHWDzSwcmBihsMgI8YwgW11KIiDOnNLoW53iTw5dB2SJ8HHCOS1v
 gHxz/DR7DS2I3lOiw7AHJPyhuUQD2tFxMjyf/dUlxUv2B6w26mSMUwNOs4td3BhrefCqK/HyHWc
 TL3dQcafxLu13gJfGtJf5ZPum7k2kKf2FHVfQ9vGsm5FWtqvFygf9FHsdeZ+RvogRxZPWtZh6Qf
 OAvFIVNXh/T6+h631e0FmKJyrAxXwNiuwghubClesshm3Uo4qMY9nZg0rD48DyKprNo2Dr58Liq
 7dT4eyLYD85nSewtrjRpnZofN9Iislqe2C/Xo+jWJoUHM9Jw+BT/WSMOI7mHbGTmp6XwL+rd3fF
 a5Xemd9xjbgjWtJBZ+nei6TMXajSwEXIR0dSzD/TbBXLzh5hVT0cO4MjAnVyHE6m5jGazPMHDN0
 AWqeXd8HKIUVOlVNO0HpoTMnE0qd8C9P9vwz4r6QhT7sFkD6TCGFer+THZhfcgRjjdOMTxduhnI
 5cFpPI0tXPo7kgmXyrkx+bvMNQByFlJCQnZarcZD/eZGWsUvNHPS9dB1BzgFSYLS6F21aCNHtgq
 UrAffgTHYw88Ps1nI
X-Received: by 2002:a17:902:e952:b0:2f1:e4fa:6383 with SMTP id
 d9443c01a7336-2f47b9fbdedmr897425ad.28.1796924646860; 
 Thu, 10 Dec 2026 09:44:06 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3b5708sm44190895ad.17.2026.12.10.09.44.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:44:06 -0800 (PST)
Date: Thu, 10 Dec 2026 09:44:03 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Marcel Telka <marcel@telka.sk>
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH] ethdev: fix race in rte_eth_find_next_owned_by()
Message-ID: <20261210094403.4b8b9efa@phoenix.local>
In-Reply-To: <20261210133227.2833-1-marcel@telka.sk>
References: <20261210133227.2833-1-marcel@telka.sk>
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

On Thu, 10 Dec 2026 14:32:27 +0100
Marcel Telka <marcel@telka.sk> wrote:

> rte_eth_find_next() checks a port's state with no lock held, and
> rte_eth_find_next_owned_by() then dereferences
> rte_eth_devices[port_id].data->owner.id, also with no lock. A
> concurrent rte_eth_dev_close() -> rte_eth_dev_release_port() sets
> state to RTE_ETH_DEV_UNUSED and later nulls data, both under
> rte_mcfg_ethdev_get_lock() in one locked transaction.
> 
> If the unsynchronized state check passes an instant before such a
> close completes, the owner.id dereference that follows can land on
> a port whose data has already been set to NULL, crashing.
> 
> Bugzilla ID: 2276
> Fixes: 5b7ba31148a8 ("ethdev: add port ownership")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Marcel Telka <marcel@telka.sk>

NAK

This is not a bug in ethdev. The ethdev control path is not thread
safe, and that is documented:

  doc/guides/prog_guide/thread_safety.rst:
    The setup and configuration of the PMD is not performance
    sensitive, but is not thread safe either.

  lib/ethdev/rte_ethdev.h:
    ... lock-free functions which assume to not be invoked in
    parallel on different logical cores to work on the same target
    object. [...] It is the responsibility of the upper level
    application to enforce this rule.

An application that calls rte_eth_dev_close() in one thread while
another thread is iterating or using the same port must do its own
serialization.

Taking the lock inside rte_eth_find_next_owned_by() does not change
that. The function returns a port id after the lock is dropped, so
a close racing with the caller makes the port invalid before the
loop body uses it. The crash moves from the iterator to the next
ethdev call. There is no way to make an API that returns a bare
port id safe against concurrent close without a reference count or
holding a lock across the whole loop.

> +	rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
> +
>  	port_id = rte_eth_find_next(port_id);

This also deadlocks. eth_dev_telemetry_do() holds the ethdev lock
around every telemetry handler, and eth_dev_handle_port_list() uses
RTE_ETH_FOREACH_DEV which ends up here. The spinlock is not
recursive, so /ethdev/list hangs with the lock held.

The same applies to the other patches adding this lock to ethdev
control functions. I am closing bug 2276 and the related reports as
invalid, and marking the patches rejected.

If the documentation is not explicit enough about port close and
hotplug versus iteration, a patch to thread_safety.rst and the
RTE_ETH_FOREACH_DEV doxygen would be welcome.

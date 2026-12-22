Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA87606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mhFVDpvO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A197A401BD;
	Tue, 22 Dec 2026 04:34:22 +0100 (CET)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by mails.dpdk.org (Postfix) with ESMTPS id E8DA5401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:34:20 +0100 (CET)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so188958b3a.0
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797910459;
 x=1798515259; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IXsF/LNiXZUCGVReCnq4vns2E/g8S0pjF0D7hm3CCpc=;
 b=mhFVDpvOi0NUhDz/Pae5DlrhBEje7LIYcMOmRJbQRqrxkJKG4bXygodGcfMFA0/2t1
 ynm6LM3WSEoj1Ry7BbXya7UaSASzg+GG8utsgehn+j+08JKMpj7E9DLORuSEbeAHO61I
 pPkDrGJVaM9rOsg/8b9l60g8kYzgoXnCuR2ZGRGqdXtbQCxV+LZ8rdqOmseyu6VzViEF
 dtV05O/4Lm+5B8YpCYIlR/TqNCaL7yvKvwwqEsmcOfuXClwOdESVjhsEkZM3CTWC9T2b
 8+GILrsUGWaIn6NiEzuZELDSacNAIK9xKiGPPJvXbrt0ZEOEXcytR3UsWUEtB7X/EC/z
 eqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797910459; x=1798515259;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IXsF/LNiXZUCGVReCnq4vns2E/g8S0pjF0D7hm3CCpc=;
 b=F8p+7ptso6JF675TEMtF2SHI+k0c9XDi/wNkF8E+eRu6+eSFOBxtv8Z55CKVuIvoNJ
 uyJNqz4qx+VwyMeKOttdGbn4SSBivig1xtSKAKXeXBV0oinB6oMQ9lfUt8IIn52i8U7Q
 bbMMQFzENGntHGVC8ynhQXl3mC2vp9JegO68sbhKE0kQi2xovGd4Z69rDk0YhhHlJ86u
 6cNEOGYupOXap71YgLgMOaRjH+yl0JQbzrQYhj7ieXS0L3azdCAgGd7Yd71zZCIxvOkc
 2fa75ui7sWJ0JXEmeVVixMpUfOWCEbpxRIKyxpoNCDjAMu3wGyJXygWEzP2+akD6hUqY
 uifQ==
X-Gm-Message-State: AB4q+uHaD13/d3YL0TGn6+sqGwPct67CS4nlhfDZnj76oyYfdNX2t/nN
 7VuxyNGpl/vMldNB7sTVN/z+Yd5RHytFgGwfIvLWGgI/NjXah1RQP37asrQaQn7ZQXo=
X-Gm-Gg: AZFdTZe5VbwaA/pUWWN5sig9UTh9JVAXtDTFBwd6fQm3ed3P/A4P6KfK7pQeZwqDbw0
 vF9G3VCuhHqtkbzYeL7r+d7zkT6IXvnPgTRfBpOsYHl7rU8RrJuR3l1bwD0YsPWXDKLGzGYwNBh
 2rOx+rlj3yjW4MssohHSlrlNe5OAsAKFhcxoYJBrvHVovjqprQFVIMkvX6dDNwOI+7Y+EVSTcQZ
 eB4jevRl68om9xJ/jvhPC67HzKAGXqknfg2Z27bifhbL0DcVlMVORWpxu1va4EcrYjdUSgxLCb6
 KcZKyO/R750Ke9T4Tri+Fb59c8N5AiFZvMZpGV+PzD5yrQLIvTb1SBTlLp6ov2IqGl+9ct83ToO
 1dxG6q+O3Dft4Qp+Ne9Q7eFO8XxYXfQKm2q1rAhunwKO9k+lFVQQ6PAxTIQNcDqPHfkst/F902m
 xctUiFwvYyTednYiwnFSlNF6Bl8yN1s2Q99sIm0JPhiPL6QogCpyiQtgMgreFskqywR3xTtPatG
 iDUapbSm7v+R7VsleR+pTXYsw1NDzB2LSUSLWvEyMsduRlSgWCB75PGnIDqrZ7PPKekzMG8LDmH
 nEEdkCKsdK3cbfQSf20ZDP8k63oaoMrQZCuui3apA71n4Z+E+BQGvetznBS/FdEKD5ieytE2rzZ
 gKDZpTMVm2LLeEgV8K4Zgl0JP6IAQ4GvLEAXd9zU=
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3bbbb8db03amr483960a91.41.1797910459194; 
 Mon, 21 Dec 2026 19:34:19 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a9a72c6dsm14752027a91.11.2026.12.21.19.34.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:34:19 -0800 (PST)
Date: Mon, 21 Dec 2026 19:34:17 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v3 00/10] net/gve: support proactive device reset
Message-ID: <20261221193417.27e98c3a@phoenix.local>
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
References: <20261222001513.3953229-1-jtranoleary@google.com>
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 00:15:00 +0000
"Jasper Tran O'Leary" <jtranoleary@google.com> wrote:

> This series adds support for proactive device reset
> (RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE) to the GVE driver, superseding the
> previous passive reset convention for device-initiated resets while
> keeping application-initiated resets via rte_eth_dev_reset() supported.
> When the device requests a reset on a started port, the driver
> automatically recovers the control plane and recreates Rx and Tx queues
> without requiring the application to manually reconfigure or restart the
> port.
> 
> To support automatic recovery safely while traffic is running, this
> series:
> - Fixes a pre-existing leak of the flow subsystem on device init
>   failure.
> - Saves Rx and Tx queue setup parameters and alternates queue memzone
>   names across reset generations so replacement queues can be allocated
>   before retiring old queue memory.
> - Defers freeing retired queue memory ("zombie" queues) until after a
>   grace period so concurrent datapath threads can safely drain after
>   packet burst functions are redirected to dummy handlers.
> - Splits device resource setup and teardown into host memory allocation
>   and hardware configuration so host DMA memory can be retained across
>   resets and re-registered with the device.
> - Keeps the admin queue lock for the lifetime of the device and fails
>   admin queue commands cleanly while the admin queue is down, so the
>   control plane can be torn down and rebuilt from the driver's own
>   thread.
> - Adds a non-recursive reset mutex and moves device status polling off
>   the shared DPDK alarm/interrupt thread onto a dedicated control thread
>   running while the port is started.
> - Implements proactive recovery and emits the standard DPDK recovery
>   lifecycle events (RTE_ETH_EVENT_ERR_RECOVERING,
>   RTE_ETH_EVENT_RECOVERY_SUCCESS, and RTE_ETH_EVENT_RECOVERY_FAILED).
> 
> v3:
> - Inline adminq_lock acquisition in base/gve_adminq.c instead of a
>   split-lock helper to satisfy Clang -Wthread-safety-analysis on FreeBSD.
> - Release the control plane before flow and device resource teardown in
>   gve_internal_recover_device() and gve_dev_reset(), skipping AdminQ
>   teardown commands when the admin queue is already down.
> - Clarify the active_flows handle validation comment in
>   gve_destroy_flow_rule_locked().
> - Move device status thread state into process-private memory and sleep
>   using pthread_cond_timedwait() on a CLOCK_MONOTONIC condition variable
>   for immediate stop/reset/close wakeup (also exiting cleanly on failed
>   recovery and removing the RTE_ATOMIC(uint32_t) run flag flagged by
>   checkpatch).
> 
> v2:
> - Rebase onto latest dpdk-next-net.
> - Separate application-initiated rte_eth_dev_reset() (leaves the port
>   stopped and unconfigured) from proactive recovery on a started port;
>   free the control plane before the queues in gve_dev_reset().
> - Run the device status polling thread only while the port is started,
>   sleeping one poll interval before the first check, deferring recovery
>   until fast-path ops are installed, and using an atomic run flag.
> - Recreate queues before retiring the old ones using two-generation
>   memzone names, redirect tx_pkt_prepare alongside burst handlers,
>   update link status atomically, track QPL registration, carry over
>   queue statistics, and free retired queues on stop or prior to reuse.
> - Keep the admin queue lock for the device lifetime and fail commands
>   with -ENODEV while the admin queue is down.
> - Guard RSS and flow rule operations with a non-recursive reset mutex
>   (returning EBUSY during a reset), preserve RSS and MTU across
>   recovery, and tear down and re-initialize the flow subsystem so
>   software state matches hardware.
> - Update documentation and release notes for proactive recovery
>   semantics, retained state, callback restrictions, and mempool sizing.
> 
> Jasper Tran O'Leary (9):
>   net/gve: free flow subsystem on dev init failure
>   net/gve: snapshot queue configurations
>   net/gve: add deferred queue memory reclamation
>   net/gve: separate device resource alloc and config
>   net/gve: add dedicated mutex for device reset
>   net/gve: keep admin queue lock for the device lifetime
>   net/gve: add check for device reset to AQ ctrl ops
>   net/gve: implement proactive device reset
>   net/gve: remove unused device reset parameter
> 
> Joshua Washington (1):
>   net/gve: move dev status poller to its own thread
> 
>  doc/guides/nics/gve.rst                |  109 ++-
>  doc/guides/rel_notes/release_27_03.rst |    7 +-
>  drivers/net/gve/base/gve_adminq.c      |   48 +-
>  drivers/net/gve/gve_ethdev.c           | 1185 +++++++++++++++++++-----
>  drivers/net/gve/gve_ethdev.h           |   93 +-
>  drivers/net/gve/gve_flow_rule.c        |  122 ++-
>  drivers/net/gve/gve_rx.c               |   92 +-
>  drivers/net/gve/gve_rx_dqo.c           |   93 +-
>  drivers/net/gve/gve_tx.c               |   85 +-
>  drivers/net/gve/gve_tx_dqo.c           |   89 +-
>  10 files changed, 1561 insertions(+), 362 deletions(-)
> 

Merged this to next-net.

Longer term, with multiple PMD's now doing there own thing around soft
reset this really needs to be part of the hotplug infrastructure.
But that is a lot of refactoring across multiple devices.

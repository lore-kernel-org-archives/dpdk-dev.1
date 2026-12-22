Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3D3606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 18:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gbvaFS19
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CDCAD401DB;
	Tue, 22 Dec 2026 19:16:36 +0100 (CET)
Received: from mail-vk1-xa2d.google.com (mail-vk1-xa2d.google.com
 [IPv6:2607:f8b0:4864:20::a2d])
 by mails.dpdk.org (Postfix) with ESMTPS id E8233401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 19:16:35 +0100 (CET)
Received: by mail-vk1-xa2d.google.com with SMTP id
 71dfb90a1353d-5f03f54a003so659318e0c.1
 for <dev@dpdk.org>; Tue, 22 Dec 2026 10:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797963395; cv=none;
 d=google.com; s=arc-20260327;
 b=ZC+6Hwd9PpHjeLbMYDsus5VwOMrrGXbjVhvalrs83CuOIGxhPk13e58ctAovwbX10Z
 tKRPfqENA72L3mc+aZD45mV228wF+28uqDz9FLSROvg09HR0Ax0IV7mTWV7O5VjEnAQj
 UHKw5H+qmqD1E1zaMF0j49ReO8ZNh2tZelXKGPA5HwUW8NBN1HxCt5tFTnxvDoBeaNpH
 FXJZ7DHqISsRU6mBbq0Io9V4nDEC4zhVx8EQhGwQUbWTUDiNA3grsh45SgnvGvwGZgu3
 PXtXgzJDHvCKek6TY2/YVGd0xJHqn5xmp3VfuTtSQH1WANal0B2H0WGJUh4Bhjq46cgV
 iqWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/jLyvzHNIFraS+9gmA/8g6ju0ckd+aC94KYQSNEIuOY=;
 fh=t33Egyn4DAOwVRnwraldPtDjoBFAjogf3LzpsEMwxHQ=;
 b=Wl7HchFNjT+/Qnb4tmwTCf3ysFKugqs4QK7szBjGWa9dcRKfq4OKMTKul4+gZOXc46
 4RfFYBbkoBjjbKcNW7gQ7P0XJcyYTYoIrZopPBXbuGx5MSmtIUgGotnzT6gZ7S8HmIpd
 DDAjAQo/Y2uOTuEY9FDrqMzea9FoFjanrfhwVFHO0GbZrK/R5dfoXYK0dD1fyHwnoE5x
 fwUtPG6AcdXlFZGHGRGjXzfFQz0S5Fa/UOf9dsTRRfPnHIgAqK6Vu9tsj+APPJnzAhra
 vhQ0pcM0JroXutW+HqQomF7hqPJjdutLTo8AatZFm5YYrJUJe2ZXuRp4RlyZcktrQQf2
 GE7Q==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797963395; x=1798568195; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/jLyvzHNIFraS+9gmA/8g6ju0ckd+aC94KYQSNEIuOY=;
 b=gbvaFS19F38a/fi8mgv6bQ0TaK3I3q7OCa97jhI09rTdgicRFZ0RhuRojDQ3WztOsi
 3Mn5EhYDph+SKKELqD8wA2G8OqQ+hiuHMRPT7YFf1Jz4k4o78aPF10exZvdbdzqEohXg
 ETW4hN+v/G3WZkcbCZdGnLTM4xvPds4KHsgcRWr2ej7fwPZiqCF4qIjvahty4c8REXmD
 pmchvomGIyd1thkzZUqG4dw50JMpJhZvWQzQ7VknMD/ppc7MHX/QVuJHPuTqFRugw0qv
 W+/gmpt4NprJ00wOWNTXQO1rSYUZrUUdQH8dVibpXc9CVplyqIyjHoJcHhVcXLXe+h84
 L4wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797963395; x=1798568195;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/jLyvzHNIFraS+9gmA/8g6ju0ckd+aC94KYQSNEIuOY=;
 b=Ihl1pTwA2MUsLGnfVKj57Tg3t7eO6YEUr3UoCvgRhlqOQuvupNtcTzrk7voGmdOSzT
 MFRjt8ncMUp0izHIVjPNlVawiNnYkSnK66AFaqKomChRAML9PW1PeUSJ3XdqkOKKWvrw
 GwHnHByAojioTEuDRzUOFYUQ6lw0TsE2Lj/ruxzry0pzSAYg215dRWQ5i2pc8ABC7M3W
 IlailZMmYJfXGglL8I5Kgs/2e63wSpmw3ekY/aD8/gIHu4fYN8EGe8PY9RysgtMt6XxK
 2kJjiCKbq8IoaSxBJtss2olO7yC/d4nDL+oaRMepsJTHauuAedtDqCWDdEElhEnp330B
 1Qtg==
X-Gm-Message-State: AB4q+uEUiQ9aGmNDzuiNpUh2puLRv706al5jszEmfrHHyTJFWwwNEXTl
 LNjti90MmQ5RkGGyY5O9/343WOW1g6trhouQMeMKWZlCNvbN7N+RIzPMA54F1qvxbD3Qcgx3Opf
 bR45w8h88sbuMR2e6YgayPDqWuNa3bW8UW9w4ddJzHhs8aVKtWNHyUuwr
X-Gm-Gg: AZFdTZecJFyIdOmCv+T2zbvRRQcqLJQjusnwdFdSYoL2XnkD8eMfss8jtAZKr73GMfm
 aN/bGvo8jpinFLMKEHxllErUTY72wOsgFooa+6el/e3rSRKfdoi4A1wnXxdVxLtqAID2lR0ugEG
 G59dD5a4sIiiLDH4uY0+I+p5tz5tiuYg+DVM71CJxRdTFHKBF2ovLY7BZrsX/Fv1Az/CQTC+xDT
 ZDiuBuwV6AeHigKQxKN4HK+kgEN/Y7ODcBpv/f8Pffe68lbM8iS2jFGoMmtGIG8dQ518SjsABXj
 0fOZRiPzAiskOSjOC88PJju1X4OFktqdMdnxYg98MrvZQB1dCn/ABuHaJB+J6S+pwR3g3wd72tq
 +uX/i5I3DDuJQHjdbSdBNj0ycDL9sVPCiCMJyLuBxGOKy05V7d+Y16ZRjg3AIV+Ll6C0BA0H87P
 /QiuCD5p/QZO3gm629n0DwkBTEtL8Rd1wK4v8X
X-Received: by 2002:a05:6122:8c1:b0:5f0:ff6:683 with SMTP id
 71dfb90a1353d-5f1f4bd3d8dmr1161220e0c.20.1797963393459; Tue, 22 Dec 2026
 10:16:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
 <20261221193417.27e98c3a@phoenix.local>
In-Reply-To: <20261221193417.27e98c3a@phoenix.local>
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
Date: Tue, 22 Dec 2026 10:16:22 -0800
X-Gm-Features: Aa3M54pxP3O_hgSowuA9rDhG_TP42HYW84Eg6XV3YGS8GE19KDfb9Xs9grAT74E
Message-ID: <CAAESxLLx2F_6hY0zKqFfe7oq6ykLf7W1GxCTpaCATO7xVmit+w@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] net/gve: support proactive device reset
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for merging this. Yes, I agree that proactive reset as part of
hotplug infrastructure would be helpful for future PMDs, even with the
refactoring needed.

On Mon, Dec 21, 2026 at 7:34=E2=80=AFPM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> On Tue, 22 Dec 2026 00:15:00 +0000
> "Jasper Tran O'Leary" <jtranoleary@google.com> wrote:
>
> > This series adds support for proactive device reset
> > (RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE) to the GVE driver, superseding th=
e
> > previous passive reset convention for device-initiated resets while
> > keeping application-initiated resets via rte_eth_dev_reset() supported.
> > When the device requests a reset on a started port, the driver
> > automatically recovers the control plane and recreates Rx and Tx queues
> > without requiring the application to manually reconfigure or restart th=
e
> > port.
> >
> > To support automatic recovery safely while traffic is running, this
> > series:
> > - Fixes a pre-existing leak of the flow subsystem on device init
> >   failure.
> > - Saves Rx and Tx queue setup parameters and alternates queue memzone
> >   names across reset generations so replacement queues can be allocated
> >   before retiring old queue memory.
> > - Defers freeing retired queue memory ("zombie" queues) until after a
> >   grace period so concurrent datapath threads can safely drain after
> >   packet burst functions are redirected to dummy handlers.
> > - Splits device resource setup and teardown into host memory allocation
> >   and hardware configuration so host DMA memory can be retained across
> >   resets and re-registered with the device.
> > - Keeps the admin queue lock for the lifetime of the device and fails
> >   admin queue commands cleanly while the admin queue is down, so the
> >   control plane can be torn down and rebuilt from the driver's own
> >   thread.
> > - Adds a non-recursive reset mutex and moves device status polling off
> >   the shared DPDK alarm/interrupt thread onto a dedicated control threa=
d
> >   running while the port is started.
> > - Implements proactive recovery and emits the standard DPDK recovery
> >   lifecycle events (RTE_ETH_EVENT_ERR_RECOVERING,
> >   RTE_ETH_EVENT_RECOVERY_SUCCESS, and RTE_ETH_EVENT_RECOVERY_FAILED).
> >
> > v3:
> > - Inline adminq_lock acquisition in base/gve_adminq.c instead of a
> >   split-lock helper to satisfy Clang -Wthread-safety-analysis on FreeBS=
D.
> > - Release the control plane before flow and device resource teardown in
> >   gve_internal_recover_device() and gve_dev_reset(), skipping AdminQ
> >   teardown commands when the admin queue is already down.
> > - Clarify the active_flows handle validation comment in
> >   gve_destroy_flow_rule_locked().
> > - Move device status thread state into process-private memory and sleep
> >   using pthread_cond_timedwait() on a CLOCK_MONOTONIC condition variabl=
e
> >   for immediate stop/reset/close wakeup (also exiting cleanly on failed
> >   recovery and removing the RTE_ATOMIC(uint32_t) run flag flagged by
> >   checkpatch).
> >
> > v2:
> > - Rebase onto latest dpdk-next-net.
> > - Separate application-initiated rte_eth_dev_reset() (leaves the port
> >   stopped and unconfigured) from proactive recovery on a started port;
> >   free the control plane before the queues in gve_dev_reset().
> > - Run the device status polling thread only while the port is started,
> >   sleeping one poll interval before the first check, deferring recovery
> >   until fast-path ops are installed, and using an atomic run flag.
> > - Recreate queues before retiring the old ones using two-generation
> >   memzone names, redirect tx_pkt_prepare alongside burst handlers,
> >   update link status atomically, track QPL registration, carry over
> >   queue statistics, and free retired queues on stop or prior to reuse.
> > - Keep the admin queue lock for the device lifetime and fail commands
> >   with -ENODEV while the admin queue is down.
> > - Guard RSS and flow rule operations with a non-recursive reset mutex
> >   (returning EBUSY during a reset), preserve RSS and MTU across
> >   recovery, and tear down and re-initialize the flow subsystem so
> >   software state matches hardware.
> > - Update documentation and release notes for proactive recovery
> >   semantics, retained state, callback restrictions, and mempool sizing.
> >
> > Jasper Tran O'Leary (9):
> >   net/gve: free flow subsystem on dev init failure
> >   net/gve: snapshot queue configurations
> >   net/gve: add deferred queue memory reclamation
> >   net/gve: separate device resource alloc and config
> >   net/gve: add dedicated mutex for device reset
> >   net/gve: keep admin queue lock for the device lifetime
> >   net/gve: add check for device reset to AQ ctrl ops
> >   net/gve: implement proactive device reset
> >   net/gve: remove unused device reset parameter
> >
> > Joshua Washington (1):
> >   net/gve: move dev status poller to its own thread
> >
> >  doc/guides/nics/gve.rst                |  109 ++-
> >  doc/guides/rel_notes/release_27_03.rst |    7 +-
> >  drivers/net/gve/base/gve_adminq.c      |   48 +-
> >  drivers/net/gve/gve_ethdev.c           | 1185 +++++++++++++++++++-----
> >  drivers/net/gve/gve_ethdev.h           |   93 +-
> >  drivers/net/gve/gve_flow_rule.c        |  122 ++-
> >  drivers/net/gve/gve_rx.c               |   92 +-
> >  drivers/net/gve/gve_rx_dqo.c           |   93 +-
> >  drivers/net/gve/gve_tx.c               |   85 +-
> >  drivers/net/gve/gve_tx_dqo.c           |   89 +-
> >  10 files changed, 1561 insertions(+), 362 deletions(-)
> >
>
> Merged this to next-net.
>
> Longer term, with multiple PMD's now doing there own thing around soft
> reset this really needs to be part of the hotplug infrastructure.
> But that is a lot of refactoring across multiple devices.

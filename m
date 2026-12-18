Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B081606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oz8NuIrh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 859464060A;
	Fri, 18 Dec 2026 22:13:38 +0100 (CET)
Received: from mail-qv1-xf2a.google.com (mail-qv1-xf2a.google.com
 [IPv6:2607:f8b0:4864:20::f2a])
 by mails.dpdk.org (Postfix) with ESMTPS id 97F2A40260
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:13:36 +0100 (CET)
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-92446832f5cso19730046d6.3
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:13:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797628415; cv=none;
 d=google.com; s=arc-20260327;
 b=F90nQLu9XAdzNTR0dHFjPHHWHoXhLGgAydkouldTaaseBgQp2dmJ/F0kldT9Y/M2B+
 e4M9XmcjvgRuKW6yvA9w8ioj26ojPNQTQumS5R/CXNBdoZzNsNmBdUzDYDUamni/YAqu
 OaBDi4jPwT800UwEaJCODQbXD9fA2c6kvjDlnK7NXiIVleEIdxm/xFCDNAicLBN3Y2eY
 c4w/n4KJj8DOCtbUQP7PHZAJEvphfJSKGsAJFUbmiO466eCgPSbxb1ZgcD9z3JXCgcfe
 SrwNfOfPmdSaS5LyNIZIUjFDKkW6HzfLusDzVXHLyd93S8meAf6Erf5JnVkHGblQBQJY
 AMqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=e4OCXWc0/Id5GpeC1E94TwoWX/4zx5pxUxVrGibPkhQ=;
 fh=t33Egyn4DAOwVRnwraldPtDjoBFAjogf3LzpsEMwxHQ=;
 b=CT6C4k9DW1KagqzUlo17rbocFvaP51J8f3KiaicS/xlssZopuf6gpwXxA6mXdpR8bM
 ErtT2ZBls7plkt4oyOUXfO3lMeaRc8ZASTw3DyJWxWa4jdpIf0ZU5S5epCbrH+6xuiBt
 nSu1ReX8TyqD6DpNFNbt6z5vN2choRojoEDbAx2eBSwJuZEKh1Ij1hDCvJR2yI1gSYSj
 iiOliTLtfPGyN0CgVKATYZh0+LdAodwKLWOx9z29vs2eSr1sk1KPTtTa3XUqkuj17KHn
 qxJmeLp+oU7Nj7dwN+Kb7RnkqbxZKh4M83begQM4LXZTFANbhZ3/RPtRCc4EMVcJNxdF
 A+uw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797628415; x=1798233215; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e4OCXWc0/Id5GpeC1E94TwoWX/4zx5pxUxVrGibPkhQ=;
 b=Oz8NuIrh87z+kp916fMaybmSJSCMO+NHPjm3bcz4aSyCKcYDdB29VD/MI9Z/sYI/Wx
 3aAnQwOmL5HON3W66qqg3xTm4rJe5tF6+ZvNR+Im5s138ZyGjHRLAlLH9zNH9hlqnthA
 Lb7Xl0qKRzXrZ1Uy0cZ8TjH8JUUL74FkMulvd+pFVxYc4E96THxSofh6Z40NF/WpHv8I
 PdVZGs/R+lTgerBtuRldhNnPtaO8P9Lu+/0NSoEfgTArYBbQlLvBNrv5GNFaYGng8xEv
 joCvetBmr3C2ztiYlV+dp2ZXOgg9m9knjuTUMGKdaYTvGJvLpzfRjKRbcYHVY5HhGASq
 j4ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797628415; x=1798233215;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e4OCXWc0/Id5GpeC1E94TwoWX/4zx5pxUxVrGibPkhQ=;
 b=TtAvhPaV2uxNH7IKaUOiZ294sQmNuIB8aMqpifCmQRrB0F8D3ybmwsbVFMEPUU5hZf
 ouVpFZX73PO3TnC3JQhNq7awAMIfEY6r8NijQCMMBu+t7yH/ydAQEBRqaQdtcACvl5fG
 RC23+PNYYsGvigjbV1SPQZojxW+ulTz/ra0vTAei6QFox4xNx3bObWFAbQzdbufNU+N5
 nax8X8LQk3Bl7RZIuSQTVq9idBCtb7prAmEg1WosetGrVmRxMLrc9bEhxP5KztIKn40I
 ung8JVDh0mMbvBSMURAuzzNHVwR/O0N6tdlOYzZwP4ufdXoRw+hGDr0t+add8mXnDx7g
 YTtA==
X-Gm-Message-State: AB4q+uGUGmOjoLJF7IQGzxScbV4c+mN4h6gH0RmILm0+e5/+GTYlZmVA
 l3gnBoS3NiCLsHH4QY6wMF07SiZfHaOP30V0vRjLdB+O06bm8OpQ5txpldPsjtfrbrYo8AuEGY7
 CWVDdysC+MG6yioDpQpaslwrfvb/DDoJ2gRTe3aYJNu91KDsU28+5Cnpa44fHUQ==
X-Gm-Gg: AZFdTZdAifwAr54GQYAq6g+FaMu2UGn0TK9b74BkBpiFB7LYdtClXPd7Uaywb165Qmo
 gHqbqEuV2ItH/PwYVGDBZw2HRdc64GzrpnAEhge+VjIHIRodJwOuctrAtmIuCPYEscD/kdVzgXx
 1aO3yoGqXyeq6Hxrh9H3LhuoQaPTW+5sMqqEz+16o2SA+9AkuRdJJcNHJbsgWRAsiHdFqmfzW9q
 ect4bftmYgSCsNV+4e1+N7hDOzOhr+HShu4BRihQyLarDIKyvKrlttPRo8YzXuR3CDDVyOYRxmf
 p+jfodiuG8CdtESX/IoiTVvNh9kF/o1tYA8QxNEBQCrgrhi77+kpfe+yXciUNiBhqdByCuDPt+6
 1fWIlU2ws4pCNZWuWw7yOnScGrTw84Ps3/frNhyXvb7/6vzavC2T8XgTdwTIJLRWg6ZM/BJtiP6
 s/5XDC2uVxGhoBQYwjXMtz7WhVxrX+XSpc0vUSOr0GktlOyvnT
X-Received: by 2002:ad4:5f08:0:b0:923:cd59:f39 with SMTP id
 6a1803df08f44-924533a58d2mr125846436d6.51.1797628414676; Fri, 18 Dec 2026
 13:13:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261027135012.25235518@phoenix.local>
In-Reply-To: <20261027135012.25235518@phoenix.local>
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
Date: Fri, 18 Dec 2026 13:13:23 -0800
X-Gm-Features: Aa3M54oEHw5nvQHolTYjCUl_MJoFNaWZTmMtC4cAxglXIwsi5Dbv__qgbOKSe6s
Message-ID: <CAAESxLKXhbceUAeZ58zueXk+wa3ty8-bLyvKu=_HfYau-wRcxQ@mail.gmail.com>
Subject: Re: [PATCH 0/9] net/gve: support proactive device reset
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 27, 2026 at 1:50 PM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> Lots of issues in AI review
>
> Subject: Re: [PATCH 0/9] net/gve: proactive device reset
>
> Series applied to main except 7/9, which needs a rebase: the
> gve_ethdev.c include context (<rte_cycles.h>) and the reflowed
> Device Reset text in gve.rst do not match current main. With the
> context fixed up, every commit builds with -Dwerror=true.
>
> The overall approach (snapshot queue config, zombie queues,
> generation-suffixed memzones, dedicated poller thread) is reasonable.
> The main problems are with the ethdev contracts for rte_eth_dev_reset()
> and RTE_ETH_EVENT_RECOVERY_SUCCESS, and with datapath ordering on
> weakly ordered CPUs (Axion/Arm instances are a real target for gve).

Thanks for the review. I will address all of these in v2, rebased onto
latest dpdk-next-net (now 10 patches, adding one to keep adminq_lock
for the device lifetime).

> Errors
> ------
>
> [PATCH 7/9] net/gve: implement proactive device reset
>
> 1. gve_internal_recover_device() calls gve_dev_start() unconditionally.
>
>    - rte_eth_dev_reset() stops the port before calling dev_reset, and
>      its documented contract is that the port comes back stopped and
>      the application then calls configure/queue_setup/start. With
>      this patch the port comes back started, so the application's
>      rte_eth_dev_configure() fails with -EBUSY.
>    - After 9/9 the poller runs from probe until close, so a
>      device-requested reset on a stopped or never-configured port
>      sets dev_started = 1 behind the application's back.
>    - gve.rst says "Restarts the device (if it was previously
>      started)", which the code does not do.

Will keep gve_dev_reset() separate from gve_internal_recover_device()
so application-initiated rte_eth_dev_reset() leaves the port stopped
and unconfigured. The device status poller will only run while the port
is started (started in gve_dev_start(), stopped in gve_dev_stop(),
gve_dev_reset(), and gve_dev_close()), and proactive recovery will only
run on a started port.

> 2. Configuration that RTE_ETH_EVENT_RECOVERY_SUCCESS promises to
>    retain is lost. Per rte_ethdev.h, MTU and RSS configuration set
>    via rte_eth_dev_rss_* must survive recovery. The recovery path
>    frees priv->rss_config and never re-issues set_mtu or
>    configure_rss, so the device silently reverts to its defaults.

Will preserve priv->rss_config across recovery and replay it via
ctrl_ops->configure_rss() using a copy from
gve_init_rss_config_from_priv(), and re-apply MTU via
gve_dev_start_locked(). Queue statistics will also be carried over to
the replacement queues.

> 3. Flow rule state is left stale. The device loses its rules on
>    reset and gve does not advertise RTE_ETH_DEV_CAPA_FLOW_RULE_KEEP,
>    but priv->active_flows and the rule-ID bitmap are kept. A later
>    rte_flow_destroy() sends a destroy for a rule the device no longer
>    has, and rule IDs stay marked in use. Either re-program the rules
>    during recovery and set FLOW_RULE_KEEP, or tear down and re-init
>    the flow subsystem as the old dev_reset path did.

gve_internal_recover_device() will tear down and re-initialize the flow
subsystem. gve_destroy_flow_rule_locked() will also validate handles
against priv->active_flows before dereferencing them, and gve.rst will
document that flow rules are not retained and existing handles become
invalid after recovery.

> 4. Datapath ordering. The writer does:
>
>         fp_ops.rx_pkt_burst = dummy;
>         fence(release);
>         dev->data->rx_queues[i] = NULL;
>
>    rte_eth_rx_burst() loads rxq.data[queue_id] and rx_pkt_burst with
>    no ordering between them. On Arm a reader can observe the NULL
>    queue pointer together with the old gve_recv_pkts, and dereference
>    NULL. A release fence on the writer side alone does not help.

Will add gve_{rx,tx}_queue_setup_internal[_dqo]() helpers that allocate
replacement queues without releasing or NULLing the existing slot.
gve_recreate_queues() will build each replacement queue first, publish
the new pointer with a release fence, and retire the old queue to the
zombie list.

> 5. Failed recovery leaves the port in a state that crashes later.
>    recover_fail frees the admin queue and NULLs all queues but leaves
>    dev_started set. A subsequent rte_eth_dev_stop() goes to
>    gve_stop_tx_queues(), which issues destroy_tx_queues over the freed
>    admin queue, then gve_tx_queue_stop() which passes a NULL txq to
>    gve_release_txq_mbufs(). Clear dev_started on failure and make
>    stop/close tolerate !gve_get_admin_queue_ok() and NULL queues.

recover_fail will clear dev_started and DEVICE_RINGS_OK and leave
existing queues mapped behind rte_eth_pkt_burst_dummy until reset/close
(leaving dev->[rt]x_pkt_burst intact so a later reset and restart
passes traffic again). Stop and teardown paths will also guard against
!gve_get_admin_queue_ok() and NULL queues.

> [PATCH 9/9] net/gve: move dev status poller to its own thread
>
> 6. Lost update on state_flags. [...]

Will replace the state_flags bit with a dedicated RTE_ATOMIC(uint32_t)
dev_status_poller_run flag using acquire/release ordering.

> Warnings
> --------
>
> [PATCH 2/9] net/gve: snapshot queue configurations
>
> 7. Memzone names grow without bound. [...] use (reset_generation & 1)
>    and shorter names ("rxc_g%u").

Will shorten the queue and QPL memzone names ("rx_data", "rxc", "txc",
"gve_p%u_%s_qpl%u_g%u") and mask with (reset_generation & 0x1).
Recovery will force-clean prior zombie queues before allocating
replacements so at most two generations exist at once.

> 8. rxq_configs/txq_configs (and zombie_rx/tx_queues in 3/9) are
>    CPU-only bookkeeping used by the primary. Use calloc()/free()
>    instead of rte_zmalloc().

Will switch all four bookkeeping arrays to calloc()/free().

> [PATCH 3/9] net/gve: add deferred queue memory reclamation
>
> 9. zombie_lock and zombie_next are never used. Drop them.

Will drop both unused fields.

> [PATCH 5/9] net/gve: add dedicated mutex for device reset
>
> 10. PTHREAD_MUTEX_RECURSIVE is set on the shared mutexattr, so
>     flow_rule_lock and nic_ts_lock silently become recursive too.
>     [...] Split out an unlocked helper and keep the mutex
>     non-recursive

Will keep mutexattr non-recursive (PTHREAD_PROCESS_SHARED only) and
factor out gve_dev_start_locked(). RSS and flow rule ops will also
trylock reset_lock and fail with -EBUSY during a reset, and a new patch
(6/10) will keep adminq_lock initialized for the device lifetime so
adminq commands fail cleanly with -ENODEV while the admin queue is
down.

> [PATCH 7/9] net/gve: implement proactive device reset
>
> 11. The driver no longer raises RTE_ETH_EVENT_INTR_RESET. Existing
>     applications that registered for it will stop receiving it. Say
>     so in the release note entry, not just in gve.rst.

Will add this note to doc/guides/rel_notes/release_27_03.rst as well as
gve.rst.

> 12. Commit message says recovery runs in a "dedicated control
>     recovery thread"; in this patch it runs from the EAL alarm
>     callback. The thread only appears in 9/9. Also "supercedes" ->
>     "supersedes".

Will update the 8/10 commit message to fix the typo and remove the
premature thread reference.

> [PATCH 9/9] net/gve: move dev status poller to its own thread
>
> 13. gve_dev_reset() calls gve_stop_dev_status_polling() without
>     checking gve_get_dev_status_poller_ok(). If thread creation
>     failed at probe, rte_thread_join() is called on an uninitialized
>     rte_thread_t. Check the flag as gve_dev_close() does.

gve_stop_dev_status_polling() will check gve_get_dev_status_poller_ok()
before clearing the flag and calling rte_thread_join().

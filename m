Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C80606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 18:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KfVw7gTd
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 01D9A4006C;
	Sat, 19 Dec 2026 19:08:39 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 255034006B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 19:08:36 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b9b4c43f12so285288a91.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 10:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797703715;
 x=1798308515; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=13cKiuYSLimvAjJoUpRc8BLTF5gekUMIjFx8CRoiNyI=;
 b=KfVw7gTdSSwdcmMZWX56Do3fFaS3oTzf3XKvQ5GcOmjInDwEewMiJaqKm0wTrqMzFA
 rCXV3Z0FbzZyC3T0XMcRtjrOO3L7SzcFxw6V+krrQTaLt/vMq1KWc5VyRDOiM7x9mghs
 nTUwoH2M2fJZWYB0uMrZ1wT4oJPkcPqY3jAFr6hnc6Bo3AL0YRXRGDHtFeS995N/c9uq
 ULTGTOnhjEpe5g6D//+QvRkxDotl/76dWuRrK0iuGm6Hxj6XebUpU7hbBtZU/1QuuTOY
 mGA3qDZ30PlxPbEtzbbewzsxcte8qLEJtDXuICl731fAImXI6mqoxVfcWTYteyevz51Q
 Jb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797703715; x=1798308515;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=13cKiuYSLimvAjJoUpRc8BLTF5gekUMIjFx8CRoiNyI=;
 b=uKplbNtRj76/oZoq0dgJalahRvVYjZrs+DQQ9kyayWwRGG8aYknB18ocD/6cc4MuQA
 PQt7+xFYB6W2Zg2G0rLw6Yp8t1ccJGouE9BkPtRfeIeiE5y/l7ZqpSGdV93BqNooWGO5
 PYDFmRej0qfS7DuE/RBsxNyyw1wRKE10NuFP28UwbDUkzrEZZ1vWW/JbOJ+OXvJqgvmE
 qoUHnXraJYLpRp6cotvpixCsTWEv208CAOiDMw4WcZOWRcQMTaGNUE+3ANH0Dg/uCiDt
 QXOuEwsZ5BmxJhDY0OvatxiLt7Qc/yovB4PDX2a8fGiTXxm82d7nT40bq2hlnn52dVpy
 O1cg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/cvZjm0zc+xo3mFPXNnp16GW1tBl3pwkJRypfMuvcPt4PtHkfGQ4FTcugOcvDc8bJvNk=@dpdk.org
X-Gm-Message-State: AB4q+uHvMb/bsJgt7uUSNrQr9FSDdIC0t5RUNLZs1enPTSLz37pl6hYV
 m0LwKpnEqd2xwE9UZxEMyb1rdt1o68CMRLVIg3ZVqIuwezktS9qEFGHghPflXiieXSQ=
X-Gm-Gg: AZFdTZdJ8zPP8mYq63hb7vdXyUXqlyYHlTREKM393nktesDhFKkaKy/EQMJIMXRKjo3
 9CxUpkC/xl9tUjSp1aI618dpEZutmdccBBdYyqnxm/uapiZ+cB+/pDvQ6KWHHJ5KIWgi6MjXPbn
 ni0bD2hDHMAQLiuHpr69BZGAcJzynt/i1xDdiVjaPnFa+GGI1RigUpP+btKCNWP6Ku539f5sy13
 zJIbexo2cvo/IKO3kf1UNwQBXH1ZdhShlVnq88Z+ZNG1bGEOAfbOGlt8SfTkw3PzWfvo5g6Y41k
 g9rAF1gk5fVTTIRwPKugcM8Nwn8/aV1B8Qu//kkfR4sW0bLe9OkW5x9EWfkBdT9FOhyVaVyIHFK
 WExWmiSMetTmnye+6jDPEKyADw0mY2w3xMDpavRE+mHgg2voo1stTsYblpi57SIOu4VEn9sBAj6
 u7/YWgG1Aw3+YTCku9JqXLixsMAvUPv0fef0a33TnVJh6rrNZo8WA/DnKXJw5fk7KgRWkpD2s5H
 WdTBuld92j/snjVZJDvj266pFPajFum99bsL5YpgMR5ifBxHEVFAvnTh6eqku2rJZonIRxFQRsc
 QqZNE5JM2VEUl7s98WyGfjsi/mej4S6ECyox1Bag3Foiuc4y/HkJLIzt//iY8QNHZDy9eK/HzoU
 8eOw3JKXiTHbKvOB7IZZ6ErrO8Ii+7mCmWD/OAw==
X-Received: by 2002:a17:90b:3d82:b0:3b8:bc19:ba83 with SMTP id
 98e67ed59e1d1-3b9b6900029mr1680351a91.14.1797703714568; 
 Sat, 19 Dec 2026 10:08:34 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm998762a91.10.2026.12.19.10.08.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:08:34 -0800 (PST)
Date: Sat, 19 Dec 2026 10:08:32 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: joshwash@google.com, dev@dpdk.org
Subject: Re: [PATCH v2 00/10] net/gve: support proactive device reset
Message-ID: <20261219100832.79e29000@phoenix.local>
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 21:36:42 +0000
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


Some AI review items to look at first. I haven't done my own look yet.

Subject: Re: [PATCH v2 00/10] net/gve: proactive device reset

Series applies to next-net and every commit builds with
-Dwerror=true (gcc). Overall structure is sound: queue config
snapshot, two-generation memzone names, deferred free of retired
queues, adminq lock lifetime fix and the fp_ops guard all hold up.
Two warnings below, both in the recovery path.


Warning
-------

[PATCH 08/10] net/gve: implement proactive device reset

gve_internal_recover_device() sends admin queue commands to a device
that has just asked to be reset, before releasing the admin queue:

  gve_teardown_flow_subsystem()
    -> gve_free_flow_rules() -> ctrl_ops->reset_flow_rules()
  gve_deconfigure_device_resources()
    -> ctrl_ops->free_db_resources()

Each of these waits up to the AQ timeout (100 x 20 ms) and logs an
error, with the datapath parked on the dummy burst functions the
whole time. gve_dev_reset() has the same problem for the flow
teardown, even though its own comment explains why queue page list
unregister must not be sent. Linux gve handles a device requested
reset with gve_reset(priv, false): trigger the reset first, then
tear down without commands.

Release the control plane first and skip commands when the admin
queue is gone:

	gve_internal_recover_device():
		process_priv->ctrl_ops->free_ctrl_plane(priv);
		if (gve_get_flow_subsystem_ok(priv))
			gve_teardown_flow_subsystem(priv);
		gve_deconfigure_device_resources(priv);

	gve_deconfigure_device_resources():
		if (process_priv->ctrl_ops->free_db_resources &&
		    gve_get_admin_queue_ok(priv)) {

	gve_free_flow_rules():
		if (!TAILQ_EMPTY(&priv->active_flows) &&
		    gve_get_admin_queue_ok(priv)) {

Same reordering in gve_dev_reset().


[PATCH 10/10] net/gve: move dev status poller to its own thread

This adds a second per-port control thread; gve-ts already exists
when the NIC clock is supported. Drivers should not be starting
their own threads, embedded users run with a tightly constrained
thread budget. If a thread is unavoidable because reset blocks on
the AQ, use one per-port thread for both jobs (clock sync and
status polling) instead of two.

The thread also wakes every 100 ms for the life of the port, and
gve_stop_dev_status_polling() can wait up to 100 ms in
rte_thread_join(). Use pthread_cond_timedwait() on a condvar that
stop signals, so stop is immediate and the poll interval can stay
at 1 s.


Info
----

[PATCH 01/10] net/gve: free flow subsystem on dev init failure

82ef40fb2e7e ("net/gve: support flow API") first shipped in 26.03,
which is not an LTS. Cc: stable@dpdk.org is not needed.

[PATCH 08/10] net/gve: implement proactive device reset

The active_flows walk in gve_destroy_flow_rule_locked() compares a
handle that recovery already freed. If a new rule is allocated at
the same address, a stale handle destroys the new rule. The
documentation already says handles are invalid after
RECOVERY_SUCCESS, so either drop the comment's claim or add a
reset generation to struct gve_flow and reject mismatches.

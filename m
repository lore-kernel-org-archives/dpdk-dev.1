Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2A6606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2bHoy4J
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 85EF1401BD;
	Tue, 22 Dec 2026 01:11:31 +0100 (CET)
Received: from mail-qv1-xf30.google.com (mail-qv1-xf30.google.com
 [IPv6:2607:f8b0:4864:20::f30])
 by mails.dpdk.org (Postfix) with ESMTPS id B2021401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:11:29 +0100 (CET)
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-92110499585so2040736d6.0
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:11:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797898288; cv=none;
 d=google.com; s=arc-20260327;
 b=kVwEIqgmIwGLvWviE85wlVLWVWfxSzA76EEvxB5cYeJZUL0MK2jUvkN+J7zoJKG+L3
 jI+HoqEmAwbzEoWG9NfT4DDVPz620ltif1K7Z2blWSe+sTg9460KCxbQBBu1CyjJqKL8
 9aVeZQsZZ9FbB/yo7EGMPZ443+3bdCwsgHnJ93+ky5UBk450nPjmG9T7fZr0n/BG4JwQ
 MKOEqW8Oqd5RXOg6y7AM6at6G0HVlvicqUiFGWZd5sI6aSwBEVL0eZcYk77DL0aV59Pf
 Tdt/qO/wpEWLxBF8AqU62xlHY38Bn0OTpkm1dGTmGKj6zg4J6dvwWmZpS4n7RGv0KQwD
 V8+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ghW8LP3JqbEFs4z6erYfj0fV6zg/VP1/EOK95GDr0Gs=;
 fh=5i8Mpin0TNvaMU/57O1CQSova1jo3tDEbhZPgHzQG5o=;
 b=WeMI/R/aKd3WKVqgkm/JDrkGpLle/UVlSWoDqa8wBl7CLYP40PH/FU0NoLQBDXSmyc
 sk1Qyfe4m81hSSdQXHRB5ygnDSVadQoKZLMLkSl7Pv4oVU+d59b4CSSgewDK9FxG3Fae
 19FEoC8cfD9YTSvyy4m9HayJYqROK569MYhaahQWnt8mQhkHtXh2UHDE8bwslYq2lPJr
 3zH0hTwinmUBLkloPUHtmZJ+S1+z7gH9Zm+QeaqjzEAk3mYppk0XadUo4TG92Ij4XPmL
 JMr+rkHG3IoaFnR5HBepIu+fPCo4YlkK3aXQ0qzkI42uRozww/vT37wyyygm6+UHp1s6
 7BEw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898288; x=1798503088; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ghW8LP3JqbEFs4z6erYfj0fV6zg/VP1/EOK95GDr0Gs=;
 b=g2bHoy4JpS2zdpQpiWOwiBbGI33MBC/abnQzlezM54DxdzD8+RD3ptjtVvd+gfff/A
 qp4XX3PaIUSWwqaTWSlOSolXE5tSpCxbTCBU9Jukug5ChLfvSGxRjLU9OaeS+YEg6Trb
 6v9yuwGOO6vqcEzbrd+UE94Sn/+IJSCr9io6iikrvnzQVP1mb7XxWymeU3nJw5iRAx94
 iIjwn5p4/Fy/csHKVRqiNiCWHoPd+m78Btk92iYQ2ro8UcnVQihC6rRafCuhTGj3BUmV
 NI78MTzyiW6xc3SZujEB+rb7AxWldZM1/4CTWPfawIFQlcaGWLZPDhkRuwHE95iNdsw1
 yB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898288; x=1798503088;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ghW8LP3JqbEFs4z6erYfj0fV6zg/VP1/EOK95GDr0Gs=;
 b=FL3MLNxwwVhIO0/Y2F8wZaaf1zopJFd7oOTKjYTF8GeP7/vRlzfl2kH8fyYQWR31LS
 LGEgQnChfIRSu6WaUuyyCQ6OnoF+UKhvDS44r5bVSk/qr8a48+30MsLvg17YyMCl91f5
 AbqUNnv7QU8n4cBYwUk5acg6VcZ6lMSLb1y5J6qZmCLTGzyOzblUClTannhuSPcaFIsp
 asOw4xPnqlXfZO86vT2gNUzFhaE32HA6gHqKa4YjCaPTyrlzChSDZi9nd2OwXwysC1H7
 JkdJ4scZX1ydRxssYjhI2jxM7rL0knF7fyYQ1VxpVw7+f/uaMN2UvAr1ngphyM0nCZH4
 qWCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFthUEgwLY9firCMKohdcrVv4FJRBqKmwTIN6Nv3Jfgkx8+4ej3SanB5UMGHBMsYgkI92w=@dpdk.org
X-Gm-Message-State: AB4q+uHzNDDWtLOwJXtXxz6dh8ikqMZRiEcRu0dsTDW5Js3PbmVXmx3f
 R1lcZLaILpsWxGb2BGsrazj+rtx6xb2K+I7/HagtM6APX0I7JT1aYrH6wFsDmpB9lMeBI+wYu/G
 O/+zlgO9IOAIKksUdp4P8ihCQYV5FBuGnibiSeCVG
X-Gm-Gg: AZFdTZf+gjtienh4lJmRvuwMJTOAblC8zwXTkEA4kR9DxUznMy2f76SDNO/Y8qMCbX1
 FdWB/0Bq/aCDj2zX0/ICvxBx+eTuzxS1UJLSxOCao9BYYRnsn97L44KmdYIOELfnPLqPD8ilLiA
 fHIA0bgiUdJkNBc6FbM7SlrLAVBouv1//XthRVUruU26mFToKthF4UptSsn6Fg9LGE6MqLNoM6N
 vRlAo966EpLBHkNjo0IsBLzJmc5B+ySi+nbcg0vwuubi4b3xko7F/kCBSaR0s8RuV5TVUN5WZr0
 Q6vbs1XcHpEIYbfvoCog6hX3/eWO909IoQxd2K5KeZw+BzFjnAAaqOZ9wmKEpbJTj03d4ghe+7m
 8VlUC+fnd2436zviZkUZNZDyjMlSSYkpa8NNHSJnnUQ8yDYsAczUhsfP9++22zqBKh3nugOutCb
 Sdi7XS8G96lC0YRsrLrQgCdFMkVLITklh3B9Dd0IHWDT1+
X-Received: by 2002:a05:6214:3a8c:b0:924:4999:4cf with SMTP id
 6a1803df08f44-9249fdb33b6mr10145406d6.41.1797898287688; Mon, 21 Dec 2026
 16:11:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
 <20261219100832.79e29000@phoenix.local>
In-Reply-To: <20261219100832.79e29000@phoenix.local>
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
Date: Mon, 21 Dec 2026 16:11:16 -0800
X-Gm-Features: Aa3M54ogXtFRwKQ2AVhDAaT7JDvGZHcbRycF9H42RaF3m_Ma0HhvWqnzV185Mcs
Message-ID: <CAAESxLKjJsYBJL8y9jeX+XypL1wL9ut3NXNYwTQyCdfXALrF8g@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] net/gve: support proactive device reset
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: joshwash@google.com, dev@dpdk.org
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 10:08=E2=80=AFAM Stephen Hemminger
<stephen@networkplumber.org> wrote:
> Some AI review items to look at first. I haven't done my own look yet.

Acknowledged=E2=80=94responses to the AI review items are below and will be
addressed in v3.

> Warning
> -------
>
> [PATCH 08/10] net/gve: implement proactive device reset
>
> gve_internal_recover_device() sends admin queue commands to a device
> that has just asked to be reset, before releasing the admin queue:
>
>   gve_teardown_flow_subsystem()
>     -> gve_free_flow_rules() -> ctrl_ops->reset_flow_rules()
>   gve_deconfigure_device_resources()
>     -> ctrl_ops->free_db_resources()
> [ ... ]
> Release the control plane first and skip commands when the admin
> queue is gone.

Good catch. Both gve_internal_recover_device() (including the
recover_fail path) and gve_dev_reset() will call
ctrl_ops->free_ctrl_plane() before tearing down the flow subsystem and
device resources, and gve_deconfigure_device_resources() and
gve_free_flow_rules() will guard their AdminQ commands with
gve_get_admin_queue_ok().

> [PATCH 10/10] net/gve: move dev status poller to its own thread
>
> This adds a second per-port control thread; gve-ts already exists
> when the NIC clock is supported. Drivers should not be starting
> their own threads, embedded users run with a tightly constrained
> thread budget. If a thread is unavoidable because reset blocks on
> the AQ, use one per-port thread for both jobs (clock sync and
> status polling) instead of two.
>
> The thread also wakes every 100 ms for the life of the port, and
> gve_stop_dev_status_polling() can wait up to 100 ms in
> rte_thread_join(). Use pthread_cond_timedwait() on a condvar that
> stop signals, so stop is immediate and the poll interval can stay
> at 1 s.

Patch 10/10 will keep the status polling thread's state in
process-private memory, sleep using pthread_cond_timedwait() on a
CLOCK_MONOTONIC condition variable so device stop/reset/close
wake it immediately without waiting for a poll interval, and exit the
loop if a recovery fails.

We would prefer to keep gve-status separate from gve-ts in this series:
gve-status only exists while a port is started (so stopped ports have no
status thread) and executes gve_internal_recover_device(), which tears
down and reconfigures device resources including gve-ts. Keeping the
two lifecycles independent avoids coupling proactive recovery with the
existing hardware timestamping clock-sync path (which only runs on
devices that advertise clock support and has its own 250 ms cadence).
Consolidating the two threads can be looked at separately as a
follow-up if needed. We will also keep the 100 ms status poll interval
while started for quicker reset detection now that stop/close wakeup is
immediate.

> Info
> ----
>
> [PATCH 01/10] net/gve: free flow subsystem on dev init failure
>
> 82ef40fb2e7e ("net/gve: support flow API") first shipped in 26.03,
> which is not an LTS. Cc: stable@dpdk.org is not needed.

Will keep Cc: stable@dpdk.org -- while 82ef40fb2e7e first shipped in
26.03, it is also present on the 26.11 LTS branch (v26.11), so this fix
applies there as well.

> [PATCH 08/10] net/gve: implement proactive device reset
>
> The active_flows walk in gve_destroy_flow_rule_locked() compares a
> handle that recovery already freed. If a new rule is allocated at
> the same address, a stale handle destroys the new rule. The
> documentation already says handles are invalid after
> RECOVERY_SUCCESS, so either drop the comment's claim or add a
> reset generation to struct gve_flow and reject mismatches.

Will tighten the comment in gve_destroy_flow_rule_locked() to note that
applications must still discard handles after
RTE_ETH_EVENT_RECOVERY_SUCCESS since reused addresses cannot be
distinguished.

v3 will also fix the FreeBSD Clang -Wthread-safety-analysis build
failure in patch 06/10 (by inlining adminq_lock acquisition in
base/gve_adminq.c instead of using a split-lock helper) and clear the
checkpatch spacing notice in patch 10/10.

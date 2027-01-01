Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E068606A31F
	for <dpdk-dev@archiver.kernel.org>; Fri,  1 Jan 2027 22:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCGNxTcB
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E98E401BF;
	Fri,  1 Jan 2027 23:20:22 +0100 (CET)
Received: from mail-vs1-xe36.google.com (mail-vs1-xe36.google.com
 [IPv6:2607:f8b0:4864:20::e36])
 by mails.dpdk.org (Postfix) with ESMTPS id 3D3C8400FC
 for <dev@dpdk.org>; Fri,  1 Jan 2027 23:20:20 +0100 (CET)
Received: by mail-vs1-xe36.google.com with SMTP id
 ada2fe7eead31-7db2122e74dso4737367137.1
 for <dev@dpdk.org>; Fri, 01 Jan 2027 14:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798842019; cv=none;
 d=google.com; s=arc-20260327;
 b=MJWv/JP3Ci+yrLaPd9qqcL/Sww45G12HOWNA4SDilI1zXQXp5x+zC6cxK5aOgFGNQV
 yco0BNNjRgUyIA4iqLHnsFkgUQpGfuyBbERsUSrEWvRy+8Xiy1tIU8QderJLttFmjplh
 /h0v06J4ehEfcfwLnNa0hdsY4R9EauwlRB/FZG2T5f7S9rtuPdJT06qkqZYV30pf9lBL
 4Ra1fkkiIXSAN6H7mXn5Mls4z1NRHc+oGChn27Er1EH4Bu412nZV7C1J1uk2Qo5ONqk2
 OtBi9ADoBza7myi1lLYdH+uGtbvm11N0f6v5g7mTDDwN7zF+GxyAHe2xRZhvuxpDNiQa
 nF3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Bxw3jyQYsCNTziK8pejFWfc7Zgqd1FPiK5TdCjRiohE=;
 fh=rQzWN5BTpGN61G9nA9B4DUy0UxZjB+8jiOfY5L4ihKc=;
 b=duPAdeXwuovU/5G1az2ETqXzrmmsZuu93QL7+g4cV3LCputORzO0h+hlPHwWuftXRq
 XTqZjTj7FO8BlGyxRWpu7/4eMI2KYO+818HDM9bMu22l11kYfEqC9dVnznL5G/eGSbp1
 BUxByj0cEOdXH+4ZIC16DT3g9pzsKQwagaRmzOLp4XwVal5+61wnMg6vrLtXKt25AEbo
 9a9YGxqtaxpfIMieKUGjEnBFu+bu/n3Q7zUE6DiD1/bYZPqMg6RRTPeY2H/1jTAWH6Tb
 Mgc+A++z3ygkjAN9VkS3KSl4VZzm1YcA+fegZAA0TL88DSJOqRZxEkL2Wxk+zY5t65hs
 4Urg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798842019; x=1799446819; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Bxw3jyQYsCNTziK8pejFWfc7Zgqd1FPiK5TdCjRiohE=;
 b=gCGNxTcBMejrI/dld8Ys+cP5Bp3ZC2MhBbZVr/JbjOqIxM5aOfcW2EDKASKh0gDCYA
 i0gJv+khIvwooHy+ZgrNL3xKfiF2CqRL5knJmk1FxyQdrAOM9KlUoQVf2RgFm96GWtNc
 Iu5A9MdwkvgMTsDK3ta4Exb+gl9t0GsvPMVo4CMLrktGgCq4+l3TCO2qgghLLxIFFeUO
 f7a2/2w6ZJGAGJuQSXCsZ55WmGWjBQh/QmidYhlcImjMqp7Ql7sfsG3nq0EKW5/twt5L
 97QBIGMPaFszM9f6H2zpm5q3HuTMWIMswfq2MTx59lnULxn3BOUEX/uju9DnoroTQphE
 uk5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798842019; x=1799446819;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Bxw3jyQYsCNTziK8pejFWfc7Zgqd1FPiK5TdCjRiohE=;
 b=Bzbqf9la38uaWtbzeuJrhQWI239MySk6hmidIZHClVZRRfarApK4WI9+ESHeFs/EFa
 InQrQ6u5k0iJdYq7//6l4HXwA7Pw997QAF874VxhT1k7Wwz54FKtijhWRHQzxdJpSxAm
 m0rZ4VT74KJubZAKb8/r4mQxyRZR2rBXWSyODPqvp3uHTurLXUlIwhLS2Bo4AuzDf58C
 ojA85CFXM/73SCtHlz+JtASiUobecjuF5BrGGKdac452VKOfv/c8cgb50HiG891q2kfm
 qESGGx8jCy3T6VhwpUIyH/C+D9vYV40otNV9FIgMA9H4RkrFmYAYx02BRsXcvkTYAQ77
 QNlA==
X-Gm-Message-State: AB4q+uEr5ahpjxMj0BKgmxot4xaXUqIvnagm5h3L3GyDH88MgSxeMZzf
 sR0fwAIOUrscPmTUglUEKffyBEbgol/LC5Y7QXNXmQ6Bo1TZBHRf8Ty0ppMm0XXxXAsgvAX7pWz
 /Jk6cnDkkC/AtrVjThZFVZG/v3EVB8R4=
X-Gm-Gg: AZFdTZc3mMnD8iPSkHdN/gF217rJPL4JosC+3Oc1mRLmTJ+f04YVrQind3UYDxG6vLy
 Tnw1kNZO2wH+z65EEvMSYYbOQHwcXRS2K/Q1b4j6AXAB1YQtmveQhR1AiAH5Lh02VhQ3g5jfmzS
 7jJ2ao4SjI6POTWF7JUPIipZkiAh5KQWtoAkIzMR5Y8xiPTG90xMXyC8Irq3Mo6/HzGz/fQqByz
 m0DZYHqV1C/dF2ixwLcKA7fZ/XktLQ1iLPYsU2YS/HSveFGQmcyYI5+j6JWgbjJ5MUPATuSHoZu
 twUyzJJ/UFzKw8s4EjLfibaBYVcrG6bcKrNyjjgsxH+LPWV8IlQsUxlsx9zDd0o4gp2eU6wQ6Cy
 h2ALkwsKtimEffeg0g5k0E7qLVG0fX/RdaPvM4c/0yHeuqXFDK4f4dChKROfn8fgDTJe6JMaL5a
 xKm+uuegLzbBPSwOc0Cz9aQm2L2/SMcjUnEatrTA==
X-Received: by 2002:a05:6102:3f12:b0:7db:2cf2:cf0b with SMTP id
 ada2fe7eead31-7ddc005b268mr11501006137.29.1798842018823; Fri, 01 Jan 2027
 14:20:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107013011.2443138-9-pravinpathakdev@gmail.com>
 <20261117175709.2346400-1-pravinpathakdev@gmail.com>
 <20261117104657.4c11285c@phoenix.local>
 <CAPbG5O_LufiCEYXufrtxtJRAmoMRK5ow=ZzH_icejqZX=7v7cw@mail.gmail.com>
In-Reply-To: <CAPbG5O_LufiCEYXufrtxtJRAmoMRK5ow=ZzH_icejqZX=7v7cw@mail.gmail.com>
From: Pravin Pathak <pravinpathakdev@gmail.com>
Date: Fri, 1 Jan 2027 17:20:08 -0500
X-Gm-Features: Aa3M54pr1PpeJ06yHuUgDNNloDl1MnB97eQ9kPgySsxCv1HEHDO5sUCHVEefI3A
Message-ID: <CAPbG5O9g06UJeaYO3FtSbszXWWAzebLAccykQJNEEvOR-W+jfQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/8] event/slb: introducing software load balancer
 eventdev PMD
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, jerinj@marvell.com, bruce.richardson@intel.com, 
 thomas@monjalon.net, david.marchand@redhat.com, nipun.gupta@amd.com, 
 chenbox@nvidia.com, tirthendu.sarkar@intel.com, mattias.ronnblom@ericsson.com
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stephen -
Most AI review mails time out and I did not receive feedback. I have
minor changes as Patch V4 like extending priorities to 4 levels
matching other eventdevs. Please let me know any feedback on patch V3.
I see all the tests are passing so far.
Regards
Pravin

On Sat, Dec 12, 2026 at 6:15=E2=80=AFPM Pravin Pathak <pravinpathakdev@gmai=
l.com> wrote:
>
> Hi Stephen -
> Thanks for the review feedback. I sent out the v3 patch which addresses
> all the feedback so far. Please let me know new review feedback as code
> changed a lot fixing all the reported suggestions and issues. Performance
> is not impacted much with all new additions.
>
> dpdk-test-eventdev -l 0-13 --vdev event_xx  -- --test=3Dperf_queue --plco=
res=3D1
> --wlcores=3D5-8 --nb_flows=3D64 --nb_pkts=3D200000000 --worker_deq_depth=
=3D64
>
>  --stlist=3Dx   SLB     DSW      SW
> p                110      54          26
> a                88        54          24
> o                66        NA         17.9
>
> p,p,p,p      44.8     27          8.3
> a,a,a,a       27      29.2        7.0
> o,o,o,o      19.5     NA         4.5
> p,a,p,a      35.2     27          6.8
>
> Scaling using test-eventdev
>
> workers  --stlist=3Dx    SLB     DSW     SW
> ------------------------------------------
> 2        P                   137     108      18
> 4        P                   218     100.4    25.5
> 6        P                  194        93.7    27.6
> 8        P                  147.5     82.5    28.0
> 10       P                 123.5     76.5    26.7
>
> 2        a                   80.0     118      25.3
> 4        a                 126.5     102.0   24.0
> 6        a                140.5       96.5    22.6
> 8        a                149.7       85.2    22.2
> 10       a               141.8       76.2    21.2
>
> 2        o                 56.7      NA   15.7
> 4        o                78.2      NA   18.2
> 6        o                95.6      NA   17.9
> 8        o              104.8      NA   18.2
> 10       o               81.2      NA   17.3
>
> On Tue, Nov 17, 2026 at 1:46=E2=80=AFPM Stephen Hemminger
> <stephen@networkplumber.org> wrote:
> >
> > On Tue, 17 Nov 2026 12:57:00 -0500
> > Pravin Pathak <pravinpathakdev@gmail.com> wrote:
> >
> > > From: Pravin Pathak <pravin.pathak.dev@gmail.com>
> > >
> > > This series introduces the Software Load Balancer (SLB) Eventdev PMD
> > > (`event_slb`) supporting parallel, atomic and ordered queues. It is
> > > a distributed software scheduler that scales well.
> > >
> > > v2:
> > >       - Fixed ARM64 build issue
> > >       - Fixed reorder queue early credit release
> > >       - Made all internal functions static
> > >       - Fixed all AI review feedback
> >
> > Lots more AI review feedback
> >
> > Subject: Re: [PATCH v2 0/8] event/slb: software load balancer PMD
> >
> > Series applies to main; each commit builds with gcc -Werror (x86),
> > tip also builds with clang.
> >
> > Series
> > =3D=3D=3D=3D=3D=3D
> >
> > Warning: patches 7 and 8 are fixups to code added earlier in this
> > same series. For a new driver, fold them into the patches that
> > introduce the code. As posted:
> >   - patches 1-7 do not build on arm64 (abs() without <stdlib.h>,
> >     per the patch 8 log), which breaks bisect;
> >   - patches 2-7 abort via RTE_VERIFY() on application misuse in
> >     the enqueue fast path;
> >   - patches 1-6 advertise RUNTIME_PORT_LINK;
> >   - the Ericsson copyright for DSW-derived code only shows up in 8.
> > The patch 7 log also contradicts itself on single-link sched_type
> > ("force ATOMIC" and "preserve sched_type").
> >
> >
> > Patch 1/8 event/slb: introduce software load balancer PMD
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Error: enqueue never clamps events_len to the port enqueue depth.
> > Patch 2 then adds stack arrays sized SLB_MAX_PORT_ENQUEUE_DEPTH
> > (dest_queues[], enq_events[], sorted_events[]), so a burst of more
> > than 128 events overflows the stack. The eventdev layer checks
> > this only in debug builds. Clamp it in the three wrappers, before
> > the counts are passed down, as dsw does:
> >
> >         if (unlikely(events_len > source_port->enqueue_depth))
> >                 events_len =3D source_port->enqueue_depth;
> >
> > Error: slb_port_setup() overwrites the whole port, including
> > q_entries and single_linked_q. Queues still have the port bit set
> > in serving_ports_mask, and atomic queues still hold
> > per_port_rings[port_id]. rte_event_port_setup() then calls
> > unlink(NULL) from links_map. slb_port_unlink_one() cannot find the
> > slot and returns -EINVAL, so nothing is unlinked and links_map
> > stays stale. After a reconfigure:
> >   - a single-link queue cannot be relinked (serving_ports_mask
> >     !=3D 0 returns -EINVAL);
> >   - slb_start() passes on the stale mask, and atomic refill can
> >     pin flows to a port that no longer dequeues that queue. Those
> >     events sit in its per-port ring forever.
> > Drop the port from all queues before resetting it:
> >
> >         for (int q =3D 0; q < SLB_MAX_QUEUES; q++) {
> >                 struct slb_queue *queue =3D &slb->queues[q];
> >
> >                 if (!(queue->serving_ports_mask & RTE_BIT64(port_id)))
> >                         continue;
> >                 queue->serving_ports_mask &=3D ~RTE_BIT64(port_id);
> >                 queue->num_serving_ports =3D
> >                         rte_popcount64(queue->serving_ports_mask);
> >                 if (queue->per_port_rings[port_id] !=3D NULL) {
> >                         rte_event_ring_free(queue->per_port_rings[port_=
id]);
> >                         queue->per_port_rings[port_id] =3D NULL;
> >                 }
> >         }
> >
> > Also make slb_port_unlink_one() return 0 for a queue that is not
> > linked, so the library's unlink-all clears links_map.
> >
> > Warning: credit caching can starve producers. Each port can cache
> > up to SLB_PORT_MAX_CREDITS - 1 (511) credits, and nothing reclaims
> > idle caches. max_inflight is capped at SLB_MAX_EVENTS (16384), so
> > with more than 32 ports the caches can hold the whole pool while
> > no events are in flight. NEW enqueue then fails forever. Raising
> > the pool above nb_events_limit (documented in patch 8) also breaks
> > the nb_events_limit contract. Size the loan from the configuration
> > instead:
> >
> >         slb->credit_loan =3D RTE_MIN(SLB_MIN_CREDIT_LOAN,
> >                 RTE_MAX(1, conf->nb_events_limit /
> >                            (2 * conf->nb_event_ports)));
> >
> > then use slb->credit_loan and 2 * slb->credit_loan in place of
> > SLB_PORT_MIN_CREDITS and SLB_PORT_MAX_CREDITS, and set
> > max_inflight =3D nb_events_limit.
> >
> > Info: slb_dump() calls slb_pmd_priv(dev) before checking dev for
> > NULL. The eventdev layer never passes NULL, so drop the check.
> >
> >
> > Patch 2/8 event/slb: add support for ordered queues
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >
> > Error: in the general enqueue path, RELEASE events update
> > queue_enqueued[ev->queue_id]. A RELEASE event only has to carry a
> > valid impl_opaque. queue_id can be any value up to 255, but the
> > array has 64 entries, so this writes past it into the port struct.
> > It also counts releases as enqueues. Remove
> > slb_port_queue_enqueue_stats() from the RELEASE branch, and in the
> > ordered branch call it only for FORWARD.
> >
> > Warning: slb_ordered_ring_dequeue_burst() uses ring internals
> > (__rte_ring_move_cons_head, __rte_ring_dequeue_elems,
> > __rte_ring_update_tail from rte_ring_elem_pvt.h). These are not
> > API and can change with any ring rework. Patch 4 does the same in
> > slb_find_lightest_flow_on_port() by reading slots through
> > (struct rte_event *)(r + 1). That also races with the consumer,
> > which can move past those slots during the scan. Either add a
> > public ring dequeue that returns the starting index, or keep an
> > explicit sequence counter for ordered queues.
> >
> > Warning: the queue_dequeued[] update was removed here, so the
> > port_N_queue_M_dequeued xstat (patch 5) always reads 0. The same
> > goes for total_dequeues. enqueue_calls is never incremented either,
> > but slb_dump() prints it.
> >
> >
> > Patch 3/8 event/slb: add support for atomic queues
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> >
> > Warning: port_stats[ep].q_returned is a plain uint64_t that the
> > worker port increments with no lock. slb_atomic_refill() reads it
> > under refill_lock to decide when migration is safe. That is a data
> > race (64-bit tearing on 32-bit targets, and the load may be
> > hoisted). Use RTE_ATOMIC(uint64_t): the worker should do a release
> > fetch_add and refill an acquire load.
> >
> >
> > Patch 4/8 event/slb: add dynamic flow migration for atomic queues
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Warning: slb_port.is_loaded, last_migrated_time and
> > migrations_in/out are per port, but they are written from the
> > refill path of each atomic queue under that queue's own
> > refill_lock. Two atomic queues refilling at the same time race on
> > them, and one queue's migration marks the port loaded for every
> > queue. Move is_loaded and last_migrated_time into
> > slb_atomic_port_stats so the queue's refill_lock protects them.
> >
> > Info: slb_find_lightest_flow_on_port() picks the flow with the
> > fewest events in the congested ring. That is usually a flow with
> > zero queued events, so migrating it does not relieve the port.
> > Either pick the heaviest eligible flow, or explain why the
> > lightest is chosen. When every candidate is in cooldown,
> > slb_find_migration_target_port() falls back to one of them anyway,
> > which defeats the cooldown.
> >
> >
> > Patch 6/8 event/slb: add self-test and documentation
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> >
> > Info: test_parallel_queue() releases all 32 events on PORT_W1
> > even if some were dequeued on PORT_W2. It only passes because W1
> > gets all 32 in its first call. Release each event on the port it
> > was dequeued from. There is no coverage for implicit release
> > disabled, migration, credit exhaustion, or reconfigure; a
> > reconfigure test would have caught the port setup bug above.
> >
> >
> > Patch 7/8 event/slb: fine tuning and fixes
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Warning: queue rings are sized from max_inflight at queue setup.
> > If the device is reconfigured with a larger nb_events_limit and
> > the queues are not set up again, the invariant that q_ring can
> > never be full no longer holds. RTE_ASSERT is compiled out, so
> > events would be dropped while enqueue still returns events_len.
> > Either re-create the rings in slb_configure() when max_inflight
> > grows, or return -EINVAL from slb_start() when a queue's ring
> > capacity is less than max_inflight.
> >
> >
> > Patch 8/8 event/slb: address ARM64 build and all code reviews
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Warning: the lost-wakeup fix in slb_reorder_drain() is one-sided.
> > The marking side does a release store of the state and then a
> > trylock (an acquire load). C11 allows those to reorder, so both
> > threads can still miss each other. A seq_cst fence is needed on
> > the marking side too, at function entry before the trylock:
> >
> >         rte_atomic_thread_fence(rte_memory_order_seq_cst);
> >         if (!rte_spinlock_trylock(&queue->reorder_lock)) {
> >
> > Info: slb.rst says SLB_MAX_PRIORITIES is configurable at compile
> > time, but this patch removes the #ifndef override.
> >
> > Info: leftovers to remove: credits_drained, total_dequeues,
> > empty_dequeues (written, never read), flow_migrations (duplicates
> > migrations_out), slb_history_entry.flow_id (written, never read),
> > SLB_PORT_MAX_Q_MAP, SLB_MAX_FLOWS_MASK, and the #include of
> > rte_bitset.h.

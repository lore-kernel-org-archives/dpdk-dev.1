Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBAA606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 18:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=itcqPST9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DCBFA4029E;
	Thu, 10 Dec 2026 19:39:28 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id A7CD740041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 19:39:27 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso1211982b3a.2
 for <dev@dpdk.org>; Thu, 10 Dec 2026 10:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796927966;
 x=1797532766; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SMxXOa0y6hA51clVKj6PWb8pFA6d56qafe6wDj/H5E4=;
 b=itcqPST9zqPs214lQGbBrf28lmv5/lFiA3hr/ZQjjLF9c4aQvHE0ZRhdLpNpfFZ11y
 cHYKT/vmbsNdqYvIPFIASOt8J4/5GcJWaOTMPQu5boq/cUEfzdYEclqTSPFUuwUFlb0A
 Zy9am4EORbFB/zLOwf2h7dh8h8P3ufm/rHLk5g5khAwTCgnLKY6UjtRWA5OkSn5Br1qO
 1tcmarXE6n7yXfwtm9xLxjYazpNHQWDMxr4WKPKq8ZdC76Jr0Yc0fW3uaoJ32TluUr0J
 ZXX9ngGOkAkOlMim+Fm2O9my7/YBzpXX0uC1J2sn1dbnhj9WrWgu4m4q7afZ4ZxP30JW
 TFLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796927966; x=1797532766;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SMxXOa0y6hA51clVKj6PWb8pFA6d56qafe6wDj/H5E4=;
 b=jCcoLzjAL6B9CepEGsPEgtgwwmPDlUYq+RAZKEwmWJr3Ev1V4AKr7V8I64IPDP1J8U
 rSVhoFA31hDsSr1Isa5apujNqlDZdW/ub+PltwVsLl8Yg3fegLoKNhwb6fsntnPRR6rh
 9woicsb8ECI6kK5LakoopPDTxnfREFrQpMz9clnHH1Ym5TyV30XcuSgXuQmoQiv0z7hO
 pcRiEyXhkqXMLZFjhFrNp/XTci6cKnoS4hD8L+K3xQBnGOM99U1J5itLCTPnusFv+sBc
 XauyUKoqd43Sn9koNmibiZ/jnVyQyzV7bkcZ9wQCrAxUM67tcHhoG6QtU/5ARLtOTKlH
 On1g==
X-Gm-Message-State: AB4q+uHirLiivgJ3zSvU0r12k2bnfaGHPH3zcb5ldtQ+dBwnFcSfZK2V
 bz0gkIRBfFj8uEp7Si+BIFcZRAoIfLxg2YhKquJtgbAVljDvlW4fFRFzUo9TcEE7s1o=
X-Gm-Gg: AZFdTZcjPzQl4cUfibJf+iPTJfN95Ire09y/UWKpnruH7PsZ/UA89pR3qF1DdMhCk4B
 ApTvftaMK/Bj9IksujYnDKcFhd+uNeijRKRr9KedG1kCE5b6w3Wbhp536FGUrwWmy3uOQFmEbMn
 w4q6TSMTf1ruCVJUiv6sQYhYMc0S4wVAgnio1SQ94DkElCs1ze4P2gyncBr+3RCulExJBA+rto3
 peruEj3Hicre0fzU8tAjNcZDaQeDQvyTwG0OfSlsrCCMfA5eZOPGKLAYL6f9Ez8dXiheP9ZQrvi
 baLn0dNuWlHAgv1O0ohdcNP4erUxFNGGr6wKVgWS2zRzVeHg7iSUni7bD8VLJt9eN3fg6hxKyoQ
 XviRgkA2o5MowmltMr0dzOvKGfEIOBVBy+YhpxEatj5Z6i21G5W0lQjYmOW5aQWW9Tcxj+DAGRv
 VW9qeFVzuNwAK8tn+acXyoW/Kc6ARzAm0mdkClJXgEutJ4uCYls2Np3rWnBILtEWmqkMjTmGDBW
 fiAACR7kzCkSmByDm02wQZTxKq3JTl9929ONnZLlZUJBkAsO8hUUC2b7/rLg1+4jbXfR5HgYbsF
 DNd0GP9YciTeERqeFRZynTDol3GJao/xuEz8b8BuHyhiUg+eCUmh8YIjIyXsy2VGfGdwUfU=
X-Received: by 2002:a05:6a00:9087:b0:8e1:533a:7864 with SMTP id
 d2e1a72fcca58-8e7c838770amr478636b3a.40.1796927965479; 
 Thu, 10 Dec 2026 10:39:25 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e624514612sm2820957b3a.31.2026.12.10.10.39.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:39:25 -0800 (PST)
Date: Thu, 10 Dec 2026 10:39:22 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Prashant Gupta <prashant.gupta_3@nxp.com>
Cc: dev@dpdk.org, jun.yang@nxp.com
Subject: Re: [PATCH 00/60] DPAA2 and FSLMC driver improvements
Message-ID: <20261210103922.1ce9fd26@phoenix.local>
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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

On Thu, 10 Dec 2026 17:58:41 +0530
Prashant Gupta <prashant.gupta_3@nxp.com> wrote:

> This series contains DPAA2 and FSLMC driver updates for the 27.03
> development cycle.
> 
> The series refactors common DPAA2 infrastructure across the FSLMC bus
> and drivers, consolidating device information management, devargs
> handling, queue allocation, DPIO management, and DPRTC services.
> Several components are updated to share common implementations and
> reduce duplicated code.
> 
> The Ethernet PMD gains support for per-traffic-class mempools,
> improved parser handling, configurable RSS hash reporting, runtime PTP
> timestamping support, Rx/Tx path optimizations, congestion-management
> enhancements, and multiple correctness fixes.
> 
> The Eventdev driver receives significant updates, including DPCI-based
> event injection, dedicated event portal support, event scheduling
> enhancements, queue ownership tracking, interrupt handling
> improvements, and selftest updates.
> 
> Additional updates include table-driven devargs parsing in SEC and
> QDMA drivers, DPIO interrupt handling improvements using EAL epoll,
> documentation updates, and release notes for the new functionality.

Since this is so large did a manual review cycle against AI model,
then updated the results.

Review: [PATCH 01/60 .. 60/60] dpaa2/fslmc rework (Jun Yang)

All 60 patches apply to main (27.03-rc0) with git am --3way.
Builds use x86_64, -Dwerror=true, with only the dpaa2 drivers enabled.
gcc 13.3 was built at every commit: 01-42 build, 43-60 fail.
clang 18 was built at the tip only. It fails on code added in 08,
36 and 60.

Series
------

The series is too large to review or merge as one unit: 60 patches,
+14.9k/-6.4k lines across bus/fslmc, common/dpaax, mempool/dpaa2,
net/dpaa2, event/dpaa2, crypto/dpaa2_sec, dma/dpaa2 and
raw/dpaa2_cmdif. Please split it and resend in pieces:

  1. Fixes, first, against main: 13, 15, 16, 31, 33, 52.
     Today they sit behind refactors they depend on (13 passes
     priv->sp_protocol from 07 and uses parser structs from 09),
     so none of them can be backported as written.
  2. bus/fslmc rework.
  3. net/dpaa2 changes.
  4. event/dpaa2 rework.
  5. The new standalone scheduler API (46, 47), as an RFC.

The commit messages read as unedited model output, and some
describe how the series was assembled rather than the change:

  13: "Use the final helper implementation from its first
      introduction; no later patch repairs or extends it."
  28: "Use the DPCI peer and dynamic queue helpers introduced by
      the preceding bus patch"

Rewrite them to say what changed and why, in a few lines.

A lot of the diff is renames and re-wrapping that is unrelated to
the stated change. Patch 01 renames every bus op and rewrites
"if (dev->intr_handle == NULL)" as "if (!dev->intr_handle)",
which goes against DPDK style. Patch 23 re-wraps unchanged log
calls. Drop this churn; it hides the real changes.

The series adds six driver devargs (drv_rx_rss_hash,
drv_rx_print_parser_result, drv_strict_order, drv_dqrr_vec,
drv_rx_intr_dpio_mode, drv_tx_dyn_conf). A driver should work
with the standard configuration. Derive these from ethdev and
eventdev config where it already exists (see 12).

Datapath logging: dpaa2_rxtx.c goes from 20 to 43 DPAA2_PMD_ERR/
WARN calls. Several are driven by traffic or pool exhaustion and
will flood the log at line rate, for example:

  05: DPAA2_PMD_ERR("No Tx copy buffer available in pool %s", ...)
  13: DPAA2_PMD_ERR("Invalid Rx VLAN header or parser offset");

The second one can be triggered by any malformed frame on the
wire. Use DPAA2_PMD_DP_DEBUG and count the drop in a stats
counter.


Using an AI assistant for commit messages and comments
------------------------------------------------------

If a model drafts the messages and comments, treat what it writes
as a draft, and edit it before sending. The problems in this series:

  - The commit messages narrate how the series was built
    ("introduced by the preceding bus patch", "no later patch
    repairs it"). A commit message describes its own change.
  - They list what did not change. Preserve/Keep/Retain appears 81
    times across the 60 messages. Mention only deliberate behavior
    changes; the reviewer can read the diff.
  - They restate the diff instead of giving the reason for it.
  - Comments record the model's own reasoning in a compressed form
    that a reader cannot decode:

  /* Failed orphan releases remain quarantined, without a TLS owner. */
  /* One locally owned slot leaves room in either ring. */
  /* Keep orphan cleanup retry reachable through dynamic port setup. */

    (dpaa2_hw_dpio.c:586, dpaa2_hw_pvt.h:801, dpaa2_hw_dpio.c:85)
  - Unrelated renames and re-wrapping are folded into functional
    patches.
  - New mechanisms are added where existing ones already work: a
    vendor Rx scheduler next to the eventdev Rx adapter, and a
    private devargs parser and logger next to rte_kvargs and
    rte_log.

Instructions that can go in the model's CLAUDE.md or AGENTS.md:

  Commit messages
  - Subject: imperative, at most 60 chars, with the component
    prefix (net/dpaa2:, bus/fslmc:).
  - Body: the problem first (what breaks, where, how it shows up),
    then the fix in one or two sentences. Wrap at 72. Plain text.
  - Do not describe the diff, unchanged behavior, or how the patch
    or series was developed.
  - Cut filler, preamble, buzzwords and adjectives. Use active
    voice. No em dashes, no "not just X, it's Y", no lists of three
    for rhythm. Stop when the point is made.
  - Bug fixes get Fixes: <12-char hash> ("subject") and, when the
    bug is in a release, Cc: stable@dpdk.org. Put fixes first in the
    series, with no dependency on later refactors.

  Code
  - One logical change per patch. Do not rename, move or re-wrap
    code the patch does not otherwise need to touch.
  - Use the existing facility (rte_kvargs, rte_log, eventdev
    adapters) before adding a new mechanism.
  - Do not add guards for conditions the caller already rules out,
    or symbols that nothing uses.
  - Hoist repeated pointer chains into a local; keep nesting no
    deeper than the surrounding code.

  Comments
  - Say why, not what. If deleting the comment loses nothing a
    DPDK developer would not already know, delete it.
  - Write full sentences that someone new to the file can follow.
    No private shorthand, no history ("previously", "now"), no
    references to other patches or review discussion.
  - Match the comment density of the surrounding code.

Example, patch 13. Instead of the current eight lines, something
like:

  net/dpaa2: fix VLAN TCI extraction on Rx

  The slow-path parser read the VLAN TCI in place from the first
  segment, which is wrong when the header crosses a segment
  boundary, and for QinQ it put the outer TCI in vlan_tci and never
  set vlan_tci_outer.

  Read the TCIs with rte_pktmbuf_read() after the SG chain is built,
  and report both tags for QinQ.

  Fixes: 2375f8792bf2 ("net/dpaa2: support VLAN TCI population from HW parser")
  Cc: stable@dpdk.org

Errors
------

[PATCH 08/60] drivers: share DPAA2 minimum Rx buffer offset

This breaks the clang build. DPDK builds with -std=c11, where
static_assert needs a message:

	static_assert(DPAA2_RX_MIN_FD_OFFSET <= RTE_PKTMBUF_HEADROOM);

  error: '_Static_assert' with no message is a C23 extension

Add a message:

	static_assert(DPAA2_RX_MIN_FD_OFFSET <= RTE_PKTMBUF_HEADROOM,
		"Rx FD offset exceeds mbuf headroom");

[PATCH 36/60] drivers: add optional DPAA2 event port serialization

This breaks the clang build, because drivers are built with
-Wthread-safety:

	if (ev_port->port_atomic)
		rte_spinlock_lock(&ev_port->port_lock);

  error: spinlock 'ev_port->port_lock' is not held on every path
  through here [-Werror,-Wthread-safety-analysis]

Conditional locking is a bad pattern. It is error-prone, and static
analysis cannot follow it. Do not silence the warning with
annotations. See the Warning for 36 below: dropping the flag removes
this code. If serialization stays, write locked and unlocked
variants, where the locked variant takes the lock, calls the
unlocked one, and releases the lock in the same scope:

	static uint16_t
	dpaa2_eventdev_enqueue_burst_locked(void *port,
		const struct rte_event ev[], uint16_t nb_events)
	{
		struct dpaa2_event_port *ev_port = port;
		uint16_t n;

		rte_spinlock_lock(&ev_port->port_lock);
		n = dpaa2_eventdev_enqueue_burst(port, ev, nb_events);
		rte_spinlock_unlock(&ev_port->port_lock);
		return n;
	}

[PATCH 39/60] drivers: coordinate DPAA2 event drain and Ethernet
teardown

The event PMD stops application-owned ethdev ports:

	ret = rte_eth_dev_stop(port);

dpaa2_eventdev_stop_eth_rx_ports() stops every port that has an Rx
binding. This also runs from the ethdev close hook
(dpaa2_eventdev_prepare_owner_eth_close -> dpaa2_eventdev_quiesce).
So closing port A, while the event device still runs, also stops
port B if B has Rx queues bound to the same event device. An
event device must not change the state of ethdev ports it does not
own. Document the required order (stop the ethdev ports, then stop
the event device). Have eventdev stop and close return -EBUSY while
bound ports are still started, and have the ethdev close hook
detach only the closing port's queues.

[PATCH 43/60] net/dpaa2: unify flow and Rx error dump helpers

The build fails with gcc 13 and -Werror. The break starts here and
lasts to the end of the series:

  dpaa2_pmd_logs.h:80:31: error: writing 1 byte into a region of
  size 0 [-Werror=stringop-overflow=]
      line[pos - 1] = '\0';

gcc cannot prove that snprintf() returned a positive value. Guard
the write. Also, a debug hex dump does not need
__rte_always_inline in a header; make it a normal function:

	if (pos > 0)
		line[pos - 1] = '\0';

[PATCH 60/60] drivers: support DPAA2 runtime PTP timestamping

This also breaks the clang build:

  dpaa2_rxtx.c:1659: error: spinlock 'dpaa2_tx_conf_lock(q)' is not
  held on every path through here
  dpaa2_rxtx.c:1747, 1863: error: releasing spinlock ... that was
  not held

The cause is conditional locking in two forms.
dpaa2_dev_tx_conf() locks only when timestamping is enabled:

	if (!priv->tm_sync.tx_tm_en)
		return dpaa2_dev_tx_conf_common(conf_q, drain);
	if (!rte_spinlock_trylock(dpaa2_tx_conf_lock(conf_q)))
		return 0;

dpaa2_tx_conf_drain_lock() also returns with the lock held only on
success, and its callers release it. Because tx_tm_en changes at
runtime through timesync enable and disable, whether a caller holds
the lock depends on a flag that another lcore can change. Use a
locked variant that takes and releases the lock in one function,
around an unlocked dpaa2_dev_tx_conf_common(). Have the drain path
release the lock before it returns. Do not annotate around it.


Warnings
--------

[PATCH 10/60] drivers: centralize DPAA2 devargs and ordering

The legacy environment variables are read after the devargs and
override them:

	if (getenv("DPAA2_STRICT_ORDERING_ENABLE"))
		priv->en_loose_ordered = 0;

An explicit devarg must win. Either drop the variables now that
devargs replace them, or apply them before dpaax_get_devargs().

dpaax_get_devargs_impl() calls rte_kvargs_parse(args, NULL), so
misspelled keys are silently ignored, and invalid values only log a
warning and are skipped. Invalid parameters must fail probe. Pass
the list of valid keys and return an error:

	kvlist = rte_kvargs_parse(rdev->devargs->args, valid_keys);
	if (kvlist == NULL)
		return -EINVAL;

[PATCH 12/60] net/dpaa2: make Rx RSS hash reporting configurable

drv_rx_rss_hash duplicates RTE_ETH_RX_OFFLOAD_RSS_HASH. The patch
also puts RSS_HASH in dpaa2_dev_rx_offloads_nodis(), so the
application cannot turn it off the standard way:

	if (priv->flags & DPAA2_RX_RSS_HASH_FLAG)
		offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;

Advertise RSS_HASH in rx_offload_capa and program
DPNI_FLCTYPE_HASH in dev_configure from
dev->data->dev_conf.rxmode.offloads. Drop the devarg.

[PATCH 15/60] net/dpaa2: fix flow item allocation for END
terminator

This is an out-of-bounds write. The fixed commit 9ec293434e90 is in
v24.11, so add "Cc: stable@dpdk.org".

[PATCH 19/60] mempool/dpaa2: reset mbuf state on buffer acquisition

The mempool dequeue op is the wrong place to repair mbuf state.
On every refill the loop writes next, nb_segs and refcnt, even for
buffers that came back clean through the normal free path. With
RTE_IOVA_IN_MBUF (the default), next is in the second cache line.
Fix it where buffers are handed to hardware for release: in the Tx
path, set the BPID for hardware release on each segment only when
rte_pktmbuf_prefree_seg() returns it. That call already resets next
and nb_segs:

	if (rte_pktmbuf_prefree_seg(m) == NULL)
		/* still referenced: no hardware release */

[PATCH 32/60] drivers: track DCA ownership in DPAA2 mbuf metadata

The seqn dynfield grows from 4 to 16 bytes and becomes 8-byte
aligned. It is registered at bus probe for every application, and
it stores a process-local pointer in mbufs that live in shared
memory:

	struct dpaa2_seq_t {
		uint32_t seqn;
		uint32_t generation;
		struct dpaa2_dpio_dev *seq_dpio_dq;
	};

Store the DPIO index instead of the pointer. That fits in 8 bytes
and means the same thing in every process:

	struct dpaa2_seq {
		uint32_t seqn;
		uint16_t dpio_index;
		uint16_t generation;
	};

[PATCH 33/60] drivers: fix DPAA2 event priority mapping

The bug is a divide by zero. 3835cc228f32 is in v19.11, so add
"Cc: stable@dpdk.org".

[PATCH 35/60] drivers: dedicate DPIO portals to DPAA2 event ports

In a secondary process every enqueue and dequeue burst calls
getpid(), which glibc no longer caches, so it is a system call. It
then takes priv->ports_lock, a spinlock in shared memory, and does
a linear scan:

	pid_t pid = type == RTE_PROC_PRIMARY ? 0 : getpid();
	...
	return dpaa2_eventdev_port_lookup(ev_port, create, type, pid);

All lcores of all processes contend on that one lock. On the first
call, dpaa2_eventdev_port_alloc() runs rte_realloc(),
rte_zmalloc_socket() and rte_dpaa2_alloc_dpio_device() under the
same spinlock. The DPIO allocation includes MC commands and VFIO IRQ
and epoll setup. Keep a process-local table indexed by
dev_id/port_id, filled at port setup or on first use, so that the
fast path is a single load. Allocate the DPIO before taking the
lock.

[PATCH 36/60] drivers: add optional DPAA2 event port serialization

	#define RTE_DPAA2_EVENT_PORT_CFG_ATOMIC RTE_BIT32(31)

This puts a vendor flag into the generic event_port_cfg bit space
that lib/eventdev owns. The next RTE_EVENT_PORT_CFG_* flag can
collide with it. Event ports are single-threaded by API contract;
the application serializes access. Drop this. If shared ports are
really needed, propose a generic flag in lib/eventdev.

[PATCH 46/60] drivers: add standalone DPAA2 DPCON Rx scheduler

This adds a single-vendor Rx aggregation API that duplicates the
eventdev Rx adapter. Applications should get this through
rte_event_eth_rx_adapter on the DPAA2 event device, not through
rte_dpaa2_scheduler_*(). If it stays:

  - It is declared in net/dpaa2's installed rte_pmd_dpaa2.h but
    exported from event/dpaa2. An application that links only
    net_dpaa2 fails to link. Declare it in a header installed by
    event/dpaa2.
  - The export version is wrong. The release notes entry is in
    27.03, and patch 60 uses 27.03:

	RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_init, 26.11)

  - Use a typed opaque handle (struct rte_dpaa2_scheduler *)
    instead of void *.
  - New API needs a test in app/test.


Info
----

[PATCH 07/60] drivers: detect DPAA2 soft-parser support at bus scan

Detection now opens /dev/mem at a hard-coded CCSR address during
bus scan, for every DPAA2 process, including crypto-only and
dma-only processes. If open() or mmap() fails (non-root,
STRICT_DEVMEM), VXLAN inner flow items and GENEVE ptypes are
silently disabled, with only a DEBUG log. Log the fallback at
NOTICE level.

Review-Result: ERROR

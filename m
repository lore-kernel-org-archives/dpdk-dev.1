Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1499606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 22:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SU24pYDy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4C81D42E49;
	Sat, 12 Dec 2026 23:58:28 +0100 (CET)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by mails.dpdk.org (Postfix) with ESMTPS id CEA8940E44
 for <dev@dpdk.org>; Sat, 12 Dec 2026 23:58:23 +0100 (CET)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-55d2d380f6aso20727341cf.2
 for <dev@dpdk.org>; Sat, 12 Dec 2026 14:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797116303; x=1797721103; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OAQEU/AwrayznnGIGlwk7kUk8j619nIBL1h1oA5DXMA=;
 b=SU24pYDyYvdGlV5Fgl1wRgujMkLoOvsJFL4E61FsB1bLbb90qRQ5RWqdYdJcP+HbFT
 vUkbJrw+Pe/Q4QTCta2y9UF5oe1RNuqYkNiSXBSrIH8H9DTifPWqJOLe8Ek9DSAzqIg4
 RY4slBf+/HgC96PDPokQeiJJ8nPdx44vzYnjSSRglora7PB1nIvh6doKy8bQXke65NTR
 uJmwG9JcKsT+vxdnDWJ0p4kfFgpv5AXRhRpJ43BvpbHUBTQGQTDpNbZgOBeewK6PWfDg
 zuuPUBtj/qhQtOPZn6gb7/5UwpqO5I801MGKFc8az3X9zYsddZjexwPK00g7whwHKOCl
 Rq/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797116303; x=1797721103;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OAQEU/AwrayznnGIGlwk7kUk8j619nIBL1h1oA5DXMA=;
 b=ZXWIHGxCchuWepj3PZSSB7dSv2b1BfDH2v19hyptmZaVElB6Y7VgznqvqccCbql+Hr
 6ITh6/KpiUFeV0VIvVNmGdgGyipBREqjDlW+nRkOKqJ0HmhkIpBv69jwbzhgYaTxMzQP
 ywnrS+1xbVaX1MR93tk5OBu+goespoVrhOJyEbO8eEZlvDC1A8jgVvTF5ArvpjPNvjVf
 DmXLXx5J/77eb89HP5DRphXf1RybPvf3jKlZteL/Sel1i7um2ZhO23ijpxYtAuC8pdf+
 SFpPVwc3ihCSsnh6nfPvTsFd5YmR3A2JqnmjuiW2JeAQFjWB3AdzQsPnBCgXgEQnbd5v
 uLGg==
X-Gm-Message-State: AB4q+uGMNk2tJDMP8wOscNsS7jyAA7hSuKcFtf8Jbf5kp4Eqv8itcBtA
 xljzz4HHTExOyFcr7SYyDQ1I74sRUTJ05o9FeeX5dIn6a8v4e1oRL6Vuj0Yesg==
X-Gm-Gg: AZFdTZfWLxc8xb+5xTZTx00DagaAgQiSA2pivHn9NNel8qPC8QS/OWVpmBeqIqThQRu
 zWVp88nlVPjlNQnTGNtbvA/v63X/gNmqUlnHY2JLBiU3pNk8kdbt1HQKLjV97gV0zgPEteUO6BO
 CUtQFEq2WHcdwVcBm1Xy3vCuY30GMuSlOTvqpSf4jKSSLntBUhWhDCRi3GadT5SJ1DuAVIYt7tX
 RXxiPRzvESkwiRiNGMTpIiQGMqPXq6yhae/gWv5vI7OxWXBXuFkkNFa1YV3MzirFwQj78viycXD
 WMYilsvW+rI7CiDDdKxDMT8lLyyvU+CAFaeatdN6k1TipBL5O8rnFQVpLgdyLF9BRmnOjTf2Qzr
 8X7bdjMSEVF2zwCjNy3m7YMI00pm3PVdIwHisSNvnqJte/QdgHjPJJKjGgAyf7YINACE/4VjbAr
 uJBKNjlkX+jZCURGQum/L97mxnwNTXglfgT1sMDKf1ZbUgEm8TetIIOkWaYZXXHDM+j3b+5o5n4
 5ia2YILffe+blChxwPj2IJRxMhln7qa4xihjqVPtCQM/i2PB2nUyMtenALwGCzEgg8Yl1M/htD1
 iGYByGU0WI2jwDRfaHOk3tDnvlzalKohnGyGioqqs04MdsLhkzUx+4bDNMbfbjRwPGnHGJ9PAuC
 LiblfXj6JjzidKjdahTQ2GYFiyy/5IDWy12Fys7x0aT/pNY9iUF0=
X-Received: by 2002:a05:620a:444c:b0:94b:e58c:ddfa with SMTP id
 af79cd13be357-94be58cefc8mr47158285a.32.1797116301942; 
 Sat, 12 Dec 2026 14:58:21 -0800 (PST)
Received: from pravin-HP-Z840 (ool-944c2819.dyn.optonline.net. [148.76.40.25])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407cae267sm691446d6.45.2026.12.12.14.58.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:58:21 -0800 (PST)
From: Pravin Pathak <pravinpathakdev@gmail.com>
To: dev@dpdk.org
Cc: jerinj@marvell.com, bruce.richardson@intel.com, thomas@monjalon.net,
 david.marchand@redhat.com, nipun.gupta@amd.com, chenbox@nvidia.com,
 tirthendu.sarkar@intel.com, mattias.ronnblom@ericsson.com,
 stephen@networkplumber.org, Pravin Pathak <pravin.pathak.dev@gmail.com>
Subject: [PATCH v3 7/8] event/slb: all internal and AI review fixes
Date: Sat, 12 Dec 2026 17:58:09 -0500
Message-ID: <20261212225811.3975504-8-pravinpathakdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212225811.3975504-1-pravinpathakdev@gmail.com>
References: <20261107013011.2443138-9-pravinpathakdev@gmail.com>
 <20261212225811.3975504-1-pravinpathakdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pravin Pathak <pravin.pathak.dev@gmail.com>

- Force RTE_SCHED_TYPE_ATOMIC on events dequeued from single-link queues
  and skip atomic/ordered state allocations for single-link queues.
- Remove RTE_EVENT_DEV_CAP_RUNTIME_PORT_LINK advertisement from driver
  info, feature matrix, and release notes.
- Reset atomic queue flow-to-port mappings, hold buffers, migration
  state, per-port stats, ordered reorder buffers, and port history when
  the device is stopped in slb_stop().
- Default port new_event_threshold in slb_port_def_conf() to 1/4 of
  SLB_IN_RING_SIZE (clamped to nb_events_limit when configured) and
  lower SLB_MIN_CREDIT_LOAN from 512 to 256 so more ports can borrow
  credits concurrently.
- Validate duplicate/conflicting queue-port links and slot capacity at
  the start of slb_port_link_one(), and fix priority levels to 2.
- Validate nb_event_ports and nb_event_queues limits in slb_configure(),
  avoid rounding max_inflight to a power of 2, and precompute
  migration_cooldown_cycles once during configuration.
- Verify all queues are configured and linked to at least one port in
  slb_start().
- Use relaxed stores when clearing drained reorder buffer slots and
  avoid duplicate acquire load on the first burst element in
  slb_reorder_drain().
- Ensure hold buffer capacity before dequeuing in slb_atomic_refill()
  and continue refilling uncongested ports while hold buffer space
  remains.
- Enforce 1-to-1 single-link port and single-link queue pairing in
  slb_port_link_one(), disallowing linking a single-link queue to a
  regular port or a regular queue to a single-linked port.
- Preserve event sched_type on single-link dequeue and only clear
  impl_opaque to 0.
- Add missing standard C headers (<stdio.h>, <stdlib.h>, <string.h>)
  to fix implicit declaration of abs() on ARM64 builds.
- Defer credit return for released ordered events until
  slb_reorder_drain() reclaims the reorder buffer slot so the ordered
  queue ring cannot wrap onto an undrained slot.
- Re-check buf[drain_idx].state after unlocking queue->reorder_lock in
  slb_reorder_drain() to prevent a lost wakeup when another port marks
  drain_idx READY/RELEASED and fails trylock just before unlock.
- Use release memory ordering when resetting reorder buffer slots to
  SLB_REORDER_EMPTY and assert queue ring enqueue burst counts.
- Set default new_event_threshold to 3/4 of SLB_IN_RING_SIZE and check
  new_event_threshold inside slb_port_acquire_credits() only when
  borrowing from the central pool after checking the port's local
  credit cache.
- Return 0 with rte_errno set to EINVAL/ENOSPC on release underflow or
  credit exhaustion instead of aborting with RTE_VERIFY().
- Widen hold_count to uint32_t, clamp hold buffer copy lengths, and
  define SLB_HOLD_BUFFER_REFILL_HEADROOM.
- Widen timer frequency multiplication for migration cooldown cycles
  and avoid unsigned subtraction underflow in cooldown checks.
- Clean up queue resources via slb_queue_release() on setup failure
  and unlink all port references (both single-link and q_entries) on
  queue release.
- Guard against NULL q->q_ring in slb_dump() when dumping unconfigured
  queues.
- Make internal functions (slb_dump, slb_reorder_drain,
  slb_port_return_credits) static and update SLB documentation and
  26.11 release notes.

Signed-off-by: Pravin Pathak <pravin.pathak.dev@gmail.com>
---
 doc/guides/eventdevs/features/slb.ini  |   1 -
 doc/guides/eventdevs/slb.rst           |  39 +--
 doc/guides/rel_notes/release_26_11.rst |   7 +
 drivers/event/slb/slb_evdev.c          | 348 +++++++++++++++-------
 drivers/event/slb/slb_evdev.h          |  28 +-
 drivers/event/slb/slb_event.c          | 397 +++++++++++++++++--------
 6 files changed, 540 insertions(+), 280 deletions(-)

diff --git a/doc/guides/eventdevs/features/slb.ini b/doc/guides/eventdevs/features/slb.ini
index 0364840bc9..33036301a8 100644
--- a/doc/guides/eventdevs/features/slb.ini
+++ b/doc/guides/eventdevs/features/slb.ini
@@ -11,7 +11,6 @@ distributed_sched          = Y
 burst_mode                 = Y
 implicit_release_disable   = Y
 nonseq_mode                = Y
-runtime_port_link          = Y
 multiple_queue_port        = Y
 carry_flow_id              = Y
 maintenance_free           = Y
diff --git a/doc/guides/eventdevs/slb.rst b/doc/guides/eventdevs/slb.rst
index d319b94920..73c0491045 100644
--- a/doc/guides/eventdevs/slb.rst
+++ b/doc/guides/eventdevs/slb.rst
@@ -4,9 +4,10 @@
 Software Load Balancer (SLB) Eventdev Driver
 ============================================
 
-The Software Load Balancer (SLB) event device is a poll-mode eventdev driver
-which distributes events among multiple worker ports and cores without requiring
-dedicated scheduling service cores or hardware coprocessors.
+The Software Load Balancer (SLB) is a software event device and a poll-mode Eventdev driver.
+It uses a distributed scheduler, allowing it to scale well. SLB does not require dedicated
+cores for scheduling. It supports Atomic, Parallel, and Ordered queues with dynamic atomic
+flow load balancing. SLB also requires no internal core communication and is maintenance-free.
 
 Features
 --------
@@ -19,25 +20,17 @@ Queues
 * **Atomic**: Flow-pinned scheduling guaranteeing strict per-flow packet ordering.
   Includes dynamic load tracking and automatic flow migration to rebalance overloaded
   ports while preserving in-flight sequence integrity.
-* **Ordered**: Ticket-based sequence tracking and reorder buffer providing end-to-end
-  packet order restoration across parallel processing workers.
-* **Single-Link**: Dedicated direct queue mapping from a producer port to a single
-  consumer port using optimized single-consumer rings.
+* **Ordered**: Sequence number-based tracking and reordering.
+* **Single-Link**: Implemented using optimized multi-producer single-consumer rings.
 
 Ports & Scheduling Capabilities
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-* **Distributed Scheduling**: No dedicated service core required; scheduling work is
-  performed inline during enqueue and dequeue operations.
-* **Prefix Sum Burst Enqueue**: Interleaved multi-queue bursts are grouped and scattered
-  via prefix-sum offsets, dispatching single batched bursts to queue rings to eliminate
-  atomic Compare-And-Swap contention on multi-producer rings.
+* **Distributed Scheduling**: No dedicated service core required.
 * **Dynamic Flow Migration**: Atomic queues monitor port dequeue loads and migrate
-  eligible victim flows from overloaded ports to underloaded ports with cooling cycles.
+  Eligible flows from overloaded ports to underloaded ports with cooling cycles.
 * **Credit Pool Management**: Centralized event credit pool with per-port credit caching
   to enforce device-wide in-flight event limits (``max_num_events``).
-* **Runtime Port Linking**: Supports dynamic linking and unlinking of ports and queues
-  both when stopped and at runtime.
 * **Maintenance Free**: Operates without requiring periodic maintenance calls
   (``RTE_EVENT_DEV_CAP_MAINTENANCE_FREE``).
 
@@ -62,7 +55,15 @@ application code or from the EAL command line:
 Limitations
 -----------
 
-* **Flow Hash Table Size**: Atomic queues use an internal flow mapping table
-  dimensioned to 2048 concurrent active flows per queue (``SLB_ATOMIC_FLOWS``).
-* **Maximum Ports and Queues**: Configured for up to 64 ports (``SLB_MAX_PORTS``)
-  and 64 queues (``SLB_MAX_QUEUES``).
+* **Maximum Ports and Queues**: Supports up to 64 ports and 64 queues.
+* **Priorities and linking**: Priority is configured per port-to-queue link via
+  ``rte_event_port_link()`` (supports two service priority levels, configured at compile time
+  via ``SLB_MAX_PRIORITIES``). SLB does not support per-queue priority
+  (``RTE_EVENT_DEV_CAP_QUEUE_QOS``), per-event priority (``RTE_EVENT_DEV_CAP_EVENT_QOS``),
+  or runtime port linking/unlinking after device start (``RTE_EVENT_DEV_CAP_RUNTIME_PORT_LINK``).
+* **Queues Types**: Does not support all-types queues (``RTE_EVENT_DEV_CAP_QUEUE_ALL_TYPES``).
+* **In-Flight Event Limit**: Each port maintains a local cache of up to ``SLB_PORT_MAX_CREDITS``
+  credits. To avoid credit-cache starvation when ``nb_events_limit`` is configured smaller than
+  ``nb_event_ports * SLB_PORT_MAX_CREDITS``, SLB raises the internal credit pool size to
+  ``max(nb_events_limit, nb_event_ports * SLB_PORT_MAX_CREDITS)`` (capped at ``SLB_MAX_EVENTS``),
+  so the device may hold more in-flight events than the configured ``nb_events_limit``.
diff --git a/doc/guides/rel_notes/release_26_11.rst b/doc/guides/rel_notes/release_26_11.rst
index d3ab3662dd..caafc436c7 100644
--- a/doc/guides/rel_notes/release_26_11.rst
+++ b/doc/guides/rel_notes/release_26_11.rst
@@ -331,6 +331,13 @@ New Features
   with AMD-specific hardware access, a primary/secondary topology
   and a packed scratchpad handshake.
 
+* **Added Software Load Balancer (SLB) eventdev PMD.**
+
+  Introduced a new poll-mode eventdev driver (``event_slb``) supporting
+  parallel, atomic, ordered, and single-link scheduling with dynamic
+  atomic flow migration and strict two-level port-queue service priorities.
+  Runtime port linking and unlinking after device start is not supported.
+
 * **Supported auto-detection of uncore power driver.**
 
   The uncore power library got automatic probing of multiple uncore drivers
diff --git a/drivers/event/slb/slb_evdev.c b/drivers/event/slb/slb_evdev.c
index 24875fce64..f1e5f00ec3 100644
--- a/drivers/event/slb/slb_evdev.c
+++ b/drivers/event/slb/slb_evdev.c
@@ -29,6 +29,7 @@ slb_port_reset_history(struct slb_port *port)
 {
 	port->history[0].active = false;
 	port->history[0].next_free = SLB_PORT_HISTORY_FREE_END;
+	/* 1 -> 2 -> 3 ..... 255 -> END */
 	for (int i = 1; i < SLB_PORT_HISTORY_SIZE; i++) {
 		port->history[i].active = false;
 		port->history[i].next_free = i + 1;
@@ -39,7 +40,7 @@ slb_port_reset_history(struct slb_port *port)
 	port->history_avail = SLB_PORT_HISTORY_MAX_TOKENS;
 }
 
-/* Setup Eventdev port. Reset all mapped queues */
+/* Setup Eventdev port. Reset all mapped queues and history tracking */
 static int
 slb_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 	       const struct rte_event_port_conf *conf)
@@ -86,10 +87,6 @@ slb_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 		.last_migrated_time = 0,
 	};
 
-	port->remap_input_q = false;
-	rte_atomic_store_explicit(&port->active_queues, 0,
-				  rte_memory_order_relaxed);
-
 	dev->data->ports[port_id] = port;
 
 	/* Reset all queues mapped to this port */
@@ -106,12 +103,18 @@ slb_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 
 /* Default Eventdev port configuration for SLB */
 static void
-slb_port_def_conf(struct rte_eventdev *dev __rte_unused,
+slb_port_def_conf(struct rte_eventdev *dev,
 		  uint8_t port_id __rte_unused,
 		  struct rte_event_port_conf *port_conf)
 {
+	int32_t threshold = (3 * SLB_IN_RING_SIZE) / 4;
+
+	if (dev->data->dev_conf.nb_events_limit > 0 &&
+	    threshold > dev->data->dev_conf.nb_events_limit)
+		threshold = dev->data->dev_conf.nb_events_limit;
+
 	*port_conf = (struct rte_event_port_conf) {
-		.new_event_threshold = 1024,
+		.new_event_threshold = threshold,
 		.dequeue_depth = SLB_MAX_PORT_DEQUEUE_DEPTH / 4,
 		.enqueue_depth = SLB_MAX_PORT_ENQUEUE_DEPTH / 4
 	};
@@ -122,6 +125,33 @@ slb_port_release(void *p __rte_unused)
 {
 }
 
+static void
+slb_port_unlink_queue_from_prio(struct slb_port *port, int prio, int slot)
+{
+	/* Shift the queue entries to overwriting the unlinked queue slot */
+	for (int k = slot; k < port->num_q[prio] - 1; k++)
+		port->q_entries[prio][k] = port->q_entries[prio][k + 1];
+
+	/* Decrement mapped queue count and Clear the last slot after shifting */
+	port->num_q[prio]--;
+	memset(&port->q_entries[prio][port->num_q[prio]], 0,
+	       sizeof(struct slb_port_q_entry));
+	/* Adjust the next queue index if it points beyond the new count */
+	if (port->next_q[prio] >= port->num_q[prio])
+		port->next_q[prio] = 0;
+}
+
+/* Find the slot of a queue in a specific priority level, returning -1 if not found */
+static int
+slb_port_find_queue_slot(struct slb_port *port, int prio, uint8_t qid)
+{
+	for (int s = 0; s < port->num_q[prio]; s++) {
+		if (port->q_entries[prio][s].queue_id == qid)
+			return s;
+	}
+	return -1;
+}
+
 /* Called to free queue resources on device close or reconfiguration */
 static void
 slb_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
@@ -129,6 +159,26 @@ slb_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 	struct slb_queue *queue = &slb->queues[queue_id];
 
+	/* Unlink any port references before freeing queue rings */
+	for (int i = 0; i < slb->num_ports; i++) {
+		struct slb_port *port = &slb->ports[i];
+
+		if (port->single_linked_q == queue) {
+			port->single_linked_q = NULL;
+			port->single_linked_ring = NULL;
+		} else {
+			for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
+				int slot = slb_port_find_queue_slot(
+					port, pr, queue_id);
+				if (slot >= 0)
+					slb_port_unlink_queue_from_prio(
+						port, pr, slot);
+			}
+		}
+	}
+	queue->serving_ports_mask = 0;
+	queue->num_serving_ports = 0;
+
 	if (queue->atomic_state) {
 		rte_free(queue->atomic_state);
 		queue->atomic_state = NULL;
@@ -149,7 +199,9 @@ slb_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 	}
 }
 
-/* Setup Eventdev queue. Eventdev queues are implemented as DPDK rings */
+/* Setup Eventdev queue. Eventdev queues are implemented as DPDK rings.
+ *  SLB Supports single-link, atomic, parallel, and ordered queues.
+ */
 static int
 slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 		const struct rte_event_queue_conf *conf)
@@ -158,6 +210,7 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	struct slb_queue *queue = &slb->queues[queue_id];
 	struct rte_event_ring *ring;
 	char ring_name[RTE_RING_NAMESIZE];
+	unsigned int ring_flags = RING_F_EXACT_SZ;
 	uint32_t q_size = (slb->max_inflight > 0) ?
 			  (uint32_t)slb->max_inflight : SLB_IN_RING_SIZE;
 
@@ -170,25 +223,23 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	if (conf->event_queue_cfg & RTE_EVENT_QUEUE_CFG_SINGLE_LINK) {
 		/* MP -> SC ring for single-link queues */
 		queue->is_single_link = true;
-		ring = rte_event_ring_create(ring_name, q_size,
-			dev->data->socket_id, RING_F_SC_DEQ | RING_F_EXACT_SZ);
+		ring_flags |= RING_F_SC_DEQ;
 	} else if (conf->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
 		/* MP -> SC ring for atomic queues main ring */
 		queue->is_single_link = false;
-		ring = rte_event_ring_create(ring_name, q_size,
-			dev->data->socket_id, RING_F_SC_DEQ | RING_F_EXACT_SZ);
+		ring_flags |= RING_F_SC_DEQ;
 	} else if (conf->schedule_type == RTE_SCHED_TYPE_PARALLEL ||
 		   conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
 		/* MP -> MC ring for parallel or ordered queues */
 		queue->is_single_link = false;
-		ring = rte_event_ring_create(ring_name, q_size,
-			dev->data->socket_id, RING_F_EXACT_SZ);
 	} else {
 		SLB_LOG_DP_LINE(ERR, "Unsupported schedule_type %u",
 				conf->schedule_type);
 		return -ENOTSUP;
 	}
 
+	ring = rte_event_ring_create(ring_name, q_size, dev->data->socket_id,
+				     ring_flags);
 	if (ring == NULL)
 		return -ENOMEM;
 
@@ -197,8 +248,9 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	queue->serving_ports_mask = 0;
 	queue->num_serving_ports = 0;
 
-	/* Atomic queue allocation */
-	if (conf->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
+	/* Atomic queue state allocation */
+	if (!queue->is_single_link &&
+	    conf->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
 		for (int i = 0; i < SLB_MAX_PORTS; i++)
 			queue->per_port_rings[i] = NULL;
 
@@ -206,7 +258,7 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 			sizeof(struct slb_atomic_state),
 			RTE_CACHE_LINE_SIZE, dev->data->socket_id);
 		if (queue->atomic_state == NULL) {
-			rte_event_ring_free(ring);
+			slb_queue_release(dev, queue_id);
 			return -ENOMEM;
 		}
 		for (int i = 0; i < SLB_ATOMIC_FLOWS; i++)
@@ -227,12 +279,13 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	}
 
 	/* Ordered queue reorder buffer allocation */
-	if (conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
+	if (!queue->is_single_link &&
+	    conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
 		queue->reorder_buffer = rte_zmalloc_socket("slb_reorder_buf",
 			sizeof(struct slb_reorder_entry) * ring->r.size,
 			RTE_CACHE_LINE_SIZE, dev->data->socket_id);
 		if (queue->reorder_buffer == NULL) {
-			rte_event_ring_free(ring);
+			slb_queue_release(dev, queue_id);
 			return -ENOMEM;
 		}
 		queue->reorder_drain_idx = 0;
@@ -257,45 +310,65 @@ slb_queue_def_conf(struct rte_eventdev *dev __rte_unused,
 	};
 }
 
-static void
-slb_port_unlink_queue_from_prio(struct slb_port *port, int prio, int slot)
-{
-	for (int k = slot; k < port->num_q[prio] - 1; k++)
-		port->q_entries[prio][k] = port->q_entries[prio][k + 1];
-
-	port->num_q[prio]--;
-	memset(&port->q_entries[prio][port->num_q[prio]], 0,
-	       sizeof(struct slb_port_q_entry));
-	if (port->next_q[prio] >= port->num_q[prio])
-		port->next_q[prio] = 0;
-}
-
-static int
-slb_port_find_queue_slot(struct slb_port *port, int prio, uint8_t qid)
-{
-	for (int s = 0; s < port->num_q[prio]; s++) {
-		if (port->q_entries[prio][s].queue_id == qid)
-			return s;
-	}
-	return -1;
-}
-
+/* Link a queue to a port at a specific priority level */
 static int
 slb_port_link_one(struct slb_port *port, struct slb_queue *queue,
 		  uint8_t qid, uint8_t app_prio, bool has_prio)
 {
+	struct rte_event_ring *dq_ring;
+	uint16_t slot;
 	int prio;
-	bool found = false;
 
 	if (port->is_single_linked) {
-		if (port->single_linked_q != NULL &&
-		    port->single_linked_q != queue) {
+		/* Only a single-link queue can be linked to a single-linked port */
+		if (!queue->is_single_link) {
+			rte_errno = EINVAL;
+			return -EINVAL;
+		}
+		/* Re-linking the same queue to the same port is a no-op */
+		if (port->single_linked_q == queue)
+			return 0;
+		/* Only one queue can be linked to a single-linked port, and a
+		 * single-link queue can only be linked to one port.
+		 */
+		if (port->single_linked_q != NULL ||
+		    queue->serving_ports_mask != 0) {
 			rte_errno = EINVAL;
 			return -EINVAL;
 		}
 		port->single_linked_q = queue;
 		port->single_linked_ring = queue->q_ring;
 	} else {
+		/* A single-link queue cannot be linked to a regular port */
+		if (queue->is_single_link) {
+			rte_errno = EINVAL;
+			return -EINVAL;
+		}
+
+		/* Convert application priority to internal priority level (0 or 1) */
+		if (has_prio)
+			prio = (app_prio < RTE_EVENT_DEV_PRIORITY_NORMAL) ? 0 : 1;
+		else
+			prio = SLB_MAX_PRIORITIES - 1;
+
+		/* Check if queue is already mapped to this port at requested priority */
+		for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
+			if (slb_port_find_queue_slot(port, pr, qid) >= 0) {
+				if (pr == prio)
+					return 0;
+				rte_errno = EINVAL;
+				return -EINVAL;
+			}
+		}
+
+		/* Ensure a free mapping slot is available at the requested priority */
+		slot = port->num_q[prio];
+		if (slot >= SLB_PORT_MAX_Q_MAP_PER_PRIO) {
+			rte_errno = ENOSPC;
+			return -ENOSPC;
+		}
+
+		/* Allocate per-port ring when linking an atomic queue */
 		if (queue->schedule_type == RTE_SCHED_TYPE_ATOMIC &&
 		    queue->per_port_rings[port->id] == NULL) {
 			char ring_name[RTE_RING_NAMESIZE];
@@ -316,50 +389,23 @@ slb_port_link_one(struct slb_port *port, struct slb_queue *queue,
 			queue->per_port_rings[port->id] = ring;
 		}
 
-		if (has_prio)
-			prio = (app_prio < RTE_EVENT_DEV_PRIORITY_NORMAL) ? 0 : 1;
-		else
-			prio = SLB_MAX_PRIORITIES - 1;
+		dq_ring = (queue->schedule_type == RTE_SCHED_TYPE_ATOMIC) ?
+			  queue->per_port_rings[port->id] : queue->q_ring;
 
-		for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
-			int s = slb_port_find_queue_slot(port, pr, qid);
-
-			if (s >= 0) {
-				if (pr == prio)
-					found = true;
-				else
-					slb_port_unlink_queue_from_prio(port, pr, s);
-				break;
-			}
-		}
-		if (!found) {
-			uint16_t slot = port->num_q[prio];
-			struct rte_event_ring *dq_ring =
-				(queue->schedule_type == RTE_SCHED_TYPE_ATOMIC) ?
-				queue->per_port_rings[port->id] : queue->q_ring;
-
-			if (slot >= SLB_PORT_MAX_Q_MAP_PER_PRIO) {
-				rte_errno = ENOSPC;
-				return -ENOSPC;
-			}
-			port->q_entries[prio][slot].dq_ring = dq_ring;
-			port->q_entries[prio][slot].queue = queue;
-			port->q_entries[prio][slot].queue_id = qid;
-			port->q_entries[prio][slot].schedule_type =
-				queue->schedule_type;
-			port->num_q[prio]++;
-		}
-
-		rte_atomic_fetch_or_explicit(&port->active_queues,
-					     (1ULL << qid),
-					     rte_memory_order_release);
+		port->q_entries[prio][slot].dq_ring = dq_ring;
+		port->q_entries[prio][slot].queue = queue;
+		port->q_entries[prio][slot].queue_id = qid;
+		port->q_entries[prio][slot].schedule_type = queue->schedule_type;
+		port->num_q[prio]++;
 	}
 
+	/* Add newly linked port to the queue's serving ports mask */
 	queue->serving_ports_mask |= (1ULL << port->id);
 	queue->num_serving_ports = rte_popcount64(queue->serving_ports_mask);
 	return 0;
 }
 
+/* Unlink a queue from a port */
 static int
 slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 {
@@ -372,7 +418,7 @@ slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 		}
 		port->single_linked_q = NULL;
 		port->single_linked_ring = NULL;
-	} else {
+	} else { /* Unlink queue by finding its slot */
 		for (int prio = 0; prio < SLB_MAX_PRIORITIES; prio++) {
 			int s = slb_port_find_queue_slot(port, prio, qid);
 
@@ -382,21 +428,17 @@ slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 				break;
 			}
 		}
-		if (!found) {
+		if (!found) { /* No link found */
 			rte_errno = EINVAL;
 			return -EINVAL;
 		}
 
+		/* For atomic queues, free the per-port ring if it exists */
 		if (queue->schedule_type == RTE_SCHED_TYPE_ATOMIC &&
 		    queue->per_port_rings[port->id] != NULL) {
 			rte_event_ring_free(queue->per_port_rings[port->id]);
 			queue->per_port_rings[port->id] = NULL;
 		}
-
-		rte_atomic_fetch_and_explicit(&port->active_queues,
-					      ~(1ULL << qid),
-					      rte_memory_order_release);
-		port->remap_input_q = true;
 	}
 
 	queue->serving_ports_mask &= ~(1ULL << port->id);
@@ -404,6 +446,7 @@ slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 	return 0;
 }
 
+/* Link all queues to a port at specific priorities */
 static int
 slb_port_link(struct rte_eventdev *dev, void *p, const uint8_t queues[],
 	      const uint8_t priorities[], uint16_t num)
@@ -425,6 +468,7 @@ slb_port_link(struct rte_eventdev *dev, void *p, const uint8_t queues[],
 	return num;
 }
 
+/* Unlink all queues from a port */
 static int
 slb_port_unlink(struct rte_eventdev *dev, void *p, uint8_t queues[],
 		uint16_t num)
@@ -444,6 +488,7 @@ slb_port_unlink(struct rte_eventdev *dev, void *p, uint8_t queues[],
 	return num;
 }
 
+/* Get information about the event device */
 static void
 slb_info_get(struct rte_eventdev *dev __rte_unused,
 	     struct rte_event_dev_info *info)
@@ -452,8 +497,8 @@ slb_info_get(struct rte_eventdev *dev __rte_unused,
 		.driver_name = SLB_PMD_NAME,
 		.max_event_queues = SLB_MAX_QUEUES,
 		.max_event_queue_flows = SLB_MAX_FLOWS,
-		.max_event_queue_priority_levels = SLB_MAX_PRIORITIES,
-		.max_event_priority_levels = SLB_MAX_PRIORITIES,
+		.max_event_queue_priority_levels = 1,
+		.max_event_priority_levels = 1,
 		.max_event_ports = SLB_MAX_PORTS,
 		.max_event_port_dequeue_depth = SLB_MAX_PORT_DEQUEUE_DEPTH,
 		.max_event_port_enqueue_depth = SLB_MAX_PORT_ENQUEUE_DEPTH,
@@ -473,13 +518,13 @@ slb_info_get(struct rte_eventdev *dev __rte_unused,
 	};
 }
 
+/* Configure the event device */
 static int
 slb_configure(const struct rte_eventdev *dev)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 	const struct rte_event_dev_config *conf = &dev->data->dev_conf;
 	int32_t min_max_in_flight;
-	uint32_t q_size;
 
 	if (conf->nb_events_limit <= 0 ||
 	    conf->nb_events_limit > SLB_MAX_EVENTS) {
@@ -489,6 +534,23 @@ slb_configure(const struct rte_eventdev *dev)
 		return -EINVAL;
 	}
 
+	/* Validate max event ports and queues that SLB can support */
+	if (conf->nb_event_ports == 0 ||
+	    conf->nb_event_ports > SLB_MAX_PORTS) {
+		SLB_LOG_DP_LINE(INFO,
+			"nb_event_ports (%u) invalid, max is %d",
+			conf->nb_event_ports, SLB_MAX_PORTS);
+		return -EINVAL;
+	}
+
+	if (conf->nb_event_queues == 0 ||
+	    conf->nb_event_queues > SLB_MAX_QUEUES) {
+		SLB_LOG_DP_LINE(INFO,
+			"nb_event_queues (%u) invalid, max is %d",
+			conf->nb_event_queues, SLB_MAX_QUEUES);
+		return -EINVAL;
+	}
+
 	slb->num_ports = conf->nb_event_ports;
 	slb->num_queues = conf->nb_event_queues;
 
@@ -499,33 +561,40 @@ slb_configure(const struct rte_eventdev *dev)
 		RTE_MAX(1, conf->nb_events_limit /
 			(2 * (int32_t)conf->nb_event_ports)));
 
-	min_max_in_flight = conf->nb_event_ports * SLB_PORT_MAX_CREDITS;
+	/* Compute minimum credits required to avoid deadlock */
+	min_max_in_flight = (int32_t)conf->nb_event_ports * SLB_PORT_MAX_CREDITS;
 	if (min_max_in_flight > SLB_MAX_EVENTS)
 		min_max_in_flight = SLB_MAX_EVENTS;
 
-	q_size = rte_align32pow2((uint32_t)RTE_MAX(conf->nb_events_limit,
-						   min_max_in_flight));
-	if (q_size > SLB_MAX_EVENTS)
-		q_size = SLB_MAX_EVENTS;
-
-	slb->max_inflight = (int32_t)q_size;
+	/* Set credit pool size to max of nb_events_limit and minimum required to avoid deadlock */
+	slb->max_inflight = RTE_MAX(conf->nb_events_limit, min_max_in_flight);
+	slb->migration_cooldown_cycles =
+		((uint64_t)rte_get_timer_hz() * SLB_MIGRATION_COOLDOWN_MS) / 1000;
 	return 0;
 }
 
+/* Start the event device */
 static int
 slb_start(struct rte_eventdev *dev)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 
+	/* Make sure all queues are set up and have at least one linked port */
 	for (int i = 0; i < slb->num_queues; i++) {
-		if (slb->queues[i].serving_ports_mask == 0)
-			SLB_LOG_DP_LINE(INFO,
-				"Queue %d has no linked ports on start", i);
+		if (slb->queues[i].q_ring == NULL ||
+		    slb->queues[i].serving_ports_mask == 0) {
+			SLB_LOG_DP_LINE(ERR,
+				"Queue %d is not configured or has no linked ports",
+				i);
+			return -ENOLINK;
+		}
 	}
 
+	/* No events in flight */
 	rte_atomic_store_explicit(&slb->credits_on_loan, 0,
 				  rte_memory_order_relaxed);
 
+	/* Reset port states */
 	for (int i = 0; i < slb->num_ports; i++) {
 		struct slb_port *port = &slb->ports[i];
 		port->inflight_credits = 0;
@@ -537,6 +606,7 @@ slb_start(struct rte_eventdev *dev)
 	return 0;
 }
 
+/* Empty the event queue */
 static void
 slb_drain_ring(uint8_t dev_id, struct rte_event_ring *ring,
 	       eventdev_stop_flush_t flush, void *flush_arg)
@@ -546,6 +616,7 @@ slb_drain_ring(uint8_t dev_id, struct rte_event_ring *ring,
 	if (ring == NULL)
 		return;
 
+	/* Dequeue all events from the ring and call user callback if provided */
 	while (rte_event_ring_dequeue_burst(ring, &ev, 1, NULL)) {
 		if (flush != NULL)
 			flush(dev_id, ev, flush_arg);
@@ -553,6 +624,7 @@ slb_drain_ring(uint8_t dev_id, struct rte_event_ring *ring,
 	rte_ring_reset(&ring->r);
 }
 
+/* Stop the event device */
 static void
 slb_stop(struct rte_eventdev *dev)
 {
@@ -564,53 +636,95 @@ slb_stop(struct rte_eventdev *dev)
 	for (uint8_t qid = 0; qid < slb->num_queues; qid++) {
 		struct slb_queue *q = &slb->queues[qid];
 
-		if (q->schedule_type == RTE_SCHED_TYPE_ATOMIC && q->atomic_state != NULL) {
+		if (q->schedule_type == RTE_SCHED_TYPE_ATOMIC &&
+		    q->atomic_state != NULL) {
+			struct slb_atomic_state *astate = q->atomic_state;
+
+			/* Call user callback for each held event */
+			for (uint32_t h = 0; h < astate->hold_count; h++) {
+				if (flush != NULL)
+					flush(dev_id, astate->hold_buffer[h],
+					      flush_arg);
+			}
+			astate->hold_count = 0;
+			astate->next_port_rr = 0;
+			astate->migration.in_progress = false;
+
+			/* Reset flow to port mapping */
 			for (int f = 0; f < SLB_ATOMIC_FLOWS; f++) {
 				rte_atomic_store_explicit(
-					&q->atomic_state->flow_map.flows[f].port_id,
+					&astate->flow_map.flows[f].port_id,
 					-1, rte_memory_order_relaxed);
-				q->atomic_state->flow_last_migrated[f] = 0;
+				astate->flow_last_migrated[f] = 0;
 			}
-			q->atomic_state->migration.in_progress = false;
 
+			memset(astate->port_stats, 0,
+			       sizeof(astate->port_stats));
+
+			/* Drain all events from per-port rings */
 			for (uint16_t pid = 0; pid < slb->num_ports; pid++) {
-				q->atomic_state->port_stats[pid].load_counter = 0;
 				if (q->per_port_rings[pid] != NULL)
 					slb_drain_ring(dev_id,
 						       q->per_port_rings[pid],
 						       flush, flush_arg);
 			}
+		} else if (q->schedule_type == RTE_SCHED_TYPE_ORDERED &&
+			   q->reorder_buffer != NULL && q->q_ring != NULL) {
+			for (uint32_t s = 0; s < q->q_ring->r.size; s++) {
+				uint8_t st = rte_atomic_load_explicit(
+					&q->reorder_buffer[s].state,
+					rte_memory_order_relaxed);
+				/* Flush all ready events from the reorder buffer. */
+				if (st == SLB_REORDER_READY && flush != NULL)
+					flush(dev_id,
+					      q->reorder_buffer[s].event,
+					      flush_arg);
+				/* Mark freed slot as empty */
+				rte_atomic_store_explicit(
+					&q->reorder_buffer[s].state,
+					SLB_REORDER_EMPTY,
+					rte_memory_order_release);
+			}
+			q->reorder_drain_idx = 0;
 		}
 
 		if (q->q_ring != NULL)
 			slb_drain_ring(dev_id, q->q_ring, flush, flush_arg);
 	}
 
+	/* Reset each port's state, history lists and queue mappings */
 	for (int i = 0; i < slb->num_ports; i++) {
 		struct slb_port *port = &slb->ports[i];
 		port->inflight_credits = 0;
 		port->credits_drained = false;
+		port->pending_releases = 0;
 		port->is_loaded = false;
+		port->last_migrated_time = 0;
+		slb_port_reset_history(port);
 		for (int p = 0; p < SLB_MAX_PRIORITIES; p++)
 			port->next_q[p] = 0;
 	}
 
+	/* Reset the credit pool to all available */
 	rte_atomic_store_explicit(&slb->credits_on_loan, 0,
 				  rte_memory_order_relaxed);
 }
 
+/* Close the event device */
 static int
 slb_close(struct rte_eventdev *dev)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 
+	/* Release all resources acquired by the queues */
 	for (int i = 0; i < slb->num_queues; i++)
 		slb_queue_release(dev, i);
 
 	return 0;
 }
 
-void
+/* Dump the event device current state and statistics */
+static void
 slb_dump(struct rte_eventdev *dev, FILE *f)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
@@ -649,14 +763,12 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 	fprintf(f, "\n  PORT STATISTICS & QUEUE LINKAGES:\n");
 	for (i = 0; i < slb->num_ports; i++) {
 		struct slb_port *p = &slb->ports[i];
-		uint64_t aq = rte_atomic_load_explicit(&p->active_queues,
-						       rte_memory_order_acquire);
 		int linked_count = 0;
 
 		fprintf(f,
-			"    Port %2u (credits=%3d, active=0x%08" PRIx64
-			", loaded=%d, mig_in=%" PRIu64 ", mig_out=%" PRIu64 "): ",
-			i, p->inflight_credits, aq, p->is_loaded,
+			"    Port %2u (credits=%3d, loaded=%d"
+			", mig_in=%" PRIu64 ", mig_out=%" PRIu64 "): ",
+			i, p->inflight_credits, p->is_loaded,
 			p->migrations_in, p->migrations_out);
 
 		if (p->is_single_linked) {
@@ -694,6 +806,12 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 	fprintf(f, "\n  ALL QUEUES STATUS:\n");
 	for (i = 0; i < slb->num_queues; i++) {
 		struct slb_queue *q = &slb->queues[i];
+
+		if (q->q_ring == NULL) {
+			fprintf(f, "    Queue %2u: (not configured)\n", i);
+			continue;
+		}
+
 		uint32_t count = rte_event_ring_count(q->q_ring);
 		uint32_t ring_size = rte_event_ring_get_capacity(q->q_ring);
 
@@ -703,7 +821,8 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 			i, count, ring_size, q->serving_ports_mask,
 			q->num_serving_ports, q->schedule_type,
 			q->is_single_link);
-		if (q->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
+		if (!q->is_single_link &&
+		    q->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
 			if (q->atomic_state) {
 				fprintf(f,
 					"      Atomic State: total_migrations=%" PRIu64
@@ -734,7 +853,8 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 					}
 				}
 			}
-		} else if (q->schedule_type == RTE_SCHED_TYPE_ORDERED) {
+		} else if (!q->is_single_link &&
+			   q->schedule_type == RTE_SCHED_TYPE_ORDERED) {
 			fprintf(f, "      Ordered reorder_drain_idx=%u\n",
 				q->reorder_drain_idx);
 		}
diff --git a/drivers/event/slb/slb_evdev.h b/drivers/event/slb/slb_evdev.h
index 163082eaa6..6b61144573 100644
--- a/drivers/event/slb/slb_evdev.h
+++ b/drivers/event/slb/slb_evdev.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(c) 2018-2019 Ericsson AB
+ * Copyright(c) 2018 Ericsson AB
  * Copyright(c) 2026 Pravin Pathak <pravin.pathak.dev@gmail.com>
  */
 
@@ -19,21 +19,23 @@
 
 #define SLB_PMD_NAME RTE_STR(event_slb)
 #define SLB_MAX_PORTS (64)
-#define SLB_MAX_PORT_DEQUEUE_DEPTH (128)
-#define SLB_MAX_PORT_ENQUEUE_DEPTH (128)
+#define SLB_MAX_PORT_DEQUEUE_DEPTH (128u)
+#define SLB_MAX_PORT_ENQUEUE_DEPTH (128u)
+
 #define SLB_MAX_QUEUES (64)
 #define SLB_MAX_EVENTS (16384)
 #define SLB_MAX_FLOWS_BITS (16)
 #define SLB_MAX_FLOWS (1 << (SLB_MAX_FLOWS_BITS))
 #define SLB_MAX_FLOWS_MASK (SLB_MAX_FLOWS - 1)
-#define SLB_MIN_CREDIT_LOAN (512)
+#define SLB_MIN_CREDIT_LOAN (256)
 #define SLB_PORT_MAX_CREDITS (2 * SLB_MIN_CREDIT_LOAN)
 #define SLB_PORT_MIN_CREDITS (SLB_MIN_CREDIT_LOAN)
 #define SLB_IN_RING_SIZE (SLB_MAX_EVENTS)
 
 /* Maximum number of queues that can be linked to a port per priority */
 #define SLB_PORT_MAX_Q_MAP_PER_PRIO (SLB_MAX_QUEUES)
-/* Number of priority levels supported by SLB */
+
+/* Number of priority levels supported by SLB. Currently fixed to 2 */
 #define SLB_MAX_PRIORITIES 2
 
 /* Total max mapping slots (per-prio * priorities) */
@@ -89,8 +91,9 @@ struct slb_reorder_entry {
 #define SLB_ATOMIC_FLOWS 2048
 #define SLB_ATOMIC_FLOWS_MASK (SLB_ATOMIC_FLOWS - 1)
 #define SLB_HOLD_BUFFER_SIZE (SLB_MAX_PORT_DEQUEUE_DEPTH * 64)
+#define SLB_HOLD_BUFFER_REFILL_HEADROOM 3
 #define SLB_MIGRATION_LOAD_THRESHOLD 16
-#define SLB_MIGRATION_COOLDOWN_MS 500
+#define SLB_MIGRATION_COOLDOWN_MS 500ULL
 
 /* Per-flow entry for atomic scheduling affinity */
 struct slb_flow {
@@ -122,7 +125,7 @@ struct slb_atomic_state {
 	struct slb_flow_map flow_map;
 	uint32_t next_port_rr;
 	rte_spinlock_t refill_lock;
-	uint16_t hold_count;
+	uint32_t hold_count;
 	struct slb_migration_state migration;
 	uint64_t migrations_count;
 	uint64_t flow_last_migrated[SLB_ATOMIC_FLOWS];
@@ -140,15 +143,13 @@ struct __rte_cache_aligned slb_port {
 	uint16_t pending_releases;
 	int32_t inflight_credits;
 	int32_t new_event_threshold;
-	RTE_ATOMIC(uint64_t) active_queues;
 	uint16_t num_q[SLB_MAX_PRIORITIES];
 	uint16_t next_q[SLB_MAX_PRIORITIES];
 	bool is_single_linked;
 	bool implicit_release;
 	bool credits_drained;
-	bool remap_input_q;
 	bool is_loaded; /* Port marked loaded for atomic flow migration */
-	uint8_t pad_port[3];
+	uint8_t pad_port[4];
 	struct rte_event_ring *single_linked_ring;
 	struct slb_evdev *slb;
 
@@ -197,7 +198,7 @@ struct slb_queue {
 	rte_spinlock_t reorder_lock;
 };
 
-/* Limited by the size of 'serving_ports_mask' and 'active_queues' bitmasks */
+/* Limited by the size of 64-bit port and queue bitmasks */
 static_assert(SLB_MAX_PORTS <= 64, "Max compile-time port count exceeded");
 static_assert(SLB_MAX_QUEUES <= 64, "Max compile-time queue count exceeded");
 
@@ -210,6 +211,7 @@ struct slb_evdev {
 	uint8_t num_queues;
 	int32_t max_inflight;
 	int32_t credit_loan;
+	uint64_t migration_cooldown_cycles;
 
 	alignas(RTE_CACHE_LINE_SIZE) RTE_ATOMIC(int32_t) credits_on_loan;
 };
@@ -226,10 +228,6 @@ uint16_t slb_event_enqueue_forward_burst(void *port,
 uint16_t slb_event_dequeue_burst(void *port, struct rte_event *events,
 				uint16_t num, uint64_t wait);
 
-void slb_reorder_drain(struct slb_evdev *slb, struct slb_queue *queue);
-
-void slb_dump(struct rte_eventdev *dev, FILE *f);
-
 /* Acquire credits for new events */
 static inline bool
 slb_port_acquire_credits(struct slb_evdev *slb, struct slb_port *port,
diff --git a/drivers/event/slb/slb_event.c b/drivers/event/slb/slb_event.c
index d10c95a315..d57c0ea1a8 100644
--- a/drivers/event/slb/slb_event.c
+++ b/drivers/event/slb/slb_event.c
@@ -9,6 +9,7 @@
 #include <limits.h>
 #include <rte_bitops.h>
 #include <rte_cycles.h>
+#include <rte_errno.h>
 #include <rte_ring_elem.h>
 #include <rte_stdatomic.h>
 
@@ -16,24 +17,33 @@
 
 #define REORDER_BURST_SZ 64
 
-/* Drain in-order contiguous ready events from ordered queue's reorder buffer */
-void
-slb_reorder_drain(struct slb_evdev *slb, struct slb_queue *queue)
+/* Drain contiguous ready events from ordered queue's reorder buffer.
+ * Thread-safe: uses queue->reorder_lock internally.
+ */
+static void
+slb_reorder_drain(struct slb_evdev *slb, struct slb_port *port,
+		  struct slb_queue *queue)
 {
 	if (queue == NULL || queue->reorder_buffer == NULL)
 		return;
 
+	int32_t released_credits = 0;
+
+retry:
 	/* Only one thread can drain the reorder buffer at a time */
-	if (!rte_spinlock_trylock(&queue->reorder_lock))
+	if (!rte_spinlock_trylock(&queue->reorder_lock)) {
+		if (released_credits > 0)
+			slb_port_return_credits(slb, port, released_credits);
 		return;
+	}
 
 	uint32_t drain_idx = queue->reorder_drain_idx;
 	uint32_t mask = queue->q_ring->r.mask;
 	struct slb_reorder_entry *buf = queue->reorder_buffer;
 	uint8_t state;
 
-	/* Drain from current drain index till hitting an empty slot.
-	 * Released slots need no processing except marking them empty.
+	/* Drain events from the current drain index till an empty slot.
+	 * Released event slots return their held credit once drained.
 	 */
 	while ((state = rte_atomic_load_explicit(&buf[drain_idx].state,
 						 rte_memory_order_acquire)) !=
@@ -43,45 +53,57 @@ slb_reorder_drain(struct slb_evdev *slb, struct slb_queue *queue)
 						  SLB_REORDER_EMPTY,
 						  rte_memory_order_release);
 			drain_idx = (drain_idx + 1) & mask;
+			released_credits++;
 			continue;
 		}
 
-		/* Gather contiguous READY events destined for same target_qid */
+		/* Gather contiguous READY events destined to same target_qid */
 		struct rte_event burst[REORDER_BURST_SZ];
 		uint16_t burst_size = 0;
 		uint8_t target_qid = buf[drain_idx].event.queue_id;
 
-		while (burst_size < REORDER_BURST_SZ &&
-		       rte_atomic_load_explicit(&buf[drain_idx].state,
-						rte_memory_order_acquire) ==
-		       SLB_REORDER_READY &&
-		       buf[drain_idx].event.queue_id == target_qid) {
+		do {
 			burst[burst_size++] = buf[drain_idx].event;
 			rte_atomic_store_explicit(&buf[drain_idx].state,
 						  SLB_REORDER_EMPTY,
 						  rte_memory_order_release);
 			drain_idx = (drain_idx + 1) & mask;
-		}
-
-		if (burst_size == 0)
-			break;
+		} while (burst_size < REORDER_BURST_SZ &&
+			 rte_atomic_load_explicit(&buf[drain_idx].state,
+						  rte_memory_order_acquire) ==
+			 SLB_REORDER_READY &&
+			 buf[drain_idx].event.queue_id == target_qid);
 
 		/* Target queue is sized to max_inflight and can never be full */
-		rte_event_ring_enqueue_burst(slb->queues[target_qid].q_ring,
-					     burst, burst_size, NULL);
+		uint16_t enq = rte_event_ring_enqueue_burst(
+			slb->queues[target_qid].q_ring, burst, burst_size, NULL);
+		RTE_ASSERT(enq == burst_size);
 	}
 
 	queue->reorder_drain_idx = drain_idx;
 	rte_spinlock_unlock(&queue->reorder_lock);
+
+	/* Re-check after unlock in case another port marked drain_idx
+	 * READY/RELEASED and failed trylock before we unlocked.
+	 */
+	rte_atomic_thread_fence(rte_memory_order_seq_cst);
+	if (unlikely(rte_atomic_load_explicit(&buf[drain_idx].state,
+					      rte_memory_order_acquire) !=
+		     SLB_REORDER_EMPTY))
+		goto retry;
+
+	if (released_credits > 0)
+		slb_port_return_credits(slb, port, released_credits);
 }
 
-/* Hash flow ID to atomic flow slot index */
+/* Hash 20-bit flow ID into atomic flow slot index (SLB_ATOMIC_FLOWS) */
 static inline uint32_t
 slb_flow_hash(uint32_t flow_id)
 {
 	return (flow_id * 2654435761U) & SLB_ATOMIC_FLOWS_MASK;
 }
 
+/* Find the lightest flow on a given port to migrate */
 static int32_t
 slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 			       uint64_t now, uint64_t cooldown_cycles)
@@ -105,12 +127,14 @@ slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 	r = &ering->r;
 	cons = rte_atomic_load_explicit(&r->cons.tail, rte_memory_order_relaxed);
 	prod = rte_atomic_load_explicit(&r->prod.tail, rte_memory_order_relaxed);
-	count = prod - cons;
+	count = prod - cons; /* Number of atomic events in the per port ring */
 
 	memset(counts, 0, sizeof(counts));
 	if (count > 0) {
+		/* Skip over the ring header and point to events */
 		struct rte_event *ring_events = (struct rte_event *)(r + 1);
 
+		/* Count events for each flow in per port queue */
 		for (uint32_t i = 0; i < count; i++) {
 			uint32_t slot = (cons + i) & r->mask;
 			uint32_t f_idx = slb_flow_hash(ring_events[slot].flow_id);
@@ -119,11 +143,13 @@ slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 		}
 	}
 
+	/* Find the flow with the minimum number of events */
 	for (uint32_t f = 0; f < SLB_ATOMIC_FLOWS; f++) {
 		if (rte_atomic_load_explicit(&astate->flow_map.flows[f].port_id,
 					     rte_memory_order_relaxed) == (int32_t)port_id) {
+			/* Skip flows that have been migrated recently */
 			if (astate->flow_last_migrated[f] != 0 &&
-			    (now - astate->flow_last_migrated[f]) < cooldown_cycles)
+			    now < astate->flow_last_migrated[f] + cooldown_cycles)
 				continue;
 
 			if (counts[f] < min_events) {
@@ -136,16 +162,19 @@ slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 	return best_flow_idx;
 }
 
+/* Check if port is loaded and migration is necessary. Start the flow
+ * migration processes if required.
+ */
 static void
 slb_check_and_trigger_migration(struct slb_evdev *slb, struct slb_queue *queue,
 				struct slb_atomic_state *astate, uint8_t full_port_id)
 {
 	struct slb_atomic_port_stats *pstats = &astate->port_stats[full_port_id];
+	uint64_t cooldown_cycles = slb->migration_cooldown_cycles;
 	uint64_t now;
-	uint64_t hz;
-	uint64_t cooldown_cycles;
 	int32_t flow_to_migrate;
 
+	/* Check if the port has crossed load threshold */
 	pstats->load_counter++;
 	if (pstats->load_counter < SLB_MIGRATION_LOAD_THRESHOLD)
 		return;
@@ -153,20 +182,21 @@ slb_check_and_trigger_migration(struct slb_evdev *slb, struct slb_queue *queue,
 	if (astate->migration.in_progress)
 		return;
 
+	/* Already marked for migration */
 	if (slb->ports[full_port_id].is_loaded)
 		return;
 
-	if (pstats->flow_count <= 1)
+	if (pstats->flow_count <= 1) /* Not enough flows to migrate */
 		return;
 
 	now = rte_get_timer_cycles();
-	hz = rte_get_timer_hz();
-	cooldown_cycles = (hz * SLB_MIGRATION_COOLDOWN_MS) / 1000;
 
+	/* Port is still in cooldown period */
 	if (slb->ports[full_port_id].last_migrated_time != 0 &&
-	    (now - slb->ports[full_port_id].last_migrated_time) < cooldown_cycles)
+	    now < slb->ports[full_port_id].last_migrated_time + cooldown_cycles)
 		return;
 
+	/* Find flow to migrate*/
 	flow_to_migrate = slb_find_lightest_flow_on_port(
 		queue, full_port_id, now, cooldown_cycles);
 	if (flow_to_migrate < 0)
@@ -179,6 +209,7 @@ slb_check_and_trigger_migration(struct slb_evdev *slb, struct slb_queue *queue,
 	astate->migration.flow_idx = (uint32_t)flow_to_migrate;
 }
 
+/* Find the target port (one with minimum flows) for flow migration */
 static inline int
 slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
 			       struct slb_atomic_state *astate, uint8_t mig_port,
@@ -197,7 +228,7 @@ slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
 			continue;
 
 		if (cp->last_migrated_time == 0 ||
-		    (now - cp->last_migrated_time) >= cooldown_cycles) {
+		    now >= cp->last_migrated_time + cooldown_cycles) {
 			if ((int)astate->port_stats[cand_port].flow_count < min_flows) {
 				min_flows = (int)astate->port_stats[cand_port].flow_count;
 				target_port = cand_port;
@@ -209,54 +240,64 @@ slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
 	return target_port;
 }
 
+/* Complete the flow migration process from original port to target port */
 static inline void
 slb_complete_flow_migration(struct slb_evdev *slb, struct slb_atomic_state *astate,
 			    uint8_t mig_port, int target_port, uint64_t now)
 {
 	uint32_t f_idx = astate->migration.flow_idx;
 
+	/* Switch the flow mapping to the target port */
 	rte_atomic_store_explicit(&astate->flow_map.flows[f_idx].port_id,
 				  target_port, rte_memory_order_release);
 
-	for (uint16_t h = 0; h < astate->hold_count; h++) {
+	/* Switch all events in hold buffer to the target port */
+	for (uint32_t h = 0; h < astate->hold_count; h++) {
 		if (astate->hold_ports[h] == mig_port &&
 		    slb_flow_hash(astate->hold_buffer[h].flow_id) == f_idx) {
 			astate->hold_ports[h] = (uint8_t)target_port;
 		}
 	}
 
+	/* Update migration timestamps */
 	astate->flow_last_migrated[f_idx] = now;
 	slb->ports[mig_port].last_migrated_time = now;
 	slb->ports[target_port].last_migrated_time = now;
 
+	/* Update flow counts */
 	if (astate->port_stats[mig_port].flow_count > 0)
 		astate->port_stats[mig_port].flow_count--;
 	astate->port_stats[target_port].flow_count++;
 	astate->migrations_count++;
 
+	/* Update migration counters */
 	slb->ports[mig_port].flow_migrations++;
 	slb->ports[mig_port].migrations_out++;
 	slb->ports[target_port].migrations_in++;
 
+	/* Mark migration as complete */
 	astate->port_stats[mig_port].load_counter = 0;
 	slb->ports[mig_port].is_loaded = false;
 	astate->migration.in_progress = false;
 }
 
+/* Assign a port to unmapped flow */
 static inline uint8_t
 slb_assign_unmapped_flow_port(struct slb_evdev *slb, struct slb_atomic_state *astate,
 			      uint64_t serving_mask, uint16_t num_serving_ports)
 {
 	uint32_t rr_counter = astate->next_port_rr++;
-	int port_offset = rr_counter % num_serving_ports;
+	int port_offset = rr_counter % num_serving_ports; /* Pick next port */
 	uint64_t temp_mask = serving_mask;
 	uint8_t assigned_port = 0;
 
+	/* Convert offset to port ID */
 	for (int j = 0; j <= port_offset; j++) {
 		assigned_port = rte_ctz64(temp_mask);
 		temp_mask &= (temp_mask - 1);
 	}
 
+	/* If next port in RR selection is loaded then find an unloaded port */
 	if (slb->ports[assigned_port].is_loaded) {
 		uint64_t cand_mask = serving_mask;
 
@@ -273,14 +314,14 @@ slb_assign_unmapped_flow_port(struct slb_evdev *slb, struct slb_atomic_state *as
 	return assigned_port;
 }
 
-/* If port queue is empty for an atomic queue, pull events from main atomic queue to fill
- * up port queues.
+/* If per port atomic queue is empty, pull events from the main atomic queue to fill
+ * up all port queues. Handle migration and hold buffer processing.
  */
 static void
 slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 {
 	struct slb_evdev *slb = port->slb;
-	struct rte_event master_events[SLB_MAX_PORT_DEQUEUE_DEPTH];
+	struct rte_event rcv_events[SLB_MAX_PORT_DEQUEUE_DEPTH];
 	uint16_t n_deq;
 	uint16_t i;
 	uint64_t full_ports_mask = 0;
@@ -291,28 +332,27 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 	if (unlikely(astate == NULL))
 		return;
 
+	/* Only one thread can refill at a time */
 	if (!rte_spinlock_trylock(&astate->refill_lock))
 		return;
 
-	/* 0. Detect migration in progress before hold buffer processing */
+	/* 0. Handle migration in progress before hold buffer processing */
 	if (astate->migration.in_progress) {
 		uint8_t mig_port = astate->migration.port_id;
 		uint64_t enq_cnt = astate->port_stats[mig_port].q_enqueued;
 		uint64_t ret_cnt = astate->port_stats[mig_port].q_returned;
 
+		/* Check if it is safe to migrate. i.e. no pending events */
 		if (enq_cnt == ret_cnt) {
 			uint64_t now = rte_get_timer_cycles();
-			uint64_t hz = rte_get_timer_hz();
-			uint64_t cooldown_cycles =
-				(hz * SLB_MIGRATION_COOLDOWN_MS) / 1000;
 			int target_port = slb_find_migration_target_port(
 				slb, queue, astate, mig_port, now,
-				cooldown_cycles);
+				slb->migration_cooldown_cycles);
 
 			if (target_port != -1)
 				slb_complete_flow_migration(
 					slb, astate, mig_port, target_port, now);
-			else {
+			else { /* If no suitable target port found, cancel migration */
 				astate->port_stats[mig_port].load_counter = 0;
 				slb->ports[mig_port].is_loaded = false;
 				astate->migration.in_progress = false;
@@ -320,49 +360,55 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 		}
 	}
 
+	/* Add the migration port to the full ports mask to avoid scheduling events to it */
 	if (astate->migration.in_progress)
 		full_ports_mask |= (1ULL << astate->migration.port_id);
 
-	/* 1. Process Hold Buffer first */
+	/* 1. Process Hold Buffer events */
 	if (astate->hold_count > 0) {
-		uint16_t retained = 0;
-		uint16_t count = astate->hold_count;
+		uint32_t retained = 0;
+		uint32_t count = astate->hold_count;
+		uint32_t h_idx = 0;
 
-		i = 0;
-		while (i < count) {
-			uint8_t dest_port_id = astate->hold_ports[i];
-			uint16_t burst_len = 1;
+		while (h_idx < count) {
+			uint8_t dest_port_id = astate->hold_ports[h_idx];
+			uint32_t burst_len = 1;
 
-			while ((i + burst_len) < count &&
-			       astate->hold_ports[i + burst_len] == dest_port_id)
+			/* Collect consecutive events for the same destination port */
+			while ((h_idx + burst_len) < count &&
+			       astate->hold_ports[h_idx + burst_len] == dest_port_id)
 				burst_len++;
 
+			/* If destination port is full, retain the event in hold buffer*/
 			if (full_ports_mask & (1ULL << dest_port_id)) {
-				if (retained != i) {
+				if (retained != h_idx) {
 					memmove(&astate->hold_buffer[retained],
-						&astate->hold_buffer[i],
+						&astate->hold_buffer[h_idx],
 						burst_len * sizeof(struct rte_event));
 					memmove(&astate->hold_ports[retained],
-						&astate->hold_ports[i],
+						&astate->hold_ports[h_idx],
 						burst_len);
 				}
 				retained += burst_len;
-				i += burst_len;
+				h_idx += burst_len;
 				continue;
 			}
 
+			/* Enqueue events to the destination port */
 			uint16_t enqueued = rte_event_ring_enqueue_burst(
 				queue->per_port_rings[dest_port_id],
-				&astate->hold_buffer[i], burst_len, NULL);
+				&astate->hold_buffer[h_idx], burst_len, NULL);
 			astate->port_stats[dest_port_id].q_enqueued += enqueued;
 
+			/* If enqueue was successful then decrement the load counter */
 			if (enqueued > 0 &&
 			    astate->port_stats[dest_port_id].load_counter > 0)
 				astate->port_stats[dest_port_id].load_counter--;
 
+			/* If enqueue was not successful, retain the event in hold buffer */
 			if (enqueued < burst_len) {
-				uint16_t rem = burst_len - enqueued;
-				uint16_t start_idx = i + enqueued;
+				uint32_t rem = burst_len - enqueued;
+				uint32_t start_idx = h_idx + enqueued;
 
 				full_ports_mask |= (1ULL << dest_port_id);
 				if (retained != start_idx) {
@@ -374,16 +420,21 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 						rem);
 				}
 				retained += rem;
+				/* If no events were enqueued, trigger migration */
 				if (enqueued == 0)
 					slb_check_and_trigger_migration(
 						slb, queue, astate, dest_port_id);
 			}
 
-			i += burst_len;
+			h_idx += burst_len;
 		}
 
 		astate->hold_count = retained;
-		if (astate->hold_count > 0) {
+		/* Return without pulling events from main atomic queue
+		 * if hold buffer does not have enough free space.
+		 */
+		if (SLB_HOLD_BUFFER_SIZE - astate->hold_count <
+		    SLB_HOLD_BUFFER_REFILL_HEADROOM * RTE_DIM(rcv_events)) {
 			rte_spinlock_unlock(&astate->refill_lock);
 			return;
 		}
@@ -393,14 +444,13 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 	serving_mask = queue->serving_ports_mask;
 	num_serving_ports = queue->num_serving_ports;
 
-	if (num_serving_ports == 0) {
-		rte_spinlock_unlock(&astate->refill_lock);
-		return;
-	}
-
 	for (int iter = 0; iter < 2; iter++) {
+		if (SLB_HOLD_BUFFER_SIZE - astate->hold_count <
+		    RTE_DIM(rcv_events))
+			break;
+
 		n_deq = rte_event_ring_dequeue_burst(
-			queue->q_ring, master_events, RTE_DIM(master_events), NULL);
+			queue->q_ring, rcv_events, RTE_DIM(rcv_events), NULL);
 
 		if (n_deq == 0)
 			break;
@@ -412,14 +462,19 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 		struct rte_event sorted_events[SLB_MAX_PORT_DEQUEUE_DEPTH];
 		uint64_t batch_ports_mask = 0;
 
+		/* Dequeue events from main atomic queue, sort events,
+		 * enqueue events to destination port queues. If destination port queue
+		 * is full, retain events in hold buffer
+		 */
 		for (i = 0; i < n_deq; i++) {
-			struct rte_event *ev = &master_events[i];
+			struct rte_event *ev = &rcv_events[i];
 			uint32_t flow_idx = slb_flow_hash(ev->flow_id);
 			int32_t dest_port_id =
 				rte_atomic_load_explicit(
 					&astate->flow_map.flows[flow_idx].port_id,
 					rte_memory_order_acquire);
 
+			/* If flow is unmapped, map it to a port */
 			if (unlikely(dest_port_id == -1)) {
 				dest_port_id = slb_assign_unmapped_flow_port(
 					slb, astate, serving_mask, num_serving_ports);
@@ -432,6 +487,7 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 			dest_ports[i] = (uint8_t)dest_port_id;
 			uint64_t p_bit = (1ULL << dest_port_id);
 
+			/* Count events for each destination port */
 			if (!(batch_ports_mask & p_bit)) {
 				batch_ports_mask |= p_bit;
 				port_counts[dest_port_id] = 1;
@@ -443,6 +499,7 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 		uint16_t current_offset = 0;
 		uint64_t pmask = batch_ports_mask;
 
+		/* Calculate offsets for each destination port */
 		while (pmask != 0) {
 			uint8_t p = rte_ctz64(pmask);
 
@@ -452,10 +509,11 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 			current_offset += port_counts[p];
 		}
 
+		/* Sort events by destination port */
 		for (i = 0; i < n_deq; i++) {
 			uint8_t p = dest_ports[i];
 
-			sorted_events[insert_pos[p]++] = master_events[i];
+			sorted_events[insert_pos[p]++] = rcv_events[i];
 		}
 
 		pmask = batch_ports_mask;
@@ -466,40 +524,47 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 
 			pmask &= (pmask - 1);
 
+			/* If destination port is full, retain events in hold buffer */
 			if (full_ports_mask & (1ULL << p)) {
-				uint16_t space = SLB_HOLD_BUFFER_SIZE - astate->hold_count;
-				uint16_t to_copy = RTE_MIN(p_count, space);
-
-				if (to_copy > 0) {
+				uint32_t to_copy = RTE_MIN(
+					(uint32_t)p_count,
+					SLB_HOLD_BUFFER_SIZE - astate->hold_count);
+				if (likely(to_copy > 0)) {
 					rte_memcpy(&astate->hold_buffer[astate->hold_count],
 						   &sorted_events[p_start],
 						   to_copy * sizeof(struct rte_event));
-					memset(&astate->hold_ports[astate->hold_count], p, to_copy);
+					memset(&astate->hold_ports[astate->hold_count],
+					       p, to_copy);
 					astate->hold_count += to_copy;
 				}
 				continue;
 			}
 
+			/* Enqueue events to the destination port */
 			uint16_t enqueued = rte_event_ring_enqueue_burst(
 				queue->per_port_rings[p], &sorted_events[p_start], p_count, NULL);
 			astate->port_stats[p].q_enqueued += enqueued;
 
+			/* If all events were enqueued successfully, decrement load counter */
 			if (enqueued == p_count) {
 				if (unlikely(astate->port_stats[p].load_counter > 0))
 					astate->port_stats[p].load_counter--;
 			} else {
-				uint16_t rem = p_count - enqueued;
-				uint16_t space = SLB_HOLD_BUFFER_SIZE - astate->hold_count;
-				uint16_t to_copy = RTE_MIN(rem, space);
-
+				uint32_t rem = p_count - enqueued;
+				uint32_t to_copy = RTE_MIN(
+					rem,
+					SLB_HOLD_BUFFER_SIZE - astate->hold_count);
+				/* Mark the destination port as full and retain remaining events */
 				full_ports_mask |= (1ULL << p);
-				if (to_copy > 0) {
+				if (likely(to_copy > 0)) {
 					rte_memcpy(&astate->hold_buffer[astate->hold_count],
 						   &sorted_events[p_start + enqueued],
 						   to_copy * sizeof(struct rte_event));
-					memset(&astate->hold_ports[astate->hold_count], p, to_copy);
+					memset(&astate->hold_ports[astate->hold_count],
+					       p, to_copy);
 					astate->hold_count += to_copy;
 				}
+				/* If not a single event was enqueued, check for migration */
 				if (enqueued == 0)
 					slb_check_and_trigger_migration(
 						slb, queue, astate, p);
@@ -510,6 +575,16 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 	rte_spinlock_unlock(&astate->refill_lock);
 }
 
+/* Enqueue a burst of events from source_port.
+ *
+ * Design invariant: Every queue ring (q_ring) is created with RING_F_EXACT_SZ
+ * and capacity equal to slb->max_inflight. Because NEW events must acquire
+ * credits from slb->max_inflight upfront and FORWARD events are verified
+ * against source_port->pending_releases, the total number of in-flight events
+ * across the entire device can never exceed slb->max_inflight. Consequently,
+ * q_ring can never fill and rte_event_ring_enqueue_burst() onto q_ring is
+ * guaranteed to enqueue the full burst.
+ */
 static inline uint16_t
 slb_event_enqueue_burst_generic(struct slb_port *source_port,
 				const struct rte_event events[],
@@ -523,6 +598,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 	if (unlikely(events_len == 0))
 		return 0;
 
+	/* If operation types are not known, count them */
 	if (!op_types_known) {
 		for (uint16_t i = 0; i < events_len; i++) {
 			switch (events[i].op) {
@@ -539,44 +615,48 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 		}
 	}
 
-	/* Check credit threshold for NEW events */
-	if (num_new > 0) {
-		if (unlikely(rte_atomic_load_explicit(&slb->credits_on_loan,
-						      rte_memory_order_relaxed) >
-			     source_port->new_event_threshold))
-			return 0;
+	/* Check for release underflow before acquiring credits */
+	cur_pending = source_port->pending_releases;
+	if (unlikely(num_forward + num_release > cur_pending)) {
+		rte_errno = EINVAL;
+		return 0;
+	}
 
+	/* Acquire credits if there are NEW events */
+	if (num_new > 0) {
 		if (unlikely(!slb_port_acquire_credits(slb, source_port,
-						       num_new)))
+						       num_new))) {
+			rte_errno = ENOSPC;
 			return 0;
+		}
 	}
 
-	if (num_release > 0)
-		slb_port_return_credits(slb, source_port, num_release);
-
-	cur_pending = source_port->pending_releases;
-	RTE_VERIFY(num_forward + num_release <= cur_pending);
+	source_port->pending_releases = cur_pending - (num_forward + num_release);
 
 	slb_port_enqueue_stats(source_port, num_new, num_forward, num_release);
 
-	/* Unified zero-copy fast path: when port has no in-flight ordered/atomic events
-	 * and no release ops.
+	/* Unified zero-copy fast path: when burst does not have past ordered/atomic
+	 * events being forwarded and there are no RELEASE events. This means no
+	 * history list entries are present.
 	 */
 	if (likely(source_port->history_avail == SLB_PORT_HISTORY_MAX_TOKENS &&
 		   num_release == 0)) {
 		uint8_t q0 = events[0].queue_id;
 		uint16_t burst_size = 1;
 
+		/* Collect events going to the same queue in a burst */
 		while (burst_size < events_len &&
 		       events[burst_size].queue_id == q0)
 			burst_size++;
 
+		/* Enqueue the entire burst if going to the same queue */
 		if (likely(burst_size == events_len)) {
-			rte_event_ring_enqueue_burst(slb->queues[q0].q_ring,
-						     events, events_len, NULL);
+			uint16_t enq = rte_event_ring_enqueue_burst(
+				slb->queues[q0].q_ring, events, events_len, NULL);
+			RTE_ASSERT(enq == events_len);
 			slb_port_queue_enqueue_burst_stats(source_port, q0,
 							   events_len);
-		} else {
+		} else { /* Sort events by destination queue */
 			uint8_t dest_queues[SLB_MAX_PORT_ENQUEUE_DEPTH];
 			uint16_t queue_counts[SLB_MAX_QUEUES];
 			uint16_t insert_pos[SLB_MAX_QUEUES];
@@ -619,31 +699,32 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 				sorted_events[insert_pos[q]++] = events[k];
 			}
 
+			/* Enqueue events to their respective queues */
 			qmask = batch_queues_mask;
 			while (qmask != 0) {
 				uint8_t q = rte_ctz64(qmask);
 				uint16_t count = queue_counts[q];
 				uint16_t offset = queue_offsets[q];
+				uint16_t enq;
 
 				qmask &= (qmask - 1);
-				rte_event_ring_enqueue_burst(slb->queues[q].q_ring,
-							     &sorted_events[offset],
-							     count, NULL);
+				enq = rte_event_ring_enqueue_burst(
+					slb->queues[q].q_ring,
+					&sorted_events[offset], count, NULL);
+				RTE_ASSERT(enq == count);
 				slb_port_queue_enqueue_burst_stats(source_port, q,
 								   count);
 			}
 		}
 
-		if (num_forward > 0)
-			source_port->pending_releases -= num_forward;
-
 		SLB_LOG_DP_PORT_LINE(DEBUG, source_port->id,
 				     "%d events accepted.", events_len);
 		return events_len;
 	}
 
-	/* General path for bursts with in-flight ordered/atomic events or releases */
+	/* General path for bursts with any mix of events */
 	uint64_t ordered_drain_mask = 0;
+	uint16_t ordered_releases = 0;
 	uint16_t freed_count = 0;
 	uint16_t head = source_port->history_head;
 	uint16_t n_enq = 0;
@@ -651,14 +732,19 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 	const struct rte_event *enq_events[SLB_MAX_PORT_ENQUEUE_DEPTH];
 	uint16_t queue_counts[SLB_MAX_QUEUES];
 	uint64_t batch_queues_mask = 0;
+	bool has_history = (source_port->history_avail <
+			    SLB_PORT_HISTORY_MAX_TOKENS);
 
 	for (uint16_t idx = 0; idx < events_len; idx++) {
 		const struct rte_event *ev = &events[idx];
-		uint8_t h_idx = (ev->op != RTE_EVENT_OP_NEW) ? ev->impl_opaque : 0;
+		/* History list index 0 is used by NEW, parallel, and single-link events */
+		uint8_t h_idx = (has_history && ev->op != RTE_EVENT_OP_NEW) ?
+				ev->impl_opaque : 0;
 		struct slb_history_entry *hist =
 			(h_idx != 0 && source_port->history[h_idx].active) ?
 			&source_port->history[h_idx] : NULL;
 
+		/* Ordered event is being forwarded/released. */
 		if (hist != NULL && hist->sched_type == RTE_SCHED_TYPE_ORDERED) {
 			struct slb_queue *orig_q = &slb->queues[hist->orig_queue_id];
 
@@ -666,26 +752,35 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 				uint16_t slot = hist->seq_slot;
 
 				if (ev->op == RTE_EVENT_OP_RELEASE) {
+					/* Release the reorder buffer entry; credit is
+					 * returned when slb_reorder_drain reclaims slot
+					 */
 					rte_atomic_store_explicit(
 						&orig_q->reorder_buffer[slot].state,
 						SLB_REORDER_RELEASED,
 						rte_memory_order_release);
+					ordered_releases++;
 				} else {
+					/* Put event in reorder buffer */
 					orig_q->reorder_buffer[slot].event = *ev;
 					rte_atomic_store_explicit(
 						&orig_q->reorder_buffer[slot].state,
 						SLB_REORDER_READY,
 						rte_memory_order_release);
 				}
+				/* Mark the ordered queue for draining */
 				ordered_drain_mask |= (1ULL << hist->orig_queue_id);
 			}
+			/* Free the history entry */
 			hist->active = false;
 			hist->next_free = head;
 			head = h_idx;
 			freed_count++;
 			slb_port_queue_enqueue_stats(source_port, ev->queue_id);
 		} else if (ev->op == RTE_EVENT_OP_RELEASE) {
+			/* Atomic or parallel event being released */
 			if (hist != NULL) {
+				/* Count atomic events being returned */
 				if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
 					struct slb_queue *orig_q =
 						&slb->queues[hist->orig_queue_id];
@@ -694,6 +789,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 						orig_q->atomic_state->port_stats[ep].q_returned++;
 					}
 				}
+				/* Free the history entry */
 				hist->active = false;
 				hist->next_free = head;
 				head = h_idx;
@@ -701,7 +797,9 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 			}
 			slb_port_queue_enqueue_stats(source_port, ev->queue_id);
 		} else {
+			/* Atomic/Parallel event being forwarded*/
 			if (hist != NULL) {
+				/* Count atomic events being returned */
 				if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
 					struct slb_queue *orig_q =
 						&slb->queues[hist->orig_queue_id];
@@ -710,6 +808,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 						orig_q->atomic_state->port_stats[ep].q_returned++;
 					}
 				}
+				/* Free the history entry */
 				hist->active = false;
 				hist->next_free = head;
 				head = h_idx;
@@ -723,6 +822,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 			enq_events[n_enq] = ev;
 			n_enq++;
 
+			/* Count the number of events going to each queue */
 			if (!(batch_queues_mask & q_bit)) {
 				batch_queues_mask |= q_bit;
 				queue_counts[qid] = 1;
@@ -732,13 +832,16 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 		}
 	}
 
-	if (n_enq > 0) {
+	if (n_enq > 0) { /* There are events to enqueue */
 		if (likely((batch_queues_mask & (batch_queues_mask - 1)) == 0 &&
 			   n_enq == events_len)) {
+			/* Entire batch is going to a single queue */
 			uint8_t q = rte_ctz64(batch_queues_mask);
+			uint16_t enq;
 
-			rte_event_ring_enqueue_burst(slb->queues[q].q_ring,
-						     events, events_len, NULL);
+			enq = rte_event_ring_enqueue_burst(
+				slb->queues[q].q_ring, events, events_len, NULL);
+			RTE_ASSERT(enq == events_len);
 			slb_port_queue_enqueue_burst_stats(source_port, q,
 							   events_len);
 		} else {
@@ -748,6 +851,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 			uint16_t current_offset = 0;
 			uint64_t qmask = batch_queues_mask;
 
+			/* Calculate the offset for each queue */
 			while (qmask != 0) {
 				uint8_t q = rte_ctz64(qmask);
 
@@ -757,48 +861,59 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 				current_offset += queue_counts[q];
 			}
 
+			/* Sort events by queue */
 			for (uint16_t k = 0; k < n_enq; k++) {
 				uint8_t q = dest_queues[k];
 
 				sorted_events[insert_pos[q]++] = *enq_events[k];
 			}
 
+			/* Enqueue events for each queue */
 			qmask = batch_queues_mask;
 			while (qmask != 0) {
 				uint8_t q = rte_ctz64(qmask);
 				uint16_t count = queue_counts[q];
 				uint16_t offset = queue_offsets[q];
+				uint16_t enq;
 
 				qmask &= (qmask - 1);
-				rte_event_ring_enqueue_burst(slb->queues[q].q_ring,
-							     &sorted_events[offset],
-							     count, NULL);
+				enq = rte_event_ring_enqueue_burst(
+					slb->queues[q].q_ring,
+					&sorted_events[offset], count, NULL);
+				RTE_ASSERT(enq == count);
 				slb_port_queue_enqueue_burst_stats(source_port, q,
 								   count);
 			}
 		}
 	}
 
+	/* Return credits for non-ordered RELEASE events immediately; ordered
+	 * RELEASE credits are returned when slb_reorder_drain reclaims the slot.
+	 */
+	if (num_release > ordered_releases)
+		slb_port_return_credits(slb, source_port,
+					num_release - ordered_releases);
+
+	/* Update the history list head once after all frees*/
 	if (freed_count > 0) {
 		source_port->history_head = head;
 		source_port->history_avail += freed_count;
 	}
 
+	/* If events are added to reorder buffers, call the drain function */
 	while (ordered_drain_mask != 0) {
 		uint8_t qid = rte_ctz64(ordered_drain_mask);
 
 		ordered_drain_mask &= ~(1ULL << qid);
-		slb_reorder_drain(slb, &slb->queues[qid]);
+		slb_reorder_drain(slb, source_port, &slb->queues[qid]);
 	}
 
-	if (num_forward + num_release > 0)
-		source_port->pending_releases -= (num_forward + num_release);
-
 	SLB_LOG_DP_PORT_LINE(DEBUG, source_port->id,
 			     "%d events accepted.", events_len);
 	return events_len;
 }
 
+/* Enqueue burst of mix event type. (NEW, FORWARDED, RELEASED) */
 uint16_t
 slb_event_enqueue_burst(void *port, const struct rte_event events[],
 			uint16_t events_len)
@@ -809,6 +924,7 @@ slb_event_enqueue_burst(void *port, const struct rte_event events[],
 					       false, 0, 0, 0);
 }
 
+/* Enqueue burst of all new events */
 uint16_t
 slb_event_enqueue_new_burst(void *port, const struct rte_event events[],
 			    uint16_t events_len)
@@ -819,6 +935,7 @@ slb_event_enqueue_new_burst(void *port, const struct rte_event events[],
 					       true, events_len, 0, 0);
 }
 
+/* Enqueue burst of all forwarded events */
 uint16_t
 slb_event_enqueue_forward_burst(void *port, const struct rte_event events[],
 				uint16_t events_len)
@@ -829,6 +946,9 @@ slb_event_enqueue_forward_burst(void *port, const struct rte_event events[],
 					       true, 0, events_len, 0);
 }
 
+/* Dequeue events from an ordered queue. Event's slot in the ring is
+ * used as its sequence number
+ */
 static inline uint16_t
 slb_ordered_ring_dequeue_burst(struct rte_event_ring *r,
 			       struct rte_event *events,
@@ -854,6 +974,7 @@ slb_ordered_ring_dequeue_burst(struct rte_event_ring *r,
 	return n;
 }
 
+/* Create history entries for events dequeued from a queue_id of type sched_type */
 static inline void
 slb_port_record_dequeued_history(struct slb_port *port, struct rte_event events[],
 				 uint16_t dequeued, uint8_t queue_id,
@@ -883,12 +1004,14 @@ slb_port_record_dequeued_history(struct slb_port *port, struct rte_event events[
 	port->history_avail -= dequeued;
 }
 
+/* Dequeue events from the port */
 static inline uint16_t
 slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 		 uint16_t num)
 {
 	uint16_t dequeued = 0;
 
+	/* If port is single-linked, it is simple dequeue from the linked queue */
 	if (port->is_single_linked) {
 		if (unlikely(port->single_linked_ring == NULL))
 			return 0;
@@ -899,17 +1022,13 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 		return dequeued;
 	}
 
-	uint64_t active_queues = rte_atomic_load_explicit(
-		&port->active_queues, rte_memory_order_acquire);
-	if (!active_queues)
-		return 0;
-
 	for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
 		int slots = port->num_q[pr];
 
 		if (slots == 0)
-			continue;
+			continue; /* No queues mapped at this priority */
 
+		/* Start from where we left off */
 		int start = port->next_q[pr];
 
 		if (unlikely(start >= slots))
@@ -923,10 +1042,6 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 
 			struct slb_port_q_entry *qent = &port->q_entries[pr][idx];
 			uint8_t queue_id = qent->queue_id;
-
-			if (!((active_queues >> queue_id) & 1))
-				continue;
-
 			struct rte_event_ring *ring_to_dq = qent->dq_ring;
 
 			if (unlikely(ring_to_dq == NULL))
@@ -938,7 +1053,7 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 
 			if (is_ordered || is_atomic) {
 				if (unlikely(port->history_avail == 0))
-					continue;
+					continue; /* No available history entries */
 
 				uint16_t dequeue_num = RTE_MIN(num,
 							       port->history_avail);
@@ -948,11 +1063,12 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 					dequeued = slb_ordered_ring_dequeue_burst(
 						ring_to_dq, events, dequeue_num,
 						&start_slot);
-				} else {
+				} else { /* Atomic queue */
 					dequeued = rte_event_ring_dequeue_burst(
 						ring_to_dq, events, dequeue_num,
 						NULL);
 					if (dequeued == 0) {
+						/* Per port queue is empty, call for refill */
 						slb_atomic_refill(port, qent->queue);
 						dequeued = rte_event_ring_dequeue_burst(
 							ring_to_dq, events, dequeue_num,
@@ -960,18 +1076,22 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 					}
 				}
 
+				/* Create history entries for dequeued events */
 				if (dequeued > 0)
 					slb_port_record_dequeued_history(
 						port, events, dequeued, queue_id,
 						sched_type, start_slot,
 						ring_to_dq->r.mask);
-			} else {
+			} else { /* Parallel queue */
 				dequeued = rte_event_ring_dequeue_burst(
 					ring_to_dq, events, num, NULL);
 				for (uint16_t j = 0; j < dequeued; j++)
 					events[j].impl_opaque = 0;
 			}
 
+			/* If dequeued non-zero events successfully, move to the next queue
+			 * for the next dequeue call and return
+			 */
 			if (dequeued > 0) {
 				idx++;
 				port->next_q[pr] = (idx >= slots) ? 0 : idx;
@@ -982,17 +1102,24 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 	return 0;
 }
 
+/* Process pending releases for the port */
 static inline void
 slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 				  uint16_t pending)
 {
 	uint16_t head;
+	uint16_t ordered_releases = 0;
 	uint64_t ordered_drain_mask = 0;
 
+	port->pending_releases = 0;
+
 	if (port->is_single_linked ||
-	    port->history_avail >= SLB_PORT_HISTORY_MAX_TOKENS)
-		goto done;
+	    port->history_avail >= SLB_PORT_HISTORY_MAX_TOKENS) {
+		slb_port_return_credits(slb, port, pending);
+		return;
+	}
 
+	/* Process all history entries */
 	head = port->history_head;
 	for (int i = 1; i < SLB_PORT_HISTORY_SIZE; i++) {
 		struct slb_history_entry *hist = &port->history[i];
@@ -1000,6 +1127,9 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 		if (!hist->active)
 			continue;
 
+		/* Ordered releases will free the reorder buffer slot; credit is
+		 * returned when slb_reorder_drain reclaims the slot.
+		 */
 		if (hist->sched_type == RTE_SCHED_TYPE_ORDERED) {
 			struct slb_queue *oq = &slb->queues[hist->orig_queue_id];
 
@@ -1009,8 +1139,10 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 					SLB_REORDER_RELEASED,
 					rte_memory_order_release);
 				ordered_drain_mask |= (1ULL << hist->orig_queue_id);
+				ordered_releases++;
 			}
 		} else if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
+			/* Atomic releases are counted as returned events */
 			struct slb_queue *oq = &slb->queues[hist->orig_queue_id];
 
 			if (oq->atomic_state) {
@@ -1019,6 +1151,7 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 				oq->atomic_state->port_stats[ep].q_returned++;
 			}
 		}
+		/* Free the history entries */
 		hist->active = false;
 		hist->next_free = head;
 		head = (uint16_t)i;
@@ -1026,18 +1159,19 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 	}
 	port->history_head = head;
 
+	if (pending > ordered_releases)
+		slb_port_return_credits(slb, port, pending - ordered_releases);
+
+	/* If there are ordered releases, call the reorder drain function */
 	while (ordered_drain_mask != 0) {
 		uint8_t qid = rte_ctz64(ordered_drain_mask);
 
 		ordered_drain_mask &= ~(1ULL << qid);
-		slb_reorder_drain(slb, &slb->queues[qid]);
+		slb_reorder_drain(slb, port, &slb->queues[qid]);
 	}
-
-done:
-	slb_port_return_credits(slb, port, pending);
-	port->pending_releases = 0;
 }
 
+/* Eventdev dequeue burst function */
 uint16_t
 slb_event_dequeue_burst(void *p, struct rte_event events[], uint16_t num,
 			uint64_t wait __rte_unused)
@@ -1047,6 +1181,7 @@ slb_event_dequeue_burst(void *p, struct rte_event events[], uint16_t num,
 	uint16_t pending = port->pending_releases;
 	uint16_t n;
 
+	/* Handle pending releases */
 	if (port->implicit_release && pending > 0)
 		slb_port_process_implicit_release(port, slb, pending);
 
-- 
2.53.0


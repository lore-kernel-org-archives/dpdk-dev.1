Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96065606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 22:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTSxbKuv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DE3D642E67;
	Sat, 12 Dec 2026 23:58:29 +0100 (CET)
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com
 [209.85.219.41])
 by mails.dpdk.org (Postfix) with ESMTPS id AFF6C40E44
 for <dev@dpdk.org>; Sat, 12 Dec 2026 23:58:24 +0100 (CET)
Received: by mail-qv1-f41.google.com with SMTP id
 6a1803df08f44-9217fbf97fbso16832996d6.2
 for <dev@dpdk.org>; Sat, 12 Dec 2026 14:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797116303; x=1797721103; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1/mw7wY7EhWIntEfkttuVCGSM86ljLfPP6HQZFuAFLg=;
 b=UTSxbKuv5GtOMf7NODGJqRzXZEyDq34YCLV9gl1uisn6qv1xDlOGwo+eUpJCSGEMvn
 3J1CxEmFxkf3WgfzH7aJzWATXJS3MvPEubU5CckyUqUZVMVD5iiDiuO23bElw8s/WGf6
 D7oeOGr2KMXS4TraNlB6FYQsg3zncQxCyUH8O6cXDTJ87M84TlYudIf0PlFDc0BxuG2m
 ix4WCCEjS9F1Sriqg3/xaRh+LJp2GVmCrDeGTQgQFV6A+EUATkB07n1ySUPuEiB3pl9R
 y2M2DDrH5x/0dlitJMkhmT1cRcKmPLdgyE7bymPbIn0Jf9FSJf6y5LhZ9OSFWpizCGA/
 xptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797116303; x=1797721103;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1/mw7wY7EhWIntEfkttuVCGSM86ljLfPP6HQZFuAFLg=;
 b=2f6cuwIpkDJTwGiodox5L1uJQ13sbaU2UWa5o0v718uytRxQgknHCF57ScdjNHBLIq
 Nq1bDt8AV1D2IMiGodHN+iJQcl0CrIj06JdY1P0VrxTPySxcGmqsTvIZz3kWMHiRguDT
 8d6Z9ErrZ7Mjhun0uLIvbaVXDWqNIr/EIjlNHAt8aCuY4whEPeaAAdODoh/1QmydQBuT
 RlJTtu8R3xLhxnpK+i0l6fyXyiTHhRMU28Fiwf0DtflxVG1Kc/tP3TmggcEyKZUgVdK2
 PoWj8fRDF0Hhbq5foYiABEcPMGy8yyXd8db/12efcN/a9G7s7jC7cP8fJgIRhhn951+A
 ntgw==
X-Gm-Message-State: AB4q+uERg7NISOxkSmw84gQKkaOdJ6KWvsosngX4vNZfc1r107I6yI6j
 k+KrIN+u81dY1C4eSemYoYUk7TJxgPoZ/4WyRWkFYzzGcjUlLhMLnUde9y57zQ==
X-Gm-Gg: AZFdTZdsTixluudYy1hjpD46y6iJRIO8P7OMaTvZ+AdapEQYkU29aRWMTfRpmkonE78
 PgHQry0JoiDpOUv05juciI06w5vtfoLJ1Bhk9w20VBSK+S6t6qQTHXuWwVg5b+ugFRRS6gDVLw0
 bqe42R67ATvlcb1Quc3pEvIOaa9orig4efQSVZVfTEm6e88O2v6HNKeL82m7GaQHz7IjOT6WU4Q
 GUAHEOUCq7nEk7u7/6EunmR8OY0yXqJR1lLBSqjxiWAPWfau0pW6wCcK+WEpbzZlBZyQ2+zygeQ
 TDwl70mUHWwUCAnFvxZU6ip50utppY92XQe+1O5W0E8WxH7+qvNjuNkOFuZQQa3F92QFP9YY/gx
 F/oihdm/nliRKdj/u5b38UnpHKy4MF3qVHgR+nXj6ZzARpbUoL5MfviBRRiXFUAmDySjJMrToU0
 L9zqw+k3WKkDKHWgGRdOkaSbguIdxknmSqRkfqfITw5XGnM5jZKZSufi1+9KH8MmK2fB4Vathwq
 ebbCcD4y3rbzzZuPpBwIn4sTqVW4NZRu1qIfeVVlRRLFUqzGTghJhc9hOxim13//9Na++sqGazJ
 YWkZppmCH9o7ZUWDHXXFNk0L9guYsp938Xf2OJv9QcgLsW7KAxn9bGIntJHnNmQYGX23vTlBZj+
 QPBP+gH2on62tMUqokrQN6dveX3nprxsP61VBkBofeeylhpKhH+Y=
X-Received: by 2002:ad4:5cac:0:b0:921:5a7b:c30c with SMTP id
 6a1803df08f44-923f5e84914mr55890456d6.56.1797116302871; 
 Sat, 12 Dec 2026 14:58:22 -0800 (PST)
Received: from pravin-HP-Z840 (ool-944c2819.dyn.optonline.net. [148.76.40.25])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407cae267sm691446d6.45.2026.12.12.14.58.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:58:22 -0800 (PST)
From: Pravin Pathak <pravinpathakdev@gmail.com>
To: dev@dpdk.org
Cc: jerinj@marvell.com, bruce.richardson@intel.com, thomas@monjalon.net,
 david.marchand@redhat.com, nipun.gupta@amd.com, chenbox@nvidia.com,
 tirthendu.sarkar@intel.com, mattias.ronnblom@ericsson.com,
 stephen@networkplumber.org, Pravin Pathak <pravin.pathak.dev@gmail.com>
Subject: [PATCH v3 8/8] event/slb: address review feedback and ring lib access
Date: Sat, 12 Dec 2026 17:58:10 -0500
Message-ID: <20261212225811.3975504-9-pravinpathakdev@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pravin Pathak <pravin.pathak.dev@gmail.com>

- Consolidate all DSW-derived credit management, port/queue statistics,
  and xstats functions into slb_evdev.h and slb_xstats.c with Ericsson
  attribution.
- Remove direct accesses to struct rte_ring internal fields, private
  helpers, and raw ring buffer scanning in the SLB eventdev driver
- Clamp enqueue burst length to source_port->enqueue_depth in all three
  enqueue wrappers before calling slb_event_enqueue_burst_generic().
- Drop port references and per-port atomic rings from all queues in
  slb_port_setup() before resetting port state, and return 0 from
  slb_port_unlink_one() when unlinking an unmapped queue so
  rte_event_port_setup() clears links_map on reconfiguration.
- Size per-port credit_loan dynamically from nb_events_limit and
  nb_event_ports and keep max_inflight equal to nb_events_limit to
  prevent credit cache starvation.
- Verify queue ring capacity is at least max_inflight in slb_start().
- Skip queue_enqueued[] updates for RELEASE events in the general and
  ordered enqueue paths, and restore queue_dequeued[] and enqueue_calls
  counter updates.
- Make slb_atomic_port_stats.q_returned and per-port migrations_in/out
  atomic, and move is_loaded and last_migrated_time into
  slb_atomic_port_stats under each atomic queue's refill_lock.
- Add pre-trylock seq_cst fence in slb_reorder_drain(), bound the ring
  scan in slb_find_lightest_flow_on_port(), and enforce target cooldown
  in slb_find_migration_target_port().
- Remove unused struct fields, macros, and redundant NULL checks, and
  expand selftest coverage for implicit release disabled, credit
  exhaustion, atomic flow migration, and device reconfiguration.
- Create ordered queue rings with RING_F_MC_HTS_DEQ and replace
  slb_ordered_ring_dequeue_burst() with the public ring peek API
  (rte_ring_dequeue_burst_elem_start() and
  rte_ring_dequeue_elem_finish()), assigning sequence numbers from
  a queue-local ord_deq_seq counter serialized by the HTS window.
- Size reorder_buffer via rte_ring_get_size() and cache reorder_size
  and reorder_mask on struct slb_queue instead of reading ->r.size
  and ->r.mask directly.
- Reset ord_deq_seq alongside reorder_drain_idx on device stop.
- Count per-flow buffered events for overloaded atomic ports from
  hold_buffer under refill_lock in slb_find_lightest_flow_on_port()
  instead of scanning the per-port ring buffer directly.
- Add a compile-time static_assert that SLB_MAX_EVENTS fits in the
  uint16_t history seq_slot field.
- Use the upper 11 bits of Knuth's multiplicative hash in
  slb_flow_hash() so all 20 flow_id bits contribute to slot selection.
- Guard slb_assign_unmapped_flow_port() and slb_atomic_refill() against
  an empty serving_ports_mask and compute num_serving_ports from the
  mask directly.
- Allow slb_port_link_one() to update servicing priority when re-linking
  an already-linked queue, and make slb_port_unlink_one() a no-op when
  the queue is not linked.
- Size credit_loan using nb_events_limit / (4 * nb_event_ports) so
  cached credits across idle ports cannot starve the global pool, and
  rename SLB_MIN_CREDIT_LOAN to SLB_MAX_CREDIT_LOAN.
- Skip 0-count held flows and lone active flows in
  slb_find_lightest_flow_on_port() so idle flows are never migrated.
- Add relaxed lock/idle pre-checks before rte_spinlock_trylock() in
  slb_atomic_refill() using atomic hold_count and migration.in_progress.
- Track active port history entries with a 256-bit history_active bitmap
  so implicit release iterates only active slots.
- Shrink struct slb_port_q_entry from 24 to 16 bytes by looking up
  queues via queue_id instead of storing a redundant queue pointer.
- Fixed SLB selftest for atomic flow migration after count==0 fix.
- Use SLB_LOG_LINE(ERR, ...) for control-path errors, replace
  __rte_always_inline with inline in slb_evdev.h, and add missing
  <assert.h>, <stdalign.h>, and <rte_memcpy.h> includes.

Signed-off-by: Pravin Pathak <pravin.pathak.dev@gmail.com>
---
 doc/guides/eventdevs/slb.rst     |  19 +-
 drivers/event/slb/slb_evdev.c    | 283 ++++++++++++------
 drivers/event/slb/slb_evdev.h    |  68 ++---
 drivers/event/slb/slb_event.c    | 479 +++++++++++++++++++------------
 drivers/event/slb/slb_selftest.c | 364 +++++++++++++++++++++--
 5 files changed, 862 insertions(+), 351 deletions(-)

diff --git a/doc/guides/eventdevs/slb.rst b/doc/guides/eventdevs/slb.rst
index 73c0491045..3b0a1cdab9 100644
--- a/doc/guides/eventdevs/slb.rst
+++ b/doc/guides/eventdevs/slb.rst
@@ -7,7 +7,8 @@ Software Load Balancer (SLB) Eventdev Driver
 The Software Load Balancer (SLB) is a software event device and a poll-mode Eventdev driver.
 It uses a distributed scheduler, allowing it to scale well. SLB does not require dedicated
 cores for scheduling. It supports Atomic, Parallel, and Ordered queues with dynamic atomic
-flow load balancing. SLB also requires no internal core communication and is maintenance-free.
+flow load balancing. SLB also does not requires internal core communication and is
+maintenance-free.
 
 Features
 --------
@@ -28,7 +29,7 @@ Ports & Scheduling Capabilities
 
 * **Distributed Scheduling**: No dedicated service core required.
 * **Dynamic Flow Migration**: Atomic queues monitor port dequeue loads and migrate
-  Eligible flows from overloaded ports to underloaded ports with cooling cycles.
+  eligible flows from overloaded ports to underloaded ports with cooling cycles.
 * **Credit Pool Management**: Centralized event credit pool with per-port credit caching
   to enforce device-wide in-flight event limits (``max_num_events``).
 * **Maintenance Free**: Operates without requiring periodic maintenance calls
@@ -56,14 +57,10 @@ Limitations
 -----------
 
 * **Maximum Ports and Queues**: Supports up to 64 ports and 64 queues.
+* **In-flight Events Limit**: Supported ``nb_events_limit`` range is ``1024`` to ``16384``.
 * **Priorities and linking**: Priority is configured per port-to-queue link via
-  ``rte_event_port_link()`` (supports two service priority levels, configured at compile time
-  via ``SLB_MAX_PRIORITIES``). SLB does not support per-queue priority
-  (``RTE_EVENT_DEV_CAP_QUEUE_QOS``), per-event priority (``RTE_EVENT_DEV_CAP_EVENT_QOS``),
-  or runtime port linking/unlinking after device start (``RTE_EVENT_DEV_CAP_RUNTIME_PORT_LINK``).
+  ``rte_event_port_link()`` (supports two service priority levels). SLB does not support
+  per-queue priority (``RTE_EVENT_DEV_CAP_QUEUE_QOS``), per-event priority
+  (``RTE_EVENT_DEV_CAP_EVENT_QOS``), or runtime port linking/unlinking after device start
+  (``RTE_EVENT_DEV_CAP_RUNTIME_PORT_LINK``).
 * **Queues Types**: Does not support all-types queues (``RTE_EVENT_DEV_CAP_QUEUE_ALL_TYPES``).
-* **In-Flight Event Limit**: Each port maintains a local cache of up to ``SLB_PORT_MAX_CREDITS``
-  credits. To avoid credit-cache starvation when ``nb_events_limit`` is configured smaller than
-  ``nb_event_ports * SLB_PORT_MAX_CREDITS``, SLB raises the internal credit pool size to
-  ``max(nb_events_limit, nb_event_ports * SLB_PORT_MAX_CREDITS)`` (capped at ``SLB_MAX_EVENTS``),
-  so the device may hold more in-flight events than the configured ``nb_events_limit``.
diff --git a/drivers/event/slb/slb_evdev.c b/drivers/event/slb/slb_evdev.c
index f1e5f00ec3..6236a1c438 100644
--- a/drivers/event/slb/slb_evdev.c
+++ b/drivers/event/slb/slb_evdev.c
@@ -10,7 +10,6 @@
 #include <rte_bitops.h>
 #include <rte_cycles.h>
 #include <rte_malloc.h>
-#include <rte_ring_elem.h>
 #include <rte_errno.h>
 #include <rte_stdatomic.h>
 #include <eventdev_pmd.h>
@@ -38,6 +37,26 @@ slb_port_reset_history(struct slb_port *port)
 		SLB_PORT_HISTORY_FREE_END;
 	port->history_head = 1;
 	port->history_avail = SLB_PORT_HISTORY_MAX_TOKENS;
+	memset(port->history_active, 0, sizeof(port->history_active));
+}
+
+/* Drop a port's references and per-port atomic rings from all queues */
+static void
+slb_port_drop_from_queues(struct slb_evdev *slb, uint16_t port_id)
+{
+	for (int q = 0; q < SLB_MAX_QUEUES; q++) {
+		struct slb_queue *queue = &slb->queues[q];
+
+		if (!(queue->serving_ports_mask & RTE_BIT64(port_id)))
+			continue;
+		queue->serving_ports_mask &= ~RTE_BIT64(port_id);
+		queue->num_serving_ports =
+			rte_popcount64(queue->serving_ports_mask);
+		if (queue->per_port_rings[port_id] != NULL) {
+			rte_event_ring_free(queue->per_port_rings[port_id]);
+			queue->per_port_rings[port_id] = NULL;
+		}
+	}
 }
 
 /* Setup Eventdev port. Reset all mapped queues and history tracking */
@@ -53,6 +72,9 @@ slb_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 
 	port = &slb->ports[port_id];
 
+	/* Drop this port from all queues before resetting port state */
+	slb_port_drop_from_queues(slb, port_id);
+
 	implicit_release =
 	    !(conf->event_port_cfg & RTE_EVENT_PORT_CFG_DISABLE_IMPL_REL);
 
@@ -74,17 +96,11 @@ slb_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 		.is_single_linked = conf->event_port_cfg &
 				   RTE_EVENT_PORT_CFG_SINGLE_LINK,
 		.inflight_credits = 0,
-		.credits_drained = false,
-		.total_dequeues = 0,
-		.empty_dequeues = 0,
 		.pending_releases = 0,
-		.is_loaded = false,
 		.single_linked_q = NULL,
 		.single_linked_ring = NULL,
-		.flow_migrations = 0,
 		.migrations_in = 0,
 		.migrations_out = 0,
-		.last_migrated_time = 0,
 	};
 
 	dev->data->ports[port_id] = port;
@@ -121,8 +137,21 @@ slb_port_def_conf(struct rte_eventdev *dev,
 }
 
 static void
-slb_port_release(void *p __rte_unused)
+slb_port_release(void *p)
 {
+	struct slb_port *port = p;
+
+	if (port == NULL || port->slb == NULL)
+		return;
+
+	slb_port_drop_from_queues(port->slb, port->id);
+	port->single_linked_q = NULL;
+	port->single_linked_ring = NULL;
+	for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
+		port->next_q[pr] = 0;
+		port->num_q[pr] = 0;
+		memset(port->q_entries[pr], 0, sizeof(port->q_entries[pr]));
+	}
 }
 
 static void
@@ -160,7 +189,7 @@ slb_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 	struct slb_queue *queue = &slb->queues[queue_id];
 
 	/* Unlink any port references before freeing queue rings */
-	for (int i = 0; i < slb->num_ports; i++) {
+	for (int i = 0; i < SLB_MAX_PORTS; i++) {
 		struct slb_port *port = &slb->ports[i];
 
 		if (port->single_linked_q == queue) {
@@ -186,6 +215,8 @@ slb_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 	if (queue->reorder_buffer) {
 		rte_free(queue->reorder_buffer);
 		queue->reorder_buffer = NULL;
+		queue->reorder_size = 0;
+		queue->reorder_mask = 0;
 	}
 	if (queue->q_ring) {
 		rte_event_ring_free(queue->q_ring);
@@ -214,12 +245,14 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	uint32_t q_size = (slb->max_inflight > 0) ?
 			  (uint32_t)slb->max_inflight : SLB_IN_RING_SIZE;
 
+	if (conf->event_queue_cfg & RTE_EVENT_QUEUE_CFG_ALL_TYPES) {
+		SLB_LOG_LINE(ERR, "RTE_EVENT_QUEUE_CFG_ALL_TYPES is not supported");
+		return -ENOTSUP;
+	}
+
 	/* Release existing queue resources if reconfiguring */
 	slb_queue_release(dev, queue_id);
 
-	snprintf(ring_name, sizeof(ring_name), "slb%d_q%u", dev->data->dev_id,
-		 queue_id);
-
 	if (conf->event_queue_cfg & RTE_EVENT_QUEUE_CFG_SINGLE_LINK) {
 		/* MP -> SC ring for single-link queues */
 		queue->is_single_link = true;
@@ -228,26 +261,33 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 		/* MP -> SC ring for atomic queues main ring */
 		queue->is_single_link = false;
 		ring_flags |= RING_F_SC_DEQ;
-	} else if (conf->schedule_type == RTE_SCHED_TYPE_PARALLEL ||
-		   conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
-		/* MP -> MC ring for parallel or ordered queues */
+	} else if (conf->schedule_type == RTE_SCHED_TYPE_PARALLEL) {
+		/* MP -> MC ring for parallel queues */
+		queue->is_single_link = false;
+	} else if (conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
+		/* MP -> MC HTS ring for ordered queues so dequeue peek
+		 * serializes ord_deq_seq assignment across consumers.
+		 */
 		queue->is_single_link = false;
+		ring_flags |= RING_F_MC_HTS_DEQ;
 	} else {
-		SLB_LOG_DP_LINE(ERR, "Unsupported schedule_type %u",
-				conf->schedule_type);
+		SLB_LOG_LINE(ERR, "Unsupported schedule_type %u",
+			     conf->schedule_type);
 		return -ENOTSUP;
 	}
 
-	ring = rte_event_ring_create(ring_name, q_size, dev->data->socket_id,
-				     ring_flags);
-	if (ring == NULL)
-		return -ENOMEM;
-
-	queue->q_ring = ring;
 	queue->schedule_type = conf->schedule_type;
 	queue->serving_ports_mask = 0;
 	queue->num_serving_ports = 0;
 
+	snprintf(ring_name, sizeof(ring_name), "slb%d_q%u",
+		 dev->data->dev_id, queue_id);
+	ring = rte_event_ring_create(ring_name, q_size,
+				     dev->data->socket_id, ring_flags);
+	if (ring == NULL)
+		return -ENOMEM;
+	queue->q_ring = ring;
+
 	/* Atomic queue state allocation */
 	if (!queue->is_single_link &&
 	    conf->schedule_type == RTE_SCHED_TYPE_ATOMIC) {
@@ -267,8 +307,11 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 				-1, rte_memory_order_relaxed);
 		queue->atomic_state->next_port_rr = 0;
 		rte_spinlock_init(&queue->atomic_state->refill_lock);
-		queue->atomic_state->hold_count = 0;
-		queue->atomic_state->migration.in_progress = false;
+		rte_atomic_store_explicit(&queue->atomic_state->hold_count, 0,
+					  rte_memory_order_relaxed);
+		rte_atomic_store_explicit(
+			&queue->atomic_state->migration.in_progress, false,
+			rte_memory_order_relaxed);
 		queue->atomic_state->migrations_count = 0;
 		memset(queue->atomic_state->port_stats, 0,
 		       sizeof(queue->atomic_state->port_stats));
@@ -281,17 +324,24 @@ slb_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 	/* Ordered queue reorder buffer allocation */
 	if (!queue->is_single_link &&
 	    conf->schedule_type == RTE_SCHED_TYPE_ORDERED) {
+		uint32_t ring_sz = rte_ring_get_size(&queue->q_ring->r);
+
 		queue->reorder_buffer = rte_zmalloc_socket("slb_reorder_buf",
-			sizeof(struct slb_reorder_entry) * ring->r.size,
+			sizeof(struct slb_reorder_entry) * ring_sz,
 			RTE_CACHE_LINE_SIZE, dev->data->socket_id);
 		if (queue->reorder_buffer == NULL) {
 			slb_queue_release(dev, queue_id);
 			return -ENOMEM;
 		}
+		queue->reorder_size = ring_sz;
+		queue->reorder_mask = ring_sz - 1;
 		queue->reorder_drain_idx = 0;
+		queue->ord_deq_seq = 0;
 		rte_spinlock_init(&queue->reorder_lock);
 	} else {
 		queue->reorder_buffer = NULL;
+		queue->reorder_size = 0;
+		queue->reorder_mask = 0;
 	}
 
 	return 0;
@@ -319,6 +369,11 @@ slb_port_link_one(struct slb_port *port, struct slb_queue *queue,
 	uint16_t slot;
 	int prio;
 
+	if (queue->q_ring == NULL) {
+		rte_errno = EINVAL;
+		return -EINVAL;
+	}
+
 	if (port->is_single_linked) {
 		/* Only a single-link queue can be linked to a single-linked port */
 		if (!queue->is_single_link) {
@@ -351,13 +406,21 @@ slb_port_link_one(struct slb_port *port, struct slb_queue *queue,
 		else
 			prio = SLB_MAX_PRIORITIES - 1;
 
-		/* Check if queue is already mapped to this port at requested priority */
+		/* If queue is already linked to this port, update its priority */
 		for (int pr = 0; pr < SLB_MAX_PRIORITIES; pr++) {
-			if (slb_port_find_queue_slot(port, pr, qid) >= 0) {
+			int existing = slb_port_find_queue_slot(port, pr, qid);
+
+			if (existing >= 0) {
 				if (pr == prio)
 					return 0;
-				rte_errno = EINVAL;
-				return -EINVAL;
+				if (port->num_q[prio] >=
+				    SLB_PORT_MAX_Q_MAP_PER_PRIO) {
+					rte_errno = ENOSPC;
+					return -ENOSPC;
+				}
+				slb_port_unlink_queue_from_prio(port, pr,
+								existing);
+				break;
 			}
 		}
 
@@ -391,9 +454,7 @@ slb_port_link_one(struct slb_port *port, struct slb_queue *queue,
 
 		dq_ring = (queue->schedule_type == RTE_SCHED_TYPE_ATOMIC) ?
 			  queue->per_port_rings[port->id] : queue->q_ring;
-
 		port->q_entries[prio][slot].dq_ring = dq_ring;
-		port->q_entries[prio][slot].queue = queue;
 		port->q_entries[prio][slot].queue_id = qid;
 		port->q_entries[prio][slot].schedule_type = queue->schedule_type;
 		port->num_q[prio]++;
@@ -412,12 +473,11 @@ slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 	bool found = false;
 
 	if (port->is_single_linked) {
-		if (port->single_linked_q != queue) {
-			rte_errno = EINVAL;
-			return -EINVAL;
+		if (port->single_linked_q == queue) {
+			port->single_linked_q = NULL;
+			port->single_linked_ring = NULL;
+			found = true;
 		}
-		port->single_linked_q = NULL;
-		port->single_linked_ring = NULL;
 	} else { /* Unlink queue by finding its slot */
 		for (int prio = 0; prio < SLB_MAX_PRIORITIES; prio++) {
 			int s = slb_port_find_queue_slot(port, prio, qid);
@@ -428,20 +488,20 @@ slb_port_unlink_one(struct slb_port *port, struct slb_queue *queue, uint8_t qid)
 				break;
 			}
 		}
-		if (!found) { /* No link found */
-			rte_errno = EINVAL;
-			return -EINVAL;
-		}
+	}
 
-		/* For atomic queues, free the per-port ring if it exists */
-		if (queue->schedule_type == RTE_SCHED_TYPE_ATOMIC &&
-		    queue->per_port_rings[port->id] != NULL) {
-			rte_event_ring_free(queue->per_port_rings[port->id]);
-			queue->per_port_rings[port->id] = NULL;
-		}
+	if (!found)
+		return 0;
+
+	/* For atomic queues, free the per-port ring if it exists */
+	if (!port->is_single_linked &&
+	    queue->schedule_type == RTE_SCHED_TYPE_ATOMIC &&
+	    queue->per_port_rings[port->id] != NULL) {
+		rte_event_ring_free(queue->per_port_rings[port->id]);
+		queue->per_port_rings[port->id] = NULL;
 	}
 
-	queue->serving_ports_mask &= ~(1ULL << port->id);
+	queue->serving_ports_mask &= ~RTE_BIT64(port->id);
 	queue->num_serving_ports = rte_popcount64(queue->serving_ports_mask);
 	return 0;
 }
@@ -524,50 +584,49 @@ slb_configure(const struct rte_eventdev *dev)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 	const struct rte_event_dev_config *conf = &dev->data->dev_conf;
-	int32_t min_max_in_flight;
 
-	if (conf->nb_events_limit <= 0 ||
+	if (conf->nb_events_limit < SLB_MIN_EVENTS ||
 	    conf->nb_events_limit > SLB_MAX_EVENTS) {
-		SLB_LOG_DP_LINE(INFO,
-			"nb_events_limit (%d) invalid, max is %d",
-			conf->nb_events_limit, SLB_MAX_EVENTS);
+		SLB_LOG_LINE(ERR,
+			"nb_events_limit (%d) invalid, valid range is [%d, %d]",
+			conf->nb_events_limit, SLB_MIN_EVENTS, SLB_MAX_EVENTS);
+		slb->num_ports = 0;
+		slb->num_queues = 0;
 		return -EINVAL;
 	}
 
 	/* Validate max event ports and queues that SLB can support */
 	if (conf->nb_event_ports == 0 ||
 	    conf->nb_event_ports > SLB_MAX_PORTS) {
-		SLB_LOG_DP_LINE(INFO,
+		SLB_LOG_LINE(ERR,
 			"nb_event_ports (%u) invalid, max is %d",
 			conf->nb_event_ports, SLB_MAX_PORTS);
+		slb->num_ports = 0;
+		slb->num_queues = 0;
 		return -EINVAL;
 	}
 
 	if (conf->nb_event_queues == 0 ||
 	    conf->nb_event_queues > SLB_MAX_QUEUES) {
-		SLB_LOG_DP_LINE(INFO,
+		SLB_LOG_LINE(ERR,
 			"nb_event_queues (%u) invalid, max is %d",
 			conf->nb_event_queues, SLB_MAX_QUEUES);
+		slb->num_ports = 0;
+		slb->num_queues = 0;
 		return -EINVAL;
 	}
 
 	slb->num_ports = conf->nb_event_ports;
 	slb->num_queues = conf->nb_event_queues;
 
-	/* Size per-port credit loan from nb_events_limit and nb_event_ports
-	 * so cached credits across all ports can never starve the pool.
+	/* Size per-port credit loan so that even if every port caches up to
+	 * (2 * credit_loan - 1) credits, at least half of nb_events_limit
+	 * remains available in the global pool.
 	 */
-	slb->credit_loan = RTE_MIN(SLB_MIN_CREDIT_LOAN,
+	slb->credit_loan = RTE_MIN(SLB_MAX_CREDIT_LOAN,
 		RTE_MAX(1, conf->nb_events_limit /
-			(2 * (int32_t)conf->nb_event_ports)));
-
-	/* Compute minimum credits required to avoid deadlock */
-	min_max_in_flight = (int32_t)conf->nb_event_ports * SLB_PORT_MAX_CREDITS;
-	if (min_max_in_flight > SLB_MAX_EVENTS)
-		min_max_in_flight = SLB_MAX_EVENTS;
-
-	/* Set credit pool size to max of nb_events_limit and minimum required to avoid deadlock */
-	slb->max_inflight = RTE_MAX(conf->nb_events_limit, min_max_in_flight);
+			   (4 * (int32_t)conf->nb_event_ports)));
+	slb->max_inflight = conf->nb_events_limit;
 	slb->migration_cooldown_cycles =
 		((uint64_t)rte_get_timer_hz() * SLB_MIGRATION_COOLDOWN_MS) / 1000;
 	return 0;
@@ -579,15 +638,32 @@ slb_start(struct rte_eventdev *dev)
 {
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 
+	/* Make sure all configured ports are set up */
+	for (int i = 0; i < slb->num_ports; i++) {
+		if (dev->data->ports[i] == NULL) {
+			SLB_LOG_LINE(ERR, "Port %d is not configured", i);
+			return -ESTALE;
+		}
+	}
+
 	/* Make sure all queues are set up and have at least one linked port */
 	for (int i = 0; i < slb->num_queues; i++) {
-		if (slb->queues[i].q_ring == NULL ||
-		    slb->queues[i].serving_ports_mask == 0) {
-			SLB_LOG_DP_LINE(ERR,
+		struct slb_queue *q = &slb->queues[i];
+		unsigned int cap;
+
+		if (q->q_ring == NULL || q->serving_ports_mask == 0) {
+			SLB_LOG_LINE(ERR,
 				"Queue %d is not configured or has no linked ports",
 				i);
 			return -ENOLINK;
 		}
+		cap = rte_event_ring_get_capacity(q->q_ring);
+		if (cap < (unsigned int)slb->max_inflight) {
+			SLB_LOG_LINE(ERR,
+				"Queue %d ring capacity (%u) is less than max_inflight (%d)",
+				i, cap, slb->max_inflight);
+			return -EINVAL;
+		}
 	}
 
 	/* No events in flight */
@@ -598,7 +674,6 @@ slb_start(struct rte_eventdev *dev)
 	for (int i = 0; i < slb->num_ports; i++) {
 		struct slb_port *port = &slb->ports[i];
 		port->inflight_credits = 0;
-		port->credits_drained = false;
 		for (int p = 0; p < SLB_MAX_PRIORITIES; p++)
 			port->next_q[p] = 0;
 	}
@@ -621,7 +696,6 @@ slb_drain_ring(uint8_t dev_id, struct rte_event_ring *ring,
 		if (flush != NULL)
 			flush(dev_id, ev, flush_arg);
 	}
-	rte_ring_reset(&ring->r);
 }
 
 /* Stop the event device */
@@ -641,14 +715,20 @@ slb_stop(struct rte_eventdev *dev)
 			struct slb_atomic_state *astate = q->atomic_state;
 
 			/* Call user callback for each held event */
-			for (uint32_t h = 0; h < astate->hold_count; h++) {
+			uint32_t hold_cnt = rte_atomic_load_explicit(
+				&astate->hold_count, rte_memory_order_relaxed);
+
+			for (uint32_t h = 0; h < hold_cnt; h++) {
 				if (flush != NULL)
 					flush(dev_id, astate->hold_buffer[h],
 					      flush_arg);
 			}
-			astate->hold_count = 0;
+			rte_atomic_store_explicit(&astate->hold_count, 0,
+						  rte_memory_order_relaxed);
 			astate->next_port_rr = 0;
-			astate->migration.in_progress = false;
+			rte_atomic_store_explicit(
+				&astate->migration.in_progress, false,
+				rte_memory_order_relaxed);
 
 			/* Reset flow to port mapping */
 			for (int f = 0; f < SLB_ATOMIC_FLOWS; f++) {
@@ -669,8 +749,8 @@ slb_stop(struct rte_eventdev *dev)
 						       flush, flush_arg);
 			}
 		} else if (q->schedule_type == RTE_SCHED_TYPE_ORDERED &&
-			   q->reorder_buffer != NULL && q->q_ring != NULL) {
-			for (uint32_t s = 0; s < q->q_ring->r.size; s++) {
+			   q->reorder_buffer != NULL) {
+			for (uint32_t s = 0; s < q->reorder_size; s++) {
 				uint8_t st = rte_atomic_load_explicit(
 					&q->reorder_buffer[s].state,
 					rte_memory_order_relaxed);
@@ -686,6 +766,7 @@ slb_stop(struct rte_eventdev *dev)
 					rte_memory_order_release);
 			}
 			q->reorder_drain_idx = 0;
+			q->ord_deq_seq = 0;
 		}
 
 		if (q->q_ring != NULL)
@@ -696,10 +777,7 @@ slb_stop(struct rte_eventdev *dev)
 	for (int i = 0; i < slb->num_ports; i++) {
 		struct slb_port *port = &slb->ports[i];
 		port->inflight_credits = 0;
-		port->credits_drained = false;
 		port->pending_releases = 0;
-		port->is_loaded = false;
-		port->last_migrated_time = 0;
 		slb_port_reset_history(port);
 		for (int p = 0; p < SLB_MAX_PRIORITIES; p++)
 			port->next_q[p] = 0;
@@ -717,9 +795,12 @@ slb_close(struct rte_eventdev *dev)
 	struct slb_evdev *slb = slb_pmd_priv(dev);
 
 	/* Release all resources acquired by the queues */
-	for (int i = 0; i < slb->num_queues; i++)
+	for (int i = 0; i < SLB_MAX_QUEUES; i++)
 		slb_queue_release(dev, i);
 
+	slb->num_queues = 0;
+	slb->num_ports = 0;
+
 	return 0;
 }
 
@@ -732,9 +813,6 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 	uint64_t total_mig_in = 0, total_mig_out = 0;
 	int i;
 
-	if (dev == NULL || f == NULL)
-		return;
-
 	pool_on_loan = rte_atomic_load_explicit(&slb->credits_on_loan,
 						rte_memory_order_relaxed);
 	pool_avail = slb->max_inflight - pool_on_loan;
@@ -748,14 +826,18 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 	fprintf(f, "\n  PORT FLOW MIGRATION COUNTERS:\n");
 	for (i = 0; i < slb->num_ports; i++) {
 		struct slb_port *p = &slb->ports[i];
+		uint64_t mig_in = rte_atomic_load_explicit(
+			&p->migrations_in, rte_memory_order_relaxed);
+		uint64_t mig_out = rte_atomic_load_explicit(
+			&p->migrations_out, rte_memory_order_relaxed);
 
-		total_mig_in += p->migrations_in;
-		total_mig_out += p->migrations_out;
+		total_mig_in += mig_in;
+		total_mig_out += mig_out;
 		fprintf(f,
 			"    Port %2u: Migrated-In: %6" PRIu64
 			" | Migrated-Out: %6" PRIu64 " | Net: %+5" PRId64 "\n",
-			i, p->migrations_in, p->migrations_out,
-			(int64_t)p->migrations_in - (int64_t)p->migrations_out);
+			i, mig_in, mig_out,
+			(int64_t)mig_in - (int64_t)mig_out);
 	}
 	fprintf(f, "    Total Flow Migrations: IN=%" PRIu64 ", OUT=%" PRIu64 "\n",
 		total_mig_in, total_mig_out);
@@ -763,13 +845,17 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 	fprintf(f, "\n  PORT STATISTICS & QUEUE LINKAGES:\n");
 	for (i = 0; i < slb->num_ports; i++) {
 		struct slb_port *p = &slb->ports[i];
+		uint64_t mig_in = rte_atomic_load_explicit(
+			&p->migrations_in, rte_memory_order_relaxed);
+		uint64_t mig_out = rte_atomic_load_explicit(
+			&p->migrations_out, rte_memory_order_relaxed);
 		int linked_count = 0;
 
 		fprintf(f,
-			"    Port %2u (credits=%3d, loaded=%d"
+			"    Port %2u (credits=%3d"
 			", mig_in=%" PRIu64 ", mig_out=%" PRIu64 "): ",
-			i, p->inflight_credits, p->is_loaded,
-			p->migrations_in, p->migrations_out);
+			i, p->inflight_credits,
+			mig_in, mig_out);
 
 		if (p->is_single_linked) {
 			if (p->single_linked_q) {
@@ -828,8 +914,12 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 					"      Atomic State: total_migrations=%" PRIu64
 					", hold_count=%u\n",
 					q->atomic_state->migrations_count,
-					q->atomic_state->hold_count);
-				if (q->atomic_state->migration.in_progress) {
+					rte_atomic_load_explicit(
+						&q->atomic_state->hold_count,
+						rte_memory_order_relaxed));
+				if (rte_atomic_load_explicit(
+					&q->atomic_state->migration.in_progress,
+					rte_memory_order_relaxed)) {
 					fprintf(f,
 						"      MIGRATION IN PROGRESS: from port %u, flow_idx=%u\n",
 						q->atomic_state->migration.port_id,
@@ -842,14 +932,17 @@ slb_dump(struct rte_eventdev *dev, FILE *f)
 
 						fprintf(f,
 							"      Per-port ring %d: %u events"
-							" (load_counter=%u, flows=%u,"
+							" (load_counter=%u, loaded=%d, flows=%u,"
 							" enq=%" PRIu64 ", ret=%" PRIu64 ")\n",
 							j,
 							rte_event_ring_count(q->per_port_rings[j]),
 							ps->load_counter,
+							ps->is_loaded,
 							ps->flow_count,
 							ps->q_enqueued,
-							ps->q_returned);
+							rte_atomic_load_explicit(
+								&ps->q_returned,
+								rte_memory_order_relaxed));
 					}
 				}
 			}
diff --git a/drivers/event/slb/slb_evdev.h b/drivers/event/slb/slb_evdev.h
index 6b61144573..2ad55cf050 100644
--- a/drivers/event/slb/slb_evdev.h
+++ b/drivers/event/slb/slb_evdev.h
@@ -6,11 +6,12 @@
 #ifndef _SLB_EVDEV_H_
 #define _SLB_EVDEV_H_
 
+#include <assert.h>
+#include <stdalign.h>
 #include <stdbool.h>
 #include <stdlib.h>
 #include <rte_common.h>
 #include <rte_bitops.h>
-#include <rte_bitset.h>
 #include <rte_event_ring.h>
 #include <rte_eventdev.h>
 #include <rte_spinlock.h>
@@ -23,13 +24,11 @@
 #define SLB_MAX_PORT_ENQUEUE_DEPTH (128u)
 
 #define SLB_MAX_QUEUES (64)
+#define SLB_MIN_EVENTS (1024)
 #define SLB_MAX_EVENTS (16384)
 #define SLB_MAX_FLOWS_BITS (16)
 #define SLB_MAX_FLOWS (1 << (SLB_MAX_FLOWS_BITS))
-#define SLB_MAX_FLOWS_MASK (SLB_MAX_FLOWS - 1)
-#define SLB_MIN_CREDIT_LOAN (256)
-#define SLB_PORT_MAX_CREDITS (2 * SLB_MIN_CREDIT_LOAN)
-#define SLB_PORT_MIN_CREDITS (SLB_MIN_CREDIT_LOAN)
+#define SLB_MAX_CREDIT_LOAN (256)
 #define SLB_IN_RING_SIZE (SLB_MAX_EVENTS)
 
 /* Maximum number of queues that can be linked to a port per priority */
@@ -38,9 +37,6 @@
 /* Number of priority levels supported by SLB. Currently fixed to 2 */
 #define SLB_MAX_PRIORITIES 2
 
-/* Total max mapping slots (per-prio * priorities) */
-#define SLB_PORT_MAX_Q_MAP (SLB_PORT_MAX_Q_MAP_PER_PRIO * SLB_MAX_PRIORITIES)
-
 extern int event_slb_logtype;
 #define RTE_LOGTYPE_EVENT_SLB event_slb_logtype
 #define SLB_LOG_LINE(level, ...) \
@@ -54,25 +50,22 @@ extern int event_slb_logtype;
 
 struct slb_queue;
 
-/* Pre-resolved queue dequeue entry for core-local port access */
+/* Pre-resolved queue dequeue entry for core-local port access (16 bytes) */
 struct slb_port_q_entry {
 	struct rte_event_ring *dq_ring;
-	struct slb_queue *queue;
 	uint8_t queue_id;
 	uint8_t schedule_type;
-	uint8_t pad[6];
 };
 
 #define SLB_PORT_HISTORY_SIZE 256
+#define SLB_PORT_HISTORY_WORDS (SLB_PORT_HISTORY_SIZE / 64)
 #define SLB_PORT_HISTORY_MAX_TOKENS (SLB_PORT_HISTORY_SIZE - 1)
 #define SLB_PORT_HISTORY_FREE_END 0xFFFF
 
 struct slb_history_entry {
-	uint32_t flow_id;
 	uint16_t seq_slot;
 	uint16_t next_free;
 	uint8_t orig_queue_id;
-	uint8_t enq_port_id;
 	uint8_t sched_type;
 	bool active;
 };
@@ -88,8 +81,8 @@ struct slb_reorder_entry {
 	RTE_ATOMIC(uint8_t) state;
 };
 
-#define SLB_ATOMIC_FLOWS 2048
-#define SLB_ATOMIC_FLOWS_MASK (SLB_ATOMIC_FLOWS - 1)
+#define SLB_ATOMIC_FLOWS_BITS 11
+#define SLB_ATOMIC_FLOWS (1 << SLB_ATOMIC_FLOWS_BITS)
 #define SLB_HOLD_BUFFER_SIZE (SLB_MAX_PORT_DEQUEUE_DEPTH * 64)
 #define SLB_HOLD_BUFFER_REFILL_HEADROOM 3
 #define SLB_MIGRATION_LOAD_THRESHOLD 16
@@ -110,12 +103,16 @@ struct __rte_cache_aligned slb_atomic_port_stats {
 	uint32_t load_counter; /* Incremented when full, decremented when space available */
 	uint32_t flow_count;   /* Number of active flows mapped to this port */
 	uint64_t q_enqueued;   /* Events scheduled into this port's atomic port-Q */
-	uint64_t q_returned;   /* Events returned (FORWARD/RELEASE) by this port */
+	uint64_t last_migrated_time;
+	bool is_loaded;
+	/* Separate cache line to avoid false sharing with refill writes to q_enqueued */
+	alignas(RTE_CACHE_LINE_SIZE)
+	RTE_ATOMIC(uint64_t) q_returned; /* Events returned (FORWARD/RELEASE) by this port */
 };
 
 /* Active migration state for an atomic queue */
 struct slb_migration_state {
-	bool in_progress;
+	RTE_ATOMIC(bool) in_progress;
 	uint8_t port_id;       /* Source port being drained */
 	uint32_t flow_idx;     /* Flow hash index being migrated */
 };
@@ -125,7 +122,7 @@ struct slb_atomic_state {
 	struct slb_flow_map flow_map;
 	uint32_t next_port_rr;
 	rte_spinlock_t refill_lock;
-	uint32_t hold_count;
+	RTE_ATOMIC(uint32_t) hold_count;
 	struct slb_migration_state migration;
 	uint64_t migrations_count;
 	uint64_t flow_last_migrated[SLB_ATOMIC_FLOWS];
@@ -145,39 +142,34 @@ struct __rte_cache_aligned slb_port {
 	int32_t new_event_threshold;
 	uint16_t num_q[SLB_MAX_PRIORITIES];
 	uint16_t next_q[SLB_MAX_PRIORITIES];
+	uint16_t dequeue_depth;
+	uint16_t enqueue_depth;
 	bool is_single_linked;
 	bool implicit_release;
-	bool credits_drained;
-	bool is_loaded; /* Port marked loaded for atomic flow migration */
-	uint8_t pad_port[4];
+	uint8_t pad_port[2];
 	struct rte_event_ring *single_linked_ring;
 	struct slb_evdev *slb;
 
-	/* --- Cachelines 1..6: Pre-resolved queue mappings for dequeue --- */
+	/* --- Pre-resolved queue mappings for dequeue (16 B/entry, 4/cacheline) --- */
 	alignas(RTE_CACHE_LINE_SIZE)
 	struct slb_port_q_entry q_entries[SLB_MAX_PRIORITIES][SLB_PORT_MAX_Q_MAP_PER_PRIO];
 
-	/* --- Cachelines 7+: Per-port history buffer --- */
+	/* --- Per-port history active bitmap and buffer --- */
 	alignas(RTE_CACHE_LINE_SIZE)
+	uint64_t history_active[SLB_PORT_HISTORY_WORDS];
 	struct slb_history_entry history[SLB_PORT_HISTORY_SIZE];
 
 	/* --- Cold Section: Statistics counters and config --- */
 	alignas(RTE_CACHE_LINE_SIZE)
-	uint16_t dequeue_depth;
-	uint16_t enqueue_depth;
 	struct slb_queue *single_linked_q;
-	uint64_t flow_migrations;
-	uint64_t migrations_in;
-	uint64_t migrations_out;
-	uint64_t last_migrated_time;
+	RTE_ATOMIC(uint64_t) migrations_in;
+	RTE_ATOMIC(uint64_t) migrations_out;
 	uint64_t enqueue_calls;
 	uint64_t new_enqueued;
 	uint64_t forward_enqueued;
 	uint64_t release_enqueued;
 	uint64_t dequeue_calls;
 	uint64_t dequeued;
-	uint64_t empty_dequeues;
-	uint64_t total_dequeues;
 	uint64_t queue_enqueued[SLB_MAX_QUEUES];
 	uint64_t queue_dequeued[SLB_MAX_QUEUES];
 };
@@ -194,13 +186,21 @@ struct slb_queue {
 	struct slb_atomic_state *atomic_state;
 	/* For ordered queues (dynamically allocated) */
 	struct slb_reorder_entry *reorder_buffer;
+	uint32_t reorder_size;
+	uint32_t reorder_mask;
+
+	/* Drainer state (serialized by reorder_lock) */
+	alignas(RTE_CACHE_LINE_SIZE) rte_spinlock_t reorder_lock;
 	uint32_t reorder_drain_idx;
-	rte_spinlock_t reorder_lock;
+
+	/* Consumer sequence counter (serialized by RING_F_MC_HTS_DEQ peek) */
+	alignas(RTE_CACHE_LINE_SIZE) uint32_t ord_deq_seq;
 };
 
 /* Limited by the size of 64-bit port and queue bitmasks */
 static_assert(SLB_MAX_PORTS <= 64, "Max compile-time port count exceeded");
 static_assert(SLB_MAX_QUEUES <= 64, "Max compile-time queue count exceeded");
+static_assert(SLB_MAX_EVENTS <= 65535, "SLB_MAX_EVENTS exceeds uint16_t seq_slot");
 
 struct slb_evdev {
 	struct rte_eventdev_data *data;
@@ -320,12 +320,12 @@ slb_port_queue_enqueue_stats(struct slb_port *source_port, uint8_t queue_id)
 
 /* Port->queue dequeue statistics */
 static inline void
-slb_port_queue_dequeued_stats(struct slb_port *source_port, uint8_t queue_id, uint16_t deq)
+slb_port_queue_dequeued_stats(struct slb_port *source_port, uint8_t queue_id,
+								uint16_t deq)
 {
 	source_port->queue_dequeued[queue_id] += deq;
 }
 
-
 /* Port->queue enqueue statistics */
 static inline void
 slb_port_queue_enqueue_burst_stats(struct slb_port *source_port,
diff --git a/drivers/event/slb/slb_event.c b/drivers/event/slb/slb_event.c
index d57c0ea1a8..bbf3025618 100644
--- a/drivers/event/slb/slb_event.c
+++ b/drivers/event/slb/slb_event.c
@@ -10,7 +10,7 @@
 #include <rte_bitops.h>
 #include <rte_cycles.h>
 #include <rte_errno.h>
-#include <rte_ring_elem.h>
+#include <rte_memcpy.h>
 #include <rte_stdatomic.h>
 
 #include "slb_evdev.h"
@@ -30,6 +30,9 @@ slb_reorder_drain(struct slb_evdev *slb, struct slb_port *port,
 	int32_t released_credits = 0;
 
 retry:
+	/* Ensure prior state store is visible before trylock acquire */
+	rte_atomic_thread_fence(rte_memory_order_seq_cst);
+
 	/* Only one thread can drain the reorder buffer at a time */
 	if (!rte_spinlock_trylock(&queue->reorder_lock)) {
 		if (released_credits > 0)
@@ -38,7 +41,7 @@ slb_reorder_drain(struct slb_evdev *slb, struct slb_port *port,
 	}
 
 	uint32_t drain_idx = queue->reorder_drain_idx;
-	uint32_t mask = queue->q_ring->r.mask;
+	uint32_t mask = queue->reorder_mask;
 	struct slb_reorder_entry *buf = queue->reorder_buffer;
 	uint8_t state;
 
@@ -76,7 +79,8 @@ slb_reorder_drain(struct slb_evdev *slb, struct slb_port *port,
 
 		/* Target queue is sized to max_inflight and can never be full */
 		uint16_t enq = rte_event_ring_enqueue_burst(
-			slb->queues[target_qid].q_ring, burst, burst_size, NULL);
+			slb->queues[target_qid].q_ring, burst, burst_size,
+			NULL);
 		RTE_ASSERT(enq == burst_size);
 	}
 
@@ -100,53 +104,57 @@ slb_reorder_drain(struct slb_evdev *slb, struct slb_port *port,
 static inline uint32_t
 slb_flow_hash(uint32_t flow_id)
 {
-	return (flow_id * 2654435761U) & SLB_ATOMIC_FLOWS_MASK;
+	return (flow_id * 2654435761U) >> (32 - SLB_ATOMIC_FLOWS_BITS);
 }
 
-/* Find the lightest flow on a given port to migrate */
+/* Find the lightest flow on a given port to migrate.
+ *
+ * When a heavy (elephant) flow shares a port with lighter (mouse) flows,
+ * migrating the elephant flow would move the congestion to the target port
+ * and cause the elephant flow to ping-pong across ports. Instead, SLB keeps
+ * the heavy flow pinned on its current core and offloads the lightest flows
+ * away from it, isolating the elephant flow on its own core while minimizing
+ * the number of held events that need to be remapped.
+ */
 static int32_t
 slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 			       uint64_t now, uint64_t cooldown_cycles)
 {
-	struct rte_event_ring *ering = queue->per_port_rings[port_id];
 	struct slb_atomic_state *astate = queue->atomic_state;
-	struct rte_ring *r;
-	uint32_t cons;
-	uint32_t prod;
-	uint32_t count;
 	uint16_t counts[SLB_ATOMIC_FLOWS];
 	int32_t best_flow_idx = -1;
 	uint32_t min_events = UINT32_MAX;
+	uint32_t active_flows = 0;
+	uint32_t hold_cnt;
 
-	if (unlikely(ering == NULL || astate == NULL))
+	if (unlikely(astate == NULL))
 		return -1;
 
 	if (astate->port_stats[port_id].flow_count <= 1)
 		return -1;
 
-	r = &ering->r;
-	cons = rte_atomic_load_explicit(&r->cons.tail, rte_memory_order_relaxed);
-	prod = rte_atomic_load_explicit(&r->prod.tail, rte_memory_order_relaxed);
-	count = prod - cons; /* Number of atomic events in the per port ring */
-
+	/* Count events buffered in hold_buffer for each flow on this port */
+	hold_cnt = rte_atomic_load_explicit(&astate->hold_count,
+					    rte_memory_order_relaxed);
 	memset(counts, 0, sizeof(counts));
-	if (count > 0) {
-		/* Skip over the ring header and point to events */
-		struct rte_event *ring_events = (struct rte_event *)(r + 1);
-
-		/* Count events for each flow in per port queue */
-		for (uint32_t i = 0; i < count; i++) {
-			uint32_t slot = (cons + i) & r->mask;
-			uint32_t f_idx = slb_flow_hash(ring_events[slot].flow_id);
+	for (uint32_t i = 0; i < hold_cnt; i++) {
+		if (astate->hold_ports[i] == port_id) {
+			uint32_t f_idx =
+				slb_flow_hash(astate->hold_buffer[i].flow_id);
 
 			counts[f_idx]++;
 		}
 	}
 
-	/* Find the flow with the minimum number of events */
+	/* Find the active flow (at least 1 held event) with the minimum count */
 	for (uint32_t f = 0; f < SLB_ATOMIC_FLOWS; f++) {
 		if (rte_atomic_load_explicit(&astate->flow_map.flows[f].port_id,
 					     rte_memory_order_relaxed) == (int32_t)port_id) {
+			if (counts[f] == 0)
+				continue;
+
+			active_flows++;
+
 			/* Skip flows that have been migrated recently */
 			if (astate->flow_last_migrated[f] != 0 &&
 			    now < astate->flow_last_migrated[f] + cooldown_cycles)
@@ -159,6 +167,10 @@ slb_find_lightest_flow_on_port(struct slb_queue *queue, uint8_t port_id,
 		}
 	}
 
+	/* Keep a lone active (elephant) flow pinned on its dedicated port */
+	if (active_flows <= 1)
+		return -1;
+
 	return best_flow_idx;
 }
 
@@ -179,11 +191,12 @@ slb_check_and_trigger_migration(struct slb_evdev *slb, struct slb_queue *queue,
 	if (pstats->load_counter < SLB_MIGRATION_LOAD_THRESHOLD)
 		return;
 
-	if (astate->migration.in_progress)
+	if (rte_atomic_load_explicit(&astate->migration.in_progress,
+				     rte_memory_order_relaxed))
 		return;
 
 	/* Already marked for migration */
-	if (slb->ports[full_port_id].is_loaded)
+	if (pstats->is_loaded)
 		return;
 
 	if (pstats->flow_count <= 1) /* Not enough flows to migrate */
@@ -192,26 +205,29 @@ slb_check_and_trigger_migration(struct slb_evdev *slb, struct slb_queue *queue,
 	now = rte_get_timer_cycles();
 
 	/* Port is still in cooldown period */
-	if (slb->ports[full_port_id].last_migrated_time != 0 &&
-	    now < slb->ports[full_port_id].last_migrated_time + cooldown_cycles)
+	if (pstats->last_migrated_time != 0 &&
+	    now < pstats->last_migrated_time + cooldown_cycles)
 		return;
 
-	/* Find flow to migrate*/
+	/* Find flow to migrate */
 	flow_to_migrate = slb_find_lightest_flow_on_port(
 		queue, full_port_id, now, cooldown_cycles);
-	if (flow_to_migrate < 0)
+	if (flow_to_migrate < 0) {
+		pstats->load_counter = 0;
 		return;
+	}
 
 	pstats->load_counter = 0;
-	slb->ports[full_port_id].is_loaded = true;
-	astate->migration.in_progress = true;
+	pstats->is_loaded = true;
+	rte_atomic_store_explicit(&astate->migration.in_progress, true,
+				  rte_memory_order_relaxed);
 	astate->migration.port_id = full_port_id;
 	astate->migration.flow_idx = (uint32_t)flow_to_migrate;
 }
 
 /* Find the target port (one with minimum flows) for flow migration */
 static inline int
-slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
+slb_find_migration_target_port(struct slb_queue *queue,
 			       struct slb_atomic_state *astate, uint8_t mig_port,
 			       uint64_t now, uint64_t cooldown_cycles)
 {
@@ -221,7 +237,7 @@ slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
 
 	while (temp_mask != 0) {
 		uint8_t cand_port = rte_ctz64(temp_mask);
-		struct slb_port *cp = &slb->ports[cand_port];
+		struct slb_atomic_port_stats *cp = &astate->port_stats[cand_port];
 
 		temp_mask &= ~(1ULL << cand_port);
 		if (cand_port == mig_port || cp->is_loaded)
@@ -229,12 +245,10 @@ slb_find_migration_target_port(struct slb_evdev *slb, struct slb_queue *queue,
 
 		if (cp->last_migrated_time == 0 ||
 		    now >= cp->last_migrated_time + cooldown_cycles) {
-			if ((int)astate->port_stats[cand_port].flow_count < min_flows) {
-				min_flows = (int)astate->port_stats[cand_port].flow_count;
+			if ((int)cp->flow_count < min_flows) {
+				min_flows = (int)cp->flow_count;
 				target_port = cand_port;
 			}
-		} else if (target_port == -1) {
-			target_port = cand_port;
 		}
 	}
 	return target_port;
@@ -252,7 +266,10 @@ slb_complete_flow_migration(struct slb_evdev *slb, struct slb_atomic_state *asta
 				  target_port, rte_memory_order_release);
 
 	/* Switch all events in hold buffer to the target port */
-	for (uint32_t h = 0; h < astate->hold_count; h++) {
+	uint32_t hold_cnt = rte_atomic_load_explicit(&astate->hold_count,
+						     rte_memory_order_relaxed);
+
+	for (uint32_t h = 0; h < hold_cnt; h++) {
 		if (astate->hold_ports[h] == mig_port &&
 		    slb_flow_hash(astate->hold_buffer[h].flow_id) == f_idx) {
 			astate->hold_ports[h] = (uint8_t)target_port;
@@ -261,8 +278,8 @@ slb_complete_flow_migration(struct slb_evdev *slb, struct slb_atomic_state *asta
 
 	/* Update migration timestamps */
 	astate->flow_last_migrated[f_idx] = now;
-	slb->ports[mig_port].last_migrated_time = now;
-	slb->ports[target_port].last_migrated_time = now;
+	astate->port_stats[mig_port].last_migrated_time = now;
+	astate->port_stats[target_port].last_migrated_time = now;
 
 	/* Update flow counts */
 	if (astate->port_stats[mig_port].flow_count > 0)
@@ -270,42 +287,52 @@ slb_complete_flow_migration(struct slb_evdev *slb, struct slb_atomic_state *asta
 	astate->port_stats[target_port].flow_count++;
 	astate->migrations_count++;
 
-	/* Update migration counters */
-	slb->ports[mig_port].flow_migrations++;
-	slb->ports[mig_port].migrations_out++;
-	slb->ports[target_port].migrations_in++;
+	/* Update per-port migration counters atomically across queues */
+	rte_atomic_fetch_add_explicit(&slb->ports[mig_port].migrations_out,
+				      1, rte_memory_order_relaxed);
+	rte_atomic_fetch_add_explicit(&slb->ports[target_port].migrations_in,
+				      1, rte_memory_order_relaxed);
 
 	/* Mark migration as complete */
 	astate->port_stats[mig_port].load_counter = 0;
-	slb->ports[mig_port].is_loaded = false;
-	astate->migration.in_progress = false;
+	astate->port_stats[mig_port].is_loaded = false;
+	rte_atomic_store_explicit(&astate->migration.in_progress, false,
+				  rte_memory_order_relaxed);
 }
 
 /* Assign a port to unmapped flow */
 static inline uint8_t
-slb_assign_unmapped_flow_port(struct slb_evdev *slb, struct slb_atomic_state *astate,
+slb_assign_unmapped_flow_port(struct slb_atomic_state *astate,
 			      uint64_t serving_mask, uint16_t num_serving_ports)
 {
-	uint32_t rr_counter = astate->next_port_rr++;
-	int port_offset = rr_counter % num_serving_ports; /* Pick next port */
+	uint32_t rr_counter;
+	int port_offset;
 	uint64_t temp_mask = serving_mask;
 	uint8_t assigned_port = 0;
 
+	if (unlikely(serving_mask == 0 || num_serving_ports == 0))
+		return 0;
+
+	rr_counter = astate->next_port_rr++;
+	port_offset = rr_counter % num_serving_ports; /* Pick next port */
+
 	/* Convert offset to port ID */
 	for (int j = 0; j <= port_offset; j++) {
+		if (unlikely(temp_mask == 0))
+			break;
 		assigned_port = rte_ctz64(temp_mask);
 		temp_mask &= (temp_mask - 1);
 	}
 
 	/* If next port in RR selection is loaded then find an unloaded port */
-	if (slb->ports[assigned_port].is_loaded) {
+	if (astate->port_stats[assigned_port].is_loaded) {
 		uint64_t cand_mask = serving_mask;
 
 		while (cand_mask != 0) {
 			uint8_t cp = rte_ctz64(cand_mask);
 
 			cand_mask &= (cand_mask - 1);
-			if (!slb->ports[cp].is_loaded) {
+			if (!astate->port_stats[cp].is_loaded) {
 				assigned_port = cp;
 				break;
 			}
@@ -328,25 +355,40 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 	struct slb_atomic_state *astate = queue->atomic_state;
 	uint64_t serving_mask;
 	uint16_t num_serving_ports;
+	uint32_t hold_cnt;
 
 	if (unlikely(astate == NULL))
 		return;
 
+	/* Fast relaxed pre-checks to avoid locked RMW and q_ring contention */
+	if (rte_spinlock_is_locked(&astate->refill_lock))
+		return;
+
+	if (rte_event_ring_count(queue->q_ring) == 0 &&
+	    rte_atomic_load_explicit(&astate->hold_count,
+				     rte_memory_order_relaxed) == 0 &&
+	    !rte_atomic_load_explicit(&astate->migration.in_progress,
+				      rte_memory_order_relaxed))
+		return;
+
 	/* Only one thread can refill at a time */
 	if (!rte_spinlock_trylock(&astate->refill_lock))
 		return;
 
 	/* 0. Handle migration in progress before hold buffer processing */
-	if (astate->migration.in_progress) {
+	if (rte_atomic_load_explicit(&astate->migration.in_progress,
+				     rte_memory_order_relaxed)) {
 		uint8_t mig_port = astate->migration.port_id;
 		uint64_t enq_cnt = astate->port_stats[mig_port].q_enqueued;
-		uint64_t ret_cnt = astate->port_stats[mig_port].q_returned;
+		uint64_t ret_cnt = rte_atomic_load_explicit(
+			&astate->port_stats[mig_port].q_returned,
+			rte_memory_order_acquire);
 
 		/* Check if it is safe to migrate. i.e. no pending events */
 		if (enq_cnt == ret_cnt) {
 			uint64_t now = rte_get_timer_cycles();
 			int target_port = slb_find_migration_target_port(
-				slb, queue, astate, mig_port, now,
+				queue, astate, mig_port, now,
 				slb->migration_cooldown_cycles);
 
 			if (target_port != -1)
@@ -354,20 +396,25 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 					slb, astate, mig_port, target_port, now);
 			else { /* If no suitable target port found, cancel migration */
 				astate->port_stats[mig_port].load_counter = 0;
-				slb->ports[mig_port].is_loaded = false;
-				astate->migration.in_progress = false;
+				astate->port_stats[mig_port].is_loaded = false;
+				rte_atomic_store_explicit(
+					&astate->migration.in_progress, false,
+					rte_memory_order_relaxed);
 			}
 		}
 	}
 
 	/* Add the migration port to the full ports mask to avoid scheduling events to it */
-	if (astate->migration.in_progress)
+	if (rte_atomic_load_explicit(&astate->migration.in_progress,
+				     rte_memory_order_relaxed))
 		full_ports_mask |= (1ULL << astate->migration.port_id);
 
 	/* 1. Process Hold Buffer events */
-	if (astate->hold_count > 0) {
+	hold_cnt = rte_atomic_load_explicit(&astate->hold_count,
+					    rte_memory_order_relaxed);
+	if (hold_cnt > 0) {
 		uint32_t retained = 0;
-		uint32_t count = astate->hold_count;
+		uint32_t count = hold_cnt;
 		uint32_t h_idx = 0;
 
 		while (h_idx < count) {
@@ -429,11 +476,13 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 			h_idx += burst_len;
 		}
 
-		astate->hold_count = retained;
+		hold_cnt = retained;
+		rte_atomic_store_explicit(&astate->hold_count, hold_cnt,
+					  rte_memory_order_relaxed);
 		/* Return without pulling events from main atomic queue
 		 * if hold buffer does not have enough free space.
 		 */
-		if (SLB_HOLD_BUFFER_SIZE - astate->hold_count <
+		if (SLB_HOLD_BUFFER_SIZE - hold_cnt <
 		    SLB_HOLD_BUFFER_REFILL_HEADROOM * RTE_DIM(rcv_events)) {
 			rte_spinlock_unlock(&astate->refill_lock);
 			return;
@@ -442,10 +491,14 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 
 	/* 2. Dequeue events from main atomic queue in batches */
 	serving_mask = queue->serving_ports_mask;
-	num_serving_ports = queue->num_serving_ports;
+	if (unlikely(serving_mask == 0)) {
+		rte_spinlock_unlock(&astate->refill_lock);
+		return;
+	}
+	num_serving_ports = rte_popcount64(serving_mask);
 
 	for (int iter = 0; iter < 2; iter++) {
-		if (SLB_HOLD_BUFFER_SIZE - astate->hold_count <
+		if (SLB_HOLD_BUFFER_SIZE - hold_cnt <
 		    RTE_DIM(rcv_events))
 			break;
 
@@ -477,7 +530,7 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 			/* If flow is unmapped, map it to a port */
 			if (unlikely(dest_port_id == -1)) {
 				dest_port_id = slb_assign_unmapped_flow_port(
-					slb, astate, serving_mask, num_serving_ports);
+					astate, serving_mask, num_serving_ports);
 				rte_atomic_store_explicit(
 					&astate->flow_map.flows[flow_idx].port_id,
 					dest_port_id, rte_memory_order_release);
@@ -528,14 +581,17 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 			if (full_ports_mask & (1ULL << p)) {
 				uint32_t to_copy = RTE_MIN(
 					(uint32_t)p_count,
-					SLB_HOLD_BUFFER_SIZE - astate->hold_count);
+					SLB_HOLD_BUFFER_SIZE - hold_cnt);
 				if (likely(to_copy > 0)) {
-					rte_memcpy(&astate->hold_buffer[astate->hold_count],
+					rte_memcpy(&astate->hold_buffer[hold_cnt],
 						   &sorted_events[p_start],
 						   to_copy * sizeof(struct rte_event));
-					memset(&astate->hold_ports[astate->hold_count],
+					memset(&astate->hold_ports[hold_cnt],
 					       p, to_copy);
-					astate->hold_count += to_copy;
+					hold_cnt += to_copy;
+					rte_atomic_store_explicit(
+						&astate->hold_count, hold_cnt,
+						rte_memory_order_relaxed);
 				}
 				continue;
 			}
@@ -553,16 +609,19 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 				uint32_t rem = p_count - enqueued;
 				uint32_t to_copy = RTE_MIN(
 					rem,
-					SLB_HOLD_BUFFER_SIZE - astate->hold_count);
+					SLB_HOLD_BUFFER_SIZE - hold_cnt);
 				/* Mark the destination port as full and retain remaining events */
 				full_ports_mask |= (1ULL << p);
 				if (likely(to_copy > 0)) {
-					rte_memcpy(&astate->hold_buffer[astate->hold_count],
+					rte_memcpy(&astate->hold_buffer[hold_cnt],
 						   &sorted_events[p_start + enqueued],
 						   to_copy * sizeof(struct rte_event));
-					memset(&astate->hold_ports[astate->hold_count],
+					memset(&astate->hold_ports[hold_cnt],
 					       p, to_copy);
-					astate->hold_count += to_copy;
+					hold_cnt += to_copy;
+					rte_atomic_store_explicit(
+						&astate->hold_count, hold_cnt,
+						rte_memory_order_relaxed);
 				}
 				/* If not a single event was enqueued, check for migration */
 				if (enqueued == 0)
@@ -575,6 +634,47 @@ slb_atomic_refill(struct slb_port *port, struct slb_queue *queue)
 	rte_spinlock_unlock(&astate->refill_lock);
 }
 
+static inline void
+slb_atomic_count_returned(uint8_t oq_id, uint64_t *atomic_ret_mask,
+			  uint16_t atomic_ret_counts[SLB_MAX_QUEUES])
+{
+	uint64_t oq_bit = RTE_BIT64(oq_id);
+
+	if (!(*atomic_ret_mask & oq_bit)) {
+		*atomic_ret_mask |= oq_bit;
+		atomic_ret_counts[oq_id] = 1;
+	} else {
+		atomic_ret_counts[oq_id]++;
+	}
+}
+
+/* Flush per-burst returned atomic event counts with single-writer atomic store.
+ * History entries in port->history[] belong exclusively to that port, so
+ * port_stats[port_id].q_returned has a single writer and avoids LOCK XADD.
+ */
+static inline void
+slb_atomic_flush_returned(struct slb_evdev *slb, uint8_t port_id,
+			  uint64_t atomic_ret_mask,
+			  const uint16_t atomic_ret_counts[SLB_MAX_QUEUES])
+{
+	while (atomic_ret_mask != 0) {
+		uint8_t oq_id = rte_ctz64(atomic_ret_mask);
+		struct slb_queue *oq = &slb->queues[oq_id];
+
+		atomic_ret_mask &= (atomic_ret_mask - 1);
+		if (likely(oq->atomic_state != NULL)) {
+			uint64_t cur = rte_atomic_load_explicit(
+				&oq->atomic_state->port_stats[port_id].q_returned,
+				rte_memory_order_relaxed);
+
+			rte_atomic_store_explicit(
+				&oq->atomic_state->port_stats[port_id].q_returned,
+				cur + atomic_ret_counts[oq_id],
+				rte_memory_order_release);
+		}
+	}
+}
+
 /* Enqueue a burst of events from source_port.
  *
  * Design invariant: Every queue ring (q_ring) is created with RING_F_EXACT_SZ
@@ -595,6 +695,8 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 	struct slb_evdev *slb = source_port->slb;
 	uint16_t cur_pending;
 
+	source_port->enqueue_calls++;
+
 	if (unlikely(events_len == 0))
 		return 0;
 
@@ -611,6 +713,9 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 			case RTE_EVENT_OP_RELEASE:
 				num_release++;
 				break;
+			default:
+				rte_errno = EINVAL;
+				return 0;
 			}
 		}
 	}
@@ -652,7 +757,8 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 		/* Enqueue the entire burst if going to the same queue */
 		if (likely(burst_size == events_len)) {
 			uint16_t enq = rte_event_ring_enqueue_burst(
-				slb->queues[q0].q_ring, events, events_len, NULL);
+				slb->queues[q0].q_ring, events, events_len,
+				NULL);
 			RTE_ASSERT(enq == events_len);
 			slb_port_queue_enqueue_burst_stats(source_port, q0,
 							   events_len);
@@ -724,6 +830,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 
 	/* General path for bursts with any mix of events */
 	uint64_t ordered_drain_mask = 0;
+	uint64_t atomic_ret_mask = 0;
 	uint16_t ordered_releases = 0;
 	uint16_t freed_count = 0;
 	uint16_t head = source_port->history_head;
@@ -731,6 +838,7 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 	uint8_t dest_queues[SLB_MAX_PORT_ENQUEUE_DEPTH];
 	const struct rte_event *enq_events[SLB_MAX_PORT_ENQUEUE_DEPTH];
 	uint16_t queue_counts[SLB_MAX_QUEUES];
+	uint16_t atomic_ret_counts[SLB_MAX_QUEUES];
 	uint64_t batch_queues_mask = 0;
 	bool has_history = (source_port->history_avail <
 			    SLB_PORT_HISTORY_MAX_TOKENS);
@@ -767,67 +875,51 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 						&orig_q->reorder_buffer[slot].state,
 						SLB_REORDER_READY,
 						rte_memory_order_release);
+					slb_port_queue_enqueue_stats(
+						source_port, ev->queue_id);
 				}
 				/* Mark the ordered queue for draining */
 				ordered_drain_mask |= (1ULL << hist->orig_queue_id);
 			}
 			/* Free the history entry */
 			hist->active = false;
+			source_port->history_active[h_idx >> 6] &=
+				~RTE_BIT64(h_idx & 63);
 			hist->next_free = head;
 			head = h_idx;
 			freed_count++;
-			slb_port_queue_enqueue_stats(source_port, ev->queue_id);
-		} else if (ev->op == RTE_EVENT_OP_RELEASE) {
-			/* Atomic or parallel event being released */
-			if (hist != NULL) {
-				/* Count atomic events being returned */
-				if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
-					struct slb_queue *orig_q =
-						&slb->queues[hist->orig_queue_id];
-					if (orig_q->atomic_state) {
-						uint8_t ep = hist->enq_port_id;
-						orig_q->atomic_state->port_stats[ep].q_returned++;
-					}
-				}
-				/* Free the history entry */
-				hist->active = false;
-				hist->next_free = head;
-				head = h_idx;
-				freed_count++;
-			}
-			slb_port_queue_enqueue_stats(source_port, ev->queue_id);
 		} else {
-			/* Atomic/Parallel event being forwarded*/
+			/* Atomic or parallel event being released or forwarded */
 			if (hist != NULL) {
-				/* Count atomic events being returned */
-				if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
-					struct slb_queue *orig_q =
-						&slb->queues[hist->orig_queue_id];
-					if (orig_q->atomic_state) {
-						uint8_t ep = hist->enq_port_id;
-						orig_q->atomic_state->port_stats[ep].q_returned++;
-					}
-				}
+				if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC)
+					slb_atomic_count_returned(
+						hist->orig_queue_id,
+						&atomic_ret_mask,
+						atomic_ret_counts);
 				/* Free the history entry */
 				hist->active = false;
+				source_port->history_active[h_idx >> 6] &=
+					~RTE_BIT64(h_idx & 63);
 				hist->next_free = head;
 				head = h_idx;
 				freed_count++;
 			}
 
-			uint8_t qid = ev->queue_id;
-			uint64_t q_bit = (1ULL << qid);
+			if (ev->op != RTE_EVENT_OP_RELEASE) {
+				uint8_t qid = ev->queue_id;
+				uint64_t q_bit = (1ULL << qid);
 
-			dest_queues[n_enq] = qid;
-			enq_events[n_enq] = ev;
-			n_enq++;
+				dest_queues[n_enq] = qid;
+				enq_events[n_enq] = ev;
+				n_enq++;
 
-			/* Count the number of events going to each queue */
-			if (!(batch_queues_mask & q_bit)) {
-				batch_queues_mask |= q_bit;
-				queue_counts[qid] = 1;
-			} else {
-				queue_counts[qid]++;
+				/* Count the number of events going to each queue */
+				if (!(batch_queues_mask & q_bit)) {
+					batch_queues_mask |= q_bit;
+					queue_counts[qid] = 1;
+				} else {
+					queue_counts[qid]++;
+				}
 			}
 		}
 	}
@@ -840,7 +932,8 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 			uint16_t enq;
 
 			enq = rte_event_ring_enqueue_burst(
-				slb->queues[q].q_ring, events, events_len, NULL);
+				slb->queues[q].q_ring, events, events_len,
+				NULL);
 			RTE_ASSERT(enq == events_len);
 			slb_port_queue_enqueue_burst_stats(source_port, q,
 							   events_len);
@@ -900,6 +993,10 @@ slb_event_enqueue_burst_generic(struct slb_port *source_port,
 		source_port->history_avail += freed_count;
 	}
 
+	if (atomic_ret_mask != 0)
+		slb_atomic_flush_returned(slb, (uint8_t)source_port->id,
+					  atomic_ret_mask, atomic_ret_counts);
+
 	/* If events are added to reorder buffers, call the drain function */
 	while (ordered_drain_mask != 0) {
 		uint8_t qid = rte_ctz64(ordered_drain_mask);
@@ -920,6 +1017,9 @@ slb_event_enqueue_burst(void *port, const struct rte_event events[],
 {
 	struct slb_port *source_port = port;
 
+	if (unlikely(events_len > source_port->enqueue_depth))
+		events_len = source_port->enqueue_depth;
+
 	return slb_event_enqueue_burst_generic(source_port, events, events_len,
 					       false, 0, 0, 0);
 }
@@ -931,6 +1031,9 @@ slb_event_enqueue_new_burst(void *port, const struct rte_event events[],
 {
 	struct slb_port *source_port = port;
 
+	if (unlikely(events_len > source_port->enqueue_depth))
+		events_len = source_port->enqueue_depth;
+
 	return slb_event_enqueue_burst_generic(source_port, events, events_len,
 					       true, events_len, 0, 0);
 }
@@ -942,38 +1045,13 @@ slb_event_enqueue_forward_burst(void *port, const struct rte_event events[],
 {
 	struct slb_port *source_port = port;
 
+	if (unlikely(events_len > source_port->enqueue_depth))
+		events_len = source_port->enqueue_depth;
+
 	return slb_event_enqueue_burst_generic(source_port, events, events_len,
 					       true, 0, events_len, 0);
 }
 
-/* Dequeue events from an ordered queue. Event's slot in the ring is
- * used as its sequence number
- */
-static inline uint16_t
-slb_ordered_ring_dequeue_burst(struct rte_event_ring *r,
-			       struct rte_event *events,
-			       uint16_t num, uint32_t *start_slot)
-{
-	uint32_t cons_head, cons_next;
-	uint32_t entries;
-	uint16_t n;
-
-	n = __rte_ring_move_cons_head(&r->r, 0, num,
-				      RTE_RING_QUEUE_VARIABLE,
-				      &cons_head, &cons_next, &entries);
-	if (n == 0)
-		return 0;
-
-	*start_slot = cons_head & r->r.mask;
-
-	__rte_ring_dequeue_elems(&r->r, cons_head, events,
-				 sizeof(struct rte_event), n);
-
-	__rte_ring_update_tail(&r->r.cons, cons_head, cons_next, 0);
-
-	return n;
-}
-
 /* Create history entries for events dequeued from a queue_id of type sched_type */
 static inline void
 slb_port_record_dequeued_history(struct slb_port *port, struct rte_event events[],
@@ -991,13 +1069,10 @@ slb_port_record_dequeued_history(struct slb_port *port, struct rte_event events[
 		head = h->next_free;
 		h->orig_queue_id = queue_id;
 		h->sched_type = sched_type;
-		if (is_ordered) {
+		if (is_ordered)
 			h->seq_slot = (start_slot + j) & ring_mask;
-		} else {
-			h->enq_port_id = (uint8_t)port->id;
-			h->flow_id = events[j].flow_id;
-		}
 		h->active = true;
+		port->history_active[h_idx >> 6] |= RTE_BIT64(h_idx & 63);
 		events[j].impl_opaque = (uint8_t)h_idx;
 	}
 	port->history_head = head;
@@ -1019,6 +1094,10 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 							events, num, NULL);
 		for (uint16_t j = 0; j < dequeued; j++)
 			events[j].impl_opaque = 0;
+		if (dequeued > 0 && port->single_linked_q != NULL) {
+			uint8_t qid = port->single_linked_q - port->slb->queues;
+			slb_port_queue_dequeued_stats(port, qid, dequeued);
+		}
 		return dequeued;
 	}
 
@@ -1058,18 +1137,32 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 				uint16_t dequeue_num = RTE_MIN(num,
 							       port->history_avail);
 				uint32_t start_slot = 0;
+				uint32_t ring_mask = 0;
 
 				if (is_ordered) {
-					dequeued = slb_ordered_ring_dequeue_burst(
-						ring_to_dq, events, dequeue_num,
-						&start_slot);
+					struct slb_queue *ord_q =
+						&port->slb->queues[queue_id];
+
+					ring_mask = ord_q->reorder_mask;
+					dequeued = rte_ring_dequeue_burst_elem_start(
+						&ring_to_dq->r, events,
+						sizeof(struct rte_event),
+						dequeue_num, NULL);
+					if (dequeued > 0) {
+						start_slot = ord_q->ord_deq_seq &
+							     ring_mask;
+						ord_q->ord_deq_seq += dequeued;
+						rte_ring_dequeue_elem_finish(
+							&ring_to_dq->r, dequeued);
+					}
 				} else { /* Atomic queue */
 					dequeued = rte_event_ring_dequeue_burst(
 						ring_to_dq, events, dequeue_num,
 						NULL);
 					if (dequeued == 0) {
 						/* Per port queue is empty, call for refill */
-						slb_atomic_refill(port, qent->queue);
+						slb_atomic_refill(port,
+							&port->slb->queues[queue_id]);
 						dequeued = rte_event_ring_dequeue_burst(
 							ring_to_dq, events, dequeue_num,
 							NULL);
@@ -1081,7 +1174,7 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 					slb_port_record_dequeued_history(
 						port, events, dequeued, queue_id,
 						sched_type, start_slot,
-						ring_to_dq->r.mask);
+						ring_mask);
 			} else { /* Parallel queue */
 				dequeued = rte_event_ring_dequeue_burst(
 					ring_to_dq, events, num, NULL);
@@ -1093,6 +1186,8 @@ slb_port_dequeue(struct slb_port *port, struct rte_event events[],
 			 * for the next dequeue call and return
 			 */
 			if (dequeued > 0) {
+				slb_port_queue_dequeued_stats(port, queue_id,
+							      dequeued);
 				idx++;
 				port->next_q[pr] = (idx >= slots) ? 0 : idx;
 				return dequeued;
@@ -1110,6 +1205,8 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 	uint16_t head;
 	uint16_t ordered_releases = 0;
 	uint64_t ordered_drain_mask = 0;
+	uint64_t atomic_ret_mask = 0;
+	uint16_t atomic_ret_counts[SLB_MAX_QUEUES];
 
 	port->pending_releases = 0;
 
@@ -1119,46 +1216,57 @@ slb_port_process_implicit_release(struct slb_port *port, struct slb_evdev *slb,
 		return;
 	}
 
-	/* Process all history entries */
+	/* Process only active history entries via the 256-bit active bitmap */
 	head = port->history_head;
-	for (int i = 1; i < SLB_PORT_HISTORY_SIZE; i++) {
-		struct slb_history_entry *hist = &port->history[i];
+	for (uint32_t w = 0; w < SLB_PORT_HISTORY_WORDS; w++) {
+		uint64_t mask = port->history_active[w];
 
-		if (!hist->active)
+		if (mask == 0)
 			continue;
 
-		/* Ordered releases will free the reorder buffer slot; credit is
-		 * returned when slb_reorder_drain reclaims the slot.
-		 */
-		if (hist->sched_type == RTE_SCHED_TYPE_ORDERED) {
-			struct slb_queue *oq = &slb->queues[hist->orig_queue_id];
+		port->history_active[w] = 0;
+		while (mask != 0) {
+			uint16_t i = (uint16_t)((w << 6) + rte_ctz64(mask));
+			struct slb_history_entry *hist = &port->history[i];
 
-			if (oq->reorder_buffer) {
-				rte_atomic_store_explicit(
-					&oq->reorder_buffer[hist->seq_slot].state,
-					SLB_REORDER_RELEASED,
-					rte_memory_order_release);
-				ordered_drain_mask |= (1ULL << hist->orig_queue_id);
-				ordered_releases++;
-			}
-		} else if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
-			/* Atomic releases are counted as returned events */
-			struct slb_queue *oq = &slb->queues[hist->orig_queue_id];
+			mask &= (mask - 1);
 
-			if (oq->atomic_state) {
-				uint8_t ep = hist->enq_port_id;
+			/* Ordered releases will free the reorder buffer slot;
+			 * credit is returned when slb_reorder_drain reclaims
+			 * the slot.
+			 */
+			if (hist->sched_type == RTE_SCHED_TYPE_ORDERED) {
+				struct slb_queue *oq =
+					&slb->queues[hist->orig_queue_id];
 
-				oq->atomic_state->port_stats[ep].q_returned++;
+				if (oq->reorder_buffer) {
+					rte_atomic_store_explicit(
+						&oq->reorder_buffer[hist->seq_slot].state,
+						SLB_REORDER_RELEASED,
+						rte_memory_order_release);
+					ordered_drain_mask |=
+						(1ULL << hist->orig_queue_id);
+					ordered_releases++;
+				}
+			} else if (hist->sched_type == RTE_SCHED_TYPE_ATOMIC) {
+				/* Atomic releases are counted as returned */
+				slb_atomic_count_returned(hist->orig_queue_id,
+							  &atomic_ret_mask,
+							  atomic_ret_counts);
 			}
+			/* Free the history entry */
+			hist->active = false;
+			hist->next_free = head;
+			head = i;
+			port->history_avail++;
 		}
-		/* Free the history entries */
-		hist->active = false;
-		hist->next_free = head;
-		head = (uint16_t)i;
-		port->history_avail++;
 	}
 	port->history_head = head;
 
+	if (atomic_ret_mask != 0)
+		slb_atomic_flush_returned(slb, (uint8_t)port->id,
+					  atomic_ret_mask, atomic_ret_counts);
+
 	if (pending > ordered_releases)
 		slb_port_return_credits(slb, port, pending - ordered_releases);
 
@@ -1192,10 +1300,7 @@ slb_event_dequeue_burst(void *p, struct rte_event events[], uint16_t num,
 	n = slb_port_dequeue(port, events, num);
 	if (n > 0)
 		port->pending_releases += n;
-	port->dequeued += n;
-
-	if (n == 0)
-		port->empty_dequeues++;
+	slb_port_dequeue_stats(port, n);
 
 	return n;
 }
diff --git a/drivers/event/slb/slb_selftest.c b/drivers/event/slb/slb_selftest.c
index 4a072b811b..30bf0c8a44 100644
--- a/drivers/event/slb/slb_selftest.c
+++ b/drivers/event/slb/slb_selftest.c
@@ -7,10 +7,12 @@
 #include <stdint.h>
 #include <stdbool.h>
 #include <inttypes.h>
+#include <errno.h>
 
 #include <rte_bus_vdev.h>
 #include <rte_common.h>
 #include <rte_cycles.h>
+#include <rte_errno.h>
 #include <rte_eventdev.h>
 
 #include "slb_evdev.h"
@@ -32,6 +34,7 @@
 #define TOTAL_ATOMIC_EVENTS (NUM_FLOWS * EVENTS_PER_FLOW)
 
 static int g_dev_id = -1;
+static bool g_vdev_created;
 
 static int
 init_selftest_device(void)
@@ -58,16 +61,32 @@ init_selftest_device(void)
 	int ret;
 	int p;
 
-	g_dev_id = rte_event_dev_get_dev_id(SLB_PMD_NAME);
+	if (g_dev_id < 0)
+		g_dev_id = rte_event_dev_get_dev_id(SLB_PMD_NAME);
+	if (g_dev_id < 0) {
+		uint8_t count = rte_event_dev_count();
+
+		for (uint8_t id = 0; id < count; id++) {
+			if (rte_event_dev_info_get(id, &info) == 0 &&
+			    info.driver_name != NULL &&
+			    strcmp(info.driver_name, SLB_PMD_NAME) == 0) {
+				g_dev_id = id;
+				break;
+			}
+		}
+	}
 	if (g_dev_id < 0) {
 		ret = rte_vdev_init("event_slb_selftest", NULL);
 		if (ret < 0) {
 			SLB_LOG_LINE(ERR, "Failed to init vdev event_slb_selftest");
 			return -1;
 		}
+		g_vdev_created = true;
 		g_dev_id = rte_event_dev_get_dev_id("event_slb_selftest");
 		if (g_dev_id < 0) {
 			SLB_LOG_LINE(ERR, "Cannot find initialized vdev");
+			rte_vdev_uninit("event_slb_selftest");
+			g_vdev_created = false;
 			return -1;
 		}
 	}
@@ -158,15 +177,19 @@ cleanup_selftest_device(void)
 		rte_event_dev_close(g_dev_id);
 		g_dev_id = -1;
 	}
+	if (g_vdev_created) {
+		rte_vdev_uninit("event_slb_selftest");
+		g_vdev_created = false;
+	}
 }
 
 static int
 test_parallel_queue(void)
 {
-	struct rte_event rx_ev[32];
+	struct rte_event rx_ev[16];
 	struct rte_event ev[32];
 	uint16_t enqd, deqd = 0;
-	uint16_t n = 0;
+	uint16_t n, j;
 	int tries = 0;
 	int i;
 
@@ -185,15 +208,28 @@ test_parallel_queue(void)
 		return -1;
 	}
 
+	/* Dequeue in bursts of 16 across PORT_W1 and PORT_W2, releasing each
+	 * burst on the same port it was dequeued from.
+	 */
 	while (deqd < 32 && tries++ < 1000) {
-		n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx_ev + deqd,
-					    32 - deqd, 0);
-		deqd += n;
-		if (deqd < 32) {
-			n = rte_event_dequeue_burst(g_dev_id, PORT_W2,
-						    rx_ev + deqd, 32 - deqd, 0);
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx_ev, 16, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx_ev[j].op = RTE_EVENT_OP_RELEASE;
+			if (rte_event_enqueue_burst(g_dev_id, PORT_W1, rx_ev, n) != n)
+				return -1;
 			deqd += n;
 		}
+		if (deqd < 32) {
+			n = rte_event_dequeue_burst(g_dev_id, PORT_W2, rx_ev, 16, 0);
+			if (n > 0) {
+				for (j = 0; j < n; j++)
+					rx_ev[j].op = RTE_EVENT_OP_RELEASE;
+				if (rte_event_enqueue_burst(g_dev_id, PORT_W2, rx_ev, n) != n)
+					return -1;
+				deqd += n;
+			}
+		}
 	}
 
 	if (deqd != 32) {
@@ -201,11 +237,6 @@ test_parallel_queue(void)
 		return -1;
 	}
 
-	/* Release events */
-	for (i = 0; i < 32; i++)
-		rx_ev[i].op = RTE_EVENT_OP_RELEASE;
-	rte_event_enqueue_burst(g_dev_id, PORT_W1, rx_ev, 32);
-
 	return 0;
 }
 
@@ -465,6 +496,259 @@ test_stop_flush(void)
 	return 0;
 }
 
+static int
+test_implicit_release_disabled(void)
+{
+	struct rte_event_port_conf p_conf = {
+		.dequeue_depth = 64,
+		.enqueue_depth = 64,
+		.new_event_threshold = 2048,
+		.event_port_cfg = RTE_EVENT_PORT_CFG_DISABLE_IMPL_REL
+	};
+	uint8_t ldb_queues[] = { Q_PARALLEL, Q_ATOMIC, Q_ORDERED };
+	struct rte_event ev[16];
+	struct rte_event rx1[8];
+	struct rte_event rx2[8];
+	struct rte_event extra_rel;
+	uint16_t n1, n2;
+	int i;
+
+	rte_event_dev_stop(g_dev_id);
+	if (rte_event_port_setup(g_dev_id, PORT_W1, &p_conf) < 0)
+		return -1;
+	if (rte_event_port_link(g_dev_id, PORT_W1, ldb_queues, NULL, 3) != 3)
+		return -1;
+	if (rte_event_dev_start(g_dev_id) < 0)
+		return -1;
+
+	memset(ev, 0, sizeof(ev));
+	for (i = 0; i < 16; i++) {
+		ev[i].op = RTE_EVENT_OP_NEW;
+		ev[i].sched_type = RTE_SCHED_TYPE_ORDERED;
+		ev[i].queue_id = Q_ORDERED;
+		ev[i].u64 = i;
+	}
+
+	if (rte_event_enqueue_burst(g_dev_id, PORT_PROD, ev, 16) != 16)
+		return -1;
+
+	/* Dequeue two separate bursts of 8 without releasing the first burst */
+	n1 = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx1, 8, 0);
+	n2 = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx2, 8, 0);
+	if (n1 != 8 || n2 != 8) {
+		SLB_LOG_LINE(ERR, "Implicit-release-disabled dequeue failed (%u, %u)",
+			     n1, n2);
+		return -1;
+	}
+
+	/* Both bursts remain pending; releasing all 16 explicitly must succeed */
+	for (i = 0; i < 8; i++) {
+		rx1[i].op = RTE_EVENT_OP_RELEASE;
+		rx2[i].op = RTE_EVENT_OP_RELEASE;
+	}
+	if (rte_event_enqueue_burst(g_dev_id, PORT_W1, rx1, 8) != 8)
+		return -1;
+	if (rte_event_enqueue_burst(g_dev_id, PORT_W1, rx2, 8) != 8)
+		return -1;
+
+	/* Any extra release beyond pending_releases must be rejected with EINVAL */
+	memset(&extra_rel, 0, sizeof(extra_rel));
+	extra_rel.op = RTE_EVENT_OP_RELEASE;
+	rte_errno = 0;
+	if (rte_event_enqueue_burst(g_dev_id, PORT_W1, &extra_rel, 1) != 0 ||
+	    rte_errno != EINVAL) {
+		SLB_LOG_LINE(ERR, "Expected release underflow EINVAL");
+		return -1;
+	}
+
+	/* Restore default port config (implicit release enabled) on PORT_W1 */
+	rte_event_dev_stop(g_dev_id);
+	p_conf.event_port_cfg = 0;
+	if (rte_event_port_setup(g_dev_id, PORT_W1, &p_conf) < 0)
+		return -1;
+	if (rte_event_port_link(g_dev_id, PORT_W1, ldb_queues, NULL, 3) != 3)
+		return -1;
+	if (rte_event_dev_start(g_dev_id) < 0)
+		return -1;
+
+	return 0;
+}
+
+static int
+test_credit_exhaustion(void)
+{
+	struct rte_event ev[32];
+	struct rte_event rx[32];
+	uint32_t total_enq = 0;
+	uint32_t total_deq = 0;
+	uint16_t n, j;
+	int i;
+
+	memset(ev, 0, sizeof(ev));
+	for (i = 0; i < 32; i++) {
+		ev[i].op = RTE_EVENT_OP_NEW;
+		ev[i].sched_type = RTE_SCHED_TYPE_PARALLEL;
+		ev[i].queue_id = Q_PARALLEL;
+	}
+
+	/* Enqueue until PORT_PROD hits new_event_threshold / credit exhaustion */
+	for (i = 0; i < 200; i++) {
+		n = rte_event_enqueue_new_burst(g_dev_id, PORT_PROD, ev, 32);
+		total_enq += n;
+		if (n < 32)
+			break;
+	}
+
+	if (total_enq == 0 || total_enq > 4096) {
+		SLB_LOG_LINE(ERR, "Unexpected credit limit total_enq=%u", total_enq);
+		return -1;
+	}
+
+	rte_errno = 0;
+	if (rte_event_enqueue_new_burst(g_dev_id, PORT_PROD, ev, 32) != 0 ||
+	    rte_errno != ENOSPC) {
+		SLB_LOG_LINE(ERR, "Expected ENOSPC on credit exhaustion");
+		return -1;
+	}
+
+	/* Drain and release all in-flight events so credits return to pool */
+	while (total_deq < total_enq) {
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx, 32, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx[j].op = RTE_EVENT_OP_RELEASE;
+			rte_event_enqueue_burst(g_dev_id, PORT_W1, rx, n);
+			total_deq += n;
+		}
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W2, rx, 32, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx[j].op = RTE_EVENT_OP_RELEASE;
+			rte_event_enqueue_burst(g_dev_id, PORT_W2, rx, n);
+			total_deq += n;
+		}
+	}
+
+	/* Verify NEW enqueue succeeds again after credits are returned */
+	if (rte_event_enqueue_new_burst(g_dev_id, PORT_PROD, ev, 32) != 32) {
+		SLB_LOG_LINE(ERR, "Enqueue after credit recovery failed");
+		return -1;
+	}
+	n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx, 32, 0);
+	for (j = 0; j < n; j++)
+		rx[j].op = RTE_EVENT_OP_RELEASE;
+	if (n > 0)
+		rte_event_enqueue_burst(g_dev_id, PORT_W1, rx, n);
+
+	return 0;
+}
+
+static int
+test_atomic_migration(void)
+{
+	struct rte_event ev[32];
+	struct rte_event rx[32];
+	uint64_t mig_out_before, mig_out_after;
+	uint16_t n, j;
+	int step, i;
+
+	rte_event_dev_stop(g_dev_id);
+	if (rte_event_dev_start(g_dev_id) < 0)
+		return -1;
+
+	mig_out_before = rte_event_dev_xstats_by_name_get(
+		g_dev_id, "port_1_migrations_out", NULL);
+
+	/* 1. Pin flows 0, 2 to PORT_W1 and flows 1, 3 to PORT_W2 in round-robin */
+	memset(ev, 0, sizeof(ev));
+	for (i = 0; i < 4; i++) {
+		ev[i].op = RTE_EVENT_OP_NEW;
+		ev[i].sched_type = RTE_SCHED_TYPE_ATOMIC;
+		ev[i].queue_id = Q_ATOMIC;
+		ev[i].flow_id = i;
+	}
+	if (rte_event_enqueue_burst(g_dev_id, PORT_PROD, ev, 4) != 4)
+		return -1;
+
+	n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx, 4, 0);
+	for (j = 0; j < n; j++)
+		rx[j].op = RTE_EVENT_OP_RELEASE;
+	if (n > 0)
+		rte_event_enqueue_burst(g_dev_id, PORT_W1, rx, n);
+
+	n = rte_event_dequeue_burst(g_dev_id, PORT_W2, rx, 4, 0);
+	for (j = 0; j < n; j++)
+		rx[j].op = RTE_EVENT_OP_RELEASE;
+	if (n > 0)
+		rte_event_enqueue_burst(g_dev_id, PORT_W2, rx, n);
+
+	/* 2. Overload PORT_W1 with heavy flow 0 and light flow 2 while PORT_W2 refills */
+	for (i = 0; i < 32; i++) {
+		ev[i].op = RTE_EVENT_OP_NEW;
+		ev[i].sched_type = RTE_SCHED_TYPE_ATOMIC;
+		ev[i].queue_id = Q_ATOMIC;
+		ev[i].flow_id = (i < 30) ? 0 : 2;
+	}
+	for (step = 0; step < 36; step++) {
+		n = rte_event_enqueue_burst(g_dev_id, PORT_PROD, ev, 32);
+		if (n != 32)
+			return -1;
+		/* Dequeue on PORT_W2 (empty ring) so PORT_W2 invokes slb_atomic_refill */
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W2, rx, 32, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx[j].op = RTE_EVENT_OP_RELEASE;
+			rte_event_enqueue_burst(g_dev_id, PORT_W2, rx, n);
+		}
+	}
+
+	/* 3. Drain PORT_W1 so q_enqueued == q_returned and complete migration on refill */
+	for (step = 0; step < 64; step++) {
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W1, rx, 32, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx[j].op = RTE_EVENT_OP_RELEASE;
+			rte_event_enqueue_burst(g_dev_id, PORT_W1, rx, n);
+		}
+		n = rte_event_dequeue_burst(g_dev_id, PORT_W2, rx, 32, 0);
+		if (n > 0) {
+			for (j = 0; j < n; j++)
+				rx[j].op = RTE_EVENT_OP_RELEASE;
+			rte_event_enqueue_burst(g_dev_id, PORT_W2, rx, n);
+		}
+	}
+
+	mig_out_after = rte_event_dev_xstats_by_name_get(
+		g_dev_id, "port_1_migrations_out", NULL);
+	if (mig_out_after <= mig_out_before) {
+		SLB_LOG_LINE(ERR, "Expected flow migration from PORT_W1 (before=%"
+			     PRIu64 ", after=%" PRIu64 ")",
+			     mig_out_before, mig_out_after);
+		return -1;
+	}
+
+	return 0;
+}
+
+static int
+test_reconfigure(void)
+{
+	/* Stop and reconfigure all queues, ports, and links on the existing device */
+	rte_event_dev_stop(g_dev_id);
+	if (init_selftest_device() < 0) {
+		SLB_LOG_LINE(ERR, "Reconfiguration of existing device failed");
+		return -1;
+	}
+
+	/* Verify traffic across parallel, atomic, and single-link queues after reconfigure */
+	if (test_parallel_queue() < 0 ||
+	    test_atomic_queue() < 0 ||
+	    test_single_link() < 0)
+		return -1;
+
+	return 0;
+}
+
 int
 test_slb_eventdev(void)
 {
@@ -476,45 +760,77 @@ test_slb_eventdev(void)
 		return -1;
 	}
 
-	SLB_LOG_LINE(INFO, "  [1/5] Testing Parallel Queue...");
+	SLB_LOG_LINE(INFO, "  [1/9] Testing Parallel Queue...");
 	if (test_parallel_queue() < 0) {
 		SLB_LOG_LINE(ERR, "  FAILED: Parallel Queue test failed");
 		cleanup_selftest_device();
 		return -1;
 	}
-	SLB_LOG_LINE(INFO, "  [1/5] Parallel Queue: PASS");
+	SLB_LOG_LINE(INFO, "  [1/9] Parallel Queue: PASS");
 
-	SLB_LOG_LINE(INFO, "  [2/5] Testing Atomic Queue...");
+	SLB_LOG_LINE(INFO, "  [2/9] Testing Atomic Queue...");
 	if (test_atomic_queue() < 0) {
 		SLB_LOG_LINE(ERR, "  FAILED: Atomic Queue test failed");
 		cleanup_selftest_device();
 		return -1;
 	}
-	SLB_LOG_LINE(INFO, "  [2/5] Atomic Queue: PASS");
+	SLB_LOG_LINE(INFO, "  [2/9] Atomic Queue: PASS");
 
-	SLB_LOG_LINE(INFO, "  [3/5] Testing Ordered Queue...");
+	SLB_LOG_LINE(INFO, "  [3/9] Testing Ordered Queue...");
 	if (test_ordered_forward() < 0) {
 		SLB_LOG_LINE(ERR, "  FAILED: Ordered Queue test failed");
 		cleanup_selftest_device();
 		return -1;
 	}
-	SLB_LOG_LINE(INFO, "  [3/5] Ordered Queue: PASS");
+	SLB_LOG_LINE(INFO, "  [3/9] Ordered Queue: PASS");
 
-	SLB_LOG_LINE(INFO, "  [4/5] Testing Single-Link Queue...");
+	SLB_LOG_LINE(INFO, "  [4/9] Testing Single-Link Queue...");
 	if (test_single_link() < 0) {
 		SLB_LOG_LINE(ERR, "  FAILED: Single-Link Queue test failed");
 		cleanup_selftest_device();
 		return -1;
 	}
-	SLB_LOG_LINE(INFO, "  [4/5] Single-Link Queue: PASS");
+	SLB_LOG_LINE(INFO, "  [4/9] Single-Link Queue: PASS");
 
-	SLB_LOG_LINE(INFO, "  [5/5] Testing Device Stop & Flush...");
+	SLB_LOG_LINE(INFO, "  [5/9] Testing Device Stop & Flush...");
 	if (test_stop_flush() < 0) {
 		SLB_LOG_LINE(ERR, "  FAILED: Stop Flush test failed");
 		cleanup_selftest_device();
 		return -1;
 	}
-	SLB_LOG_LINE(INFO, "  [5/5] Device Stop & Flush: PASS");
+	SLB_LOG_LINE(INFO, "  [5/9] Device Stop & Flush: PASS");
+
+	SLB_LOG_LINE(INFO, "  [6/9] Testing Implicit Release Disabled...");
+	if (test_implicit_release_disabled() < 0) {
+		SLB_LOG_LINE(ERR, "  FAILED: Implicit Release Disabled test failed");
+		cleanup_selftest_device();
+		return -1;
+	}
+	SLB_LOG_LINE(INFO, "  [6/9] Implicit Release Disabled: PASS");
+
+	SLB_LOG_LINE(INFO, "  [7/9] Testing Credit Exhaustion & Recovery...");
+	if (test_credit_exhaustion() < 0) {
+		SLB_LOG_LINE(ERR, "  FAILED: Credit Exhaustion test failed");
+		cleanup_selftest_device();
+		return -1;
+	}
+	SLB_LOG_LINE(INFO, "  [7/9] Credit Exhaustion & Recovery: PASS");
+
+	SLB_LOG_LINE(INFO, "  [8/9] Testing Atomic Flow Migration...");
+	if (test_atomic_migration() < 0) {
+		SLB_LOG_LINE(ERR, "  FAILED: Atomic Flow Migration test failed");
+		cleanup_selftest_device();
+		return -1;
+	}
+	SLB_LOG_LINE(INFO, "  [8/9] Atomic Flow Migration: PASS");
+
+	SLB_LOG_LINE(INFO, "  [9/9] Testing Device Reconfiguration...");
+	if (test_reconfigure() < 0) {
+		SLB_LOG_LINE(ERR, "  FAILED: Device Reconfiguration test failed");
+		cleanup_selftest_device();
+		return -1;
+	}
+	SLB_LOG_LINE(INFO, "  [9/9] Device Reconfiguration: PASS");
 
 	cleanup_selftest_device();
 	SLB_LOG_LINE(INFO, "=== SLB Eventdev Selftest PASSED ===");
-- 
2.53.0


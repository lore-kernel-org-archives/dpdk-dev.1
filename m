Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176BC606A32E
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=hqJJtz48
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C6FCE42F41;
	Thu, 10 Dec 2026 13:30:41 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id B644942D72
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:10 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 926E56000482;
 Thu, 10 Dec 2026 13:30:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6718R7Z2z39T; Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 57446600048F;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 57446600048F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905808;
 bh=ewZe0EhGyGLyHJll9d+AXZ13CVv+rPGuA+fmnaIIHJA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=hqJJtz48G+QqbHDnvOQGtqw2tft5yC/H0OnwZkwsMcLlQnsqMM9X80mq20nRENA7D
 +HjmWkTihpquyTeYuRcGSEcR9k2WGYGWeONpBldc4R9ZaE9KtowsD7Nwc05LYrEVgI
 PkaQ1Co023xKHUihaVJO+OJkMdpL8l2NdtVY/WgDJlGLAwmp4S75zSUcGgJUNZeviZ
 sS2vOsQLm1IGLSmXbMNgzDCr5Gug9VFwduLkPu580Z+8psjB5vK+w7zL+9eD4E6mUg
 PCD7FHiRmescFCjPagRoo5AVnOY9HvrYO4C9UV46TM2IgJDR01VnHKjT71kFMH1/pB
 rE5Q+NYjnNfCg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D44E91800226;
 Thu, 10 Dec 2026 20:30:07 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 58/60] drivers: separate DPAA2 software ordered events
Date: Thu, 10 Dec 2026 17:59:39 +0530
Message-ID: <20261210122942.1609436-59-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

Replace the parallel-queue alias for software ordered events with a
dedicated DPCI Rx priority, event-object pool and dequeue callback.
Save the destination OPR tuple in mbuf sequence metadata on dequeue.

Use up to three available DPCI priorities for parallel, atomic and ordered
software events. Warn when fewer priorities are available without failing
solely because of the priority count. Keep software scheduling best effort
and leave advertised capabilities unchanged. Native Ethernet and crypto
Rx scheduling remains independent of DPCI priority availability.

Reuse the shared sequence-based enqueue descriptor builder to restore
upstream ORP metadata for ordered destinations. Force loose restoration
only in the local sequence copy, since DPCI Tx queues have no enqueue
response pools. Preserve deferred ORP metadata for parallel and atomic
destinations and restore original metadata for unaccepted mbufs.

Add order-type-aware DPCI attachment and OPR lifecycle handling. Disable
the DPCI around OPR configuration and retirement, restore it afterwards,
and roll back OPR creation when attachment fails. Publish queue context
and peer mappings only after successful attachment.

Track configured OPRs and pending device restoration so failed cleanup
can be retried without prematurely reusing queues or releasing resources.
Enable hold-active only for atomic attachment and explicitly clear it
during detachment.

Allow DPCON-only event queues when no DPCI is available, so native
Ethernet and crypto adapters can operate without a software enqueue
path. Report software event selftests as unsupported when any event
queue lacks a DPCI. Keep pool allocation and attachment failures fatal
on allocated DPCIs.

Extend selftests for invalid order types, loose OPR configuration,
independent event pools, exhaustion and stop-time reclamation.

Add mbuf-backed ORP and atomic tests using standard event APIs for
enqueue, dequeue and context release. The ORP test saves real dequeue
sequence metadata, forwards events in shuffled order and verifies
output against the original sequence retained in each payload.
The atomic test checks same-flow submission order and prevents another
port from receiving that flow while its context remains held.

Share allocation, bounded polling, ownership tracking and cleanup
between these tests. Use the existing stop/drain path to complete
outstanding ORP sequences, and reclaim atomic payloads only after
context release. Retain resources after incomplete cleanup.

Add selection through the selftest vdev argument: orp, atomic, all,
or an exact case name. Filter before test setup and report unmatched
or unsupported selections explicitly. Full software selftests still
require a DPCI on every event queue; selected cases check their own
resource requirements.

Update the guide with resource requirements and best-effort limitations.
General ordered RELEASE and hole completion handling remain outside
this change.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  53 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpci.c      | 140 +++-
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  15 +-
 drivers/event/dpaa2/dpaa2_eventdev.c          | 119 ++--
 drivers/event/dpaa2/dpaa2_eventdev.h          |   1 +
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 624 +++++++++++++++++-
 6 files changed, 863 insertions(+), 89 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 4f8c0163e0..fdf0411baf 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -22,6 +22,7 @@ The DPAA2 EVENTDEV implements many features in the eventdev API;
 - 8 event queues
 - Parallel flows
 - Atomic flows
+- Software ordered path (best effort)
 
 Supported DPAA2 SoCs
 --------------------
@@ -65,20 +66,25 @@ Example:
 DPCI resources and peer connections
 -----------------------------------
 
-Each event queue reserves one DPCON and one DPCI with at least two available
-Rx priorities: one for parallel events and one for atomic events.
+Each event queue reserves one DPCON. When a DPCI is available, the queue also
+reserves it and uses up to three available Rx priorities for parallel, atomic
+and ordered software events, in that order.
 Additional priorities on that DPCI do not create additional event queues.
-If resources are exhausted after complete event queues have been created,
-the device exposes that reduced capacity. No available event queue, or a
-failure to attach either Rx priority, causes device creation to fail.
+DPCON availability determines the number of event queues.
+If no DPCI is available, the driver warns and keeps the queue for Native
+Ethernet and crypto adapters; software event injection to that queue is
+unavailable. Fewer than three Rx priorities produce a warning, not a failure
+solely due to the priority count. No available DPCON, or a failure to allocate
+a pool or attach an available Rx priority on an allocated DPCI, causes device
+creation to fail.
 
 An unconnected DPCI uses its own Rx FQIDs for local event injection.
 For a connected DPCI, both endpoints must be visible to the process and
 successfully initialized by the fslmc bus before the event device is created.
 The driver binds the local Rx queues to the event queue's DPCON and uses
 the peer's corresponding Tx queues to inject events into those local queues.
-The endpoints may have different Rx priority counts; each endpoint used
-for an event queue must still provide the two required Rx priorities.
+The endpoints may have different Rx priority counts; each event queue uses
+the priorities provided by its destination DPCI.
 
 Configure DPCI connections before EAL initialization and keep them unchanged
 while the driver is using the devices. Runtime reconnection and peer removal
@@ -86,9 +92,21 @@ are not supported by this queue mapping. Stop producers and drain pending
 events before destroying the event device so its Rx bindings can be detached
 before the DPCI and DPCON resources are reused.
 
-Parallel and atomic scheduling are supported. Ordered events retain the
-legacy parallel-queue path; the driver does not advertise ordered scheduling
-and does not provide ordered scheduling guarantees through that path.
+Native Ethernet and crypto Rx scheduling is independent of DPCI priorities.
+Software scheduling is best effort, without guaranteed atomicity or ordering;
+ordered scheduling is not advertised. An unavailable software scheduling type
+causes a short enqueue with an error log, not fallback to another type.
+
+Software ordered events use a separate DPCI queue with a loose OPR.
+For mbuf-backed events, enqueue restores upstream ORP metadata in loose mode
+and dequeue records the destination OPR tuple. DPCI Tx queues have no EQRESP
+pools. Parallel and atomic destinations preserve upstream ORP metadata for
+later restoration. General ordered RELEASE and hole completion are unsupported.
+Mbuf-backed software ordered events and deferred ORP payloads must be drained
+and restored by the application before stop; automatic drain retains them.
+
+DPCI OPR setup and retirement temporarily disable the device and restore it
+afterwards. Failed restoration or retirement retains resources for cleanup retry.
 
 Native queue detach
 -------------------
@@ -102,9 +120,8 @@ state is retained.
 Software event object pools
 --------------------------
 
-Each event queue has separate 1024-object pools for parallel and atomic DPCI
-Rx priorities. The legacy ordered path shares the parallel pool; connected
-peer Tx queues use their destination Rx pools.
+Each available parallel, atomic and ordered DPCI Rx priority has a separate
+1024-object pool. Connected peer Tx queues use their destination Rx pools.
 
 Enqueue copies events into pooled objects, returned on dequeue independently
 of payload and atomic-context lifetime. RELEASE does not allocate objects.
@@ -115,6 +132,11 @@ Follow the stop and multiprocess drain requirements in `Portal lifetime`_.
 Pools are released only after all objects are returned and DPCI Rx detach
 succeeds; failed cleanup retains them.
 
+Select selftests with ``--vdev=event_dpaa2,selftest=atomic``, ``orp``, ``all``,
+or an exact case name. The ORP mbuf case reports ``ENOTSUP`` because the current
+stop path does not restore remaining ORP payload contexts. Full software
+selftests require all three software scheduling types on every event queue.
+
 Dequeue timeouts
 ---------------
 
@@ -310,8 +332,9 @@ Event sequence metadata
 
 DPAA2 uses the sequence dynfield to identify DCA and ORP metadata;
 a zero sequence value indicates no event metadata.
-Enqueue clears the sequence value before publishing an event mbuf and
-restores the metadata only for an unaccepted mbuf.
+Enqueue clears selected sequence values before publishing event mbufs and
+restores the original metadata for unaccepted mbufs. Software enqueue to
+parallel or atomic destinations preserves deferred upstream ORP metadata.
 Sequence metadata does not use a dynamic flag in ``ol_flags``.
 
 Ethernet Tx checks sequence metadata while building frame descriptors.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
index 914373a1d2..3c4952aa38 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
@@ -98,6 +98,7 @@ dpaa2_create_dpci_device(int vdev_fd __rte_unused,
 		dpci_node->dpci_id = attr.id;
 		dpci_node->rx_queue_num = attr.num_of_priorities;
 	}
+	dpci_node->svr_family = rte_fslmc_get_svr_family(obj->bus_info->svr);
 
 	if (dpci_node->rx_queue_num) {
 		dpci_node->rx_queue = rte_zmalloc(NULL,
@@ -257,6 +258,10 @@ void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci)
 	TAILQ_FOREACH(dpci_dev, &dpci_dev_list, next) {
 		if (dpci_dev != dpci)
 			continue;
+		if (dpci_dev->opr_queue_mask || dpci_dev->opr_restore_pending) {
+			DPAA2_BUS_ERR("DPCI.%d OPR cleanup is still pending", dpci_dev->dpci_id);
+			return;
+		}
 		for (i = 0; i < dpci_dev->rx_queue_num; i++) {
 			if (dpci_dev->rx_queue[i].event_ctx.attached) {
 				DPAA2_BUS_ERR("DPCI.%d Rx queue%d is still attached",
@@ -306,24 +311,88 @@ dpaa2_close_dpci_device(int object_id)
 	rte_free(dpci_dev);
 }
 
+static int
+dpaa2_dpci_restore(struct dpaa2_dpci_dev *dpci_dev)
+{
+	int ret;
+
+	if (!dpci_dev->opr_restore_pending)
+		return 0;
+	ret = dpci_enable(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token);
+	if (ret) {
+		DPAA2_BUS_ERR("DPCI.%d restore after OPR configuration failed: %d",
+			dpci_dev->dpci_id, ret);
+		return ret;
+	}
+	dpci_dev->opr_restore_pending = false;
+	return 0;
+}
+
+static int
+dpaa2_dpci_set_opr(struct dpaa2_dpci_dev *dpci_dev, uint16_t index,
+	enum dpaa2_queue_order_type order_type)
+{
+	struct opr_cfg ocfg = {0};
+	bool create = order_type == DPAA2_QUEUE_LOOSE_ORP_ORDER ||
+		order_type == DPAA2_QUEUE_STRICT_ORP_ORDER;
+	int ret, restore_ret;
+
+	/* Failed MC disable/enable commands may still change the device state. */
+	dpci_dev->opr_restore_pending = true;
+	ret = dpci_disable(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token);
+	if (ret) {
+		DPAA2_BUS_ERR("DPCI.%d disable before OPR configuration failed: %d",
+			dpci_dev->dpci_id, ret);
+	} else {
+		if (create) {
+			dpaa2_orp_config_helper(&ocfg,
+				order_type == DPAA2_QUEUE_STRICT_ORP_ORDER, dpci_dev->svr_family);
+		}
+		ret = dpci_set_opr(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token,
+			index, create ? OPR_OPT_CREATE : OPR_OPT_RETIRE, &ocfg);
+		if (ret) {
+			DPAA2_BUS_ERR("DPCI.%d Rx queue%u OPR %s failed: %d",
+				dpci_dev->dpci_id, index, create ? "create" : "retire", ret);
+		} else if (create) {
+			dpci_dev->opr_queue_mask |= RTE_BIT32(index);
+		} else {
+			dpci_dev->opr_queue_mask &= ~RTE_BIT32(index);
+		}
+	}
+	restore_ret = dpaa2_dpci_restore(dpci_dev);
+	return ret ? ret : restore_ret;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_attach)
 int
 rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
-	dpaa2_eventq_cb *rx_cb, struct dpaa2_queue **txq)
+	dpaa2_eventq_cb *rx_cb, enum dpaa2_queue_order_type order_type,
+	struct dpaa2_queue **txq)
 {
 	struct dpci_rx_queue_cfg rx_queue_cfg;
 	uint16_t i;
-	int ret;
+	int ret, cleanup_ret;
 	struct dpaa2_dpci_dev *peer_dpci;
-	struct dpaa2_event_ctx *event_ctx;
+	struct dpaa2_event_ctx *event_ctx = NULL;
+	bool orp = order_type == DPAA2_QUEUE_LOOSE_ORP_ORDER ||
+		order_type == DPAA2_QUEUE_STRICT_ORP_ORDER;
 
+	if ((unsigned int)order_type > DPAA2_QUEUE_STRICT_ORP_ORDER) {
+		DPAA2_BUS_ERR("DPCI.%u invalid queue order type %u",
+			dpci_dev->dpci_id, (unsigned int)order_type);
+		return -EINVAL;
+	}
 	if (!rx_cb) {
 		DPAA2_BUS_ERR("DPCI.%d attach requires an Rx callback",
 			dpci_dev->dpci_id);
 		return -EINVAL;
 	}
 
+	ret = dpaa2_dpci_restore(dpci_dev);
+	if (ret)
+		return ret;
+
 	memset(&rx_queue_cfg, 0, sizeof(struct dpci_rx_queue_cfg));
 	if (dpci_dev->dpci_id == dpci_dev->peer_id) {
 		peer_dpci = dpci_dev;
@@ -344,29 +413,40 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	/*Do settings to get the frame on a DPCON object*/
 	rx_queue_cfg.options = DPCI_QUEUE_OPT_DEST |
 		  DPCI_QUEUE_OPT_USER_CTX;
+	if (order_type == DPAA2_QUEUE_HOLD_ACTIVE_ORDER) {
+		rx_queue_cfg.options |= DPCI_QUEUE_OPT_HOLD_ACTIVE;
+		rx_queue_cfg.order_preservation_en = true;
+	}
 	rx_queue_cfg.dest_cfg.dest_type = dest_type;
 	rx_queue_cfg.dest_cfg.dest_id = dest_id;
 	rx_queue_cfg.dest_cfg.priority = priority;
-	rx_queue_cfg.order_preservation_en = 0;
 
 	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
-		if (!dpci_dev->rx_queue[i].event_ctx.attached)
+		if (!dpci_dev->rx_queue[i].event_ctx.attached &&
+			!(dpci_dev->opr_queue_mask & RTE_BIT32(i))) {
+			event_ctx = &dpci_dev->rx_queue[i].event_ctx;
 			break;
+		}
 	}
 	if (i >= dpci_dev->rx_queue_num || i >= peer_dpci->tx_queue_num) {
 		DPAA2_BUS_ERR("DPCI.%d No queue pair available!", dpci_dev->dpci_id);
 		return -EBUSY;
 	}
 
-	event_ctx = &dpci_dev->rx_queue[i].event_ctx;
+	if (orp) {
+		ret = dpaa2_dpci_set_opr(dpci_dev, i, order_type);
+		if (ret)
+			goto err_opr;
+	}
 	rx_queue_cfg.user_ctx = (uint64_t)event_ctx;
 	ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
 		dpci_dev->token, i, &rx_queue_cfg);
 	if (ret) {
 		DPAA2_BUS_ERR("DPCI.%d Rx queue%d setup failed: err(%d)",
 			dpci_dev->dpci_id, i, ret);
-		return ret;
+		goto err_opr;
 	}
+	event_ctx->order_type = order_type;
 	event_ctx->cb = rx_cb;
 	event_ctx->attached = true;
 
@@ -376,6 +456,16 @@ rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 		*txq = &peer_dpci->tx_queue[i];
 
 	return 0;
+
+err_opr:
+	if (orp && (dpci_dev->opr_queue_mask & RTE_BIT32(i))) {
+		cleanup_ret = dpaa2_dpci_set_opr(dpci_dev, i, DPAA2_QUEUE_NONE_ORDER);
+		if (cleanup_ret) {
+			DPAA2_BUS_ERR("DPCI.%d Rx queue%u OPR rollback failed: %d",
+				dpci_dev->dpci_id, i, cleanup_ret);
+		}
+	}
+	return ret;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_detach)
@@ -384,29 +474,37 @@ rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
 {
 	struct dpaa2_dpci_dev *peer_dpci = get_dpci_from_id(dpci_dev->peer_id);
 	struct dpci_rx_queue_cfg cfg = {
-		.options = DPCI_QUEUE_OPT_DEST | DPCI_QUEUE_OPT_USER_CTX,
+		.options = DPCI_QUEUE_OPT_DEST | DPCI_QUEUE_OPT_USER_CTX |
+			DPCI_QUEUE_OPT_HOLD_ACTIVE,
 		.dest_cfg = { .dest_type = DPCI_DEST_NONE },
+		.order_preservation_en = false,
 	};
 	uint16_t i;
 	int ret;
 
 	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
-		if (!dpci_dev->rx_queue[i].event_ctx.attached)
-			continue;
-		cfg.user_ctx = (uint64_t)&dpci_dev->rx_queue[i];
-		ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
-			dpci_dev->token, i, &cfg);
-		if (ret) {
-			DPAA2_BUS_ERR("DPCI.%d Rx queue%d detach failed: %d",
-				dpci_dev->dpci_id, i, ret);
-			return ret;
+		if (dpci_dev->rx_queue[i].event_ctx.attached) {
+			cfg.user_ctx = (uint64_t)&dpci_dev->rx_queue[i];
+			ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
+				dpci_dev->token, i, &cfg);
+			if (ret) {
+				DPAA2_BUS_ERR("DPCI.%d Rx queue%d detach failed: %d",
+					dpci_dev->dpci_id, i, ret);
+				return ret;
+			}
+			dpci_dev->rx_queue[i].event_ctx.attached = false;
+			dpci_dev->rx_queue[i].event_ctx.order_type = DPAA2_QUEUE_NONE_ORDER;
+			if (peer_dpci)
+				peer_dpci->tx_queue[i].event_ctx.env_pool = NULL;
+		}
+		if (dpci_dev->opr_queue_mask & RTE_BIT32(i)) {
+			ret = dpaa2_dpci_set_opr(dpci_dev, i, DPAA2_QUEUE_NONE_ORDER);
+			if (ret)
+				return ret;
 		}
-		dpci_dev->rx_queue[i].event_ctx.attached = false;
-		if (peer_dpci)
-			peer_dpci->tx_queue[i].event_ctx.env_pool = NULL;
 	}
 
-	return 0;
+	return dpaa2_dpci_restore(dpci_dev);
 }
 
 static struct rte_dpaa2_object rte_dpaa2_dpci_obj = {
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index b231a96348..5fc4b4496f 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -516,6 +516,9 @@ struct dpaa2_dpci_dev {
 	uint32_t peer_id;
 	uint16_t rx_queue_num;
 	uint16_t tx_queue_num;
+	uint32_t opr_queue_mask;
+	bool opr_restore_pending;
+	uint32_t svr_family;
 	struct dpaa2_queue *rx_queue;
 	struct dpaa2_queue *tx_queue;
 };
@@ -1027,16 +1030,22 @@ struct dpaa2_dpci_dev *rte_dpaa2_alloc_dpci_dev(void);
 __rte_internal
 void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci);
 
+/**
+ * Attach a free Rx queue with no ordering, hold-active, or loose/strict OPR.
+ * The callback, order type and returned peer Tx queue are published on success.
+ * After failure, detach before releasing the DPCI to finish pending OPR cleanup.
+ */
 __rte_internal
 int rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
 	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
-	dpaa2_eventq_cb *rx_cb, struct dpaa2_queue **txq);
+	dpaa2_eventq_cb *rx_cb, enum dpaa2_queue_order_type order_type,
+	struct dpaa2_queue **txq);
 
 /**
  * Detach all attached Rx queues of an exclusively owned DPCI.
  * The caller must quiesce producers and drain pending dequeues first.
- * Successfully detached queues are reusable; on an MC error, the failed
- * queue and remaining queues remain attached for a subsequent retry.
+ * Queues are reusable after detachment and OPR cleanup succeed. On an MC
+ * error, unresolved queue, OPR and device state is retained for retry.
  * Do not release the DPCI or its destinations until this returns zero.
  *
  * @return 0 on success, or the MC error code on failure.
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 17a62bcd3d..d702953339 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -56,6 +56,12 @@
  * Soft Event Flow is DPCI Instance
  */
 
+struct dpaa2_eventdev_dpci_qdesc {
+	uint8_t sched_type;
+	enum dpaa2_queue_order_type order_type;
+	dpaa2_eventq_cb *rx_cb;
+};
+
 #define DPAA2_EV_TX_RETRY_COUNT 10000
 #define DPAA2_EVENT_DRAIN_GRACE_MS 200ULL
 
@@ -662,7 +668,7 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	struct rte_event *ev_tx[MAX_TX_RING_SLOTS];
 	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS], *mbuf;
 	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
-	uint32_t dca_flags[MAX_TX_RING_SLOTS];
+	uint32_t dca_flags[MAX_TX_RING_SLOTS], seqn;
 	bool invalid_event = false;
 	void *obj;
 
@@ -713,11 +719,8 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 			dpci_txq[loop] = evq_info->dpci_txqs[event->sched_type];
 
 			/* Prepare enqueue descriptor */
-			qbman_eq_desc_clear(&eqdesc[loop]);
-			qbman_eq_desc_set_fq(&eqdesc[loop], dpci_txq[loop]->fqid);
-			qbman_eq_desc_set_no_orp(&eqdesc[loop], 0);
-			qbman_eq_desc_set_response(&eqdesc[loop], 0, 0);
-
+			mbuf = dpaa2_eventdev_mbuf(event);
+			seqn = mbuf ? *dpaa2_seqn(mbuf) : 0;
 			mbufs[loop] = NULL;
 			dca_flags[loop] = 0;
 			if (event->op == RTE_EVENT_OP_FORWARD) {
@@ -725,14 +728,24 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 				if (index != UINT8_MAX)
 					dca_flags[loop] = QBMAN_ENQUEUE_FLAG_DCA | index;
 			}
-			/* Preserve ORP metadata for a later Ethernet/crypto enqueue. */
-			mbuf = dpaa2_eventdev_mbuf(event);
-			if (mbuf && (*dpaa2_seqn(mbuf) & QBMAN_ENQUEUE_FLAG_DCA) &&
-				!(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
+			/* Keep deferred ORP metadata unless this enqueue restores it. */
+			if ((seqn & QBMAN_ENQUEUE_FLAG_DCA) &&
+				!(seqn & DPAA2_ENQUEUE_FLAG_ORP))
 				mbufs[loop] = mbuf;
-			if (dca_flags[loop]) {
-				qbman_eq_desc_set_dca(&eqdesc[loop], 1,
-					dca_flags[loop] & QBMAN_EQCR_DCA_IDXMASK, 0);
+			if (event->sched_type != RTE_SCHED_TYPE_ORDERED)
+				seqn = 0;
+			else if (seqn & DPAA2_ENQUEUE_FLAG_ORP) {
+				mbufs[loop] = mbuf;
+				/* Software injection restores upstream ORP in loose mode. */
+				seqn &= ~DPAA2_EQCR_STRICT_MASK;
+			}
+			ret = dpaa2_set_enqueue_desc(dpci_txq[loop], seqn, &eqdesc[loop],
+				dca_flags[loop], NULL);
+			if (ret) {
+				rte_errno = -ret;
+				DPAA2_EVENTDEV_ERR("Failed(%d) to set eq descriptor", ret);
+				invalid_event = true;
+				goto send_partial;
 			}
 
 			memset(&fd_arr[loop], 0, sizeof(struct qbman_fd));
@@ -847,6 +860,21 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 	ev->impl_opaque = qbman_get_dqrr_idx(dq) + 1;
 }
 
+static void
+dpaa2_eventdev_process_order(struct dpaa2_dpio_dev *dpio_dev,
+	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
+{
+	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
+	const struct dpaa2_event_ctx *event_ctx = ctx;
+	struct rte_mbuf *mbuf;
+
+	dpaa2_eventdev_rx_get_event(fd, event_ctx, ev);
+	mbuf = dpaa2_eventdev_mbuf(ev);
+	if (mbuf)
+		dpaa2_dq_order_save(dq, mbuf, event_ctx->order_type);
+	qbman_swp_dqrr_consume(dpio_dev->sw_portal, dq);
+}
+
 static void
 dpaa2_eventdev_bind_worker(struct dpaa2_event_port *runtime)
 {
@@ -943,10 +971,12 @@ dpaa2_eventdev_drain_check_event(const struct dpaa2_event_ctx *ctx,
 	if (!ctx)
 		return 0;
 	if (ctx->cb == dpaa2_eventdev_process_parallel ||
-		ctx->cb == dpaa2_eventdev_process_atomic) {
+		ctx->cb == dpaa2_eventdev_process_atomic ||
+		ctx->cb == dpaa2_eventdev_process_order) {
 		event = (const void *)DPAA2_GET_FD_ADDR(qbman_result_DQ_fd(dq));
 		mbuf = dpaa2_eventdev_mbuf(event);
-		if (!mbuf || !(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
+		if (!mbuf || (ctx->cb != dpaa2_eventdev_process_order &&
+			!(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP)))
 			return 0;
 	} else if (ctx->ev.sched_type != RTE_SCHED_TYPE_ORDERED) {
 		return 0;
@@ -2238,6 +2268,12 @@ static struct eventdev_ops dpaa2_eventdev_ops = {
 	.crypto_adapter_stop		= dpaa2_eventdev_crypto_stop,
 };
 
+static const struct dpaa2_eventdev_dpci_qdesc s_dpaa2_eventdev_dpci_qdesc[] = {
+	{ RTE_SCHED_TYPE_PARALLEL, DPAA2_QUEUE_NONE_ORDER, dpaa2_eventdev_process_parallel },
+	{ RTE_SCHED_TYPE_ATOMIC, DPAA2_QUEUE_HOLD_ACTIVE_ORDER, dpaa2_eventdev_process_atomic },
+	{ RTE_SCHED_TYPE_ORDERED, DPAA2_QUEUE_LOOSE_ORP_ORDER, dpaa2_eventdev_process_order },
+};
+
 static int
 dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 {
@@ -2250,7 +2286,9 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 	struct dpaa2_queue *rxq;
 	char pool_name[RTE_MEMPOOL_NAMESIZE];
 	uint32_t slot, i;
+	uint16_t max_dpci_queues;
 	int ret, cleanup_ret;
+	const struct dpaa2_eventdev_dpci_qdesc *dpci_qdesc;
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY && dpaa2_pending_cleanup) {
 		ret = dpaa2_eventdev_release_resources(dpaa2_pending_cleanup);
@@ -2309,19 +2347,18 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 
 		dpci_dev = rte_dpaa2_alloc_dpci_dev();
 		if (!dpci_dev) {
-			rte_dpaa2_free_dpcon_dev(dpcon_dev);
-			evq_info->dpcon = NULL;
-			break;
+			DPAA2_EVENTDEV_WARN("No DPCI available for event queue %u; native adapters only",
+				priv->max_event_queues);
+			goto queue_ready;
 		}
 		evq_info->dpci = dpci_dev;
 
-		if (dpci_dev->rx_queue_num < DPAA2_EVENT_DPCI_MAX_QUEUES) {
-			DPAA2_EVENTDEV_ERR("DPCI.%u requires two Rx priorities",
-				dpci_dev->dpci_id);
-			ret = -EINVAL;
-			goto cleanup;
+		max_dpci_queues = RTE_MIN(dpci_dev->rx_queue_num, DPAA2_EVENT_DPCI_MAX_QUEUES);
+		if (max_dpci_queues < DPAA2_EVENT_DPCI_MAX_QUEUES) {
+			DPAA2_EVENTDEV_WARN("DPCI.%u supports %u software scheduling types",
+				dpci_dev->dpci_id, max_dpci_queues);
 		}
-		for (i = 0; i < DPAA2_EVENT_DPCI_MAX_QUEUES; i++) {
+		for (i = 0; i < max_dpci_queues; i++) {
 			rxq = &dpci_dev->rx_queue[i];
 			snprintf(pool_name, sizeof(pool_name), "dpci%u_qid%u_env",
 				dpci_dev->dpci_id, i);
@@ -2335,37 +2372,25 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 					dpci_dev->dpci_id, i, ret);
 				goto cleanup;
 			}
+			dpci_qdesc = &s_dpaa2_eventdev_dpci_qdesc[i];
+			ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
+				dpcon_dev->dpcon_id, 0, dpci_qdesc->rx_cb, dpci_qdesc->order_type,
+				&evq_info->dpci_txqs[dpci_qdesc->sched_type]);
+			if (ret) {
+				DPAA2_EVENTDEV_ERR("DPCI.%u Rx priority%u attach failed: %d",
+					dpci_dev->dpci_id, i, ret);
+				goto cleanup;
+			}
 		}
 
-		ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
-			dpcon_dev->dpcon_id, 0,
-			dpaa2_eventdev_process_parallel,
-			&evq_info->dpci_txqs[RTE_SCHED_TYPE_PARALLEL]);
-		if (ret) {
-			DPAA2_EVENTDEV_ERR("DPCI attach parallel RX failed: err(%d)", ret);
-			goto cleanup;
-		}
-
-		ret = rte_dpaa2_dpci_link_attach(dpci_dev, DPCI_DEST_DPCON,
-			dpcon_dev->dpcon_id, 0,
-			dpaa2_eventdev_process_atomic,
-			&evq_info->dpci_txqs[RTE_SCHED_TYPE_ATOMIC]);
-		if (ret) {
-			DPAA2_EVENTDEV_ERR("DPCI attach atomic RX failed: err(%d)", ret);
-			goto cleanup;
-		}
-
-		/* Preserve the existing ordered-event path through the parallel queue. */
-		evq_info->dpci_txqs[RTE_SCHED_TYPE_ORDERED] =
-			evq_info->dpci_txqs[RTE_SCHED_TYPE_PARALLEL];
-
+queue_ready:
 		evq_info->valid = true;
 
 		priv->max_event_queues++;
 	} while (priv->max_event_queues < DPAA2_EVENT_MAX_QUEUES);
 
 	if (!priv->max_event_queues) {
-		DPAA2_EVENTDEV_ERR("No DPCI/DPCON resources for event device %s", name);
+		DPAA2_EVENTDEV_ERR("No DPCON resources for event device %s", name);
 		ret = -ENODEV;
 		goto cleanup;
 	}
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index cd06cde51c..12d608ca50 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -35,6 +35,7 @@
 enum {
 	DPAA2_EVENT_DPCI_PARALLEL_QUEUE,
 	DPAA2_EVENT_DPCI_ATOMIC_QUEUE,
+	DPAA2_EVENT_DPCI_ORDERED_QUEUE,
 	DPAA2_EVENT_DPCI_MAX_QUEUES
 };
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index e8f3d8e05d..b3c4676edf 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -3,6 +3,7 @@
  */
 
 #include <errno.h>
+#include <string.h>
 #include <unistd.h>
 
 #include <rte_byteorder.h>
@@ -18,6 +19,7 @@
 #include <rte_event_eth_rx_adapter.h>
 #include <rte_event_eth_tx_adapter.h>
 #include <rte_hexdump.h>
+#include <rte_kvargs.h>
 #include <rte_mbuf.h>
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
@@ -50,6 +52,8 @@ static int total;
 static int passed;
 static int failed;
 static int unsupported;
+static char test_filter[128];
+static bool mbuf_event_cleanup_pending;
 
 static int evdev;
 static struct rte_mempool *eventdev_test_mempool;
@@ -1497,6 +1501,449 @@ test_simple_enqdeq_parallel(void)
 	return test_simple_enqdeq(RTE_SCHED_TYPE_PARALLEL);
 }
 
+static int
+test_dpci_order_type_guard(void)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	struct dpaa2_dpci_dev dpci = {0};
+	struct dpaa2_queue *txq = priv->evq_info[0].dpci_txqs[RTE_SCHED_TYPE_PARALLEL];
+	struct dpaa2_queue *saved_txq = txq;
+	dpaa2_eventq_cb *cb;
+	const enum dpaa2_queue_order_type invalid[] = {
+		(enum dpaa2_queue_order_type)-1,
+		(enum dpaa2_queue_order_type)(DPAA2_QUEUE_STRICT_ORP_ORDER + 1),
+	};
+	uint32_t i;
+	int ret;
+
+	if (!priv->evq_info[0].dpci || !txq) {
+		DPAA2_EVENTDEV_INFO("DPCI order-type test requires a parallel software queue");
+		return -ENOTSUP;
+	}
+	cb = priv->evq_info[0].dpci->rx_queue[0].event_ctx.cb;
+	for (i = 0; i < RTE_DIM(invalid); i++) {
+		ret = rte_dpaa2_dpci_link_attach(&dpci, DPCI_DEST_NONE, 0, 0,
+			cb, invalid[i], &txq);
+		RTE_TEST_ASSERT_EQUAL(ret, -EINVAL, "Invalid DPCI order type accepted");
+		RTE_TEST_ASSERT_EQUAL(txq, saved_txq, "Failed attach changed the Tx queue output");
+	}
+	return 0;
+}
+
+static int
+test_ordered_opr_config(void)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	struct dpaa2_dpci_dev *dpci = priv->evq_info[0].dpci;
+	struct opr_cfg cfg;
+	struct opr_qry qry;
+	int ret;
+
+	if (!priv->evq_info[0].dpci_txqs[RTE_SCHED_TYPE_ORDERED])
+		return -ENOTSUP;
+
+	ret = dpci_get_opr(&dpci->dpci, CMD_PRI_LOW, dpci->token,
+		DPAA2_EVENT_DPCI_ORDERED_QUEUE, &cfg, &qry);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to query ordered DPCI OPR");
+	RTE_TEST_ASSERT(qry.enable, "Ordered DPCI OPR is not enabled");
+	RTE_TEST_ASSERT(cfg.oloe, "Ordered DPCI OPR is not configured for loose ordering");
+	return 0;
+}
+
+static const uint8_t test_mbuf_event_order[MAX_EVENTS] = {7, 0, 6, 1, 5, 2, 4, 3};
+
+struct test_mbuf_event_payload {
+	uint32_t index;
+	uint32_t original_seqn;
+};
+
+struct test_mbuf_event_state {
+	struct rte_mbuf *mbufs[MAX_EVENTS];
+	bool queued[MAX_EVENTS];
+	uint32_t flushed;
+	int error;
+};
+
+static int
+test_mbuf_event_index(const struct test_mbuf_event_state *state, const struct rte_mbuf *mbuf)
+{
+	if (!mbuf)
+		return -1;
+	for (unsigned int i = 0; i < MAX_EVENTS; i++)
+		if (state->mbufs[i] == mbuf)
+			return i;
+	return -1;
+}
+
+static int
+test_mbuf_event_enqueue(struct test_mbuf_event_state *state,
+	const struct rte_event events[], uint16_t count)
+{
+	uint8_t indices[MAX_EVENTS];
+	uint16_t sent = 0, n, i;
+	uint64_t start = rte_get_timer_cycles();
+	int index;
+
+	RTE_TEST_ASSERT(count <= MAX_EVENTS, "Too many mbuf-backed events");
+	for (i = 0; i < count; i++) {
+		index = test_mbuf_event_index(state, events[i].mbuf);
+		RTE_TEST_ASSERT(index >= 0 && !state->queued[index],
+			"Event enqueue does not own its payload");
+		indices[i] = index;
+	}
+	while (sent < count) {
+		n = rte_event_enqueue_burst(evdev, 0, &events[sent], count - sent);
+		for (i = 0; i < n; i++)
+			state->queued[indices[sent + i]] = true;
+		sent += n;
+		if (sent == count)
+			return 0;
+		if (rte_get_timer_cycles() - start >= rte_get_timer_hz()) {
+			DPAA2_EVENTDEV_ERR("Mbuf event enqueue timed out after %u of %u events",
+				sent, count);
+			return -ETIMEDOUT;
+		}
+		rte_pause();
+	}
+	return 0;
+}
+
+static int
+test_mbuf_event_inject(struct test_mbuf_event_state *state, struct rte_event events[],
+	uint8_t sched_type, const uint8_t *order)
+{
+	struct test_mbuf_event_payload *payload;
+	uint16_t i;
+
+	for (i = 0; i < MAX_EVENTS; i++) {
+		state->mbufs[i] = rte_pktmbuf_alloc(eventdev_test_mempool);
+		RTE_TEST_ASSERT_NOT_NULL(state->mbufs[i], "Event mbuf allocation failed");
+		*dpaa2_seqn(state->mbufs[i]) = DPAA2_INVALID_MBUF_SEQN;
+		payload = (void *)rte_pktmbuf_append(state->mbufs[i], sizeof(*payload));
+		RTE_TEST_ASSERT_NOT_NULL(payload, "Insufficient space for event test payload");
+		*payload = (struct test_mbuf_event_payload) {.index = order ? order[i] : i};
+		events[i] = (struct rte_event) {
+			.event_type = RTE_EVENT_TYPE_ETHDEV,
+			.op = RTE_EVENT_OP_NEW,
+			.sched_type = sched_type,
+			.queue_id = 0,
+			.flow_id = 0,
+			.mbuf = state->mbufs[i],
+		};
+	}
+	return test_mbuf_event_enqueue(state, events, MAX_EVENTS);
+}
+
+static int
+test_mbuf_event_dequeued(struct test_mbuf_event_state *state, const struct rte_event *event)
+{
+	int index;
+
+	RTE_TEST_ASSERT(event->event_type == RTE_EVENT_TYPE_ETHDEV,
+		"Dequeue returned a non-mbuf event");
+	index = test_mbuf_event_index(state, event->mbuf);
+	RTE_TEST_ASSERT(index >= 0 && state->queued[index], "Unexpected event payload");
+	state->queued[index] = false;
+	return 0;
+}
+
+static int
+test_mbuf_event_dequeue(struct test_mbuf_event_state *state, struct rte_event *event,
+	uint8_t sched_type, uint8_t *owner)
+{
+	uint64_t start = rte_get_timer_cycles();
+	uint8_t ports = sched_type == RTE_SCHED_TYPE_ATOMIC ? 2 : 1, port;
+	uint16_t n = 0;
+	int ret;
+
+	do {
+		for (port = 0; port < ports; port++) {
+			n = rte_event_dequeue_burst(evdev, port, event, 1, 0);
+			if (n)
+				break;
+		}
+		if (n)
+			break;
+		if ((rte_get_timer_cycles() - start) > rte_get_timer_hz())
+			break;
+		rte_pause();
+	} while (1);
+	if (!n) {
+		DPAA2_EVENTDEV_ERR("Mbuf event dequeue timed out");
+		return -ETIMEDOUT;
+	}
+	if (owner)
+		*owner = port;
+	ret = test_mbuf_event_dequeued(state, event);
+	if (ret)
+		return ret;
+	RTE_TEST_ASSERT(event->sched_type == sched_type && event->queue_id == 0,
+		"Event scheduling metadata changed");
+	return 0;
+}
+
+static void
+test_mbuf_event_stop_flush(uint8_t dev_id __rte_unused, struct rte_event event, void *arg)
+{
+	struct test_mbuf_event_state *state = arg;
+	int index = event.event_type == RTE_EVENT_TYPE_ETHDEV ?
+		test_mbuf_event_index(state, event.mbuf) : -1;
+
+	if (index < 0 || !state->queued[index]) {
+		DPAA2_EVENTDEV_ERR("Unexpected payload in mbuf event stop flush");
+		state->error = -EIO;
+		return;
+	}
+	state->queued[index] = false;
+	if (*dpaa2_seqn(event.mbuf) & DPAA2_ENQUEUE_FLAG_ORP) {
+		DPAA2_EVENTDEV_ERR("Mbuf event stop flush did not complete the ORP sequence");
+		state->error = -EIO;
+		return;
+	}
+	rte_pktmbuf_free(event.mbuf);
+	state->mbufs[index] = NULL;
+	state->flushed++;
+}
+
+static int
+test_mbuf_event_cleanup(struct test_mbuf_event_state *state, bool ordered)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	int ret, stop_ret = 0, result = 0;
+	uint16_t i;
+	struct rte_event event;
+
+	if (ordered) {
+		ret = eventdev_link_consumers(0);
+		if (ret)
+			result = ret;
+		for (i = 0; i < MAX_EVENTS; i++) {
+			if (!state->mbufs[i] || state->queued[i] ||
+				!(*dpaa2_seqn(state->mbufs[i]) & DPAA2_ENQUEUE_FLAG_ORP))
+				continue;
+			/* Parallel forwarding retains the tuple for the driver's stop drain. */
+			event = (struct rte_event) {
+				.event_type = RTE_EVENT_TYPE_ETHDEV,
+				.op = RTE_EVENT_OP_FORWARD,
+				.sched_type = RTE_SCHED_TYPE_PARALLEL,
+				.queue_id = 0,
+				.mbuf = state->mbufs[i],
+			};
+			ret = test_mbuf_event_enqueue(state, &event, 1);
+			if (!result && ret)
+				result = ret;
+		}
+	}
+	rte_event_dev_stop(evdev);
+	if (priv->drain_pending || state->error) {
+		DPAA2_EVENTDEV_ERR("Mbuf event selftest stop/drain did not complete");
+		stop_ret = state->error ? state->error : -EIO;
+		mbuf_event_cleanup_pending = true;
+	}
+	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+	if (ret) {
+		DPAA2_EVENTDEV_ERR("Mbuf event flush callback removal failed: %d", ret);
+		if (!stop_ret)
+			stop_ret = ret;
+		mbuf_event_cleanup_pending = true;
+	}
+	if (!result)
+		result = stop_ret;
+	for (i = 0; i < MAX_EVENTS; i++) {
+		if (!stop_ret && state->mbufs[i] && !state->queued[i] &&
+			!(*dpaa2_seqn(state->mbufs[i]) & DPAA2_ENQUEUE_FLAG_ORP)) {
+			rte_pktmbuf_free(state->mbufs[i]);
+			state->mbufs[i] = NULL;
+		}
+		if (state->mbufs[i]) {
+			DPAA2_EVENTDEV_ERR("Retaining selftest after incomplete cleanup");
+			mbuf_event_cleanup_pending = true;
+			if (!result)
+				result = -EIO;
+		}
+	}
+	return result;
+}
+
+static int
+test_dpci_orp_reorder_run(struct test_mbuf_event_state *state)
+{
+	struct rte_event source[MAX_EVENTS], shuffled[MAX_EVENTS], received;
+	struct test_mbuf_event_payload *payload;
+	uint32_t original_seqns[MAX_EVENTS];
+	uint16_t base = 0, orpid = 0, id, sequence, i;
+	int ret;
+
+	ret = test_mbuf_event_inject(state, source, RTE_SCHED_TYPE_ORDERED, NULL);
+	if (ret)
+		return ret;
+	for (i = 0; i < MAX_EVENTS; i++) {
+		ret = test_mbuf_event_dequeue(state, &source[i], RTE_SCHED_TYPE_ORDERED, NULL);
+		if (ret)
+			return ret;
+		payload = rte_pktmbuf_mtod(source[i].mbuf, struct test_mbuf_event_payload *);
+		RTE_TEST_ASSERT_EQUAL(payload->index, i, "Source event order changed");
+		original_seqns[i] = *dpaa2_seqn(source[i].mbuf);
+		RTE_TEST_ASSERT(original_seqns[i] & DPAA2_ENQUEUE_FLAG_ORP,
+			"Ordered dequeue did not save an OPR tuple in the mbuf");
+		payload->original_seqn = original_seqns[i];
+		DPAA2_SEQN_GET_ORP(original_seqns[i], id, sequence);
+		if (!i) {
+			base = sequence;
+			orpid = id;
+		}
+		RTE_TEST_ASSERT(id == orpid && sequence == (base + i),
+			"Source OPR sequence is not contiguous");
+	}
+	DPAA2_EVENTDEV_INFO("ORP %u: restoring %u sequences through event API in shuffled order",
+		orpid, MAX_EVENTS);
+	for (i = 0; i < MAX_EVENTS; i++) {
+		shuffled[i] = source[test_mbuf_event_order[i]];
+		shuffled[i].op = RTE_EVENT_OP_FORWARD;
+	}
+	ret = test_mbuf_event_enqueue(state, shuffled, MAX_EVENTS);
+	if (ret)
+		return ret;
+	for (i = 0; i < MAX_EVENTS; i++) {
+		ret = test_mbuf_event_dequeue(state, &received, RTE_SCHED_TYPE_ORDERED, NULL);
+		if (ret)
+			return ret;
+		payload = rte_pktmbuf_mtod(received.mbuf, struct test_mbuf_event_payload *);
+		RTE_TEST_ASSERT(payload->index == i && payload->original_seqn == original_seqns[i],
+			"ORP output %u is not in original sequence order", i);
+	}
+	return 0;
+}
+
+static void
+eventdev_mbuf_event_teardown(void)
+{
+	if (mbuf_event_cleanup_pending) {
+		DPAA2_EVENTDEV_ERR("Retaining mbuf event test resources after incomplete cleanup");
+		return;
+	}
+	eventdev_teardown();
+}
+
+static int
+test_dpci_atomic_order_run(struct test_mbuf_event_state *state)
+{
+	struct rte_event events[MAX_EVENTS], received, competing;
+	struct test_mbuf_event_payload *payload;
+	uint32_t i;
+	uint8_t owner = 0;
+	uint64_t start;
+	uint16_t n = 0;
+	int ret, index;
+
+	ret = test_mbuf_event_inject(state, events, RTE_SCHED_TYPE_ATOMIC, test_mbuf_event_order);
+	if (ret)
+		return ret;
+	for (i = 0; i < MAX_EVENTS; i++) {
+		ret = test_mbuf_event_dequeue(state, &received, RTE_SCHED_TYPE_ATOMIC, &owner);
+		if (ret)
+			return ret;
+		payload = rte_pktmbuf_mtod(received.mbuf, struct test_mbuf_event_payload *);
+		RTE_TEST_ASSERT(received.flow_id == 0 && payload->index == test_mbuf_event_order[i],
+			"Atomic same-flow output changed the submission order at event %u", i);
+		RTE_TEST_ASSERT(received.impl_opaque, "Atomic event has no held context");
+		start = rte_get_timer_cycles();
+		do {
+			n = rte_event_dequeue_burst(evdev, owner ^ 1, &competing, 1, 0);
+			if (n) {
+				ret = test_mbuf_event_dequeued(state, &competing);
+				if (ret)
+					return ret;
+				DPAA2_EVENTDEV_ERR("Atomic flow reached another port before context release");
+				return -EIO;
+			}
+			if ((rte_get_timer_cycles() - start) > (rte_get_timer_hz() / 100))
+				break;
+			rte_pause();
+		} while (1);
+		received.op = RTE_EVENT_OP_RELEASE;
+		RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, owner, &received, 1),
+			1, "Atomic context release failed");
+		index = test_mbuf_event_index(state, received.mbuf);
+		rte_pktmbuf_free(received.mbuf);
+		state->mbufs[index] = NULL;
+	}
+	return 0;
+}
+
+static int
+test_dpci_mbuf_order(bool ordered)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	uint8_t sched_type = ordered ? RTE_SCHED_TYPE_ORDERED : RTE_SCHED_TYPE_ATOMIC;
+	struct dpaa2_queue *txq = priv->evq_info[0].dpci_txqs[sched_type];
+	struct dpaa2_queue *parallel = priv->evq_info[0].dpci_txqs[RTE_SCHED_TYPE_PARALLEL];
+	/* Remain valid if an incomplete drain retains the registered callback. */
+	static struct test_mbuf_event_state state;
+	uint32_t ports, available, parallel_available = 0, mbuf_available;
+	uint8_t required_ports = ordered ? 1 : 2, queue = 0;
+	int ret, cleanup_ret;
+
+	if (ordered) {
+		DPAA2_EVENTDEV_INFO("ORP mbuf selftest requires unsupported software ORP stop recovery");
+		return -ENOTSUP;
+	}
+	if (!txq || (ordered && !parallel)) {
+		DPAA2_EVENTDEV_INFO("DPCI %s test requires %u Rx priorities on queue 0",
+			ordered ? "ORP" : "atomic", ordered ? 3 : 2);
+		return -ENOTSUP;
+	}
+	if (ordered) {
+		ret = test_ordered_opr_config();
+		if (ret)
+			return ret;
+	}
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &ports), "Failed to query event ports");
+	if (ports < required_ports)
+		return -ENOTSUP;
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0), "Failed to unlink consumers");
+	for (unsigned int i = 0; i < required_ports; i++)
+		RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, i, &queue, NULL, 1),
+			1, "Failed to link test queue to port %u", i);
+	available = rte_mempool_avail_count(txq->event_ctx.env_pool);
+	mbuf_available = rte_mempool_avail_count(eventdev_test_mempool);
+	if (ordered)
+		parallel_available = rte_mempool_avail_count(parallel->event_ctx.env_pool);
+	memset(&state, 0, sizeof(state));
+	ret = rte_event_dev_stop_flush_callback_register(evdev, test_mbuf_event_stop_flush, &state);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to register mbuf event cleanup callback");
+	ret = ordered ? test_dpci_orp_reorder_run(&state) : test_dpci_atomic_order_run(&state);
+	cleanup_ret = test_mbuf_event_cleanup(&state, ordered);
+	if (!ret)
+		ret = cleanup_ret;
+	if (ret)
+		return ret;
+	RTE_TEST_ASSERT_EQUAL(rte_mempool_avail_count(txq->event_ctx.env_pool), available,
+		"Test did not reclaim its event objects");
+	RTE_TEST_ASSERT_EQUAL(rte_mempool_avail_count(eventdev_test_mempool), mbuf_available,
+		"Test did not reclaim its mbufs");
+	if (ordered) {
+		RTE_TEST_ASSERT_EQUAL(state.flushed, MAX_EVENTS, "Stop did not reclaim all ORP payloads");
+		RTE_TEST_ASSERT_EQUAL(rte_mempool_avail_count(parallel->event_ctx.env_pool),
+			parallel_available, "ORP cleanup did not reclaim parallel event objects");
+		return test_ordered_opr_config();
+	}
+	return 0;
+}
+
+static int
+test_dpci_orp_reorder(void)
+{
+	return test_dpci_mbuf_order(true);
+}
+
+static int
+test_dpci_atomic_order(void)
+{
+	return test_dpci_mbuf_order(false);
+}
+
 /*
  * Generate a prescribed number of events and spread them across available
  * queues. On dequeue, using single event port(port 0) verify the enqueued
@@ -1658,6 +2105,88 @@ dpaa2_test_stop_flush_cb(uint8_t dev_id, struct rte_event event, void *arg)
 		*count = *count + 1;
 }
 
+static int
+test_event_object_pool(void)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	struct dpaa2_eventq *evq = &priv->evq_info[0];
+	struct rte_mempool *pools[DPAA2_EVENT_DPCI_MAX_QUEUES];
+	struct rte_event events[] = {
+		{ .event_type = RTE_EVENT_TYPE_CPU, .op = RTE_EVENT_OP_NEW,
+		  .sched_type = RTE_SCHED_TYPE_PARALLEL, .queue_id = 0 },
+		{ .event_type = RTE_EVENT_TYPE_CPU, .op = RTE_EVENT_OP_NEW,
+		  .sched_type = RTE_SCHED_TYPE_ATOMIC, .queue_id = 0 },
+		{ .event_type = RTE_EVENT_TYPE_CPU, .op = RTE_EVENT_OP_NEW,
+		  .sched_type = RTE_SCHED_TYPE_ORDERED, .queue_id = 0 },
+	};
+	struct rte_event received;
+	static unsigned int count;
+	uint64_t deadline;
+	uint32_t i, j, round;
+	uint16_t n;
+	int ret;
+
+	for (i = 0; i < RTE_DIM(events); i++) {
+		if (!evq->dpci_txqs[events[i].sched_type]) {
+			DPAA2_EVENTDEV_INFO("Pool selftest requires all three software scheduling types");
+			return -ENOTSUP;
+		}
+		pools[i] = evq->dpci_txqs[events[i].sched_type]->event_ctx.env_pool;
+		RTE_TEST_ASSERT_NOT_NULL(pools[i], "Missing event pool %u", i);
+		RTE_TEST_ASSERT_EQUAL(pools[i], evq->dpci->rx_queue[i].event_ctx.env_pool,
+			"Tx pool does not belong to destination Rx priority %u", i);
+		for (j = 0; j < i; j++)
+			RTE_TEST_ASSERT(pools[i] != pools[j], "Rx priorities share an event pool");
+	}
+
+	for (round = 0; round < 2; round++) {
+		RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0), "Failed to unlink queues");
+		for (i = 0; i < RTE_DIM(pools); i++)
+			RTE_TEST_ASSERT(rte_mempool_full(pools[i]), "Event pool was not reclaimed");
+		for (i = 0; i < DPAA2_DPCI_EVENT_POOL_SIZE; i++) {
+			for (j = 0; j < RTE_DIM(events); j++) {
+				if (!j && i + 1 == DPAA2_DPCI_EVENT_POOL_SIZE)
+					continue;
+				RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0,
+					&events[j], 1), 1, "Event injection failed for pool %u", j);
+			}
+		}
+		RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0, events,
+			RTE_DIM(events)), 1, "Pool exhaustion lost the accepted prefix");
+		RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0, events, 1),
+			0, "Enqueue exceeded pool capacity");
+
+		RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1), "Failed to relink queues");
+		deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+		do {
+			n = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+			if (n || rte_get_timer_cycles() >= deadline)
+				break;
+		} while (1);
+		RTE_TEST_ASSERT_EQUAL(n, 1, "Pooled event dequeue timed out");
+		RTE_TEST_ASSERT_EQUAL(rte_mempool_avail_count(pools[0]) +
+			rte_mempool_avail_count(pools[1]) + rte_mempool_avail_count(pools[2]),
+			1, "Dequeue did not return exactly one event object");
+		received.op = RTE_EVENT_OP_RELEASE;
+		RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0, &received, 1),
+			1, "Pooled event release failed");
+
+		count = 0;
+		ret = rte_event_dev_stop_flush_callback_register(evdev,
+			dpaa2_test_stop_flush_cb, &count);
+		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to register pool flush callback");
+		rte_event_dev_stop(evdev);
+		ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to unregister pool flush callback");
+		RTE_TEST_ASSERT_EQUAL(count, 3U * DPAA2_DPCI_EVENT_POOL_SIZE - 1,
+			"Stop lost pooled events");
+		for (i = 0; i < RTE_DIM(pools); i++)
+			RTE_TEST_ASSERT(rte_mempool_full(pools[i]), "Stop did not reclaim event pool");
+		RTE_TEST_ASSERT_SUCCESS(rte_event_dev_start(evdev), "Pool restart failed");
+	}
+	return 0;
+}
+
 static int
 test_multiprocess_stop_compat(void)
 {
@@ -2071,7 +2600,9 @@ static void dpaa2_test_run(int (*setup)(void), void (*tdown)(void),
 {
 	int ret;
 
-	if (failed)
+	if (failed || mbuf_event_cleanup_pending)
+		return;
+	if (test_filter[0] && strcmp(test_filter, name))
 		return;
 	ret = setup();
 	if (ret)
@@ -2093,12 +2624,63 @@ static void dpaa2_test_run(int (*setup)(void), void (*tdown)(void),
 	tdown();
 }
 
+static int
+test_filter_set(const char *key __rte_unused, const char *value, void *opaque __rte_unused)
+{
+	const char *name = value;
+	size_t length;
+
+	if (!value) {
+		DPAA2_EVENTDEV_ERR("selftest requires all, orp, atomic, or an exact case name");
+		return -EINVAL;
+	}
+	if (!strcmp(value, "orp"))
+		name = "test_dpci_orp_reorder";
+	else if (!strcmp(value, "atomic"))
+		name = "test_dpci_atomic_order";
+	else if (!strcmp(value, "all"))
+		name = "";
+	length = strlen(name);
+	if (length >= sizeof(test_filter)) {
+		DPAA2_EVENTDEV_ERR("Selftest case name is too long");
+		return -EINVAL;
+	}
+	memcpy(test_filter, name, length + 1);
+	return 0;
+}
+
+static int
+test_filter_init(void)
+{
+	const struct rte_device *device = rte_eventdevs[evdev].device;
+	struct rte_kvargs *kvargs;
+	int ret;
+
+	test_filter[0] = '\0';
+	if (!device || !device->devargs || !device->devargs->args ||
+		!device->devargs->args[0])
+		return 0;
+	kvargs = rte_kvargs_parse(device->devargs->args, NULL);
+	if (!kvargs) {
+		DPAA2_EVENTDEV_ERR("Cannot parse selftest arguments");
+		return -EINVAL;
+	}
+	ret = rte_kvargs_process(kvargs, "selftest", test_filter_set, NULL);
+	rte_kvargs_free(kvargs);
+	return ret;
+}
+
 int
 test_eventdev_dpaa2(void)
 {
 	struct dpaa2_eventdev *priv;
-	int ret;
+	uint32_t i;
+	int ret, cleanup_ret;
 
+	if (mbuf_event_cleanup_pending) {
+		DPAA2_EVENTDEV_ERR("Previous mbuf event test cleanup failed; use a fresh process");
+		return -EBUSY;
+	}
 	total = passed = failed = unsupported = 0;
 	ret = testsuite_setup();
 	if (ret)
@@ -2111,6 +2693,26 @@ test_eventdev_dpaa2(void)
 		return -ENOTSUP;
 	}
 
+	ret = test_filter_init();
+	if (ret)
+		goto cleanup;
+	for (i = 0; i < priv->max_event_queues; i++) {
+		if (!test_filter[0] &&
+			(!priv->evq_info[i].dpci ||
+			 !priv->evq_info[i].dpci_txqs[RTE_SCHED_TYPE_PARALLEL] ||
+			 !priv->evq_info[i].dpci_txqs[RTE_SCHED_TYPE_ATOMIC] ||
+			 !priv->evq_info[i].dpci_txqs[RTE_SCHED_TYPE_ORDERED])) {
+			DPAA2_EVENTDEV_INFO("Full software selftests require all scheduling types on every queue");
+			ret = -ENOTSUP;
+			goto cleanup;
+		}
+	}
+
+	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_mbuf_event_teardown,
+			test_dpci_atomic_order);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_mbuf_event_teardown,
+			test_dpci_orp_reorder);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_event_object_pool);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dequeue_timeout_conversion);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_native_binding_guards);
@@ -2142,6 +2744,10 @@ test_eventdev_dpaa2(void)
 			test_ordered_response_slots);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_event_priority_mapping);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_dpci_order_type_guard);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_ordered_opr_config);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_atomic_cpu_context);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
@@ -2169,5 +2775,17 @@ test_eventdev_dpaa2(void)
 	if (failed)
 		return -1;
 
-	return ret;
+	if (ret)
+		return ret;
+	if (!total) {
+		DPAA2_EVENTDEV_ERR("No selftest matches '%s'", test_filter);
+		return -EINVAL;
+	}
+	if (test_filter[0] && unsupported == total)
+		return -ENOTSUP;
+	return 0;
+
+cleanup:
+	cleanup_ret = testsuite_teardown();
+	return cleanup_ret ? cleanup_ret : ret;
 }
-- 
2.43.0


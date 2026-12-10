Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486CA606A68E
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=FazDc/xy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C6AE942E9A;
	Thu, 10 Dec 2026 13:30:22 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A52C42D8C
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 32F46600048C;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PSUUmYzZO0FX; Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id D4DA660004A1;
 Thu, 10 Dec 2026 13:30:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com D4DA660004A1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905802;
 bh=W5MiYqnygWCzeD0CAs8j9inSvMkYTff/t+DVWRVDcAk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=FazDc/xyBC2M6IqTULbNoaUiU6Kmn+hOCThTa/Q/NOqfMWP9eAKh2jnknEJ4HL3iV
 dr1mUsiG5jnQBBnHnBYmUNvXbrC9cwaXH4XJJRQ6eNSH6vYJRgEUFd9XNYou4g05yI
 SEJJzPae5Ez83q5Sf+Fuhswgx9eC5/P2SJqDGeCL0EgbL/xy9C5yPlxTCbKgPL0OoH
 7T2gtYlvKOV4ngqWf8AakT6JpRFyr8igG+9LsSCmKTwWhlCih3EqAT+Bg1DruiR2oN
 yLc7jpkmaorz8GAIlJy76n7kFcedF4Ngv4Ju3aNTbSXwotVV2AP9MpCjuN/yQykpwf
 cF8CJKz5O4iNw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 5F05218000B6;
 Thu, 10 Dec 2026 20:30:01 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 39/60] drivers: coordinate DPAA2 event drain and Ethernet
 teardown
Date: Thu, 10 Dec 2026 17:59:20 +0530
Message-ID: <20261210122942.1609436-40-prashant.gupta_3@nxp.com>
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

Quiesce native Ethernet ingress before reclaiming event resources.
For primary-only instances, stop owned Ethernet ports and drain local
DQRRs and all valid event channels, including unlinked queues, using
a shared 200 ms polling budget. Release atomic contexts and deliver
remaining events through the registered stop-flush callback.

Prepare every event owner before Ethernet close releases queue memory,
then detach its drained Rx bindings. Preserve the public event-device
started state during internal quiescence, requiring a public stop
before restart. Also drain native bindings acquired before first start.

Retain resources and block restart, reconfiguration and teardown after
an incomplete drain. Leave ordered native events and ORP-marked payloads
unconsumed rather than introducing ORP hole handling.

Keep automatic Ethernet stop, drain and flush disabled once a secondary
has attached. Crypto adapter bindings still require explicit removal.

Add lifecycle selftests and document callback lifetime, Ethernet restart
requirements and failure handling.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  64 ++-
 doc/guides/rel_notes/release_27_03.rst        |   5 +
 drivers/event/dpaa2/dpaa2_eventdev.c          | 471 +++++++++++++++++-
 drivers/event/dpaa2/dpaa2_eventdev.h          |   4 +
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 231 ++++++++-
 drivers/net/dpaa2/dpaa2_ethdev.c              |  29 +-
 drivers/net/dpaa2/dpaa2_ethdev.h              |  10 +
 7 files changed, 763 insertions(+), 51 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 93f9db9e02..6967839fea 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -183,7 +183,7 @@ The event device tracks successful native bindings for each event queue.
 
 Bulk adapter-add failure retains the successfully configured prefix and
 returns the original error, logging the retained queue IDs.
-Quiesce producers and workers, complete application-managed draining,
+Quiesce producers and workers, complete the required event drain,
 and remove that prefix through the adapter before releasing its queues.
 An add error does not imply that no bindings remain.
 
@@ -198,8 +198,8 @@ as described in the Native queue detach section.
 
 Detach native bindings before queue or device reconfiguration and release.
 Bound event queues and devices reject reconfiguration with ``EBUSY``.
-Event, Ethernet and crypto devices also reject close while bindings remain;
-crypto queue-pair release returns ``EBUSY`` until detached.
+Crypto device close and queue-pair release return ``EBUSY`` until detached.
+Event and Ethernet close follow the preparation described below.
 An attached Rx queue retains its private state on release, but the ethdev core
 can still clear the public queue pointer or retire port state after a PMD error.
 Follow the binding-removal order; do not use these errors as a recovery mechanism.
@@ -208,26 +208,44 @@ Serialize adapter configuration with native queue/device control operations.
 Portal lifetime
 ---------------
 
-Stop all producers, including Ethernet and crypto ingress, and quiesce
-workers before stopping the event device.
-Keep producers stopped until event device start succeeds.
-Delete adapter queue bindings before releasing their queues or closing
-the event device.
-
-Event device stop disables the calling process's local portal push.
-Pending events may remain across stop/start.
-
-Applications must drain events and release held contexts in every process
-before deleting bindings, releasing a port, reconfiguring ports or queues,
-or closing the event device. Include unlinked event queues: link them to
-a consumer and dequeue their events before releasing their resources.
-Keep payload pools valid until all queued events have been reclaimed.
-
-Port cleanup removes local channel mappings and returns the DPIO.
-If an undrained local DQRR frame is encountered, cleanup reports ``EBUSY``
-and retains the DPIO rather than discarding the frame.
-Drain event queue channels before cleanup; do not rely on a failed release
-to preserve the core's public port configuration.
+Quiesce software/crypto producers, outstanding crypto operations and workers
+before event stop. Keep producers stopped until event start succeeds.
+
+Without secondary attachments, stop first stops whole Ethernet ports with
+owned Rx bindings, including all their Rx and Tx queues. It then drains local
+DQRRs and all valid event channels, including unlinked queues. The drain has
+one shared 200 ms polling budget after Ethernet stop; callback execution is
+not bounded by that deadline.
+Register a stop-flush callback to reclaim drained payloads and keep payload
+pools valid through stop or Ethernet-close preparation. Keep callback userdata
+valid until the call returns and the callback is unregistered.
+
+Restart the event device before explicitly restarting its Ethernet ports;
+event start does not restart them. After quiesce, event close detaches owned
+Rx bindings before releasing portals. Remove crypto bindings explicitly.
+
+Ethernet close prepares every owning event device before freeing Rx queue
+state, including owners with bindings acquired before first start.
+For primary-only instances, preparation quiesces and drains those owners and
+may stop other Ethernet ports attached to them. It preserves the eventdev
+core's started flag: call ``rte_event_dev_stop()`` before restart or event close.
+Public stop does not repeat completed drains or flush callbacks.
+
+Ordered native events and ORP payload contexts are outside automatic drain
+scope; the event remains unconsumed and its DPIO is retained. Incomplete stop
+or owner preparation retains resources and blocks restart, reconfiguration,
+binding deletion and resource release with ``EBUSY``. It cannot be retried
+or recovered in process. Keep retained payload pools valid; an Ethernet-close
+error does not prevent the ethdev core from retiring public port state.
+
+Once a secondary attaches, automatic Ethernet stop, drain and flush remain
+disabled for the instance's lifetime. Applications must drain events, release
+contexts and quiesce producers and workers in every process before stop,
+binding deletion or resource release. Multiprocess owners must complete public
+stop before Ethernet close.
+
+Port cleanup removes local channel mappings and returns the DPIO after drain.
+Do not rely on a failed release to preserve the core's public configuration.
 
 Event sequence metadata
 ----------------------
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 4c33f1566a..fdcfc974fc 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -71,6 +71,11 @@ New Features
   prefix instead of rolling it back. Applications must remove those bindings
   before releasing the affected queues.
 
+  Without secondary attachments, event stop now stops whole Ethernet ports
+  with owned Rx bindings and drains eligible events. Applications must restart
+  Ethernet ports explicitly. Multiprocess draining remains application-managed.
+  See :doc:`../eventdevs/dpaa2` for stop/close ordering and drain limitations.
+
 * **Updated NXP DPAA2 Ethernet driver.**
 
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 3338a8d81f..0b2f46b1c9 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -16,6 +16,7 @@
 #include <rte_bitops.h>
 #include <rte_byteorder.h>
 #include <rte_common.h>
+#include <rte_cycles.h>
 #include <rte_debug.h>
 #include <dev_driver.h>
 #include <rte_eal.h>
@@ -26,6 +27,7 @@
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
 #include <rte_memory.h>
+#include <rte_pause.h>
 #include <rte_pci.h>
 #include <bus_vdev_driver.h>
 #include <ethdev_driver.h>
@@ -54,10 +56,19 @@
  */
 
 #define DPAA2_EV_TX_RETRY_COUNT 10000
+#define DPAA2_EVENT_DRAIN_GRACE_MS 200ULL
 
 /* Retain failed-probe resources independently of the vdev lifetime. */
 static struct dpaa2_eventdev *dpaa2_pending_cleanup;
 
+static int dpaa2_eventdev_remove_eth_bindings(const struct rte_eventdev *dev);
+
+static bool
+dpaa2_eventdev_is_multiprocess(const struct dpaa2_eventdev *priv)
+{
+	return rte_atomic_load_explicit(&priv->multiprocess, rte_memory_order_acquire);
+}
+
 static __rte_always_inline bool
 dpaa2_eventdev_port_owned(const struct dpaa2_event_port *ev_port,
 	enum rte_proc_type_t type, pid_t pid)
@@ -395,6 +406,10 @@ dpaa2_eventdev_process_cleanup(const struct rte_eventdev_data *data, int port_id
 	uint32_t slot = 0;
 	int ret;
 
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot release local portals after an incomplete drain");
+		return -EBUSY;
+	}
 	while ((ev_port = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
 		if (port_id >= 0 && ev_port->port_id != port_id)
 			continue;
@@ -474,6 +489,11 @@ dpaa2_eventdev_port_unlink(struct rte_eventdev *dev, void *port,
 	int i, ret;
 
 	RTE_SET_USED(dev);
+	if (ev_port->priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot unlink a port after an incomplete drain");
+		rte_errno = EBUSY;
+		return 0;
+	}
 	rte_spinlock_lock(&ev_port->port_lock);
 	runtime = dpaa2_eventdev_port_runtime(ev_port, false);
 	for (i = 0; i < nb_unlinks; i++) {
@@ -507,6 +527,11 @@ dpaa2_eventdev_port_cleanup(struct dpaa2_event_port *ev_port)
 	int ret;
 
 	ev_port->cleanup_pending = true;
+	if (ev_port->priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Retaining event port%u after an incomplete drain",
+			ev_port->port_id);
+		return -EBUSY;
+	}
 	runtime = dpaa2_eventdev_port_runtime(ev_port, false);
 	if (runtime)
 		dpaa2_eventdev_runtime_push_set(runtime, false);
@@ -876,6 +901,226 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 	return num_pkts;
 }
 
+static int
+dpaa2_eventdev_drain_check_event(const struct dpaa2_event_ctx *ctx,
+	const struct qbman_result *dq)
+{
+	const struct rte_event *event;
+	struct rte_mbuf *mbuf;
+
+	if (!ctx)
+		return 0;
+	if (ctx->cb == dpaa2_eventdev_process_parallel ||
+		ctx->cb == dpaa2_eventdev_process_atomic) {
+		event = (const void *)DPAA2_GET_FD_ADDR(qbman_result_DQ_fd(dq));
+		mbuf = dpaa2_eventdev_mbuf(event);
+		if (!mbuf || !(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
+			return 0;
+	} else if (ctx->ev.sched_type != RTE_SCHED_TYPE_ORDERED) {
+		return 0;
+	}
+	DPAA2_EVENTDEV_ERR("Ordered/ORP payload is outside drain scope; retaining its DQRR");
+	return -EOPNOTSUPP;
+}
+
+static int
+dpaa2_eventdev_flush_dq(const struct rte_eventdev *dev, struct dpaa2_dpio_dev *dpio,
+	const struct qbman_result *dq)
+{
+	const struct dpaa2_event_ctx *ctx;
+	struct rte_event event = {0};
+	int ret;
+
+	if (!(qbman_result_DQ_flags(dq) & QBMAN_DQ_STAT_VALIDFRAME)) {
+		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
+		qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+		return 0;
+	}
+	ctx = (const void *)qbman_result_DQ_fqd_ctx(dq);
+	ret = dpaa2_eventdev_drain_check_event(ctx, dq);
+	if (ret)
+		return ret;
+	ret = dpaa2_eventdev_process_dq(dpio, dq, &event);
+	if (ret)
+		return ret;
+	dpaa2_dq_atomic_release(dpio);
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	if (dev->dev_ops->dev_stop_flush)
+		dev->dev_ops->dev_stop_flush(dev->data->dev_id, event,
+			dev->data->dev_stop_flush_arg);
+	return 1;
+}
+
+static bool
+dpaa2_eventdev_drain_expired(uint64_t start, uint64_t timeout)
+{
+	return rte_get_timer_cycles() - start >= timeout;
+}
+
+static int
+dpaa2_eventdev_drain_grace(const struct rte_eventdev *dev)
+{
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *runtime, *drain_port = NULL;
+	struct dpaa2_dpio_dev *dpio = NULL;
+	struct qbman_pull_desc pull;
+	const struct qbman_result *dq;
+	uint64_t start = rte_get_timer_cycles();
+	uint64_t timeout = rte_get_timer_hz() * DPAA2_EVENT_DRAIN_GRACE_MS / 1000ULL;
+	uint32_t slot, queue;
+	bool progress, complete;
+	int ret = 0, flushed;
+
+	priv->drain_pending = true;
+	slot = 0;
+	while ((runtime = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
+		if (!runtime->dpio_dev)
+			continue;
+		dpio = runtime->dpio_dev;
+		drain_port = runtime;
+		dpaa2_eventdev_runtime_push_set(runtime, false);
+		dpaa2_dq_atomic_release(dpio);
+		qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	}
+	if (!dpio) {
+		priv->drain_dpio = rte_dpaa2_alloc_dpio_device();
+		dpio = priv->drain_dpio;
+		if (!dpio) {
+			DPAA2_EVENTDEV_ERR("No local DPIO available for event drain");
+			ret = -ENODEV;
+			goto out;
+		}
+	}
+	do {
+		if (dpaa2_eventdev_drain_expired(start, timeout))
+			goto timed_out;
+		progress = false;
+		slot = 0;
+		while ((runtime = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
+			if (!runtime->dpio_dev)
+				continue;
+			while (true) {
+				if (dpaa2_eventdev_drain_expired(start, timeout))
+					goto timed_out;
+				dq = runtime->pending_dq;
+				runtime->pending_dq = NULL;
+				if (!dq)
+					dq = qbman_swp_dqrr_next(runtime->dpio_dev->sw_portal);
+				if (!dq)
+					break;
+				flushed = dpaa2_eventdev_flush_dq(dev, runtime->dpio_dev, dq);
+				if (flushed < 0) {
+					if (flushed == -EOPNOTSUPP)
+						runtime->pending_dq = dq;
+					ret = flushed;
+					goto out;
+				}
+				progress |= flushed != 0;
+			}
+		}
+		for (queue = 0; queue < priv->max_event_queues; queue++) {
+			if (!priv->evq_info[queue].valid)
+				continue;
+			qbman_pull_desc_clear(&pull);
+			qbman_pull_desc_set_channel(&pull, priv->evq_info[queue].dpcon->qbman_ch_id,
+				qbman_pull_type_active);
+			qbman_pull_desc_set_numframes(&pull, 1);
+			do {
+				if (dpaa2_eventdev_drain_expired(start, timeout))
+					goto timed_out;
+				ret = qbman_swp_pull(dpio->sw_portal, &pull);
+				if (ret == -EBUSY)
+					rte_pause();
+			} while (ret == -EBUSY);
+			if (ret) {
+				DPAA2_EVENTDEV_ERR("Event queue%u drain pull failed: %d",
+					queue, ret);
+				goto out;
+			}
+			do {
+				if (dpaa2_eventdev_drain_expired(start, timeout))
+					goto timed_out;
+				dq = qbman_swp_dqrr_next(dpio->sw_portal);
+				if (!dq) {
+					rte_pause();
+					continue;
+				}
+				complete = qbman_result_DQ_is_pull(dq) &&
+					qbman_result_DQ_is_pull_complete(dq);
+				flushed = dpaa2_eventdev_flush_dq(dev, dpio, dq);
+				if (flushed < 0) {
+					if (flushed == -EOPNOTSUPP && drain_port)
+						drain_port->pending_dq = dq;
+					ret = flushed;
+					goto out;
+				}
+				progress |= !!flushed;
+				if (complete)
+					break;
+			} while (true);
+		}
+	} while (progress);
+	goto out;
+timed_out:
+	ret = -ETIMEDOUT;
+out:
+	priv->needs_drain = !!ret;
+	priv->drain_pending = !!ret;
+	if (!ret && priv->drain_dpio) {
+		rte_dpaa2_free_dpio_device(priv->drain_dpio);
+		priv->drain_dpio = NULL;
+	}
+	return ret;
+}
+
+static int
+dpaa2_eventdev_stop_eth_rx_ports(const struct rte_eventdev *dev)
+{
+	const struct dpaa2_eventdev *priv = dev->data->dev_private;
+	uint16_t port;
+	int ret;
+
+	for (port = 0; port < RTE_DIM(priv->eth_rx_bindings); port++) {
+		if (!priv->eth_rx_bindings[port])
+			continue;
+		ret = rte_eth_dev_stop(port);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Ethernet port%u stop failed before drain: %d",
+				port, ret);
+			return ret;
+		}
+	}
+	return 0;
+}
+
+static int
+dpaa2_eventdev_quiesce(const struct rte_eventdev *dev)
+{
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	int ret;
+
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot retry an incomplete event drain");
+		return -EBUSY;
+	}
+	if (priv->quiesced && !priv->needs_drain)
+		return 0;
+	priv->quiesced = true;
+	dpaa2_eventdev_local_push_set(dev->data, false);
+	if (dpaa2_eventdev_is_multiprocess(priv)) {
+		priv->needs_drain = false;
+		return 0;
+	}
+	ret = dpaa2_eventdev_stop_eth_rx_ports(dev);
+	if (!ret)
+		ret = dpaa2_eventdev_drain_grace(dev);
+	if (ret) {
+		priv->drain_pending = true;
+		DPAA2_EVENTDEV_ERR("Event quiesce incomplete; retaining resources: %d", ret);
+	}
+	return ret;
+}
+
 static void
 dpaa2_eventdev_info_get(struct rte_eventdev *dev,
 	struct rte_event_dev_info *dev_info)
@@ -948,6 +1193,12 @@ dpaa2_eventdev_check_bindings(const struct dpaa2_eventdev *priv)
 			return -EBUSY;
 		}
 	}
+	for (i = 0; i < RTE_DIM(priv->eth_rx_bindings); i++) {
+		if (priv->eth_rx_bindings[i]) {
+			DPAA2_EVENTDEV_ERR("Detach Rx bindings from Ethernet port%u first", i);
+			return -EBUSY;
+		}
+	}
 	return 0;
 }
 
@@ -960,6 +1211,10 @@ dpaa2_eventdev_configure(const struct rte_eventdev *dev)
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot reconfigure after an incomplete drain");
+		return -EBUSY;
+	}
 	ret = dpaa2_eventdev_check_bindings(priv);
 	if (ret)
 		return ret;
@@ -1000,6 +1255,10 @@ dpaa2_eventdev_start(struct rte_eventdev *dev)
 	uint32_t i;
 	int ret;
 
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot restart after an incomplete drain");
+		return -EBUSY;
+	}
 	ret = dpaa2_eventdev_retry_cleanup(dev);
 	if (ret)
 		return ret;
@@ -1017,16 +1276,14 @@ dpaa2_eventdev_start(struct rte_eventdev *dev)
 	}
 	dpaa2_eventdev_local_push_set(dev->data, false);
 	priv->quiesced = false;
+	priv->needs_drain = true;
 	return 0;
 }
 
 static void
 dpaa2_eventdev_stop(struct rte_eventdev *dev)
 {
-	struct dpaa2_eventdev *priv = dev->data->dev_private;
-
-	priv->quiesced = true;
-	dpaa2_eventdev_local_push_set(dev->data, false);
+	dpaa2_eventdev_quiesce(dev);
 }
 
 static int
@@ -1037,6 +1294,10 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 	uint16_t i;
 	uint8_t port_id;
 
+	if (priv->drain_pending || priv->drain_dpio) {
+		DPAA2_EVENTDEV_ERR("Retaining event resources after an incomplete drain");
+		return -EBUSY;
+	}
 	ret = dpaa2_eventdev_check_bindings(priv);
 	if (ret)
 		return ret;
@@ -1086,10 +1347,18 @@ dpaa2_eventdev_close(struct rte_eventdev *dev)
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return dpaa2_eventdev_process_cleanup(dev->data, -1);
-	if (!priv->quiesced) {
-		DPAA2_EVENTDEV_ERR("Stop event device before closing it");
+	if (priv->drain_pending || !priv->quiesced) {
+		DPAA2_EVENTDEV_ERR("Complete event quiesce before closing it");
 		return -EBUSY;
 	}
+	if (priv->needs_drain) {
+		ret = dpaa2_eventdev_quiesce(dev);
+		if (ret)
+			return ret;
+	}
+	ret = dpaa2_eventdev_remove_eth_bindings(dev);
+	if (ret)
+		return ret;
 	ret = dpaa2_eventdev_check_bindings(priv);
 	if (ret)
 		return ret;
@@ -1143,7 +1412,7 @@ dpaa2_eventdev_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	if (evq_info->native_bindings) {
+	if (priv->drain_pending || evq_info->native_bindings) {
 		DPAA2_EVENTDEV_ERR("Detach native bindings before reconfiguring event queue%u",
 			queue_id);
 		return -EBUSY;
@@ -1175,6 +1444,10 @@ dpaa2_eventdev_queue_release(struct rte_eventdev *dev, uint8_t queue_id)
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Retaining event queue%u after an incomplete drain", queue_id);
+		return;
+	}
 	if (priv->evq_info[queue_id].native_bindings)
 		DPAA2_EVENTDEV_ERR("Detach native bindings before releasing event queue%u",
 			queue_id);
@@ -1211,6 +1484,10 @@ dpaa2_eventdev_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 	bool allocated = false;
 	int ret, cleanup_ret;
 
+	if (priv->drain_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot set up a port after an incomplete drain");
+		return -EBUSY;
+	}
 	rte_spinlock_lock(&priv->ports_lock);
 	ev_port = dpaa2_eventdev_config_locked(priv, port_id);
 	rte_spinlock_unlock(&priv->ports_lock);
@@ -1274,8 +1551,8 @@ dpaa2_eventdev_port_link(struct rte_eventdev *dev, void *port,
 
 	RTE_SET_USED(priorities);
 
-	if (ev_port->cleanup_pending) {
-		DPAA2_EVENTDEV_ERR("Cannot link a port with pending cleanup");
+	if (priv->drain_pending || ev_port->cleanup_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot link a port with pending drain or cleanup");
 		rte_errno = EBUSY;
 		return 0;
 	}
@@ -1361,7 +1638,7 @@ dpaa2_eventdev_binding_queue(const struct rte_eventdev *dev,
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	uint8_t queue;
 
-	if (priv->quiesced && dev->data->dev_started) {
+	if (priv->drain_pending || (priv->quiesced && dev->data->dev_started)) {
 		DPAA2_EVENTDEV_ERR("Complete the public stop before adding native bindings");
 		return -EBUSY;
 	}
@@ -1380,13 +1657,13 @@ dpaa2_eventdev_binding_queue(const struct rte_eventdev *dev,
 }
 
 static int
-dpaa2_eventdev_binding_del_allowed(const struct rte_eventdev *dev)
+dpaa2_eventdev_binding_del_allowed(const struct rte_eventdev *dev, bool prepared)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 
-	if (dev->data->dev_started || !priv->quiesced) {
-		DPAA2_EVENTDEV_ERR("Not allowed deleting bindings(start=%d, quiesced=%d)",
-			dev->data->dev_started, priv->quiesced);
+	if (priv->drain_pending || !priv->quiesced ||
+		(!prepared && dev->data->dev_started)) {
+		DPAA2_EVENTDEV_ERR("Complete event stop before deleting bindings");
 		return -EBUSY;
 	}
 	return 0;
@@ -1406,21 +1683,38 @@ dpaa2_eventdev_binding_removed(struct dpaa2_eventdev *priv,
 		return -ESTALE;
 	}
 	priv->evq_info[queue].native_bindings--;
+	if (priv->quiesced && !priv->drain_pending) {
+		for (queue = 0; queue < RTE_DIM(priv->evq_info); queue++)
+			if (priv->evq_info[queue].native_bindings)
+				return 0;
+		priv->needs_drain = false;
+	}
 	return 0;
 }
 
+static void
+dpaa2_eventdev_binding_added(const struct rte_eventdev *dev, struct dpaa2_eventq *evq)
+{
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+
+	evq->native_bindings++;
+	priv->needs_drain = true;
+}
+
 static int
 dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
 	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id,
 	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
 {
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	struct dpaa2_eventq *evq;
 	int32_t first, last, i;
 	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	if (!queue_conf || !eth_dev || !eth_dev->data || rx_queue_id < -1 ||
+	if (!queue_conf || !eth_dev || !eth_dev->data ||
+		eth_dev->data->port_id >= RTE_DIM(priv->eth_rx_bindings) || rx_queue_id < -1 ||
 		rx_queue_id >= eth_dev->data->nb_rx_queues) {
 		DPAA2_EVENTDEV_ERR("Invalid native Rx binding request %d", rx_queue_id);
 		return -EINVAL;
@@ -1440,14 +1734,15 @@ dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
 			DPAA2_EVENTDEV_ERR("Failed(%d) to attach Rx queue %d", ret, i);
 			return ret;
 		}
-		evq->native_bindings++;
+		dpaa2_eventdev_binding_added(dev, evq);
+		priv->eth_rx_bindings[eth_dev->data->port_id]++;
 	}
 	return 0;
 }
 
 static int
-dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
-	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id)
+dpaa2_eventdev_eth_queue_del_internal(const struct rte_eventdev *dev,
+	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id, bool prepared)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	struct dpaa2_event_ctx *ctx;
@@ -1456,10 +1751,11 @@ dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	ret = dpaa2_eventdev_binding_del_allowed(dev);
+	ret = dpaa2_eventdev_binding_del_allowed(dev, prepared);
 	if (ret)
 		return ret;
-	if (!eth_dev || !eth_dev->data || rx_queue_id < -1 ||
+	if (!eth_dev || !eth_dev->data ||
+		eth_dev->data->port_id >= RTE_DIM(priv->eth_rx_bindings) || rx_queue_id < -1 ||
 		rx_queue_id >= eth_dev->data->nb_rx_queues) {
 		DPAA2_EVENTDEV_ERR("Invalid native Rx deletion request %d", rx_queue_id);
 		return -EINVAL;
@@ -1476,13 +1772,143 @@ dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
 			DPAA2_EVENTDEV_ERR("Rx queue %d detach failed: %d", i, ret);
 			return ret;
 		}
+		if (ctx && !priv->eth_rx_bindings[eth_dev->data->port_id]) {
+			DPAA2_EVENTDEV_ERR("Detached Rx binding has stale Ethernet port accounting");
+			return -ESTALE;
+		}
 		ret = dpaa2_eventdev_binding_removed(priv, ctx);
 		if (ret)
 			return ret;
+		if (ctx)
+			priv->eth_rx_bindings[eth_dev->data->port_id]--;
+	}
+	if (rx_queue_id < 0 && priv->eth_rx_bindings[eth_dev->data->port_id]) {
+		DPAA2_EVENTDEV_ERR("Ethernet port%u has stale Rx binding accounting after bulk detach",
+			eth_dev->data->port_id);
+		return -ESTALE;
 	}
 	return 0;
 }
 
+static int
+dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
+	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id)
+{
+	return dpaa2_eventdev_eth_queue_del_internal(dev, eth_dev, rx_queue_id, false);
+}
+
+static int
+dpaa2_eventdev_remove_eth_bindings(const struct rte_eventdev *dev)
+{
+	const struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_dev_priv *eth_priv;
+	struct rte_eth_dev *eth_dev;
+	char name[RTE_ETH_NAME_MAX_LEN];
+	uint16_t port;
+	int ret;
+
+	for (port = 0; port < RTE_DIM(priv->eth_rx_bindings); port++) {
+		if (!priv->eth_rx_bindings[port])
+			continue;
+		ret = rte_eth_dev_get_name_by_port(port, name, sizeof(name));
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Ethernet port%u lookup failed before Rx detach: %d",
+				port, ret);
+			return ret;
+		}
+		eth_dev = rte_eth_dev_allocated(name);
+		if (!eth_dev || !eth_dev->data || eth_dev->data->port_id != port) {
+			DPAA2_EVENTDEV_ERR("Ethernet port%u has no matching local device",
+				port);
+			return -ESTALE;
+		}
+		eth_priv = eth_dev->data->dev_private;
+		if (!eth_priv || eth_priv->nb_rx_queues > MAX_RX_QUEUES) {
+			DPAA2_EVENTDEV_ERR("Ethernet port%u has stale binding state", port);
+			return -ESTALE;
+		}
+		ret = dpaa2_eventdev_eth_queue_del_internal(dev, eth_dev, -1, false);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int
+dpaa2_eventdev_prepare_owner_eth_close(const void *owner,
+	struct rte_eth_dev *eth_dev)
+{
+	const struct rte_eventdev_data *data = owner;
+	struct rte_eventdev *dev;
+	struct dpaa2_eventdev *priv;
+	int ret;
+
+	if (!data) {
+		DPAA2_EVENTDEV_ERR("Ethernet binding has no event owner");
+		return -ESTALE;
+	}
+	dev = rte_event_pmd_get_named_dev(data->name);
+	if (!dev || dev->data != data || !dev->data->dev_private) {
+		DPAA2_EVENTDEV_ERR("No local event device for Ethernet binding owner");
+		return -ESTALE;
+	}
+	priv = dev->data->dev_private;
+	if (dpaa2_eventdev_is_multiprocess(priv) && dev->data->dev_started) {
+		DPAA2_EVENTDEV_ERR("Stop the multiprocess owner before Ethernet close");
+		ret = -EBUSY;
+		goto retain;
+	}
+	ret = dpaa2_eventdev_quiesce(dev);
+	if (ret)
+		goto retain;
+	ret = dpaa2_eventdev_eth_queue_del_internal(dev, eth_dev, -1, true);
+	if (!ret)
+		return 0;
+retain:
+	priv->quiesced = true;
+	priv->drain_pending = true;
+	dpaa2_eventdev_local_push_set(dev->data, false);
+	DPAA2_EVENTDEV_ERR("Ethernet port%u owner cleanup failed: %d; retaining resources",
+		eth_dev->data->port_id, ret);
+	return ret;
+}
+
+static int
+dpaa2_eventdev_prepare_eth_close(struct rte_eth_dev *eth_dev)
+{
+	struct dpaa2_dev_priv *eth_priv;
+	const struct dpaa2_queue *rxq;
+	const void *owners[MAX_RX_QUEUES], *owner;
+	uint16_t i, j, count = 0;
+	int ret, first_error = 0;
+
+	if (!eth_dev || !eth_dev->data || !eth_dev->data->dev_private) {
+		DPAA2_EVENTDEV_ERR("Ethernet close has no native queue state");
+		return -EINVAL;
+	}
+	eth_priv = eth_dev->data->dev_private;
+	if (eth_priv->nb_rx_queues > MAX_RX_QUEUES) {
+		DPAA2_EVENTDEV_ERR("Ethernet close has invalid native queue count");
+		return -EINVAL;
+	}
+	for (i = 0; i < eth_priv->nb_rx_queues; i++) {
+		rxq = eth_priv->rx_vq[i];
+		if (!rxq || !rxq->event_ctx.attached || !rxq->event_ctx.event_owner)
+			continue;
+		owner = rxq->event_ctx.event_owner;
+		for (j = 0; j < count; j++)
+			if (owners[j] == owner)
+				break;
+		if (j != count)
+			continue;
+		owners[count++] = owner;
+		ret = dpaa2_eventdev_prepare_owner_eth_close(owner, eth_dev);
+		if (ret && !first_error)
+			first_error = ret;
+	}
+	return first_error;
+}
+
 static int
 dpaa2_eventdev_eth_start(const struct rte_eventdev *dev,
 	const struct rte_eth_dev *eth_dev)
@@ -1556,7 +1982,7 @@ dpaa2_eventdev_crypto_queue_add(const struct rte_eventdev *dev,
 			DPAA2_EVENTDEV_ERR("Failed(%d) to attach QP.%d", ret, i);
 			return ret;
 		}
-		evq->native_bindings++;
+		dpaa2_eventdev_binding_added(dev, evq);
 	}
 	return 0;
 }
@@ -1572,7 +1998,7 @@ dpaa2_eventdev_crypto_queue_del(const struct rte_eventdev *dev,
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
-	ret = dpaa2_eventdev_binding_del_allowed(dev);
+	ret = dpaa2_eventdev_binding_del_allowed(dev, false);
 	if (ret)
 		return ret;
 	if (!cryptodev || !cryptodev->data || rx_queue_id < -1 ||
@@ -1794,6 +2220,7 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 			goto release;
 		}
 	}
+	dpaa2_eth_eventq_cleanup_register(dpaa2_eventdev_prepare_eth_close);
 	eventdev->dev_ops       = &dpaa2_eventdev_ops;
 	eventdev->enqueue_burst = dpaa2_eventdev_enqueue_burst;
 	eventdev->enqueue_new_burst = dpaa2_eventdev_enqueue_burst;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index ac3b40a49e..8414fea86a 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -92,11 +92,15 @@ struct dpaa2_event_port {
 
 struct dpaa2_eventdev {
 	struct dpaa2_eventq evq_info[DPAA2_EVENT_MAX_QUEUES];
+	uint16_t eth_rx_bindings[RTE_MAX_ETHPORTS];
 	/* Slots are keyed by process owner and port_id, not by their array index. */
 	struct dpaa2_event_port **ev_ports;
 	uint16_t ports_capacity;
 	rte_spinlock_t ports_lock;
 	bool quiesced;
+	bool needs_drain;
+	bool drain_pending;
+	struct dpaa2_dpio_dev *drain_dpio; /* Primary-only temporary drain portal. */
 
 	RTE_ATOMIC(bool) multiprocess;
 	uint32_t dequeue_timeout_ns;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 3ce5ddf3ee..5e9b99346f 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -175,6 +175,12 @@ test_native_binding_guards(void)
 	RTE_TEST_ASSERT_EQUAL(saved_count, 0, "Binding fixture already has native queues");
 	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->eth_rx_adapter_queue_add(dev, &eth_dev,
 		-1, &rx_conf), "Empty bulk Rx binding failed");
+	RTE_TEST_ASSERT_EQUAL(priv->eth_rx_bindings[0], 0,
+		"Empty bulk Rx binding changed port accounting");
+	eth_data.port_id = RTE_MAX_ETHPORTS;
+	ret = dev->dev_ops->eth_rx_adapter_queue_add(dev, &eth_dev, -1, &rx_conf);
+	eth_data.port_id = 0;
+	RTE_TEST_ASSERT_EQUAL(ret, -EINVAL, "Rx binding accepted an invalid Ethernet port");
 	RTE_TEST_ASSERT_SUCCESS(dev->dev_ops->crypto_adapter_queue_pair_add(dev,
 		&crypto_dev, -1, &crypto_conf), "Empty bulk crypto binding failed");
 	RTE_TEST_ASSERT_EQUAL(dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1),
@@ -202,6 +208,10 @@ test_native_binding_guards(void)
 	RTE_TEST_ASSERT_EQUAL(queue_ret, -EBUSY, "Queue setup bypassed native bindings");
 	ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Stopped device rejected empty Rx deletion");
+	ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Repeated empty Rx deletion failed");
+	RTE_TEST_ASSERT_EQUAL(priv->eth_rx_bindings[0], 0,
+		"Empty Rx deletion changed port accounting");
 	ret = dev->dev_ops->crypto_adapter_queue_pair_del(dev, &crypto_dev, -1);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Stopped device rejected empty crypto deletion");
 	return 0;
@@ -232,6 +242,7 @@ test_native_binding_owners(void)
 	struct dpaa2_event_ctx *detached;
 	uint64_t foreign_owner = 0;
 	uint32_t saved_count, remaining;
+	uint16_t saved_eth_count, eth_remaining;
 	int ret;
 
 	eth_priv.rx_vq[0] = &rxq;
@@ -250,6 +261,15 @@ test_native_binding_owners(void)
 	RTE_TEST_ASSERT_EQUAL(eth_priv.evq_attach_num, 1, "Foreign Rx count changed");
 	RTE_TEST_ASSERT_EQUAL(priv->evq_info[0].native_bindings, 0,
 		"Foreign deletion changed event queue accounting");
+	RTE_TEST_ASSERT_EQUAL(priv->eth_rx_bindings[0], 0,
+		"Foreign deletion changed Ethernet port accounting");
+	saved_eth_count = priv->eth_rx_bindings[0];
+	priv->eth_rx_bindings[0] = 1;
+	ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1);
+	eth_remaining = priv->eth_rx_bindings[0];
+	priv->eth_rx_bindings[0] = saved_eth_count;
+	RTE_TEST_ASSERT_EQUAL(ret, -ESTALE, "Bulk Rx deletion ignored stale port accounting");
+	RTE_TEST_ASSERT_EQUAL(eth_remaining, 1, "Stale Rx deletion lost its port accounting");
 	RTE_TEST_ASSERT_EQUAL(dpaa2_eth_eventq_attach(&eth_dev, 0, priv->evq_info[0].dpcon,
 		&rx_conf, dev->data), -EBUSY, "Duplicate Rx destination was accepted");
 	RTE_TEST_ASSERT_EQUAL(dpaa2_sec_eventq_attach(&crypto_dev, 0,
@@ -269,6 +289,19 @@ test_native_binding_owners(void)
 		"Failed Rx detach lost ownership");
 	RTE_TEST_ASSERT_EQUAL(eth_priv.evq_attach_num, 1, "Failed detach changed Rx count");
 
+	saved_count = priv->evq_info[0].native_bindings;
+	saved_eth_count = priv->eth_rx_bindings[0];
+	priv->evq_info[0].native_bindings = 1;
+	priv->eth_rx_bindings[0] = 1;
+	ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, 0);
+	remaining = priv->evq_info[0].native_bindings;
+	eth_remaining = priv->eth_rx_bindings[0];
+	priv->evq_info[0].native_bindings = saved_count;
+	priv->eth_rx_bindings[0] = saved_eth_count;
+	RTE_TEST_ASSERT_EQUAL(ret, -ESTALE, "Rx deletion accepted a missing MC portal");
+	RTE_TEST_ASSERT_EQUAL(remaining, 1, "Failed Rx deletion changed queue accounting");
+	RTE_TEST_ASSERT_EQUAL(eth_remaining, 1, "Failed Rx deletion changed port accounting");
+
 	qp.rx_vq.event_ctx.event_owner = dev->data;
 	saved_count = priv->evq_info[0].native_bindings;
 	priv->evq_info[0].native_bindings = 1;
@@ -1442,9 +1475,10 @@ dpaa2_test_stop_flush_cb(uint8_t dev_id, struct rte_event event, void *arg)
 }
 
 static int
-test_stop_restart_preserves_events(void)
+test_multiprocess_stop_compat(void)
 {
 	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	struct dpaa2_event_port *ev_port = dev->data->ports[0];
 	struct dpaa2_dpio_dev *dpio = ev_port->dpio_dev;
 	struct rte_event event = {
@@ -1457,6 +1491,7 @@ test_stop_restart_preserves_events(void)
 	uint64_t deadline;
 	unsigned int count = 0;
 	uint16_t got = 0;
+	bool saved_multiprocess;
 	int ret, cleanup_ret;
 
 	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
@@ -1471,6 +1506,8 @@ test_stop_restart_preserves_events(void)
 		RTE_TEST_ASSERT_SUCCESS(cleanup_ret, "Failed to unregister stop callback");
 		RTE_TEST_ASSERT_EQUAL(ret, 1, "Failed to inject restart event");
 	}
+	saved_multiprocess = rte_atomic_exchange_explicit(&priv->multiprocess, true,
+		rte_memory_order_acq_rel);
 	rte_event_dev_stop(evdev);
 	ret = rte_event_dev_start(evdev);
 	if (!ret) {
@@ -1478,6 +1515,8 @@ test_stop_restart_preserves_events(void)
 		while (!got && rte_get_timer_cycles() < deadline)
 			got = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
 	}
+	rte_atomic_store_explicit(&priv->multiprocess, saved_multiprocess,
+		rte_memory_order_release);
 	cleanup_ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
 	RTE_TEST_ASSERT_SUCCESS(cleanup_ret, "Failed to unregister stop callback");
 	RTE_TEST_ASSERT_SUCCESS(ret, "Event device restart failed");
@@ -1488,6 +1527,190 @@ test_stop_restart_preserves_events(void)
 	return 0;
 }
 
+static void
+dpaa2_test_stop_mbuf_cb(uint8_t dev_id, struct rte_event event, void *arg)
+{
+	unsigned int *count = arg;
+
+	RTE_SET_USED(dev_id);
+	rte_pktmbuf_free(event.mbuf);
+	(*count)++;
+}
+
+static int
+test_dev_stop_flush(void)
+{
+	unsigned int count = 0;
+	int ret;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1), "Failed to link flush consumer");
+	ret = generate_random_events(MAX_EVENTS);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to inject flush events");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_stop_flush_callback_register(evdev,
+		dpaa2_test_stop_mbuf_cb, &count), "Failed to register flush callback");
+	rte_event_dev_stop(evdev);
+	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to unregister flush callback");
+	RTE_TEST_ASSERT_EQUAL(count, MAX_EVENTS, "Stop flush lost queued events");
+	RTE_TEST_ASSERT_EQUAL(rte_mempool_in_use_count(eventdev_test_mempool), 0,
+		"Stop left mbufs checked out of the test pool");
+	return 0;
+}
+
+static int
+test_dev_stop_unlinked(void)
+{
+	struct rte_event event = {
+		.event_type = RTE_EVENT_TYPE_CPU,
+		.op = RTE_EVENT_OP_NEW,
+		.queue_id = 0,
+	};
+	struct rte_event received;
+	unsigned int count = 0, i;
+	uint64_t deadline;
+	uint16_t got;
+	int ret, links;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0), "Failed to unlink queues");
+	for (i = 0; i < 32; i++) {
+		event.sched_type = i & 1 ? RTE_SCHED_TYPE_ATOMIC : RTE_SCHED_TYPE_PARALLEL;
+		event.u64 = i;
+		RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0, &event, 1),
+			1, "Unlinked queue injection failed");
+	}
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_stop_flush_callback_register(evdev,
+		dpaa2_test_stop_flush_cb, &count), "Failed to register unlinked flush callback");
+	rte_event_dev_stop(evdev);
+	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to unregister unlinked callback");
+	RTE_TEST_ASSERT_EQUAL(count, 32, "Stop did not drain an unlinked channel");
+	links = rte_event_port_link(evdev, 0, NULL, NULL, 0);
+	RTE_TEST_ASSERT(links > 0, "Failed to relink after drain");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_start(evdev), "Failed to restart after drain");
+	deadline = rte_get_timer_cycles() + rte_get_timer_hz() / 100;
+	do {
+		got = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+		if (got || rte_get_timer_cycles() >= deadline)
+			break;
+	} while (1);
+	RTE_TEST_ASSERT_EQUAL(got, 0, "Restart returned a stale drained event");
+	return 0;
+}
+
+static int
+test_dev_stop_after_quiesce(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct rte_event event = {
+		.event_type = RTE_EVENT_TYPE_CPU,
+		.op = RTE_EVENT_OP_NEW,
+		.sched_type = RTE_SCHED_TYPE_PARALLEL,
+		.queue_id = 0,
+		.u64 = UINT64_C(0x12345678),
+	}, received = {0};
+	unsigned int count = 0, internal_count, public_count;
+	bool core_started, quiesced, stopped, drained;
+	uint16_t accepted, blocked_enq, blocked_deq, got;
+	uint64_t deadline;
+	int ret, enq_errno, deq_errno;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1), "Failed to link quiesce consumer");
+	accepted = rte_event_enqueue_burst(evdev, 0, &event, 1);
+	RTE_TEST_ASSERT_EQUAL(accepted, 1, "Failed to inject before internal quiesce");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_stop_flush_callback_register(evdev,
+		dpaa2_test_stop_flush_cb, &count), "Failed to register quiesce callback");
+	dev->dev_ops->dev_stop(dev);
+	internal_count = count;
+	core_started = dev->data->dev_started;
+	quiesced = priv->quiesced;
+	drained = !priv->drain_pending && !priv->needs_drain;
+	rte_errno = 0;
+	blocked_enq = rte_event_enqueue_burst(evdev, 0, &event, 1);
+	enq_errno = rte_errno;
+	rte_errno = 0;
+	blocked_deq = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+	deq_errno = rte_errno;
+	rte_event_dev_stop(evdev);
+	public_count = count;
+	stopped = !dev->data->dev_started;
+	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to unregister quiesce callback");
+	RTE_TEST_ASSERT(core_started && quiesced && drained, "Internal quiesce state is invalid");
+	RTE_TEST_ASSERT(stopped, "Public stop did not complete the core transition");
+	RTE_TEST_ASSERT_EQUAL(internal_count, 1, "Internal quiesce did not flush");
+	RTE_TEST_ASSERT_EQUAL(public_count, internal_count, "Public stop repeated flush callbacks");
+	RTE_TEST_ASSERT_EQUAL(blocked_enq, 0, "Internally quiesced device accepted an event");
+	RTE_TEST_ASSERT_EQUAL(blocked_deq, 0, "Internally quiesced device dequeued an event");
+	RTE_TEST_ASSERT_EQUAL(enq_errno, EBUSY, "Quiesced enqueue did not report EBUSY");
+	RTE_TEST_ASSERT_EQUAL(deq_errno, EBUSY, "Quiesced dequeue did not report EBUSY");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_start(evdev), "Restart after quiesce failed");
+	RTE_TEST_ASSERT_EQUAL(rte_event_enqueue_burst(evdev, 0, &event, 1),
+		1, "Restarted device did not accept an event");
+	deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+	do {
+		got = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+		if (got || rte_get_timer_cycles() >= deadline)
+			break;
+	} while (1);
+	RTE_TEST_ASSERT_EQUAL(got, 1, "Restarted device did not dequeue an event");
+	RTE_TEST_ASSERT_EQUAL(received.u64, event.u64, "Restart payload changed");
+	return 0;
+}
+
+static int
+test_dev_drain_failure_guards(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *ev_port = dev->data->ports[0];
+	struct dpaa2_dpio_dev *dpio = ev_port->dpio_dev;
+	struct rte_event event = {0};
+	struct rte_event_port_conf port_conf = dev->data->ports_cfg[0];
+	struct rte_eth_dev_data eth_data = {0};
+	struct rte_eth_dev eth_dev = { .data = &eth_data };
+	bool saved_pending = priv->drain_pending;
+	bool saved_needs = priv->needs_drain;
+	bool saved_quiesced = priv->quiesced;
+	uint16_t enqueued, dequeued;
+	int enq_errno, deq_errno, start_ret, configure_ret, close_ret, port_ret, delete_ret;
+	int restore_ret;
+
+	priv->drain_pending = true;
+	priv->needs_drain = true;
+	priv->quiesced = true;
+	rte_errno = 0;
+	enqueued = rte_event_enqueue_burst(evdev, 0, &event, 1);
+	enq_errno = rte_errno;
+	rte_errno = 0;
+	dequeued = rte_event_dequeue_burst(evdev, 0, &event, 1, 0);
+	deq_errno = rte_errno;
+	rte_event_dev_stop(evdev);
+	start_ret = rte_event_dev_start(evdev);
+	configure_ret = dev->dev_ops->dev_configure(dev);
+	close_ret = rte_event_dev_close(evdev);
+	port_ret = rte_event_port_setup(evdev, 0, &port_conf);
+	delete_ret = dev->dev_ops->eth_rx_adapter_queue_del(dev, &eth_dev, -1);
+	priv->drain_pending = saved_pending;
+	priv->needs_drain = saved_needs;
+	priv->quiesced = saved_quiesced;
+	restore_ret = rte_event_dev_start(evdev);
+
+	RTE_TEST_ASSERT_SUCCESS(restore_ret, "Failed to restore the simulated drain fixture");
+	RTE_TEST_ASSERT_EQUAL(enqueued, 0, "Failed drain accepted an event");
+	RTE_TEST_ASSERT_EQUAL(dequeued, 0, "Failed drain dequeued an event");
+	RTE_TEST_ASSERT_EQUAL(enq_errno, EBUSY, "Failed-drain enqueue lost EBUSY");
+	RTE_TEST_ASSERT_EQUAL(deq_errno, EBUSY, "Failed-drain dequeue lost EBUSY");
+	RTE_TEST_ASSERT_EQUAL(start_ret, -EBUSY, "Failed drain allowed restart");
+	RTE_TEST_ASSERT_EQUAL(configure_ret, -EBUSY, "Failed drain allowed configure");
+	RTE_TEST_ASSERT_EQUAL(close_ret, -EBUSY, "Failed drain allowed close");
+	RTE_TEST_ASSERT_EQUAL(port_ret, -EBUSY, "Failed drain allowed port setup");
+	RTE_TEST_ASSERT_EQUAL(delete_ret, -EBUSY, "Failed drain allowed binding deletion");
+	RTE_TEST_ASSERT(dev->data->ports[0] == ev_port && ev_port->dpio_dev == dpio,
+		"Failed drain released the owned DPIO");
+	return 0;
+}
+
 static int
 validate_queue_to_port_single_link(uint32_t index, uint8_t port,
 			struct rte_event *ev)
@@ -1699,7 +1922,11 @@ test_eventdev_dpaa2(void)
 	DPAA2_TEST_RUN(eventdev_setup_reconfigure, eventdev_teardown,
 			test_reconfigure_unsetup_port);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_unlink_failure_preserves_push);
-	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_stop_restart_preserves_events);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_multiprocess_stop_compat);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dev_stop_flush);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dev_stop_unlinked);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dev_stop_after_quiesce);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dev_drain_failure_guards);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_atomic_seq_metadata);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index de4e12bf71..45fb271599 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -34,6 +34,15 @@
 #include <fsl_qbman_debug.h>
 #include <dpaax_devarg.h>
 
+static __rte_atomic dpaa2_eth_eventq_cleanup_t dpaa2_event_cleanup_cb;
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_cleanup_register)
+void
+dpaa2_eth_eventq_cleanup_register(dpaa2_eth_eventq_cleanup_t cb)
+{
+	rte_atomic_store_explicit(&dpaa2_event_cleanup_cb, cb, rte_memory_order_release);
+}
+
 static void
 dpaa2_dev_args_set_strict_order(void *vdev, const char *key, int val)
 {
@@ -1789,12 +1798,26 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	struct fsl_mc_io *dpni = dev->process_private;
 	int i, ret;
 	struct rte_eth_link link;
+	dpaa2_eth_eventq_cleanup_t cleanup;
 
 	PMD_INIT_FUNC_TRACE();
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	if (priv->evq_attach_num) {
+		cleanup = rte_atomic_load_explicit(&dpaa2_event_cleanup_cb,
+			rte_memory_order_acquire);
+		if (!cleanup) {
+			DPAA2_PMD_ERR("No local event cleanup callback for %s", dev->data->name);
+			return -EBUSY;
+		}
+		ret = cleanup(dev);
+		if (ret) {
+			DPAA2_PMD_ERR("Failed(%d) to cleanup; retaining queue resources", ret);
+			return ret;
+		}
+	}
 	if (priv->evq_attach_num) {
 		DPAA2_PMD_ERR("Detach %u Rx event queues before closing %s",
 			priv->evq_attach_num, dev->data->name);
@@ -1835,10 +1858,8 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	}
 	/* Close the device at underlying layer*/
 	ret = dpni_close(dpni, CMD_PRI_LOW, priv->token);
-	if (ret) {
-		DPAA2_PMD_ERR("Failure closing dpni device with err code %d",
-			ret);
-	}
+	if (ret)
+		DPAA2_PMD_ERR("Failed(%d) to close dpni.%d", ret, priv->hw_id);
 
 	/* Free the allocated memory for ethernet private data and dpni*/
 	priv->hw = NULL;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index a568500cee..4e9f9e6d13 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -580,6 +580,16 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 		int eth_rx_queue_id, const void *event_owner,
 		struct dpaa2_event_ctx **event_ctx);
 
+typedef int (*dpaa2_eth_eventq_cleanup_t)(struct rte_eth_dev *dev);
+
+/**
+ * Register a process-local callback that prepares all Rx event owners for close.
+ * Return zero only after this Ethernet device's owned Rx bindings are removed.
+ * Keep the callback valid until all native event bindings have been removed.
+ */
+__rte_internal
+void dpaa2_eth_eventq_cleanup_register(dpaa2_eth_eventq_cleanup_t cb);
+
 uint16_t dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
 
 uint16_t dpaa2_dev_loopback_rx(void *queue, struct rte_mbuf **bufs,
-- 
2.43.0


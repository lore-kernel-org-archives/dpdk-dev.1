Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06649606A330
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=k5dMiw45
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 97BDD42F7B;
	Thu, 10 Dec 2026 13:30:44 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 16ED542D72
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:11 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id E735760000B1;
 Thu, 10 Dec 2026 13:30:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8FbsaKFuUOyb; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 270236000495;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 270236000495
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905807;
 bh=GA5877x5vx5oXirb4igA2Vw1+td0VFPt2GWNSr/hVrw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=k5dMiw45GV2qIb1Pgz/3D5KB1e5DAOx54U8PeyukfHtG8KzS9zNhj3aW0TMgmFvIa
 +cRyVOH/kttZ4ugTrTTT+j9ACh6fzB88baknKe6PTz7KdHgeb3u9LaKeC28I5a+Rba
 7xvPJeE1+oYTtt0CN1rEHfBdQnM6rSb7xQNa8v5br/Ca/xUdrMt2f+FEvrMK+C54TS
 x1QMJkBO1CVhmzucRXsuwCEAD3NzQi69t5+9esKt3bd2AQh2PdKMKdlmW2kQ+XwWHv
 MYWf+STQbPPFmtaKMQluxmNjgBo0Z0bPFec0O06pg4R61okoRgl5k1lgQqzvFsL6nD
 wRY6ysK78LM+A==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A17581800226;
 Thu, 10 Dec 2026 20:30:06 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 54/60] drivers: support dedicated DPAA2 DPIOs per Rx queue
Date: Thu, 10 Dec 2026 17:59:35 +0530
Message-ID: <20261210122942.1609436-55-prashant.gupta_3@nxp.com>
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

Allow interrupt-enabled Rx queues to use dedicated DPIO portals instead
of sharing one portal per lcore. Each queue then has its own interrupt
file descriptor for independent wakeups.

Add drv_rx_intr_dpio_mode: 0 retains the default per-lcore mode, while
1 selects per-queue portals. Restrict dedicated portals to the primary
process and bind stashing and interrupt affinity to the polling worker,
with retry on affinity failures.

Preserve outstanding dequeue results when a queue changes lcore.
Bound prefetch consumption by the current burst size and consume pending
results before issuing further pulls.

Quiesce interrupts and drain outstanding dequeues before queue release
or device stop. Remove epoll registrations before releasing portals at
close, deferring failed portal cleanup to the bus.

Group queue NAPI resources and state in dpaa2_queue_napi and centralize
common state operations in inline helpers.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst                |  92 ++--
 doc/guides/rel_notes/release_27_03.rst   |   5 +
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c |  29 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h |   9 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |  21 +-
 drivers/event/dpaa2/dpaa2_scheduler.c    |   2 +-
 drivers/net/dpaa2/dpaa2_ethdev.c         | 524 ++++++++++++++++-------
 drivers/net/dpaa2/dpaa2_ethdev.h         |  62 +++
 drivers/net/dpaa2/dpaa2_rxtx.c           | 331 +++++++++-----
 9 files changed, 775 insertions(+), 300 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index c5d9c02bf9..03da7b66ce 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -546,8 +546,8 @@ Configure all relevant DPIOs to disable batching throughout the application.
 DPNI device arguments
 ~~~~~~~~~~~~~~~~~~~~~
 
-The device arguments below use zero to disable an option and a nonzero value
-to enable it.
+Unless stated otherwise, the device arguments below use zero to disable an option
+and a nonzero value to enable it.
 Invalid values produce a warning and leave the current setting unchanged.
 If the entire devargs list cannot be parsed, a warning is logged and none
 of its options are applied; existing settings, including defaults, are retained.
@@ -601,6 +601,17 @@ overrides the corresponding device
 arguments, including an explicit zero.
 Builds with IEEE1588 support force Tx confirmation on even with ``drv_tx_conf=0``.
 
+``drv_rx_intr_dpio_mode``
+   Select the Rx interrupt portal allocation mode for this DPNI:
+   ``0`` (default) shares one Rx DPIO per lcore;
+   ``1`` reserves a dedicated DPIO per Rx queue.
+   No other values are accepted.
+   For example, ``fslmc:dpni.1,drv_rx_intr_dpio_mode=1`` selects per-queue portals.
+   This argument does not enable Rx interrupts: the application must also set
+   ``intr_conf.rxq = 1`` in ``struct rte_eth_conf`` before configuring the port.
+   With Rx interrupts disabled, no dedicated Rx portals are allocated.
+   See :ref:`dpaa2_rx_queue_interrupts` for resource and application requirements.
+
 RSS hash reporting
 ------------------
 
@@ -733,43 +744,70 @@ is fixed and cannot be changed. So, even when the ``rxmode.mtu``
 member of ``struct rte_eth_conf`` is set to a value lower than 10240, frames
 up to 10240 bytes can still reach the host interface.
 
+.. _dpaa2_rx_queue_interrupts:
+
 Rx queue interrupts
 ~~~~~~~~~~~~~~~~~~~
 
 Rx queue interrupts (``rte_eth_dev_rx_intr_*``) let a worker sleep on a queue
 instead of busy-polling.
 Enable them by setting ``intr_conf.rxq = 1`` before configuring the port.
-Note:
+The ``drv_rx_intr_dpio_mode`` device argument selects between two modes:
+
+Per-lcore portals (``drv_rx_intr_dpio_mode=0``, default)
+   Queues polled by the same lcore share one Rx DPIO and its interrupt source.
+   Queue setup creates a registration eventfd, allowing the worker to call
+   ``rte_eth_dev_rx_intr_ctl_q()`` before its first
+   ``rte_eth_dev_rx_intr_enable()``. First enable replaces that registration
+   with a queue-owned duplicate of the DPIO eventfd, preserving the epoll instance
+   and application data, then closes the initial registration fd.
+   Queue fd numbers are distinct, including across ports sharing the same DPIO;
+   their underlying eventfd and interrupt source remain shared. A wakeup may
+   therefore require polling any of that worker's queues.
+   The duplicate is retained until rebinding or device close; the driver never
+   closes the DPIO's original fd or the application's epoll instance.
+   Failed binding restores the previous registration where possible and
+   returns an error; if rollback also fails, re-register before retrying.
+   Check enable errors and keep polling rather than sleeping on failure.
+   Applications registering raw fds outside ``rte_eth_dev_rx_intr_ctl_q()``
+   must still enable first, then obtain the actual DPIO fd.
+
+Per-queue portals (``drv_rx_intr_dpio_mode=1``)
+   Each Rx queue reserves its own DPIO at queue setup and uses that portal
+   for both polling and interrupt notifications.
+   The interrupt fd is available after successful queue setup, so it can be
+   registered with ``rte_eth_dev_rx_intr_ctl_q()`` before the first arm.
+   Queues have distinct fds even when polled by the same lcore.
+   This mode requires the primary process; secondary processes cannot use
+   interrupt-enabled ports configured with dedicated Rx portals.
+   The DPRC must provide one DPIO per Rx queue in addition to those needed
+   by Tx and other DPAA2 consumers. Queue setup fails with ``-ENODEV`` if
+   no DPIO is available; it does not fall back to per-lcore portals.
+   Dedicated portals are retained across port stop/start and released at close.
+
+Common requirements and limitations:
 
 - Each Rx queue needs its own DPCON (notification channel),
   drawn from the shared fslmc bus pool.
   The DPRC must provision at least as many DPCON objects
-  as Rx queues (these are shared with the event PMD);
+  as Rx queues in addition to those used by the event PMD and other consumers;
   queue setup fails with ``-ENODEV`` if the pool is exhausted.
 - ``rte_eth_dev_rx_intr_enable()`` / ``rte_eth_dev_rx_intr_disable()``
-  drive the per-lcore QBMan software portal
-  and must be called from the lcore that polls the queue.
-  Before transferring a queue to another lcore, disable its interrupts,
-  remove its epoll registration and stop queue accesses on the old worker.
-  Enable on the new worker and register its actual fd.
-  Stop receive callers and interrupt waiters before queue release or teardown.
-  The application must call ``rte_eth_dev_rx_intr_disable()`` on that lcore
-  before stopping or closing the port.
-- Queue setup creates a registration eventfd, allowing the worker to call
-  ``rte_eth_dev_rx_intr_ctl_q()`` before its first
-  ``rte_eth_dev_rx_intr_enable()``. First enable replaces that registration
-  with a queue-owned duplicate of the DPIO eventfd, preserving the epoll instance
-  and application data, then closes the initial registration fd.
-  Queue fd numbers are distinct, including across ports sharing the same DPIO;
-  their underlying eventfd and interrupt source remain shared. A wakeup may
-  therefore require polling any of that worker's queues.
-  The duplicate is retained until rebinding or device close; the driver never
-  closes the DPIO's original fd or the application's epoll instance.
-  Failed binding restores the previous registration where possible and
-  returns an error; if rollback also fails, re-register before retrying.
-  Check enable errors and keep polling rather than sleeping on failure.
-  Applications registering raw fds outside ``rte_eth_dev_rx_intr_ctl_q()``
-  must still enable first, then obtain the actual DPIO fd.
+  must be called from the lcore that polls the queue.
+  Access to a queue must be serialized: before transferring it to another lcore,
+  disable its interrupts, remove its epoll registration and stop queue accesses
+  on the old worker. Enable on the new worker and register its actual fd.
+  Dedicated mode preserves outstanding prefetched results for the new owner.
+- Stop receive callers and interrupt waiters before queue release or port stop/close.
+  The application must call ``rte_eth_dev_rx_intr_disable()`` on the polling lcore
+  before handing the queue to the control thread for teardown.
+  Dedicated queues drain outstanding dequeues during release and stop/close.
+  Incomplete dequeue results can cause port stop/close to return ``-EAGAIN``;
+  check the return value rather than assuming the queue has drained.
+- The default per-lcore prefetch path requires the same ``nb_pkts`` across
+  receive calls for a queue; use ``drv_no_prefetch=1`` for variable burst sizes.
+  Dedicated mode honors the current burst limit even with prefetch enabled,
+  retaining excess results for later calls.
 - The Rx error queue (``drv_err_queue`` devarg) is not drained
   while a queue runs in interrupt mode.
 - The DPIO MSI is pinned to the polling core as a best-effort latency optimisation
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 84123a6548..08a85b1f7a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -120,6 +120,11 @@ New Features
 
   Added ``drv_strict_order`` to select strict ordering for ordered event queues.
 
+  Added ``drv_rx_intr_dpio_mode`` for interrupt-enabled Rx queues:
+  ``0`` (default) retains per-lcore portals; ``1`` reserves one DPIO and a
+  separate interrupt fd per queue. Per-queue mode requires the primary
+  process and one additional DPIO per Rx queue.
+
   Updated integer switches: zero disables an option and nonzero enables it.
   Repeated options use the last valid value; invalid values are warned about
   and ignored without changing the setting.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index c7e7b427ee..fb038351d6 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -417,21 +417,35 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id)
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_bind_to_current_cpu)
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_stash_to_current_cpu)
 int
-dpaa2_dpio_bind_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev)
+dpaa2_dpio_stash_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev)
 {
 	int cpu = dpaa2_get_core_id();
-	int ret;
 
 	if (cpu < 0) {
 		DPAA2_BUS_WARN("DPIO.%d worker is not pinned to one physical CPU",
 			dpio_dev->hw_id);
 		return -EINVAL;
 	}
-	ret = dpaa2_configure_stashing(dpio_dev, cpu);
+	return dpaa2_configure_stashing(dpio_dev, cpu);
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_bind_to_current_cpu)
+int
+dpaa2_dpio_bind_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev)
+{
+	int cpu, ret;
+
+	ret = dpaa2_dpio_stash_to_current_cpu(dpio_dev);
 	if (ret)
 		return ret;
+	cpu = dpaa2_get_core_id();
+	if (cpu < 0) {
+		DPAA2_BUS_WARN("DPIO.%d worker is not pinned to one physical CPU",
+			dpio_dev->hw_id);
+		return -EINVAL;
+	}
 	return dpaa2_dpio_intr_affinity_set(dpio_dev, cpu);
 }
 
@@ -693,6 +707,13 @@ int rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev)
 	return dpaa2_put_qbman_swp(dpio_dev, false);
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_free_or_defer)
+int
+dpaa2_dpio_free_or_defer(struct dpaa2_dpio_dev *dpio_dev)
+{
+	return dpaa2_put_qbman_swp(dpio_dev, true);
+}
+
 static void
 dpaa2_close_dpio_device(int object_id)
 {
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 0c588d4e12..c4df29811d 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -96,6 +96,10 @@ void dpaa2_dpio_affine_intr_to_core(struct dpaa2_dpio_dev *dpio_dev);
 __rte_internal
 int dpaa2_dpio_bind_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev);
 
+/* Update stashing without changing the portal's interrupt affinity. */
+__rte_internal
+int dpaa2_dpio_stash_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev);
+
 /* Allocate FQ dequeue storage for the largest supported pull, before DPIO binding. */
 __rte_internal
 int
@@ -139,4 +143,9 @@ __rte_internal
 int
 rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev);
 
+/* Relinquish a quiesced portal, deferring failed cleanup to the bus. */
+__rte_internal
+int
+dpaa2_dpio_free_or_defer(struct dpaa2_dpio_dev *dpio_dev);
+
 #endif /* _DPAA2_HW_DPIO_H_ */
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index a9c5ec6454..ea126cd461 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -9,6 +9,7 @@
 #define _DPAA2_HW_PVT_H_
 
 #include <rte_compat.h>
+#include <rte_bitset.h>
 #include <rte_stdatomic.h>
 #include <rte_eventdev.h>
 #include <dpaax_iova_table.h>
@@ -267,6 +268,21 @@ struct dpaa2_queue;
 typedef void (dpaa2_queue_cb_eqresp_free_t)(uint16_t eqresp_ci,
 					struct dpaa2_queue *dpaa2_q);
 
+struct dpaa2_queue_napi {
+	struct dpaa2_dpcon_dev *dpcon;		/*!< notif channel, NULL = napi off */
+	struct dpaa2_dpio_dev *dpio;		/*!< dedicated Rx queue portal, if any */
+	int32_t registration_fd;		/*!< owned registration eventfd/alias, or -1 */
+	uint32_t lcore;
+	uint64_t pending_lcores[RTE_BITSET_NUM_WORDS(RTE_MAX_LCORE)];
+	uint64_t stash_retry_tsc;
+	uint64_t intr_retry_tsc;
+	bool stash_bound;
+	bool intr_bound;
+	bool pending;
+	RTE_ATOMIC(struct dpaa2_dpio_dev *) sub_dpio;	/*!< subscribed portal or NULL */
+	bool armed;				/*!< this queue requests DQRI wakeups */
+};
+
 typedef void (dpaa2_eventq_cb)(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_result *dq, void *ctx, struct rte_event *ev);
 
@@ -343,10 +359,7 @@ struct __rte_cache_aligned dpaa2_queue {
 	 * (DEST_DPCON, static); the polling worker points the channel's CDAN at
 	 * its ethrx portal, arms the DQRI, and drains by channel volatile pull.
 	 */
-	struct dpaa2_dpcon_dev *napi_dpcon;	/*!< notif channel, NULL = napi off */
-	int32_t napi_registration_fd;		/*!< owned registration eventfd/alias, or -1 */
-	RTE_ATOMIC(struct dpaa2_dpio_dev *) napi_sub_dpio;	/*!< subscribed portal or NULL */
-	uint8_t napi_armed;			/*!< this queue requests DQRI wakeups */
+	struct dpaa2_queue_napi napi;
 };
 
 #define dpaa2_queue_storage_alloc(q, num) \
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
index 904c79522e..b01fc75d21 100644
--- a/drivers/event/dpaa2/dpaa2_scheduler.c
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -340,7 +340,7 @@ rte_dpaa2_scheduler_add(void *sch_handle, uint16_t port_id,
 	}
 	rxq = priv->rx_vq[rxq_id];
 	cfg = &priv->rx_queue_cfg[rxq_id];
-	if (rxq->napi_dpcon || cfg->destination.type != DPNI_DEST_NONE) {
+	if (rxq->napi.dpcon || cfg->destination.type != DPNI_DEST_NONE) {
 		return dpaa2_scheduler_error(EBUSY,
 			"Port %u Rx queue %u already has a scheduling destination",
 			port_id, rxq_id);
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 5ddf17f231..b19a2399a2 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -57,6 +57,19 @@ dpaa2_dev_args_set_strict_order(void *vdev, const char *key, int val)
 	priv->en_loose_ordered = !val;
 }
 
+static void
+dpaa2_dev_args_set_rx_intr_dpio_mode(void *vdev, const char *key, int val)
+{
+	struct rte_eth_dev *dev = vdev;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+
+	if (val != DPAA2_RX_INTR_DPIO_PER_QUEUE && val != DPAA2_RX_INTR_DPIO_PER_LCORE) {
+		DPAA2_PMD_WARN("Invalid %s value %d; keeping previous setting", key, val);
+		return;
+	}
+	priv->rx_intr_dpio_mode = val;
+}
+
 /* Generate the parse table and registered keys from the same list. */
 #define DPAA2_DEVARGS(ENTRY) \
 	ENTRY("drv_loopback", NULL, DPAA2_RX_LOOPBACK_MODE) \
@@ -68,7 +81,8 @@ dpaa2_dev_args_set_strict_order(void *vdev, const char *key, int val)
 	ENTRY("drv_err_queue", NULL, DPAA2_RX_ERROR_QUEUE_FLAG) \
 	ENTRY("drv_no_taildrop", NULL, DPAA2_RX_TAILDROP_OFF) \
 	ENTRY("drv_no_data_stashing", NULL, DPAA2_RX_DATA_STASHING_OFF_FLAG) \
-	ENTRY("drv_strict_order", dpaa2_dev_args_set_strict_order, 0)
+	ENTRY("drv_strict_order", dpaa2_dev_args_set_strict_order, 0) \
+	ENTRY("drv_rx_intr_dpio_mode", dpaa2_dev_args_set_rx_intr_dpio_mode, 0)
 
 #define CHECK_INTERVAL         100  /* 100ms */
 #define MAX_REPEAT_TIME        90   /* 9s (90 * 100ms) in total */
@@ -577,7 +591,8 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 		mc_q->tc_index = i / priv->dist_queues;
 		mc_q->flow_id = i % priv->dist_queues;
 		mc_q->fqid = DPAA2_INVALID_FQ_ID;
-		mc_q->napi_registration_fd = -1;
+		dpaa2_napi_lcore_set(&mc_q->napi, LCORE_ID_ANY);
+		mc_q->napi.registration_fd = -1;
 		priv->rx_vq[i] = mc_q++;
 		dpaa2_q = priv->rx_vq[i];
 		ret = dpaa2_queue_storage_alloc(dpaa2_q,
@@ -689,7 +704,121 @@ dpaa2_clear_queue_active_dps(struct dpaa2_queue *q, int num_lcores)
 	}
 }
 
-static void dpaa2_dev_rx_queue_intr_unbind(struct dpaa2_queue *dpaa2_q);
+/* The worker disarms CDAN/DQRI; reset at close removes the FQ destination. */
+static void
+dpaa2_dev_rx_queue_intr_unbind(struct dpaa2_queue *dpaa2_q)
+{
+	if (!dpaa2_q || !dpaa2_q->napi.dpcon)
+		return;
+	if (dpaa2_q->napi.armed) {
+		DPAA2_PMD_WARN("rxq(tc%d.flow%d) intr was not disabled ",
+			dpaa2_q->tc_index, dpaa2_q->flow_id);
+	}
+	dpaa2_napi_sub_dpio_set(&dpaa2_q->napi, NULL);
+}
+
+static void
+dpaa2_napi_drain_portal(struct dpaa2_dpio_dev *dpio)
+{
+	const struct qbman_result *dq;
+
+	while ((dq = qbman_swp_dqrr_next(dpio->sw_portal)))
+		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	qbman_swp_interrupt_clear_status(dpio->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
+}
+
+static void
+dpaa2_napi_disarm_portal(struct dpaa2_dpio_dev *dpio, bool mask_first)
+{
+	if (mask_first)
+		qbman_swp_interrupt_set_inhibit(dpio->sw_portal, 1);
+	dpaa2_napi_drain_portal(dpio);
+	if (!mask_first)
+		qbman_swp_interrupt_set_inhibit(dpio->sw_portal, 1);
+}
+
+static int
+dpaa2_napi_disarm(struct dpaa2_queue *rxq)
+{
+	struct dpaa2_dpio_dev *dpio = rxq->napi.dpio;
+	bool dedicated = !!dpio;
+	uint64_t ev;
+	ssize_t nb;
+	int ret;
+
+	if (!dedicated)
+		dpio = dpaa2_napi_sub_dpio_get(&rxq->napi);
+	if (!dpio || !rxq->napi.armed)
+		return 0;
+	if (dedicated) {
+		if (rxq->napi.lcore != rte_lcore_id()) {
+			DPAA2_PMD_ERR("rxq flow %u: disarm on polling lcore %u before stop",
+				rxq->flow_id, rxq->napi.lcore);
+			return -EPERM;
+		}
+		if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+			DPAA2_PMD_ERR("rxq flow %u: interrupt disarm requires the primary process",
+				rxq->flow_id);
+			return -ENOTSUP;
+		}
+		if (!rxq->napi.dpcon || !dpio->ethrx_intr_refcnt) {
+			DPAA2_PMD_ERR("rxq flow %u has invalid interrupt state", rxq->flow_id);
+			return -EIO;
+		}
+	} else {
+		rxq->napi.armed = false;
+	}
+	ret = qbman_swp_CDAN_disable(dpio->sw_portal, rxq->napi.dpcon->qbman_ch_id);
+	if (dedicated && ret) {
+		DPAA2_PMD_ERR("rxq flow %u: CDAN disable failed: %d", rxq->flow_id, ret);
+		return ret;
+	}
+	if (!dedicated && (!dpio->ethrx_intr_refcnt || --dpio->ethrx_intr_refcnt))
+		return 0;
+	dpaa2_napi_disarm_portal(dpio, dedicated);
+	do {
+		nb = read(rte_intr_fd_get(dpio->intr_handle), &ev, sizeof(ev));
+	} while (dedicated && nb < 0 && errno == EINTR);
+	if (dedicated) {
+		if (nb != sizeof(ev) && !(nb < 0 && errno == EAGAIN)) {
+			ret = nb < 0 ? -errno : -EIO;
+			DPAA2_PMD_ERR("rxq flow %u: eventfd drain failed: %d", rxq->flow_id, ret);
+			return ret;
+		}
+		rxq->napi.armed = false;
+		dpio->ethrx_intr_refcnt--;
+	} else if (nb != sizeof(ev) && errno != EAGAIN) {
+		DPAA2_PMD_DEBUG("napi: eventfd drain rxq(tc%d.flow%d) (%zd)",
+			rxq->tc_index, rxq->flow_id, nb);
+	}
+	return 0;
+}
+
+static int
+dpaa2_quiesce_rx_intr_queues(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *rxq;
+	int i, ret;
+
+	if (!priv->q_base || priv->rx_intr_dpio_mode != DPAA2_RX_INTR_DPIO_PER_QUEUE)
+		return 0;
+	for (i = 0; i < priv->nb_rx_queues; i++) {
+		rxq = priv->rx_vq[i];
+		if (!rxq || !rxq->napi.dpio)
+			continue;
+		ret = dpaa2_napi_disarm(rxq);
+		if (ret)
+			return ret;
+		ret = dpaa2_dev_rx_queue_drain(rxq);
+		if (ret) {
+			DPAA2_PMD_WARN("rxq %d: dequeue still pending: %d", i, ret);
+			return ret;
+		}
+	}
+	return 0;
+}
 
 static int
 dpaa2_unregister_rx_intr(struct rte_eth_dev *dev)
@@ -727,6 +856,30 @@ dpaa2_unregister_rx_intr(struct rte_eth_dev *dev)
 	return first_error;
 }
 
+static int
+dpaa2_release_rx_intr_resources(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *rxq;
+	int i, ret, first_error = 0;
+
+	if (!priv->q_base || priv->rx_intr_dpio_mode != DPAA2_RX_INTR_DPIO_PER_QUEUE)
+		return 0;
+	for (i = 0; i < priv->nb_rx_queues; i++) {
+		rxq = priv->rx_vq[i];
+		if (!rxq || !rxq->napi.dpio)
+			continue;
+		ret = dpaa2_dpio_free_or_defer(rxq->napi.dpio);
+		if (ret) {
+			DPAA2_PMD_ERR("rxq %d: DPIO cleanup deferred: %d", i, ret);
+			if (!first_error)
+				first_error = ret;
+		}
+		rxq->napi.dpio = NULL;
+	}
+	return first_error;
+}
+
 static void
 dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 {
@@ -741,19 +894,18 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 		/* cleaning up queue storage */
 		for (i = 0; i < priv->nb_rx_queues; i++) {
 			dpaa2_q = priv->rx_vq[i];
-			if (dpaa2_q->napi_registration_fd >= 0) {
-				if (close(dpaa2_q->napi_registration_fd)) {
+			if (dpaa2_q->napi.registration_fd >= 0) {
+				if (close(dpaa2_q->napi.registration_fd)) {
 					DPAA2_PMD_ERR("rxq %d: registration fd close failed: %s",
 						i, strerror(errno));
 				}
-				dpaa2_q->napi_registration_fd = -1;
+				dpaa2_q->napi.registration_fd = -1;
 			}
-			if (dpaa2_q->napi_dpcon) {	/* release the rx-intr channel */
+			if (dpaa2_q->napi.dpcon) {	/* release the rx-intr channel */
 				dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
-				rte_dpaa2_free_dpcon_dev(dpaa2_q->napi_dpcon);
-				dpaa2_q->napi_dpcon = NULL;
-				rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio,
-						NULL, rte_memory_order_release);
+				rte_dpaa2_free_dpcon_dev(dpaa2_q->napi.dpcon);
+				dpaa2_q->napi.dpcon = NULL;
+				dpaa2_napi_sub_dpio_set(&dpaa2_q->napi, NULL);
 			}
 			dpaa2_clear_queue_active_dps(dpaa2_q,
 						RTE_MAX_LCORE);
@@ -1047,6 +1199,14 @@ dpaa2_dev_rx_queue_release_pending(struct rte_eth_dev *dev, uint16_t rx_queue_id
 			rx_queue_id);
 		return -EBUSY;
 	}
+	if (dpaa2_q->napi.dpio) {
+		ret = dpaa2_napi_disarm(dpaa2_q);
+		if (ret)
+			return ret;
+		ret = dpaa2_dev_rx_queue_drain(dpaa2_q);
+		if (ret)
+			return ret;
+	}
 	if (priv->rx_queue_cfg_valid[rx_queue_id])
 		cfg = priv->rx_queue_cfg[rx_queue_id];
 	else
@@ -1077,7 +1237,7 @@ dpaa2_dev_rx_queue_release_pending(struct rte_eth_dev *dev, uint16_t rx_queue_id
 	priv->rx_queue_cfg_valid[rx_queue_id] = false;
 
 	/* keep the DPCON on the FQ across a reconfigure; freed at dev_close */
-	if (dpaa2_q->napi_dpcon)
+	if (dpaa2_q->napi.dpcon)
 		dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
 
 	dpaa2_q->mb_pool = NULL;
@@ -1151,7 +1311,7 @@ dpaa2_napi_intr_fd_set(struct rte_eth_dev *dev, uint16_t queue_id, int fd)
 	data = registered ? event->epdata.data : NULL;
 	if (registered) {
 		/* Only replace this queue's independently owned descriptor. */
-		if (old_fd != rxq->napi_registration_fd || old_vec != vec) {
+		if (old_fd != rxq->napi.registration_fd || old_vec != vec) {
 			DPAA2_PMD_ERR("rxq %u: unregister the borrowed fd before changing DPIO",
 				queue_id);
 			return -EBUSY;
@@ -1194,7 +1354,7 @@ dpaa2_napi_intr_fd_prepare(struct rte_eth_dev *dev, uint16_t queue_id)
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_queue *rxq = priv->rx_vq[queue_id];
 	struct rte_epoll_event *event;
-	bool allocated = rxq->napi_registration_fd < 0;
+	bool allocated = rxq->napi.registration_fd < 0;
 	int fd, ret;
 
 	event = rte_intr_elist_index_get(dev->intr_handle, queue_id);
@@ -1206,7 +1366,7 @@ dpaa2_napi_intr_fd_prepare(struct rte_eth_dev *dev, uint16_t queue_id)
 	if (rte_atomic_load_explicit(&event->status, rte_memory_order_acquire) ==
 		RTE_EPOLL_VALID)
 		return 0;
-	fd = rxq->napi_registration_fd;
+	fd = rxq->napi.registration_fd;
 	if (allocated) {
 		fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
 		if (fd < 0) {
@@ -1224,7 +1384,7 @@ dpaa2_napi_intr_fd_prepare(struct rte_eth_dev *dev, uint16_t queue_id)
 		}
 		return ret;
 	}
-	rxq->napi_registration_fd = fd;
+	rxq->napi.registration_fd = fd;
 	return 0;
 }
 
@@ -1241,7 +1401,8 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct fsl_mc_io *dpni = dev->process_private;
-	bool dpcon_allocated = false;
+	bool dpcon_allocated = false, dpio_allocated = false;
+	bool intr_fd_updated = false;
 	struct dpaa2_queue *dpaa2_q, *other_q;
 	struct dpni_queue cfg;
 	struct dpni_queue_id qid;
@@ -1250,7 +1411,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	uint32_t cg_nb_desc = 0;
 	struct dpni_taildrop taildrop;
 	struct dpaa2_rx_cg_desc *cg_desc = NULL;
-	int ret;
+	int ret, cleanup_ret, old_vec = 0, old_fd = 0;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -1307,25 +1468,57 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	 * The DQRR burst replaces the poll path for every queue at once, so a
 	 * missing channel is fatal rather than a silent per-queue fallback.
 	 */
-	rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio, NULL,
-			rte_memory_order_release);
-	if (dev->data->dev_conf.intr_conf.rxq && !dpaa2_q->napi_dpcon) {
-		dpaa2_q->napi_dpcon = rte_dpaa2_alloc_dpcon_dev();
-		if (!dpaa2_q->napi_dpcon) {
+	dpaa2_napi_sub_dpio_set(&dpaa2_q->napi, NULL);
+	if (dev->data->dev_conf.intr_conf.rxq && !dpaa2_q->napi.dpcon) {
+		dpaa2_q->napi.dpcon = rte_dpaa2_alloc_dpcon_dev();
+		if (!dpaa2_q->napi.dpcon) {
 			DPAA2_PMD_ERR("rxq %d: no DPCON for rx-queue interrupts", rx_queue_id);
 			ret = -ENODEV;
 			goto err_free_dpcon;
 		}
 		dpcon_allocated = true;
 		/* the DPCON must be enabled to generate CDAN notifications */
-		ret = dpcon_enable(&dpaa2_q->napi_dpcon->dpcon, CMD_PRI_LOW,
-				dpaa2_q->napi_dpcon->token);
+		ret = dpcon_enable(&dpaa2_q->napi.dpcon->dpcon, CMD_PRI_LOW,
+				dpaa2_q->napi.dpcon->token);
 		if (ret) {
 			DPAA2_PMD_ERR("rxq %d: dpcon_enable: %d", rx_queue_id, ret);
 			goto err_free_dpcon;
 		}
 	}
 
+	if (dev->data->dev_conf.intr_conf.rxq &&
+		priv->rx_intr_dpio_mode == DPAA2_RX_INTR_DPIO_PER_QUEUE) {
+		if (!dpaa2_q->napi.dpio) {
+			dpaa2_q->napi.dpio = rte_dpaa2_alloc_dpio_device(false, 0, -1);
+			if (!dpaa2_q->napi.dpio) {
+				DPAA2_PMD_ERR("rxq %u: no DPIO for Rx interrupts", rx_queue_id);
+				ret = -ENODEV;
+				goto err_free_dpcon;
+			}
+			dpio_allocated = true;
+		}
+		ret = dpaa2_dpio_intr_init(dpaa2_q->napi.dpio, 1, 0, false);
+		if (ret)
+			goto err_free_dpcon;
+		qbman_swp_interrupt_set_inhibit(dpaa2_q->napi.dpio->sw_portal, 1);
+
+		old_vec = rte_intr_vec_list_index_get(dev->intr_handle, rx_queue_id);
+		if (old_vec < 0) {
+			ret = old_vec;
+			goto err_free_dpcon;
+		}
+		old_fd = rte_intr_efds_index_get(dev->intr_handle, rx_queue_id);
+		ret = rte_intr_vec_list_index_set(dev->intr_handle, rx_queue_id,
+			rx_queue_id + RTE_INTR_VEC_RXTX_OFFSET);
+		if (ret)
+			goto err_free_dpcon;
+		intr_fd_updated = true;
+		ret = rte_intr_efds_index_set(dev->intr_handle, rx_queue_id,
+			rte_intr_fd_get(dpaa2_q->napi.dpio->intr_handle));
+		if (ret)
+			goto err_free_dpcon;
+	}
+
 	/*Get the flow id from given VQ id*/
 	flow_id = dpaa2_q->flow_id;
 
@@ -1338,7 +1531,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	if (dpcon_allocated) {
 		options |= DPNI_QUEUE_OPT_DEST;
 		cfg.destination.type = DPNI_DEST_DPCON;
-		cfg.destination.id = dpaa2_q->napi_dpcon->dpcon_id;
+		cfg.destination.id = dpaa2_q->napi.dpcon->dpcon_id;
 	}
 
 	if (dpaa2_q->tc_index < priv->max_cgs && dpaa2_q->tc_index < MAX_TCS) {
@@ -1395,6 +1588,7 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	dpaa2_q->cgid = cfg.cgid;
 	/* The committed queue now owns this destination, even if taildrop fails. */
 	dpcon_allocated = false;
+	dpio_allocated = false;
 
 	if (cfg.cgid == DPAA2_INVALID_CGID) {
 		memset(&taildrop, 0, sizeof(taildrop));
@@ -1424,7 +1618,8 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 			       nb_rx_desc);
 	}
 
-	if (dev->data->dev_conf.intr_conf.rxq) {
+	if (dev->data->dev_conf.intr_conf.rxq &&
+		priv->rx_intr_dpio_mode == DPAA2_RX_INTR_DPIO_PER_LCORE) {
 		ret = dpaa2_napi_intr_fd_prepare(dev, rx_queue_id);
 		if (ret)
 			goto err_free_dpcon;
@@ -1435,12 +1630,33 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	return 0;
 
 err_free_dpcon:
+	if (intr_fd_updated) {
+		cleanup_ret = rte_intr_vec_list_index_set(dev->intr_handle, rx_queue_id, old_vec);
+		if (cleanup_ret) {
+			DPAA2_PMD_ERR("rxq %u: vector rollback failed: %d",
+				rx_queue_id, cleanup_ret);
+		}
+		cleanup_ret = rte_intr_efds_index_set(dev->intr_handle, rx_queue_id, old_fd);
+		if (cleanup_ret) {
+			DPAA2_PMD_ERR("rxq %u: interrupt fd rollback failed: %d",
+				rx_queue_id, cleanup_ret);
+		}
+	}
+	if (dpio_allocated) {
+		cleanup_ret = rte_dpaa2_free_dpio_device(dpaa2_q->napi.dpio);
+		if (cleanup_ret) {
+			DPAA2_PMD_ERR("rxq %u: DPIO rollback failed: %d",
+				rx_queue_id, cleanup_ret);
+		} else {
+			dpaa2_q->napi.dpio = NULL;
+		}
+	}
 	/* free only the DPCON this call allocated; a pre-existing one belongs to
 	 * an earlier setup and is released at dev_close
 	 */
 	if (dpcon_allocated) {
-		rte_dpaa2_free_dpcon_dev(dpaa2_q->napi_dpcon);
-		dpaa2_q->napi_dpcon = NULL;
+		rte_dpaa2_free_dpcon_dev(dpaa2_q->napi.dpcon);
+		dpaa2_q->napi.dpcon = NULL;
 	}
 	return ret;
 }
@@ -1573,28 +1789,6 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	return 0;
 }
 
-/* drop a queue's worker portal reference; the FQ stays scheduled to its DPCON
- * (only dpni_reset at close un-schedules it). Teardown only.
- */
-static void
-dpaa2_dev_rx_queue_intr_unbind(struct dpaa2_queue *dpaa2_q)
-{
-	if (!dpaa2_q || !dpaa2_q->napi_dpcon)
-		return;
-
-	/* the portal (CDAN, DQRI) can only be torn down on the polling lcore;
-	 * warn if the app skipped rte_eth_dev_rx_intr_disable() before stop/close
-	 */
-	if (dpaa2_q->napi_armed)
-		DPAA2_PMD_WARN("rxq flow %u freed while armed; call "
-			       "rte_eth_dev_rx_intr_disable() on the polling "
-			       "lcore before stop/close", dpaa2_q->flow_id);
-
-	/* CDAN and DQRI teardown is the worker's job via rte_eth_dev_rx_intr_disable() */
-	rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio, NULL,
-			rte_memory_order_release);
-}
-
 static void
 dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 {
@@ -1975,6 +2169,10 @@ dpaa2_dev_stop(struct rte_eth_dev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	ret = dpaa2_quiesce_rx_intr_queues(dev);
+	if (ret)
+		return ret;
+
 	/* reset interrupt callback  */
 	if (intr_handle && rte_intr_fd_get(intr_handle) &&
 	    dev->data->dev_conf.intr_conf.lsc != 0) {
@@ -2048,9 +2246,15 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 		return -EINVAL;
 	}
 
+	ret = dpaa2_quiesce_rx_intr_queues(dev);
+	if (ret)
+		return ret;
 	cleanup_ret = dpaa2_unregister_rx_intr(dev);
 	if (dev->intr_handle && priv->q_base)
 		rte_intr_free_epoll_fd(dev->intr_handle);
+	ret = dpaa2_release_rx_intr_resources(dev);
+	if (!cleanup_ret)
+		cleanup_ret = ret;
 
 	dpaa2_tm_deinit(dev);
 	dpaa2_flow_clean(dev);
@@ -3213,7 +3417,7 @@ dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
 	dpaa2_ethq = eth_priv->rx_vq[rxq_id];
 	ctx = &dpaa2_ethq->event_ctx;
 	flow_id = dpaa2_ethq->flow_id;
-	if (ctx->attached || dpaa2_ethq->napi_dpcon ||
+	if (ctx->attached || dpaa2_ethq->napi.dpcon ||
 		eth_priv->rx_release_pending[rxq_id]) {
 		DPAA2_PMD_ERR("Rx queue %d already has a destination or pending release", rxq_id);
 		return -EBUSY;
@@ -3533,37 +3737,47 @@ rte_pmd_dpaa2_thread_init(void)
 	}
 }
 
-/* Arm rx-queue interrupts on the worker lcore: subscribe its ethrx portal to
- * the queue's DPCON channel (one-shot per-portal MC) and unmask the portal DQRI
- * (pure QBMan).
- *
- * Affinity is static queue-to-lcore; a lcore may own several rx queues. The
- * DQRI and the eventfd are portal-wide; on wake the worker polls each armed
- * queue's channel (one FQ per channel, no per-frame demux) and the portal's
- * inhibit bit is reference-counted by the number of its
- * queues currently armed (ethrx_intr_refcnt) -- disabling one queue must not
- * mask wakeups still wanted by its siblings. napi_armed and ethrx_intr_refcnt
- * are plain (not atomic): these ops run on the queue's owner lcore against its
- * own portal (one portal per lcore), so per-portal isolation keeps them from
- * racing, not control-plane serialization.
- *
- * A re-home reclaims the channel by poking the old portal, so the caller must
- * have quiesced the previous owner and disabled the queue there; napi_armed is
- * then 0 and only the new portal is counted.
- */
-/* Drain the portal DQRR (consuming pending CDANs) then clear SWPn_ISR.
- * Clearing while the ring is non-empty re-asserts the DQRI at once, so drain
- * first. Shared by arm and disarm; the caller sets the inhibit bit.
- */
-static void
-dpaa2_napi_drain_portal(struct dpaa2_dpio_dev *dpio)
+int
+dpaa2_dev_rx_queue_bind(struct dpaa2_queue *rxq)
 {
-	const struct qbman_result *dq;
+	uint32_t lcore = rte_lcore_id();
+	uint64_t now;
+	int ret;
 
-	while ((dq = qbman_swp_dqrr_next(dpio->sw_portal)))
-		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
-	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
-	qbman_swp_interrupt_clear_status(dpio->sw_portal, 0xffffffff);
+	if (!rxq->napi.dpio || lcore >= RTE_MAX_LCORE) {
+		DPAA2_PMD_ERR("rxq flow %u has no dedicated DPIO or registered lcore",
+			rxq->flow_id);
+		return -EINVAL;
+	}
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_PMD_ERR("rxq flow %u: dedicated DPIO requires the primary process",
+			rxq->flow_id);
+		return -ENOTSUP;
+	}
+	if (rxq->napi.lcore != lcore) {
+		if (rxq->napi.armed) {
+			DPAA2_PMD_ERR("rxq flow %u is still armed on lcore %u",
+				rxq->flow_id, rxq->napi.lcore);
+			return -EBUSY;
+		}
+		if (rxq->napi.lcore < RTE_MAX_LCORE &&
+			rxq->q_storage[rxq->napi.lcore]->active_dqs) {
+			dpaa2_napi_pending_set(&rxq->napi, rxq->napi.lcore);
+		}
+		dpaa2_napi_lcore_set(&rxq->napi, lcore);
+	}
+
+	if (!rxq->napi.stash_bound) {
+		now = rte_get_timer_cycles();
+		if (now >= rxq->napi.stash_retry_tsc) {
+			ret = dpaa2_dpio_stash_to_current_cpu(rxq->napi.dpio);
+			if (ret)
+				rxq->napi.stash_retry_tsc = now + rte_get_timer_hz();
+			else
+				rxq->napi.stash_bound = true;
+		}
+	}
+	return 0;
 }
 
 /* Quiesce this queue's in-flight prefetch VDQ before a sleep: a pull left in
@@ -3576,6 +3790,8 @@ dpaa2_napi_quiesce_vdq(struct dpaa2_queue *dpaa2_q)
 	struct queue_storage_info_t *qs = dpaa2_q->q_storage[rte_lcore_id()];
 	struct qbman_result *dq;
 
+	if (dpaa2_q->napi.dpio && dpaa2_q->napi.pending)
+		return -EAGAIN;
 	if (!qs || !qs->active_dqs)
 		return 0;
 	dq = dpaa2_dev_rx_wait_active_dq(qs, NULL, NULL, false);
@@ -3608,8 +3824,8 @@ dpaa2_napi_set_cdan_dest(struct dpaa2_queue *dpaa2_q, struct dpaa2_dpio_dev *dpi
 		.user_ctx = (uint64_t)(uintptr_t)dpaa2_q,
 	};
 
-	return dpcon_set_notification(&dpaa2_q->napi_dpcon->dpcon,
-			CMD_PRI_LOW, dpaa2_q->napi_dpcon->token, &ncfg);
+	return dpcon_set_notification(&dpaa2_q->napi.dpcon->dpcon,
+			CMD_PRI_LOW, dpaa2_q->napi.dpcon->token, &ncfg);
 }
 
 /* (Re)subscribe the queue's DPCON channel to dpio: set the CDAN context on the
@@ -3619,66 +3835,72 @@ dpaa2_napi_set_cdan_dest(struct dpaa2_queue *dpaa2_q, struct dpaa2_dpio_dev *dpi
  */
 static int
 dpaa2_napi_subscribe(struct rte_eth_dev *dev, uint16_t queue_id,
-		     struct dpaa2_dpio_dev *dpio, struct dpaa2_dpio_dev *old)
+	struct dpaa2_dpio_dev *dpio, struct dpaa2_dpio_dev *old)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_queue *dpaa2_q = priv->rx_vq[queue_id];
-	uint16_t chid = dpaa2_q->napi_dpcon->qbman_ch_id;
+	uint16_t chid = dpaa2_q->napi.dpcon->qbman_ch_id;
 	int fd, old_fd, ret;
+	bool alias = !dpaa2_q->napi.dpio;
 
 	if (old) {
 		/* re-home: CDAN already off old (-EBUSY ensures it was disabled
 		 * first); just drop the sub, never touch a foreign portal.
 		 */
-		rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio, NULL,
-				rte_memory_order_release);
+		dpaa2_napi_sub_dpio_set(&dpaa2_q->napi, NULL);
 	}
 	/* push_set ORs the channel-0 bit (idempotent across queues sharing the
 	 * portal); CDAN context = the queue, so the wake path can demux it.
 	 */
 	qbman_swp_push_set(dpio->sw_portal, 0, 1);
 	/* context only; the arm path is the sole place that enables the CDAN */
-	ret = qbman_swp_CDAN_set_context(dpio->sw_portal, chid,
-			(uint64_t)(uintptr_t)dpaa2_q);
+	ret = qbman_swp_CDAN_set_context(dpio->sw_portal, chid, (uint64_t)dpaa2_q);
 	if (ret) {
 		DPAA2_PMD_ERR("napi: CDAN set_context rxq %d: %d", queue_id, ret);
 		return ret;
 	}
 	ret = dpaa2_napi_set_cdan_dest(dpaa2_q, dpio);
 	if (ret) {
-		DPAA2_PMD_ERR("napi: dpcon_set_notification rxq %d: %d",
-			      queue_id, ret);
+		DPAA2_PMD_ERR("Failed(%d) to set CDAN of Rxq.%d to dpio.%d",
+			ret, queue_id, dpio->hw_id);
 		return ret;		/* CDAN not enabled here -> nothing to unwind */
 	}
 	DPAA2_PMD_DEBUG("napi-cdan rxq=%u dpio=%u chid=%u",
 		queue_id, dpio->index, chid);
-	/* Distinct descriptors isolate epoll registrations across ports/queues. */
-	fd = fcntl(rte_intr_fd_get(dpio->intr_handle), F_DUPFD_CLOEXEC, 0);
-	if (fd < 0) {
-		ret = -errno;
-		DPAA2_PMD_ERR("rxq %u: cannot duplicate DPIO interrupt fd: %d", queue_id, ret);
-		return ret;
+	fd = rte_intr_fd_get(dpio->intr_handle);
+	if (alias) {
+		/* Distinct descriptors isolate epoll registrations across ports/queues. */
+		fd = fcntl(fd, F_DUPFD_CLOEXEC, 0);
+		if (fd < 0) {
+			ret = -errno;
+			DPAA2_PMD_ERR("rxq %u: cannot duplicate DPIO interrupt fd: %d",
+				queue_id, ret);
+			return ret;
+		}
 	}
 	ret = dpaa2_napi_intr_fd_set(dev, queue_id, fd);
 	if (ret) {
-		if (close(fd)) {
+		if (alias && close(fd)) {
 			DPAA2_PMD_ERR("rxq %u: interrupt alias rollback close failed: %s",
 				queue_id, strerror(errno));
 		}
 		return ret;
 	}
-	old_fd = dpaa2_q->napi_registration_fd;
-	dpaa2_q->napi_registration_fd = fd;
-	if (old_fd >= 0 && close(old_fd)) {
-		ret = -errno;
-		DPAA2_PMD_ERR("rxq %u: previous registration fd close failed: %d", queue_id, ret);
+	if (alias) {
+		old_fd = dpaa2_q->napi.registration_fd;
+		dpaa2_q->napi.registration_fd = fd;
+		if (old_fd >= 0 && close(old_fd)) {
+			ret = -errno;
+			DPAA2_PMD_ERR("rxq %u: previous registration fd close failed: %d",
+				queue_id, ret);
+		}
 	}
-	rte_atomic_store_explicit(&dpaa2_q->napi_sub_dpio, dpio,
-			rte_memory_order_release);
+	dpaa2_napi_sub_dpio_set(&dpaa2_q->napi, dpio);
 	/* pin this portal's MSI to the worker's core: a CDAN wake then lands on
 	 * the same core the worker sleeps on, instead of the default spread.
 	 */
-	dpaa2_dpio_affine_intr_to_core(dpio);
+	if (alias)
+		dpaa2_dpio_affine_intr_to_core(dpio);
 	return ret;
 }
 
@@ -3688,6 +3910,7 @@ dpaa2_dev_rx_queue_intr_enable(struct rte_eth_dev *dev, uint16_t queue_id)
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_queue *dpaa2_q = priv->rx_vq[queue_id];
 	struct dpaa2_dpio_dev *dpio, *old;
+	uint64_t now;
 	int ret;
 
 	/* the generic API has no dev_started guard (unlike the burst dummy ops),
@@ -3696,17 +3919,24 @@ dpaa2_dev_rx_queue_intr_enable(struct rte_eth_dev *dev, uint16_t queue_id)
 	 */
 	if (!dev->data->dev_started)
 		return -EIO;
-	if (!dpaa2_q->napi_dpcon)
+	if (!dpaa2_q->napi.dpcon)
 		return -ENOTSUP;	/* no channel -> caller keeps polling */
 
-	if (dpaa2_affine_qbman_ethrx_swp())
-		return -EIO;
-	dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	if (dpaa2_q->napi.dpio) {
+		ret = dpaa2_dev_rx_queue_bind(dpaa2_q);
+		if (ret)
+			return ret;
+		dpio = dpaa2_q->napi.dpio;
+	} else {
+		if (dpaa2_affine_qbman_ethrx_swp())
+			return -EIO;
+		dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	}
 
-	old = rte_atomic_load_explicit(&dpaa2_q->napi_sub_dpio, rte_memory_order_acquire);
-	if (old && old != dpio && dpaa2_q->napi_armed) {
-		DPAA2_PMD_ERR("rxq %d still armed on another portal; disable it first",
-			      queue_id);
+	old = dpaa2_napi_sub_dpio_get(&dpaa2_q->napi);
+	if (old && old != dpio && dpaa2_q->napi.armed) {
+		DPAA2_PMD_ERR("rxq %d armed on dpio.%d != dpio.%d",
+			queue_id, old->hw_id, dpio->hw_id);
 		return -EBUSY;
 	}
 
@@ -3728,11 +3958,23 @@ dpaa2_dev_rx_queue_intr_enable(struct rte_eth_dev *dev, uint16_t queue_id)
 		if (ret)
 			return ret;
 	}
+	if (dpaa2_q->napi.dpio && !dpaa2_q->napi.intr_bound) {
+		now = rte_get_timer_cycles();
+		if (now >= dpaa2_q->napi.intr_retry_tsc) {
+			ret = dpaa2_dpio_bind_to_current_cpu(dpio);
+			if (ret) {
+				DPAA2_PMD_WARN("rxq %u: ISR affinity failed: %d", queue_id, ret);
+				dpaa2_q->napi.intr_retry_tsc = now + rte_get_timer_hz();
+			} else {
+				dpaa2_q->napi.intr_bound = true;
+			}
+		}
+	}
 
 	/* first arm on this portal: mask + drain stale CDANs, so the unmask on
 	 * the 0 -> 1 edge below is the sole DQRI open (independent of prior state)
 	 */
-	if (!dpaa2_q->napi_armed && dpio->ethrx_intr_refcnt == 0) {
+	if (!dpaa2_q->napi.armed && !dpio->ethrx_intr_refcnt) {
 		qbman_swp_interrupt_set_inhibit(dpio->sw_portal, 1);
 		dpaa2_napi_drain_portal(dpio);
 	}
@@ -3740,18 +3982,19 @@ dpaa2_dev_rx_queue_intr_enable(struct rte_eth_dev *dev, uint16_t queue_id)
 	/* CDAN is one-shot and the sole arming point, re-armed every sleep.
 	 * Publish armed/refcnt only on a successful initial enable.
 	 */
-	ret = qbman_swp_CDAN_enable(dpio->sw_portal, dpaa2_q->napi_dpcon->qbman_ch_id);
+	ret = qbman_swp_CDAN_enable(dpio->sw_portal, dpaa2_q->napi.dpcon->qbman_ch_id);
 	if (ret) {
 		DPAA2_PMD_DEBUG("napi: CDAN arm rxq %d: %d", queue_id, ret);
 		/* initial arm: nothing published; re-arm: state kept. Don't sleep. */
 		return -EAGAIN;
 	}
 
-	if (!dpaa2_q->napi_armed) {
-		dpaa2_q->napi_armed = 1;
+	if (!dpaa2_q->napi.armed) {
+		dpaa2_q->napi.armed = true;
 		/* unmask the portal DQRI once, on the 0 -> 1 armed-queue edge */
-		if (dpio->ethrx_intr_refcnt++ == 0)
+		if (!dpio->ethrx_intr_refcnt)
 			qbman_swp_interrupt_set_inhibit(dpio->sw_portal, 0);
+		dpio->ethrx_intr_refcnt++;
 	}
 
 	return 0;
@@ -3765,41 +4008,8 @@ static int
 dpaa2_dev_rx_queue_intr_disable(struct rte_eth_dev *dev, uint16_t queue_id)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	struct dpaa2_queue *dpaa2_q = priv->rx_vq[queue_id];
-	struct dpaa2_dpio_dev *dpio;
-	uint64_t ev;
-	ssize_t nb;
 
-	dpio = rte_atomic_load_explicit(&dpaa2_q->napi_sub_dpio, rte_memory_order_acquire);
-	if (dpio && dpaa2_q->napi_armed) {
-		dpaa2_q->napi_armed = 0;
-		/* Silence this queue's CDAN on the portal the worker owns. Runs on
-		 * the polling lcore, so this is the only safe place to drive the
-		 * single-owner software portal. It also returns the channel to the
-		 * pool clean (CDAN disabled) and lets a sibling queue keep its own
-		 * interrupt (per-queue, unlike the portal-wide DQRI mask below).
-		 */
-		qbman_swp_CDAN_disable(dpio->sw_portal,
-				dpaa2_q->napi_dpcon->qbman_ch_id);
-		if (dpio->ethrx_intr_refcnt > 0 &&
-		    --dpio->ethrx_intr_refcnt == 0) {
-			/* last queue on the shared portal: drain + clear so the next
-			 * arm sees a clean portal (once per wake), then mask.
-			 */
-			dpaa2_napi_drain_portal(dpio);
-			qbman_swp_interrupt_set_inhibit(dpio->sw_portal, 1);
-			/* drain the VFIO eventfd: it is EPOLLET and the EAL leaves
-			 * RTE_INTR_HANDLE_EXT undrained, so a stale count suppresses the
-			 * next wake edge. Same as dpaa/mlx4/mlx5 do on disarm.
-			 */
-			nb = read(rte_intr_fd_get(dpio->intr_handle), &ev, sizeof(ev));
-			if (nb != (ssize_t)sizeof(ev) && errno != EAGAIN)
-				DPAA2_PMD_DEBUG("napi: eventfd drain rxq %d (%zd)",
-						queue_id, nb);
-		}
-	}
-
-	return 0;
+	return dpaa2_napi_disarm(priv->rx_vq[queue_id]);
 }
 
 static struct eth_dev_ops dpaa2_ethdev_ops = {
@@ -3987,6 +4197,7 @@ dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 
 	priv->flags = 0;
 	priv->en_loose_ordered = 1;
+	priv->rx_intr_dpio_mode = DPAA2_RX_INTR_DPIO_PER_LCORE;
 	if (priv->svr_family == SVR_LX2160A)
 		priv->flags |= DPAA2_RX_RSS_HASH_FLAG;
 	dpaax_get_devargs(s_dpaa2_devargs, eth_dev, &priv->flags, dpaa2_logtype_pmd);
@@ -4052,6 +4263,13 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	/* For secondary processes, the primary has done all the work */
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		if (priv->rx_intr_dpio_mode == DPAA2_RX_INTR_DPIO_PER_QUEUE &&
+			eth_dev->data->dev_conf.intr_conf.rxq) {
+			DPAA2_PMD_ERR("Rx interrupts with a dedicated DPIO require the primary process");
+			rte_free(dpni_dev);
+			eth_dev->process_private = NULL;
+			return -ENOTSUP;
+		}
 		/* In case of secondary, everything is done here.
 		 */
 		return 0;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index efc5e7c967..22dc257302 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -27,6 +27,56 @@
 #define DPAA2_RX_MBUF_MIN_HEADROOM \
 	(sizeof(struct dpaa2_annot_hdr) + DPAA2_FD_PTA_SIZE)
 
+static inline void
+dpaa2_napi_lcore_set(struct dpaa2_queue_napi *napi, uint32_t lcore)
+{
+	napi->lcore = lcore;
+	napi->stash_bound = false;
+	napi->intr_bound = false;
+	napi->stash_retry_tsc = 0;
+	napi->intr_retry_tsc = 0;
+}
+
+static inline void
+dpaa2_napi_pending_set(struct dpaa2_queue_napi *napi, uint32_t lcore)
+{
+	rte_bitset_set(napi->pending_lcores, lcore);
+	napi->pending = true;
+}
+
+static inline void
+dpaa2_napi_pending_clear(struct dpaa2_queue_napi *napi, uint32_t lcore)
+{
+	/* Refresh pending after all drained lcores have been cleared. */
+	rte_bitset_clear(napi->pending_lcores, lcore);
+}
+
+static inline void
+dpaa2_napi_pending_update(struct dpaa2_queue_napi *napi)
+{
+	napi->pending = rte_bitset_find_first_set(napi->pending_lcores,
+		RTE_MAX_LCORE) >= 0;
+}
+
+static inline void
+dpaa2_napi_pending_reset(struct dpaa2_queue_napi *napi)
+{
+	rte_bitset_init(napi->pending_lcores, RTE_MAX_LCORE);
+	napi->pending = false;
+}
+
+static inline struct dpaa2_dpio_dev *
+dpaa2_napi_sub_dpio_get(struct dpaa2_queue_napi *napi)
+{
+	return rte_atomic_load_explicit(&napi->sub_dpio, rte_memory_order_acquire);
+}
+
+static inline void
+dpaa2_napi_sub_dpio_set(struct dpaa2_queue_napi *napi, struct dpaa2_dpio_dev *dpio)
+{
+	rte_atomic_store_explicit(&napi->sub_dpio, dpio, rte_memory_order_release);
+}
+
 #define DPAA2_MIN_RX_BUF_SIZE 512
 #define DPAA2_MAX_RX_PKT_LEN  10240 /*WRIOP support*/
 #define NET_DPAA2_PMD_DRIVER_NAME net_dpaa2
@@ -416,6 +466,11 @@ struct dpaa2_rx_cg_desc {
 	bool cg_dirty;
 };
 
+enum dpaa2_rx_intr_dpio_mode {
+	DPAA2_RX_INTR_DPIO_PER_LCORE = 0,
+	DPAA2_RX_INTR_DPIO_PER_QUEUE = 1
+};
+
 struct dpaa2_dev_priv {
 	void *hw;
 	int32_t hw_id;
@@ -483,6 +538,7 @@ struct dpaa2_dev_priv {
 	/* Rx-interrupt mode latched at the first dev_configure */
 	uint8_t intr_mode;
 	uint8_t intr_mode_set;
+	enum dpaa2_rx_intr_dpio_mode rx_intr_dpio_mode;
 	/* Stores correction offset for one step timestamping */
 	uint16_t ptp_correction_offset;
 	/* for mac counters */
@@ -638,6 +694,12 @@ struct qbman_result *
 dpaa2_dev_rx_wait_active_dq(struct queue_storage_info_t *q_storage,
 	struct qbman_result *dq, struct dpaa2_dpio_dev *dpio, bool clear_active);
 
+int
+dpaa2_dev_rx_queue_bind(struct dpaa2_queue *rxq);
+
+int
+dpaa2_dev_rx_queue_drain(struct dpaa2_queue *rxq);
+
 uint16_t
 dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts);
 uint16_t
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index cc30b125ff..991f098f04 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -7,6 +7,7 @@
 
 #include <time.h>
 #include <net/if.h>
+#include <sys/types.h>
 
 #include <eal_export.h>
 #include <rte_mbuf.h>
@@ -43,6 +44,46 @@ typedef void (*dpaa2_dev_rx_cb)(struct dpaa2_queue *rxq,
 	const struct qbman_fd *fd, struct qbman_fd *out_fd, struct rte_mbuf **mbuf);
 typedef void (*dpaa2_dev_dq_prefetch)(const struct qbman_result *dq);
 
+static __rte_always_inline bool
+dpaa2_dev_rx_dedicated_ready(struct dpaa2_queue *rxq)
+{
+	if (unlikely(rte_eal_process_type() != RTE_PROC_PRIMARY)) {
+		DPAA2_PMD_ERR("rxq flow %u: dedicated DPIO requires the primary process",
+			rxq->flow_id);
+		return false;
+	}
+	if (unlikely((rxq->napi.lcore != rte_lcore_id() || !rxq->napi.stash_bound) &&
+		dpaa2_dev_rx_queue_bind(rxq)))
+		return false;
+	return true;
+}
+
+static __rte_always_inline struct dpaa2_dpio_dev *
+dpaa2_dev_rxtx_dpio(struct dpaa2_queue *rxq, bool ethrx)
+{
+	if (rxq && rxq->napi.dpio) {
+		if (unlikely(!dpaa2_dev_rx_dedicated_ready(rxq)))
+			return NULL;
+		return rxq->napi.dpio;
+	}
+	if (ethrx) {
+		if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
+			if (dpaa2_affine_qbman_ethrx_swp()) {
+				DPAA2_PMD_ERR("Failure in affining ethrx portal");
+				return NULL;
+			}
+		}
+		return DPAA2_PER_LCORE_ETHRX_DPIO;
+	}
+	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
+		if (dpaa2_affine_qbman_swp()) {
+			DPAA2_PMD_ERR("Failure in affining portal");
+			return NULL;
+		}
+	}
+	return DPAA2_PER_LCORE_DPIO;
+}
+
 static void enable_tx_tstamp(struct qbman_fd *fd) __rte_unused;
 
 static inline rte_mbuf_timestamp_t *
@@ -739,17 +780,25 @@ dpaa2_dev_rx_needs_slow_cb(const struct dpaa2_dev_priv *priv)
 	return !!(priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG);
 }
 
+static __rte_always_inline bool
+dpaa2_dev_rx_check_active_dq(struct qbman_result *dq,
+	struct dpaa2_dpio_dev *dpio, bool clear_active)
+{
+	if (!dq || !qbman_check_command_complete(dq))
+		return false;
+	if (clear_active && dq == get_swp_active_dqs(dpio))
+		clear_swp_active_dqs(dpio);
+	return true;
+}
+
 static __rte_always_inline void
 dpaa2_dev_rx_wait_active_dq_fast(struct qbman_result *dq,
 	struct dpaa2_dpio_dev *dpio, bool clear_active)
 {
 	if (!dq)
 		return;
-
-	while (!qbman_check_command_complete(dq))
+	while (!dpaa2_dev_rx_check_active_dq(dq, dpio, clear_active))
 		rte_pause();
-	if (clear_active && dq == get_swp_active_dqs(dpio))
-		clear_swp_active_dqs(dpio);
 }
 
 struct qbman_result *
@@ -1096,43 +1145,23 @@ dpaa2_dev_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
 	struct qbman_result *dq_storage;
 	uint32_t id;
 	uint16_t num_rx = 0, next_pull = nb_pkts, num_pulled;
-	int ret;
 	uint8_t max_pull_size, pull_size, pending, status;
+	struct dpaa2_dpio_dev *dpio;
 	struct qbman_swp *swp;
 	const struct qbman_fd *fd;
 	struct qbman_pull_desc pulldesc;
-	bool by_channel = !!dpaa2_q->napi_dpcon;
+	bool by_channel = !!dpaa2_q->napi.dpcon;
 
 	if (unlikely(!nb_pkts))
 		return 0;
 
-	if (by_channel) {
-		/* rx-interrupt path: synchronous volatile dequeue on the queue's DPCON channel
-		 * (no prefetch pipeline, so nothing is left in flight across an interrupt
-		 * sleep, and a channel VDQ -- unlike an FQ VDQ -- completes on a scheduled FQ).
-		 */
-		if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
-			ret = dpaa2_affine_qbman_ethrx_swp();
-			if (ret) {
-				DPAA2_PMD_ERR("Failure in affining portal");
-				return 0;
-			}
-		}
-		swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-		max_pull_size = DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size;
-	} else {
-		if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-			ret = dpaa2_affine_qbman_swp();
-			if (ret) {
-				DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
-					rte_gettid());
-				return 0;
-			}
-		}
-		swp = DPAA2_PER_LCORE_PORTAL;
-		max_pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
-	}
-	id = by_channel ? dpaa2_q->napi_dpcon->qbman_ch_id : dpaa2_q->fqid;
+	dpio = dpaa2_dev_rxtx_dpio(dpaa2_q, false);
+	if (unlikely(!dpio))
+		return 0;
+	swp = dpio->sw_portal;
+	max_pull_size = dpio->max_pull_size;
+
+	id = by_channel ? dpaa2_q->napi.dpcon->qbman_ch_id : dpaa2_q->fqid;
 
 	do {
 		dq_storage = q_storage->dq_storage[0];
@@ -1237,27 +1266,124 @@ dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *err_rxq)
 {
 	struct rte_mbuf *mbufs[DPAA2_MAX_PULL_SIZE];
 	uint16_t num_rx;
-	int ret;
+	struct dpaa2_dpio_dev *dpio;
 
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d", rte_gettid());
-			return;
-		}
+	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
+	if (unlikely(!dpio)) {
+		DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d", rte_gettid());
+		return;
 	}
 	num_rx = dpaa2_dev_rx_common(err_rxq, NULL, err_rxq->q_storage[rte_lcore_id()],
-		mbufs, DPAA2_PER_LCORE_DPIO->max_pull_size,
+		mbufs, dpio->max_pull_size,
 		dpaa2_dev_err_rx_cb, dpaa2_dev_prefetch_next_psr_dummy);
 	err_rxq->err_pkts += num_rx;
 	rte_pktmbuf_free_bulk(mbufs, num_rx);
 }
 
-/* This function assumes that caller will be keep the same value for nb_pkts
- * across calls per queue, if that is not the case, better use non-prefetch
- * version of rx call.
- * It will return the packets as requested in previous call without honoring
- * the current nb_pkts or bufs space.
+static __rte_always_inline uint16_t
+dpaa2_dev_rx_consume_storage(struct dpaa2_queue *rxq,
+	struct queue_storage_info_t *storage, struct qbman_fd *fds,
+	struct rte_mbuf **bufs, uint16_t limit, bool bounded, dpaa2_dev_rx_cb rx_cb,
+	dpaa2_dev_dq_prefetch dq_prefetch)
+{
+	struct qbman_result *dq = storage->active_dqs;
+	const struct qbman_fd *fd;
+	uint16_t num_rx = 0;
+	bool pending = true;
+
+	if (!dq || !limit)
+		return 0;
+	dpaa2_dev_rx_wait_active_dq_fast(dq, storage->active_dpio, true);
+	do {
+		while (!qbman_check_new_result(dq))
+			;
+		rte_prefetch0(dq + 2);
+		if (qbman_result_DQ_is_pull_complete(dq)) {
+			pending = false;
+			if (unlikely(!(qbman_result_DQ_flags(dq) & QBMAN_DQ_STAT_VALIDFRAME)))
+				continue;
+		}
+		fd = qbman_result_DQ_fd(dq);
+		dq_prefetch(dq);
+		rx_cb(rxq, fd, fds ? &fds[num_rx] : NULL,
+			bufs ? &bufs[num_rx] : NULL);
+		dq++;
+		num_rx++;
+		if (bounded && pending && num_rx == limit) {
+			storage->active_dqs = dq;
+			return num_rx;
+		}
+	} while (pending);
+	/* Per-lcore mode replaces these pointers after issuing the next pull. */
+	if (bounded) {
+		storage->active_dqs = NULL;
+		storage->active_dpio = NULL;
+	}
+	return num_rx;
+}
+
+static __rte_cold __rte_noinline uint16_t
+dpaa2_dev_rx_consume_pending(struct dpaa2_queue *rxq, struct qbman_fd *fds,
+	struct rte_mbuf **bufs, uint16_t nb_pkts, dpaa2_dev_rx_cb rx_cb,
+	dpaa2_dev_dq_prefetch dq_prefetch)
+{
+	struct queue_storage_info_t *storage;
+	uint16_t num_rx = 0;
+	ssize_t lcore;
+
+	RTE_BITSET_FOREACH_SET(lcore, rxq->napi.pending_lcores, RTE_MAX_LCORE) {
+		storage = rxq->q_storage[lcore];
+		if (storage && storage->active_dqs)
+			num_rx += dpaa2_dev_rx_consume_storage(rxq, storage,
+				fds ? &fds[num_rx] : NULL, bufs ? &bufs[num_rx] : NULL,
+				nb_pkts - num_rx, true, rx_cb, dq_prefetch);
+		if (!storage || !storage->active_dqs)
+			dpaa2_napi_pending_clear(&rxq->napi, lcore);
+		if (num_rx == nb_pkts)
+			break;
+	}
+	dpaa2_napi_pending_update(&rxq->napi);
+	return num_rx;
+}
+
+int
+dpaa2_dev_rx_queue_drain(struct dpaa2_queue *rxq)
+{
+	uint32_t lcore;
+	struct queue_storage_info_t *storage;
+	struct qbman_result *dq;
+	bool complete;
+
+	for (lcore = 0; lcore < RTE_MAX_LCORE; lcore++) {
+		storage = rxq->q_storage[lcore];
+		if (!storage || !storage->active_dqs)
+			continue;
+		dq = storage->active_dqs;
+		if (!dpaa2_dev_rx_check_active_dq(dq, storage->active_dpio, true))
+			return -EAGAIN;
+		do {
+			if (!qbman_check_new_result(dq)) {
+				storage->active_dqs = dq;
+				return -EAGAIN;
+			}
+			complete = qbman_result_DQ_is_pull_complete(dq);
+			if (!complete || (qbman_result_DQ_flags(dq) & QBMAN_DQ_STAT_VALIDFRAME)) {
+				rte_pktmbuf_free(dpaa2_dev_fd_to_mbuf(rxq->eth_data->dev_private,
+					qbman_result_DQ_fd(dq)));
+			}
+			dq++;
+		} while (!complete);
+		storage->active_dqs = NULL;
+		storage->active_dpio = NULL;
+	}
+	dpaa2_napi_pending_reset(&rxq->napi);
+	dpaa2_napi_lcore_set(&rxq->napi, LCORE_ID_ANY);
+	return 0;
+}
+
+/* The per-lcore prefetch path assumes the same nb_pkts across calls per queue.
+ * It returns the packets requested in the previous call without honoring the
+ * current nb_pkts or bufs space.
  */
 static __rte_always_inline uint16_t
 dpaa2_dev_prefetch_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
@@ -1266,39 +1392,51 @@ dpaa2_dev_prefetch_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
 {
 	/* Function receive frames for a given device and VQ*/
 	struct qbman_result *dq_storage, *dq_storage1 = NULL;
-	int ret;
 	uint16_t num_rx = 0;
-	uint8_t pull_size, pending, status;
+	uint8_t pull_size;
 	uint32_t id;
 	struct qbman_swp *swp;
-	const struct qbman_fd *fd;
+	struct dpaa2_dpio_dev *dpio;
 	struct qbman_pull_desc pulldesc;
 	struct queue_storage_info_t *q_storage;
-	bool by_channel = !!dpaa2_q->napi_dpcon;
+	bool by_channel = !!dpaa2_q->napi.dpcon;
+	bool dedicated = by_channel && !!dpaa2_q->napi.dpio;
 
 	if (unlikely(!nb_pkts))
 		return 0;
 
-	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
-	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
-		ret = dpaa2_affine_qbman_ethrx_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failure in affining portal");
-			return 0;
-		}
+	dpio = dpaa2_dev_rxtx_dpio(dedicated ? dpaa2_q : NULL, true);
+	if (unlikely(!dpio))
+		return 0;
+
+	if (unlikely(dedicated && dpaa2_q->napi.pending)) {
+		num_rx = dpaa2_dev_rx_consume_pending(dpaa2_q, fds, bufs, nb_pkts,
+			rx_cb, dq_prefetch);
+		if (num_rx == nb_pkts)
+			return num_rx;
 	}
 
-	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
-	id = by_channel ? dpaa2_q->napi_dpcon->qbman_ch_id : dpaa2_q->fqid;
-	pull_size = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
+	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
+	swp = dpio->sw_portal;
+	id = by_channel ? dpaa2_q->napi.dpcon->qbman_ch_id : dpaa2_q->fqid;
+	pull_size = RTE_MIN(nb_pkts, dpio->max_pull_size);
 	if (unlikely(!q_storage->active_dqs)) {
-		dpaa2_dev_rx_active_dq_storage(q_storage, DPAA2_PER_LCORE_ETHRX_DPIO,
-			id, pull_size, by_channel, qbman_pull_type_active);
+		dpaa2_dev_rx_active_dq_storage(q_storage, dpio,
+			id, dedicated ? RTE_MIN(nb_pkts - num_rx, pull_size) : pull_size,
+			by_channel, qbman_pull_type_active);
 	}
 
 	dq_storage = q_storage->active_dqs;
-	rte_prefetch0((void *)(size_t)(dq_storage));
-	rte_prefetch0((void *)(size_t)(dq_storage + 1));
+	if (dedicated) {
+		num_rx += dpaa2_dev_rx_consume_storage(dpaa2_q, q_storage,
+			fds ? &fds[num_rx] : NULL, bufs ? &bufs[num_rx] : NULL,
+			nb_pkts - num_rx, true, rx_cb, dq_prefetch);
+		if (q_storage->active_dqs)
+			return num_rx;
+	} else {
+		rte_prefetch0((void *)(size_t)(dq_storage));
+		rte_prefetch0((void *)(size_t)(dq_storage + 1));
+	}
 
 	/* Prepare next pull descriptor. This will give space for the
 	 * prefetching done on DQRR entries
@@ -1309,54 +1447,26 @@ dpaa2_dev_prefetch_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
 		q_storage->iova_dq_storage[q_storage->toggle],
 		by_channel, qbman_pull_type_active);
 
-	/* Check if the previous issued command is completed.
-	 * Also seems like the SWP is shared between the Ethernet Driver
-	 * and the SEC driver.
-	 */
-	dpaa2_dev_rx_wait_active_dq_fast(dq_storage, q_storage->active_dpio, true);
-
-	pending = 1;
-
-	do {
-		/* Loop until the dq_storage is updated with
-		 * new token by QBMAN
-		 */
-		while (!qbman_check_new_result(dq_storage))
-			;
-		rte_prefetch0((void *)((size_t)(dq_storage + 2)));
-		/* Check whether Last Pull command is Expired and
-		 * setting Condition for Loop termination
-		 */
-		if (qbman_result_DQ_is_pull_complete(dq_storage)) {
-			pending = 0;
-			/* Check for valid frame. */
-			status = qbman_result_DQ_flags(dq_storage);
-			if (unlikely(!(status & QBMAN_DQ_STAT_VALIDFRAME)))
-				continue;
-		}
-
-		fd = qbman_result_DQ_fd(dq_storage);
-		dq_prefetch(dq_storage);
-		rx_cb(dpaa2_q, fd, fds ? &fds[num_rx] : NULL,
-			bufs ? &bufs[num_rx] : NULL);
-
-		dq_storage++;
-		num_rx++;
-	} while (pending);
+	if (!dedicated) {
+		num_rx += dpaa2_dev_rx_consume_storage(dpaa2_q, q_storage,
+			fds, bufs, nb_pkts, false, rx_cb, dq_prefetch);
+	}
 
-	dpaa2_dev_rx_wait_active_dq_fast(get_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO),
-		DPAA2_PER_LCORE_ETHRX_DPIO, true);
+	dpaa2_dev_rx_wait_active_dq_fast(get_swp_active_dqs(dpio), dpio, true);
 	/* issue a volatile dequeue command for next pull */
 	while (1) {
 		if (qbman_swp_pull(swp, &pulldesc)) {
-			DPAA2_PMD_DP_DEBUG("QBMAN is busy (2)");
+			if (dedicated)
+				rte_pause();
+			else
+				DPAA2_PMD_DP_DEBUG("QBMAN is busy (2)");
 			continue;
 		}
 		break;
 	}
 	q_storage->active_dqs = dq_storage1;
-	q_storage->active_dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
-	set_swp_active_dqs(DPAA2_PER_LCORE_ETHRX_DPIO, dq_storage1);
+	q_storage->active_dpio = dpio;
+	set_swp_active_dqs(dpio, dq_storage1);
 
 	return num_rx;
 }
@@ -2332,6 +2442,7 @@ dpaa2_dev_loopback_rx(void *queue,
 	struct dpaa2_queue *dpaa2_q = queue;
 	int ret;
 	uint16_t num_rx, num_tx = 0;
+	struct dpaa2_dpio_dev *dpio;
 	struct qbman_swp *swp;
 	struct qbman_fd tx_fd[DPAA2_MAX_PULL_SIZE];
 	struct qbman_eq_desc eqdesc;
@@ -2346,14 +2457,12 @@ dpaa2_dev_loopback_rx(void *queue,
 	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
 	qbman_eq_desc_set_response(&eqdesc, 0, 0);
 	qbman_eq_desc_set_fq(&eqdesc, tx_q->fqid);
-	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
-		ret = dpaa2_affine_qbman_ethrx_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failure in affining portal");
-			return 0;
-		}
-	}
-	swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
+	dpio = dpaa2_dev_rxtx_dpio(dpaa2_q, true);
+	if (unlikely(!dpio))
+		return 0;
+	swp = dpio->sw_portal;
+	if (dpaa2_q->napi.dpio)
+		nb_pkts = RTE_MIN(nb_pkts, DPAA2_MAX_PULL_SIZE);
 	num_rx = dpaa2_dev_prefetch_rx_common(dpaa2_q, tx_fd, NULL, nb_pkts,
 		dpaa2_dev_rx_fd_cb, dpaa2_dev_prefetch_next_psr_dummy);
 	while (num_tx < num_rx) {
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F90606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AXOSIeTJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0C51D42E92;
	Thu, 10 Dec 2026 13:30:21 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 94D1A42D2B
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 6824C600048C;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7x9QFuRecAM; Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id A5AB46000496;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com A5AB46000496
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905801;
 bh=ymKtwsZyREC6YldiAukzZmIDsvvFePwDTcEheppeP4M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=AXOSIeTJJ2RvG45665l6KWsshDO3UMl1yafCd91xGY3V4s9YiZDft8VYNSabzvxmi
 3kDgZtloyockf6/e+2mu64hzBo2h3wxN87wWPAUMnhF0Rt02VxqrIRNJfPA6aaf7jG
 LTZLcNJw7sfDLw+tqInJ1fFX6e8oEyaLp7APLr8HsmiZZQsupymPGhUjsiJdmyIH4a
 RICKE9uXldV2Z6vYAAZCCyiruKppq9WqnFRmYdhLqV/9bm0dvVL5Q88UcmU4OoqvB9
 Zct7QOawTaHNWcz7fVXWba1wN6/FRbHNgBCHklj0vtv2/m7rG/lv8ulArsd/RFSh3V
 tLm9nlqjtkdEw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 2718C1800224;
 Thu, 10 Dec 2026 20:30:00 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 35/60] drivers: dedicate DPIO portals to DPAA2 event ports
Date: Thu, 10 Dec 2026 17:59:16 +0530
Message-ID: <20261210122942.1609436-36-prashant.gupta_3@nxp.com>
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

Replace per-lcore event portals with dedicated DPIOs per event port
and process. Separate logical port configurations from process-owned
runtimes in a dynamically grown shared slot table.

Reserve primary DPIOs during port setup and allocate secondary DPIOs
on first use. Keep channel mappings local to each runtime and enable
push on its first dequeue.

Track atomic contexts through impl_opaque and release them on the
originating event DPIO. Release Tx adapter contexts only for accepted
events, retaining the existing Ethernet and crypto transmit paths.

Stop quiesces the device and disables local push without draining
events or invoking flush callbacks. Applications must serialize port
access and drain every process before releasing event resources.
Retain DPIOs containing undrained DQRR frames instead of discarding
those frames.

Add regression coverage for DPIO ownership and reuse, unconfigured
port release, failed unlink push state and stop/restart preservation.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |   81 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |   15 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h      |   13 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |    9 +-
 .../fslmc/qbman/include/fsl_qbman_portal.h    |    1 +
 drivers/bus/fslmc/qbman/qbman_portal.c        |    3 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |    1 +
 drivers/event/dpaa2/dpaa2_eventdev.c          | 1239 ++++++++++++-----
 drivers/event/dpaa2/dpaa2_eventdev.h          |   26 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c |  551 +++++++-
 drivers/net/dpaa2/dpaa2_rxtx.c                |    1 +
 11 files changed, 1505 insertions(+), 435 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index ec483c8742..a2a10e9602 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -99,6 +99,80 @@ but this does not confirm that the hardware destination was reset.
 For crypto queue pairs, an MC detach error is returned and software attachment
 state is retained.
 
+Event ports and software portals
+--------------------------------
+
+Each process uses its own dedicated DPIO for an event port.
+Primary port setup reserves a DPIO; other processes reserve a local DPIO
+on their first datapath call. Repeated access reuses the same reservation.
+Event operations do not use the calling thread's per-lcore portal.
+The existing FSLMC process partitioning and Ethernet/crypto Tx portal
+requirements are unchanged; leave sufficient DPIOs for those datapaths.
+Concurrent processes must select non-overlapping DPIO pools.
+
+Logical port configurations and process runtimes use a dynamically grown
+shared slot table. Its total capacity across all processes is
+``RTE_EVENT_MAX_PORTS_PER_DEV``; exhaustion reports ``ENOSPC``.
+Slots are distinguished by process ownership and logical port ID.
+A fresh secondary probe rejects leftover same-PID DPIO runtimes rather
+than reusing their process-local handles.
+Secondary close releases only that process's event DPIOs and mappings.
+Detach secondary users before destroying or reconfiguring shared ports
+and queues.
+
+New local portals enable push on their first dequeue.
+Start keeps the caller's portals disabled until used.
+An unused primary portal therefore cannot take events intended for a
+secondary worker. Enqueue can target any configured event queue, including
+queues not linked to the sending port.
+Each process reconciles its local dequeue channels with the logical links.
+Serialize link, unlink and port configuration across the device, and
+serialize link changes with datapath access to the affected port.
+
+Within each process, applications must serialize each event port's
+datapath calls. Different processes use independent portal runtimes.
+Atomic contexts remain local to their portal and do not extend across
+the next dequeue.
+Forward or release an event through the port and process that dequeued it.
+Atomic context release uses ``impl_opaque`` and does not access the payload.
+NEW events ignore stale context tokens.
+Software atomic queues retain existing ORP metadata for subsequent native Tx.
+
+The maximum port count includes available local DPIOs and DPIOs already
+owned by this event device, capped by the lcore count and shared slot capacity.
+It is a snapshot, not a reservation.
+The secondary selftest requires a configured, started primary device,
+quiesced workers and local DPIOs available.
+Run the full primary selftest on an unbound instance that has never had
+a secondary attachment.
+If a test fails before its events are reclaimed, remaining cases and
+automatic resource destruction are skipped to keep queued payloads valid.
+Quiesce workers and drain the instance before manual cleanup.
+
+Portal lifetime
+---------------
+
+Stop all producers, including Ethernet and crypto ingress, and quiesce
+workers before stopping the event device.
+Keep producers stopped until event device start succeeds.
+Delete adapter queue bindings before releasing their queues or closing
+the event device.
+
+Event device stop disables the calling process's local portal push.
+Pending events may remain across stop/start.
+
+Applications must drain events and release held contexts in every process
+before deleting bindings, releasing a port, reconfiguring ports or queues,
+or closing the event device. Include unlinked event queues: link them to
+a consumer and dequeue their events before releasing their resources.
+Keep payload pools valid until all queued events have been reclaimed.
+
+Port cleanup removes local channel mappings and returns the DPIO.
+If an undrained local DQRR frame is encountered, cleanup reports ``EBUSY``
+and retains the DPIO rather than discarding the frame.
+Drain event queue channels before cleanup; do not rely on a failed release
+to preserve the core's public port configuration.
+
 Event sequence metadata
 ----------------------
 
@@ -143,7 +217,8 @@ Platform Requirement
 DPAA2 drivers for DPDK can only work on NXP SoCs as listed in the
 ``Supported DPAA2 SoCs``.
 
-Port-core binding
-~~~~~~~~~~~~~~~~~
+Port resources
+~~~~~~~~~~~~~~
 
-DPAA2 EVENTDEV can support only one eventport per core.
+Event ports use dedicated DPIOs rather than a fixed port-core binding.
+The reported port count is capped by the lcore count and local DPIO availability.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 4072f6e541..23154076e1 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -65,6 +65,19 @@ static uint32_t io_space_count;
 /* Variable to hold the portal_key, once created.*/
 static pthread_key_t dpaa2_portal_key;
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_get_available_count)
+uint32_t
+dpaa2_dpio_get_available_count(void)
+{
+	struct dpaa2_dpio_dev *dpio;
+	uint32_t count = 0;
+
+	TAILQ_FOREACH(dpio, &dpio_dev_list, next)
+		if (!rte_atomic_load_explicit(&dpio->ref_count, rte_memory_order_relaxed))
+			count++;
+	return count;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_get_ring_sizes)
 int
 dpaa2_dpio_get_ring_sizes(const struct dpaa2_dpio_dev *dpio,
@@ -475,7 +488,7 @@ rte_dpaa2_alloc_dpio_device(void)
 	}
 
 #ifdef RTE_EVENT_DPAA2
-	if (dpaa2_dpio_intr_init(dpio_dev, 1, 0, false)) {
+	if (dpaa2_dpio_intr_init(dpio_dev, 1, 0, true)) {
 		DPAA2_BUS_ERR("Interrupt registration failed for dpio");
 		goto release;
 	}
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 91a5e31ef4..e1ac5a14b0 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -35,6 +35,19 @@ RTE_DECLARE_PER_LCORE(struct dpaa2_io_portal_t, _dpaa2_io);
 #define DPAA2_PER_LCORE_DQRR_MBUF(i) \
 	RTE_PER_LCORE(_dpaa2_io).dpio_dev->dpaa2_held_bufs.mbuf[i]
 
+/**
+ * Count unallocated DPIOs created in this process.
+ *
+ * Call with DPIO creation and removal quiesced. This is a snapshot, not
+ * a reservation; concurrent portal allocation can change availability.
+ *
+ * @return
+ *   Number of created DPIOs with no owner.
+ */
+__rte_internal
+uint32_t
+dpaa2_dpio_get_available_count(void);
+
 /**
  * Query hardware ring depths without acquiring or binding a DPIO.
  *
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 19a3296352..48113731ec 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -152,9 +152,12 @@ dpaa2_dq_atomic_save(const struct qbman_result *dq, struct rte_mbuf *mbuf,
 	struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
 	uint8_t index = qbman_get_dqrr_idx(dq);
 
-	dpaa2_seq(mbuf)->seqn = QBMAN_ENQUEUE_FLAG_DCA | index;
-	dpaa2_seq(mbuf)->seq_dpio_dq = dpio;
-	dpaa2_seq(mbuf)->generation = ++held->generation[index];
+	held->generation[index]++;
+	if (mbuf) {
+		dpaa2_seq(mbuf)->seqn = QBMAN_ENQUEUE_FLAG_DCA | index;
+		dpaa2_seq(mbuf)->seq_dpio_dq = dpio;
+		dpaa2_seq(mbuf)->generation = held->generation[index];
+	}
 	held->mbuf[index] = mbuf;
 	held->dqrr_held |= UINT64_C(1) << index;
 	held->dqrr_size++;
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
index e0170bf792..156583eaff 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
@@ -280,6 +280,7 @@ int qbman_swp_dequeue_get_timeout(struct qbman_swp *s, unsigned int *timeout);
  * @enabled: returned boolean to show whether the push dequeue is enabled for
  * the given channel.
  */
+__rte_internal
 void qbman_swp_push_get(struct qbman_swp *s, uint8_t channel_idx, int *enabled);
 
 /**
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.c b/drivers/bus/fslmc/qbman/qbman_portal.c
index 652cdc60d7..e06e411c2e 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.c
+++ b/drivers/bus/fslmc/qbman/qbman_portal.c
@@ -1800,12 +1800,13 @@ int qbman_swp_enqueue_multiple_desc(struct qbman_swp *s,
 /* Static (push) dequeue */
 /*************************/
 
+RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_push_get)
 void qbman_swp_push_get(struct qbman_swp *s, uint8_t channel_idx, int *enabled)
 {
 	uint16_t src = (s->sdq >> QB_SDQCR_SRC_SHIFT) & QB_SDQCR_SRC_MASK;
 
 	QBMAN_BUG_ON(channel_idx > 15);
-	*enabled = src | (1 << channel_idx);
+	*enabled = !!(src & (1U << channel_idx));
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_push_set)
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index 56dc02d589..194468e22a 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4195,6 +4195,7 @@ dpaa2_sec_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 
 	crypto_op = dpaa2_sec_fd_to_mbuf(fd, qp);
 	dpaa2_dq_atomic_save(dq, crypto_op->sym->m_src, dpio_dev);
+	ev->impl_opaque = qbman_get_dqrr_idx(dq) + 1;
 	ev->event_ptr = crypto_op;
 }
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 6359b02ad1..f106fbd5c8 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -6,16 +6,20 @@
 #include <stdio.h>
 #include <stdbool.h>
 #include <errno.h>
+#include <limits.h>
 #include <stdint.h>
 #include <string.h>
 #include <sys/epoll.h>
+#include <unistd.h>
 
 #include <rte_atomic.h>
+#include <rte_bitops.h>
 #include <rte_byteorder.h>
 #include <rte_common.h>
 #include <rte_debug.h>
 #include <dev_driver.h>
 #include <rte_eal.h>
+#include <rte_errno.h>
 #include <bus_fslmc_driver.h>
 #include <rte_lcore.h>
 #include <rte_log.h>
@@ -54,6 +58,398 @@
 /* Retain failed-probe resources independently of the vdev lifetime. */
 static struct dpaa2_eventdev *dpaa2_pending_cleanup;
 
+static __rte_always_inline bool
+dpaa2_eventdev_port_owned(const struct dpaa2_event_port *ev_port,
+	enum rte_proc_type_t type, pid_t pid)
+{
+	/* There is only one primary in this shared EAL configuration. */
+	return ev_port->owner_type == type &&
+		(type == RTE_PROC_PRIMARY || ev_port->owner_pid == pid);
+}
+
+/* The caller holds ports_lock while growing or publishing the slot table. */
+static struct dpaa2_event_port *
+dpaa2_eventdev_port_alloc(struct rte_eventdev_data *data,
+	uint8_t port_id, bool config, bool reserve)
+{
+	struct dpaa2_eventdev *priv = data->dev_private;
+	struct dpaa2_event_port **ev_ports, *ev_port;
+	uint16_t slot, capacity;
+
+	for (slot = 0; slot < priv->ports_capacity; slot++)
+		if (!priv->ev_ports[slot])
+			break;
+	if (slot == priv->ports_capacity) {
+		if (priv->ports_capacity == RTE_EVENT_MAX_PORTS_PER_DEV) {
+			DPAA2_EVENTDEV_ERR("No event runtime slots available for port%u", port_id);
+			rte_errno = ENOSPC;
+			return NULL;
+		}
+		capacity = priv->ports_capacity ? priv->ports_capacity * 2U :
+			RTE_MAX(priv->nb_event_ports, 1U);
+		capacity = RTE_MIN(capacity, (uint16_t)RTE_EVENT_MAX_PORTS_PER_DEV);
+		ev_ports = rte_realloc(priv->ev_ports,
+			capacity * sizeof(*ev_ports), RTE_CACHE_LINE_SIZE);
+		if (!ev_ports) {
+			DPAA2_EVENTDEV_ERR("Failed to grow event runtime table");
+			rte_errno = ENOMEM;
+			return NULL;
+		}
+		memset(&ev_ports[priv->ports_capacity], 0,
+			(capacity - priv->ports_capacity) * sizeof(*ev_ports));
+		priv->ev_ports = ev_ports;
+		priv->ports_capacity = capacity;
+	}
+	ev_port = rte_zmalloc_socket(NULL, sizeof(struct dpaa2_event_port),
+		RTE_CACHE_LINE_SIZE, rte_socket_id());
+	if (!ev_port) {
+		DPAA2_EVENTDEV_ERR("Failed to allocate event port%u", port_id);
+		rte_errno = ENOMEM;
+		return NULL;
+	}
+	ev_port->priv = priv;
+	ev_port->data = data;
+	ev_port->is_config = config;
+	ev_port->owner_pid = getpid();
+	ev_port->owner_type = rte_eal_process_type();
+	ev_port->port_id = port_id;
+	rte_spinlock_init(&ev_port->port_lock);
+	if (reserve) {
+		ev_port->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		if (!ev_port->dpio_dev) {
+			DPAA2_EVENTDEV_ERR("No local DPIO for event port%u", port_id);
+			rte_errno = ENODEV;
+			rte_free(ev_port);
+			return NULL;
+		}
+	}
+	priv->ev_ports[slot] = ev_port;
+	return ev_port;
+}
+
+static struct dpaa2_event_port *
+dpaa2_eventdev_config_locked(struct dpaa2_eventdev *priv, uint8_t port_id)
+{
+	uint32_t slot;
+	struct dpaa2_event_port *ev_port;
+
+	for (slot = 0; slot < priv->ports_capacity; slot++) {
+		ev_port = priv->ev_ports[slot];
+		if (ev_port && ev_port->is_config && ev_port->port_id == port_id)
+			return ev_port;
+	}
+	return NULL;
+}
+
+static struct dpaa2_event_port *
+dpaa2_eventdev_port_next(struct dpaa2_eventdev *priv, uint32_t *index,
+	bool local, bool configs)
+{
+	enum rte_proc_type_t type = rte_eal_process_type();
+	pid_t pid = local && type != RTE_PROC_PRIMARY ? getpid() : 0;
+	struct dpaa2_event_port *ev_port = NULL, *candidate;
+
+	rte_spinlock_lock(&priv->ports_lock);
+	while (*index < priv->ports_capacity) {
+		candidate = priv->ev_ports[(*index)++];
+		if (!candidate || (local && !dpaa2_eventdev_port_owned(candidate, type, pid)) ||
+			(configs && !candidate->is_config))
+			continue;
+		ev_port = candidate;
+		break;
+	}
+	rte_spinlock_unlock(&priv->ports_lock);
+	return ev_port;
+}
+
+static int
+dpaa2_eventdev_port_drop(struct dpaa2_event_port *ev_port)
+{
+	struct dpaa2_eventdev *priv = ev_port->priv;
+	uint32_t slot, other;
+
+	rte_spinlock_lock(&priv->ports_lock);
+	for (slot = 0; slot < priv->ports_capacity; slot++)
+		if (priv->ev_ports[slot] == ev_port)
+			break;
+	if (slot == priv->ports_capacity) {
+		rte_spinlock_unlock(&priv->ports_lock);
+		DPAA2_EVENTDEV_ERR("Event port%u is not registered", ev_port->port_id);
+		return -ESTALE;
+	}
+	if (ev_port->is_config) {
+		if (ev_port->dpio_dev) {
+			rte_spinlock_unlock(&priv->ports_lock);
+			return 0;
+		}
+		for (other = 0; other < priv->ports_capacity; other++)
+			if (priv->ev_ports[other] && priv->ev_ports[other] != ev_port &&
+				priv->ev_ports[other]->port_id == ev_port->port_id) {
+				rte_spinlock_unlock(&priv->ports_lock);
+				return 0;
+			}
+	}
+	priv->ev_ports[slot] = NULL;
+	if (ev_port->is_config && ev_port->port_id < ev_port->data->nb_ports &&
+		ev_port->data->ports[ev_port->port_id] == ev_port)
+		ev_port->data->ports[ev_port->port_id] = NULL;
+	rte_spinlock_unlock(&priv->ports_lock);
+	rte_free(ev_port);
+	return 0;
+}
+
+static struct dpaa2_event_port *
+dpaa2_eventdev_port_lookup(struct dpaa2_event_port *ev_port, bool create,
+	enum rte_proc_type_t type, pid_t pid)
+{
+	struct dpaa2_eventdev *priv = ev_port->priv;
+	struct dpaa2_event_port *runtime = NULL, *candidate;
+	uint32_t slot;
+
+	rte_spinlock_lock(&priv->ports_lock);
+	for (slot = 0; slot < priv->ports_capacity; slot++) {
+		candidate = priv->ev_ports[slot];
+		if (candidate && dpaa2_eventdev_port_owned(candidate, type, pid) &&
+			candidate->port_id == ev_port->port_id) {
+			runtime = candidate;
+			break;
+		}
+	}
+	if (!runtime && create) {
+		runtime = dpaa2_eventdev_port_alloc(ev_port->data,
+			ev_port->port_id, false, true);
+	} else if (runtime && !runtime->dpio_dev && create) {
+		runtime->dpio_dev = rte_dpaa2_alloc_dpio_device();
+		if (!runtime->dpio_dev) {
+			DPAA2_EVENTDEV_ERR("No local DPIO for event port%u", ev_port->port_id);
+			rte_errno = ENODEV;
+		}
+	}
+	if (runtime && !runtime->dpio_dev)
+		runtime = NULL;
+	rte_spinlock_unlock(&priv->ports_lock);
+	return runtime;
+}
+
+static __rte_always_inline struct dpaa2_event_port *
+dpaa2_eventdev_port_runtime(struct dpaa2_event_port *ev_port, bool create)
+{
+	enum rte_proc_type_t type = rte_eal_process_type();
+	pid_t pid = type == RTE_PROC_PRIMARY ? 0 : getpid();
+
+	if (likely(dpaa2_eventdev_port_owned(ev_port, type, pid)) &&
+		likely(ev_port->dpio_dev))
+		return ev_port;
+	return dpaa2_eventdev_port_lookup(ev_port, create, type, pid);
+}
+
+static __rte_always_inline struct dpaa2_dpio_dev *
+dpaa2_eventdev_port_dpio(struct dpaa2_event_port *ev_port)
+{
+	struct dpaa2_event_port *runtime = dpaa2_eventdev_port_runtime(ev_port, true);
+
+	return runtime ? runtime->dpio_dev : NULL;
+}
+
+static void
+dpaa2_eventdev_runtime_push_set(struct dpaa2_event_port *runtime, bool enable)
+{
+	uint8_t queue;
+
+	for (queue = 0; queue < DPAA2_EVENT_MAX_QUEUES; queue++) {
+		if (runtime->channel_mask & RTE_BIT32(queue)) {
+			qbman_swp_push_set(runtime->dpio_dev->sw_portal,
+				runtime->channel_index[queue], enable);
+		}
+	}
+	runtime->push_enabled = enable;
+}
+
+static int
+dpaa2_eventdev_runtime_link(struct dpaa2_event_port *runtime, uint8_t queue)
+{
+	struct dpaa2_dpio_dev *dpio = runtime->dpio_dev;
+	int ret;
+
+	if (runtime->priv->quiesced && runtime->push_enabled)
+		dpaa2_eventdev_runtime_push_set(runtime, false);
+	if (runtime->channel_mask & RTE_BIT32(queue))
+		return 0;
+	ret = dpio_add_static_dequeue_channel(dpio->dpio, CMD_PRI_LOW, dpio->token,
+		runtime->priv->evq_info[queue].dpcon->dpcon_id,
+		&runtime->channel_index[queue]);
+	if (ret) {
+		DPAA2_EVENTDEV_ERR("Event port%u queue%u link failed: %d",
+			runtime->port_id, queue, ret);
+		rte_errno = ret < 0 ? -ret : EIO;
+		return -rte_errno;
+	}
+	runtime->channel_mask |= RTE_BIT32(queue);
+	qbman_swp_push_set(dpio->sw_portal, runtime->channel_index[queue],
+		runtime->push_enabled && !runtime->priv->quiesced);
+	return 0;
+}
+
+static int
+dpaa2_eventdev_runtime_unlink(struct dpaa2_event_port *runtime,
+	uint8_t queue, bool restore)
+{
+	struct dpaa2_dpio_dev *dpio = runtime->dpio_dev;
+	int ret;
+
+	if (runtime->priv->quiesced && runtime->push_enabled)
+		dpaa2_eventdev_runtime_push_set(runtime, false);
+	if (!(runtime->channel_mask & RTE_BIT32(queue)))
+		return 0;
+	qbman_swp_push_set(dpio->sw_portal, runtime->channel_index[queue], false);
+	ret = dpio_remove_static_dequeue_channel(dpio->dpio, CMD_PRI_LOW, dpio->token,
+		runtime->priv->evq_info[queue].dpcon->dpcon_id);
+	if (ret) {
+		if (restore)
+			qbman_swp_push_set(dpio->sw_portal, runtime->channel_index[queue], true);
+		DPAA2_EVENTDEV_ERR("Event port%u queue%u unlink failed: %d",
+			runtime->port_id, queue, ret);
+		rte_errno = ret < 0 ? -ret : EIO;
+		return -rte_errno;
+	}
+	runtime->channel_mask &= ~RTE_BIT32(queue);
+	return 0;
+}
+
+static int
+dpaa2_eventdev_runtime_sync(struct dpaa2_event_port *runtime,
+	const struct dpaa2_event_port *ev_port)
+{
+	uint8_t queue;
+	int ret;
+
+	if (runtime->channel_mask == ev_port->linked_queues)
+		return 0;
+	if (runtime->dpio_dev->dpaa2_held_bufs.dqrr_held) {
+		dpaa2_dq_atomic_release(runtime->dpio_dev);
+		qbman_swp_dqrr_consume(runtime->dpio_dev->sw_portal, NULL);
+	}
+	for (queue = 0; queue < DPAA2_EVENT_MAX_QUEUES; queue++) {
+		if (!(ev_port->linked_queues & RTE_BIT32(queue)))
+			ret = dpaa2_eventdev_runtime_unlink(runtime, queue,
+				runtime->push_enabled && !ev_port->priv->quiesced);
+		else
+			ret = dpaa2_eventdev_runtime_link(runtime, queue);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int
+dpaa2_eventdev_runtime_cleanup(struct dpaa2_event_port *runtime)
+{
+	struct dpaa2_dpio_dev *dpio = runtime->dpio_dev;
+	const struct qbman_result *dq;
+	uint32_t consumed;
+	uint8_t queue;
+	int ret;
+
+	dpaa2_eventdev_runtime_push_set(runtime, false);
+	dpaa2_dq_atomic_release(dpio);
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	if (runtime->pending_dq) {
+		DPAA2_EVENTDEV_ERR("Drain event port%u before releasing its DPIO",
+			runtime->port_id);
+		return -EBUSY;
+	}
+	for (consumed = 0; consumed <= DPAA2_PORTAL_DEQUEUE_DEPTH; consumed++) {
+		dq = qbman_swp_dqrr_next(dpio->sw_portal);
+		if (!dq)
+			break;
+		if (qbman_result_DQ_flags(dq) & QBMAN_DQ_STAT_VALIDFRAME) {
+			/* dqrr_next advanced the cursor; do not lose the undrained result. */
+			runtime->pending_dq = dq;
+			DPAA2_EVENTDEV_ERR("Event port%u has undrained events; retaining its DPIO",
+				runtime->port_id);
+			return -EBUSY;
+		}
+		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
+	}
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	if (consumed > DPAA2_PORTAL_DEQUEUE_DEPTH) {
+		DPAA2_EVENTDEV_ERR("Event port%u DQRR did not empty; retaining its DPIO",
+			runtime->port_id);
+		return -EBUSY;
+	}
+	for (queue = 0; queue < DPAA2_EVENT_MAX_QUEUES; queue++) {
+		ret = dpaa2_eventdev_runtime_unlink(runtime, queue, false);
+		if (ret)
+			return ret;
+	}
+	rte_dpaa2_free_dpio_device(dpio);
+	runtime->dpio_dev = NULL;
+	return 0;
+}
+
+static int
+dpaa2_eventdev_process_cleanup(const struct rte_eventdev_data *data, int port_id)
+{
+	struct dpaa2_eventdev *priv = data->dev_private;
+	struct dpaa2_event_port *ev_port;
+	uint32_t slot = 0;
+	int ret;
+
+	while ((ev_port = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
+		if (port_id >= 0 && ev_port->port_id != port_id)
+			continue;
+		if (ev_port->dpio_dev) {
+			if (!rte_fslmc_get_device_count(DPAA2_IO)) {
+				DPAA2_EVENTDEV_WARN("FSLMC portals already removed; "
+					"dropping process-local event port state");
+				ev_port->dpio_dev = NULL;
+				ev_port->pending_dq = NULL;
+				ev_port->channel_mask = 0;
+				ev_port->push_enabled = false;
+			} else {
+				ret = dpaa2_eventdev_runtime_cleanup(ev_port);
+				if (ret)
+					return ret;
+			}
+		}
+		if (!ev_port->is_config) {
+			ret = dpaa2_eventdev_port_drop(ev_port);
+			if (ret)
+				return ret;
+		}
+	}
+	return 0;
+}
+
+static void
+dpaa2_eventdev_local_push_set(const struct rte_eventdev_data *data, bool enable)
+{
+	struct dpaa2_eventdev *priv = data->dev_private;
+	struct dpaa2_event_port *ev_port;
+	uint32_t slot = 0;
+
+	while ((ev_port = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
+		if (ev_port->dpio_dev)
+			dpaa2_eventdev_runtime_push_set(ev_port, enable);
+	}
+}
+
+static __rte_always_inline int
+dpaa2_eventdev_process_dq(struct dpaa2_dpio_dev *dpio,
+	const struct qbman_result *dq, struct rte_event *ev)
+{
+	struct dpaa2_event_ctx *ctx = (void *)qbman_result_DQ_fqd_ctx(dq);
+
+	if (unlikely(!ctx)) {
+		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
+		DPAA2_EVENTDEV_ERR("Null event context received");
+		return -EINVAL;
+	}
+	ev->impl_opaque = 0;
+	ctx->cb(dpio, dq, ctx, ev);
+	return 0;
+}
+
 static __rte_always_inline struct rte_mbuf *
 dpaa2_eventdev_mbuf(const struct rte_event *ev)
 {
@@ -61,26 +457,157 @@ dpaa2_eventdev_mbuf(const struct rte_event *ev)
 
 	if (ev->event_type == RTE_EVENT_TYPE_CRYPTODEV) {
 		op = ev->event_ptr;
-		return op->sym->m_src;
+		if (op->type == RTE_CRYPTO_OP_TYPE_SYMMETRIC)
+			return op->sym->m_src;
+		return NULL;
+	}
+	if (ev->event_type == RTE_EVENT_TYPE_ETHDEV)
+		return ev->mbuf;
+	return NULL;
+}
+
+static int
+dpaa2_eventdev_port_unlink(struct rte_eventdev *dev, void *port,
+	uint8_t queues[], uint16_t nb_unlinks)
+{
+	struct dpaa2_event_port *ev_port = port, *runtime;
+	int i, ret;
+
+	RTE_SET_USED(dev);
+	rte_spinlock_lock(&ev_port->port_lock);
+	runtime = dpaa2_eventdev_port_runtime(ev_port, false);
+	for (i = 0; i < nb_unlinks; i++) {
+		if (queues[i] >= DPAA2_EVENT_MAX_QUEUES) {
+			DPAA2_EVENTDEV_ERR("Invalid event queue %u", queues[i]);
+			rte_errno = EINVAL;
+			break;
+		}
+		if (!ev_port->evq_info[queues[i]])
+			continue;
+		if (runtime) {
+			ret = dpaa2_eventdev_runtime_unlink(runtime, queues[i],
+				runtime->push_enabled && !ev_port->cleanup_pending &&
+				!ev_port->priv->quiesced);
+			if (ret)
+				break;
+		}
+		ev_port->evq_info[queues[i]] = NULL;
+		ev_port->num_linked_evq--;
+		ev_port->linked_queues &= ~RTE_BIT32(queues[i]);
+	}
+	rte_spinlock_unlock(&ev_port->port_lock);
+	return i;
+}
+
+static int
+dpaa2_eventdev_port_cleanup(struct dpaa2_event_port *ev_port)
+{
+	struct dpaa2_event_port *runtime;
+	uint8_t queue;
+	int ret;
+
+	ev_port->cleanup_pending = true;
+	runtime = dpaa2_eventdev_port_runtime(ev_port, false);
+	if (runtime)
+		dpaa2_eventdev_runtime_push_set(runtime, false);
+	for (queue = 0; queue < DPAA2_EVENT_MAX_QUEUES; queue++) {
+		if (!ev_port->evq_info[queue])
+			continue;
+		if (ev_port->port_id < ev_port->data->nb_ports &&
+			queue < ev_port->data->nb_queues &&
+			ev_port->data->ports[ev_port->port_id] == ev_port) {
+			ret = rte_event_port_unlink(ev_port->data->dev_id,
+				ev_port->port_id, &queue, 1);
+			if (!ret)
+				ret = dpaa2_eventdev_port_unlink(NULL, ev_port, &queue, 1);
+		} else {
+			ret = dpaa2_eventdev_port_unlink(NULL, ev_port, &queue, 1);
+		}
+		if (ret != 1)
+			return -EBUSY;
+	}
+	if (runtime) {
+		ret = dpaa2_eventdev_runtime_cleanup(runtime);
+		if (ret)
+			return ret;
+		if (!runtime->is_config) {
+			ret = dpaa2_eventdev_port_drop(runtime);
+			if (ret)
+				return ret;
+		}
+	}
+	return dpaa2_eventdev_port_drop(ev_port);
+}
+
+static int
+dpaa2_eventdev_retry_cleanup(const struct rte_eventdev *dev)
+{
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *ev_port;
+	uint32_t slot = 0;
+	uint8_t port_id;
+	bool pending;
+	int ret;
+
+	while ((ev_port = dpaa2_eventdev_port_next(priv, &slot, false, true))) {
+		if (!ev_port->cleanup_pending)
+			continue;
+		port_id = ev_port->port_id;
+		ret = dpaa2_eventdev_port_cleanup(ev_port);
+		if (ret)
+			return ret;
+		rte_spinlock_lock(&priv->ports_lock);
+		pending = dpaa2_eventdev_config_locked(priv, port_id) != NULL;
+		rte_spinlock_unlock(&priv->ports_lock);
+		if (pending) {
+			DPAA2_EVENTDEV_ERR("Event port%u cleanup remains pending", port_id);
+			return -EBUSY;
+		}
 	}
-	return ev->mbuf;
+	return 0;
+}
+
+static __rte_always_inline uint8_t
+dpaa2_eventdev_held_index(const struct dpaa2_dpio_dev *dpio, const struct rte_event *ev)
+{
+	uint8_t index;
+
+	if (ev->op == RTE_EVENT_OP_NEW)
+		return UINT8_MAX;
+	index = ev->impl_opaque - 1;
+	if (index < RTE_DIM(dpio->dpaa2_held_bufs.mbuf) &&
+		(dpio->dpaa2_held_bufs.dqrr_held & (UINT64_C(1) << index)))
+		return index;
+	return UINT8_MAX;
+}
+
+static __rte_always_inline void
+dpaa2_eventdev_release_context(struct dpaa2_dpio_dev *dpio, uint8_t index)
+{
+	struct dpaa2_portal_dqrr *held = &dpio->dpaa2_held_bufs;
+
+	if (index == UINT8_MAX || !(held->dqrr_held & (UINT64_C(1) << index)))
+		return;
+	qbman_swp_dqrr_idx_consume(dpio->sw_portal, index);
+	held->dqrr_held &= ~(UINT64_C(1) << index);
+	held->dqrr_size--;
+	held->mbuf[index] = NULL;
 }
 
 static uint16_t
 dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	uint16_t nb_events)
 {
-	struct dpaa2_port *dpaa2_portal = port;
+	struct dpaa2_event_port *ev_port = port;
 	struct dpaa2_dpio_dev *dpio_dev;
-	struct dpaa2_eventdev *priv = dpaa2_portal->priv;
+	struct dpaa2_eventdev *priv = ev_port->priv;
 	struct dpaa2_eventq *evq_info;
 	uint32_t queue_id, retry_count, loop, frames_to_send;
 	struct qbman_swp *swp;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
 	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
-	uint16_t num_tx = 0;
-	int i, n, ret;
-	uint8_t channel_index;
+	uint16_t num_tx = 0, index, i;
+	int ret;
 	const struct rte_event *event;
 	struct dpaa2_queue *dpci_txq;
 	struct rte_event *ev_tx[MAX_TX_RING_SLOTS];
@@ -89,51 +616,30 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	bool invalid_event = false;
 
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		/* Affine current thread context to a qman portal */
-		ret = dpaa2_affine_qbman_swp();
-		if (ret < 0) {
-			DPAA2_EVENTDEV_ERR(
-				"Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
-		}
+	if (unlikely(priv->quiesced)) {
+		rte_errno = EBUSY;
+		return 0;
 	}
-	/* todo - dpaa2_portal shall have dpio_dev - no per thread variable */
-	dpio_dev = DPAA2_PER_LCORE_DPIO;
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	if (likely(dpaa2_portal->is_port_linked))
-		goto skip_linking;
+	dpio_dev = dpaa2_eventdev_port_dpio(ev_port);
+	if (!dpio_dev)
+		return 0;
+	swp = dpio_dev->sw_portal;
 
-	/* Create mapping between portal and channel to receive packets */
-	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
-		evq_info = dpaa2_portal->evq_info[i];
-		if (!evq_info)
+	while (nb_events) {
+		event = &ev[num_tx];
+		if (event->op == RTE_EVENT_OP_RELEASE) {
+			dpaa2_eventdev_release_context(dpio_dev,
+				dpaa2_eventdev_held_index(dpio_dev, event));
+			num_tx++;
+			nb_events--;
 			continue;
-
-		ret = dpio_add_static_dequeue_channel(dpio_dev->dpio,
-						      CMD_PRI_LOW,
-						      dpio_dev->token,
-						      evq_info->dpcon->dpcon_id,
-						      &channel_index);
-		if (ret < 0) {
-			DPAA2_EVENTDEV_ERR(
-				"Static dequeue config failed: err(%d)", ret);
-			goto err;
 		}
-
-		qbman_swp_push_set(swp, channel_index, 1);
-		evq_info->dpcon->channel_index = channel_index;
-	}
-	dpaa2_portal->is_port_linked = true;
-
-skip_linking:
-	while (nb_events) {
 		frames_to_send = RTE_MIN(nb_events, dpio_dev->max_eqcr_size);
 
 		for (loop = 0; loop < frames_to_send; loop++) {
 			event = &ev[num_tx + loop];
+			if (event->op == RTE_EVENT_OP_RELEASE)
+				break;
 			queue_id = event->queue_id;
 			if (unlikely(queue_id >= DPAA2_EVENT_MAX_QUEUES ||
 				queue_id >= priv->nb_event_queues ||
@@ -161,15 +667,16 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 
 			mbufs[loop] = NULL;
 			dca_flags[loop] = 0;
-			if (event->sched_type == RTE_SCHED_TYPE_ATOMIC) {
-				mbuf = dpaa2_eventdev_mbuf(event);
-				if ((*dpaa2_seqn(mbuf) & QBMAN_ENQUEUE_FLAG_DCA) &&
-					!(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP)) {
-					mbufs[loop] = mbuf;
-					dca_flags[loop] = dpaa2_eq_atomic_flags(mbuf,
-						dpaa2_seq(mbuf), dpio_dev);
-				}
+			if (event->op == RTE_EVENT_OP_FORWARD) {
+				index = dpaa2_eventdev_held_index(dpio_dev, event);
+				if (index != UINT8_MAX)
+					dca_flags[loop] = QBMAN_ENQUEUE_FLAG_DCA | index;
 			}
+			/* Preserve ORP metadata for a later Ethernet/crypto enqueue. */
+			mbuf = dpaa2_eventdev_mbuf(event);
+			if (mbuf && (*dpaa2_seqn(mbuf) & QBMAN_ENQUEUE_FLAG_DCA) &&
+				!(*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
+				mbufs[loop] = mbuf;
 			if (dca_flags[loop]) {
 				qbman_eq_desc_set_dca(&eqdesc[loop], 1,
 					dca_flags[loop] & QBMAN_EQCR_DCA_IDXMASK, 0);
@@ -213,10 +720,10 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 				if (retry_count > DPAA2_EV_TX_RETRY_COUNT) {
 					num_tx += loop;
 					nb_events -= loop;
-					for (i = loop; i < (int)frames_to_send; i++)
+					for (i = loop; i < frames_to_send; i++)
 						rte_free(ev_tx[i]);
 					DPAA2_EVENTDEV_ERR("Event enqueue made no progress");
-					return num_tx;
+					goto quit;
 				}
 			} else {
 				loop += ret;
@@ -225,34 +732,37 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 		}
 		num_tx += loop;
 		if (invalid_event)
-			return num_tx;
+			goto quit;
 		nb_events -= loop;
 	}
 
+quit:
+	qbman_swp_dqrr_consume(swp, NULL);
 	return num_tx;
-err:
-	for (n = 0; n < i; n++) {
-		evq_info = dpaa2_portal->evq_info[n];
-		if (!evq_info)
-			continue;
-		qbman_swp_push_set(swp, evq_info->dpcon->channel_index, 0);
-		dpio_remove_static_dequeue_channel(dpio_dev->dpio, 0,
-						dpio_dev->token,
-						evq_info->dpcon->dpcon_id);
-	}
-	return 0;
-
 }
 
-static void dpaa2_eventdev_dequeue_wait(uint64_t timeout_ticks)
+static void
+dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ticks)
 {
 	struct epoll_event epoll_ev;
+	int ret;
 
-	qbman_swp_interrupt_clear_status(DPAA2_PER_LCORE_PORTAL,
-					 QBMAN_SWP_INTERRUPT_DQRI);
+	qbman_swp_interrupt_clear_status(dpio->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
 
-	epoll_wait(DPAA2_PER_LCORE_DPIO->epoll_fd,
-			 &epoll_ev, 1, timeout_ticks);
+	ret = epoll_wait(dpio->epoll_fd, &epoll_ev, 1,
+		RTE_MIN(timeout_ticks, (uint64_t)INT_MAX));
+	if (ret < 0 && errno != EINTR)
+		DPAA2_EVENTDEV_ERR("Event wait failed: %s", strerror(errno));
+}
+
+static void
+dpaa2_eventdev_rx_get_event(const struct qbman_fd *fd, struct rte_event *ev)
+{
+	struct rte_event *event_obj = (void *)DPAA2_GET_FD_ADDR(fd);
+
+	*ev = *event_obj;
+	ev->impl_opaque = 0;
+	rte_free(event_obj);
 }
 
 static void
@@ -261,12 +771,10 @@ dpaa2_eventdev_process_parallel(struct dpaa2_dpio_dev *dpio_dev,
 {
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct qbman_swp *swp = dpio_dev->sw_portal;
-	struct rte_event *ev_temp = (void *)DPAA2_GET_FD_ADDR(fd);
 
 	RTE_SET_USED(ctx);
 
-	*ev = *ev_temp;
-	rte_free(ev_temp);
+	dpaa2_eventdev_rx_get_event(fd, ev);
 
 	qbman_swp_dqrr_consume(swp, dq);
 }
@@ -276,78 +784,57 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_result *dq, void *ctx, struct rte_event *ev)
 {
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
-	struct rte_event *ev_temp = (void *)DPAA2_GET_FD_ADDR(fd);
+	struct rte_mbuf *mbuf;
 
 	RTE_SET_USED(ctx);
 
-	*ev = *ev_temp;
-	rte_free(ev_temp);
-	dpaa2_dq_atomic_save(dq, dpaa2_eventdev_mbuf(ev), dpio_dev);
+	dpaa2_eventdev_rx_get_event(fd, ev);
+	mbuf = dpaa2_eventdev_mbuf(ev);
+	if (mbuf && (*dpaa2_seqn(mbuf) & DPAA2_ENQUEUE_FLAG_ORP))
+		mbuf = NULL;
+	dpaa2_dq_atomic_save(dq, mbuf, dpio_dev);
+	ev->impl_opaque = qbman_get_dqrr_idx(dq) + 1;
 }
 
 static uint16_t
 dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
-			     uint16_t nb_events, uint64_t timeout_ticks)
+	uint16_t nb_events, uint64_t timeout_ticks)
 {
 	const struct qbman_result *dq;
-	struct dpaa2_dpio_dev *dpio_dev = NULL;
-	struct dpaa2_port *dpaa2_portal = port;
-	struct dpaa2_eventq *evq_info;
+	struct dpaa2_dpio_dev *dpio_dev;
+	struct dpaa2_event_port *ev_port = port, *runtime;
 	struct qbman_swp *swp;
-	struct dpaa2_event_ctx *ctx;
-	int num_pkts = 0, ret, i = 0, n;
-	uint8_t channel_index;
-
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		/* Affine current thread context to a qman portal */
-		ret = dpaa2_affine_qbman_swp();
-		if (ret < 0) {
-			DPAA2_EVENTDEV_ERR(
-				"Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
-		}
-	}
-
-	dpio_dev = DPAA2_PER_LCORE_DPIO;
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	if (likely(dpaa2_portal->is_port_linked))
-		goto skip_linking;
-
-	/* Create mapping between portal and channel to receive packets */
-	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
-		evq_info = dpaa2_portal->evq_info[i];
-		if (!evq_info)
-			continue;
-
-		ret = dpio_add_static_dequeue_channel(dpio_dev->dpio,
-						      CMD_PRI_LOW,
-						      dpio_dev->token,
-						      evq_info->dpcon->dpcon_id,
-						      &channel_index);
-		if (ret < 0) {
-			DPAA2_EVENTDEV_ERR(
-				"Static dequeue config failed: err(%d)", ret);
-			goto err;
-		}
+	uint16_t num_pkts = 0;
 
-		qbman_swp_push_set(swp, channel_index, 1);
-		evq_info->dpcon->channel_index = channel_index;
+	if (unlikely(ev_port->priv->quiesced)) {
+		rte_errno = EBUSY;
+		return 0;
 	}
-	dpaa2_portal->is_port_linked = true;
-
-skip_linking:
+	runtime = dpaa2_eventdev_port_runtime(ev_port, true);
+	if (!runtime)
+		return 0;
+	dpio_dev = runtime->dpio_dev;
+	swp = dpio_dev->sw_portal;
+	if (dpaa2_eventdev_runtime_sync(runtime, ev_port))
+		goto flush;
+	if (!runtime->push_enabled)
+		dpaa2_eventdev_runtime_push_set(runtime, true);
 	/* Check if there are atomic contexts to be released */
 	if (dpio_dev->dpaa2_held_bufs.dqrr_held)
 		dpaa2_dq_atomic_release(dpio_dev);
+	if (!nb_events)
+		goto flush;
 
 	do {
-		dq = qbman_swp_dqrr_next(swp);
+		dq = runtime->pending_dq;
+		if (dq)
+			runtime->pending_dq = NULL;
+		else
+			dq = qbman_swp_dqrr_next(swp);
 		if (!dq) {
 			if (!num_pkts && timeout_ticks) {
 				qbman_swp_dqrr_consume(swp, NULL);
-				dpaa2_eventdev_dequeue_wait(timeout_ticks);
+				dpaa2_eventdev_dequeue_wait(dpio_dev, timeout_ticks);
 				timeout_ticks = 0;
 				continue;
 			}
@@ -355,42 +842,27 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		}
 		qbman_swp_prefetch_dqrr_next(swp);
 
-		ctx = (void *)qbman_result_DQ_fqd_ctx(dq);
-		if (ctx) {
-			ctx->cb(dpio_dev, dq, ctx, &ev[num_pkts]);
-		} else {
-			qbman_swp_dqrr_consume(swp, dq);
-			DPAA2_EVENTDEV_ERR("Null Return VQ received");
-			qbman_swp_dqrr_consume(swp, NULL);
-			return 0;
-		}
+		if (dpaa2_eventdev_process_dq(dpio_dev, dq, &ev[num_pkts]))
+			break;
 
 		num_pkts++;
 	} while (num_pkts < nb_events);
 
+flush:
 	/* Flush pending consumes even when the burst limit ends polling. */
 	qbman_swp_dqrr_consume(swp, NULL);
 	return num_pkts;
-err:
-	for (n = 0; n < i; n++) {
-		evq_info = dpaa2_portal->evq_info[n];
-		if (!evq_info)
-			continue;
-
-		qbman_swp_push_set(swp, evq_info->dpcon->channel_index, 0);
-		dpio_remove_static_dequeue_channel(dpio_dev->dpio, 0,
-							dpio_dev->token,
-						evq_info->dpcon->dpcon_id);
-	}
-	return 0;
 }
 
 static void
 dpaa2_eventdev_info_get(struct rte_eventdev *dev,
-			struct rte_event_dev_info *dev_info)
+	struct rte_event_dev_info *dev_info)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	uint32_t eqcr_size, dqrr_size;
+	enum rte_proc_type_t type = rte_eal_process_type();
+	pid_t pid = type == RTE_PROC_PRIMARY ? 0 : getpid();
+	uint32_t eqcr_size, dqrr_size, num, i, used = 0, owned = 0;
+	struct dpaa2_event_port *ev_port;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
@@ -400,23 +872,29 @@ dpaa2_eventdev_info_get(struct rte_eventdev *dev,
 	if (dpaa2_dpio_get_ring_sizes(NULL, &eqcr_size, &dqrr_size))
 		return;
 
-	dev_info->min_dequeue_timeout_ns =
-		DPAA2_EVENT_MIN_DEQUEUE_TIMEOUT;
-	dev_info->max_dequeue_timeout_ns =
-		DPAA2_EVENT_MAX_DEQUEUE_TIMEOUT;
-	dev_info->dequeue_timeout_ns =
-		DPAA2_EVENT_PORT_DEQUEUE_TIMEOUT_NS;
+	dev_info->min_dequeue_timeout_ns = DPAA2_EVENT_MIN_DEQUEUE_TIMEOUT;
+	dev_info->max_dequeue_timeout_ns = DPAA2_EVENT_MAX_DEQUEUE_TIMEOUT;
+	dev_info->dequeue_timeout_ns = DPAA2_EVENT_PORT_DEQUEUE_TIMEOUT_NS;
 	dev_info->max_event_queues = priv->max_event_queues;
-	dev_info->max_event_queue_flows =
-		DPAA2_EVENT_MAX_QUEUE_FLOWS;
-	dev_info->max_event_queue_priority_levels =
-		DPAA2_EVENT_MAX_QUEUE_PRIORITY_LEVELS;
-	dev_info->max_event_priority_levels =
-		DPAA2_EVENT_MAX_EVENT_PRIORITY_LEVELS;
-	dev_info->max_event_ports = rte_fslmc_get_device_count(DPAA2_IO);
-	/* we only support dpio up to number of cores */
-	if (dev_info->max_event_ports > rte_lcore_count())
-		dev_info->max_event_ports = rte_lcore_count();
+	dev_info->max_event_queue_flows = DPAA2_EVENT_MAX_QUEUE_FLOWS;
+	dev_info->max_event_queue_priority_levels = DPAA2_EVENT_MAX_QUEUE_PRIORITY_LEVELS;
+	dev_info->max_event_priority_levels = DPAA2_EVENT_MAX_EVENT_PRIORITY_LEVELS;
+	num = dpaa2_dpio_get_available_count();
+	rte_spinlock_lock(&priv->ports_lock);
+	for (i = 0; i < priv->ports_capacity; i++) {
+		ev_port = priv->ev_ports[i];
+		if (!ev_port)
+			continue;
+		used++;
+		if (dpaa2_eventdev_port_owned(ev_port, type, pid)) {
+			owned++;
+			if (ev_port->dpio_dev)
+				num++;
+		}
+	}
+	rte_spinlock_unlock(&priv->ports_lock);
+	num = RTE_MIN(num, (uint32_t)RTE_EVENT_MAX_PORTS_PER_DEV - used + owned);
+	dev_info->max_event_ports = RTE_MIN(num, rte_lcore_count());
 	/* A dequeue drains the portal DQRR and an enqueue fills the EQCR, so
 	 * the hardware ring sizes are the real limits.
 	 */
@@ -441,9 +919,14 @@ dpaa2_eventdev_configure(const struct rte_eventdev *dev)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	struct rte_event_dev_config *conf = &dev->data->dev_conf;
+	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
+	ret = dpaa2_eventdev_retry_cleanup(dev);
+	if (ret)
+		return ret;
+
 	priv->nb_event_queues = conf->nb_event_queues;
 	priv->nb_event_ports = conf->nb_event_ports;
 	priv->nb_event_queue_flows = conf->nb_event_queue_flows;
@@ -465,27 +948,45 @@ dpaa2_eventdev_configure(const struct rte_eventdev *dev)
 		priv->dequeue_timeout_ns = conf->dequeue_timeout_ns;
 	}
 
-	DPAA2_EVENTDEV_DEBUG("Configured eventdev devid=%d",
-			     dev->data->dev_id);
+	DPAA2_EVENTDEV_DEBUG("Configured eventdev devid=%d", dev->data->dev_id);
 	return 0;
 }
 
 static int
 dpaa2_eventdev_start(struct rte_eventdev *dev)
 {
-	EVENTDEV_INIT_FUNC_TRACE();
-
-	RTE_SET_USED(dev);
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *ev_port;
+	uint32_t i;
+	int ret;
 
+	ret = dpaa2_eventdev_retry_cleanup(dev);
+	if (ret)
+		return ret;
+	for (i = 0; i < dev->data->nb_ports; i++) {
+		ev_port = dev->data->ports[i];
+		if (!ev_port || !ev_port->is_config || ev_port->priv != priv ||
+			ev_port->port_id != i || ev_port->cleanup_pending) {
+			DPAA2_EVENTDEV_ERR("Event port%u must be set up before start", i);
+			return -ESTALE;
+		}
+	}
+	if (!dev->data->nb_ports) {
+		DPAA2_EVENTDEV_ERR("No event ports configured");
+		return -ESTALE;
+	}
+	dpaa2_eventdev_local_push_set(dev->data, false);
+	priv->quiesced = false;
 	return 0;
 }
 
 static void
 dpaa2_eventdev_stop(struct rte_eventdev *dev)
 {
-	EVENTDEV_INIT_FUNC_TRACE();
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
 
-	RTE_SET_USED(dev);
+	priv->quiesced = true;
+	dpaa2_eventdev_local_push_set(dev->data, false);
 }
 
 static int
@@ -494,6 +995,21 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 	struct dpaa2_eventq *evq;
 	int ret;
 	uint16_t i;
+	uint8_t port_id;
+
+	rte_spinlock_lock(&priv->ports_lock);
+	for (i = 0; i < priv->ports_capacity; i++) {
+		if (priv->ev_ports[i]) {
+			port_id = priv->ev_ports[i]->port_id;
+			rte_spinlock_unlock(&priv->ports_lock);
+			DPAA2_EVENTDEV_ERR("Event port%u is still registered", port_id);
+			return -EBUSY;
+		}
+	}
+	rte_free(priv->ev_ports);
+	priv->ev_ports = NULL;
+	priv->ports_capacity = 0;
+	rte_spinlock_unlock(&priv->ports_lock);
 
 	/* Keep all destinations owned until every DPCI has been detached. */
 	for (i = 0; i < DPAA2_EVENT_MAX_QUEUES; i++) {
@@ -520,8 +1036,22 @@ dpaa2_eventdev_release_resources(struct dpaa2_eventdev *priv)
 static int
 dpaa2_eventdev_close(struct rte_eventdev *dev)
 {
-	EVENTDEV_INIT_FUNC_TRACE();
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *port;
+	uint32_t slot = 0;
+	int ret;
 
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return dpaa2_eventdev_process_cleanup(dev->data, -1);
+	if (!priv->quiesced) {
+		DPAA2_EVENTDEV_ERR("Stop event device before closing it");
+		return -EBUSY;
+	}
+	while ((port = dpaa2_eventdev_port_next(priv, &slot, false, true))) {
+		ret = dpaa2_eventdev_port_cleanup(port);
+		if (ret)
+			return ret;
+	}
 	return dpaa2_eventdev_release_resources(dev->data->dev_private);
 }
 
@@ -598,116 +1128,112 @@ dpaa2_eventdev_port_def_conf(struct rte_eventdev *dev, uint8_t port_id,
 
 static int
 dpaa2_eventdev_port_setup(struct rte_eventdev *dev, uint8_t port_id,
-			  const struct rte_event_port_conf *port_conf)
+	const struct rte_event_port_conf *port_conf)
 {
-	char event_port_name[32];
-	struct dpaa2_port *portal;
-
-	EVENTDEV_INIT_FUNC_TRACE();
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *ev_port;
+	bool allocated = false;
+	int ret, cleanup_ret;
 
 	RTE_SET_USED(port_conf);
-
-	sprintf(event_port_name, "event-port-%d", port_id);
-	portal = rte_zmalloc(event_port_name, sizeof(struct dpaa2_port), 0);
-	if (!portal) {
-		DPAA2_EVENTDEV_ERR("Memory allocation failure");
-		return -ENOMEM;
+	rte_spinlock_lock(&priv->ports_lock);
+	ev_port = dpaa2_eventdev_config_locked(priv, port_id);
+	rte_spinlock_unlock(&priv->ports_lock);
+	if (ev_port) {
+		ret = dpaa2_eventdev_port_cleanup(ev_port);
+		if (ret)
+			return ret;
 	}
-	portal->priv = dev->data->dev_private;
-
-	portal->port_id = port_id;
-	dev->data->ports[port_id] = portal;
+	rte_spinlock_lock(&priv->ports_lock);
+	ev_port = dpaa2_eventdev_config_locked(priv, port_id);
+	if (!ev_port) {
+		ev_port = dpaa2_eventdev_port_alloc(dev->data, port_id, true, false);
+		allocated = ev_port != NULL;
+	}
+	rte_spinlock_unlock(&priv->ports_lock);
+	if (!ev_port)
+		return -rte_errno;
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY &&
+		!dpaa2_eventdev_port_runtime(ev_port, true)) {
+		ret = -rte_errno;
+		if (allocated) {
+			cleanup_ret = dpaa2_eventdev_port_drop(ev_port);
+			if (cleanup_ret)
+				return cleanup_ret;
+		}
+		return ret;
+	}
+	ev_port->cleanup_pending = false;
+	ev_port->priv = priv;
+	ev_port->data = dev->data;
+	ev_port->port_id = port_id;
+	dev->data->ports[port_id] = ev_port;
 	return 0;
 }
 
 static void
 dpaa2_eventdev_port_release(void *port)
 {
-	struct dpaa2_port *portal = port;
-
-	EVENTDEV_INIT_FUNC_TRACE();
+	int ret;
 
-	if (portal == NULL)
+	if (!port)
 		return;
-
-	/* TODO: Cleanup is required when ports are in linked state. */
-	if (portal->is_port_linked)
-		DPAA2_EVENTDEV_WARN("Event port must be unlinked before release");
-
-	rte_free(portal);
+	ret = dpaa2_eventdev_port_cleanup(port);
+	if (ret)
+		DPAA2_EVENTDEV_ERR("Failed(%d) release event port", ret);
 }
 
 static int
 dpaa2_eventdev_port_link(struct rte_eventdev *dev, void *port,
-			 const uint8_t queues[], const uint8_t priorities[],
-			uint16_t nb_links)
+	const uint8_t queues[], const uint8_t priorities[],
+	uint16_t nb_links)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
-	struct dpaa2_port *dpaa2_portal = port;
+	struct dpaa2_event_port *ev_port = port, *runtime;
 	struct dpaa2_eventq *evq_info;
 	uint16_t i;
+	int ret;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	RTE_SET_USED(priorities);
 
+	if (ev_port->cleanup_pending) {
+		DPAA2_EVENTDEV_ERR("Cannot link a port with pending cleanup");
+		rte_errno = EBUSY;
+		return 0;
+	}
+	rte_spinlock_lock(&ev_port->port_lock);
+	runtime = dpaa2_eventdev_port_runtime(ev_port, false);
 	for (i = 0; i < nb_links; i++) {
-		if (dpaa2_portal->evq_info[queues[i]])
+		if (queues[i] >= priv->nb_event_queues ||
+			queues[i] >= DPAA2_EVENT_MAX_QUEUES ||
+			!priv->evq_info[queues[i]].valid) {
+			DPAA2_EVENTDEV_ERR("Invalid event queue %u", queues[i]);
+			rte_errno = EINVAL;
+			break;
+		}
+		if (ev_port->evq_info[queues[i]])
 			continue;
 		evq_info = &priv->evq_info[queues[i]];
-		dpaa2_portal->evq_info[queues[i]] = evq_info;
-		dpaa2_portal->num_linked_evq++;
-	}
-
-	return (int)nb_links;
-}
-
-static int
-dpaa2_eventdev_port_unlink(struct rte_eventdev *dev, void *port,
-			   uint8_t queues[], uint16_t nb_unlinks)
-{
-	struct dpaa2_port *dpaa2_portal = port;
-	int i;
-	struct dpaa2_dpio_dev *dpio_dev = NULL;
-	struct dpaa2_eventq *evq_info;
-	struct qbman_swp *swp;
-
-	EVENTDEV_INIT_FUNC_TRACE();
-
-	RTE_SET_USED(dev);
-	RTE_SET_USED(queues);
-
-	for (i = 0; i < nb_unlinks; i++) {
-		evq_info = dpaa2_portal->evq_info[queues[i]];
-		if (!evq_info)
-			continue;
-
-		if (DPAA2_PER_LCORE_DPIO && evq_info->dpcon) {
-			/* todo dpaa2_portal shall have dpio_dev-no per lcore*/
-			dpio_dev = DPAA2_PER_LCORE_DPIO;
-			swp = DPAA2_PER_LCORE_PORTAL;
-
-			qbman_swp_push_set(swp,
-					evq_info->dpcon->channel_index, 0);
-			dpio_remove_static_dequeue_channel(dpio_dev->dpio, 0,
-						dpio_dev->token,
-						evq_info->dpcon->dpcon_id);
+		if (runtime) {
+			ret = dpaa2_eventdev_runtime_link(runtime, queues[i]);
+			if (ret)
+				break;
 		}
-		dpaa2_portal->evq_info[queues[i]] = NULL;
-		if (dpaa2_portal->num_linked_evq)
-			dpaa2_portal->num_linked_evq--;
+		ev_port->evq_info[queues[i]] = evq_info;
+		ev_port->num_linked_evq++;
+		ev_port->linked_queues |= RTE_BIT32(queues[i]);
 	}
+	rte_spinlock_unlock(&ev_port->port_lock);
 
-	if (!dpaa2_portal->num_linked_evq)
-		dpaa2_portal->is_port_linked = false;
-
-	return (int)nb_unlinks;
+	return i;
 }
 
 
 static int
 dpaa2_eventdev_timeout_ticks(struct rte_eventdev *dev, uint64_t ns,
-			     uint64_t *timeout_ticks)
+	uint64_t *timeout_ticks)
 {
 	uint32_t scale = 1000*1000;
 
@@ -730,8 +1256,7 @@ dpaa2_eventdev_dump(struct rte_eventdev *dev, FILE *f)
 
 static int
 dpaa2_eventdev_eth_caps_get(const struct rte_eventdev *dev,
-			    const struct rte_eth_dev *eth_dev,
-			    uint32_t *caps)
+	const struct rte_eth_dev *eth_dev, uint32_t *caps)
 {
 	const char *ethdev_driver = eth_dev->device->driver->name;
 
@@ -749,8 +1274,8 @@ dpaa2_eventdev_eth_caps_get(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_queue_add_all(const struct rte_eventdev *dev,
-		const struct rte_eth_dev *eth_dev,
-		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+	const struct rte_eth_dev *eth_dev,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	uint8_t ev_qid = queue_conf->ev.queue_id;
@@ -760,11 +1285,9 @@ dpaa2_eventdev_eth_queue_add_all(const struct rte_eventdev *dev,
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
-		ret = dpaa2_eth_eventq_attach(eth_dev, i,
-					      dpcon, queue_conf);
+		ret = dpaa2_eth_eventq_attach(eth_dev, i, dpcon, queue_conf);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR(
-				"Event queue attach failed: err(%d)", ret);
+			DPAA2_EVENTDEV_ERR("Event queue attach failed: err(%d)", ret);
 			goto fail;
 		}
 	}
@@ -778,9 +1301,8 @@ dpaa2_eventdev_eth_queue_add_all(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
-		const struct rte_eth_dev *eth_dev,
-		int32_t rx_queue_id,
-		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	uint8_t ev_qid = queue_conf->ev.queue_id;
@@ -790,14 +1312,11 @@ dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	if (rx_queue_id == -1)
-		return dpaa2_eventdev_eth_queue_add_all(dev,
-				eth_dev, queue_conf);
+		return dpaa2_eventdev_eth_queue_add_all(dev, eth_dev, queue_conf);
 
-	ret = dpaa2_eth_eventq_attach(eth_dev, rx_queue_id,
-				      dpcon, queue_conf);
+	ret = dpaa2_eth_eventq_attach(eth_dev, rx_queue_id, dpcon, queue_conf);
 	if (ret) {
-		DPAA2_EVENTDEV_ERR(
-			"Event queue attach failed: err(%d)", ret);
+		DPAA2_EVENTDEV_ERR("Event queue attach failed: err(%d)", ret);
 		return ret;
 	}
 	return 0;
@@ -805,7 +1324,7 @@ dpaa2_eventdev_eth_queue_add(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_queue_del_all(const struct rte_eventdev *dev,
-			     const struct rte_eth_dev *eth_dev)
+	const struct rte_eth_dev *eth_dev)
 {
 	int i, ret;
 
@@ -816,8 +1335,7 @@ dpaa2_eventdev_eth_queue_del_all(const struct rte_eventdev *dev,
 	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
 		ret = dpaa2_eth_eventq_detach(eth_dev, i);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR(
-				"Event queue detach failed: err(%d)", ret);
+			DPAA2_EVENTDEV_ERR("Event queue detach failed: err(%d)", ret);
 			return ret;
 		}
 	}
@@ -827,8 +1345,7 @@ dpaa2_eventdev_eth_queue_del_all(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
-			     const struct rte_eth_dev *eth_dev,
-			     int32_t rx_queue_id)
+	const struct rte_eth_dev *eth_dev, int32_t rx_queue_id)
 {
 	int ret;
 
@@ -839,8 +1356,7 @@ dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
 
 	ret = dpaa2_eth_eventq_detach(eth_dev, rx_queue_id);
 	if (ret) {
-		DPAA2_EVENTDEV_ERR(
-			"Event queue detach failed: err(%d)", ret);
+		DPAA2_EVENTDEV_ERR("Event queue detach failed: err(%d)", ret);
 		return ret;
 	}
 
@@ -849,7 +1365,7 @@ dpaa2_eventdev_eth_queue_del(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_start(const struct rte_eventdev *dev,
-			 const struct rte_eth_dev *eth_dev)
+	const struct rte_eth_dev *eth_dev)
 {
 	EVENTDEV_INIT_FUNC_TRACE();
 
@@ -861,7 +1377,7 @@ dpaa2_eventdev_eth_start(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_eth_stop(const struct rte_eventdev *dev,
-			const struct rte_eth_dev *eth_dev)
+	const struct rte_eth_dev *eth_dev)
 {
 	EVENTDEV_INIT_FUNC_TRACE();
 
@@ -873,8 +1389,7 @@ dpaa2_eventdev_eth_stop(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_caps_get(const struct rte_eventdev *dev,
-			    const struct rte_cryptodev *cdev,
-			    uint32_t *caps)
+	const struct rte_cryptodev *cdev, uint32_t *caps)
 {
 	const char *name = cdev->data->name;
 
@@ -892,8 +1407,7 @@ dpaa2_eventdev_crypto_caps_get(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_queue_add_all(const struct rte_eventdev *dev,
-		const struct rte_cryptodev *cryptodev,
-		const struct rte_event *ev)
+	const struct rte_cryptodev *cryptodev, const struct rte_event *ev)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	uint8_t ev_qid = ev->queue_id;
@@ -905,8 +1419,7 @@ dpaa2_eventdev_crypto_queue_add_all(const struct rte_eventdev *dev,
 	for (i = 0; i < cryptodev->data->nb_queue_pairs; i++) {
 		ret = dpaa2_sec_eventq_attach(cryptodev, i, dpcon, ev);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_attach failed: ret %d",
-				    ret);
+			DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_attach failed: ret %d", ret);
 			goto fail;
 		}
 	}
@@ -920,9 +1433,8 @@ dpaa2_eventdev_crypto_queue_add_all(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_queue_add(const struct rte_eventdev *dev,
-		const struct rte_cryptodev *cryptodev,
-		int32_t rx_queue_id,
-		const struct rte_event_crypto_adapter_queue_conf *conf)
+	const struct rte_cryptodev *cryptodev, int32_t rx_queue_id,
+	const struct rte_event_crypto_adapter_queue_conf *conf)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
 	uint8_t ev_qid = conf->ev.queue_id;
@@ -932,14 +1444,11 @@ dpaa2_eventdev_crypto_queue_add(const struct rte_eventdev *dev,
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	if (rx_queue_id == -1)
-		return dpaa2_eventdev_crypto_queue_add_all(dev,
-				cryptodev, &conf->ev);
+		return dpaa2_eventdev_crypto_queue_add_all(dev, cryptodev, &conf->ev);
 
-	ret = dpaa2_sec_eventq_attach(cryptodev, rx_queue_id,
-				      dpcon, &conf->ev);
+	ret = dpaa2_sec_eventq_attach(cryptodev, rx_queue_id, dpcon, &conf->ev);
 	if (ret) {
-		DPAA2_EVENTDEV_ERR(
-			"dpaa2_sec_eventq_attach failed: ret: %d", ret);
+		DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_attach failed: ret: %d", ret);
 		return ret;
 	}
 	return 0;
@@ -947,7 +1456,7 @@ dpaa2_eventdev_crypto_queue_add(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_queue_del_all(const struct rte_eventdev *dev,
-			     const struct rte_cryptodev *cdev)
+	const struct rte_cryptodev *cdev)
 {
 	int i, ret;
 
@@ -958,8 +1467,7 @@ dpaa2_eventdev_crypto_queue_del_all(const struct rte_eventdev *dev,
 	for (i = 0; i < cdev->data->nb_queue_pairs; i++) {
 		ret = dpaa2_sec_eventq_detach(cdev, i);
 		if (ret) {
-			DPAA2_EVENTDEV_ERR(
-				"dpaa2_sec_eventq_detach failed:ret %d", ret);
+			DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_detach failed:ret %d", ret);
 			return ret;
 		}
 	}
@@ -969,8 +1477,7 @@ dpaa2_eventdev_crypto_queue_del_all(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_queue_del(const struct rte_eventdev *dev,
-			     const struct rte_cryptodev *cryptodev,
-			     int32_t rx_queue_id)
+	const struct rte_cryptodev *cryptodev, int32_t rx_queue_id)
 {
 	int ret;
 
@@ -981,8 +1488,7 @@ dpaa2_eventdev_crypto_queue_del(const struct rte_eventdev *dev,
 
 	ret = dpaa2_sec_eventq_detach(cryptodev, rx_queue_id);
 	if (ret) {
-		DPAA2_EVENTDEV_ERR(
-			"dpaa2_sec_eventq_detach failed: ret: %d", ret);
+		DPAA2_EVENTDEV_ERR("dpaa2_sec_eventq_detach failed: ret: %d", ret);
 		return ret;
 	}
 
@@ -991,7 +1497,7 @@ dpaa2_eventdev_crypto_queue_del(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_start(const struct rte_eventdev *dev,
-			    const struct rte_cryptodev *cryptodev)
+	const struct rte_cryptodev *cryptodev)
 {
 	EVENTDEV_INIT_FUNC_TRACE();
 
@@ -1003,7 +1509,7 @@ dpaa2_eventdev_crypto_start(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_crypto_stop(const struct rte_eventdev *dev,
-			   const struct rte_cryptodev *cryptodev)
+	const struct rte_cryptodev *cryptodev)
 {
 	EVENTDEV_INIT_FUNC_TRACE();
 
@@ -1015,7 +1521,7 @@ dpaa2_eventdev_crypto_stop(const struct rte_eventdev *dev,
 
 static int
 dpaa2_eventdev_tx_adapter_create(uint8_t id,
-				 const struct rte_eventdev *dev)
+	const struct rte_eventdev *dev)
 {
 	RTE_SET_USED(id);
 	RTE_SET_USED(dev);
@@ -1026,8 +1532,7 @@ dpaa2_eventdev_tx_adapter_create(uint8_t id,
 
 static int
 dpaa2_eventdev_tx_adapter_caps(const struct rte_eventdev *dev,
-			       const struct rte_eth_dev *eth_dev,
-			       uint32_t *caps)
+	const struct rte_eth_dev *eth_dev, uint32_t *caps)
 {
 	RTE_SET_USED(dev);
 	RTE_SET_USED(eth_dev);
@@ -1037,64 +1542,71 @@ dpaa2_eventdev_tx_adapter_caps(const struct rte_eventdev *dev,
 }
 
 static uint16_t
-dpaa2_eventdev_txa_enqueue_same_dest(void *port,
-				     struct rte_event ev[],
-				     uint16_t nb_events)
+dpaa2_eventdev_txa_enqueue_common(void *port,
+	struct rte_event ev[], uint16_t nb_events, bool same_dest)
 {
-	struct rte_mbuf *m[MAX_TX_RING_SLOTS], *m0;
-	uint16_t sent = 0, burst, i, port_id;
+	struct dpaa2_event_port *ev_port = port;
+	struct dpaa2_dpio_dev *dpio;
+	void *txq[MAX_TX_RING_SLOTS];
+	struct rte_mbuf *m[MAX_TX_RING_SLOTS];
+	uint8_t held_index[MAX_TX_RING_SLOTS];
+	struct rte_eth_fp_ops *fp_ops;
+	uint16_t sent = 0, burst, i, done;
 	uint8_t qid;
+	bool same_queue;
 
-	RTE_SET_USED(port);
-
-	m0 = ev[0].mbuf;
-	qid = rte_event_eth_tx_adapter_txq_get(m0);
-	port_id = m0->port;
-
-	/* The advertised enqueue depth is the EQCR size, which may exceed the
-	 * on-stack burst array, so transmit in ring-sized chunks.
-	 */
+	if (unlikely(ev_port->priv->quiesced)) {
+		rte_errno = EBUSY;
+		return 0;
+	}
+	dpio = dpaa2_eventdev_port_dpio(ev_port);
+	if (!dpio)
+		return 0;
 	while (sent < nb_events) {
 		burst = RTE_MIN(nb_events - sent, (uint16_t)RTE_DIM(m));
-		for (i = 0; i < burst; i++)
+		same_queue = true;
+		for (i = 0; i < burst; i++) {
 			m[i] = ev[sent + i].mbuf;
-
-		i = rte_eth_tx_burst(port_id, qid, m, burst);
-		sent += i;
-		if (i < burst)
+			if (!same_dest) {
+				qid = rte_event_eth_tx_adapter_txq_get(m[i]);
+				txq[i] = rte_eth_devices[m[i]->port].data->tx_queues[qid];
+				if (txq[i] != txq[0])
+					same_queue = false;
+			}
+			held_index[i] = dpaa2_eventdev_held_index(dpio, &ev[sent + i]);
+		}
+		if (same_dest || same_queue) {
+			qid = rte_event_eth_tx_adapter_txq_get(m[0]);
+			if (same_dest) {
+				done = rte_eth_tx_burst(m[0]->port, qid, m, burst);
+			} else {
+				fp_ops = &rte_eth_fp_ops[m[0]->port];
+				/* Tx callbacks may reorder mbufs without updating their events. */
+				done = fp_ops->tx_pkt_burst(fp_ops->txq.data[qid], m, burst);
+			}
+		} else {
+			done = dpaa2_dev_tx_multi_txq_ordered(txq, m, burst);
+		}
+		for (i = 0; i < done; i++)
+			dpaa2_eventdev_release_context(dpio, held_index[i]);
+		sent += done;
+		if (done < burst)
 			break;
 	}
-
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
 	return sent;
 }
 
 static uint16_t
-dpaa2_eventdev_txa_enqueue(void *port,
-			   struct rte_event ev[],
-			   uint16_t nb_events)
+dpaa2_eventdev_txa_enqueue_same_dest(void *port, struct rte_event ev[], uint16_t nb_events)
 {
-	void *txq[MAX_TX_RING_SLOTS];
-	struct rte_mbuf *m[MAX_TX_RING_SLOTS];
-	uint16_t sent = 0, burst, i;
-	uint8_t qid;
-
-	RTE_SET_USED(port);
-
-	while (sent < nb_events) {
-		burst = RTE_MIN(nb_events - sent, (uint16_t)RTE_DIM(m));
-		for (i = 0; i < burst; i++) {
-			m[i] = ev[sent + i].mbuf;
-			qid = rte_event_eth_tx_adapter_txq_get(m[i]);
-			txq[i] = rte_eth_devices[m[i]->port].data->tx_queues[qid];
-		}
-
-		i = dpaa2_dev_tx_multi_txq_ordered(txq, m, burst);
-		sent += i;
-		if (i < burst)
-			break;
-	}
+	return dpaa2_eventdev_txa_enqueue_common(port, ev, nb_events, true);
+}
 
-	return sent;
+static uint16_t
+dpaa2_eventdev_txa_enqueue(void *port, struct rte_event ev[], uint16_t nb_events)
+{
+	return dpaa2_eventdev_txa_enqueue_common(port, ev, nb_events, false);
 }
 
 static struct eventdev_ops dpaa2_eventdev_ops = {
@@ -1136,6 +1648,8 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 	struct dpaa2_dpcon_dev *dpcon_dev = NULL;
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
 	struct dpaa2_eventq *evq_info;
+	struct dpaa2_event_port *ev_port;
+	uint32_t slot;
 	int ret, cleanup_ret;
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY && dpaa2_pending_cleanup) {
@@ -1155,6 +1669,23 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 		goto fail;
 	}
 
+	priv = eventdev->data->dev_private;
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+		memset(priv, 0, sizeof(*priv));
+		rte_spinlock_init(&priv->ports_lock);
+		priv->quiesced = true;
+		rte_atomic_store_explicit(&priv->multiprocess, false, rte_memory_order_relaxed);
+	} else {
+		slot = 0;
+		while ((ev_port = dpaa2_eventdev_port_next(priv, &slot, true, false))) {
+			if (!ev_port->dpio_dev)
+				continue;
+			DPAA2_EVENTDEV_ERR("Event port%u has leftover runtime for this PID",
+				ev_port->port_id);
+			ret = -ESTALE;
+			goto release;
+		}
+	}
 	eventdev->dev_ops       = &dpaa2_eventdev_ops;
 	eventdev->enqueue_burst = dpaa2_eventdev_enqueue_burst;
 	eventdev->enqueue_new_burst = dpaa2_eventdev_enqueue_burst;
@@ -1163,12 +1694,10 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 	eventdev->txa_enqueue	= dpaa2_eventdev_txa_enqueue;
 	eventdev->txa_enqueue_same_dest	= dpaa2_eventdev_txa_enqueue_same_dest;
 
-	/* For secondary processes, the primary has done all the work */
-	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		rte_atomic_store_explicit(&priv->multiprocess, true, rte_memory_order_release);
 		goto done;
-
-	priv = eventdev->data->dev_private;
-	memset(priv, 0, sizeof(struct dpaa2_eventdev));
+	}
 
 	do {
 		evq_info = &priv->evq_info[priv->max_event_queues];
@@ -1233,6 +1762,7 @@ dpaa2_eventdev_create(const char *name, struct rte_vdev_device *vdev)
 		ret = cleanup_ret;
 	}
 	/* Probe has not exposed ports; only the eventdev registration remains. */
+release:
 	eventdev->device = NULL;
 	cleanup_ret = rte_event_pmd_release(eventdev);
 	if (cleanup_ret) {
@@ -1252,14 +1782,13 @@ dpaa2_eventdev_destroy(const char *name)
 	int ret;
 
 	eventdev = rte_event_pmd_get_named_dev(name);
-	if (eventdev == NULL) {
+	if (!eventdev) {
 		DPAA2_EVENTDEV_ERR("eventdev with name %s not allocated", name);
-		return -1;
+		return -ENODEV;
 	}
 
-	/* For secondary processes, the primary has done all the work */
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
-		return 0;
+		return dpaa2_eventdev_process_cleanup(eventdev->data, -1);
 
 	if (eventdev->data->dev_started) {
 		DPAA2_EVENTDEV_ERR("Stop event device %s before releasing resources", name);
@@ -1298,6 +1827,8 @@ dpaa2_eventdev_remove(struct rte_vdev_device *vdev)
 	if (ret)
 		return ret;
 
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return rte_event_pmd_release(rte_event_pmd_get_named_dev(name));
 	return rte_event_pmd_vdev_uninit(name);
 }
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index dc48f1776c..e817e3a24f 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -5,9 +5,13 @@
 #ifndef __DPAA2_EVENTDEV_H__
 #define __DPAA2_EVENTDEV_H__
 
+#include <stdbool.h>
+#include <sys/types.h>
+
 #include <eventdev_pmd.h>
 #include <eventdev_pmd_vdev.h>
 #include <rte_atomic.h>
+#include <rte_spinlock.h>
 #include <mc/fsl_dpcon.h>
 #include <mc/fsl_mc_sys.h>
 
@@ -64,17 +68,35 @@ struct dpaa2_eventq {
 	struct dpaa2_queue *dpci_txqs[DPAA2_EVENTQ_LINK_CONF_MAX];
 };
 
-struct dpaa2_port {
+struct dpaa2_event_port {
 	struct dpaa2_eventdev *priv;
+	struct rte_eventdev_data *data;
+	pid_t owner_pid;
+	enum rte_proc_type_t owner_type;
+	struct dpaa2_dpio_dev *dpio_dev;
+	const struct qbman_result *pending_dq;
+	bool is_config;
+	bool cleanup_pending;
+	bool push_enabled;
+	rte_spinlock_t port_lock;
+	uint32_t channel_mask;
+	uint32_t linked_queues;
 	struct dpaa2_eventq *evq_info[DPAA2_EVENT_MAX_QUEUES];
+	uint8_t channel_index[DPAA2_EVENT_MAX_QUEUES];
 	uint8_t port_id;
 	uint8_t num_linked_evq;
-	uint8_t is_port_linked;
 	uint64_t timeout_us;
 };
 
 struct dpaa2_eventdev {
 	struct dpaa2_eventq evq_info[DPAA2_EVENT_MAX_QUEUES];
+	/* Slots are keyed by process owner and port_id, not by their array index. */
+	struct dpaa2_event_port **ev_ports;
+	uint16_t ports_capacity;
+	rte_spinlock_t ports_lock;
+	bool quiesced;
+
+	RTE_ATOMIC(bool) multiprocess;
 	uint32_t dequeue_timeout_ns;
 	uint8_t max_event_queues;
 	uint8_t nb_event_queues;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 0011ce9f70..b774a14894 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -3,12 +3,14 @@
  */
 
 #include <errno.h>
+#include <unistd.h>
 
 #include <rte_stdatomic.h>
 #include <rte_common.h>
 #include <rte_cycles.h>
 #include <rte_debug.h>
 #include <rte_eal.h>
+#include <rte_errno.h>
 #include <rte_ethdev.h>
 #include <rte_eventdev.h>
 #include <rte_hexdump.h>
@@ -23,11 +25,12 @@
 #include <rte_test.h>
 #include <bus_fslmc_driver.h>
 #include <dpaa2_hw_pvt.h>
+#include <dpaa2_hw_dpio.h>
 
 #include "dpaa2_eventdev.h"
 #include "dpaa2_eventdev_logs.h"
 
-#define MAX_PORTS 4
+#define MAX_PORTS 4U
 #define NUM_PACKETS (1 << 18)
 #define MAX_EVENTS  8
 #define DPAA2_TEST_RUN(setup, teardown, test) \
@@ -183,10 +186,19 @@ testsuite_setup(void)
 	return 0;
 }
 
-static void
+static int
 testsuite_teardown(void)
 {
-	rte_event_dev_close(evdev);
+	int ret;
+
+	if (failed || eventdev_test_mempool) {
+		DPAA2_EVENTDEV_ERR("Selftest cleanup incomplete; retaining event resources");
+		return -EBUSY;
+	}
+	ret = rte_event_dev_close(evdev);
+	if (ret)
+		DPAA2_EVENTDEV_ERR("Selftest event close failed: %d", ret);
+	return ret;
 }
 
 static void
@@ -195,7 +207,7 @@ devconf_set_default_sane_values(struct rte_event_dev_config *dev_conf,
 {
 	memset(dev_conf, 0, sizeof(struct rte_event_dev_config));
 	dev_conf->dequeue_timeout_ns = info->min_dequeue_timeout_ns;
-	dev_conf->nb_event_ports = info->max_event_ports;
+	dev_conf->nb_event_ports = 1;
 	dev_conf->nb_event_queues = info->max_event_queues;
 	dev_conf->nb_event_queue_flows = info->max_event_queue_flows;
 	dev_conf->nb_event_port_dequeue_depth =
@@ -212,23 +224,49 @@ enum {
 	TEST_EVENTDEV_SETUP_DEFAULT,
 	TEST_EVENTDEV_SETUP_PRIORITY,
 	TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT,
+	TEST_EVENTDEV_SETUP_REVERSE_PORTS,
 };
 
 static int
-_eventdev_setup(int mode)
+eventdev_link_consumers(uint32_t consumers)
+{
+	uint8_t queues[RTE_EVENT_MAX_QUEUES_PER_DEV];
+	uint8_t priorities[RTE_EVENT_MAX_QUEUES_PER_DEV];
+	uint32_t ports, queue_count, port;
+	int links;
+
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &ports), "Port count get failed");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_QUEUE_COUNT, &queue_count), "Queue count get failed");
+	RTE_TEST_ASSERT(consumers <= ports, "Too many consumer ports");
+	for (port = 0; port < ports; port++) {
+		links = rte_event_port_links_get(evdev, port, queues, priorities);
+		RTE_TEST_ASSERT(links >= 0, "Failed to get port links");
+		RTE_TEST_ASSERT_EQUAL(rte_event_port_unlink(evdev, port, NULL, 0),
+			links, "Failed to unlink port %u", port);
+	}
+	for (port = 0; port < consumers; port++)
+		RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, port, NULL, NULL, 0),
+			(int)queue_count, "Failed to link consumer port %u", port);
+	return 0;
+}
+
+static int
+_eventdev_setup(int mode, uint32_t ports)
 {
-	int i, ret;
+	int ret;
 	struct rte_event_dev_config dev_conf;
+	struct rte_event_queue_conf queue_conf;
 	struct rte_event_dev_info info;
 	const char *pool_name = "evdev_dpaa2_test_pool";
+	uint32_t port_count, queue_count, step, i, port_id;
 
 	/* Create and destroy pool for each test case to make it standalone */
 	eventdev_test_mempool = rte_pktmbuf_pool_create(pool_name,
-					MAX_EVENTS,
-					0 /*MBUF_CACHE_SIZE*/,
-					0,
-					512, /* Use very small mbufs */
-					rte_socket_id());
+		MAX_EVENTS, 0 /*MBUF_CACHE_SIZE*/,
+		0, 512, /* Use very small mbufs */
+		rte_socket_id());
 	if (!eventdev_test_mempool) {
 		dpaa2_evdev_err("ERROR creating mempool");
 		return -1;
@@ -241,21 +279,27 @@ _eventdev_setup(int mode)
 				info.max_num_events, MAX_EVENTS);
 
 	devconf_set_default_sane_values(&dev_conf, &info);
+	dev_conf.nb_event_ports = RTE_MIN(ports, info.max_event_ports);
+	if (mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS) {
+		dev_conf.nb_event_queues = RTE_MIN((uint32_t)info.max_event_queues, 2U);
+		if (dev_conf.nb_event_ports < 2 || dev_conf.nb_event_queues < 2) {
+			DPAA2_EVENTDEV_WARN("Port-order test requires two ports and queues");
+			return -ENOTSUP;
+		}
+	}
 	if (mode == TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT)
 		dev_conf.event_dev_cfg |= RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT;
 
 	ret = rte_event_dev_configure(evdev, &dev_conf);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to configure eventdev");
 
-	uint32_t queue_count;
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
-			    RTE_EVENT_DEV_ATTR_QUEUE_COUNT,
-			    &queue_count), "Queue count get failed");
+		RTE_EVENT_DEV_ATTR_QUEUE_COUNT, &queue_count),
+		"Queue count get failed");
 
 	if (mode == TEST_EVENTDEV_SETUP_PRIORITY) {
 		if (queue_count > 8) {
-			dpaa2_evdev_err(
-				"test expects the unique priority per queue");
+			dpaa2_evdev_err("test expects the unique priority per queue");
 			return -ENOTSUP;
 		}
 
@@ -263,40 +307,32 @@ _eventdev_setup(int mode)
 		 * RTE_EVENT_DEV_PRIORITY_HIGHEST to
 		 * RTE_EVENT_DEV_PRIORITY_LOWEST
 		 */
-		uint8_t step = (RTE_EVENT_DEV_PRIORITY_LOWEST + 1) /
-				queue_count;
-		for (i = 0; i < (int)queue_count; i++) {
-			struct rte_event_queue_conf queue_conf;
-
-			ret = rte_event_queue_default_conf_get(evdev, i,
-						&queue_conf);
-			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get def_conf%d",
-					i);
+		step = (RTE_EVENT_DEV_PRIORITY_LOWEST + 1) / queue_count;
+		for (i = 0; i < queue_count; i++) {
+			ret = rte_event_queue_default_conf_get(evdev, i, &queue_conf);
+			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get def_conf%d", i);
 			queue_conf.priority = i * step;
 			ret = rte_event_queue_setup(evdev, i, &queue_conf);
-			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d",
-					i);
+			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d", i);
 		}
 
 	} else {
 		/* Configure event queues with default priority */
-		for (i = 0; i < (int)queue_count; i++) {
+		for (i = 0; i < queue_count; i++) {
 			ret = rte_event_queue_setup(evdev, i, NULL);
-			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d",
-					i);
+			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d", i);
 		}
 	}
 	/* Configure event ports */
-	uint32_t port_count;
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
-				RTE_EVENT_DEV_ATTR_PORT_COUNT,
-				&port_count), "Port count get failed");
-	for (i = 0; i < (int)port_count; i++) {
-		ret = rte_event_port_setup(evdev, i, NULL);
-		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup port=%d", i);
-		ret = rte_event_port_link(evdev, i, NULL, NULL, 0);
-		RTE_TEST_ASSERT(ret >= 0, "Failed to link all queues port=%d",
-				i);
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &port_count),
+		"Port count get failed");
+	for (i = 0; i < port_count; i++) {
+		port_id = mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS ?
+			(port_count - i - 1) : i;
+
+		ret = rte_event_port_setup(evdev, port_id, NULL);
+		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup port=%d", port_id);
 	}
 
 	ret = rte_event_dev_start(evdev);
@@ -308,14 +344,265 @@ _eventdev_setup(int mode)
 static int
 eventdev_setup(void)
 {
-	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT);
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT, 1);
+}
+
+static int
+eventdev_setup_workers(void)
+{
+	uint32_t workers = RTE_MIN(MAX_PORTS, rte_lcore_count() - 1);
+
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT, RTE_MAX(workers, 1U));
+}
+
+static int
+eventdev_setup_ports(void)
+{
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT, MAX_PORTS);
+}
+
+static int
+eventdev_setup_pair(void)
+{
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_REVERSE_PORTS, 2);
+}
+
+static int
+eventdev_setup_reconfigure(void)
+{
+	struct rte_event_dev_info info;
+	int ret;
+
+	ret = rte_event_dev_info_get(evdev, &info);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get event port capacity");
+	if (info.max_event_ports < 2) {
+		DPAA2_EVENTDEV_WARN("Port reconfiguration test requires two local DPIOs");
+		return -ENOTSUP;
+	}
+	return eventdev_setup();
+}
+
+static int
+test_port_dpio_ownership(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_event_port *ev_port, *other;
+	uint32_t ports, i, j;
+
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &ports), "Port count get failed");
+	RTE_TEST_ASSERT_EQUAL(ports, 2, "Expected two event ports");
+	for (i = 0; i < ports; i++) {
+		ev_port = dev->data->ports[i];
+		RTE_TEST_ASSERT_NOT_NULL(ev_port, "Missing event port %u", i);
+		RTE_TEST_ASSERT_EQUAL(ev_port->port_id, i, "Logical port ID changed");
+		RTE_TEST_ASSERT_EQUAL(ev_port->owner_type, RTE_PROC_PRIMARY,
+			"Primary port has a foreign owner");
+		RTE_TEST_ASSERT_NOT_NULL(ev_port->dpio_dev, "Port %u has no DPIO", i);
+		for (j = 0; j < i; j++) {
+			other = dev->data->ports[j];
+			RTE_TEST_ASSERT(ev_port->dpio_dev != other->dpio_dev,
+				"Ports %u and %u share a DPIO", i, j);
+		}
+	}
+	return 0;
+}
+
+static int
+test_reconfigure_unsetup_port(void)
+{
+	struct rte_event_dev_config conf = rte_eventdevs[evdev].data->dev_conf;
+	int ret;
+
+	rte_event_dev_stop(evdev);
+	conf.nb_event_ports = 2;
+	ret = rte_event_dev_configure(evdev, &conf);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to add an unconfigured port");
+	conf.nb_event_ports = 1;
+	ret = rte_event_dev_configure(evdev, &conf);
+	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to release an unconfigured port");
+	return 0;
+}
+
+static int
+test_port_capacity(void)
+{
+	struct rte_event_dev_info info;
+	uint32_t ports, capacity;
+
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &ports), "Port count get failed");
+	capacity = dpaa2_dpio_get_available_count() + ports;
+	capacity = RTE_MIN(capacity, (uint32_t)RTE_EVENT_MAX_PORTS_PER_DEV);
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_info_get(evdev, &info),
+		"Failed to get event dev info");
+	RTE_TEST_ASSERT_EQUAL(info.max_event_ports, RTE_MIN(capacity, rte_lcore_count()),
+		"Port capacity includes unavailable DPIOs or excludes owned DPIOs");
+	RTE_TEST_ASSERT_EQUAL(ports, 1, "Single-consumer setup reserved extra DPIOs");
+	return 0;
+}
+
+static int
+test_unlink_failure_preserves_push(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_event_port *ev_port = dev->data->ports[0];
+	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[0].dpcon;
+	struct rte_event ev;
+	uint32_t saved_id;
+	uint16_t got;
+	uint8_t queue = 0;
+	bool saved_quiesced;
+	int enabled, before, after, ret;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1), "Failed to link test queues");
+	for (enabled = 0; enabled < 2; enabled++) {
+		if (enabled) {
+			got = rte_event_dequeue_burst(evdev, 0, &ev, 1, 0);
+			RTE_TEST_ASSERT_EQUAL(got, 0, "Unexpected event in unlink test");
+		}
+		qbman_swp_push_get(ev_port->dpio_dev->sw_portal,
+			ev_port->channel_index[queue], &before);
+		RTE_TEST_ASSERT_EQUAL(before, enabled, "Unexpected initial push state");
+		/* Reject the MC command without altering the registered channel. */
+		saved_id = dpcon->dpcon_id;
+		dpcon->dpcon_id = UINT32_MAX;
+		ret = rte_event_port_unlink(evdev, 0, &queue, 1);
+		dpcon->dpcon_id = saved_id;
+		qbman_swp_push_get(ev_port->dpio_dev->sw_portal,
+			ev_port->channel_index[queue], &after);
+		RTE_TEST_ASSERT_EQUAL(ret, 0, "Invalid DPCON unlink did not fail");
+		RTE_TEST_ASSERT_EQUAL(after, before, "Failed unlink changed portal push state");
+		RTE_TEST_ASSERT_EQUAL(ev_port->push_enabled, enabled,
+			"Failed unlink changed the software push state");
+	}
+	/* A remote process may stop the device before this process changes links. */
+	saved_quiesced = priv->quiesced;
+	priv->quiesced = true;
+	saved_id = dpcon->dpcon_id;
+	dpcon->dpcon_id = UINT32_MAX;
+	ret = rte_event_port_unlink(evdev, 0, &queue, 1);
+	dpcon->dpcon_id = saved_id;
+	priv->quiesced = saved_quiesced;
+	qbman_swp_push_get(ev_port->dpio_dev->sw_portal,
+		ev_port->channel_index[queue], &after);
+	RTE_TEST_ASSERT_EQUAL(ret, 0, "Invalid stopped-device unlink did not fail");
+	RTE_TEST_ASSERT_EQUAL(after, 0, "Stopped-device unlink re-enabled push");
+	RTE_TEST_ASSERT(!ev_port->push_enabled, "Stopped-device push state is inconsistent");
+	got = rte_event_dequeue_burst(evdev, 0, &ev, 1, 0);
+
+	RTE_TEST_ASSERT_EQUAL(got, 0, "Unexpected event after unlink failure");
+	qbman_swp_push_get(ev_port->dpio_dev->sw_portal,
+		ev_port->channel_index[queue], &after);
+	RTE_TEST_ASSERT_EQUAL(after, 1, "Dequeue did not re-enable the local portal");
+	return 0;
+}
+
+static int
+test_secondary_process_evports(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	struct dpaa2_dpio_dev *per_lcore, *config_dpio, *local_dpio, *reused_dpio;
+	struct rte_event_dev_info info;
+	struct dpaa2_event_port *ev_port, *runtime;
+	pid_t pid = getpid();
+	struct rte_event release = {
+		.op = RTE_EVENT_OP_RELEASE,
+		.sched_type = RTE_SCHED_TYPE_PARALLEL,
+	};
+	uint32_t ports, limit, checked = 0, slot, matches;
+	uint8_t port_id;
+	uint16_t accepted;
+	bool configured, foreign;
+
+	per_lcore = DPAA2_PER_LCORE_DPIO;
+
+	if (!dev->data->dev_started || priv->quiesced) {
+		DPAA2_EVENTDEV_WARN("Secondary ev_port selftest requires a started primary device");
+		return -ENOTSUP;
+	}
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
+		RTE_EVENT_DEV_ATTR_PORT_COUNT, &ports), "Failed to get event port count");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_info_get(evdev, &info),
+		"Failed to get secondary event capabilities");
+	limit = RTE_MIN((uint32_t)info.max_event_ports, 2U);
+	for (port_id = 0; port_id < ports && checked < limit; port_id++) {
+		ev_port = dev->data->ports[port_id];
+		if (!ev_port)
+			continue;
+		local_dpio = NULL;
+		reused_dpio = NULL;
+		matches = 0;
+		configured = false;
+		config_dpio = ev_port->dpio_dev;
+		foreign = ev_port->owner_type != RTE_PROC_SECONDARY || ev_port->owner_pid != pid;
+		accepted = rte_event_enqueue_burst(evdev, port_id, &release, 1);
+		if (!accepted && (rte_errno == ENODEV || rte_errno == ENOSPC))
+			break;
+		RTE_TEST_ASSERT_EQUAL(accepted, 1, "Process-local DPIO allocation failed");
+		RTE_TEST_ASSERT(per_lcore == DPAA2_PER_LCORE_DPIO,
+			"Event port changed the per-lcore DPIO");
+		rte_spinlock_lock(&priv->ports_lock);
+		for (slot = 0; slot < priv->ports_capacity; slot++) {
+			runtime = priv->ev_ports[slot];
+			if (runtime == ev_port)
+				configured = true;
+			if (runtime && runtime->port_id == port_id &&
+				runtime->owner_type == RTE_PROC_SECONDARY &&
+				runtime->owner_pid == pid) {
+				matches++;
+				local_dpio = runtime->dpio_dev;
+			}
+		}
+		rte_spinlock_unlock(&priv->ports_lock);
+		RTE_TEST_ASSERT(configured, "Logical port lost its shared configuration slot");
+		RTE_TEST_ASSERT_EQUAL(matches, 1, "Expected exactly one local runtime slot");
+		RTE_TEST_ASSERT_NOT_NULL(local_dpio, "Local event port has no DPIO");
+		if (foreign) {
+			RTE_TEST_ASSERT(ev_port->dpio_dev == config_dpio,
+				"Secondary overwrote another process's DPIO");
+			RTE_TEST_ASSERT(local_dpio != config_dpio,
+				"Same port ID reused another process's DPIO");
+		}
+		accepted = rte_event_enqueue_burst(evdev, port_id, &release, 1);
+		RTE_TEST_ASSERT_EQUAL(accepted, 1, "Cached process-local DPIO lookup failed");
+		matches = 0;
+		rte_spinlock_lock(&priv->ports_lock);
+		for (slot = 0; slot < priv->ports_capacity; slot++) {
+			runtime = priv->ev_ports[slot];
+			if (runtime && runtime->port_id == port_id &&
+				runtime->owner_type == RTE_PROC_SECONDARY &&
+				runtime->owner_pid == pid) {
+				matches++;
+				reused_dpio = runtime->dpio_dev;
+			}
+		}
+		rte_spinlock_unlock(&priv->ports_lock);
+		RTE_TEST_ASSERT_EQUAL(matches, 1, "Repeated access changed the runtime count");
+		RTE_TEST_ASSERT(reused_dpio == local_dpio,
+			"Repeated access did not reuse the DPIO");
+		checked++;
+	}
+	if (!checked) {
+		DPAA2_EVENTDEV_WARN("No local DPIO available for secondary ev_port selftest");
+		return -ENOTSUP;
+	}
+	DPAA2_EVENTDEV_INFO("Secondary ev_port selftest passed for %u ports", checked);
+	return 0;
 }
 
 static void
 eventdev_teardown(void)
 {
+	if (failed) {
+		DPAA2_EVENTDEV_ERR("Selftest failed before drain completed");
+		return;
+	}
 	rte_event_dev_stop(evdev);
 	rte_mempool_free(eventdev_test_mempool);
+	eventdev_test_mempool = NULL;
 }
 
 static void
@@ -414,6 +701,78 @@ generate_random_events(const unsigned int total_events)
 	return ret;
 }
 
+static int
+test_atomic_cpu_context(void)
+{
+	struct dpaa2_event_port *ev_port = rte_eventdevs[evdev].data->ports[0];
+	struct rte_event ev = {
+		.event_type = RTE_EVENT_TYPE_CPU,
+		.op = RTE_EVENT_OP_NEW,
+		.sched_type = RTE_SCHED_TYPE_ATOMIC,
+		.queue_id = 0,
+		.u64 = UINT64_C(0x12345678),
+	};
+	struct rte_event new_event;
+	uint64_t deadline;
+	uint16_t received;
+	uint8_t held_index;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
+		"Failed to configure the CPU event consumer");
+	received = rte_event_enqueue_burst(evdev, 0, &ev, 1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "Failed to inject a CPU event");
+	deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+	do {
+		received = rte_event_dequeue_burst(evdev, 0, &ev, 1, 0);
+		if (received || rte_get_timer_cycles() >= deadline)
+			break;
+	} while (1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "CPU event dequeue timed out");
+	RTE_TEST_ASSERT_EQUAL(ev.u64, UINT64_C(0x12345678), "CPU event payload changed");
+	RTE_TEST_ASSERT(ev.impl_opaque, "Missing atomic event context");
+	ev.op = RTE_EVENT_OP_FORWARD;
+	received = rte_event_enqueue_burst(evdev, 0, &ev, 1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "CPU atomic forward failed");
+	deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+	do {
+		received = rte_event_dequeue_burst(evdev, 0, &ev, 1, 0);
+		if (received || rte_get_timer_cycles() >= deadline)
+			break;
+	} while (1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "Forwarded CPU event dequeue timed out");
+	RTE_TEST_ASSERT_EQUAL(ev.u64, UINT64_C(0x12345678), "Forward changed the CPU payload");
+	RTE_TEST_ASSERT(ev.impl_opaque, "Forwarded event has no atomic context");
+	held_index = ev.impl_opaque - 1;
+	RTE_TEST_ASSERT(held_index < RTE_DIM(ev_port->dpio_dev->dpaa2_held_bufs.mbuf),
+		"Atomic event returned an invalid token");
+	new_event = ev;
+	new_event.op = RTE_EVENT_OP_NEW;
+	new_event.sched_type = RTE_SCHED_TYPE_PARALLEL;
+	received = rte_event_enqueue_burst(evdev, 0, &new_event, 1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "Failed to inject NEW event with a context token");
+	RTE_TEST_ASSERT(ev_port->dpio_dev->dpaa2_held_bufs.dqrr_held &
+		(UINT64_C(1) << held_index), "NEW event released an existing atomic context");
+	ev.op = RTE_EVENT_OP_RELEASE;
+	ev.event_type = RTE_EVENT_TYPE_CRYPTODEV;
+	ev.queue_id = UINT8_MAX;
+	ev.sched_type = RTE_SCHED_TYPE_PARALLEL;
+	ev.event_ptr = NULL;
+	received = rte_event_enqueue_burst(evdev, 0, &ev, 1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "Payload-independent release failed");
+	RTE_TEST_ASSERT(!(ev_port->dpio_dev->dpaa2_held_bufs.dqrr_held &
+		(UINT64_C(1) << held_index)), "Release did not retire the atomic context");
+	deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+	do {
+		received = rte_event_dequeue_burst(evdev, 0, &ev, 1, 0);
+		if (received || rte_get_timer_cycles() >= deadline)
+			break;
+	} while (1);
+	RTE_TEST_ASSERT_EQUAL(received, 1, "Parallel CPU event dequeue timed out");
+	RTE_TEST_ASSERT_EQUAL(ev.u64, UINT64_C(0x12345678), "NEW event payload changed");
+	RTE_TEST_ASSERT_EQUAL(ev.impl_opaque, 0, "Parallel event retained atomic context");
+	return 0;
+}
+
 
 static int
 validate_event(struct rte_event *ev)
@@ -499,6 +858,8 @@ test_simple_enqdeq(uint8_t sched_type)
 {
 	int ret;
 
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
+		"Failed to configure the simple event consumer");
 	ret = inject_events(0 /*flow_id */,
 				RTE_EVENT_TYPE_CPU /* event_type */,
 				0 /* sub_event_type */,
@@ -534,6 +895,8 @@ test_multi_queue_enq_single_port_deq(void)
 {
 	int ret;
 
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
+		"Failed to configure the multi-queue consumer");
 	ret = generate_random_events(MAX_EVENTS);
 	if (ret)
 		return -1;
@@ -665,10 +1028,6 @@ test_multi_queue_enq_multi_port_deq(void)
 	uint32_t nr_ports;
 	int ret;
 
-	ret = generate_random_events(total_events);
-	if (ret)
-		return -1;
-
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 				RTE_EVENT_DEV_ATTR_PORT_COUNT,
 				&nr_ports), "Port count get failed");
@@ -680,13 +1039,19 @@ test_multi_queue_enq_multi_port_deq(void)
 		return 0;
 	}
 
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(nr_ports),
+		"Failed to configure worker ports");
+	ret = generate_random_events(total_events);
+	if (ret)
+		return ret;
+
 	return launch_workers_and_wait(worker_multi_port_fn,
 					worker_multi_port_fn, total_events,
 					nr_ports, 0xff /* invalid */);
 }
 
-static
-void flush(uint8_t dev_id, struct rte_event event, void *arg)
+static void
+dpaa2_test_stop_flush_cb(uint8_t dev_id, struct rte_event event, void *arg)
 {
 	unsigned int *count = arg;
 
@@ -697,25 +1062,49 @@ void flush(uint8_t dev_id, struct rte_event event, void *arg)
 }
 
 static int
-test_dev_stop_flush(void)
+test_stop_restart_preserves_events(void)
 {
-	unsigned int total_events = MAX_EVENTS, count = 0;
-	int ret;
-
-	ret = generate_random_events(total_events);
-	if (ret)
-		return -1;
-
-	ret = rte_event_dev_stop_flush_callback_register(evdev, flush, &count);
-	if (ret)
-		return -2;
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct dpaa2_event_port *ev_port = dev->data->ports[0];
+	struct dpaa2_dpio_dev *dpio = ev_port->dpio_dev;
+	struct rte_event event = {
+		.event_type = RTE_EVENT_TYPE_CPU,
+		.op = RTE_EVENT_OP_NEW,
+		.sched_type = RTE_SCHED_TYPE_PARALLEL,
+		.queue_id = 0,
+		.u64 = UINT64_C(0x1234abcd),
+	}, received = {0};
+	uint64_t deadline;
+	unsigned int count = 0;
+	uint16_t got = 0;
+	int ret, cleanup_ret;
+
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
+		"Failed to configure the restart consumer");
+	got = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+	RTE_TEST_ASSERT_EQUAL(got, 0, "Unexpected event before stop/restart");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_stop_flush_callback_register(evdev,
+		dpaa2_test_stop_flush_cb, &count), "Failed to register restart callback");
+	ret = rte_event_enqueue_burst(evdev, 0, &event, 1);
+	if (ret != 1) {
+		cleanup_ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+		RTE_TEST_ASSERT_SUCCESS(cleanup_ret, "Failed to unregister stop callback");
+		RTE_TEST_ASSERT_EQUAL(ret, 1, "Failed to inject restart event");
+	}
 	rte_event_dev_stop(evdev);
-	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
-	if (ret)
-		return -3;
-	RTE_TEST_ASSERT_EQUAL(total_events, count,
-				"count mismatch total_events=%d count=%d",
-				total_events, count);
+	ret = rte_event_dev_start(evdev);
+	if (!ret) {
+		deadline = rte_get_timer_cycles() + rte_get_timer_hz();
+		while (!got && rte_get_timer_cycles() < deadline)
+			got = rte_event_dequeue_burst(evdev, 0, &received, 1, 0);
+	}
+	cleanup_ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
+	RTE_TEST_ASSERT_SUCCESS(cleanup_ret, "Failed to unregister stop callback");
+	RTE_TEST_ASSERT_SUCCESS(ret, "Event device restart failed");
+	RTE_TEST_ASSERT_EQUAL(count, 0, "Stop invoked the registered callback");
+	RTE_TEST_ASSERT_EQUAL(got, 1, "Stop/restart lost the queued event");
+	RTE_TEST_ASSERT_EQUAL(received.u64, event.u64, "Restart payload changed");
+	RTE_TEST_ASSERT_EQUAL(ev_port->dpio_dev, dpio, "Stop/restart changed the DPIO");
 	return 0;
 }
 
@@ -879,6 +1268,8 @@ test_queue_to_port_multi_link(void)
 static void dpaa2_test_run(int (*setup)(void), void (*tdown)(void),
 		int (*test)(void), const char *name)
 {
+	if (failed)
+		return;
 	if (setup() < 0) {
 		DPAA2_EVENTDEV_INFO("Error setting up test %s", name);
 		unsupported++;
@@ -899,25 +1290,43 @@ static void dpaa2_test_run(int (*setup)(void), void (*tdown)(void),
 int
 test_eventdev_dpaa2(void)
 {
-	testsuite_setup();
+	struct dpaa2_eventdev *priv;
+	int ret;
 
+	ret = testsuite_setup();
+	if (ret)
+		return ret;
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return test_secondary_process_evports();
+	priv = rte_eventdevs[evdev].data->dev_private;
+	if (rte_atomic_load_explicit(&priv->multiprocess, rte_memory_order_acquire)) {
+		DPAA2_EVENTDEV_WARN("No primary instance without secondary users");
+		return -ENOTSUP;
+	}
+
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
+	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_teardown, test_port_dpio_ownership);
+	DPAA2_TEST_RUN(eventdev_setup_reconfigure, eventdev_teardown,
+			test_reconfigure_unsetup_port);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_unlink_failure_preserves_push);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_stop_restart_preserves_events);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_atomic_seq_metadata);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_event_priority_mapping);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_atomic_cpu_context);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_simple_enqdeq_atomic);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_simple_enqdeq_parallel);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_multi_queue_enq_single_port_deq);
-	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
-			test_dev_stop_flush);
-	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+	DPAA2_TEST_RUN(eventdev_setup_workers, eventdev_teardown,
 			test_multi_queue_enq_multi_port_deq);
-	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+	DPAA2_TEST_RUN(eventdev_setup_ports, eventdev_teardown,
 			test_queue_to_port_single_link);
-	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_teardown,
 			test_queue_to_port_multi_link);
 
 	DPAA2_EVENTDEV_INFO("Total tests   : %d", total);
@@ -925,10 +1334,10 @@ test_eventdev_dpaa2(void)
 	DPAA2_EVENTDEV_INFO("Failed        : %d", failed);
 	DPAA2_EVENTDEV_INFO("Not supported : %d", unsupported);
 
-	testsuite_teardown();
+	ret = testsuite_teardown();
 
 	if (failed)
 		return -1;
 
-	return 0;
+	return ret;
 }
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 829292a11f..5649a01a7d 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1353,6 +1353,7 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	dpaa2_dq_atomic_save(dq, ev->mbuf, dpio_dev);
+	ev->impl_opaque = qbman_get_dqrr_idx(dq) + 1;
 }
 
 void __rte_hot
-- 
2.43.0


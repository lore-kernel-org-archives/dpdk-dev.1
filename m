Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E39B606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=guAnjq6B
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2457E42EE5;
	Thu, 10 Dec 2026 13:30:34 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 6137A42DD1
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:07 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 32C5060004A0;
 Thu, 10 Dec 2026 13:30:07 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfBHI2GeDKuv; Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 1E69860004A5;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 1E69860004A5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905804;
 bh=C/WvCF51MEuykOaealPRVT3ryj1Appkx0f0xNPE61gw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=guAnjq6Bor5ZWP8IcE3vOR7P46umgp+P6iWVrw+b9onuK4QrMUMizq1ePWRLRlfBS
 QbinaGswUicO9a2oRMJlxGDNVHjxYbjDf8pua+jJ7gI+9OBpQtM9BVRTy9sKjbt+1d
 UCYR7gW+BwA8uaSMHF7dTGS4dIIF1vzszNqN7g4wM5b+vjkBLfXuGOxQndOQ733xCH
 vAmi0VoPzlHd7DbH4Uf+i0+bWi4o4wCjmVmX7AEHNT3GSTErz3KvLLD3gTCBBg7D5g
 Xqo9eDjlLjqFzELKlvvaW2i5Q43e9F0mD1E9gCxYgFi/9Z+UWvSUR+WwFLW2uH51mC
 Mf4Ze8LurVAqg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 9894D180022C;
 Thu, 10 Dec 2026 20:30:03 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 46/60] drivers: add standalone DPAA2 DPCON Rx scheduler
Date: Thu, 10 Dec 2026 17:59:27 +0530
Message-ID: <20261210122942.1609436-47-prashant.gupta_3@nxp.com>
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

Add experimental APIs to aggregate up to 64 configured ethdev Rx queues
onto a dedicated DPCON without configuring an event device.

Support plain and prefetch receive modes with on-demand per-lcore
dequeue storage. Bound hardware pulls and returned packet counts, and
retain unconsumed prefetch results across variable-sized bursts.

Reuse existing single-buffer and scatter-gather Rx conversion through
an internal helper, preserving FLC offloads, timestamps and statistics.
Map event and DPCON priorities without division by the event priority.

Reject queues with an existing scheduling destination. Queues may be
added before or after start.

On destroy, stop callers and attached ethdev ports first, then drain
remaining hardware Rx queues before disabling DPCON and releasing
scheduler resources. Consuming prefetched results alone does not ensure
the hardware channel is empty.

Use non-prefetching active-channel pulls for drain, respect portal
max pull size, and cap each destroy attempt to 1000 drain bursts with
up to 1000 busy retries per pull submission. Return -EAGAIN when the
drain burst limit is reached without confirming an empty channel.

Preserve retryable teardown by retaining handle/resources on drain or
detach failure. Normal receive paths are unchanged.

Update API comments and user documentation to describe destroy drain
behavior and retry requirements.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst                     |  31 ++
 doc/guides/rel_notes/release_27_03.rst        |   5 +
 drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c     |  25 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |   2 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  22 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |   2 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c |  20 +-
 drivers/event/dpaa2/dpaa2_scheduler.c         | 426 ++++++++++++++++++
 drivers/event/dpaa2/meson.build               |   3 +-
 drivers/net/dpaa2/dpaa2_ethdev.c              | 135 ++++--
 drivers/net/dpaa2/dpaa2_ethdev.h              |  15 +
 drivers/net/dpaa2/dpaa2_rxtx.c                |  21 +
 drivers/net/dpaa2/rte_pmd_dpaa2.h             |  95 ++++
 13 files changed, 753 insertions(+), 49 deletions(-)
 create mode 100644 drivers/event/dpaa2/dpaa2_scheduler.c

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 72fab138b8..7c6bb6dfb8 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -804,6 +804,37 @@ release or device enable (start or link up). Enable fails if recovery cannot
 complete. Event-bound queues must be detached before pending release can
 finish, and cannot be reattached until release succeeds.
 
+.. _dpaa2_standalone_rx_scheduler:
+
+Standalone Rx scheduler
+-----------------------
+
+The experimental ``rte_dpaa2_scheduler_*`` APIs in ``rte_pmd_dpaa2.h``
+aggregate up to 64 configured DPAA2 Rx queues onto a dedicated DPCON without
+configuring an event device. The DPAA2 event driver must be built and linked
+or loaded because it implements these APIs.
+
+Initialize a handle with ``rte_dpaa2_scheduler_init(mode)`` using
+``RTE_DPAA2_SCH_PULL`` for plain receive or ``RTE_DPAA2_SCH_PREFETCH_PULL``
+for prefetch. Add queues with priorities from zero (highest) through
+``rte_dpaa2_scheduler_max_prio(handle)`` inclusive,
+before or after start. Starting an empty scheduler is allowed; an add failure
+leaves existing queues attached. Start before receiving, and retry start or
+destroy the handle if start fails.
+
+Serialize all calls on a handle. Control operations run in the primary process;
+receive runs on a registered EAL lcore in that process. Attached queues must not
+be polled directly, released, reconfigured or closed until destruction succeeds.
+Queues assigned to eventdev, another scheduler or Rx interrupts cannot be added.
+
+Stop receive callers and attached ethdev ports before destroying the handle.
+Destroy frees buffered packets, drains hardware queues without prefetch, and
+restores destinations before releasing resources. On failure, retain the handle
+and retry destroy only; a drain burst-limit failure returns ``-EAGAIN``.
+
+Both receive modes return at most the requested packet count. Excess prefetched
+results are retained for later calls; a zero-sized request issues no pull.
+
 Transmit queue mapping
 ----------------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 2d99e66982..93869779ea 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -63,6 +63,11 @@ New Features
 
 * **Updated NXP DPAA2 event driver.**
 
+  Added experimental standalone DPCON Rx scheduling for up to 64 configured
+  ethdev Rx queues without an event device, with plain or prefetch receive modes.
+  Failed destruction retains the handle and resources for retry.
+  See :ref:`dpaa2_standalone_rx_scheduler`.
+
   Added optional serialized event-port access through
   ``RTE_DPAA2_EVENT_PORT_CFG_ATOMIC`` for enqueue, dequeue and Tx adapter calls.
   Disabled by default; applications must otherwise serialize port access.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c
index eff8bc2445..400fb35c46 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
- *   Copyright 2017, 2020, 2023 NXP
+ *   Copyright 2017, 2020, 2023, 2026 NXP
  *
  */
 
@@ -121,6 +121,29 @@ void rte_dpaa2_free_dpcon_dev(struct dpaa2_dpcon_dev *dpcon)
 	}
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpcon_start)
+int32_t rte_dpaa2_dpcon_start(struct dpaa2_dpcon_dev *dpcon_dev)
+{
+	int32_t ret;
+
+	ret = dpcon_enable(&dpcon_dev->dpcon, CMD_PRI_LOW, dpcon_dev->token);
+	if (ret)
+		DPAA2_BUS_ERR("Failed(%d) to enable dpcon.%d", ret, dpcon_dev->dpcon_id);
+
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpcon_stop)
+int32_t rte_dpaa2_dpcon_stop(struct dpaa2_dpcon_dev *dpcon_dev)
+{
+	int32_t ret;
+
+	ret = dpcon_disable(&dpcon_dev->dpcon, CMD_PRI_LOW, dpcon_dev->token);
+	if (ret)
+		DPAA2_BUS_ERR("Failed(%d) to disable dpcon.%d", ret, dpcon_dev->dpcon_id);
+
+	return ret;
+}
 
 static void
 rte_dpaa2_close_dpcon_device(int object_id)
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 23154076e1..2844a29257 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -773,6 +773,8 @@ dpaa2_alloc_dq_storage(struct queue_storage_info_t *q_storage)
 			RTE_CACHE_LINE_SIZE);
 		if (!q_storage->dq_storage[i])
 			goto fail;
+		q_storage->iova_dq_storage[i] =
+			DPAA2_VADDR_TO_IOVA(q_storage->dq_storage[i]);
 	}
 	return 0;
 fail:
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 5965b37256..62fd687bd8 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -251,6 +251,7 @@ struct dpaa2_dpbp_dev {
 
 struct queue_storage_info_t {
 	struct qbman_result *dq_storage[NUM_DQS_PER_QUEUE];
+	uint64_t iova_dq_storage[NUM_DQS_PER_QUEUE];
 	struct qbman_result *active_dqs;
 	uint8_t active_dpio_id;
 	uint8_t toggle;
@@ -287,10 +288,21 @@ dpaa2_event_header_set_from_ctx(const struct dpaa2_event_ctx *ctx, struct rte_ev
 }
 
 static __rte_always_inline uint8_t
-dpaa2_event_priority(uint8_t priority, uint8_t num_priorities)
+dpaa2_event_priority(uint8_t priority, uint8_t num_priorities,
+	bool dpcon_to_ev)
 {
-	return (uint32_t)priority * num_priorities /
-		(RTE_EVENT_DEV_PRIORITY_LOWEST + 1U);
+	const uint32_t event_priorities = RTE_EVENT_DEV_PRIORITY_LOWEST + 1U;
+	uint32_t scaled_priority, result;
+
+	if (!dpcon_to_ev)
+		return (uint32_t)priority * num_priorities / event_priorities;
+
+	scaled_priority = (uint32_t)priority * event_priorities;
+	result = scaled_priority / num_priorities;
+	if (scaled_priority % num_priorities)
+		result++;
+
+	return result;
 }
 
 struct __rte_cache_aligned dpaa2_queue {
@@ -426,6 +438,10 @@ __rte_internal
 struct dpaa2_dpcon_dev *rte_dpaa2_alloc_dpcon_dev(void);
 __rte_internal
 void rte_dpaa2_free_dpcon_dev(struct dpaa2_dpcon_dev *dpcon);
+__rte_internal
+int32_t rte_dpaa2_dpcon_start(struct dpaa2_dpcon_dev *dpcon_dev);
+__rte_internal
+int32_t rte_dpaa2_dpcon_stop(struct dpaa2_dpcon_dev *dpcon_dev);
 
 /* Refer to Table 7-3 in SEC BG */
 #define QBMAN_FLE_WORD4_FMT_SBF 0x0    /* Single buffer frame */
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index e0df3c8c06..e4dfd2d9d7 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4298,7 +4298,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	else
 		return -EINVAL;
 
-	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities);
+	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities, false);
 
 	memcpy(&ctx->ev, event, sizeof(ctx->ev));
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 954d000640..54ac102172 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -133,7 +133,7 @@ test_event_priority_mapping(void)
 	for (levels = 1; levels <= 8; levels++) {
 		previous = 0;
 		for (priority = 0; priority <= RTE_EVENT_DEV_PRIORITY_LOWEST; priority++) {
-			mapped = dpaa2_event_priority((uint8_t)priority, levels);
+			mapped = dpaa2_event_priority((uint8_t)priority, levels, false);
 			RTE_TEST_ASSERT(mapped < levels,
 				"Priority %u exceeds %u levels", priority, levels);
 			RTE_TEST_ASSERT(mapped >= previous,
@@ -141,15 +141,20 @@ test_event_priority_mapping(void)
 			previous = mapped;
 		}
 		RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(RTE_EVENT_DEV_PRIORITY_HIGHEST,
-			levels), 0, "Highest priority mapped incorrectly");
+			levels, false), 0, "Highest priority mapped incorrectly");
 		RTE_TEST_ASSERT_EQUAL(previous, levels - 1,
 			"Lowest priority mapped incorrectly");
+		for (priority = 0; priority < levels; priority++) {
+			mapped = dpaa2_event_priority((uint8_t)priority, levels, true);
+			RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(mapped, levels, false),
+				priority, "Scheduler priority round trip failed");
+		}
 	}
-	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(31, 8), 0,
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(31, 8, false), 0,
 		"First priority bucket ended early");
-	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(32, 8), 1,
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(32, 8, false), 1,
 		"Second priority bucket started late");
-	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(RTE_EVENT_DEV_PRIORITY_NORMAL, 8), 4,
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(RTE_EVENT_DEV_PRIORITY_NORMAL, 8, false), 4,
 		"Normal priority mapped incorrectly");
 	return 0;
 }
@@ -271,6 +276,11 @@ test_native_binding_owners(void)
 	RTE_TEST_ASSERT_EQUAL(eth_remaining, 1, "Stale Rx deletion lost its port accounting");
 	RTE_TEST_ASSERT_EQUAL(dpaa2_eth_eventq_attach(&eth_dev, 0, priv->evq_info[0].dpcon,
 		&rx_conf, dev->data), -EBUSY, "Duplicate Rx destination was accepted");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eth_scheduler_attach(&eth_dev, 0,
+		priv->evq_info[0].dpcon, &rx_conf), -EBUSY,
+		"Scheduler accepted an eventdev-owned Rx queue");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_eth_scheduler_detach(&rxq), -EINVAL,
+		"Scheduler detached an eventdev-owned Rx queue");
 	RTE_TEST_ASSERT_EQUAL(dpaa2_sec_eventq_attach(&crypto_dev, 0,
 		priv->evq_info[0].dpcon, &rx_conf.ev, dev->data), -EBUSY,
 		"Duplicate crypto destination was accepted");
diff --git a/drivers/event/dpaa2/dpaa2_scheduler.c b/drivers/event/dpaa2/dpaa2_scheduler.c
new file mode 100644
index 0000000000..e4648777e2
--- /dev/null
+++ b/drivers/event/dpaa2/dpaa2_scheduler.c
@@ -0,0 +1,426 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 NXP
+ */
+
+#include <errno.h>
+#include <string.h>
+
+#include <rte_eal.h>
+#include <rte_errno.h>
+#include <rte_malloc.h>
+#include <rte_mbuf.h>
+#include <rte_lcore.h>
+#include <rte_log.h>
+#include <rte_pause.h>
+#include <eal_export.h>
+#include <ethdev_driver.h>
+#include <rte_event_eth_rx_adapter.h>
+
+#include <bus_fslmc_driver.h>
+#include <portal/dpaa2_hw_pvt.h>
+#include <dpaa2_hw_dpio.h>
+#include "dpaa2_ethdev.h"
+#include "dpaa2_eventdev_logs.h"
+#include "rte_pmd_dpaa2.h"
+
+#define DPAA2_SCH_PORT_QUEUE_MAX_NUM 64
+#define DPAA2_SCH_DRAIN_MAX_BURSTS 1000
+#define DPAA2_SCH_DRAIN_PULL_RETRIES 1000
+
+struct dpaa2_sch_dev {
+	struct dpaa2_dpcon_dev *dpcon_dev;
+	struct dpaa2_queue *port_queue[DPAA2_SCH_PORT_QUEUE_MAX_NUM];
+	uint16_t port_queue_num;
+	struct queue_storage_info_t q_storage[RTE_MAX_LCORE];
+	uint16_t next_result[RTE_MAX_LCORE];
+	uint32_t rx_lcore;
+	bool prefetch;
+	bool started;
+	bool destroying;
+};
+
+#define dpaa2_scheduler_error(error, ...) \
+({ \
+	int scheduler_error_code = (error); \
+	DPAA2_EVENTDEV_ERR(__VA_ARGS__); \
+	rte_errno = scheduler_error_code; \
+	-scheduler_error_code; \
+})
+
+static void
+dpaa2_scheduler_pull(struct dpaa2_sch_dev *sch_dev,
+	struct queue_storage_info_t *storage, uint16_t count)
+{
+	struct dpaa2_dpio_dev *dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	struct qbman_swp *swp = DPAA2_PER_LCORE_ETHRX_PORTAL;
+	struct qbman_pull_desc desc;
+	struct qbman_result *active;
+
+	if (check_swp_active_dqs(dpio->index)) {
+		active = get_swp_active_dqs(dpio->index);
+		while (!qbman_check_command_complete(active))
+			rte_pause();
+		clear_swp_active_dqs(dpio->index);
+	}
+	storage->toggle ^= 1;
+	active = storage->dq_storage[storage->toggle];
+	qbman_pull_desc_clear(&desc);
+	qbman_pull_desc_set_numframes(&desc, count);
+	qbman_pull_desc_set_channel(&desc, sch_dev->dpcon_dev->qbman_ch_id,
+		qbman_pull_type_prio);
+	qbman_pull_desc_set_storage(&desc, active,
+		storage->iova_dq_storage[storage->toggle], 1);
+	while (qbman_swp_pull(swp, &desc))
+		rte_pause();
+	storage->active_dqs = active;
+	storage->active_dpio_id = dpio->index;
+	set_swp_active_dqs(dpio->index, active);
+}
+
+static uint16_t
+dpaa2_scheduler_consume(struct dpaa2_sch_dev *sch_dev, unsigned int lcore,
+	struct rte_mbuf **mbufs, uint16_t count)
+{
+	struct queue_storage_info_t *storage = &sch_dev->q_storage[lcore];
+	struct qbman_result *result = storage->active_dqs;
+	struct dpaa2_event_ctx *ev_ctx;
+	struct dpaa2_queue *rxq;
+	struct rte_mbuf *m;
+	uint16_t received = 0;
+	bool complete;
+
+	if (!result)
+		return 0;
+	if (!sch_dev->next_result[lcore]) {
+		while (!qbman_check_command_complete(result))
+			rte_pause();
+		if (get_swp_active_dqs(storage->active_dpio_id) == result)
+			clear_swp_active_dqs(storage->active_dpio_id);
+	}
+	result += sch_dev->next_result[lcore];
+	do {
+		while (!qbman_check_new_result(result))
+			rte_pause();
+		complete = qbman_result_DQ_is_pull_complete(result);
+		if (qbman_result_DQ_flags(result) & QBMAN_DQ_STAT_VALIDFRAME) {
+			ev_ctx = (void *)qbman_result_DQ_fqd_ctx(result);
+			rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
+			m = dpaa2_dev_rx_fd_to_mbuf(rxq, qbman_result_DQ_fd(result));
+			if (mbufs)
+				mbufs[received] = m;
+			else
+				rte_pktmbuf_free(m);
+			received++;
+		}
+		result++;
+		sch_dev->next_result[lcore]++;
+		if (complete) {
+			storage->active_dqs = NULL;
+			sch_dev->next_result[lcore] = 0;
+		}
+	} while (!complete && received < count);
+	return received;
+}
+
+static int
+dpaa2_scheduler_drain_pull(struct dpaa2_sch_dev *sch_dev,
+	struct queue_storage_info_t *storage, struct dpaa2_dpio_dev *dpio)
+{
+	struct qbman_pull_desc desc;
+	struct qbman_result *active;
+	uint32_t retry;
+	int ret;
+
+	if (check_swp_active_dqs(dpio->index)) {
+		active = get_swp_active_dqs(dpio->index);
+		while (!qbman_check_command_complete(active))
+			rte_pause();
+		clear_swp_active_dqs(dpio->index);
+	}
+	storage->toggle ^= 1;
+	active = storage->dq_storage[storage->toggle];
+	qbman_pull_desc_clear(&desc);
+	qbman_pull_desc_set_numframes(&desc, dpio->max_pull_size);
+	qbman_pull_desc_set_channel(&desc, sch_dev->dpcon_dev->qbman_ch_id,
+		qbman_pull_type_active);
+	qbman_pull_desc_set_storage(&desc, active,
+		storage->iova_dq_storage[storage->toggle], 1);
+	for (retry = 0; retry < DPAA2_SCH_DRAIN_PULL_RETRIES; retry++) {
+		ret = qbman_swp_pull(DPAA2_PER_LCORE_ETHRX_PORTAL, &desc);
+		if (ret != -EBUSY)
+			break;
+		rte_pause();
+	}
+	if (ret) {
+		return dpaa2_scheduler_error(ret < 0 ? -ret : EIO,
+			"Failed(%d) to pull scheduler drain on DPIO %d",
+			ret, dpio->hw_id);
+	}
+	storage->active_dqs = active;
+	storage->active_dpio_id = dpio->index;
+	set_swp_active_dqs(dpio->index, active);
+
+	return 0;
+}
+
+static int
+dpaa2_scheduler_drain(struct dpaa2_sch_dev *sch_dev)
+{
+	struct queue_storage_info_t *storage = &sch_dev->q_storage[0];
+	struct dpaa2_dpio_dev *dpio;
+	uint32_t drained = 0, received, i;
+	int ret;
+
+	if (!sch_dev->port_queue_num)
+		return 0;
+	if (!DPAA2_PER_LCORE_ETHRX_DPIO) {
+		ret = dpaa2_affine_qbman_ethrx_swp();
+		if (ret) {
+			return dpaa2_scheduler_error(ENODEV,
+				"Failed(%d) to allocate scheduler drain portal", ret);
+		}
+	}
+	dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	if (!storage->dq_storage[0]) {
+		ret = dpaa2_alloc_dq_storage(storage);
+		if (ret) {
+			return dpaa2_scheduler_error(ENOMEM,
+				"Failed(%d) to allocate scheduler drain storage", ret);
+		}
+	}
+	if (!sch_dev->started) {
+		ret = rte_dpaa2_dpcon_start(sch_dev->dpcon_dev);
+		if (ret)
+			return ret;
+		sch_dev->started = true;
+	}
+
+	for (i = 0; i < DPAA2_SCH_DRAIN_MAX_BURSTS; i++) {
+		ret = dpaa2_scheduler_drain_pull(sch_dev, storage, dpio);
+		if (ret)
+			return ret;
+		received = dpaa2_scheduler_consume(sch_dev, 0, NULL, UINT16_MAX);
+		drained += received;
+		if (!received) {
+			if (drained)
+				DPAA2_EVENTDEV_WARN("Drained %u scheduler packets", drained);
+			return 0;
+		}
+	}
+
+	return dpaa2_scheduler_error(EAGAIN,
+		"Scheduler drain reached %u bursts after freeing %u packets; retry destroy",
+		DPAA2_SCH_DRAIN_MAX_BURSTS, drained);
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_init, 26.11)
+void *
+rte_dpaa2_scheduler_init(enum rte_dpaa2_sch_mode sch_mode)
+{
+	struct dpaa2_sch_dev *sch_dev;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		dpaa2_scheduler_error(EPERM, "%s: requires primary process", __func__);
+		return NULL;
+	}
+	if (sch_mode != RTE_DPAA2_SCH_PULL && sch_mode != RTE_DPAA2_SCH_PREFETCH_PULL) {
+		dpaa2_scheduler_error(EINVAL, "Invalid scheduler mode %d", sch_mode);
+		return NULL;
+	}
+	sch_dev = rte_zmalloc(NULL, sizeof(struct dpaa2_sch_dev), RTE_CACHE_LINE_SIZE);
+	if (!sch_dev) {
+		dpaa2_scheduler_error(ENOMEM, "Failed to allocate scheduler");
+		return NULL;
+	}
+	sch_dev->dpcon_dev = rte_dpaa2_alloc_dpcon_dev();
+	if (!sch_dev->dpcon_dev) {
+		dpaa2_scheduler_error(ENODEV, "No DPCON available for scheduler");
+		rte_free(sch_dev);
+		return NULL;
+	}
+	if (!sch_dev->dpcon_dev->num_priorities) {
+		dpaa2_scheduler_error(EINVAL, "DPCON %u has no scheduling priorities",
+			sch_dev->dpcon_dev->dpcon_id);
+		rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
+		rte_free(sch_dev);
+		return NULL;
+	}
+	sch_dev->prefetch = sch_mode == RTE_DPAA2_SCH_PREFETCH_PULL;
+	sch_dev->rx_lcore = LCORE_ID_ANY;
+	return sch_dev;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_start, 26.11)
+int
+rte_dpaa2_scheduler_start(void *sch_handle)
+{
+	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	int ret;
+
+	if (!sch_dev || sch_dev->destroying)
+		return dpaa2_scheduler_error(EINVAL, "Invalid or destroying scheduler");
+	if (sch_dev->started)
+		return 0;
+	ret = rte_dpaa2_dpcon_start(sch_dev->dpcon_dev);
+	if (ret)
+		return ret;
+	sch_dev->started = true;
+	return 0;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_add, 26.11)
+int
+rte_dpaa2_scheduler_add(void *sch_handle, uint16_t port_id,
+	uint16_t rxq_id, uint8_t priority)
+{
+	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	struct rte_event_eth_rx_adapter_queue_conf queue_conf = {0};
+	struct dpaa2_dev_priv *priv;
+	struct dpaa2_queue *rxq;
+	struct rte_eth_dev *dev;
+	struct dpni_queue *cfg;
+	int ret;
+
+	if (!sch_dev || sch_dev->destroying)
+		return dpaa2_scheduler_error(EINVAL, "Invalid or destroying scheduler");
+	if (!rte_eth_dev_is_valid_port(port_id) || !rte_pmd_dpaa2_dev_is_dpaa2(port_id))
+		return dpaa2_scheduler_error(ENODEV, "Port %u is not a DPAA2 port", port_id);
+	if (priority >= sch_dev->dpcon_dev->num_priorities)
+		return dpaa2_scheduler_error(EINVAL, "Scheduler priority %u exceeds maximum %u",
+			priority, sch_dev->dpcon_dev->num_priorities - 1);
+	if (sch_dev->port_queue_num == DPAA2_SCH_PORT_QUEUE_MAX_NUM) {
+		return dpaa2_scheduler_error(ENOSPC, "Scheduler queue limit %u reached",
+			DPAA2_SCH_PORT_QUEUE_MAX_NUM);
+	}
+	dev = &rte_eth_devices[port_id];
+	priv = dev->data->dev_private;
+	if (rxq_id >= dev->data->nb_rx_queues || !dev->data->rx_queues[rxq_id]) {
+		return dpaa2_scheduler_error(EINVAL, "Port %u Rx queue %u is not configured",
+			port_id, rxq_id);
+	}
+	rxq = priv->rx_vq[rxq_id];
+	cfg = &priv->rx_queue_cfg[rxq_id];
+	if (rxq->napi_dpcon || cfg->destination.type != DPNI_DEST_NONE) {
+		return dpaa2_scheduler_error(EBUSY,
+			"Port %u Rx queue %u already has a scheduling destination",
+			port_id, rxq_id);
+	}
+	queue_conf.ev.priority = dpaa2_event_priority(priority,
+		sch_dev->dpcon_dev->num_priorities, true);
+	queue_conf.ev.sched_type = RTE_SCHED_TYPE_PARALLEL;
+	ret = dpaa2_eth_scheduler_attach(dev, rxq_id, sch_dev->dpcon_dev, &queue_conf);
+	if (ret)
+		return ret;
+	sch_dev->port_queue[sch_dev->port_queue_num] = rxq;
+	sch_dev->port_queue_num++;
+	return 0;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_destroy, 26.11)
+int
+rte_dpaa2_scheduler_destroy(void *sch_handle)
+{
+	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	uint32_t i;
+	int ret;
+
+	if (!sch_dev)
+		return dpaa2_scheduler_error(EINVAL, "Invalid scheduler");
+	sch_dev->destroying = true;
+	for (i = 0; i < sch_dev->port_queue_num; i++) {
+		if (sch_dev->port_queue[i]->eth_data->dev_started) {
+			return dpaa2_scheduler_error(EBUSY, "Stop port %u before scheduler destroy",
+				sch_dev->port_queue[i]->eth_data->port_id);
+		}
+	}
+	for (i = 0; i < RTE_MAX_LCORE; i++)
+		dpaa2_scheduler_consume(sch_dev, i, NULL, UINT16_MAX);
+	ret = dpaa2_scheduler_drain(sch_dev);
+	if (ret)
+		return ret;
+	ret = rte_dpaa2_dpcon_stop(sch_dev->dpcon_dev);
+	if (ret)
+		return ret;
+	sch_dev->started = false;
+	for (i = 0; i < sch_dev->port_queue_num; i++) {
+		if (!sch_dev->port_queue[i]->event_ctx.attached)
+			continue;
+		ret = dpaa2_eth_scheduler_detach(sch_dev->port_queue[i]);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Failed(%d) to restore scheduler Rx queue", ret);
+			return ret;
+		}
+	}
+	for (i = 0; i < RTE_MAX_LCORE; i++)
+		dpaa2_free_dq_storage(&sch_dev->q_storage[i]);
+	rte_dpaa2_free_dpcon_dev(sch_dev->dpcon_dev);
+	rte_free(sch_dev);
+	return 0;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_rx, 26.11)
+uint16_t
+rte_dpaa2_scheduler_rx(void *sch_handle, struct rte_mbuf **mbufs, uint16_t nb_pkts)
+{
+	struct dpaa2_sch_dev *sch_dev = sch_handle;
+	struct queue_storage_info_t *storage;
+	uint32_t lcore = rte_lcore_id(), count, received = 0;
+	int ret;
+
+	if (!sch_dev || !sch_dev->started || sch_dev->destroying ||
+		lcore >= RTE_MAX_LCORE || (nb_pkts && !mbufs)) {
+		dpaa2_scheduler_error(EINVAL,
+			"Invalid scheduler Rx arguments or state: lcore %u, burst %u",
+			lcore, nb_pkts);
+		return 0;
+	}
+	if (!nb_pkts)
+		return 0;
+	storage = &sch_dev->q_storage[lcore];
+	if (!storage->dq_storage[0]) {
+		ret = dpaa2_alloc_dq_storage(storage);
+		if (ret) {
+			dpaa2_scheduler_error(ENOMEM,
+				"Failed to allocate scheduler dequeue storage for lcore %u: %d",
+				lcore, ret);
+			return 0;
+		}
+	}
+	if (!DPAA2_PER_LCORE_ETHRX_DPIO) {
+		ret = dpaa2_affine_qbman_ethrx_swp();
+		if (ret) {
+			dpaa2_scheduler_error(-ret,
+				"Failed to allocate scheduler Rx portal: %d", ret);
+			return 0;
+		}
+	}
+	count = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_ETHRX_DPIO->max_pull_size);
+	if (sch_dev->rx_lcore != LCORE_ID_ANY && sch_dev->rx_lcore != lcore) {
+		received = dpaa2_scheduler_consume(sch_dev, sch_dev->rx_lcore, mbufs, count);
+		if (sch_dev->q_storage[sch_dev->rx_lcore].active_dqs)
+			return received;
+	}
+	sch_dev->rx_lcore = lcore;
+	if (received < count) {
+		if (!storage->active_dqs)
+			dpaa2_scheduler_pull(sch_dev, storage, count - received);
+		received += dpaa2_scheduler_consume(sch_dev, lcore, mbufs + received,
+			count - received);
+	}
+	if (sch_dev->prefetch && !storage->active_dqs)
+		dpaa2_scheduler_pull(sch_dev, storage, count);
+	return received;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_dpaa2_scheduler_max_prio, 26.11)
+uint16_t
+rte_dpaa2_scheduler_max_prio(void *sch_handle)
+{
+	struct dpaa2_sch_dev *sch_dev = sch_handle;
+
+	if (!sch_dev || sch_dev->destroying) {
+		dpaa2_scheduler_error(EINVAL, "Invalid or destroying scheduler");
+		return UINT16_MAX;
+	}
+	return sch_dev->dpcon_dev->num_priorities - 1;
+}
diff --git a/drivers/event/dpaa2/meson.build b/drivers/event/dpaa2/meson.build
index 62b8507652..d4aca38d02 100644
--- a/drivers/event/dpaa2/meson.build
+++ b/drivers/event/dpaa2/meson.build
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: BSD-3-Clause
-# Copyright 2018 NXP
+# Copyright 2018, 2026 NXP
 
 if not is_linux
     build = false
@@ -9,6 +9,7 @@ deps += ['bus_vdev', 'net_dpaa2', 'crypto_dpaa2_sec']
 sources = files(
         'dpaa2_eventdev.c',
         'dpaa2_eventdev_selftest.c',
+        'dpaa2_scheduler.c'
 )
 
 includes += include_directories('../../crypto/dpaa2_sec/')
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 7ccb6af5e1..d208f81afc 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3039,15 +3039,14 @@ dpaa2_dev_rss_reta_query(struct rte_eth_dev *dev,
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_attach)
-int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
-		int eth_rx_queue_id,
-		struct dpaa2_dpcon_dev *dpcon,
-		const struct rte_event_eth_rx_adapter_queue_conf *queue_conf,
-		const void *event_owner)
+static int
+dpaa2_eth_eventq_attach_common(const struct rte_eth_dev *dev,
+	int rxq_id, struct dpaa2_dpcon_dev *dpcon,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf,
+	const void *event_owner, bool standalone)
 {
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
-	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
+	struct fsl_mc_io *dpni = dev->process_private;
 	struct dpaa2_queue *dpaa2_ethq;
 	struct dpaa2_event_ctx saved_ctx, *ctx;
 	dpaa2_eventq_cb *cb;
@@ -3058,34 +3057,32 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	bool hold_active;
 	int ret, opr_ret;
 
-	if (!event_owner || !eth_priv || eth_rx_queue_id < 0 ||
-		eth_rx_queue_id >= eth_priv->nb_rx_queues ||
-		!eth_priv->rx_vq[eth_rx_queue_id] || !dev->data->rx_queues ||
-		!dev->data->rx_queues[eth_rx_queue_id]) {
-		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", eth_rx_queue_id);
+	if ((!event_owner && !standalone) || !eth_priv || rxq_id < 0 ||
+		rxq_id >= eth_priv->nb_rx_queues ||
+		!eth_priv->rx_vq[rxq_id] || !dev->data->rx_queues ||
+		!dev->data->rx_queues[rxq_id]) {
+		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", rxq_id);
 		return -EINVAL;
 	}
-	dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
+	dpaa2_ethq = eth_priv->rx_vq[rxq_id];
 	ctx = &dpaa2_ethq->event_ctx;
 	flow_id = dpaa2_ethq->flow_id;
 	if (ctx->attached || dpaa2_ethq->napi_dpcon ||
-		eth_priv->rx_release_pending[eth_rx_queue_id]) {
-		DPAA2_PMD_ERR("Rx queue %d already has a destination or pending release",
-			eth_rx_queue_id);
+		eth_priv->rx_release_pending[rxq_id]) {
+		DPAA2_PMD_ERR("Rx queue %d already has a destination or pending release", rxq_id);
 		return -EBUSY;
 	}
 	if (!dpni || !dpcon || !queue_conf) {
 		DPAA2_PMD_ERR("Rx event attach has no local MC portal or destination");
 		return -ESTALE;
 	}
-	if (!eth_priv->rx_queue_cfg_valid[eth_rx_queue_id]) {
-		DPAA2_PMD_ERR("%s: rxq %d has no cached configuration",
-			dev->data->name, eth_rx_queue_id);
+	if (!eth_priv->rx_queue_cfg_valid[rxq_id]) {
+		DPAA2_PMD_ERR("%s: rxq %d not configured", dev->data->name, rxq_id);
 		return -EINVAL;
 	}
-	cfg = eth_priv->rx_queue_cfg[eth_rx_queue_id];
+	cfg = eth_priv->rx_queue_cfg[rxq_id];
 	if (cfg.destination.type != DPNI_DEST_NONE) {
-		DPAA2_PMD_ERR("Rx queue %d already has a destination", eth_rx_queue_id);
+		DPAA2_PMD_ERR("Rx queue %d already has a destination", rxq_id);
 		return -EBUSY;
 	}
 	if (queue_conf->ev.sched_type == RTE_SCHED_TYPE_PARALLEL)
@@ -3097,7 +3094,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	else
 		return -EINVAL;
 
-	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities);
+	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities, false);
 
 	options = DPNI_QUEUE_OPT_DEST;
 	cfg.destination.type = DPNI_DEST_DPCON;
@@ -3156,7 +3153,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		return ret;
 	}
 
-	eth_priv->rx_queue_cfg[eth_rx_queue_id] = cfg;
+	eth_priv->rx_queue_cfg[rxq_id] = cfg;
 	ctx->event_owner = event_owner;
 	ctx->attached = true;
 	eth_priv->evq_attach_num++;
@@ -3164,13 +3161,33 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_detach)
-int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
-		int eth_rx_queue_id, const void *event_owner,
-		struct dpaa2_event_ctx **event_ctx)
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_attach)
+int
+dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev, int rxq_id,
+	struct dpaa2_dpcon_dev *dpcon,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf,
+	const void *event_owner)
+{
+	return dpaa2_eth_eventq_attach_common(dev, rxq_id, dpcon, queue_conf,
+		event_owner, false);
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_scheduler_attach)
+int
+dpaa2_eth_scheduler_attach(const struct rte_eth_dev *dev, int rx_queue_id,
+	struct dpaa2_dpcon_dev *dpcon,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf)
+{
+	return dpaa2_eth_eventq_attach_common(dev, rx_queue_id, dpcon, queue_conf, NULL, true);
+}
+
+static int
+dpaa2_eth_eventq_detach_common(const struct rte_eth_dev *dev,
+	int rxq_id, const void *event_owner,
+	struct dpaa2_event_ctx **event_ctx, bool standalone)
 {
 	struct dpaa2_dev_priv *eth_priv = dev->data->dev_private;
-	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
+	struct fsl_mc_io *dpni = dev->process_private;
 	struct dpaa2_queue *dpaa2_ethq;
 	struct dpaa2_event_ctx *ctx;
 	uint8_t flow_id;
@@ -3181,30 +3198,30 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 
 	if (event_ctx)
 		*event_ctx = NULL;
-	if (!event_owner || !eth_priv || eth_rx_queue_id < 0 ||
-		eth_rx_queue_id >= eth_priv->nb_rx_queues ||
-		!eth_priv->rx_vq[eth_rx_queue_id]) {
-		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", eth_rx_queue_id);
+	if ((!event_owner && !standalone) || !eth_priv || rxq_id < 0 ||
+		rxq_id >= eth_priv->nb_rx_queues ||
+		!eth_priv->rx_vq[rxq_id]) {
+		DPAA2_PMD_ERR("Invalid Rx event queue %d or owner", rxq_id);
 		return -EINVAL;
 	}
-	dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
+	dpaa2_ethq = eth_priv->rx_vq[rxq_id];
 	ctx = &dpaa2_ethq->event_ctx;
 	if (!ctx->attached || ctx->event_owner != event_owner)
 		return 0;
 	if (dev->data->dev_started) {
-		DPAA2_PMD_ERR("Stop Ethernet port before detaching Rx queue %d", eth_rx_queue_id);
+		DPAA2_PMD_ERR("Stop Ethernet port before detaching Rx queue %d", rxq_id);
 		return -EBUSY;
 	}
 	if (!dpni || !eth_priv->evq_attach_num) {
 		DPAA2_PMD_ERR("Rx event detach has stale MC state or binding accounting");
 		return -ESTALE;
 	}
-	if (!eth_priv->rx_queue_cfg_valid[eth_rx_queue_id]) {
+	if (!eth_priv->rx_queue_cfg_valid[rxq_id]) {
 		DPAA2_PMD_ERR("Attached Rx queue has no cached configuration");
 		return -EINVAL;
 	}
 	flow_id = dpaa2_ethq->flow_id;
-	cfg = eth_priv->rx_queue_cfg[eth_rx_queue_id];
+	cfg = eth_priv->rx_queue_cfg[rxq_id];
 	if (ctx->ev.sched_type == RTE_SCHED_TYPE_ORDERED) {
 		memset(&ocfg, 0, sizeof(ocfg));
 		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
@@ -3227,10 +3244,15 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, eth_priv->token, DPNI_QUEUE_RX,
 			dpaa2_ethq->tc_index, flow_id, options, &cfg);
 	if (ret) {
+		if (standalone) {
+			DPAA2_PMD_ERR("Failed(%d) to reset scheduler rxq.%d; retaining binding",
+				ret, rxq_id);
+			return ret;
+		}
 		DPAA2_PMD_WARN("Failed(%d) to reset rxq.%d; software detach only",
-			ret, eth_rx_queue_id);
+			ret, rxq_id);
 	} else {
-		eth_priv->rx_queue_cfg[eth_rx_queue_id] = cfg;
+		eth_priv->rx_queue_cfg[rxq_id] = cfg;
 		ctx->cb = NULL;
 	}
 	ctx->attached = false;
@@ -3242,6 +3264,43 @@ int dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev,
 	return 0;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_eventq_detach)
+int
+dpaa2_eth_eventq_detach(const struct rte_eth_dev *dev, int rxq_id,
+	const void *event_owner, struct dpaa2_event_ctx **event_ctx)
+{
+	return dpaa2_eth_eventq_detach_common(dev, rxq_id, event_owner, event_ctx, false);
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_eth_scheduler_detach)
+int
+dpaa2_eth_scheduler_detach(struct dpaa2_queue *rxq)
+{
+	struct rte_eth_dev *dev;
+	struct dpaa2_dev_priv *priv;
+	uint16_t qid;
+
+	if (!rxq || !rxq->eth_data || rxq->event_ctx.event_owner) {
+		DPAA2_PMD_ERR("Invalid standalone Rx queue or eventdev-owned binding");
+		return -EINVAL;
+	}
+	dev = rte_eth_dev_allocated(rxq->eth_data->name);
+	if (!dev || dev->data != rxq->eth_data || !dev->data->dev_private) {
+		DPAA2_PMD_ERR("Standalone Rx queue has no matching local Ethernet device");
+		return -ESTALE;
+	}
+	priv = dev->data->dev_private;
+	if (priv->nb_rx_queues > MAX_RX_QUEUES) {
+		DPAA2_PMD_ERR("Standalone Rx queue has stale queue accounting");
+		return -ESTALE;
+	}
+	for (qid = 0; qid < priv->nb_rx_queues; qid++)
+		if (priv->rx_vq[qid] == rxq)
+			return dpaa2_eth_eventq_detach_common(dev, qid, NULL, NULL, true);
+	DPAA2_PMD_ERR("Standalone Rx queue is no longer registered");
+	return -ESTALE;
+}
+
 static int
 dpaa2_dev_flow_ops_get(struct rte_eth_dev *dev,
 		       const struct rte_flow_ops **ops)
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 47055239b1..ddc9800e75 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -576,6 +576,21 @@ int dpaa2_remove_flow_dist(struct rte_eth_dev *eth_dev,
 /* Program all configured Rx TC pools while the DPNI is disabled. */
 int dpaa2_dev_set_rx_pools(struct rte_eth_dev *dev);
 
+__rte_internal
+struct rte_mbuf *
+dpaa2_dev_rx_fd_to_mbuf(struct dpaa2_queue *rxq, const struct qbman_fd *fd);
+
+/* Standalone queues have no eventdev owner and require strict detach. */
+__rte_internal
+int
+dpaa2_eth_scheduler_attach(const struct rte_eth_dev *dev, int rx_queue_id,
+	struct dpaa2_dpcon_dev *dpcon,
+	const struct rte_event_eth_rx_adapter_queue_conf *queue_conf);
+
+__rte_internal
+int
+dpaa2_eth_scheduler_detach(struct dpaa2_queue *rxq);
+
 __rte_internal
 int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		int eth_rx_queue_id,
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 3418ba2087..ba2e083c25 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -722,6 +722,27 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	return mbuf;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_rx_fd_to_mbuf)
+struct rte_mbuf *
+dpaa2_dev_rx_fd_to_mbuf(struct dpaa2_queue *rxq, const struct qbman_fd *fd)
+{
+	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+	struct rte_mbuf *m;
+
+	dpaa2_dev_rx_print_parser_result(priv, fd);
+	if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
+		m = dpaa2_dev_sg_fd_to_mbuf(priv, fd);
+	else
+		m = dpaa2_dev_fd_to_mbuf(priv, fd);
+#if defined(RTE_LIBRTE_IEEE1588)
+	if (m->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST)
+		priv->rx_timestamp = *dpaa2_timestamp_dynfield(m);
+#endif
+	dpaa2_dev_rx_print_mbuf_result(priv, m, rxq);
+	rxq->rx_pkts++;
+	return m;
+}
+
 static int __rte_noinline __rte_hot
 eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 		  struct rte_mempool *sg_pool,
diff --git a/drivers/net/dpaa2/rte_pmd_dpaa2.h b/drivers/net/dpaa2/rte_pmd_dpaa2.h
index 4818925156..5e9bb01ed2 100644
--- a/drivers/net/dpaa2/rte_pmd_dpaa2.h
+++ b/drivers/net/dpaa2/rte_pmd_dpaa2.h
@@ -11,9 +11,104 @@
  * NXP dpaa2 PMD specific functions.
  */
 
+#include <stdbool.h>
+
 #include <rte_compat.h>
 #include <rte_bitops.h>
 #include <rte_flow.h>
+#include <rte_mbuf.h>
+
+/** Standalone DPCON Rx scheduling mode. */
+enum rte_dpaa2_sch_mode {
+	RTE_DPAA2_SCH_PULL = 0, /**< Pull without prefetch into per-lcore storage. */
+	RTE_DPAA2_SCH_PREFETCH_PULL = 1 /**< Pull with prefetch into per-lcore storage. */
+};
+
+/**
+ * Allocate a standalone DPCON Rx scheduler (requires the DPAA2 event driver).
+ *
+ * Serialize all operations on a handle, including receive on different lcores.
+ * Control operations run in the primary process; Rx runs on a registered EAL
+ * lcore in the same process. Do not poll, reconfigure, release or close attached
+ * ethdev queues until destruction succeeds. Stop their ports before destruction.
+ *
+ * @param sch_mode RTE_DPAA2_SCH_PULL or RTE_DPAA2_SCH_PREFETCH_PULL.
+ * @return A handle, or NULL with rte_errno set on failure.
+ */
+__rte_experimental
+void *
+rte_dpaa2_scheduler_init(enum rte_dpaa2_sch_mode sch_mode);
+
+/**
+ * Start a scheduler before or after adding its queues.
+ *
+ * Starting an empty or already started scheduler is allowed.
+ * On failure, retry start or destroy the handle.
+ *
+ * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
+ * @return Zero on success, negative error code on failure.
+ */
+__rte_experimental
+int
+rte_dpaa2_scheduler_start(void *sch_handle);
+
+/**
+ * Destroy a scheduler after stopping callers and attached ethdev ports.
+ *
+ * Drain hardware Rx queues without prefetch, restore queue destinations, and
+ * free buffered packets and storage. On failure, retain the handle and retry
+ * destroy only. Reaching the drain burst limit returns -EAGAIN; resources remain
+ * owned until drain and detach succeed. On success, the handle is invalid.
+ *
+ * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
+ * @return Zero on success, negative error code on failure.
+ */
+__rte_experimental
+int
+rte_dpaa2_scheduler_destroy(void *sch_handle);
+
+/**
+ * Get the greatest accepted priority (zero is highest).
+ * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
+ * @return Inclusive maximum priority, or UINT16_MAX with rte_errno on error.
+ */
+__rte_experimental
+uint16_t
+rte_dpaa2_scheduler_max_prio(void *sch_handle);
+
+/**
+ * Attach a configured, otherwise unused DPAA2 Rx queue.
+ *
+ * Queues may be added before or after start. Serialize with all other handle
+ * operations, including Rx. Failure leaves existing queues attached and does not
+ * add the failed queue. Queues assigned to eventdev, another scheduler or Rx
+ * interrupts are rejected. A scheduler can hold up to 64 queues.
+ *
+ * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
+ * @param port_id DPAA2 ethdev port.
+ * @param rxq_id Configured Rx queue index.
+ * @param priority In [0, rte_dpaa2_scheduler_max_prio(handle)].
+ * @return Zero on success, negative error code on failure.
+ */
+__rte_experimental
+int
+rte_dpaa2_scheduler_add(void *sch_handle,
+	uint16_t port_id, uint16_t rxq_id, uint8_t priority);
+
+/**
+ * Receive packets from a started scheduler.
+ * @param sch_handle Handle returned by rte_dpaa2_scheduler_init().
+ * @param mbufs Output array with space for nb_pkts pointers.
+ * @param nb_pkts Maximum packets to return; zero performs no dequeue.
+ * @return Number of packets, now owned by the caller. Zero also indicates an
+ *   error, reported through rte_errno and the driver log. A burst may be shorter
+ *   than requested even when more packets are available. Both modes honor
+ *   nb_pkts; excess prefetched results are retained for later calls.
+ */
+__rte_experimental
+uint16_t
+rte_dpaa2_scheduler_rx(void *sch_handle,
+	struct rte_mbuf **mbufs, uint16_t nb_pkts);
 
 /**
  * Serialize DPAA2 event-port enqueue, dequeue and Tx adapter calls.
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5108060A2610
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=V6dLfGFP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4A33042EB9;
	Thu, 10 Dec 2026 13:30:26 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id E6D8E42D9D
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id C1B0B600048D;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4tEr_vVgKPer; Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id EF52E600048F;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com EF52E600048F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905801;
 bh=Q4+npbOVyGbHeQMhznSwa6aarWJc9/4xwUW/MU9dAJU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=V6dLfGFPePLTAMVBEsqvo+RmNLxC+VM5zy65S6992kTKyu1rPnLsfmntQ4XnREXpB
 BH4Rm5OQt2X3+/m12BVNVTISy0UAR1J5i2+pkb7fM4PQdFqP/5KDXzRv7v9jyUJL7N
 TRyw/byKPWN5BRrHXB+OeOt9xt1CIHupB0orpNCxNcUWPjkaKbwYBl+BdnKfQjH4v7
 EJa5sQtumaGRsddmLOkqLe9FfrxDufTlYWc6D6x++NTZO9vr9t/CNnrIcjSzLDqbaz
 Jpj4UplrU6GLfKF8F9TAZfx6Q5ZdDTBSRvHEHcTIvR2Amxr5OAV4NWXH6fXhzw4hc+
 X3XiPWzE/WI8A==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7A08018000B6;
 Thu, 10 Dec 2026 20:30:00 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 36/60] drivers: add optional DPAA2 event port serialization
Date: Thu, 10 Dec 2026 17:59:17 +0530
Message-ID: <20261210122942.1609436-37-prashant.gupta_3@nxp.com>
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

Add RTE_DPAA2_EVENT_PORT_CFG_ATOMIC to enable internal serialization
of event-port enqueue, dequeue and Tx adapter calls. Keep the option
disabled by default.

Use the shared logical port lock around process-local runtime lookup
and datapath operations. Release it on every exit after acquisition,
including both Tx adapter enqueue variants. Keep existing transmit
paths and acceptance-based context release unchanged.

Serialize individual calls without changing atomic scheduling or
extending context lifetime. Blocking dequeue holds the lock until
return; forward or release must complete before the next dequeue on
the originating process-local port.

Add selftests for enabled and default-off locking, lock release and
enqueue/dequeue with serialization enabled. Document configuration
and call-level serialization constraints.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  17 +-
 doc/guides/rel_notes/release_27_03.rst        |   6 +
 drivers/event/dpaa2/dpaa2_eventdev.c          |  34 +++-
 drivers/event/dpaa2/dpaa2_eventdev.h          |   1 +
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 153 +++++++++++++++++-
 drivers/net/dpaa2/rte_pmd_dpaa2.h             |  10 ++
 6 files changed, 214 insertions(+), 7 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index a2a10e9602..d23793b54e 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -129,11 +129,24 @@ Each process reconciles its local dequeue channels with the logical links.
 Serialize link, unlink and port configuration across the device, and
 serialize link changes with datapath access to the affected port.
 
-Within each process, applications must serialize each event port's
-datapath calls. Different processes use independent portal runtimes.
+By default, applications must serialize each event port's
+datapath calls within a process.
+Different processes use independent portal runtimes.
+
+Setting ``RTE_DPAA2_EVENT_PORT_CFG_ATOMIC`` in
+``rte_event_port_conf.event_port_cfg`` enables internal serialization of
+enqueue, dequeue and both Tx adapter enqueue variants.
+The lock belongs to the shared logical port configuration and serializes
+calls from different processes as well as different threads.
+A blocking dequeue holds this lock until the call returns.
+Link changes and port configuration still require application serialization.
+
+Serialization applies to individual calls, not the entire event-processing
+interval between dequeue and forward or release.
 Atomic contexts remain local to their portal and do not extend across
 the next dequeue.
 Forward or release an event through the port and process that dequeued it.
+Complete that operation before another dequeue on the same process-local port.
 Atomic context release uses ``impl_opaque`` and does not access the payload.
 NEW events ignore stale context tokens.
 Software atomic queues retain existing ORP metadata for subsequent native Tx.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 2de13e8ac1..6faa0c92be 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -61,6 +61,12 @@ New Features
   Added type-level device argument matching, with object-level arguments
   taking precedence.
 
+* **Updated NXP DPAA2 event driver.**
+
+  Added optional serialized event-port access through
+  ``RTE_DPAA2_EVENT_PORT_CFG_ATOMIC`` for enqueue, dequeue and Tx adapter calls.
+  Disabled by default; applications must otherwise serialize port access.
+
 * **Updated NXP DPAA2 Ethernet driver.**
 
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index f106fbd5c8..8524d7a4e4 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -594,6 +594,20 @@ dpaa2_eventdev_release_context(struct dpaa2_dpio_dev *dpio, uint8_t index)
 	held->mbuf[index] = NULL;
 }
 
+static __rte_always_inline void
+dpaa2_eventdev_port_datapath_lock(struct dpaa2_event_port *ev_port)
+{
+	if (ev_port->port_atomic)
+		rte_spinlock_lock(&ev_port->port_lock);
+}
+
+static __rte_always_inline void
+dpaa2_eventdev_port_datapath_unlock(struct dpaa2_event_port *ev_port)
+{
+	if (ev_port->port_atomic)
+		rte_spinlock_unlock(&ev_port->port_lock);
+}
+
 static uint16_t
 dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	uint16_t nb_events)
@@ -620,9 +634,12 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 		rte_errno = EBUSY;
 		return 0;
 	}
+	dpaa2_eventdev_port_datapath_lock(ev_port);
 	dpio_dev = dpaa2_eventdev_port_dpio(ev_port);
-	if (!dpio_dev)
+	if (!dpio_dev) {
+		dpaa2_eventdev_port_datapath_unlock(ev_port);
 		return 0;
+	}
 	swp = dpio_dev->sw_portal;
 
 	while (nb_events) {
@@ -738,6 +755,7 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 
 quit:
 	qbman_swp_dqrr_consume(swp, NULL);
+	dpaa2_eventdev_port_datapath_unlock(ev_port);
 	return num_tx;
 }
 
@@ -810,9 +828,12 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		rte_errno = EBUSY;
 		return 0;
 	}
+	dpaa2_eventdev_port_datapath_lock(ev_port);
 	runtime = dpaa2_eventdev_port_runtime(ev_port, true);
-	if (!runtime)
+	if (!runtime) {
+		dpaa2_eventdev_port_datapath_unlock(ev_port);
 		return 0;
+	}
 	dpio_dev = runtime->dpio_dev;
 	swp = dpio_dev->sw_portal;
 	if (dpaa2_eventdev_runtime_sync(runtime, ev_port))
@@ -851,6 +872,7 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 flush:
 	/* Flush pending consumes even when the burst limit ends polling. */
 	qbman_swp_dqrr_consume(swp, NULL);
+	dpaa2_eventdev_port_datapath_unlock(ev_port);
 	return num_pkts;
 }
 
@@ -1135,7 +1157,6 @@ dpaa2_eventdev_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 	bool allocated = false;
 	int ret, cleanup_ret;
 
-	RTE_SET_USED(port_conf);
 	rte_spinlock_lock(&priv->ports_lock);
 	ev_port = dpaa2_eventdev_config_locked(priv, port_id);
 	rte_spinlock_unlock(&priv->ports_lock);
@@ -1164,6 +1185,7 @@ dpaa2_eventdev_port_setup(struct rte_eventdev *dev, uint8_t port_id,
 		return ret;
 	}
 	ev_port->cleanup_pending = false;
+	ev_port->port_atomic = port_conf->event_port_cfg & RTE_DPAA2_EVENT_PORT_CFG_ATOMIC;
 	ev_port->priv = priv;
 	ev_port->data = dev->data;
 	ev_port->port_id = port_id;
@@ -1559,9 +1581,12 @@ dpaa2_eventdev_txa_enqueue_common(void *port,
 		rte_errno = EBUSY;
 		return 0;
 	}
+	dpaa2_eventdev_port_datapath_lock(ev_port);
 	dpio = dpaa2_eventdev_port_dpio(ev_port);
-	if (!dpio)
+	if (!dpio) {
+		dpaa2_eventdev_port_datapath_unlock(ev_port);
 		return 0;
+	}
 	while (sent < nb_events) {
 		burst = RTE_MIN(nb_events - sent, (uint16_t)RTE_DIM(m));
 		same_queue = true;
@@ -1594,6 +1619,7 @@ dpaa2_eventdev_txa_enqueue_common(void *port,
 			break;
 	}
 	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
+	dpaa2_eventdev_port_datapath_unlock(ev_port);
 	return sent;
 }
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index e817e3a24f..5a77489e31 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -76,6 +76,7 @@ struct dpaa2_event_port {
 	struct dpaa2_dpio_dev *dpio_dev;
 	const struct qbman_result *pending_dq;
 	bool is_config;
+	bool port_atomic;
 	bool cleanup_pending;
 	bool push_enabled;
 	rte_spinlock_t port_lock;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index b774a14894..c0bc0c2735 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -13,6 +13,7 @@
 #include <rte_errno.h>
 #include <rte_ethdev.h>
 #include <rte_eventdev.h>
+#include <rte_event_eth_tx_adapter.h>
 #include <rte_hexdump.h>
 #include <rte_mbuf.h>
 #include <rte_malloc.h>
@@ -20,12 +21,14 @@
 #include <rte_launch.h>
 #include <rte_lcore.h>
 #include <rte_per_lcore.h>
+#include <rte_pause.h>
 #include <rte_random.h>
 #include <bus_vdev_driver.h>
 #include <rte_test.h>
 #include <bus_fslmc_driver.h>
 #include <dpaa2_hw_pvt.h>
 #include <dpaa2_hw_dpio.h>
+#include <rte_pmd_dpaa2.h>
 
 #include "dpaa2_eventdev.h"
 #include "dpaa2_eventdev_logs.h"
@@ -225,6 +228,7 @@ enum {
 	TEST_EVENTDEV_SETUP_PRIORITY,
 	TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT,
 	TEST_EVENTDEV_SETUP_REVERSE_PORTS,
+	TEST_EVENTDEV_SETUP_SERIALIZED_PORT,
 };
 
 static int
@@ -258,6 +262,7 @@ _eventdev_setup(int mode, uint32_t ports)
 	int ret;
 	struct rte_event_dev_config dev_conf;
 	struct rte_event_queue_conf queue_conf;
+	struct rte_event_port_conf port_conf;
 	struct rte_event_dev_info info;
 	const char *pool_name = "evdev_dpaa2_test_pool";
 	uint32_t port_count, queue_count, step, i, port_id;
@@ -331,7 +336,14 @@ _eventdev_setup(int mode, uint32_t ports)
 		port_id = mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS ?
 			(port_count - i - 1) : i;
 
-		ret = rte_event_port_setup(evdev, port_id, NULL);
+		if (mode == TEST_EVENTDEV_SETUP_SERIALIZED_PORT) {
+			ret = rte_event_port_default_conf_get(evdev, port_id, &port_conf);
+			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get port configuration");
+			port_conf.event_port_cfg |= RTE_DPAA2_EVENT_PORT_CFG_ATOMIC;
+			ret = rte_event_port_setup(evdev, port_id, &port_conf);
+		} else {
+			ret = rte_event_port_setup(evdev, port_id, NULL);
+		}
 		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup port=%d", port_id);
 	}
 
@@ -367,6 +379,139 @@ eventdev_setup_pair(void)
 	return _eventdev_setup(TEST_EVENTDEV_SETUP_REVERSE_PORTS, 2);
 }
 
+static int
+eventdev_setup_port_access(bool serialized)
+{
+	if (rte_lcore_count() < 2) {
+		DPAA2_EVENTDEV_WARN("Port access test requires a worker lcore");
+		return -ENOTSUP;
+	}
+	return _eventdev_setup(serialized ? TEST_EVENTDEV_SETUP_SERIALIZED_PORT :
+		TEST_EVENTDEV_SETUP_DEFAULT, 1);
+}
+
+static int
+eventdev_setup_serialized_port(void)
+{
+	return eventdev_setup_port_access(true);
+}
+
+static int
+eventdev_setup_default_port(void)
+{
+	return eventdev_setup_port_access(false);
+}
+
+enum test_port_access_op {
+	TEST_PORT_ACCESS_ENQUEUE,
+	TEST_PORT_ACCESS_DEQUEUE,
+	TEST_PORT_ACCESS_TX,
+	TEST_PORT_ACCESS_TX_SAME_DEST,
+	TEST_PORT_ACCESS_COUNT,
+};
+
+struct test_port_access_param {
+	enum test_port_access_op operation;
+	RTE_ATOMIC(bool) entered;
+	RTE_ATOMIC(bool) done;
+	uint16_t returned;
+};
+
+static int
+port_access_worker(void *arg)
+{
+	struct test_port_access_param *param = arg;
+	struct rte_event ev = {0};
+
+	rte_atomic_store_explicit(&param->entered, true, rte_memory_order_release);
+	switch (param->operation) {
+	case TEST_PORT_ACCESS_ENQUEUE:
+		param->returned = rte_event_enqueue_burst(evdev, 0, &ev, 0);
+		break;
+	case TEST_PORT_ACCESS_DEQUEUE:
+		param->returned = rte_event_dequeue_burst(evdev, 0, &ev, 0, 0);
+		break;
+	case TEST_PORT_ACCESS_TX:
+		param->returned = rte_event_eth_tx_adapter_enqueue(evdev, 0, &ev, 0, 0);
+		break;
+	case TEST_PORT_ACCESS_TX_SAME_DEST:
+		param->returned = rte_event_eth_tx_adapter_enqueue(evdev, 0, &ev, 0,
+			RTE_EVENT_ETH_TX_ADAPTER_ENQUEUE_SAME_DEST);
+		break;
+	default:
+		DPAA2_EVENTDEV_ERR("Invalid port access test operation");
+		rte_atomic_store_explicit(&param->done, true, rte_memory_order_release);
+		return -EINVAL;
+	}
+	rte_atomic_store_explicit(&param->done, true, rte_memory_order_release);
+	return 0;
+}
+
+static int
+test_port_access(bool serialized)
+{
+	struct dpaa2_event_port *ev_port = rte_eventdevs[evdev].data->ports[0];
+	unsigned int lcore = rte_get_next_lcore(-1, 1, 0);
+	uint64_t start, wait;
+	enum test_port_access_op operation;
+	bool entered, completed;
+	int ret;
+
+	RTE_TEST_ASSERT(lcore < RTE_MAX_LCORE, "No worker lcore available");
+	for (operation = TEST_PORT_ACCESS_ENQUEUE; operation < TEST_PORT_ACCESS_COUNT;
+		operation++) {
+		struct test_port_access_param param = { .operation = operation };
+
+		rte_spinlock_lock(&ev_port->port_lock);
+		ret = rte_eal_remote_launch(port_access_worker, &param, lcore);
+		if (ret) {
+			rte_spinlock_unlock(&ev_port->port_lock);
+			DPAA2_EVENTDEV_ERR("Port access worker launch failed: %d", ret);
+			return ret;
+		}
+		start = rte_get_timer_cycles();
+		while (!rte_atomic_load_explicit(&param.entered, rte_memory_order_acquire) &&
+			rte_get_timer_cycles() - start < rte_get_timer_hz())
+			rte_pause();
+		entered = rte_atomic_load_explicit(&param.entered, rte_memory_order_acquire);
+		wait = serialized ? rte_get_timer_hz() / 100 : rte_get_timer_hz();
+		start = rte_get_timer_cycles();
+		while (entered &&
+			!rte_atomic_load_explicit(&param.done, rte_memory_order_acquire) &&
+			rte_get_timer_cycles() - start < wait)
+			rte_pause();
+		completed = rte_atomic_load_explicit(&param.done, rte_memory_order_acquire);
+		rte_spinlock_unlock(&ev_port->port_lock);
+
+		/* Release the lock and join before any assertion can leave param's scope. */
+		ret = rte_eal_wait_lcore(lcore);
+		if (ret) {
+			DPAA2_EVENTDEV_ERR("Port access worker failed: %d", ret);
+			return ret;
+		}
+		RTE_TEST_ASSERT(entered, "Port access worker did not start");
+		RTE_TEST_ASSERT(completed != serialized,
+			"Operation %u ignored its serialization mode", (unsigned int)operation);
+		RTE_TEST_ASSERT_EQUAL(param.returned, 0, "Empty port operation returned events");
+		RTE_TEST_ASSERT(rte_spinlock_trylock(&ev_port->port_lock),
+			"Operation %u did not release the port lock", (unsigned int)operation);
+		rte_spinlock_unlock(&ev_port->port_lock);
+	}
+	return 0;
+}
+
+static int
+test_serialized_port_access(void)
+{
+	return test_port_access(true);
+}
+
+static int
+test_default_port_access(void)
+{
+	return test_port_access(false);
+}
+
 static int
 eventdev_setup_reconfigure(void)
 {
@@ -1305,6 +1450,10 @@ test_eventdev_dpaa2(void)
 	}
 
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
+	DPAA2_TEST_RUN(eventdev_setup_serialized_port, eventdev_teardown,
+			test_serialized_port_access);
+	DPAA2_TEST_RUN(eventdev_setup_default_port, eventdev_teardown,
+			test_default_port_access);
 	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_teardown, test_port_dpio_ownership);
 	DPAA2_TEST_RUN(eventdev_setup_reconfigure, eventdev_teardown,
 			test_reconfigure_unsetup_port);
@@ -1320,6 +1469,8 @@ test_eventdev_dpaa2(void)
 			test_simple_enqdeq_atomic);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_simple_enqdeq_parallel);
+	DPAA2_TEST_RUN(eventdev_setup_serialized_port, eventdev_teardown,
+			test_simple_enqdeq_parallel);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_multi_queue_enq_single_port_deq);
 	DPAA2_TEST_RUN(eventdev_setup_workers, eventdev_teardown,
diff --git a/drivers/net/dpaa2/rte_pmd_dpaa2.h b/drivers/net/dpaa2/rte_pmd_dpaa2.h
index f0b07abb71..4818925156 100644
--- a/drivers/net/dpaa2/rte_pmd_dpaa2.h
+++ b/drivers/net/dpaa2/rte_pmd_dpaa2.h
@@ -12,8 +12,18 @@
  */
 
 #include <rte_compat.h>
+#include <rte_bitops.h>
 #include <rte_flow.h>
 
+/**
+ * Serialize DPAA2 event-port enqueue, dequeue and Tx adapter calls.
+ * Set in rte_event_port_conf.event_port_cfg; disabled by default.
+ * Blocking dequeue holds the lock until the call returns.
+ * Atomic contexts remain on the originating process-local portal.
+ * Serialization does not extend their lifetime past its next dequeue.
+ */
+#define RTE_DPAA2_EVENT_PORT_CFG_ATOMIC RTE_BIT32(31)
+
 /**
  * Decode the DPAA2 flow-steering TC and flow ID when RX_FDIR is set.
  * if (m->ol_flags & RTE_MBUF_F_RX_FDIR) {
-- 
2.43.0


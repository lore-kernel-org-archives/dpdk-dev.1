Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37292606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=EluHCF19
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 44B7E42EC6;
	Thu, 10 Dec 2026 13:30:30 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 11AB4427D4
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id E36DC600049A;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08xspmYE21mH; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id D2C3F60004A3;
 Thu, 10 Dec 2026 13:30:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com D2C3F60004A3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905803;
 bh=qLf6JFfZA0kRPqxIp8FrCUB8Ua08RnOGWnGOXpGt0sk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=EluHCF19eidQUo8I9lgBltHS90k9avCVQksGQzzin/FDzelQgssZyjHiUzfsLfQXj
 x4Lm7YQGs8jC79iZ4iSIVOOmzwl41XnfqIuwfmfh67v5rcKPNISsq+7aWUDMjV3M1X
 VZ+KXYO9uAr5/RuDiyV1QeGD97g/k0QOmZKqm2b2Yjm2S5y9qyQvxvfbD1cuc5u7WE
 1ZgJR3NBzp7jt/XNZ0EsBsgagOkL6D1eltU3zLeWcvwaVx/8JzBu7xMRlj/ymeL94s
 L9Va3VYoRscQI/ywlS1gENefOGZCcHZK4TCcPQ9UpZfGLwsQ7XBHV14aqGrUglN5K5
 Bl/yOwsWVHkZw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 47088180022C;
 Thu, 10 Dec 2026 20:30:02 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 42/60] event/dpaa2: improve selftest accounting and error
 handling
Date: Thu, 10 Dec 2026 17:59:23 +0530
Message-ID: <20261210122942.1609436-43-prashant.gupta_3@nxp.com>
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

Retry enqueue with a bounded timeout and free unaccepted mbufs.
Report exact dequeue counts, handle zero-event consumption and free
received mbufs before propagating validation errors.

Check worker launch and completion results, cancel workers on failure
and join every launched worker before its parameters leave scope.
Verify the remaining event count and check each port for excess events.

Make setup flags composable and enable serialized port access for
multi-worker tests. Select enqueue sources from configured worker
ports while retaining explicit port 0 injection in single-port tests.

Establish mapping-test links before injection and require exact link
counts. Inject at least one event per tested queue and size the test
mbuf pool accordingly.

Distinguish unsupported cases from failures, propagate errors and
reset statistics for each run. Preserve existing fail-stop and
payload-pool retention behavior, along with ownership, SINGLE_LINK
and lifecycle coverage.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 487 +++++++++---------
 1 file changed, 257 insertions(+), 230 deletions(-)

diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index e1bc5f603f..954d000640 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -41,7 +41,6 @@
 #include "dpaa2_eventdev_logs.h"
 
 #define MAX_PORTS 4U
-#define NUM_PACKETS (1 << 18)
 #define MAX_EVENTS  8
 #define DPAA2_TEST_RUN(setup, teardown, test) \
 	dpaa2_test_run(setup, teardown, test, #test)
@@ -326,10 +325,9 @@ struct event_attr {
 };
 
 struct test_core_param {
-	__rte_atomic uint32_t *total_events;
-	uint64_t dequeue_tmo_ticks;
+	__rte_atomic int32_t *total_events;
+	__rte_atomic bool *stop;
 	uint8_t port;
-	uint8_t sched_type;
 };
 
 static int
@@ -391,12 +389,12 @@ devconf_set_default_sane_values(struct rte_event_dev_config *dev_conf,
 }
 
 enum {
-	TEST_EVENTDEV_SETUP_DEFAULT,
-	TEST_EVENTDEV_SETUP_PRIORITY,
-	TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT,
-	TEST_EVENTDEV_SETUP_REVERSE_PORTS,
-	TEST_EVENTDEV_SETUP_SERIALIZED_PORT,
-	TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR,
+	TEST_EVENTDEV_SETUP_DEFAULT = RTE_BIT32(0),
+	TEST_EVENTDEV_SETUP_PRIORITY = RTE_BIT32(1),
+	TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT = RTE_BIT32(2),
+	TEST_EVENTDEV_SETUP_REVERSE_PORTS = RTE_BIT32(3),
+	TEST_EVENTDEV_SETUP_SERIALIZED_PORT = RTE_BIT32(4),
+	TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR = RTE_BIT32(5),
 };
 
 static int
@@ -432,20 +430,20 @@ _eventdev_setup(int mode, uint32_t ports)
 {
 	int ret;
 	struct rte_event_dev_config dev_conf;
-	struct rte_event_queue_conf queue_conf;
-	struct rte_event_port_conf port_conf;
+	struct rte_event_queue_conf queue_conf, *qconf;
+	struct rte_event_port_conf port_conf, *pconf;
 	struct rte_event_dev_info info;
 	const char *pool_name = "evdev_dpaa2_test_pool";
 	uint32_t port_count, queue_count, step, i, port_id;
 
 	/* Create and destroy pool for each test case to make it standalone */
 	eventdev_test_mempool = rte_pktmbuf_pool_create(pool_name,
-		MAX_EVENTS, 0 /*MBUF_CACHE_SIZE*/,
+		RTE_MAX(MAX_EVENTS, DPAA2_EVENT_MAX_QUEUES), 0 /*MBUF_CACHE_SIZE*/,
 		0, 512, /* Use very small mbufs */
 		rte_socket_id());
 	if (!eventdev_test_mempool) {
 		dpaa2_evdev_err("ERROR creating mempool");
-		return -1;
+		return -ENOMEM;
 	}
 
 	ret = rte_event_dev_info_get(evdev, &info);
@@ -456,22 +454,22 @@ _eventdev_setup(int mode, uint32_t ports)
 
 	devconf_set_default_sane_values(&dev_conf, &info);
 	dev_conf.nb_event_ports = RTE_MIN(ports, info.max_event_ports);
-	if (mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS ||
-		mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR) {
+	if (mode & (TEST_EVENTDEV_SETUP_REVERSE_PORTS |
+		TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)) {
 		dev_conf.nb_event_queues = RTE_MIN((uint32_t)info.max_event_queues, 2U);
 		if (dev_conf.nb_event_ports < 2 || dev_conf.nb_event_queues < 2) {
 			DPAA2_EVENTDEV_WARN("Pair test requires two ports and queues");
 			return -ENOTSUP;
 		}
-		if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
+		if (mode & TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
 			dev_conf.nb_single_link_event_port_queues = 1;
 	}
-	if (mode == TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT)
+	if (mode & TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT)
 		dev_conf.event_dev_cfg |= RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT;
 
 	ret = rte_event_dev_configure(evdev, &dev_conf);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to configure eventdev");
-	if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
+	if (mode & TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
 		RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0),
 			"Failed to unlink queues before single-link setup");
 
@@ -479,8 +477,9 @@ _eventdev_setup(int mode, uint32_t ports)
 		RTE_EVENT_DEV_ATTR_QUEUE_COUNT, &queue_count),
 		"Queue count get failed");
 
-	if (mode == TEST_EVENTDEV_SETUP_PRIORITY) {
-		if (queue_count > 8) {
+	RTE_TEST_ASSERT(queue_count, "No event queues available");
+	if (mode & TEST_EVENTDEV_SETUP_PRIORITY) {
+		if (queue_count > info.max_event_queue_priority_levels) {
 			dpaa2_evdev_err("test expects the unique priority per queue");
 			return -ENOTSUP;
 		}
@@ -501,14 +500,14 @@ _eventdev_setup(int mode, uint32_t ports)
 	} else {
 		/* Configure event queues with default priority */
 		for (i = 0; i < queue_count; i++) {
-			if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR && !i) {
+			qconf = NULL;
+			if ((mode & TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR) && !i) {
 				ret = rte_event_queue_default_conf_get(evdev, i, &queue_conf);
 				RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get single-link defaults");
 				queue_conf.event_queue_cfg |= RTE_EVENT_QUEUE_CFG_SINGLE_LINK;
-				ret = rte_event_queue_setup(evdev, i, &queue_conf);
-			} else {
-				ret = rte_event_queue_setup(evdev, i, NULL);
+				qconf = &queue_conf;
 			}
+			ret = rte_event_queue_setup(evdev, i, qconf);
 			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d", i);
 		}
 	}
@@ -517,17 +516,17 @@ _eventdev_setup(int mode, uint32_t ports)
 		RTE_EVENT_DEV_ATTR_PORT_COUNT, &port_count),
 		"Port count get failed");
 	for (i = 0; i < port_count; i++) {
-		port_id = mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS ?
+		port_id = (mode & TEST_EVENTDEV_SETUP_REVERSE_PORTS) ?
 			(port_count - i - 1) : i;
 
-		if (mode == TEST_EVENTDEV_SETUP_SERIALIZED_PORT) {
+		pconf = NULL;
+		if (mode & TEST_EVENTDEV_SETUP_SERIALIZED_PORT) {
 			ret = rte_event_port_default_conf_get(evdev, port_id, &port_conf);
 			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get port configuration");
 			port_conf.event_port_cfg |= RTE_DPAA2_EVENT_PORT_CFG_ATOMIC;
-			ret = rte_event_port_setup(evdev, port_id, &port_conf);
-		} else {
-			ret = rte_event_port_setup(evdev, port_id, NULL);
+			pconf = &port_conf;
 		}
+		ret = rte_event_port_setup(evdev, port_id, pconf);
 		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup port=%d", port_id);
 	}
 
@@ -548,7 +547,8 @@ eventdev_setup_workers(void)
 {
 	uint32_t workers = RTE_MIN(MAX_PORTS, rte_lcore_count() - 1);
 
-	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT, RTE_MAX(workers, 1U));
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_DEFAULT | TEST_EVENTDEV_SETUP_SERIALIZED_PORT,
+		RTE_MAX(workers, 1U));
 }
 
 static int
@@ -1047,9 +1047,9 @@ eventdev_teardown(void)
 
 static void
 update_event_and_validation_attr(struct rte_mbuf *m, struct rte_event *ev,
-			uint32_t flow_id, uint8_t event_type,
-			uint8_t sub_event_type, uint8_t sched_type,
-			uint8_t queue, uint8_t port, uint8_t seq)
+	uint32_t flow_id, uint8_t event_type,
+	uint8_t sub_event_type, uint8_t sched_type,
+	uint8_t queue, uint8_t port, uint8_t seq)
 {
 	struct event_attr *attr;
 
@@ -1080,6 +1080,8 @@ inject_events(uint32_t flow_id, uint8_t event_type, uint8_t sub_event_type,
 {
 	struct rte_mbuf *m;
 	unsigned int i;
+	uint16_t eq;
+	uint64_t start;
 
 	for (i = 0; i < events; i++) {
 		struct rte_event ev = {.event = 0, .u64 = 0};
@@ -1089,7 +1091,18 @@ inject_events(uint32_t flow_id, uint8_t event_type, uint8_t sub_event_type,
 
 		update_event_and_validation_attr(m, &ev, flow_id, event_type,
 			sub_event_type, sched_type, queue, port, i);
-		rte_event_enqueue_burst(evdev, port, &ev, 1);
+		start = rte_get_timer_cycles();
+		do {
+			eq = rte_event_enqueue_burst(evdev, port, &ev, 1);
+			if (eq == 1)
+				break;
+			if (rte_get_timer_cycles() - start >= rte_get_timer_hz()) {
+				rte_pktmbuf_free(m);
+				dpaa2_evdev_err("Event enqueue timed out on port %u", port);
+				return -ETIMEDOUT;
+			}
+			rte_pause();
+		} while (1);
 	}
 	return 0;
 }
@@ -1104,28 +1117,32 @@ check_excess_events(uint8_t port)
 	/* Check for excess events, try for a few times and exit */
 	for (i = 0; i < 32; i++) {
 		valid_event = rte_event_dequeue_burst(evdev, port, &ev, 1, 0);
-
-		RTE_TEST_ASSERT_SUCCESS(valid_event,
-				"Unexpected valid event=%d",
-				*dpaa2_seqn(ev.mbuf));
+		if (valid_event) {
+			rte_pktmbuf_free(ev.mbuf);
+			dpaa2_evdev_err("Unexpected event on port %u", port);
+			return -EIO;
+		}
 	}
 	return 0;
 }
 
 static int
-generate_random_events(const unsigned int total_events)
+generate_random_events(const uint32_t total_events,
+	uint8_t port_ids[], uint32_t nr_ports)
 {
 	struct rte_event_dev_info info;
-	unsigned int i;
+	uint32_t queue_count, i;
 	int ret;
 
-	uint32_t queue_count;
+	RTE_TEST_ASSERT(nr_ports, "No enqueue ports provided");
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 			    RTE_EVENT_DEV_ATTR_QUEUE_COUNT,
 			    &queue_count), "Queue count get failed");
+	RTE_TEST_ASSERT(queue_count, "No event queues available");
 
 	ret = rte_event_dev_info_get(evdev, &info);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get event dev info");
+	RTE_TEST_ASSERT(info.max_event_queue_flows, "No event flows available");
 	for (i = 0; i < total_events; i++) {
 		ret = inject_events(
 			rte_rand() % info.max_event_queue_flows /*flow_id */,
@@ -1133,12 +1150,12 @@ generate_random_events(const unsigned int total_events)
 			rte_rand() % 256 /* sub_event_type */,
 			rte_rand() % (RTE_SCHED_TYPE_PARALLEL + 1),
 			rte_rand() % queue_count /* queue */,
-			0 /* port */,
+			port_ids[rte_rand() % nr_ports] /* port */,
 			1 /* events */);
 		if (ret)
-			return -1;
+			return ret;
 	}
-	return ret;
+	return 0;
 }
 
 static int
@@ -1242,39 +1259,37 @@ typedef int (*validate_event_cb)(uint32_t index, uint8_t port,
 				 struct rte_event *ev);
 
 static int
-consume_events(uint8_t port, const uint32_t total_events, validate_event_cb fn)
+consume_events(uint8_t port, const uint32_t total_events,
+	uint32_t *dq_events, validate_event_cb fn)
 {
 	int ret;
 	uint16_t valid_event;
-	uint32_t events = 0, forward_progress_cnt = 0, index = 0;
+	uint32_t events = 0;
+	uint64_t progress = rte_get_timer_cycles();
 	struct rte_event ev;
 
-	while (1) {
-		if (++forward_progress_cnt > UINT16_MAX) {
-			dpaa2_evdev_err("Detected deadlock");
-			return -1;
+	if (dq_events)
+		*dq_events = 0;
+	while (events < total_events) {
+		if (rte_get_timer_cycles() - progress >= rte_get_timer_hz()) {
+			dpaa2_evdev_err("Event dequeue timed out on port %u", port);
+			return -ETIMEDOUT;
 		}
 
 		valid_event = rte_event_dequeue_burst(evdev, port, &ev, 1, 0);
 		if (!valid_event)
 			continue;
 
-		forward_progress_cnt = 0;
+		progress = rte_get_timer_cycles();
 		ret = validate_event(&ev);
-		if (ret)
-			return -1;
-
-		if (fn != NULL) {
-			ret = fn(index, port, &ev);
-			RTE_TEST_ASSERT_SUCCESS(ret,
-				"Failed to validate test specific event");
-		}
-
-		++index;
-
+		if (!ret && fn)
+			ret = fn(events, port, &ev);
 		rte_pktmbuf_free(ev.mbuf);
-		if (++events >= total_events)
-			break;
+		events++;
+		if (dq_events)
+			*dq_events = events;
+		if (ret)
+			return ret;
 	}
 
 	return check_excess_events(port);
@@ -1297,6 +1312,7 @@ static int
 test_simple_enqdeq(uint8_t sched_type)
 {
 	int ret;
+	uint32_t total_dq = 0;
 
 	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
 		"Failed to configure the simple event consumer");
@@ -1308,9 +1324,15 @@ test_simple_enqdeq(uint8_t sched_type)
 				0 /* port */,
 				MAX_EVENTS);
 	if (ret)
-		return -1;
+		return ret;
 
-	return consume_events(0 /* port */, MAX_EVENTS,	validate_simple_enqdeq);
+	ret = consume_events(0 /* port */, MAX_EVENTS, &total_dq, validate_simple_enqdeq);
+	if (ret)
+		return ret;
+	RTE_TEST_ASSERT(total_dq == MAX_EVENTS,
+		"total_dq(%d) != MAX_EVENTS(8)", total_dq);
+
+	return ret;
 }
 
 static int
@@ -1334,14 +1356,20 @@ static int
 test_multi_queue_enq_single_port_deq(void)
 {
 	int ret;
+	uint32_t dq_events;
+	uint8_t port_id = 0;
 
 	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1),
 		"Failed to configure the multi-queue consumer");
-	ret = generate_random_events(MAX_EVENTS);
+	ret = generate_random_events(MAX_EVENTS, &port_id, 1);
 	if (ret)
-		return -1;
+		return ret;
 
-	return consume_events(0 /* port */, MAX_EVENTS, NULL);
+	ret = consume_events(0 /* port */, MAX_EVENTS, &dq_events, NULL);
+	if (ret)
+		return ret;
+	RTE_TEST_ASSERT_EQUAL(dq_events, MAX_EVENTS, "Single-port dequeue count mismatch");
+	return 0;
 }
 
 static int
@@ -1351,109 +1379,86 @@ worker_multi_port_fn(void *arg)
 	struct rte_event ev;
 	uint16_t valid_event;
 	uint8_t port = param->port;
-	__rte_atomic uint32_t *total_events = param->total_events;
-	int ret;
-
-	while (rte_atomic_load_explicit(total_events, rte_memory_order_relaxed) > 0) {
+	uint64_t progress = rte_get_timer_cycles();
+	int ret = 0;
+
+	while (!rte_atomic_load_explicit(param->stop, rte_memory_order_relaxed) &&
+		rte_atomic_load_explicit(param->total_events, rte_memory_order_relaxed) > 0) {
+		if (rte_get_timer_cycles() - progress >= 10 * rte_get_timer_hz()) {
+			dpaa2_evdev_err("Worker port %u dequeue timed out", port);
+			ret = -ETIMEDOUT;
+			break;
+		}
 		valid_event = rte_event_dequeue_burst(evdev, port, &ev, 1, 0);
 		if (!valid_event)
 			continue;
 
+		progress = rte_get_timer_cycles();
 		ret = validate_event(&ev);
-		RTE_TEST_ASSERT_SUCCESS(ret, "Failed to validate event");
 		rte_pktmbuf_free(ev.mbuf);
-
-		rte_atomic_fetch_sub_explicit(total_events, 1,
-					      rte_memory_order_relaxed);
+		if (ret)
+			break;
+		if (rte_atomic_fetch_sub_explicit(param->total_events, 1,
+			rte_memory_order_relaxed) <= 0) {
+			dpaa2_evdev_err("Worker port %u received excess events", port);
+			ret = -EIO;
+			break;
+		}
 	}
-	return 0;
+	if (ret)
+		rte_atomic_store_explicit(param->stop, true, rte_memory_order_relaxed);
+	return ret;
 }
 
 static int
-wait_workers_to_join(int lcore, const __rte_atomic uint32_t *count)
+launch_workers_and_wait(uint32_t total_events, uint8_t nb_workers)
 {
-	uint64_t cycles, print_cycles;
-
-	RTE_SET_USED(count);
-
-	print_cycles = cycles = rte_get_timer_cycles();
-	while (rte_eal_get_lcore_state(lcore) != WAIT) {
-		uint64_t new_cycles = rte_get_timer_cycles();
-
-		if (new_cycles - print_cycles > rte_get_timer_hz()) {
-			dpaa2_evdev_dbg("\r%s: events %u", __func__,
-					rte_atomic_load_explicit(count, rte_memory_order_relaxed));
-			print_cycles = new_cycles;
-		}
-		if (new_cycles - cycles > rte_get_timer_hz() * 10) {
-			dpaa2_evdev_info(
-				"%s: No schedules for seconds, deadlock (%u)",
-				__func__,
-				rte_atomic_load_explicit(count, rte_memory_order_relaxed));
-			rte_event_dev_dump(evdev, stdout);
-			cycles = new_cycles;
-			return -1;
+	struct test_core_param param[MAX_PORTS];
+	unsigned int lcores[MAX_PORTS], lcore;
+	uint8_t launched = 0, port;
+	__rte_atomic int32_t remaining = total_events;
+	__rte_atomic bool stop = false;
+	int ret = 0, worker_ret;
+
+	RTE_TEST_ASSERT(nb_workers && nb_workers <= MAX_PORTS,
+		"Invalid worker count %u", nb_workers);
+	RTE_LCORE_FOREACH_WORKER(lcore) {
+		if (launched == nb_workers)
+			break;
+		param[launched] = (struct test_core_param){
+			.total_events = &remaining,
+			.stop = &stop,
+			.port = launched,
+		};
+		ret = rte_eal_remote_launch(worker_multi_port_fn, &param[launched], lcore);
+		if (ret) {
+			dpaa2_evdev_err("Failed to launch worker %u: %d", lcore, ret);
+			break;
 		}
+		lcores[launched++] = lcore;
 	}
-	rte_eal_mp_wait_lcore();
-	return 0;
-}
-
-
-static int
-launch_workers_and_wait(int (*main_worker)(void *),
-			int (*workers)(void *), uint32_t total_events,
-			uint8_t nb_workers, uint8_t sched_type)
-{
-	uint8_t port = 0;
-	int w_lcore;
-	int ret;
-	struct test_core_param *param;
-	RTE_ATOMIC(uint32_t) atomic_total_events;
-	uint64_t dequeue_tmo_ticks;
-
-	if (!nb_workers)
-		return 0;
-
-	atomic_total_events = total_events;
-	RTE_BUILD_BUG_ON(NUM_PACKETS < MAX_EVENTS);
-
-	param = malloc(sizeof(struct test_core_param) * nb_workers);
-	if (!param)
-		return -1;
-
-	ret = rte_event_dequeue_timeout_ticks(evdev,
-		rte_rand() % 10000000/* 10ms */, &dequeue_tmo_ticks);
-	if (ret) {
-		free(param);
-		return -1;
+	if (!ret && launched != nb_workers) {
+		dpaa2_evdev_err("Not enough worker lcores");
+		ret = -ENODEV;
 	}
-
-	param[0].total_events = &atomic_total_events;
-	param[0].sched_type = sched_type;
-	param[0].port = 0;
-	param[0].dequeue_tmo_ticks = dequeue_tmo_ticks;
-	rte_atomic_thread_fence(rte_memory_order_release);
-
-	w_lcore = rte_get_next_lcore(
-			/* start core */ -1,
-			/* skip main */ 1,
-			/* wrap */ 0);
-	rte_eal_remote_launch(main_worker, &param[0], w_lcore);
-
-	for (port = 1; port < nb_workers; port++) {
-		param[port].total_events = &atomic_total_events;
-		param[port].sched_type = sched_type;
-		param[port].port = port;
-		param[port].dequeue_tmo_ticks = dequeue_tmo_ticks;
-		rte_atomic_thread_fence(rte_memory_order_release);
-		w_lcore = rte_get_next_lcore(w_lcore, 1, 0);
-		rte_eal_remote_launch(workers, &param[port], w_lcore);
+	if (ret)
+		rte_atomic_store_explicit(&stop, true, rte_memory_order_relaxed);
+	/* Join every launched worker before its parameters leave scope. */
+	for (port = 0; port < launched; port++) {
+		worker_ret = rte_eal_wait_lcore(lcores[port]);
+		if (!ret && worker_ret)
+			ret = worker_ret;
 	}
-
-	ret = wait_workers_to_join(w_lcore, &atomic_total_events);
-	free(param);
-	return ret;
+	if (ret)
+		return ret;
+	RTE_TEST_ASSERT_EQUAL(rte_atomic_load_explicit(&remaining, rte_memory_order_relaxed),
+		0, "Worker enqueue/dequeue count mismatch");
+	for (port = 0; port < nb_workers; port++) {
+		ret = check_excess_events(port);
+		if (ret)
+			return ret;
+	}
+	return 0;
 }
 
 /*
@@ -1465,7 +1470,8 @@ static int
 test_multi_queue_enq_multi_port_deq(void)
 {
 	const unsigned int total_events = MAX_EVENTS;
-	uint32_t nr_ports;
+	uint32_t nr_ports, i;
+	uint8_t port_ids[MAX_PORTS];
 	int ret;
 
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
@@ -1476,18 +1482,20 @@ test_multi_queue_enq_multi_port_deq(void)
 	if (!nr_ports) {
 		dpaa2_evdev_err("%s: Not enough ports=%d or workers=%d",
 				__func__, nr_ports, rte_lcore_count() - 1);
-		return 0;
+		return -ENOTSUP;
 	}
+	if (nr_ports > MAX_PORTS)
+		nr_ports = MAX_PORTS;
 
 	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(nr_ports),
 		"Failed to configure worker ports");
-	ret = generate_random_events(total_events);
+	for (i = 0; i < nr_ports; i++)
+		port_ids[i] = i;
+	ret = generate_random_events(total_events, port_ids, nr_ports);
 	if (ret)
 		return ret;
 
-	return launch_workers_and_wait(worker_multi_port_fn,
-					worker_multi_port_fn, total_events,
-					nr_ports, 0xff /* invalid */);
+	return launch_workers_and_wait(total_events, nr_ports);
 }
 
 static void
@@ -1498,7 +1506,6 @@ dpaa2_test_stop_flush_cb(uint8_t dev_id, struct rte_event event, void *arg)
 	RTE_SET_USED(dev_id);
 	if (event.event_type == RTE_EVENT_TYPE_CPU)
 		*count = *count + 1;
-
 }
 
 static int
@@ -1568,16 +1575,20 @@ static int
 test_dev_stop_flush(void)
 {
 	unsigned int count = 0;
+	uint8_t port_id = 0;
 	int ret;
 
 	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(1), "Failed to link flush consumer");
-	ret = generate_random_events(MAX_EVENTS);
-	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to inject flush events");
-	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_stop_flush_callback_register(evdev,
-		dpaa2_test_stop_mbuf_cb, &count), "Failed to register flush callback");
+	ret = generate_random_events(MAX_EVENTS, &port_id, 1);
+	if (ret)
+		return ret;
+	ret = rte_event_dev_stop_flush_callback_register(evdev, dpaa2_test_stop_mbuf_cb, &count);
+	if (ret)
+		return ret;
 	rte_event_dev_stop(evdev);
 	ret = rte_event_dev_stop_flush_callback_register(evdev, NULL, NULL);
-	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to unregister flush callback");
+	if (ret)
+		return ret;
 	RTE_TEST_ASSERT_EQUAL(count, MAX_EVENTS, "Stop flush lost queued events");
 	RTE_TEST_ASSERT_EQUAL(rte_mempool_in_use_count(eventdev_test_mempool), 0,
 		"Stop left mbufs checked out of the test pool");
@@ -1744,8 +1755,8 @@ validate_queue_to_port_single_link(uint32_t index, uint8_t port,
 {
 	RTE_SET_USED(index);
 	RTE_TEST_ASSERT_EQUAL(port, ev->queue_id,
-				"queue mismatch enq=%d deq =%d",
-				port, ev->queue_id);
+		"queue mismatch enq=%d deq =%d",
+		port, ev->queue_id);
 	return 0;
 }
 
@@ -1756,37 +1767,34 @@ validate_queue_to_port_single_link(uint32_t index, uint8_t port,
 static int
 test_queue_to_port_single_link(void)
 {
-	int i, nr_links, ret;
-
-	uint32_t port_count;
+	int ret;
+	uint32_t port_count, queue_count, nr_links, total_events, i;
+	uint32_t dq_events, total_dqs = 0;
+	uint8_t queue;
 
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 				RTE_EVENT_DEV_ATTR_PORT_COUNT,
 				&port_count), "Port count get failed");
 
-	/* Unlink all connections that created in eventdev_setup */
-	for (i = 0; i < (int)port_count; i++) {
-		ret = rte_event_port_unlink(evdev, i, NULL, 0);
-		RTE_TEST_ASSERT(ret >= 0,
-				"Failed to unlink all queues port=%d", i);
-	}
-
-	uint32_t queue_count;
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0), "Failed to unlink queues");
 
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 			    RTE_EVENT_DEV_ATTR_QUEUE_COUNT,
 			    &queue_count), "Queue count get failed");
 
 	nr_links = RTE_MIN(port_count, queue_count);
-	const unsigned int total_events = MAX_EVENTS / nr_links;
+	RTE_TEST_ASSERT(nr_links, "No queue-to-port links available");
+	total_events = RTE_MAX(1U, MAX_EVENTS / nr_links);
 
-	/* Link queue x to port x and inject events to queue x through port x */
 	for (i = 0; i < nr_links; i++) {
-		uint8_t queue = (uint8_t)i;
-
+		queue = i;
 		ret = rte_event_port_link(evdev, i, &queue, NULL, 1);
 		RTE_TEST_ASSERT(ret == 1, "Failed to link queue to port %d", i);
+	}
 
+	/* Link queue x to port x and inject events to queue x through port x */
+	for (i = 0; i < nr_links; i++) {
+		queue = i;
 		ret = inject_events(
 			0x100 /*flow_id */,
 			RTE_EVENT_TYPE_CPU /* event_type */,
@@ -1796,16 +1804,20 @@ test_queue_to_port_single_link(void)
 			i /* port */,
 			total_events /* events */);
 		if (ret)
-			return -1;
+			return ret;
 	}
 
 	/* Verify the events generated from correct queue */
 	for (i = 0; i < nr_links; i++) {
 		ret = consume_events(i /* port */, total_events,
+				&dq_events,
 				validate_queue_to_port_single_link);
 		if (ret)
-			return -1;
+			return ret;
+		total_dqs += dq_events;
 	}
+	RTE_TEST_ASSERT_EQUAL(total_dqs, total_events * nr_links,
+		"Queue-to-port dequeue count mismatch");
 
 	return 0;
 }
@@ -1816,8 +1828,8 @@ validate_queue_to_port_multi_link(uint32_t index, uint8_t port,
 {
 	RTE_SET_USED(index);
 	RTE_TEST_ASSERT_EQUAL(port, (ev->queue_id & 0x1),
-				"queue mismatch enq=%d deq =%d",
-				port, ev->queue_id);
+		"queue mismatch enq=%d deq =%d",
+		port, ev->queue_id);
 	return 0;
 }
 
@@ -1828,14 +1840,12 @@ validate_queue_to_port_multi_link(uint32_t index, uint8_t port,
 static int
 test_queue_to_port_multi_link(void)
 {
-	int ret, port0_events = 0, port1_events = 0;
-	uint8_t queue, port;
-	uint32_t nr_queues = 0;
-	uint32_t nr_ports = 0;
-
-	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
-			    RTE_EVENT_DEV_ATTR_QUEUE_COUNT,
-			    &nr_queues), "Queue count get failed");
+	int ret;
+	uint32_t nr_queues, nr_ports, queue, total_events, dq_events;
+	uint32_t port0_events = 0, port1_events = 0;
+	uint8_t port, even_count = 0, odd_count = 0;
+	uint8_t even_queues[DPAA2_EVENT_MAX_QUEUES];
+	uint8_t odd_queues[DPAA2_EVENT_MAX_QUEUES];
 
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 				RTE_EVENT_DEV_ATTR_QUEUE_COUNT,
@@ -1844,28 +1854,30 @@ test_queue_to_port_multi_link(void)
 				RTE_EVENT_DEV_ATTR_PORT_COUNT,
 				&nr_ports), "Port count get failed");
 
-	if (nr_ports < 2) {
-		dpaa2_evdev_err("%s: Not enough ports to test ports=%d",
-				__func__, nr_ports);
-		return 0;
+	if (nr_ports < 2 || nr_queues < 2) {
+		dpaa2_evdev_err("%s: Need two ports and queues, ports=%u queues=%u",
+			__func__, nr_ports, nr_queues);
+		return -ENOTSUP;
 	}
+	RTE_TEST_ASSERT(nr_queues <= RTE_DIM(even_queues), "Too many event queues");
 
-	/* Unlink all connections that created in eventdev_setup */
-	for (port = 0; port < nr_ports; port++) {
-		ret = rte_event_port_unlink(evdev, port, NULL, 0);
-		RTE_TEST_ASSERT(ret >= 0, "Failed to unlink all queues port=%d",
-					port);
-	}
+	RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0), "Failed to unlink queues");
 
-	const unsigned int total_events = MAX_EVENTS / nr_queues;
+	for (queue = 0; queue < nr_queues; queue++) {
+		if (queue & 1)
+			odd_queues[odd_count++] = queue;
+		else
+			even_queues[even_count++] = queue;
+	}
+	ret = rte_event_port_link(evdev, 0, even_queues, NULL, even_count);
+	RTE_TEST_ASSERT_EQUAL(ret, even_count, "Failed to link all even queues");
+	ret = rte_event_port_link(evdev, 1, odd_queues, NULL, odd_count);
+	RTE_TEST_ASSERT_EQUAL(ret, odd_count, "Failed to link all odd queues");
+	total_events = RTE_MAX(1U, MAX_EVENTS / nr_queues);
 
 	/* Link all even number of queues to port0 and odd numbers to port 1*/
 	for (queue = 0; queue < nr_queues; queue++) {
 		port = queue & 0x1;
-		ret = rte_event_port_link(evdev, port, &queue, NULL, 1);
-		RTE_TEST_ASSERT(ret == 1, "Failed to link queue=%d to port=%d",
-					queue, port);
-
 		ret = inject_events(
 			0x100 /*flow_id */,
 			RTE_EVENT_TYPE_CPU /* event_type */,
@@ -1875,7 +1887,7 @@ test_queue_to_port_multi_link(void)
 			port /* port */,
 			total_events /* events */);
 		if (ret)
-			return -1;
+			return ret;
 
 		if (port == 0)
 			port0_events += total_events;
@@ -1883,14 +1895,23 @@ test_queue_to_port_multi_link(void)
 			port1_events += total_events;
 	}
 
-	ret = consume_events(0 /* port */, port0_events,
-				validate_queue_to_port_multi_link);
+	dq_events = 0;
+	ret = consume_events(0/* port */, port0_events, &dq_events,
+			validate_queue_to_port_multi_link);
 	if (ret)
-		return -1;
-	ret = consume_events(1 /* port */, port1_events,
-				validate_queue_to_port_multi_link);
+		return ret;
+	RTE_TEST_ASSERT(dq_events == port0_events,
+		"dq_events(%d) != port0_events(%d)",
+		dq_events, port0_events);
+
+	dq_events = 0;
+	ret = consume_events(1/* port */, port1_events, &dq_events,
+			validate_queue_to_port_multi_link);
 	if (ret)
-		return -1;
+		return ret;
+	RTE_TEST_ASSERT(dq_events == port1_events,
+		"dq_events(%d) != port1_events(%d)",
+		dq_events, port1_events);
 
 	return 0;
 }
@@ -1898,19 +1919,24 @@ test_queue_to_port_multi_link(void)
 static void dpaa2_test_run(int (*setup)(void), void (*tdown)(void),
 		int (*test)(void), const char *name)
 {
+	int ret;
+
 	if (failed)
 		return;
-	if (setup() < 0) {
-		DPAA2_EVENTDEV_INFO("Error setting up test %s", name);
+	ret = setup();
+	if (ret)
+		DPAA2_EVENTDEV_INFO("Error setting up test %s: %d", name, ret);
+	else
+		ret = test();
+	if (ret == -ENOTSUP) {
 		unsupported++;
+		DPAA2_EVENTDEV_INFO("%s Not supported", name);
+	} else if (ret) {
+		failed++;
+		DPAA2_EVENTDEV_INFO("%s Failed: %d", name, ret);
 	} else {
-		if (test() < 0) {
-			failed++;
-			DPAA2_EVENTDEV_INFO("%s Failed", name);
-		} else {
-			passed++;
-			DPAA2_EVENTDEV_INFO("%s Passed", name);
-		}
+		passed++;
+		DPAA2_EVENTDEV_INFO("%s Passed", name);
 	}
 
 	total++;
@@ -1923,6 +1949,7 @@ test_eventdev_dpaa2(void)
 	struct dpaa2_eventdev *priv;
 	int ret;
 
+	total = passed = failed = unsupported = 0;
 	ret = testsuite_setup();
 	if (ret)
 		return ret;
-- 
2.43.0


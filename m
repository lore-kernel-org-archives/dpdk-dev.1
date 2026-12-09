Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C79606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=WKBa6LJc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1629942709;
	Wed,  9 Dec 2026 13:06:19 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 77C9140A75
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:16 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 53C9C6000091;
 Wed,  9 Dec 2026 13:06:16 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dqb5Ti8EMAsQ; Wed,  9 Dec 2026 13:06:15 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id ADF78600009B;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com ADF78600009B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817975;
 bh=hJkUtFTJiK41LJEvvHtkOFYLa5lc8fQsj+eKAPS9TGg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=WKBa6LJcKVbIdkxnTzfLPB4F2r9ksnQRkA3v/Sk9EbOqcLQB6VWTUECcjpsO58VPS
 b48ei7VqH7i8gC3jxIufCJC8R4JregPsh25zkuTu7KJ9pVFXeoyXRX9dJ2s48d0dGt
 lHzMlejkxMDd9VLRos5mLc6OHFJLKKC/yYd1FAbqYzlIFEWT5zbFDDx6QfL7m7dwQD
 SpCuRt0Jv/NQXF9ei4ZPsN1nQYTlrXETc8BGsmSubAo6fCtmblSBNEwZCv/t6ZfO5t
 gieDmU0MOtAQmAkqwfteoL6frYRTj6p730Vb4ZRkXvC4/sm0aJCNCtCaOe+pq61/oB
 r7cFneIZ23N9w==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D8FF71800229;
 Wed,  9 Dec 2026 20:06:13 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 7/9] examples: add configurable event dequeue timeout
Date: Wed,  9 Dec 2026 17:36:06 +0530
Message-ID: <20261209120608.1859214-8-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
References: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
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

Add --event-dequeue-timeout to l2fwd-event and l3fwd, accepting
integer seconds from 0 to 4. Zero preserves existing behavior.

Configure the global event device timeout and convert it to
device-specific ticks for all event dequeue paths.

Document the option, PMD limits and usage examples.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/sample_app_ug/l2_forward_event.rst | 21 +++++++++++++
 doc/guides/sample_app_ug/l3_forward.rst       | 23 ++++++++++++++
 examples/common/event/eventdev_common.c       | 30 +++++++++++++++++++
 examples/common/event/eventdev_common.h       |  5 ++++
 examples/l2fwd-event/l2fwd_common.h           |  1 +
 examples/l2fwd-event/l2fwd_event.c            |  7 +++--
 examples/l2fwd-event/l2fwd_event.h            |  1 +
 examples/l2fwd-event/main.c                   | 26 ++++++++++++++++
 examples/l3fwd/l3fwd_em.c                     |  6 ++--
 examples/l3fwd/l3fwd_event.c                  |  1 +
 examples/l3fwd/l3fwd_event.h                  |  1 +
 examples/l3fwd/l3fwd_fib.c                    |  4 +--
 examples/l3fwd/l3fwd_lpm.c                    |  6 ++--
 examples/l3fwd/main.c                         | 28 ++++++++++++++++-
 14 files changed, 148 insertions(+), 12 deletions(-)

diff --git a/doc/guides/sample_app_ug/l2_forward_event.rst b/doc/guides/sample_app_ug/l2_forward_event.rst
index d6096a4aec..a1f05c53ce 100644
--- a/doc/guides/sample_app_ug/l2_forward_event.rst
+++ b/doc/guides/sample_app_ug/l2_forward_event.rst
@@ -57,6 +57,7 @@ The application requires a number of command line options:
                                                         [--[no-]mac-updating]
                                                         [--mode=MODE]
                                                         [--eventq-sched=SCHED_MODE]
+                                                        [--event-dequeue-timeout=SECONDS]
                                                         [--event-vector [--event-vector-size SIZE] [--event-vector-tmo NS]]
 
 where,
@@ -79,6 +80,19 @@ where,
 
 *   --event-vector-tmo: Max timeout to form vector in nanoseconds if event vectorization is enabled.
 
+``--event-dequeue-timeout=SECONDS``
+   Set the event dequeue timeout to an integer number of seconds from 0 to 4
+   (default: 0). This option is valid only in eventdev mode.
+
+   Zero preserves the existing timeout configuration and passes zero timeout
+   ticks to dequeue calls. A positive value configures the global event device
+   timeout in nanoseconds and is converted to device-specific dequeue ticks.
+   The maximum integer value is limited by the 32-bit nanosecond configuration
+   field; the selected event PMD may impose a lower limit.
+
+   Waiting and interrupt-based wakeups depend on the selected event PMD;
+   this option does not guarantee interrupt-based wakeups.
+
 Sample usage commands are given below to run the application into different modes:
 
 Poll mode with 4 lcores, 16 ports and 8 RX queues per lcore and MAC address updating enabled,
@@ -101,6 +115,13 @@ or
 
     ./<build_dir>/examples/dpdk-l2fwd-event -l 0-3 -- -q 8 -p ffff --mode=eventdev --eventq-sched=ordered
 
+For an event PMD that supports a one-second dequeue timeout, use:
+
+.. code-block:: console
+
+    ./<build_dir>/examples/dpdk-l2fwd-event -l 0-3 -- -p ffff \
+        --mode=eventdev --eventq-sched=ordered --event-dequeue-timeout=1
+
 Refer to the *DPDK Getting Started Guide* for general information on running
 applications and Environment Abstraction Layer (EAL) options.
 
diff --git a/doc/guides/sample_app_ug/l3_forward.rst b/doc/guides/sample_app_ug/l3_forward.rst
index fc03a2e196..73be5913ae 100644
--- a/doc/guides/sample_app_ug/l3_forward.rst
+++ b/doc/guides/sample_app_ug/l3_forward.rst
@@ -93,6 +93,7 @@ The application has a number of command line options::
                              [--per-port-pool]
                              [--mode]
                              [--eventq-sched]
+                             [--event-dequeue-timeout=SECONDS]
                              [--event-eth-rxqs]
                              [--event-vector [--event-vector-size SIZE] [--event-vector-tmo NS]]
                              [--alg ALG]
@@ -174,6 +175,19 @@ Where,
 * ``-L:`` Optional, enable longest prefix match,
   legacy flag, please use ``--lookup=lpm`` instead.
 
+``--event-dequeue-timeout=SECONDS``
+   Set the event dequeue timeout to an integer number of seconds from 0 to 4
+   (default: 0). This option is valid only in eventdev mode.
+
+   Zero preserves the existing timeout configuration and passes zero timeout
+   ticks to dequeue calls. A positive value configures the global event device
+   timeout in nanoseconds and is converted to device-specific dequeue ticks.
+   The maximum integer value is limited by the 32-bit nanosecond configuration
+   field; the selected event PMD may impose a lower limit.
+
+   Waiting and interrupt-based wakeups depend on the selected event PMD;
+   this option does not guarantee interrupt-based wakeups.
+
 
 For example, consider a dual processor socket platform with 8 physical cores, where cores 0-7 and 16-23 appear on socket 0,
 while cores 8-15 and 24-31 appear on socket 1.
@@ -233,6 +247,15 @@ In this command:
 *   The --eventq-sched option enables synchronization method of event queue
     so that packets will be scheduled accordingly.
 
+For an event PMD that supports a one-second dequeue timeout, use:
+
+.. code-block:: console
+
+    ./<build_dir>/examples/dpdk-l3fwd -l 0-3 -a <event device> \
+        -- -p 0x03 --mode=eventdev --eventq-sched=ordered \
+        --event-dequeue-timeout=1 \
+        --rule_ipv4="rule_ipv4.cfg" --rule_ipv6="rule_ipv6.cfg"
+
 If application uses S/W scheduler, it uses following DPDK services:
 
 *   Software scheduler
diff --git a/examples/common/event/eventdev_common.c b/examples/common/event/eventdev_common.c
index 4cb63fbc5a..adcafb3ee1 100644
--- a/examples/common/event/eventdev_common.c
+++ b/examples/common/event/eventdev_common.c
@@ -17,6 +17,23 @@
 #include <rte_mbuf.h>
 #include <rte_mempool.h>
 #include <rte_service.h>
+#include <rte_time.h>
+
+int
+eventdev_common_parse_dequeue_timeout(const char *arg, uint32_t *timeout_ns)
+{
+	uint64_t seconds;
+	char *end;
+
+	if (arg[0] < '0' || arg[0] > '9')
+		return -EINVAL;
+	errno = 0;
+	seconds = strtoul(arg, &end, 10);
+	if (errno || *end != '\0' || seconds > UINT32_MAX / NSEC_PER_SEC)
+		return -EINVAL;
+	*timeout_ns = (uint32_t)(seconds * NSEC_PER_SEC);
+	return 0;
+}
 
 int
 eventdev_common_capability_setup(struct eventdev_common *rsrc,
@@ -43,6 +60,7 @@ eventdev_common_device_setup(struct eventdev_common *rsrc,
 {
 	/* Configures event device as per below configuration. 8< */
 	struct rte_event_dev_config event_d_conf = {
+		.dequeue_timeout_ns = config->dequeue_timeout_ns,
 		.nb_events_limit = 4096,
 		.nb_event_queue_flows = 1024,
 		.nb_event_port_dequeue_depth = 128,
@@ -419,11 +437,23 @@ eventdev_common_resource_setup(struct eventdev_common *rsrc,
 	const struct eventdev_common_config *config)
 {
 	uint32_t event_queue_cfg;
+	int ret;
 
 	event_queue_cfg = eventdev_common_device_setup(rsrc, config);
 	eventdev_common_queue_setup(rsrc, config, event_queue_cfg);
 	eventdev_common_port_setup(rsrc);
 	eventdev_common_adapter_setup(rsrc, config);
+	rsrc->dequeue_timeout_ticks = 0;
+	if (config->dequeue_timeout_ns) {
+		ret = rte_event_dequeue_timeout_ticks(rsrc->event_d_id,
+			config->dequeue_timeout_ns, &rsrc->dequeue_timeout_ticks);
+		if (ret)
+			rte_panic("Failed to convert event dequeue timeout %u ns: %d\n",
+				config->dequeue_timeout_ns, ret);
+		if (!rsrc->dequeue_timeout_ticks)
+			rte_panic("Event dequeue timeout %u ns converted to zero ticks\n",
+				config->dequeue_timeout_ns);
+	}
 	return rte_event_dev_start(rsrc->event_d_id);
 }
 
diff --git a/examples/common/event/eventdev_common.h b/examples/common/event/eventdev_common.h
index 569efa4ca6..caec8410f0 100644
--- a/examples/common/event/eventdev_common.h
+++ b/examples/common/event/eventdev_common.h
@@ -47,6 +47,7 @@ struct eventdev_common {
 	struct event_ports evp;
 	struct event_rx_adptr rx_adptr;
 	struct event_tx_adptr tx_adptr;
+	uint64_t dequeue_timeout_ticks; /**< PMD-specific worker timeout. */
 	uint8_t event_d_id;
 	uint8_t tx_mode_q;
 	uint8_t deq_depth; /**< Actual configured worker-port dequeue depth. */
@@ -74,6 +75,7 @@ struct eventdev_common_config {
 	struct eventdev_common_vector vector;
 	const char *adapter_alloc_error;
 	uint32_t port_mask;
+	uint32_t dequeue_timeout_ns; /**< Zero retains the device default. */
 	uint16_t num_workers;
 	uint8_t sched_type;
 };
@@ -88,6 +90,9 @@ struct eventdev_common_config {
 int eventdev_common_capability_setup(struct eventdev_common *rsrc,
 	uint16_t *failed_port);
 
+/** Parse decimal integer seconds into nanoseconds; callers report invalid input. */
+int eventdev_common_parse_dequeue_timeout(const char *arg, uint32_t *timeout_ns);
+
 static inline int
 eventdev_common_get_free_event_port(struct event_ports *evp)
 {
diff --git a/examples/l2fwd-event/l2fwd_common.h b/examples/l2fwd-event/l2fwd_common.h
index b5d8b6dcdf..d34fbd4371 100644
--- a/examples/l2fwd-event/l2fwd_common.h
+++ b/examples/l2fwd-event/l2fwd_common.h
@@ -81,6 +81,7 @@ struct __rte_cache_aligned l2fwd_resources {
 	uint16_t nb_rxd;
 	uint16_t nb_txd;
 	uint32_t enabled_port_mask;
+	uint32_t dequeue_timeout_ns;
 	uint64_t timer_period;
 	struct rte_mempool *pktmbuf_pool;
 	struct rte_mempool *evt_vec_pool;
diff --git a/examples/l2fwd-event/l2fwd_event.c b/examples/l2fwd-event/l2fwd_event.c
index 1e61a4ccfb..608c726265 100644
--- a/examples/l2fwd-event/l2fwd_event.c
+++ b/examples/l2fwd-event/l2fwd_event.c
@@ -127,7 +127,8 @@ l2fwd_event_loop_single(struct l2fwd_resources *rsrc, const uint32_t flags)
 
 	while (!rsrc->force_quit) {
 		/* Read packet from eventdev */
-		deq = rte_event_dequeue_burst(event_d_id, port_id, &ev, 1, 0);
+		deq = rte_event_dequeue_burst(event_d_id, port_id, &ev, 1,
+			evt_rsrc->dequeue_timeout_ticks);
 		if (!deq)
 			continue;
 
@@ -173,7 +174,7 @@ l2fwd_event_loop_burst(struct l2fwd_resources *rsrc, const uint32_t flags)
 	while (!rsrc->force_quit) {
 		/* Read packet from eventdev. 8< */
 		nb_rx = rte_event_dequeue_burst(event_d_id, port_id, ev,
-						deq_len, 0);
+			deq_len, evt_rsrc->dequeue_timeout_ticks);
 		if (nb_rx == 0)
 			continue;
 
@@ -349,7 +350,7 @@ l2fwd_event_loop_vector(struct l2fwd_resources *rsrc, const uint32_t flags)
 
 	while (!rsrc->force_quit) {
 		nb_rx = rte_event_dequeue_burst(event_d_id, port_id, ev,
-						deq_len, 0);
+			deq_len, evt_rsrc->dequeue_timeout_ticks);
 		if (nb_rx == 0)
 			continue;
 
diff --git a/examples/l2fwd-event/l2fwd_event.h b/examples/l2fwd-event/l2fwd_event.h
index 4678047d64..19aaf6fbf4 100644
--- a/examples/l2fwd-event/l2fwd_event.h
+++ b/examples/l2fwd-event/l2fwd_event.h
@@ -31,6 +31,7 @@ l2fwd_event_config(struct l2fwd_resources *rsrc)
 			.enabled = rsrc->evt_vec.enabled,
 		},
 		.port_mask = rsrc->enabled_port_mask,
+		.dequeue_timeout_ns = rsrc->dequeue_timeout_ns,
 		.adapter_alloc_error = "Failed to allocate memery for Rx adapter\n",
 		.num_workers = rte_lcore_count() - 1 -
 			(evt->tx_mode_q ? rte_service_lcore_count() : 0),
diff --git a/examples/l2fwd-event/main.c b/examples/l2fwd-event/main.c
index 6ac4c410ff..6a32d6846c 100644
--- a/examples/l2fwd-event/main.c
+++ b/examples/l2fwd-event/main.c
@@ -3,6 +3,7 @@
  * Copyright 2026 NXP
  */
 
+#include <rte_cycles.h>
 #include <rte_string_fns.h>
 
 #include "l2fwd_event.h"
@@ -26,6 +27,9 @@ l2fwd_event_usage(const char *prgname)
 	       "  --eventq-sched: Event queue schedule type, ordered, atomic or parallel.\n"
 	       "                  Default: atomic\n"
 	       "                  Valid only if --mode=eventdev\n"
+	       "  --event-dequeue-timeout SECONDS: Dequeue wait in integer seconds (0-4).\n"
+	       "      Default: 0 keeps existing behavior; subject to device timeout limits.\n"
+	       "      Valid only in eventdev mode; positive values also idle the main lcore.\n"
 	       "  --event-vector:  Enable event vectorization.\n"
 	       "  --event-vector-size: Max vector size if event vectorization is enabled.\n"
 	       "  --event-vector-tmo: Max timeout to form vector in nanoseconds if event vectorization is enabled\n"
@@ -177,6 +181,7 @@ static const char short_options[] =
 #define CMD_LINE_OPT_NO_MAC_UPDATING "no-mac-updating"
 #define CMD_LINE_OPT_MODE "mode"
 #define CMD_LINE_OPT_EVENTQ_SCHED "eventq-sched"
+#define CMD_LINE_OPT_DEQUEUE_TIMEOUT "event-dequeue-timeout"
 #define CMD_LINE_OPT_PORT_PAIR_CONF "config"
 #define CMD_LINE_OPT_ENABLE_VECTOR "event-vector"
 #define CMD_LINE_OPT_VECTOR_SIZE "event-vector-size"
@@ -191,6 +196,7 @@ enum {
 	CMD_LINE_OPT_MIN_NUM = 256,
 	CMD_LINE_OPT_MODE_NUM,
 	CMD_LINE_OPT_EVENTQ_SCHED_NUM,
+	CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM,
 	CMD_LINE_OPT_PORT_PAIR_CONF_NUM,
 	CMD_LINE_OPT_ENABLE_VECTOR_NUM,
 	CMD_LINE_OPT_VECTOR_SIZE_NUM,
@@ -209,6 +215,8 @@ l2fwd_event_parse_args(int argc, char **argv, struct l2fwd_resources *rsrc)
 							CMD_LINE_OPT_MODE_NUM},
 		{ CMD_LINE_OPT_EVENTQ_SCHED, required_argument, NULL,
 						CMD_LINE_OPT_EVENTQ_SCHED_NUM},
+		{ CMD_LINE_OPT_DEQUEUE_TIMEOUT, required_argument, NULL,
+						CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM},
 		{ CMD_LINE_OPT_PORT_PAIR_CONF, required_argument, NULL,
 					CMD_LINE_OPT_PORT_PAIR_CONF_NUM},
 		{CMD_LINE_OPT_ENABLE_VECTOR, no_argument, NULL,
@@ -224,6 +232,7 @@ l2fwd_event_parse_args(int argc, char **argv, struct l2fwd_resources *rsrc)
 	uint16_t port_id;
 	int option_index;
 	char **argvopt;
+	bool dequeue_timeout_set = false;
 
 	/* Reset l2fwd_dst_ports. 8< */
 	for (port_id = 0; port_id < RTE_MAX_ETHPORTS; port_id++)
@@ -277,6 +286,17 @@ l2fwd_event_parse_args(int argc, char **argv, struct l2fwd_resources *rsrc)
 			l2fwd_event_parse_eventq_sched(optarg, rsrc);
 			break;
 
+		case CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM:
+			ret = eventdev_common_parse_dequeue_timeout(optarg,
+				&rsrc->dequeue_timeout_ns);
+			if (ret) {
+				printf("Invalid dequeue timeout '%s'\n", optarg);
+				l2fwd_event_usage(prgname);
+				return -1;
+			}
+			dequeue_timeout_set = true;
+			break;
+
 		case CMD_LINE_OPT_PORT_PAIR_CONF_NUM:
 			ret = l2fwd_parse_port_pair_config(optarg, rsrc);
 			if (ret) {
@@ -308,6 +328,12 @@ l2fwd_event_parse_args(int argc, char **argv, struct l2fwd_resources *rsrc)
 
 	rsrc->mac_updating = mac_updating;
 
+	if (dequeue_timeout_set && !rsrc->event_mode) {
+		printf("event-dequeue-timeout is valid only in eventdev mode\n");
+		l2fwd_event_usage(prgname);
+		return -1;
+	}
+
 	if (rsrc->evt_vec.enabled && !rsrc->evt_vec.size) {
 		rsrc->evt_vec.size = VECTOR_SIZE_DEFAULT;
 		printf("vector size set to default (%" PRIu16 ")\n",
diff --git a/examples/l3fwd/l3fwd_em.c b/examples/l3fwd/l3fwd_em.c
index dcf54e39ed..b9f33e3a59 100644
--- a/examples/l3fwd/l3fwd_em.c
+++ b/examples/l3fwd/l3fwd_em.c
@@ -691,7 +691,7 @@ em_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 	RTE_LOG(INFO, L3FWD, "entering %s on lcore %u\n", __func__, lcore_id);
 	while (!force_quit) {
 		deq = rte_event_dequeue_burst(event_d_id, event_p_id, &ev, 1,
-					      0);
+			com->dequeue_timeout_ticks);
 		if (!deq)
 			continue;
 
@@ -755,7 +755,7 @@ em_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 	while (!force_quit) {
 		/* Read events from RX queues */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id,
-				events, deq_len, 0);
+				events, deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
@@ -871,7 +871,7 @@ em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc, const uint8_t flags
 	while (!force_quit) {
 		/* Read events from RX queues */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id, events,
-						 deq_len, 0);
+			deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
diff --git a/examples/l3fwd/l3fwd_event.c b/examples/l3fwd/l3fwd_event.c
index 3abc4ecb74..04890bb242 100644
--- a/examples/l3fwd/l3fwd_event.c
+++ b/examples/l3fwd/l3fwd_event.c
@@ -80,6 +80,7 @@ l3fwd_event_resource_setup(struct rte_mempool **vector_pool,
 	config.vector.size = evt_rsrc->vector_size;
 	config.vector.enabled = evt_rsrc->vector_enabled && !evt_rsrc->common.tx_mode_q;
 	config.vector.per_port_pool = per_port_pool;
+	config.dequeue_timeout_ns = evt_rsrc->dequeue_timeout_ns;
 	config.port_mask = enabled_port_mask,
 	config.adapter_alloc_error = "Failed to allocate memory for Rx adapter\n",
 	config.num_workers = rte_lcore_count() -
diff --git a/examples/l3fwd/l3fwd_event.h b/examples/l3fwd/l3fwd_event.h
index 050a2b0be5..103dd93831 100644
--- a/examples/l3fwd/l3fwd_event.h
+++ b/examples/l3fwd/l3fwd_event.h
@@ -30,6 +30,7 @@ struct l3fwd_event_resources {
 	uint8_t vector_enabled;
 	uint16_t eth_rx_queues;
 	uint16_t vector_size;
+	uint32_t dequeue_timeout_ns;
 	uint64_t vector_tmo_ns;
 };
 
diff --git a/examples/l3fwd/l3fwd_fib.c b/examples/l3fwd/l3fwd_fib.c
index 6e38dda5f6..0915960f24 100644
--- a/examples/l3fwd/l3fwd_fib.c
+++ b/examples/l3fwd/l3fwd_fib.c
@@ -290,7 +290,7 @@ fib_event_loop(struct l3fwd_event_resources *evt_rsrc,
 	while (!force_quit) {
 		/* Read events from RX queues. */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id,
-				events, deq_len, 0);
+			events, deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
@@ -545,7 +545,7 @@ fib_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 	while (!force_quit) {
 		/* Read events from RX queues. */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id, events,
-						 deq_len, 0);
+			deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
diff --git a/examples/l3fwd/l3fwd_lpm.c b/examples/l3fwd/l3fwd_lpm.c
index e95acf005c..be733b952f 100644
--- a/examples/l3fwd/l3fwd_lpm.c
+++ b/examples/l3fwd/l3fwd_lpm.c
@@ -276,7 +276,7 @@ lpm_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 	RTE_LOG(INFO, L3FWD, "entering %s on lcore %u\n", __func__, lcore_id);
 	while (!force_quit) {
 		deq = rte_event_dequeue_burst(event_d_id, event_p_id, &ev, 1,
-					      0);
+			com->dequeue_timeout_ticks);
 		if (!deq)
 			continue;
 
@@ -332,7 +332,7 @@ lpm_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 	while (!force_quit) {
 		/* Read events from RX queues */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id,
-				events, deq_len, 0);
+				events, deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
@@ -467,7 +467,7 @@ lpm_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 	while (!force_quit) {
 		/* Read events from RX queues */
 		nb_deq = rte_event_dequeue_burst(event_d_id, event_p_id, events,
-						 deq_len, 0);
+			deq_len, com->dequeue_timeout_ticks);
 		if (nb_deq == 0) {
 			rte_pause();
 			continue;
diff --git a/examples/l3fwd/main.c b/examples/l3fwd/main.c
index 8174266cc9..fe862042e6 100644
--- a/examples/l3fwd/main.c
+++ b/examples/l3fwd/main.c
@@ -406,7 +406,7 @@ print_usage(const char *prgname)
 		" [--per-port-pool]"
 		" [--mode]"
 #ifdef RTE_LIB_EVENTDEV
-		" [--eventq-sched]"
+		" [--eventq-sched] [--event-dequeue-timeout SECONDS]"
 		" [--event-eth-rxqs]"
 		" [--event-vector [--event-vector-size SIZE] [--event-vector-tmo NS]]"
 #endif
@@ -447,6 +447,9 @@ print_usage(const char *prgname)
 		"                  ordered, atomic or parallel.\n"
 		"                  Default: atomic\n"
 		"                  Valid only if --mode=eventdev\n"
+		"  --event-dequeue-timeout SECONDS: Dequeue wait in integer seconds (0-4).\n"
+		"      Default: 0 keeps existing behavior; subject to device timeout limits.\n"
+		"      Valid only in eventdev mode.\n"
 		"  --event-eth-rxqs: Number of ethernet RX queues per device.\n"
 		"                    Default: 1\n"
 		"                    Valid only if --mode=eventdev\n"
@@ -771,6 +774,7 @@ static const char short_options[] =
 #define CMD_LINE_OPT_PER_PORT_POOL "per-port-pool"
 #define CMD_LINE_OPT_MODE "mode"
 #define CMD_LINE_OPT_EVENTQ_SYNC "eventq-sched"
+#define CMD_LINE_OPT_DEQUEUE_TIMEOUT "event-dequeue-timeout"
 #define CMD_LINE_OPT_EVENT_ETH_RX_QUEUES "event-eth-rxqs"
 #define CMD_LINE_OPT_LOOKUP "lookup"
 #define CMD_LINE_OPT_ENABLE_VECTOR "event-vector"
@@ -807,6 +811,7 @@ enum {
 	CMD_LINE_OPT_PARSE_PER_PORT_POOL,
 	CMD_LINE_OPT_MODE_NUM,
 	CMD_LINE_OPT_EVENTQ_SYNC_NUM,
+	CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM,
 	CMD_LINE_OPT_EVENT_ETH_RX_QUEUES_NUM,
 	CMD_LINE_OPT_LOOKUP_NUM,
 	CMD_LINE_OPT_ENABLE_VECTOR_NUM,
@@ -833,6 +838,7 @@ static const struct option lgopts[] = {
 	{CMD_LINE_OPT_PER_PORT_POOL, 0, 0, CMD_LINE_OPT_PARSE_PER_PORT_POOL},
 	{CMD_LINE_OPT_MODE, 1, 0, CMD_LINE_OPT_MODE_NUM},
 	{CMD_LINE_OPT_EVENTQ_SYNC, 1, 0, CMD_LINE_OPT_EVENTQ_SYNC_NUM},
+	{CMD_LINE_OPT_DEQUEUE_TIMEOUT, 1, 0, CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM},
 	{CMD_LINE_OPT_EVENT_ETH_RX_QUEUES, 1, 0,
 					CMD_LINE_OPT_EVENT_ETH_RX_QUEUES_NUM},
 	{CMD_LINE_OPT_LOOKUP, 1, 0, CMD_LINE_OPT_LOOKUP_NUM},
@@ -874,6 +880,7 @@ parse_args(int argc, char **argv)
 #ifdef RTE_LIB_EVENTDEV
 	uint8_t eventq_sched = 0;
 	uint8_t eth_rx_q = 0;
+	bool dequeue_timeout_set = false;
 	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
 #endif
 	int speed_num;
@@ -1011,6 +1018,19 @@ parse_args(int argc, char **argv)
 			eth_rx_q = 1;
 			break;
 
+		case CMD_LINE_OPT_DEQUEUE_TIMEOUT_NUM:
+			ret = eventdev_common_parse_dequeue_timeout(optarg,
+				&evt_rsrc->dequeue_timeout_ns);
+			if (ret) {
+				fprintf(stderr,
+					"Invalid dequeue timeout '%s': use integer seconds 0-4\n",
+					optarg);
+				print_usage(prgname);
+				return -1;
+			}
+			dequeue_timeout_set = true;
+			break;
+
 		case CMD_LINE_OPT_ENABLE_VECTOR_NUM:
 			printf("event vectorization is enabled\n");
 			evt_rsrc->vector_enabled = 1;
@@ -1072,6 +1092,12 @@ parse_args(int argc, char **argv)
 		return -1;
 	}
 
+	if (dequeue_timeout_set && !evt_rsrc->enabled) {
+		fprintf(stderr, "event-dequeue-timeout is valid only in eventdev mode\n");
+		print_usage(prgname);
+		return -1;
+	}
+
 	if (evt_rsrc->vector_enabled && !evt_rsrc->vector_size) {
 		evt_rsrc->vector_size = VECTOR_SIZE_DEFAULT;
 		fprintf(stderr, "vector size set to default (%" PRIu16 ")\n",
-- 
2.43.0


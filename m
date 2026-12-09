Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA095606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=pBiJ7EVt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3FBFF427CD;
	Wed,  9 Dec 2026 13:06:23 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 0562740E0A
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:18 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id D7C0560000AA;
 Wed,  9 Dec 2026 13:06:17 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lUDtQkSgyJq1; Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 9BCA260000AB;
 Wed,  9 Dec 2026 13:06:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 9BCA260000AB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817974;
 bh=PIThy3fCf40XIQI5AJ7bryQd2eYNJlsXceUq3rCFrB0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=pBiJ7EVtVjPcW4ZgRovKxq607TL/ydKeKGTDtcl5gFihyYVWgPyCxn6JeC94VFn3E
 MW9N4y1yVYezQdRMDB+Y17/MY1cSI5f0O8m6cOLeZPeU8RIgtw2L1sgCE+oHlgZYe/
 7tG0W4ZdyCsfYcP4DExn+zC9H4TmsAFEPOiAAXObyDn7rn5KMfj1lZCXWJKRj4844q
 Whzt/nrfNIgg+KoXKFhxpj8hQJOt/Ah9F4UNUgDb8N25AZNNn8Ae2EFseMc0yH9Kns
 24i1bkL+r40qaTysjd5Kv8JRnB7aWNbcLHsQsUg9haopaydHOZRDRtZyi6k1gdIDcM
 NQRNfSFV6CXQQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A27521800224;
 Wed,  9 Dec 2026 20:06:12 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 4/9] examples/l2fwd-event: reuse common eventdev setup
Date: Wed,  9 Dec 2026 17:36:03 +0530
Message-ID: <20261209120608.1859214-5-prashant.gupta_3@nxp.com>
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

Use the common Eventdev resources and helpers for capability detection,
device, queue and port configuration, Rx/Tx adapter setup, service-core
mapping and worker cleanup.

Remove the duplicated generic and internal-port setup implementations.
Update resource references, build inputs and documentation snippets.

Keep worker selection and application-specific configuration policies
in l2fwd-event.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/sample_app_ug/l2_forward_event.rst |  11 +-
 examples/l2fwd-event/Makefile                 |  10 +-
 examples/l2fwd-event/l2fwd_common.c           |  50 +--
 examples/l2fwd-event/l2fwd_common.h           |   5 +-
 examples/l2fwd-event/l2fwd_event.c            | 221 +++--------
 examples/l2fwd-event/l2fwd_event.h            |  73 ++--
 examples/l2fwd-event/l2fwd_event_generic.c    | 358 ------------------
 .../l2fwd-event/l2fwd_event_internal_port.c   | 329 ----------------
 examples/l2fwd-event/main.c                   |  35 +-
 examples/l2fwd-event/meson.build              |   5 +-
 10 files changed, 117 insertions(+), 980 deletions(-)
 delete mode 100644 examples/l2fwd-event/l2fwd_event_generic.c
 delete mode 100644 examples/l2fwd-event/l2fwd_event_internal_port.c

diff --git a/doc/guides/sample_app_ug/l2_forward_event.rst b/doc/guides/sample_app_ug/l2_forward_event.rst
index b07f989117..d6096a4aec 100644
--- a/doc/guides/sample_app_ug/l2_forward_event.rst
+++ b/doc/guides/sample_app_ug/l2_forward_event.rst
@@ -1,5 +1,6 @@
 ..  SPDX-License-Identifier: BSD-3-Clause
     Copyright(c) 2010-2014 Intel Corporation.
+    Copyright 2026 NXP
 
 L2 Forwarding Eventdev Sample Application
 =========================================
@@ -254,7 +255,7 @@ Application can use either H/W or S/W based event device scheduler
 implementation and supports single instance of event device. It configures event
 device as per the following configuration:
 
-.. literalinclude:: ../../../examples/l2fwd-event/l2fwd_event_generic.c
+.. literalinclude:: ../../../examples/common/event/eventdev_common.c
         :language: c
         :start-after: Configures event device as per below configuration. 8<
         :end-before: >8 End of configuration event device as per below configuration.
@@ -278,7 +279,7 @@ Each Ethernet device is assigned a dedicated event queue which will be linked
 to all available event ports, i.e. each lcore can dequeue packets from any of the
 Ethernet ports.
 
-.. literalinclude:: ../../../examples/l2fwd-event/l2fwd_event_generic.c
+.. literalinclude:: ../../../examples/common/event/eventdev_common.c
         :language: c
         :start-after: Event queue initialization. 8<
         :end-before: >8 End of event queue initialization.
@@ -294,7 +295,7 @@ Each worker thread is assigned a dedicated event port for enq/deq operations
 to/from an event device.
 All event ports are linked to all available event queues.
 
-.. literalinclude:: ../../../examples/l2fwd-event/l2fwd_event_generic.c
+.. literalinclude:: ../../../examples/common/event/eventdev_common.c
         :language: c
         :start-after: Event port initialization. 8<
         :end-before: >8 End of event port initialization.
@@ -304,7 +305,7 @@ In case of S/W scheduler, an extra event port is created by the DPDK library
 which is retrieved by the application.
 It will be used by Tx adapter service.
 
-.. literalinclude:: ../../../examples/l2fwd-event/l2fwd_event_generic.c
+.. literalinclude:: ../../../examples/common/event/eventdev_common.c
         :language: c
         :start-after: Extra port created. 8<
         :end-before: >8 End of extra port created.
@@ -318,7 +319,7 @@ Ethernet port's Rx queues are connected to its respective event queue at
 priority 0 via Rx adapter configuration and Ethernet port's tx queues are
 connected via Tx adapter.
 
-.. literalinclude:: ../../../examples/l2fwd-event/l2fwd_event_internal_port.c
+.. literalinclude:: ../../../examples/common/event/eventdev_common.c
         :language: c
         :start-after: Assigned ethernet port. 8<
         :end-before: >8 End of assigned ethernet port.
diff --git a/examples/l2fwd-event/Makefile b/examples/l2fwd-event/Makefile
index e011e31d1e..8513470b46 100644
--- a/examples/l2fwd-event/Makefile
+++ b/examples/l2fwd-event/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(C) 2019 Marvell International Ltd.
+# Copyright 2026 NXP
 #
 
 # binary name
@@ -10,8 +11,8 @@ SRCS-y := main.c
 SRCS-y += l2fwd_poll.c
 SRCS-y += l2fwd_event.c
 SRCS-y += l2fwd_common.c
-SRCS-y += l2fwd_event_generic.c
-SRCS-y += l2fwd_event_internal_port.c
+EVENT_COMMON_DIR := ../common/event
+SRCS-y += $(EVENT_COMMON_DIR)/eventdev_common.c
 
 PKGCONF ?= pkg-config
 
@@ -33,11 +34,12 @@ LDFLAGS_SHARED = $(shell $(PKGCONF) --libs libdpdk)
 LDFLAGS_STATIC = $(shell $(PKGCONF) --static --libs libdpdk)
 
 CFLAGS += -DALLOW_EXPERIMENTAL_API
+CFLAGS += -I$(EVENT_COMMON_DIR)
 
-build/$(APP)-shared: $(SRCS-y) Makefile $(PC_FILE) | build
+build/$(APP)-shared: $(SRCS-y) $(EVENT_COMMON_DIR)/eventdev_common.h Makefile $(PC_FILE) | build
 	$(CC) $(CFLAGS) $(SRCS-y) -o $@ $(LDFLAGS) $(LDFLAGS_SHARED)
 
-build/$(APP)-static: $(SRCS-y) Makefile $(PC_FILE) | build
+build/$(APP)-static: $(SRCS-y) $(EVENT_COMMON_DIR)/eventdev_common.h Makefile $(PC_FILE) | build
 	$(CC) $(CFLAGS) $(SRCS-y) -o $@ $(LDFLAGS) $(LDFLAGS_STATIC)
 
 build:
diff --git a/examples/l2fwd-event/l2fwd_common.c b/examples/l2fwd-event/l2fwd_common.c
index caacf6cd63..7da801c917 100644
--- a/examples/l2fwd-event/l2fwd_common.c
+++ b/examples/l2fwd-event/l2fwd_common.c
@@ -1,8 +1,10 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #include "l2fwd_common.h"
+#include "eventdev_common.h"
 
 int
 l2fwd_event_init_ports(struct l2fwd_resources *rsrc)
@@ -113,51 +115,3 @@ l2fwd_event_init_ports(struct l2fwd_resources *rsrc)
 
 	return nb_ports_available;
 }
-
-static void
-l2fwd_event_vector_array_free(struct rte_event events[], uint16_t num)
-{
-	uint16_t i;
-
-	for (i = 0; i < num; i++) {
-		rte_pktmbuf_free_bulk(
-			&events[i].vec->mbufs[events[i].vec->elem_offset],
-			events[i].vec->nb_elem);
-		rte_mempool_put(rte_mempool_from_obj(events[i].vec),
-				events[i].vec);
-	}
-}
-
-static void
-l2fwd_event_port_flush(uint8_t event_d_id __rte_unused, struct rte_event ev,
-		       void *args __rte_unused)
-{
-	if (ev.event_type & RTE_EVENT_TYPE_VECTOR)
-		l2fwd_event_vector_array_free(&ev, 1);
-	else
-		rte_pktmbuf_free(ev.mbuf);
-}
-
-void
-l2fwd_event_worker_cleanup(uint8_t event_d_id, uint8_t port_id,
-			   struct rte_event events[], uint16_t nb_enq,
-			   uint16_t nb_deq, uint8_t is_vector)
-{
-	int i;
-
-	if (nb_deq) {
-		if (is_vector)
-			l2fwd_event_vector_array_free(events + nb_enq,
-						      nb_deq - nb_enq);
-		else
-			for (i = nb_enq; i < nb_deq; i++)
-				rte_pktmbuf_free(events[i].mbuf);
-
-		for (i = 0; i < nb_deq; i++)
-			events[i].op = RTE_EVENT_OP_RELEASE;
-		rte_event_enqueue_burst(event_d_id, port_id, events, nb_deq);
-	}
-
-	rte_event_port_quiesce(event_d_id, port_id, l2fwd_event_port_flush,
-			       NULL);
-}
diff --git a/examples/l2fwd-event/l2fwd_common.h b/examples/l2fwd-event/l2fwd_common.h
index 53774e0fe6..b5d8b6dcdf 100644
--- a/examples/l2fwd-event/l2fwd_common.h
+++ b/examples/l2fwd-event/l2fwd_common.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #ifndef __L2FWD_COMMON_H__
@@ -89,6 +90,7 @@ struct __rte_cache_aligned l2fwd_resources {
 	struct l2fwd_event_vector_params evt_vec;
 	void *evt_rsrc;
 	void *poll_rsrc;
+	void *l2fwd_event_loop;
 };
 
 static __rte_always_inline void
@@ -138,8 +140,5 @@ l2fwd_get_rsrc(void)
 }
 
 int l2fwd_event_init_ports(struct l2fwd_resources *rsrc);
-void l2fwd_event_worker_cleanup(uint8_t event_d_id, uint8_t port_id,
-				struct rte_event events[], uint16_t nb_enq,
-				uint16_t nb_deq, uint8_t is_vector);
 
 #endif /* __L2FWD_COMMON_H__ */
diff --git a/examples/l2fwd-event/l2fwd_event.c b/examples/l2fwd-event/l2fwd_event.c
index 416957384b..1e61a4ccfb 100644
--- a/examples/l2fwd-event/l2fwd_event.c
+++ b/examples/l2fwd-event/l2fwd_event.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #include <stdbool.h>
@@ -25,42 +26,13 @@
 static inline int
 l2fwd_event_service_enable(uint32_t service_id)
 {
-	uint8_t min_service_count = UINT8_MAX;
-	uint32_t slcore_array[RTE_MAX_LCORE];
-	unsigned int slcore = 0;
-	uint8_t service_count;
-	int32_t slcore_count;
-
-	if (!rte_service_lcore_count())
-		return -ENOENT;
-
-	slcore_count = rte_service_lcore_list(slcore_array, RTE_MAX_LCORE);
-	if (slcore_count < 0)
-		return -ENOENT;
-	/* Get the core which has least number of services running. */
-	while (slcore_count--) {
-		/* Reset default mapping */
-		if (rte_service_map_lcore_set(service_id,
-					slcore_array[slcore_count], 0) != 0)
-			return -ENOENT;
-		service_count = rte_service_lcore_count_services(
-				slcore_array[slcore_count]);
-		if (service_count < min_service_count) {
-			slcore = slcore_array[slcore_count];
-			min_service_count = service_count;
-		}
-	}
-	if (rte_service_map_lcore_set(service_id, slcore, 1) != 0)
-		return -ENOENT;
-	rte_service_lcore_start(slcore);
-
-	return 0;
+	return eventdev_common_service_enable(service_id);
 }
 
 void
 l2fwd_event_service_setup(struct l2fwd_resources *rsrc)
 {
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
+	struct eventdev_common *evt_rsrc = rsrc->evt_rsrc;
 	struct rte_event_dev_info evdev_info;
 	uint32_t service_id, caps;
 	int ret, i;
@@ -68,10 +40,9 @@ l2fwd_event_service_setup(struct l2fwd_resources *rsrc)
 	/* Running eventdev scheduler service on service core. 8< */
 	rte_event_dev_info_get(evt_rsrc->event_d_id, &evdev_info);
 	if (!(evdev_info.event_dev_cap & RTE_EVENT_DEV_CAP_DISTRIBUTED_SCHED)) {
-		ret = rte_event_dev_service_id_get(evt_rsrc->event_d_id,
-				&service_id);
-		if (ret != -ESRCH && ret != 0)
-			rte_panic("Error in starting eventdev service\n");
+		ret = rte_event_dev_service_id_get(evt_rsrc->event_d_id, &service_id);
+		if (ret != -ESRCH && ret)
+			rte_panic("Failed(%d) in starting eventdev service\n", ret);
 		l2fwd_event_service_enable(service_id);
 	}
 	/* >8 End of running eventdev scheduler service on service core. */
@@ -79,79 +50,32 @@ l2fwd_event_service_setup(struct l2fwd_resources *rsrc)
 	/* Gets service ID for RX/TX adapters. 8< */
 	for (i = 0; i < evt_rsrc->rx_adptr.nb_rx_adptr; i++) {
 		ret = rte_event_eth_rx_adapter_caps_get(evt_rsrc->event_d_id,
-				evt_rsrc->rx_adptr.rx_adptr[i], &caps);
-		if (ret < 0)
-			rte_panic("Failed to get Rx adapter[%d] caps\n",
-				  evt_rsrc->rx_adptr.rx_adptr[i]);
-		ret = rte_event_eth_rx_adapter_service_id_get(
-				evt_rsrc->event_d_id,
-				&service_id);
-		if (ret != -ESRCH && ret != 0)
-			rte_panic("Error in starting Rx adapter[%d] service\n",
-				  evt_rsrc->rx_adptr.rx_adptr[i]);
+			evt_rsrc->rx_adptr.rx_adptr[i], &caps);
+		if (ret < 0) {
+			rte_panic("Failed(%d) to get Rx adapter[%d] caps\n",
+				ret, evt_rsrc->rx_adptr.rx_adptr[i]);
+		}
+		ret = rte_event_eth_rx_adapter_service_id_get(evt_rsrc->event_d_id, &service_id);
+		if (ret != -ESRCH && ret)
+			rte_panic("Failed(%d) to get RX service ID\n", ret);
 		l2fwd_event_service_enable(service_id);
 	}
 
 	for (i = 0; i < evt_rsrc->tx_adptr.nb_tx_adptr; i++) {
 		ret = rte_event_eth_tx_adapter_caps_get(evt_rsrc->event_d_id,
-				evt_rsrc->tx_adptr.tx_adptr[i], &caps);
-		if (ret < 0)
-			rte_panic("Failed to get Rx adapter[%d] caps\n",
-				  evt_rsrc->tx_adptr.tx_adptr[i]);
-		ret = rte_event_eth_tx_adapter_service_id_get(
-				evt_rsrc->event_d_id,
-				&service_id);
+			evt_rsrc->tx_adptr.tx_adptr[i], &caps);
+		if (ret < 0) {
+			rte_panic("Failed(%d) to get Tx adapter[%d] caps\n",
+				  ret, evt_rsrc->tx_adptr.tx_adptr[i]);
+		}
+		ret = rte_event_eth_tx_adapter_service_id_get(evt_rsrc->event_d_id, &service_id);
 		if (ret != -ESRCH && ret != 0)
-			rte_panic("Error in starting Rx adapter[%d] service\n",
-				  evt_rsrc->tx_adptr.tx_adptr[i]);
+			rte_panic("Failed(%d) to get TX service ID\n", ret);
 		l2fwd_event_service_enable(service_id);
 	}
 	/* >8 End of get service ID for RX/TX adapters. */
 }
 
-static void
-l2fwd_event_capability_setup(struct l2fwd_event_resources *evt_rsrc)
-{
-	uint32_t caps = 0;
-	uint16_t i;
-	int ret;
-
-	RTE_ETH_FOREACH_DEV(i) {
-		ret = rte_event_eth_tx_adapter_caps_get(0, i, &caps);
-		if (ret)
-			rte_panic("Invalid capability for Tx adptr port %d\n",
-				  i);
-
-		evt_rsrc->tx_mode_q |= !(caps &
-				   RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT);
-	}
-
-	if (evt_rsrc->tx_mode_q)
-		l2fwd_event_set_generic_ops(&evt_rsrc->ops);
-	else
-		l2fwd_event_set_internal_port_ops(&evt_rsrc->ops);
-}
-
-static __rte_noinline int
-l2fwd_get_free_event_port(struct l2fwd_event_resources *evt_rsrc)
-{
-	static int index;
-	int port_id;
-
-	rte_spinlock_lock(&evt_rsrc->evp.lock);
-	if (index >= evt_rsrc->evp.nb_ports) {
-		printf("No free event port is available\n");
-		rte_spinlock_unlock(&evt_rsrc->evp.lock);
-		return -1;
-	}
-
-	port_id = evt_rsrc->evp.event_p_id[index];
-	index++;
-	rte_spinlock_unlock(&evt_rsrc->evp.lock);
-
-	return port_id;
-}
-
 static  __rte_always_inline void
 l2fwd_event_fwd(struct l2fwd_resources *rsrc, struct rte_event *ev,
 		const uint8_t tx_q_id, const uint64_t timer_period,
@@ -185,13 +109,11 @@ l2fwd_event_fwd(struct l2fwd_resources *rsrc, struct rte_event *ev,
 }
 
 static __rte_always_inline void
-l2fwd_event_loop_single(struct l2fwd_resources *rsrc,
-			const uint32_t flags)
+l2fwd_event_loop_single(struct l2fwd_resources *rsrc, const uint32_t flags)
 {
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	const int port_id = l2fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-					evt_rsrc->evq.nb_queues - 1];
+	struct eventdev_common *evt_rsrc = rsrc->evt_rsrc;
+	const int port_id = eventdev_common_get_free_event_port(&evt_rsrc->evp);
+	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
 	const uint64_t timer_period = rsrc->timer_period;
 	const uint8_t event_d_id = evt_rsrc->event_d_id;
 	uint8_t enq = 0, deq = 0;
@@ -226,17 +148,15 @@ l2fwd_event_loop_single(struct l2fwd_resources *rsrc,
 		}
 	}
 
-	l2fwd_event_worker_cleanup(event_d_id, port_id, &ev, enq, deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, port_id, &ev, enq, deq, 0);
 }
 
 static __rte_always_inline void
-l2fwd_event_loop_burst(struct l2fwd_resources *rsrc,
-		       const uint32_t flags)
+l2fwd_event_loop_burst(struct l2fwd_resources *rsrc, const uint32_t flags)
 {
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	const int port_id = l2fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-					evt_rsrc->evq.nb_queues - 1];
+	struct eventdev_common *evt_rsrc = rsrc->evt_rsrc;
+	const int port_id = eventdev_common_get_free_event_port(&evt_rsrc->evp);
+	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
 	const uint64_t timer_period = rsrc->timer_period;
 	const uint8_t event_d_id = evt_rsrc->event_d_id;
 	const uint8_t deq_len = evt_rsrc->deq_depth;
@@ -285,12 +205,11 @@ l2fwd_event_loop_burst(struct l2fwd_resources *rsrc,
 		}
 	}
 
-	l2fwd_event_worker_cleanup(event_d_id, port_id, ev, nb_tx, nb_rx, 0);
+	eventdev_common_worker_cleanup(event_d_id, port_id, ev, nb_tx, nb_rx, 0);
 }
 
 static __rte_always_inline void
-l2fwd_event_loop(struct l2fwd_resources *rsrc,
-			const uint32_t flags)
+l2fwd_event_loop(struct l2fwd_resources *rsrc, const uint32_t flags)
 {
 	if (flags & L2FWD_EVENT_SINGLE)
 		l2fwd_event_loop_single(rsrc, flags);
@@ -301,8 +220,7 @@ l2fwd_event_loop(struct l2fwd_resources *rsrc,
 static void __rte_noinline
 l2fwd_event_main_loop_tx_d(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop(rsrc,
-			 L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_SINGLE);
+	l2fwd_event_loop(rsrc, L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_SINGLE);
 }
 
 static void __rte_noinline
@@ -326,29 +244,25 @@ l2fwd_event_main_loop_tx_q_brst(struct l2fwd_resources *rsrc)
 static void __rte_noinline
 l2fwd_event_main_loop_tx_d_mac(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC |
-			L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_SINGLE);
+	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_SINGLE);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_d_brst_mac(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC |
-			L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_BURST);
+	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT | L2FWD_EVENT_BURST);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_q_mac(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC |
-			L2FWD_EVENT_TX_ENQ | L2FWD_EVENT_SINGLE);
+	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ | L2FWD_EVENT_SINGLE);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_q_brst_mac(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC |
-			L2FWD_EVENT_TX_ENQ | L2FWD_EVENT_BURST);
+	l2fwd_event_loop(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ | L2FWD_EVENT_BURST);
 }
 
 static __rte_always_inline void
@@ -417,10 +331,9 @@ l2fwd_event_vector_fwd(struct l2fwd_resources *rsrc,
 static __rte_always_inline void
 l2fwd_event_loop_vector(struct l2fwd_resources *rsrc, const uint32_t flags)
 {
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	const int port_id = l2fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id =
-		evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
+	struct eventdev_common *evt_rsrc = rsrc->evt_rsrc;
+	const int port_id = eventdev_common_get_free_event_port(&evt_rsrc->evp);
+	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
 	const uint64_t timer_period = rsrc->timer_period;
 	const uint8_t event_d_id = evt_rsrc->event_d_id;
 	const uint8_t deq_len = evt_rsrc->deq_depth;
@@ -469,7 +382,7 @@ l2fwd_event_loop_vector(struct l2fwd_resources *rsrc, const uint32_t flags)
 		}
 	}
 
-	l2fwd_event_worker_cleanup(event_d_id, port_id, ev, nb_tx, nb_rx, 1);
+	eventdev_common_worker_cleanup(event_d_id, port_id, ev, nb_tx, nb_rx, 1);
 }
 
 static void __rte_noinline
@@ -499,29 +412,25 @@ l2fwd_event_main_loop_tx_q_brst_vec(struct l2fwd_resources *rsrc)
 static void __rte_noinline
 l2fwd_event_main_loop_tx_d_mac_vec(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop_vector(rsrc,
-				L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT);
+	l2fwd_event_loop_vector(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_d_brst_mac_vec(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop_vector(rsrc,
-				L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT);
+	l2fwd_event_loop_vector(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_DIRECT);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_q_mac_vec(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop_vector(rsrc,
-				L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ);
+	l2fwd_event_loop_vector(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ);
 }
 
 static void __rte_noinline
 l2fwd_event_main_loop_tx_q_brst_mac_vec(struct l2fwd_resources *rsrc)
 {
-	l2fwd_event_loop_vector(rsrc,
-				L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ);
+	l2fwd_event_loop_vector(rsrc, L2FWD_EVENT_UPDT_MAC | L2FWD_EVENT_TX_ENQ);
 }
 
 void
@@ -546,41 +455,35 @@ l2fwd_event_resource_setup(struct l2fwd_resources *rsrc)
 		[1][1][1][0] = l2fwd_event_main_loop_tx_q_mac_vec,
 		[1][1][1][1] = l2fwd_event_main_loop_tx_q_brst_mac_vec,
 	};
-	struct l2fwd_event_resources *evt_rsrc;
-	uint32_t event_queue_cfg;
+	struct eventdev_common *evt_rsrc;
+	struct eventdev_common_config config;
+	uint16_t failed_port;
+	uint8_t vector_en, mac_updating, tx_mode_q, has_burst;
 	int ret;
 
 	if (!rte_event_dev_count())
 		rte_panic("No Eventdev found\n");
 
-	evt_rsrc = rte_zmalloc("l2fwd_event",
-				 sizeof(struct l2fwd_event_resources), 0);
-	if (evt_rsrc == NULL)
+	evt_rsrc = rte_zmalloc(NULL, sizeof(struct eventdev_common), 0);
+	if (!evt_rsrc)
 		rte_panic("Failed to allocate memory\n");
 
 	rsrc->evt_rsrc = evt_rsrc;
 
 	/* Setup eventdev capability callbacks */
-	l2fwd_event_capability_setup(evt_rsrc);
-
-	/* Event device configuration */
-	event_queue_cfg = evt_rsrc->ops.event_device_setup(rsrc);
-
-	/* Event queue configuration */
-	evt_rsrc->ops.event_queue_setup(rsrc, event_queue_cfg);
+	ret = eventdev_common_capability_setup(evt_rsrc, &failed_port);
+	if (ret)
+		rte_panic("Invalid capability for Tx adptr port %d\n", failed_port);
+	config = l2fwd_event_config(rsrc);
 
-	/* Event port configuration */
-	evt_rsrc->ops.event_port_setup(rsrc);
-
-	/* Rx/Tx adapters configuration */
-	evt_rsrc->ops.adapter_setup(rsrc);
-
-	/* Start event device */
-	ret = rte_event_dev_start(evt_rsrc->event_d_id);
+	ret = eventdev_common_resource_setup(evt_rsrc, &config);
 	if (ret < 0)
 		rte_panic("Error in starting eventdev\n");
 
-	evt_rsrc->ops.l2fwd_event_loop =
-		event_loop[rsrc->evt_vec.enabled][rsrc->mac_updating]
-			  [evt_rsrc->tx_mode_q][evt_rsrc->has_burst];
+	vector_en = rsrc->evt_vec.enabled;
+	mac_updating = rsrc->mac_updating;
+	tx_mode_q = evt_rsrc->tx_mode_q;
+	has_burst = evt_rsrc->has_burst;
+
+	rsrc->l2fwd_event_loop = event_loop[vector_en][mac_updating][tx_mode_q][has_burst];
 }
diff --git a/examples/l2fwd-event/l2fwd_event.h b/examples/l2fwd-event/l2fwd_event.h
index 78f22e5f9c..4678047d64 100644
--- a/examples/l2fwd-event/l2fwd_event.h
+++ b/examples/l2fwd-event/l2fwd_event.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #ifndef __L2FWD_EVENT_H__
@@ -9,65 +10,35 @@
 #include <rte_event_eth_rx_adapter.h>
 #include <rte_event_eth_tx_adapter.h>
 #include <rte_mbuf.h>
+#include <rte_service.h>
 #include <rte_spinlock.h>
 
 #include "l2fwd_common.h"
+#include "eventdev_common.h"
 
-typedef uint32_t (*event_device_setup_cb)(struct l2fwd_resources *rsrc);
-typedef void (*event_port_setup_cb)(struct l2fwd_resources *rsrc);
-typedef void (*event_queue_setup_cb)(struct l2fwd_resources *rsrc,
-				     uint32_t event_queue_cfg);
-typedef void (*adapter_setup_cb)(struct l2fwd_resources *rsrc);
 typedef void (*event_loop_cb)(struct l2fwd_resources *rsrc);
 
-struct event_queues {
-	uint8_t *event_q_id;
-	uint8_t	nb_queues;
-};
-
-struct event_ports {
-	uint8_t *event_p_id;
-	uint8_t	nb_ports;
-	rte_spinlock_t lock;
-};
-
-struct event_rx_adptr {
-	uint32_t service_id;
-	uint8_t	nb_rx_adptr;
-	uint8_t *rx_adptr;
-};
-
-struct event_tx_adptr {
-	uint32_t service_id;
-	uint8_t	nb_tx_adptr;
-	uint8_t *tx_adptr;
-};
-
-struct event_setup_ops {
-	event_device_setup_cb event_device_setup;
-	event_queue_setup_cb event_queue_setup;
-	event_port_setup_cb event_port_setup;
-	adapter_setup_cb adapter_setup;
-	event_loop_cb l2fwd_event_loop;
-};
-
-struct l2fwd_event_resources {
-	uint8_t tx_mode_q;
-	uint8_t deq_depth;
-	uint8_t has_burst;
-	uint8_t event_d_id;
-	uint8_t disable_implicit_release;
-	struct event_ports evp;
-	struct event_queues evq;
-	struct event_setup_ops ops;
-	struct event_rx_adptr rx_adptr;
-	struct event_tx_adptr tx_adptr;
-	struct rte_event_port_conf def_p_conf;
-};
+static inline struct eventdev_common_config
+l2fwd_event_config(struct l2fwd_resources *rsrc)
+{
+	struct eventdev_common *evt = rsrc->evt_rsrc;
+
+	return (struct eventdev_common_config) {
+		.vector = {
+			.pools = &rsrc->evt_vec_pool,
+			.timeout_ns = rsrc->evt_vec.timeout_ns,
+			.size = rsrc->evt_vec.size,
+			.enabled = rsrc->evt_vec.enabled,
+		},
+		.port_mask = rsrc->enabled_port_mask,
+		.adapter_alloc_error = "Failed to allocate memery for Rx adapter\n",
+		.num_workers = rte_lcore_count() - 1 -
+			(evt->tx_mode_q ? rte_service_lcore_count() : 0),
+		.sched_type = rsrc->sched_type,
+	};
+}
 
 void l2fwd_event_resource_setup(struct l2fwd_resources *rsrc);
-void l2fwd_event_set_generic_ops(struct event_setup_ops *ops);
-void l2fwd_event_set_internal_port_ops(struct event_setup_ops *ops);
 void l2fwd_event_service_setup(struct l2fwd_resources *rsrc);
 
 #endif /* __L2FWD_EVENT_H__ */
diff --git a/examples/l2fwd-event/l2fwd_event_generic.c b/examples/l2fwd-event/l2fwd_event_generic.c
deleted file mode 100644
index 73a264d8a3..0000000000
--- a/examples/l2fwd-event/l2fwd_event_generic.c
+++ /dev/null
@@ -1,358 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(C) 2019 Marvell International Ltd.
- */
-
-#include <stdbool.h>
-#include <getopt.h>
-
-#include <rte_cycles.h>
-#include <rte_ethdev.h>
-#include <rte_eventdev.h>
-#include <rte_event_eth_rx_adapter.h>
-#include <rte_event_eth_tx_adapter.h>
-#include <rte_lcore.h>
-#include <rte_spinlock.h>
-
-#include "l2fwd_common.h"
-#include "l2fwd_event.h"
-
-static uint32_t
-l2fwd_event_device_setup_generic(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	/* Configures event device as per below configuration. 8< */
-	struct rte_event_dev_config event_d_conf = {
-		.nb_events_limit  = 4096,
-		.nb_event_queue_flows = 1024,
-		.nb_event_port_dequeue_depth = 128,
-		.nb_event_port_enqueue_depth = 128
-	};
-	/* >8 End of configuration event device as per below configuration. */
-	struct rte_event_dev_info dev_info;
-	const uint8_t event_d_id = 0; /* Always use first event device only */
-	uint32_t event_queue_cfg = 0;
-	uint16_t ethdev_count = 0;
-	uint16_t num_workers = 0;
-	uint16_t port_id;
-	int ret;
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		ethdev_count++;
-	}
-
-	/* Event device configuration */
-	rte_event_dev_info_get(event_d_id, &dev_info);
-
-	/* Enable implicit release */
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_IMPLICIT_RELEASE_DISABLE)
-		evt_rsrc->disable_implicit_release = 0;
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_QUEUE_ALL_TYPES)
-		event_queue_cfg |= RTE_EVENT_QUEUE_CFG_ALL_TYPES;
-
-	/* One queue for each ethdev port + one Tx adapter Single link queue. */
-	event_d_conf.nb_event_queues = ethdev_count + 1;
-	if (dev_info.max_event_queues < event_d_conf.nb_event_queues)
-		event_d_conf.nb_event_queues = dev_info.max_event_queues;
-
-	if (dev_info.max_num_events < event_d_conf.nb_events_limit)
-		event_d_conf.nb_events_limit = dev_info.max_num_events;
-
-	if (dev_info.max_event_queue_flows < event_d_conf.nb_event_queue_flows)
-		event_d_conf.nb_event_queue_flows =
-						dev_info.max_event_queue_flows;
-
-	if (dev_info.max_event_port_dequeue_depth <
-				event_d_conf.nb_event_port_dequeue_depth)
-		event_d_conf.nb_event_port_dequeue_depth =
-				dev_info.max_event_port_dequeue_depth;
-
-	if (dev_info.max_event_port_enqueue_depth <
-				event_d_conf.nb_event_port_enqueue_depth)
-		event_d_conf.nb_event_port_enqueue_depth =
-				dev_info.max_event_port_enqueue_depth;
-
-	/* Ignore Main core and service cores. */
-	num_workers = rte_lcore_count() - 1 - rte_service_lcore_count();
-	if (dev_info.max_event_ports < num_workers)
-		num_workers = dev_info.max_event_ports;
-
-	event_d_conf.nb_event_ports = num_workers;
-	evt_rsrc->evp.nb_ports = num_workers;
-	evt_rsrc->evq.nb_queues = event_d_conf.nb_event_queues;
-
-	evt_rsrc->has_burst = !!(dev_info.event_dev_cap &
-				    RTE_EVENT_DEV_CAP_BURST_MODE);
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE)
-		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE;
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE_ADAPTIVE)
-		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE_ADAPTIVE;
-
-	ret = rte_event_dev_configure(event_d_id, &event_d_conf);
-	if (ret < 0)
-		rte_panic("Error in configuring event device\n");
-
-	evt_rsrc->event_d_id = event_d_id;
-	return event_queue_cfg;
-}
-
-static void
-l2fwd_event_port_setup_generic(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	/* Event port initialization. 8< */
-	struct rte_event_port_conf event_p_conf = {
-		.dequeue_depth = 32,
-		.enqueue_depth = 32,
-		.new_event_threshold = 4096
-	};
-	struct rte_event_port_conf def_p_conf;
-	uint8_t event_p_id;
-	int32_t ret;
-
-	evt_rsrc->evp.event_p_id = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->evp.nb_ports);
-	if (!evt_rsrc->evp.event_p_id)
-		rte_panic("No space is available\n");
-
-	memset(&def_p_conf, 0, sizeof(struct rte_event_port_conf));
-	ret = rte_event_port_default_conf_get(event_d_id, 0, &def_p_conf);
-	if (ret < 0)
-		rte_panic("Error to get default configuration of event port\n");
-
-	if (def_p_conf.new_event_threshold < event_p_conf.new_event_threshold)
-		event_p_conf.new_event_threshold =
-			def_p_conf.new_event_threshold;
-
-	if (def_p_conf.dequeue_depth < event_p_conf.dequeue_depth)
-		event_p_conf.dequeue_depth = def_p_conf.dequeue_depth;
-
-	if (def_p_conf.enqueue_depth < event_p_conf.enqueue_depth)
-		event_p_conf.enqueue_depth = def_p_conf.enqueue_depth;
-
-	event_p_conf.event_port_cfg = 0;
-	if (evt_rsrc->disable_implicit_release)
-		event_p_conf.event_port_cfg |=
-			RTE_EVENT_PORT_CFG_DISABLE_IMPL_REL;
-
-	evt_rsrc->deq_depth = def_p_conf.dequeue_depth;
-
-	for (event_p_id = 0; event_p_id < evt_rsrc->evp.nb_ports;
-								event_p_id++) {
-		ret = rte_event_port_setup(event_d_id, event_p_id,
-					   &event_p_conf);
-		if (ret < 0)
-			rte_panic("Error in configuring event port %d\n",
-				  event_p_id);
-
-		ret = rte_event_port_link(event_d_id, event_p_id,
-					  evt_rsrc->evq.event_q_id,
-					  NULL,
-					  evt_rsrc->evq.nb_queues - 1);
-		if (ret != (evt_rsrc->evq.nb_queues - 1))
-			rte_panic("Error in linking event port %d to queues\n",
-				  event_p_id);
-		evt_rsrc->evp.event_p_id[event_p_id] = event_p_id;
-		/* >8 End of event port initialization. */
-	}
-	/* init spinlock */
-	rte_spinlock_init(&evt_rsrc->evp.lock);
-
-	evt_rsrc->def_p_conf = event_p_conf;
-}
-
-static void
-l2fwd_event_queue_setup_generic(struct l2fwd_resources *rsrc,
-			  uint32_t event_queue_cfg)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	/* Event queue initialization. 8< */
-	struct rte_event_queue_conf event_q_conf = {
-		.nb_atomic_flows = 1024,
-		.nb_atomic_order_sequences = 1024,
-		.event_queue_cfg = event_queue_cfg,
-		.priority = RTE_EVENT_DEV_PRIORITY_NORMAL
-	};
-	struct rte_event_queue_conf def_q_conf;
-	uint8_t event_q_id;
-	int32_t ret;
-
-	event_q_conf.schedule_type = rsrc->sched_type;
-	evt_rsrc->evq.event_q_id = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->evq.nb_queues);
-	if (!evt_rsrc->evq.event_q_id)
-		rte_panic("Memory allocation failure\n");
-
-	ret = rte_event_queue_default_conf_get(event_d_id, 0, &def_q_conf);
-	if (ret < 0)
-		rte_panic("Error to get default config of event queue\n");
-	/* >8 End of event queue initialization. */
-
-	if (def_q_conf.nb_atomic_flows < event_q_conf.nb_atomic_flows)
-		event_q_conf.nb_atomic_flows = def_q_conf.nb_atomic_flows;
-
-	for (event_q_id = 0; event_q_id < (evt_rsrc->evq.nb_queues - 1);
-								event_q_id++) {
-		ret = rte_event_queue_setup(event_d_id, event_q_id,
-					    &event_q_conf);
-		if (ret < 0)
-			rte_panic("Error in configuring event queue\n");
-		evt_rsrc->evq.event_q_id[event_q_id] = event_q_id;
-	}
-
-	event_q_conf.event_queue_cfg |= RTE_EVENT_QUEUE_CFG_SINGLE_LINK;
-	event_q_conf.priority = RTE_EVENT_DEV_PRIORITY_HIGHEST;
-	ret = rte_event_queue_setup(event_d_id, event_q_id, &event_q_conf);
-	if (ret < 0)
-		rte_panic("Error in configuring event queue for Tx adapter\n");
-	evt_rsrc->evq.event_q_id[event_q_id] = event_q_id;
-}
-
-static void
-l2fwd_rx_tx_adapter_setup_generic(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	struct rte_event_eth_rx_adapter_queue_conf eth_q_conf;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	uint8_t rx_adptr_id = 0;
-	uint8_t tx_adptr_id = 0;
-	uint8_t tx_port_id = 0;
-	uint16_t port_id;
-	uint32_t service_id;
-	int32_t ret, i = 0;
-
-	memset(&eth_q_conf, 0, sizeof(eth_q_conf));
-	eth_q_conf.ev.priority = RTE_EVENT_DEV_PRIORITY_NORMAL;
-
-	/* Rx adapter setup */
-	evt_rsrc->rx_adptr.nb_rx_adptr = 1;
-	evt_rsrc->rx_adptr.rx_adptr = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->rx_adptr.nb_rx_adptr);
-	if (!evt_rsrc->rx_adptr.rx_adptr) {
-		free(evt_rsrc->evp.event_p_id);
-		free(evt_rsrc->evq.event_q_id);
-		rte_panic("Failed to allocate memery for Rx adapter\n");
-	}
-
-	ret = rte_event_eth_rx_adapter_create(rx_adptr_id, event_d_id,
-					      &evt_rsrc->def_p_conf);
-	if (ret)
-		rte_panic("Failed to create rx adapter\n");
-
-	/* Configure user requested sched type */
-	eth_q_conf.ev.sched_type = rsrc->sched_type;
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		eth_q_conf.ev.queue_id = evt_rsrc->evq.event_q_id[i];
-		if (rsrc->evt_vec.enabled) {
-			uint32_t cap;
-
-			if (rte_event_eth_rx_adapter_caps_get(event_d_id,
-							      port_id, &cap))
-				rte_panic(
-					"Failed to get event rx adapter capability");
-
-			if (cap & RTE_EVENT_ETH_RX_ADAPTER_CAP_EVENT_VECTOR) {
-				eth_q_conf.vector_sz = rsrc->evt_vec.size;
-				eth_q_conf.vector_timeout_ns =
-					rsrc->evt_vec.timeout_ns;
-				eth_q_conf.vector_mp = rsrc->evt_vec_pool;
-				eth_q_conf.rx_queue_flags |=
-				RTE_EVENT_ETH_RX_ADAPTER_QUEUE_EVENT_VECTOR;
-			} else {
-				rte_panic(
-					"Rx adapter doesn't support event vector");
-			}
-		}
-
-		ret = rte_event_eth_rx_adapter_queue_add(rx_adptr_id, port_id,
-							 -1, &eth_q_conf);
-		if (ret)
-			rte_panic("Failed to add queues to Rx adapter\n");
-		if (i < evt_rsrc->evq.nb_queues)
-			i++;
-	}
-
-	ret = rte_event_eth_rx_adapter_service_id_get(rx_adptr_id, &service_id);
-	if (ret != -ESRCH && ret != 0)
-		rte_panic("Error getting the service ID for rx adptr\n");
-
-	rte_service_runstate_set(service_id, 1);
-	rte_service_set_runstate_mapped_check(service_id, 0);
-	evt_rsrc->rx_adptr.service_id = service_id;
-
-	ret = rte_event_eth_rx_adapter_start(rx_adptr_id);
-	if (ret)
-		rte_panic("Rx adapter[%d] start Failed\n", rx_adptr_id);
-
-	evt_rsrc->rx_adptr.rx_adptr[0] = rx_adptr_id;
-
-	/* Tx adapter setup */
-	evt_rsrc->tx_adptr.nb_tx_adptr = 1;
-	evt_rsrc->tx_adptr.tx_adptr = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->tx_adptr.nb_tx_adptr);
-	if (!evt_rsrc->tx_adptr.tx_adptr) {
-		free(evt_rsrc->rx_adptr.rx_adptr);
-		free(evt_rsrc->evp.event_p_id);
-		free(evt_rsrc->evq.event_q_id);
-		rte_panic("Failed to allocate memery for Rx adapter\n");
-	}
-
-	ret = rte_event_eth_tx_adapter_create(tx_adptr_id, event_d_id,
-					      &evt_rsrc->def_p_conf);
-	if (ret)
-		rte_panic("Failed to create tx adapter\n");
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		ret = rte_event_eth_tx_adapter_queue_add(tx_adptr_id, port_id,
-							 -1);
-		if (ret)
-			rte_panic("Failed to add queues to Tx adapter\n");
-	}
-
-	ret = rte_event_eth_tx_adapter_service_id_get(tx_adptr_id, &service_id);
-	if (ret != -ESRCH && ret != 0)
-		rte_panic("Failed to get Tx adapter service ID\n");
-
-	rte_service_runstate_set(service_id, 1);
-	rte_service_set_runstate_mapped_check(service_id, 0);
-	evt_rsrc->tx_adptr.service_id = service_id;
-
-	/* Extra port created. 8< */
-	ret = rte_event_eth_tx_adapter_event_port_get(tx_adptr_id, &tx_port_id);
-	if (ret)
-		rte_panic("Failed to get Tx adapter port id: %d\n", ret);
-
-	ret = rte_event_port_link(event_d_id, tx_port_id,
-				  &evt_rsrc->evq.event_q_id[
-					evt_rsrc->evq.nb_queues - 1],
-				  NULL, 1);
-	if (ret != 1)
-		rte_panic("Unable to link Tx adapter port to Tx queue:err=%d\n",
-			 ret);
-	/* >8 End of extra port created. */
-
-	ret = rte_event_eth_tx_adapter_start(tx_adptr_id);
-	if (ret)
-		rte_panic("Tx adapter[%d] start Failed\n", tx_adptr_id);
-
-	evt_rsrc->tx_adptr.tx_adptr[0] = tx_adptr_id;
-}
-
-void
-l2fwd_event_set_generic_ops(struct event_setup_ops *ops)
-{
-	ops->event_device_setup = l2fwd_event_device_setup_generic;
-	ops->event_queue_setup = l2fwd_event_queue_setup_generic;
-	ops->event_port_setup = l2fwd_event_port_setup_generic;
-	ops->adapter_setup = l2fwd_rx_tx_adapter_setup_generic;
-}
diff --git a/examples/l2fwd-event/l2fwd_event_internal_port.c b/examples/l2fwd-event/l2fwd_event_internal_port.c
deleted file mode 100644
index c6f027b658..0000000000
--- a/examples/l2fwd-event/l2fwd_event_internal_port.c
+++ /dev/null
@@ -1,329 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(C) 2019 Marvell International Ltd.
- * Copyright 2026 NXP
- */
-
-#include <stdbool.h>
-#include <getopt.h>
-
-#include <rte_cycles.h>
-#include <rte_ethdev.h>
-#include <rte_eventdev.h>
-#include <rte_event_eth_rx_adapter.h>
-#include <rte_event_eth_tx_adapter.h>
-#include <rte_lcore.h>
-#include <rte_spinlock.h>
-
-#include "l2fwd_common.h"
-#include "l2fwd_event.h"
-
-static uint32_t
-l2fwd_event_device_setup_internal_port(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	struct rte_event_dev_config event_d_conf = {
-		.nb_events_limit  = 4096,
-		.nb_event_queue_flows = 1024,
-		.nb_event_port_dequeue_depth = 128,
-		.nb_event_port_enqueue_depth = 128
-	};
-	struct rte_event_dev_info dev_info;
-	const uint8_t event_d_id = 0; /* Always use first event device only */
-	uint32_t event_queue_cfg = 0;
-	uint16_t ethdev_count = 0;
-	uint16_t num_workers = 0;
-	uint16_t port_id;
-	int ret;
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		ethdev_count++;
-	}
-
-	/* Event device configuration */
-	rte_event_dev_info_get(event_d_id, &dev_info);
-
-	/* Enable implicit release */
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_IMPLICIT_RELEASE_DISABLE)
-		evt_rsrc->disable_implicit_release = 0;
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_QUEUE_ALL_TYPES)
-		event_queue_cfg |= RTE_EVENT_QUEUE_CFG_ALL_TYPES;
-
-	event_d_conf.nb_event_queues = ethdev_count;
-	if (dev_info.max_event_queues < event_d_conf.nb_event_queues)
-		event_d_conf.nb_event_queues = dev_info.max_event_queues;
-
-	if (dev_info.max_num_events < event_d_conf.nb_events_limit)
-		event_d_conf.nb_events_limit = dev_info.max_num_events;
-
-	if (dev_info.max_event_queue_flows < event_d_conf.nb_event_queue_flows)
-		event_d_conf.nb_event_queue_flows =
-						dev_info.max_event_queue_flows;
-
-	if (dev_info.max_event_port_dequeue_depth <
-				event_d_conf.nb_event_port_dequeue_depth)
-		event_d_conf.nb_event_port_dequeue_depth =
-				dev_info.max_event_port_dequeue_depth;
-
-	if (dev_info.max_event_port_enqueue_depth <
-				event_d_conf.nb_event_port_enqueue_depth)
-		event_d_conf.nb_event_port_enqueue_depth =
-				dev_info.max_event_port_enqueue_depth;
-
-	/* Ignore Main core. */
-	num_workers = rte_lcore_count() - 1;
-	if (dev_info.max_event_ports < num_workers)
-		num_workers = dev_info.max_event_ports;
-
-	event_d_conf.nb_event_ports = num_workers;
-	evt_rsrc->evp.nb_ports = num_workers;
-	evt_rsrc->evq.nb_queues = event_d_conf.nb_event_queues;
-	evt_rsrc->has_burst = !!(dev_info.event_dev_cap &
-				    RTE_EVENT_DEV_CAP_BURST_MODE);
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE)
-		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE;
-
-	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE_ADAPTIVE)
-		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE_ADAPTIVE;
-
-	ret = rte_event_dev_configure(event_d_id, &event_d_conf);
-	if (ret < 0)
-		rte_panic("Error in configuring event device\n");
-
-	evt_rsrc->event_d_id = event_d_id;
-	return event_queue_cfg;
-}
-
-static void
-l2fwd_event_port_setup_internal_port(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	struct rte_event_port_conf event_p_conf = {
-		.dequeue_depth = 32,
-		.enqueue_depth = 32,
-		.new_event_threshold = 4096
-	};
-	struct rte_event_port_conf def_p_conf;
-	uint8_t event_p_id;
-	int32_t ret;
-
-	evt_rsrc->evp.event_p_id = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->evp.nb_ports);
-	if (!evt_rsrc->evp.event_p_id)
-		rte_panic("Failed to allocate memory for Event Ports\n");
-
-	ret = rte_event_port_default_conf_get(event_d_id, 0, &def_p_conf);
-	if (ret < 0)
-		rte_panic("Error to get default configuration of event port\n");
-
-	if (def_p_conf.new_event_threshold < event_p_conf.new_event_threshold)
-		event_p_conf.new_event_threshold =
-						def_p_conf.new_event_threshold;
-
-	if (def_p_conf.dequeue_depth < event_p_conf.dequeue_depth)
-		event_p_conf.dequeue_depth = def_p_conf.dequeue_depth;
-
-	if (def_p_conf.enqueue_depth < event_p_conf.enqueue_depth)
-		event_p_conf.enqueue_depth = def_p_conf.enqueue_depth;
-
-	event_p_conf.event_port_cfg = 0;
-	if (evt_rsrc->disable_implicit_release)
-		event_p_conf.event_port_cfg |=
-			RTE_EVENT_PORT_CFG_DISABLE_IMPL_REL;
-	evt_rsrc->deq_depth = event_p_conf.dequeue_depth;
-
-	for (event_p_id = 0; event_p_id < evt_rsrc->evp.nb_ports;
-								event_p_id++) {
-		ret = rte_event_port_setup(event_d_id, event_p_id,
-					   &event_p_conf);
-		if (ret < 0)
-			rte_panic("Error in configuring event port %d\n",
-				  event_p_id);
-
-		ret = rte_event_port_link(event_d_id, event_p_id, NULL,
-					  NULL, 0);
-		if (ret < 0)
-			rte_panic("Error in linking event port %d to queue\n",
-				  event_p_id);
-		evt_rsrc->evp.event_p_id[event_p_id] = event_p_id;
-
-		/* init spinlock */
-		rte_spinlock_init(&evt_rsrc->evp.lock);
-	}
-
-	evt_rsrc->def_p_conf = event_p_conf;
-}
-
-static void
-l2fwd_event_queue_setup_internal_port(struct l2fwd_resources *rsrc,
-				uint32_t event_queue_cfg)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	struct rte_event_queue_conf event_q_conf = {
-		.nb_atomic_flows = 1024,
-		.nb_atomic_order_sequences = 1024,
-		.event_queue_cfg = event_queue_cfg,
-		.priority = RTE_EVENT_DEV_PRIORITY_NORMAL
-	};
-	struct rte_event_queue_conf def_q_conf;
-	uint8_t event_q_id = 0;
-	int32_t ret;
-
-	ret = rte_event_queue_default_conf_get(event_d_id, event_q_id,
-					       &def_q_conf);
-	if (ret < 0)
-		rte_panic("Error to get default config of event queue\n");
-
-	if (def_q_conf.nb_atomic_flows < event_q_conf.nb_atomic_flows)
-		event_q_conf.nb_atomic_flows = def_q_conf.nb_atomic_flows;
-
-	if (def_q_conf.nb_atomic_order_sequences <
-					event_q_conf.nb_atomic_order_sequences)
-		event_q_conf.nb_atomic_order_sequences =
-					def_q_conf.nb_atomic_order_sequences;
-
-	event_q_conf.event_queue_cfg = event_queue_cfg;
-	event_q_conf.schedule_type = rsrc->sched_type;
-	evt_rsrc->evq.event_q_id = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->evq.nb_queues);
-	if (!evt_rsrc->evq.event_q_id)
-		rte_panic("Memory allocation failure\n");
-
-	for (event_q_id = 0; event_q_id < evt_rsrc->evq.nb_queues;
-								event_q_id++) {
-		ret = rte_event_queue_setup(event_d_id, event_q_id,
-					    &event_q_conf);
-		if (ret < 0)
-			rte_panic("Error in configuring event queue\n");
-		evt_rsrc->evq.event_q_id[event_q_id] = event_q_id;
-	}
-}
-
-static void
-l2fwd_rx_tx_adapter_setup_internal_port(struct l2fwd_resources *rsrc)
-{
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
-	struct rte_event_eth_rx_adapter_queue_conf eth_q_conf;
-	uint8_t event_d_id = evt_rsrc->event_d_id;
-	uint16_t adapter_id = 0;
-	uint16_t nb_adapter = 0;
-	uint16_t port_id;
-	uint8_t q_id = 0;
-	int ret;
-
-	memset(&eth_q_conf, 0, sizeof(eth_q_conf));
-	eth_q_conf.ev.priority = RTE_EVENT_DEV_PRIORITY_NORMAL;
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		nb_adapter++;
-	}
-
-	evt_rsrc->rx_adptr.nb_rx_adptr = nb_adapter;
-	evt_rsrc->rx_adptr.rx_adptr = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->rx_adptr.nb_rx_adptr);
-	if (!evt_rsrc->rx_adptr.rx_adptr) {
-		free(evt_rsrc->evp.event_p_id);
-		free(evt_rsrc->evq.event_q_id);
-		rte_panic("Failed to allocate memery for Rx adapter\n");
-	}
-
-	/* Assigned ethernet port. 8< */
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-
-		if (rsrc->evt_vec.enabled) {
-			uint32_t cap;
-
-			if (rte_event_eth_rx_adapter_caps_get(event_d_id,
-							      port_id, &cap))
-				rte_panic(
-					"Failed to get event rx adapter capability");
-
-			if (cap & RTE_EVENT_ETH_RX_ADAPTER_CAP_EVENT_VECTOR) {
-				eth_q_conf.vector_sz = rsrc->evt_vec.size;
-				eth_q_conf.vector_timeout_ns =
-					rsrc->evt_vec.timeout_ns;
-				eth_q_conf.vector_mp = rsrc->evt_vec_pool;
-				eth_q_conf.rx_queue_flags |=
-				RTE_EVENT_ETH_RX_ADAPTER_QUEUE_EVENT_VECTOR;
-			} else {
-				rte_panic(
-					"Rx adapter doesn't support event vector");
-			}
-		}
-
-		ret = rte_event_eth_rx_adapter_create(adapter_id, event_d_id,
-						&evt_rsrc->def_p_conf);
-		if (ret)
-			rte_panic("Failed to create rx adapter[%d]\n",
-				  adapter_id);
-
-		/* Configure user requested sched type*/
-		eth_q_conf.ev.sched_type = rsrc->sched_type;
-		eth_q_conf.ev.queue_id = evt_rsrc->evq.event_q_id[q_id];
-		ret = rte_event_eth_rx_adapter_queue_add(adapter_id, port_id,
-							 -1, &eth_q_conf);
-		if (ret)
-			rte_panic("Failed to add queues to Rx adapter\n");
-
-		ret = rte_event_eth_rx_adapter_start(adapter_id);
-		if (ret)
-			rte_panic("Rx adapter[%d] start Failed\n", adapter_id);
-
-		evt_rsrc->rx_adptr.rx_adptr[adapter_id] = adapter_id;
-		adapter_id++;
-		if (q_id < evt_rsrc->evq.nb_queues)
-			q_id++;
-	}
-
-	evt_rsrc->tx_adptr.nb_tx_adptr = nb_adapter;
-	evt_rsrc->tx_adptr.tx_adptr = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->tx_adptr.nb_tx_adptr);
-	if (!evt_rsrc->tx_adptr.tx_adptr) {
-		free(evt_rsrc->rx_adptr.rx_adptr);
-		free(evt_rsrc->evp.event_p_id);
-		free(evt_rsrc->evq.event_q_id);
-		rte_panic("Failed to allocate memery for Rx adapter\n");
-	}
-
-	adapter_id = 0;
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((rsrc->enabled_port_mask & (1 << port_id)) == 0)
-			continue;
-		ret = rte_event_eth_tx_adapter_create(adapter_id, event_d_id,
-						&evt_rsrc->def_p_conf);
-		if (ret)
-			rte_panic("Failed to create tx adapter[%d]\n",
-				  adapter_id);
-
-		ret = rte_event_eth_tx_adapter_queue_add(adapter_id, port_id,
-							 -1);
-		if (ret)
-			rte_panic("Failed to add queues to Tx adapter\n");
-
-		ret = rte_event_eth_tx_adapter_start(adapter_id);
-		if (ret)
-			rte_panic("Tx adapter[%d] start Failed\n", adapter_id);
-
-		evt_rsrc->tx_adptr.tx_adptr[adapter_id] = adapter_id;
-		adapter_id++;
-	}
-	/* >8 End of assigned ethernet port. */
-}
-
-void
-l2fwd_event_set_internal_port_ops(struct event_setup_ops *ops)
-{
-	ops->event_device_setup = l2fwd_event_device_setup_internal_port;
-	ops->event_queue_setup = l2fwd_event_queue_setup_internal_port;
-	ops->event_port_setup = l2fwd_event_port_setup_internal_port;
-	ops->adapter_setup = l2fwd_rx_tx_adapter_setup_internal_port;
-}
diff --git a/examples/l2fwd-event/main.c b/examples/l2fwd-event/main.c
index 6ab59eb4ef..6ac4c410ff 100644
--- a/examples/l2fwd-event/main.c
+++ b/examples/l2fwd-event/main.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #include <rte_string_fns.h>
@@ -378,11 +379,11 @@ static int
 l2fwd_launch_one_lcore(void *args)
 {
 	struct l2fwd_resources *rsrc = args;
+	event_loop_cb l2fwd_event_loop = rsrc->l2fwd_event_loop;
 	struct l2fwd_poll_resources *poll_rsrc = rsrc->poll_rsrc;
-	struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
 
 	if (rsrc->event_mode)
-		evt_rsrc->ops.l2fwd_event_loop(rsrc);
+		l2fwd_event_loop(rsrc);
 	else
 		poll_rsrc->poll_main_loop(rsrc);
 
@@ -493,15 +494,14 @@ print_stats(struct l2fwd_resources *rsrc)
 	}
 
 	if (rsrc->event_mode) {
-		struct l2fwd_event_resources *evt_rsrc = rsrc->evt_rsrc;
+		struct eventdev_common *evt_rsrc = rsrc->evt_rsrc;
 		struct rte_event_eth_rx_adapter_stats rx_adptr_stats;
 		struct rte_event_eth_tx_adapter_stats tx_adptr_stats;
 		int ret, i;
 
 		for (i = 0; i < evt_rsrc->rx_adptr.nb_rx_adptr; i++) {
-			ret = rte_event_eth_rx_adapter_stats_get(
-					evt_rsrc->rx_adptr.rx_adptr[i],
-					&rx_adptr_stats);
+			ret = rte_event_eth_rx_adapter_stats_get(evt_rsrc->rx_adptr.rx_adptr[i],
+				&rx_adptr_stats);
 			if (ret < 0)
 				continue;
 			printf("\nRx adapter[%d] statistics===================="
@@ -524,8 +524,7 @@ print_stats(struct l2fwd_resources *rsrc)
 				   rx_adptr_stats.rx_enq_end_ts);
 		}
 		for (i = 0; i <  evt_rsrc->tx_adptr.nb_tx_adptr; i++) {
-			ret = rte_event_eth_tx_adapter_stats_get(
-					evt_rsrc->tx_adptr.tx_adptr[i],
+			ret = rte_event_eth_tx_adapter_stats_get(evt_rsrc->tx_adptr.tx_adptr[i],
 					&tx_adptr_stats);
 			if (ret < 0)
 				continue;
@@ -596,6 +595,7 @@ main(int argc, char **argv)
 	uint32_t nb_mbufs;
 	uint16_t nb_ports;
 	int i, ret;
+	struct eventdev_common *evt_rsrc;
 
 	/* Init EAL. 8< */
 	ret = rte_eal_init(argc, argv);
@@ -718,18 +718,14 @@ main(int argc, char **argv)
 				 SKIP_MAIN);
 	l2fwd_event_print_stats(rsrc);
 	if (rsrc->event_mode) {
-		struct l2fwd_event_resources *evt_rsrc =
-							rsrc->evt_rsrc;
+		evt_rsrc = rsrc->evt_rsrc;
 		for (i = 0; i < evt_rsrc->rx_adptr.nb_rx_adptr; i++)
-			rte_event_eth_rx_adapter_stop(
-				evt_rsrc->rx_adptr.rx_adptr[i]);
+			rte_event_eth_rx_adapter_stop(evt_rsrc->rx_adptr.rx_adptr[i]);
 		for (i = 0; i < evt_rsrc->tx_adptr.nb_tx_adptr; i++)
-			rte_event_eth_tx_adapter_stop(
-				evt_rsrc->tx_adptr.tx_adptr[i]);
+			rte_event_eth_tx_adapter_stop(evt_rsrc->tx_adptr.tx_adptr[i]);
 
 		RTE_ETH_FOREACH_DEV(port_id) {
-			if ((rsrc->enabled_port_mask &
-							(1 << port_id)) == 0)
+			if (!(rsrc->enabled_port_mask & (1 << port_id)))
 				continue;
 			ret = rte_eth_dev_stop(port_id);
 			if (ret < 0)
@@ -739,21 +735,18 @@ main(int argc, char **argv)
 
 		rte_eal_mp_wait_lcore();
 		RTE_ETH_FOREACH_DEV(port_id) {
-			if ((rsrc->enabled_port_mask &
-							(1 << port_id)) == 0)
+			if (!(rsrc->enabled_port_mask & (1 << port_id)))
 				continue;
 			rte_eth_dev_close(port_id);
 		}
 
 		rte_event_dev_stop(evt_rsrc->event_d_id);
 		rte_event_dev_close(evt_rsrc->event_d_id);
-
 	} else {
 		rte_eal_mp_wait_lcore();
 
 		RTE_ETH_FOREACH_DEV(port_id) {
-			if ((rsrc->enabled_port_mask &
-							(1 << port_id)) == 0)
+			if (!(rsrc->enabled_port_mask & (1 << port_id)))
 				continue;
 			printf("Closing port %d...", port_id);
 			ret = rte_eth_dev_stop(port_id);
diff --git a/examples/l2fwd-event/meson.build b/examples/l2fwd-event/meson.build
index 5bc8188086..0b5e99109b 100644
--- a/examples/l2fwd-event/meson.build
+++ b/examples/l2fwd-event/meson.build
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(C) 2019 Marvell International Ltd.
+# Copyright 2026 NXP
 #
 
 # meson file, for building this example as part of a main DPDK build.
@@ -9,11 +10,11 @@
 
 allow_experimental_apis = true
 deps += 'eventdev'
+includes += include_directories('../common/event')
 sources = files(
+        '../common/event/eventdev_common.c',
         'main.c',
         'l2fwd_common.c',
         'l2fwd_event.c',
-        'l2fwd_event_generic.c',
-        'l2fwd_event_internal_port.c',
         'l2fwd_poll.c',
 )
-- 
2.43.0


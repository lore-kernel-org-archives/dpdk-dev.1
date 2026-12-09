Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E04606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Dmu1aORq
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1B82F427DB;
	Wed,  9 Dec 2026 13:06:24 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id B164640E1E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:18 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 841F860000A7;
 Wed,  9 Dec 2026 13:06:18 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zdImtQ3f57zM; Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 0EA2C60000B5;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 0EA2C60000B5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817974;
 bh=BVKNntJ0Sgv3Y9qLQJo5cHoHm7Vk83SADiOLTC2bGNI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Dmu1aORq5kukmPqR4yMK9UN/GIQRVufKmMnUFANp5lU2t5mvV27l11+aPrfuVkrzb
 rhCOh8rVz2Z9oY1g3o0EJZL5vobv4lkiEvE83s+jbqYHZnZO2U5bSK6nvVOTSiOvSi
 MW44x+adCRvOFgivH7ZYbBxBwlnyOdAxpMMzT6D7JBWaDDsCQNcQcusvKAEh2dzwiv
 TIDV0YoJr/TFq2HQSMXXHleVOCyj4dki/IbAEKBpVW9EcQPdwUUf3UYOYxvdxCxoYJ
 bUQUBHGt8Yu5A3Rgv+MfZkNmxgK12qnoDLPRmJgdJ5fpF3hj/nRftndKMhPg9H+i0M
 q3q8ZLsFI1qig==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 246931800226;
 Wed,  9 Dec 2026 20:06:13 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 5/9] examples/l3fwd: reuse common eventdev setup
Date: Wed,  9 Dec 2026 17:36:04 +0530
Message-ID: <20261209120608.1859214-6-prashant.gupta_3@nxp.com>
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

Use common Eventdev resources and helpers for capability detection,
device, queue and port configuration, Rx/Tx adapter setup and worker
cleanup.

Remove the duplicated generic and internal-port setup implementations.
Update resource references and build inputs.

Keep worker selection and application-specific configuration policies
in l3fwd. Retain the separate Ethernet initialization paths for poll
and event modes.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 examples/l3fwd/Makefile                    |   9 +-
 examples/l3fwd/l3fwd_em.c                  |  37 ++-
 examples/l3fwd/l3fwd_event.c               | 144 ++-------
 examples/l3fwd/l3fwd_event.h               |  79 ++---
 examples/l3fwd/l3fwd_event_generic.c       | 319 --------------------
 examples/l3fwd/l3fwd_event_internal_port.c | 321 ---------------------
 examples/l3fwd/l3fwd_fib.c                 |  27 +-
 examples/l3fwd/l3fwd_lpm.c                 |  37 ++-
 examples/l3fwd/main.c                      |  60 ++--
 examples/l3fwd/meson.build                 |   5 +-
 10 files changed, 132 insertions(+), 906 deletions(-)
 delete mode 100644 examples/l3fwd/l3fwd_event_generic.c
 delete mode 100644 examples/l3fwd/l3fwd_event_internal_port.c

diff --git a/examples/l3fwd/Makefile b/examples/l3fwd/Makefile
index a06480a19e..b74ea28998 100644
--- a/examples/l3fwd/Makefile
+++ b/examples/l3fwd/Makefile
@@ -1,12 +1,14 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(c) 2010-2016 Intel Corporation
+# Copyright 2026 NXP
 
 # binary name
 APP = l3fwd
 
 # all source are stored in SRCS-y
 SRCS-y := main.c l3fwd_acl.c l3fwd_lpm.c l3fwd_fib.c l3fwd_em.c l3fwd_event.c
-SRCS-y += l3fwd_event_generic.c l3fwd_event_internal_port.c
+EVENT_COMMON_DIR := ../common/event
+SRCS-y += $(EVENT_COMMON_DIR)/eventdev_common.c
 
 PKGCONF ?= pkg-config
 
@@ -30,11 +32,12 @@ LDFLAGS_SHARED = $(shell $(PKGCONF) --libs libdpdk)
 LDFLAGS_STATIC = $(shell $(PKGCONF) --static --libs libdpdk)
 
 CFLAGS += -I../common
+CFLAGS += -I$(EVENT_COMMON_DIR)
 
-build/$(APP)-shared: $(SRCS-y) Makefile $(PC_FILE) | build
+build/$(APP)-shared: $(SRCS-y) $(EVENT_COMMON_DIR)/eventdev_common.h Makefile $(PC_FILE) | build
 	$(CC) $(CFLAGS) $(SRCS-y) -o $@ $(LDFLAGS) $(LDFLAGS_SHARED)
 
-build/$(APP)-static: $(SRCS-y) Makefile $(PC_FILE) | build
+build/$(APP)-static: $(SRCS-y) $(EVENT_COMMON_DIR)/eventdev_common.h Makefile $(PC_FILE) | build
 	$(CC) $(CFLAGS) $(SRCS-y) -o $@ $(LDFLAGS) $(LDFLAGS_STATIC)
 
 build:
diff --git a/examples/l3fwd/l3fwd_em.c b/examples/l3fwd/l3fwd_em.c
index 9aa23759d3..6ec05dfee0 100644
--- a/examples/l3fwd/l3fwd_em.c
+++ b/examples/l3fwd/l3fwd_em.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2010-2016 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #include <stdio.h>
@@ -672,10 +673,10 @@ static __rte_always_inline void
 em_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 		const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-		evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
 	uint8_t deq = 0, enq = 0;
 	struct lcore_conf *lconf;
 	unsigned int lcore_id;
@@ -725,18 +726,18 @@ em_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, &ev, enq, deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, &ev, enq, deq, 0);
 }
 
 static __rte_always_inline void
 em_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 		const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-		evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	int i, nb_enq = 0, nb_deq = 0;
 	struct lcore_conf *lconf;
@@ -799,8 +800,7 @@ em_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 0);
 }
 
 static __rte_always_inline void
@@ -858,11 +858,11 @@ static __rte_always_inline void
 em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		     const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id =
-		evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	int i, nb_enq = 0, nb_deq = 0;
 	struct lcore_conf *lconf;
@@ -924,8 +924,7 @@ em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 1);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 1);
 	rte_free(dst_ports);
 }
 
diff --git a/examples/l3fwd/l3fwd_event.c b/examples/l3fwd/l3fwd_event.c
index 20be22c6db..1289877d4e 100644
--- a/examples/l3fwd/l3fwd_event.c
+++ b/examples/l3fwd/l3fwd_event.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #ifdef RTE_LIB_EVENTDEV
@@ -15,6 +16,7 @@ static void
 print_ethaddr(const char *name, const struct rte_ether_addr *eth_addr)
 {
 	char buf[RTE_ETHER_ADDR_FMT_SIZE];
+
 	rte_ether_format_addr(buf, RTE_ETHER_ADDR_FMT_SIZE, eth_addr);
 	printf("%s%s", name, buf);
 }
@@ -58,7 +60,7 @@ l3fwd_eth_dev_port_setup(struct rte_eth_conf *port_conf)
 	RTE_ETH_FOREACH_DEV(port_id) {
 		local_port_conf = *port_conf;
 		/* skip ports that are not enabled */
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0) {
+		if (!(evt_rsrc->port_mask & (1 << port_id))) {
 			printf("\nSkipping disabled port %d\n", port_id);
 			continue;
 		}
@@ -70,12 +72,12 @@ l3fwd_eth_dev_port_setup(struct rte_eth_conf *port_conf)
 		       evt_rsrc->eth_rx_queues);
 
 		ret = rte_eth_dev_info_get(port_id, &dev_info);
-		if (ret != 0)
+		if (ret)
 			rte_panic("Error during getting device (port %u) info:"
 				  "%s\n", port_id, strerror(-ret));
 
 		ret = config_port_max_pkt_len(&local_port_conf, &dev_info);
-		if (ret != 0)
+		if (ret)
 			rte_exit(EXIT_FAILURE,
 				"Invalid max packet length: %u (port %u)\n",
 				max_pkt_len, port_id);
@@ -172,54 +174,13 @@ l3fwd_eth_dev_port_setup(struct rte_eth_conf *port_conf)
 	}
 }
 
-static void
-l3fwd_event_capability_setup(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-	uint32_t caps = 0;
-	uint16_t i;
-	int ret;
-
-	RTE_ETH_FOREACH_DEV(i) {
-		ret = rte_event_eth_tx_adapter_caps_get(0, i, &caps);
-		if (ret)
-			rte_exit(EXIT_FAILURE,
-				 "Invalid capability for Tx adptr port %d\n",
-				 i);
-
-		evt_rsrc->tx_mode_q |= !(caps &
-				   RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT);
-	}
-
-	if (evt_rsrc->tx_mode_q)
-		l3fwd_event_set_generic_ops(&evt_rsrc->ops);
-	else
-		l3fwd_event_set_internal_port_ops(&evt_rsrc->ops);
-}
-
-int
-l3fwd_get_free_event_port(struct l3fwd_event_resources *evt_rsrc)
-{
-	static int index;
-	int port_id;
-
-	rte_spinlock_lock(&evt_rsrc->evp.lock);
-	if (index >= evt_rsrc->evp.nb_ports) {
-		printf("No free event port is available\n");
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
 void
 l3fwd_event_resource_setup(struct rte_eth_conf *port_conf)
 {
 	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
+	struct eventdev_common_config config;
+	uint16_t failed_port;
+	uint8_t vector_en, tx_mode_q, has_burst;
 	const event_loop_cb lpm_event_loop[2][2][2] = {
 		[0][0][0] = lpm_event_main_loop_tx_d,
 		[0][0][1] = lpm_event_main_loop_tx_d_burst,
@@ -250,7 +211,6 @@ l3fwd_event_resource_setup(struct rte_eth_conf *port_conf)
 		[1][1][0] = fib_event_main_loop_tx_q_vector,
 		[1][1][1] = fib_event_main_loop_tx_q_burst_vector,
 	};
-	uint32_t event_queue_cfg;
 	int ret;
 
 	if (!evt_rsrc->enabled)
@@ -259,87 +219,23 @@ l3fwd_event_resource_setup(struct rte_eth_conf *port_conf)
 	if (!rte_event_dev_count())
 		rte_exit(EXIT_FAILURE, "No Eventdev found");
 
-	/* Setup eventdev capability callbacks */
-	l3fwd_event_capability_setup();
+	ret = eventdev_common_capability_setup(&evt_rsrc->common, &failed_port);
+	if (ret)
+		rte_exit(EXIT_FAILURE,
+			 "Invalid capability for Tx adptr port %d\n", failed_port);
 
-	/* Ethernet device configuration */
 	l3fwd_eth_dev_port_setup(port_conf);
+	config = l3fwd_event_config(evt_rsrc);
 
-	/* Event device configuration */
-	event_queue_cfg = evt_rsrc->ops.event_device_setup();
-
-	/* Event queue configuration */
-	evt_rsrc->ops.event_queue_setup(event_queue_cfg);
-
-	/* Event port configuration */
-	evt_rsrc->ops.event_port_setup();
-
-	/* Rx/Tx adapters configuration */
-	evt_rsrc->ops.adapter_setup();
-
-	/* Start event device */
-	ret = rte_event_dev_start(evt_rsrc->event_d_id);
+	ret = eventdev_common_resource_setup(&evt_rsrc->common, &config);
 	if (ret < 0)
 		rte_exit(EXIT_FAILURE, "Error in starting eventdev");
+	vector_en = evt_rsrc->vector_enabled;
+	tx_mode_q = evt_rsrc->common.tx_mode_q;
+	has_burst = evt_rsrc->common.has_burst;
 
-	evt_rsrc->ops.lpm_event_loop =
-		lpm_event_loop[evt_rsrc->vector_enabled][evt_rsrc->tx_mode_q]
-			      [evt_rsrc->has_burst];
-
-	evt_rsrc->ops.em_event_loop =
-		em_event_loop[evt_rsrc->vector_enabled][evt_rsrc->tx_mode_q]
-			     [evt_rsrc->has_burst];
-
-	evt_rsrc->ops.fib_event_loop =
-		fib_event_loop[evt_rsrc->vector_enabled][evt_rsrc->tx_mode_q]
-			      [evt_rsrc->has_burst];
-}
-
-static void
-l3fwd_event_vector_array_free(struct rte_event events[], uint16_t num)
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
-l3fwd_event_port_flush(uint8_t event_d_id __rte_unused, struct rte_event ev,
-		       void *args __rte_unused)
-{
-	if (ev.event_type & RTE_EVENT_TYPE_VECTOR)
-		l3fwd_event_vector_array_free(&ev, 1);
-	else
-		rte_pktmbuf_free(ev.mbuf);
-}
-
-void
-l3fwd_event_worker_cleanup(uint8_t event_d_id, uint8_t event_p_id,
-			   struct rte_event events[], uint16_t nb_enq,
-			   uint16_t nb_deq, uint8_t is_vector)
-{
-	int i;
-
-	if (nb_deq) {
-		if (is_vector)
-			l3fwd_event_vector_array_free(events + nb_enq,
-						      nb_deq - nb_enq);
-		else
-			for (i = nb_enq; i < nb_deq; i++)
-				rte_pktmbuf_free(events[i].mbuf);
-
-		for (i = 0; i < nb_deq; i++)
-			events[i].op = RTE_EVENT_OP_RELEASE;
-		rte_event_enqueue_burst(event_d_id, event_p_id, events, nb_deq);
-	}
-
-	rte_event_port_quiesce(event_d_id, event_p_id, l3fwd_event_port_flush,
-			       NULL);
+	evt_rsrc->lpm_event_loop = lpm_event_loop[vector_en][tx_mode_q][has_burst];
+	evt_rsrc->em_event_loop = em_event_loop[vector_en][tx_mode_q][has_burst];
+	evt_rsrc->fib_event_loop = fib_event_loop[vector_en][tx_mode_q][has_burst];
 }
 #endif /* RTE_LIB_EVENTDEV */
diff --git a/examples/l3fwd/l3fwd_event.h b/examples/l3fwd/l3fwd_event.h
index c6a4a89127..0fc7df2779 100644
--- a/examples/l3fwd/l3fwd_event.h
+++ b/examples/l3fwd/l3fwd_event.h
@@ -1,11 +1,13 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(C) 2019 Marvell International Ltd.
+ * Copyright 2026 NXP
  */
 
 #ifndef __L3FWD_EVENTDEV_H__
 #define __L3FWD_EVENTDEV_H__
 
 #include <rte_common.h>
+#include <rte_lcore.h>
 #include <rte_service.h>
 #include <rte_spinlock.h>
 
@@ -15,68 +17,25 @@
 #include <rte_event_eth_tx_adapter.h>
 
 #include "l3fwd.h"
+#include "eventdev_common.h"
 
 #define L3FWD_EVENT_SINGLE     0x1
 #define L3FWD_EVENT_BURST      0x2
 #define L3FWD_EVENT_TX_DIRECT  0x4
 #define L3FWD_EVENT_TX_ENQ     0x8
 
-typedef uint32_t (*event_device_setup_cb)(void);
-typedef void (*event_queue_setup_cb)(uint32_t event_queue_cfg);
-typedef void (*event_port_setup_cb)(void);
-typedef void (*adapter_setup_cb)(void);
 typedef int (*event_loop_cb)(void *);
 
-struct l3fwd_event_queues {
-	uint8_t *event_q_id;
-	uint8_t	nb_queues;
-};
-
-struct l3fwd_event_ports {
-	uint8_t *event_p_id;
-	uint8_t	nb_ports;
-	rte_spinlock_t lock;
-};
-
-struct l3fwd_event_rx_adptr {
-	uint32_t service_id;
-	uint8_t	nb_rx_adptr;
-	uint8_t *rx_adptr;
-};
-
-struct l3fwd_event_tx_adptr {
-	uint32_t service_id;
-	uint8_t	nb_tx_adptr;
-	uint8_t *tx_adptr;
-};
-
-struct l3fwd_event_setup_ops {
-	event_device_setup_cb event_device_setup;
-	event_queue_setup_cb event_queue_setup;
-	event_port_setup_cb event_port_setup;
-	adapter_setup_cb adapter_setup;
+struct l3fwd_event_resources {
+	struct eventdev_common common;
 	event_loop_cb lpm_event_loop;
 	event_loop_cb em_event_loop;
 	event_loop_cb fib_event_loop;
-};
-
-struct l3fwd_event_resources {
-	struct rte_event_port_conf def_p_conf;
-	struct l3fwd_event_rx_adptr rx_adptr;
-	struct l3fwd_event_tx_adptr tx_adptr;
-	uint8_t disable_implicit_release;
-	struct l3fwd_event_setup_ops ops;
-	struct rte_mempool * (*pkt_pool)[NB_SOCKETS];
+	struct rte_mempool *(*pkt_pool)[NB_SOCKETS];
 	struct rte_mempool **vec_pool;
-	struct l3fwd_event_queues evq;
-	struct l3fwd_event_ports evp;
 	uint32_t port_mask;
 	uint8_t per_port_pool;
-	uint8_t event_d_id;
 	uint8_t sched_type;
-	uint8_t tx_mode_q;
-	uint8_t deq_depth;
-	uint8_t has_burst;
 	uint8_t enabled;
 	uint8_t vector_enabled;
 	uint16_t eth_rx_queues;
@@ -84,6 +43,25 @@ struct l3fwd_event_resources {
 	uint64_t vector_tmo_ns;
 };
 
+static inline struct eventdev_common_config
+l3fwd_event_config(struct l3fwd_event_resources *rsrc)
+{
+	return (struct eventdev_common_config) {
+		.vector = {
+			.pools = rsrc->vec_pool,
+			.timeout_ns = rsrc->vector_tmo_ns,
+			.size = rsrc->vector_size,
+			.enabled = rsrc->vector_enabled && !rsrc->common.tx_mode_q,
+			.per_port_pool = rsrc->per_port_pool,
+		},
+		.port_mask = rsrc->port_mask,
+		.adapter_alloc_error = "Failed to allocate memory for Rx adapter\n",
+		.num_workers = rte_lcore_count() -
+			(rsrc->common.tx_mode_q ? rte_service_lcore_count() : 0),
+		.sched_type = rsrc->sched_type,
+	};
+}
+
 #if defined(RTE_ARCH_X86)
 #include "l3fwd_sse.h"
 #elif defined __ARM_NEON
@@ -159,12 +137,5 @@ process_event_vector(struct rte_event_vector *vec, uint16_t *dst_port)
 
 struct l3fwd_event_resources *l3fwd_get_eventdev_rsrc(void);
 void l3fwd_event_resource_setup(struct rte_eth_conf *port_conf);
-int l3fwd_get_free_event_port(struct l3fwd_event_resources *eventdev_rsrc);
-void l3fwd_event_set_generic_ops(struct l3fwd_event_setup_ops *ops);
-void l3fwd_event_set_internal_port_ops(struct l3fwd_event_setup_ops *ops);
-void l3fwd_event_worker_cleanup(uint8_t event_d_id, uint8_t event_p_id,
-				struct rte_event events[], uint16_t nb_enq,
-				uint16_t nb_deq, uint8_t is_vector);
-
 #endif /* RTE_LIB_EVENTDEV */
 #endif /* __L3FWD_EVENTDEV_H__ */
diff --git a/examples/l3fwd/l3fwd_event_generic.c b/examples/l3fwd/l3fwd_event_generic.c
deleted file mode 100644
index 3a18001b74..0000000000
--- a/examples/l3fwd/l3fwd_event_generic.c
+++ /dev/null
@@ -1,319 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(C) 2019 Marvell International Ltd.
- */
-
-#ifdef RTE_LIB_EVENTDEV
-#include <stdbool.h>
-
-#include "l3fwd.h"
-#include "l3fwd_event.h"
-
-static uint32_t
-l3fwd_event_device_setup_generic(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
-			continue;
-		ethdev_count++;
-	}
-
-	/* Event device configuration */
-	rte_event_dev_info_get(event_d_id, &dev_info);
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
-	num_workers = rte_lcore_count() - rte_service_lcore_count();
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
-l3fwd_event_port_setup_generic(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-	}
-	/* init spinlock */
-	rte_spinlock_init(&evt_rsrc->evp.lock);
-
-	evt_rsrc->def_p_conf = event_p_conf;
-}
-
-static void
-l3fwd_event_queue_setup_generic(uint32_t event_queue_cfg)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-	uint8_t event_d_id = evt_rsrc->event_d_id;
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
-	event_q_conf.schedule_type = evt_rsrc->sched_type;
-	evt_rsrc->evq.event_q_id = (uint8_t *)malloc(sizeof(uint8_t) *
-					evt_rsrc->evq.nb_queues);
-	if (!evt_rsrc->evq.event_q_id)
-		rte_panic("Memory allocation failure\n");
-
-	ret = rte_event_queue_default_conf_get(event_d_id, 0, &def_q_conf);
-	if (ret < 0)
-		rte_panic("Error to get default config of event queue\n");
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
-l3fwd_rx_tx_adapter_setup_generic(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-		rte_panic("Failed to allocate memory for Rx adapter\n");
-	}
-
-	ret = rte_event_eth_rx_adapter_create(rx_adptr_id, event_d_id,
-					      &evt_rsrc->def_p_conf);
-	if (ret)
-		rte_panic("Failed to create rx adapter\n");
-
-	/* Configure user requested sched type */
-	eth_q_conf.ev.sched_type = evt_rsrc->sched_type;
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
-			continue;
-		eth_q_conf.ev.queue_id = evt_rsrc->evq.event_q_id[i];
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
-		rte_panic("Failed to allocate memory for Rx adapter\n");
-	}
-
-	ret = rte_event_eth_tx_adapter_create(tx_adptr_id, event_d_id,
-					      &evt_rsrc->def_p_conf);
-	if (ret)
-		rte_panic("Failed to create tx adapter\n");
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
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
-
-	ret = rte_event_eth_tx_adapter_start(tx_adptr_id);
-	if (ret)
-		rte_panic("Tx adapter[%d] start Failed\n", tx_adptr_id);
-
-	evt_rsrc->tx_adptr.tx_adptr[0] = tx_adptr_id;
-}
-
-void
-l3fwd_event_set_generic_ops(struct l3fwd_event_setup_ops *ops)
-{
-	ops->event_device_setup = l3fwd_event_device_setup_generic;
-	ops->event_queue_setup = l3fwd_event_queue_setup_generic;
-	ops->event_port_setup = l3fwd_event_port_setup_generic;
-	ops->adapter_setup = l3fwd_rx_tx_adapter_setup_generic;
-}
-#endif /* RTE_LIB_EVENTDEV */
diff --git a/examples/l3fwd/l3fwd_event_internal_port.c b/examples/l3fwd/l3fwd_event_internal_port.c
deleted file mode 100644
index b390e3469d..0000000000
--- a/examples/l3fwd/l3fwd_event_internal_port.c
+++ /dev/null
@@ -1,321 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(C) 2019 Marvell International Ltd.
- */
-
-#ifdef RTE_LIB_EVENTDEV
-#include <stdbool.h>
-
-#include "l3fwd.h"
-#include "l3fwd_event.h"
-
-static uint32_t
-l3fwd_event_device_setup_internal_port(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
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
-	num_workers = rte_lcore_count();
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
-l3fwd_event_port_setup_internal_port(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-l3fwd_event_queue_setup_internal_port(uint32_t event_queue_cfg)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-	event_q_conf.schedule_type = evt_rsrc->sched_type;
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
-l3fwd_rx_tx_adapter_setup_internal_port(void)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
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
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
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
-		rte_panic("Failed to allocate memory for Rx adapter\n");
-	}
-
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
-			continue;
-
-		if (evt_rsrc->vector_enabled) {
-			uint32_t cap;
-
-			if (rte_event_eth_rx_adapter_caps_get(event_d_id,
-							      port_id, &cap))
-				rte_panic(
-					"Failed to get event rx adapter capability");
-
-			if (cap & RTE_EVENT_ETH_RX_ADAPTER_CAP_EVENT_VECTOR) {
-				eth_q_conf.vector_sz = evt_rsrc->vector_size;
-				eth_q_conf.vector_timeout_ns =
-					evt_rsrc->vector_tmo_ns;
-				eth_q_conf.vector_mp =
-					evt_rsrc->per_port_pool ?
-						evt_rsrc->vec_pool[port_id] :
-						evt_rsrc->vec_pool[0];
-				eth_q_conf.rx_queue_flags |=
-				RTE_EVENT_ETH_RX_ADAPTER_QUEUE_EVENT_VECTOR;
-			} else {
-				rte_panic(
-					"Rx adapter doesn't support event vector");
-			}
-		}
-
-		ret = rte_event_eth_rx_adapter_create(adapter_id, event_d_id,
-						      &evt_rsrc->def_p_conf);
-		if (ret)
-			rte_panic("Failed to create rx adapter[%d]\n",
-				  adapter_id);
-
-		/* Configure user requested sched type*/
-		eth_q_conf.ev.sched_type = evt_rsrc->sched_type;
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
-		rte_panic("Failed to allocate memory for Rx adapter\n");
-	}
-
-	adapter_id = 0;
-	RTE_ETH_FOREACH_DEV(port_id) {
-		if ((evt_rsrc->port_mask & (1 << port_id)) == 0)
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
-}
-
-void
-l3fwd_event_set_internal_port_ops(struct l3fwd_event_setup_ops *ops)
-{
-	ops->event_device_setup = l3fwd_event_device_setup_internal_port;
-	ops->event_queue_setup = l3fwd_event_queue_setup_internal_port;
-	ops->event_port_setup = l3fwd_event_port_setup_internal_port;
-	ops->adapter_setup = l3fwd_rx_tx_adapter_setup_internal_port;
-}
-#endif /* RTE_LIB_EVENTDEV */
diff --git a/examples/l3fwd/l3fwd_fib.c b/examples/l3fwd/l3fwd_fib.c
index 32c8847130..476b21d408 100644
--- a/examples/l3fwd/l3fwd_fib.c
+++ b/examples/l3fwd/l3fwd_fib.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2021 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #include <stdio.h>
@@ -259,11 +260,11 @@ static __rte_always_inline void
 fib_event_loop(struct l3fwd_event_resources *evt_rsrc,
 		const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-			evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	int i, nb_enq = 0, nb_deq = 0;
 	struct lcore_conf *lconf;
@@ -390,8 +391,7 @@ fib_event_loop(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 0);
 }
 
 int __rte_noinline
@@ -516,11 +516,11 @@ static __rte_always_inline void
 fib_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		      const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id =
-		evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	uint8_t *type_arr;
 	struct rte_ipv6_addr *ipv6_arr;
@@ -593,8 +593,7 @@ fib_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 1);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 1);
 	rte_free((void *)mem);
 }
 
diff --git a/examples/l3fwd/l3fwd_lpm.c b/examples/l3fwd/l3fwd_lpm.c
index 77701503f7..f1371aff26 100644
--- a/examples/l3fwd/l3fwd_lpm.c
+++ b/examples/l3fwd/l3fwd_lpm.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2010-2016 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #include <stdio.h>
@@ -257,10 +258,10 @@ static __rte_always_inline void
 lpm_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 		const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-		evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
 	uint8_t enq = 0, deq = 0;
 	struct lcore_conf *lconf;
 	unsigned int lcore_id;
@@ -302,18 +303,18 @@ lpm_event_loop_single(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, &ev, enq, deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, &ev, enq, deq, 0);
 }
 
 static __rte_always_inline void
 lpm_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 		const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id = evt_rsrc->evq.event_q_id[
-		evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	int i, nb_enq = 0, nb_deq = 0;
 	struct lcore_conf *lconf;
@@ -370,8 +371,7 @@ lpm_event_loop_burst(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 0);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 0);
 }
 
 static __rte_always_inline void
@@ -453,11 +453,11 @@ static __rte_always_inline void
 lpm_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		      const uint8_t flags)
 {
-	const int event_p_id = l3fwd_get_free_event_port(evt_rsrc);
-	const uint8_t tx_q_id =
-		evt_rsrc->evq.event_q_id[evt_rsrc->evq.nb_queues - 1];
-	const uint8_t event_d_id = evt_rsrc->event_d_id;
-	const uint16_t deq_len = evt_rsrc->deq_depth;
+	struct eventdev_common *com = &evt_rsrc->common;
+	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
+	const uint8_t tx_q_id = com->evq.event_q_id[com->evq.nb_queues - 1];
+	const uint8_t event_d_id = com->event_d_id;
+	const uint16_t deq_len = com->deq_depth;
 	struct rte_event events[MAX_PKT_BURST];
 	int i, nb_enq = 0, nb_deq = 0;
 	struct lcore_conf *lconf;
@@ -514,8 +514,7 @@ lpm_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 		}
 	}
 
-	l3fwd_event_worker_cleanup(event_d_id, event_p_id, events, nb_enq,
-				   nb_deq, 1);
+	eventdev_common_worker_cleanup(event_d_id, event_p_id, events, nb_enq, nb_deq, 1);
 	rte_free(dst_port_list);
 }
 
diff --git a/examples/l3fwd/main.c b/examples/l3fwd/main.c
index 5d061a1cf7..9a9e2e60f2 100644
--- a/examples/l3fwd/main.c
+++ b/examples/l3fwd/main.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2010-2021 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #include <stdio.h>
@@ -1415,16 +1416,16 @@ l3fwd_poll_resource_setup(void)
 		nb_rx_queue = get_port_n_rx_queues(portid);
 		n_tx_queue = nb_lcores;
 		printf("Creating queues: nb_rxq=%d nb_txq=%u... ",
-			nb_rx_queue, (unsigned)n_tx_queue );
+			nb_rx_queue, n_tx_queue);
 
 		ret = rte_eth_dev_info_get(portid, &dev_info);
-		if (ret != 0)
+		if (ret)
 			rte_exit(EXIT_FAILURE,
 				"Error during getting device (port %u) info: %s\n",
 				portid, strerror(-ret));
 
 		ret = config_port_max_pkt_len(&local_port_conf, &dev_info);
-		if (ret != 0)
+		if (ret)
 			rte_exit(EXIT_FAILURE,
 				"Invalid max packet length: %u (port %u)\n",
 				max_pkt_len, portid);
@@ -1437,7 +1438,7 @@ l3fwd_poll_resource_setup(void)
 			dev_info.flow_type_rss_offloads;
 
 		if (disable_rss == 1 || dev_info.max_rx_queues == 1 ||
-				local_port_conf.rx_adv_conf.rss_conf.rss_hf == 0)
+				!local_port_conf.rx_adv_conf.rss_conf.rss_hf)
 			local_port_conf.rxmode.mq_mode = RTE_ETH_MQ_RX_NONE;
 
 		if (local_port_conf.rx_adv_conf.rss_conf.rss_hf !=
@@ -1451,7 +1452,7 @@ l3fwd_poll_resource_setup(void)
 
 		/* Relax Rx offload requirement */
 		if ((local_port_conf.rxmode.offloads & dev_info.rx_offload_capa) !=
-			local_port_conf.rxmode.offloads) {
+				local_port_conf.rxmode.offloads) {
 			printf("Port %u requested Rx offloads 0x%"PRIx64
 				" does not match Rx offloads capabilities 0x%"PRIx64"\n",
 				portid, local_port_conf.rxmode.offloads,
@@ -1641,9 +1642,9 @@ l3fwd_event_service_setup(void)
 	uint32_t service_id, caps;
 	int ret, i;
 
-	rte_event_dev_info_get(evt_rsrc->event_d_id, &evdev_info);
+	rte_event_dev_info_get(evt_rsrc->common.event_d_id, &evdev_info);
 	if (!(evdev_info.event_dev_cap & RTE_EVENT_DEV_CAP_DISTRIBUTED_SCHED)) {
-		ret = rte_event_dev_service_id_get(evt_rsrc->event_d_id,
+		ret = rte_event_dev_service_id_get(evt_rsrc->common.event_d_id,
 				&service_id);
 		if (ret != -ESRCH && ret != 0)
 			rte_exit(EXIT_FAILURE,
@@ -1651,37 +1652,37 @@ l3fwd_event_service_setup(void)
 		l3fwd_service_enable(service_id);
 	}
 
-	for (i = 0; i < evt_rsrc->rx_adptr.nb_rx_adptr; i++) {
-		ret = rte_event_eth_rx_adapter_caps_get(evt_rsrc->event_d_id,
-				evt_rsrc->rx_adptr.rx_adptr[i], &caps);
+	for (i = 0; i < evt_rsrc->common.rx_adptr.nb_rx_adptr; i++) {
+		ret = rte_event_eth_rx_adapter_caps_get(evt_rsrc->common.event_d_id,
+				evt_rsrc->common.rx_adptr.rx_adptr[i], &caps);
 		if (ret < 0)
 			rte_exit(EXIT_FAILURE,
 				 "Failed to get Rx adapter[%d] caps\n",
-				 evt_rsrc->rx_adptr.rx_adptr[i]);
+				 evt_rsrc->common.rx_adptr.rx_adptr[i]);
 		ret = rte_event_eth_rx_adapter_service_id_get(
-				evt_rsrc->event_d_id,
+				evt_rsrc->common.event_d_id,
 				&service_id);
 		if (ret != -ESRCH && ret != 0)
 			rte_exit(EXIT_FAILURE,
 				 "Error in starting Rx adapter[%d] service\n",
-				 evt_rsrc->rx_adptr.rx_adptr[i]);
+				 evt_rsrc->common.rx_adptr.rx_adptr[i]);
 		l3fwd_service_enable(service_id);
 	}
 
-	for (i = 0; i < evt_rsrc->tx_adptr.nb_tx_adptr; i++) {
-		ret = rte_event_eth_tx_adapter_caps_get(evt_rsrc->event_d_id,
-				evt_rsrc->tx_adptr.tx_adptr[i], &caps);
+	for (i = 0; i < evt_rsrc->common.tx_adptr.nb_tx_adptr; i++) {
+		ret = rte_event_eth_tx_adapter_caps_get(evt_rsrc->common.event_d_id,
+				evt_rsrc->common.tx_adptr.tx_adptr[i], &caps);
 		if (ret < 0)
 			rte_exit(EXIT_FAILURE,
 				 "Failed to get Rx adapter[%d] caps\n",
-				 evt_rsrc->tx_adptr.tx_adptr[i]);
+				 evt_rsrc->common.tx_adptr.tx_adptr[i]);
 		ret = rte_event_eth_tx_adapter_service_id_get(
-				evt_rsrc->event_d_id,
+				evt_rsrc->common.event_d_id,
 				&service_id);
 		if (ret != -ESRCH && ret != 0)
 			rte_exit(EXIT_FAILURE,
 				 "Error in starting Rx adapter[%d] service\n",
-				 evt_rsrc->tx_adptr.tx_adptr[i]);
+				 evt_rsrc->common.tx_adptr.tx_adptr[i]);
 		l3fwd_service_enable(service_id);
 	}
 }
@@ -1743,15 +1744,14 @@ main(int argc, char **argv)
 	evt_rsrc->pkt_pool = pktmbuf_pool;
 	evt_rsrc->vec_pool = vector_pool;
 	evt_rsrc->port_mask = enabled_port_mask;
-	/* Configure eventdev parameters if user has requested */
 	if (evt_rsrc->enabled) {
 		l3fwd_event_resource_setup(&port_conf);
 		if (lookup_mode == L3FWD_LOOKUP_EM)
-			l3fwd_lkp.main_loop = evt_rsrc->ops.em_event_loop;
+			l3fwd_lkp.main_loop = evt_rsrc->em_event_loop;
 		else if (lookup_mode == L3FWD_LOOKUP_FIB)
-			l3fwd_lkp.main_loop = evt_rsrc->ops.fib_event_loop;
+			l3fwd_lkp.main_loop = evt_rsrc->fib_event_loop;
 		else
-			l3fwd_lkp.main_loop = evt_rsrc->ops.lpm_event_loop;
+			l3fwd_lkp.main_loop = evt_rsrc->lpm_event_loop;
 	} else
 #endif
 		l3fwd_poll_resource_setup();
@@ -1810,12 +1810,10 @@ main(int argc, char **argv)
 
 #ifdef RTE_LIB_EVENTDEV
 	if (evt_rsrc->enabled) {
-		for (i = 0; i < evt_rsrc->rx_adptr.nb_rx_adptr; i++)
-			rte_event_eth_rx_adapter_stop(
-					evt_rsrc->rx_adptr.rx_adptr[i]);
-		for (i = 0; i < evt_rsrc->tx_adptr.nb_tx_adptr; i++)
-			rte_event_eth_tx_adapter_stop(
-					evt_rsrc->tx_adptr.tx_adptr[i]);
+		for (i = 0; i < evt_rsrc->common.rx_adptr.nb_rx_adptr; i++)
+			rte_event_eth_rx_adapter_stop(evt_rsrc->common.rx_adptr.rx_adptr[i]);
+		for (i = 0; i < evt_rsrc->common.tx_adptr.nb_tx_adptr; i++)
+			rte_event_eth_tx_adapter_stop(evt_rsrc->common.tx_adptr.tx_adptr[i]);
 
 		RTE_ETH_FOREACH_DEV(portid) {
 			if ((enabled_port_mask & (1 << portid)) == 0)
@@ -1833,8 +1831,8 @@ main(int argc, char **argv)
 			rte_eth_dev_close(portid);
 		}
 
-		rte_event_dev_stop(evt_rsrc->event_d_id);
-		rte_event_dev_close(evt_rsrc->event_d_id);
+		rte_event_dev_stop(evt_rsrc->common.event_d_id);
+		rte_event_dev_close(evt_rsrc->common.event_d_id);
 
 	} else
 #endif
diff --git a/examples/l3fwd/meson.build b/examples/l3fwd/meson.build
index 74144c7979..456622a72f 100644
--- a/examples/l3fwd/meson.build
+++ b/examples/l3fwd/meson.build
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(c) 2017 Intel Corporation
+# Copyright 2026 NXP
 
 # meson file, for building this example as part of a main DPDK build.
 #
@@ -12,13 +13,13 @@ sources = files(
         'l3fwd_acl.c',
         'l3fwd_em.c',
         'l3fwd_event.c',
-        'l3fwd_event_internal_port.c',
-        'l3fwd_event_generic.c',
         'l3fwd_fib.c',
         'l3fwd_lpm.c',
         'main.c',
 )
 if dpdk_conf.has('RTE_LIB_EVENTDEV')
     deps += 'eventdev'
+    includes += include_directories('../common/event')
+    sources += files('../common/event/eventdev_common.c')
 endif
 cflags += no_wvla_cflag
-- 
2.43.0


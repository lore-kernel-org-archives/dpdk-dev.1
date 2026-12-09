Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30E9606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=DjNTq8tt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 05BB840B94;
	Wed,  9 Dec 2026 13:06:17 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id BE064406B4
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 9552760000AA;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qzhR5_XZpvYf; Wed,  9 Dec 2026 13:06:13 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 277FF60000A8;
 Wed,  9 Dec 2026 13:06:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 277FF60000A8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817973;
 bh=KozZW1VGmF0cdP29UgV5kxsiVcQgsJl0x3zHvD3t8Y0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=DjNTq8ttMD291rvDYBMtsuHFt43dKVBRv+ykSCheoFvhp7eDhjWXDYdiOnJ4X0BGt
 IjlOVbvkJElX4yFCUN4Tuh3cDtx96V8pujTSz/TzJobl3E9Iqr1dYOZ9T03MLVBlU9
 hbDGhnbCbbUywtA8nxSO0BEpX7ooxINOHA5ts1eWtYYowa0LJVekFtCQvgCoDAerDD
 M079A8rdzElwf6Z8IoswtpsSn1Ah8z7GJ/KndYlI/FuLy0B+u0izx1oZg2EYyEEzEE
 KGTFlU+T7ch8D5gdxoLUuXDreDcFWWx+dWudaACiSW0mzCo4qhWvwHver4UF4c/dno
 YBaARqyBgC7xg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 3E18718000B6;
 Wed,  9 Dec 2026 20:06:12 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 3/9] examples/common: add shared eventdev setup helpers
Date: Wed,  9 Dec 2026 17:36:02 +0530
Message-ID: <20261209120608.1859214-4-prashant.gupta_3@nxp.com>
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

Add shared Eventdev resource types and helpers for capability detection,
device, queue and port configuration, Rx/Tx adapter setup, service-core
mapping and worker cleanup.

Support software and internal-port adapter modes. Accept application
policies through caller-owned configuration, including worker count,
port mask, scheduling type and vector settings.

Keep application-specific worker selection outside the common code.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 examples/common/event/eventdev_common.c | 501 ++++++++++++++++++++++++
 examples/common/event/eventdev_common.h | 130 ++++++
 2 files changed, 631 insertions(+)
 create mode 100644 examples/common/event/eventdev_common.c
 create mode 100644 examples/common/event/eventdev_common.h

diff --git a/examples/common/event/eventdev_common.c b/examples/common/event/eventdev_common.c
new file mode 100644
index 0000000000..4cb63fbc5a
--- /dev/null
+++ b/examples/common/event/eventdev_common.c
@@ -0,0 +1,501 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 NXP
+ */
+
+#include "eventdev_common.h"
+
+#ifdef RTE_LIB_EVENTDEV
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_debug.h>
+#include <rte_ethdev.h>
+#include <rte_event_eth_rx_adapter.h>
+#include <rte_event_eth_tx_adapter.h>
+#include <rte_lcore.h>
+#include <rte_mbuf.h>
+#include <rte_mempool.h>
+#include <rte_service.h>
+
+int
+eventdev_common_capability_setup(struct eventdev_common *rsrc,
+	uint16_t *failed_port)
+{
+	uint32_t caps = 0;
+	uint16_t i;
+	int ret;
+
+	RTE_ETH_FOREACH_DEV(i) {
+		ret = rte_event_eth_tx_adapter_caps_get(0, i, &caps);
+		if (ret) {
+			*failed_port = i;
+			return ret;
+		}
+		rsrc->tx_mode_q |= !(caps & RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT);
+	}
+	return 0;
+}
+
+static uint32_t
+eventdev_common_device_setup(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config)
+{
+	/* Configures event device as per below configuration. 8< */
+	struct rte_event_dev_config event_d_conf = {
+		.nb_events_limit = 4096,
+		.nb_event_queue_flows = 1024,
+		.nb_event_port_dequeue_depth = 128,
+		.nb_event_port_enqueue_depth = 128
+	};
+	/* >8 End of configuration event device as per below configuration. */
+	struct rte_event_dev_info dev_info;
+	const uint8_t event_d_id = 0;
+	uint32_t event_queue_cfg = 0;
+	uint16_t ethdev_count = 0, num_workers = config->num_workers, port_id;
+	int ret;
+
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		ethdev_count++;
+	}
+
+	rte_event_dev_info_get(event_d_id, &dev_info);
+	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_IMPLICIT_RELEASE_DISABLE)
+		rsrc->disable_implicit_release = 0;
+	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_QUEUE_ALL_TYPES)
+		event_queue_cfg |= RTE_EVENT_QUEUE_CFG_ALL_TYPES;
+
+	event_d_conf.nb_event_queues = ethdev_count + (rsrc->tx_mode_q ? 1 : 0);
+	if (dev_info.max_event_queues < event_d_conf.nb_event_queues)
+		event_d_conf.nb_event_queues = dev_info.max_event_queues;
+	if (dev_info.max_num_events < event_d_conf.nb_events_limit)
+		event_d_conf.nb_events_limit = dev_info.max_num_events;
+	if (dev_info.max_event_queue_flows < event_d_conf.nb_event_queue_flows)
+		event_d_conf.nb_event_queue_flows = dev_info.max_event_queue_flows;
+	if (dev_info.max_event_port_dequeue_depth < event_d_conf.nb_event_port_dequeue_depth)
+		event_d_conf.nb_event_port_dequeue_depth = dev_info.max_event_port_dequeue_depth;
+	if (dev_info.max_event_port_enqueue_depth < event_d_conf.nb_event_port_enqueue_depth)
+		event_d_conf.nb_event_port_enqueue_depth = dev_info.max_event_port_enqueue_depth;
+	if (dev_info.max_event_ports < num_workers)
+		num_workers = dev_info.max_event_ports;
+
+	event_d_conf.nb_event_ports = num_workers;
+	rsrc->evp.nb_ports = num_workers;
+	rsrc->evq.nb_queues = event_d_conf.nb_event_queues;
+	rsrc->has_burst = !!(dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_BURST_MODE);
+	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE)
+		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE;
+	if (dev_info.event_dev_cap & RTE_EVENT_DEV_CAP_EVENT_PRESCHEDULE_ADAPTIVE)
+		event_d_conf.preschedule_type = RTE_EVENT_PRESCHEDULE_ADAPTIVE;
+
+	ret = rte_event_dev_configure(event_d_id, &event_d_conf);
+	if (ret < 0)
+		rte_panic("Error in configuring event device\n");
+	rsrc->event_d_id = event_d_id;
+	return event_queue_cfg;
+}
+
+static void
+ec_queue_ids_alloc(struct eventdev_common *rsrc)
+{
+	rsrc->evq.event_q_id = malloc(sizeof(uint8_t) * rsrc->evq.nb_queues);
+	if (!rsrc->evq.event_q_id)
+		rte_panic("Memory allocation failure\n");
+}
+
+static void
+eventdev_common_queue_setup(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config, uint32_t event_queue_cfg)
+{
+	uint8_t event_d_id = rsrc->event_d_id;
+	/* Event queue initialization. 8< */
+	struct rte_event_queue_conf event_q_conf = {
+		.nb_atomic_flows = 1024,
+		.nb_atomic_order_sequences = 1024,
+		.event_queue_cfg = event_queue_cfg,
+		.priority = RTE_EVENT_DEV_PRIORITY_NORMAL
+	};
+	struct rte_event_queue_conf def_q_conf;
+	uint8_t event_q_id = 0;
+	int32_t ret;
+
+	if (rsrc->tx_mode_q) {
+		event_q_conf.schedule_type = config->sched_type;
+		ec_queue_ids_alloc(rsrc);
+	}
+	ret = rte_event_queue_default_conf_get(event_d_id, 0, &def_q_conf);
+	if (ret < 0)
+		rte_panic("Error to get default config of event queue\n");
+	/* >8 End of event queue initialization. */
+	if (def_q_conf.nb_atomic_flows < event_q_conf.nb_atomic_flows)
+		event_q_conf.nb_atomic_flows = def_q_conf.nb_atomic_flows;
+	if (!rsrc->tx_mode_q) {
+		if (def_q_conf.nb_atomic_order_sequences < event_q_conf.nb_atomic_order_sequences) {
+			event_q_conf.nb_atomic_order_sequences =
+				def_q_conf.nb_atomic_order_sequences;
+		}
+		event_q_conf.event_queue_cfg = event_queue_cfg;
+		event_q_conf.schedule_type = config->sched_type;
+		ec_queue_ids_alloc(rsrc);
+	}
+
+	for (event_q_id = 0; event_q_id < (rsrc->tx_mode_q ?
+		rsrc->evq.nb_queues - 1 : rsrc->evq.nb_queues); event_q_id++) {
+		ret = rte_event_queue_setup(event_d_id, event_q_id, &event_q_conf);
+		if (ret < 0)
+			rte_panic("Error in configuring event queue\n");
+		rsrc->evq.event_q_id[event_q_id] = event_q_id;
+	}
+	if (rsrc->tx_mode_q) {
+		event_q_conf.event_queue_cfg |= RTE_EVENT_QUEUE_CFG_SINGLE_LINK;
+		event_q_conf.priority = RTE_EVENT_DEV_PRIORITY_HIGHEST;
+		ret = rte_event_queue_setup(event_d_id, event_q_id, &event_q_conf);
+		if (ret < 0)
+			rte_panic("Error in configuring event queue for Tx adapter\n");
+		rsrc->evq.event_q_id[event_q_id] = event_q_id;
+	}
+}
+
+static void
+eventdev_common_port_setup(struct eventdev_common *rsrc)
+{
+	uint8_t event_d_id = rsrc->event_d_id;
+	/* Event port initialization. 8< */
+	struct rte_event_port_conf event_p_conf = {
+		.dequeue_depth = 32,
+		.enqueue_depth = 32,
+		.new_event_threshold = 4096
+	};
+	struct rte_event_port_conf def_p_conf;
+	uint8_t event_p_id;
+	int32_t ret;
+
+	rsrc->evp.event_p_id = malloc(sizeof(uint8_t) * rsrc->evp.nb_ports);
+	if (!rsrc->evp.event_p_id) {
+		if (rsrc->tx_mode_q)
+			rte_panic("No space is available\n");
+		else
+			rte_panic("Failed to allocate memory for Event Ports\n");
+	}
+	if (rsrc->tx_mode_q)
+		memset(&def_p_conf, 0, sizeof(struct rte_event_port_conf));
+	ret = rte_event_port_default_conf_get(event_d_id, 0, &def_p_conf);
+	if (ret < 0)
+		rte_panic("Error to get default configuration of event port\n");
+	if (def_p_conf.new_event_threshold < event_p_conf.new_event_threshold)
+		event_p_conf.new_event_threshold = def_p_conf.new_event_threshold;
+	if (def_p_conf.dequeue_depth < event_p_conf.dequeue_depth)
+		event_p_conf.dequeue_depth = def_p_conf.dequeue_depth;
+	if (def_p_conf.enqueue_depth < event_p_conf.enqueue_depth)
+		event_p_conf.enqueue_depth = def_p_conf.enqueue_depth;
+	event_p_conf.event_port_cfg = 0;
+	if (rsrc->disable_implicit_release)
+		event_p_conf.event_port_cfg |= RTE_EVENT_PORT_CFG_DISABLE_IMPL_REL;
+	rsrc->deq_depth = event_p_conf.dequeue_depth;
+
+	for (event_p_id = 0; event_p_id < rsrc->evp.nb_ports; event_p_id++) {
+		ret = rte_event_port_setup(event_d_id, event_p_id, &event_p_conf);
+		if (ret < 0)
+			rte_panic("Error in configuring event port %d\n", event_p_id);
+		if (rsrc->tx_mode_q) {
+			ret = rte_event_port_link(event_d_id, event_p_id,
+				rsrc->evq.event_q_id, NULL, rsrc->evq.nb_queues - 1);
+			if (ret != (rsrc->evq.nb_queues - 1))
+				rte_panic("Error in linking event port %d to queues\n", event_p_id);
+		} else {
+			ret = rte_event_port_link(event_d_id, event_p_id, NULL, NULL, 0);
+			if (ret < 0)
+				rte_panic("Error in linking event port %d to queue\n", event_p_id);
+		}
+		rsrc->evp.event_p_id[event_p_id] = event_p_id;
+		if (!rsrc->tx_mode_q)
+			rte_spinlock_init(&rsrc->evp.lock);
+	}
+	if (rsrc->tx_mode_q)
+		rte_spinlock_init(&rsrc->evp.lock);
+	/* >8 End of event port initialization. */
+	rsrc->def_p_conf = event_p_conf;
+}
+
+static void
+ec_vector_queue_conf(struct rte_event_eth_rx_adapter_queue_conf *conf,
+	uint8_t event_d_id, uint16_t port_id,
+	const struct eventdev_common_vector *vector)
+{
+	uint32_t cap;
+
+	if (!vector || !vector->enabled)
+		return;
+	if (rte_event_eth_rx_adapter_caps_get(event_d_id, port_id, &cap))
+		rte_panic("Failed to get event rx adapter capability");
+	if (cap & RTE_EVENT_ETH_RX_ADAPTER_CAP_EVENT_VECTOR) {
+		conf->vector_sz = vector->size;
+		conf->vector_timeout_ns = vector->timeout_ns;
+		conf->vector_mp = vector->per_port_pool ?
+			vector->pools[port_id] : vector->pools[0];
+		conf->rx_queue_flags |= RTE_EVENT_ETH_RX_ADAPTER_QUEUE_EVENT_VECTOR;
+	} else {
+		rte_panic("Rx adapter doesn't support event vector");
+	}
+}
+
+static void
+ec_adapter_setup_generic(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config)
+{
+	const struct eventdev_common_vector *vector = &config->vector;
+	struct rte_event_eth_rx_adapter_queue_conf eth_q_conf;
+	uint8_t event_d_id = rsrc->event_d_id;
+	uint8_t rx_adptr_id = 0;
+	uint8_t tx_adptr_id = 0;
+	uint8_t tx_port_id = 0;
+	uint16_t port_id;
+	uint32_t service_id;
+	int32_t ret, i = 0;
+
+	memset(&eth_q_conf, 0, sizeof(eth_q_conf));
+	eth_q_conf.ev.priority = RTE_EVENT_DEV_PRIORITY_NORMAL;
+	rsrc->rx_adptr.nb_rx_adptr = 1;
+	rsrc->rx_adptr.rx_adptr = malloc(sizeof(uint8_t) * rsrc->rx_adptr.nb_rx_adptr);
+	if (!rsrc->rx_adptr.rx_adptr) {
+		free(rsrc->evp.event_p_id);
+		free(rsrc->evq.event_q_id);
+		rte_panic("%s", config->adapter_alloc_error);
+	}
+	ret = rte_event_eth_rx_adapter_create(rx_adptr_id, event_d_id, &rsrc->def_p_conf);
+	if (ret)
+		rte_panic("Failed to create rx adapter\n");
+	eth_q_conf.ev.sched_type = config->sched_type;
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		eth_q_conf.ev.queue_id = rsrc->evq.event_q_id[i];
+		ec_vector_queue_conf(&eth_q_conf, event_d_id, port_id, vector);
+		ret = rte_event_eth_rx_adapter_queue_add(rx_adptr_id, port_id, -1, &eth_q_conf);
+		if (ret)
+			rte_panic("Failed to add queues to Rx adapter\n");
+		if (i < rsrc->evq.nb_queues)
+			i++;
+	}
+	ret = rte_event_eth_rx_adapter_service_id_get(rx_adptr_id, &service_id);
+	if (ret != -ESRCH && ret)
+		rte_panic("Error getting the service ID for rx adptr\n");
+	rte_service_runstate_set(service_id, 1);
+	rte_service_set_runstate_mapped_check(service_id, 0);
+	rsrc->rx_adptr.service_id = service_id;
+	ret = rte_event_eth_rx_adapter_start(rx_adptr_id);
+	if (ret)
+		rte_panic("Rx adapter[%d] start Failed\n", rx_adptr_id);
+	rsrc->rx_adptr.rx_adptr[0] = rx_adptr_id;
+
+	rsrc->tx_adptr.nb_tx_adptr = 1;
+	rsrc->tx_adptr.tx_adptr = malloc(sizeof(uint8_t) * rsrc->tx_adptr.nb_tx_adptr);
+	if (!rsrc->tx_adptr.tx_adptr) {
+		free(rsrc->rx_adptr.rx_adptr);
+		free(rsrc->evp.event_p_id);
+		free(rsrc->evq.event_q_id);
+		rte_panic("%s", config->adapter_alloc_error);
+	}
+	ret = rte_event_eth_tx_adapter_create(tx_adptr_id, event_d_id, &rsrc->def_p_conf);
+	if (ret)
+		rte_panic("Failed to create tx adapter\n");
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		ret = rte_event_eth_tx_adapter_queue_add(tx_adptr_id, port_id, -1);
+		if (ret)
+			rte_panic("Failed to add queues to Tx adapter\n");
+	}
+	ret = rte_event_eth_tx_adapter_service_id_get(tx_adptr_id, &service_id);
+	if (ret != -ESRCH && ret)
+		rte_panic("Failed to get Tx adapter service ID\n");
+	rte_service_runstate_set(service_id, 1);
+	rte_service_set_runstate_mapped_check(service_id, 0);
+	rsrc->tx_adptr.service_id = service_id;
+	/* Extra port created. 8< */
+	ret = rte_event_eth_tx_adapter_event_port_get(tx_adptr_id, &tx_port_id);
+	if (ret)
+		rte_panic("Failed to get Tx adapter port id: %d\n", ret);
+	ret = rte_event_port_link(event_d_id, tx_port_id,
+		&rsrc->evq.event_q_id[rsrc->evq.nb_queues - 1], NULL, 1);
+	if (ret != 1)
+		rte_panic("Unable to link Tx adapter port to Tx queue:err=%d\n", ret);
+	/* >8 End of extra port created. */
+	ret = rte_event_eth_tx_adapter_start(tx_adptr_id);
+	if (ret)
+		rte_panic("Tx adapter[%d] start Failed\n", tx_adptr_id);
+	rsrc->tx_adptr.tx_adptr[0] = tx_adptr_id;
+}
+
+static void
+ec_adapter_setup_internal(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config)
+{
+	const struct eventdev_common_vector *vector = &config->vector;
+	struct rte_event_eth_rx_adapter_queue_conf eth_q_conf;
+	uint8_t event_d_id = rsrc->event_d_id;
+	uint16_t adapter_id = 0;
+	uint16_t nb_adapter = 0;
+	uint16_t port_id;
+	uint8_t q_id = 0;
+	int ret;
+
+	memset(&eth_q_conf, 0, sizeof(eth_q_conf));
+	eth_q_conf.ev.priority = RTE_EVENT_DEV_PRIORITY_NORMAL;
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		nb_adapter++;
+	}
+	rsrc->rx_adptr.nb_rx_adptr = nb_adapter;
+	rsrc->rx_adptr.rx_adptr = malloc(sizeof(uint8_t) * rsrc->rx_adptr.nb_rx_adptr);
+	if (!rsrc->rx_adptr.rx_adptr) {
+		free(rsrc->evp.event_p_id);
+		free(rsrc->evq.event_q_id);
+		rte_panic("%s", config->adapter_alloc_error);
+	}
+	/* Assigned ethernet port. 8< */
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		ec_vector_queue_conf(&eth_q_conf, event_d_id, port_id, vector);
+		ret = rte_event_eth_rx_adapter_create(adapter_id, event_d_id, &rsrc->def_p_conf);
+		if (ret)
+			rte_panic("Failed to create rx adapter[%d]\n", adapter_id);
+		eth_q_conf.ev.sched_type = config->sched_type;
+		eth_q_conf.ev.queue_id = rsrc->evq.event_q_id[q_id];
+		ret = rte_event_eth_rx_adapter_queue_add(adapter_id, port_id, -1, &eth_q_conf);
+		if (ret)
+			rte_panic("Failed to add queues to Rx adapter\n");
+		ret = rte_event_eth_rx_adapter_start(adapter_id);
+		if (ret)
+			rte_panic("Rx adapter[%d] start Failed\n", adapter_id);
+		rsrc->rx_adptr.rx_adptr[adapter_id] = adapter_id;
+		adapter_id++;
+		if (q_id < rsrc->evq.nb_queues)
+			q_id++;
+	}
+	rsrc->tx_adptr.nb_tx_adptr = nb_adapter;
+	rsrc->tx_adptr.tx_adptr = malloc(sizeof(uint8_t) * rsrc->tx_adptr.nb_tx_adptr);
+	if (!rsrc->tx_adptr.tx_adptr) {
+		free(rsrc->rx_adptr.rx_adptr);
+		free(rsrc->evp.event_p_id);
+		free(rsrc->evq.event_q_id);
+		rte_panic("%s", config->adapter_alloc_error);
+	}
+	adapter_id = 0;
+	RTE_ETH_FOREACH_DEV(port_id) {
+		if (!(config->port_mask & (1 << port_id)))
+			continue;
+		ret = rte_event_eth_tx_adapter_create(adapter_id, event_d_id, &rsrc->def_p_conf);
+		if (ret)
+			rte_panic("Failed to create tx adapter[%d]\n", adapter_id);
+		ret = rte_event_eth_tx_adapter_queue_add(adapter_id, port_id, -1);
+		if (ret)
+			rte_panic("Failed to add queues to Tx adapter\n");
+		ret = rte_event_eth_tx_adapter_start(adapter_id);
+		if (ret)
+			rte_panic("Tx adapter[%d] start Failed\n", adapter_id);
+		rsrc->tx_adptr.tx_adptr[adapter_id] = adapter_id;
+		adapter_id++;
+	}
+	/* >8 End of assigned ethernet port. */
+}
+
+static void
+eventdev_common_adapter_setup(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config)
+{
+	if (rsrc->tx_mode_q)
+		ec_adapter_setup_generic(rsrc, config);
+	else
+		ec_adapter_setup_internal(rsrc, config);
+}
+
+int
+eventdev_common_resource_setup(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config)
+{
+	uint32_t event_queue_cfg;
+
+	event_queue_cfg = eventdev_common_device_setup(rsrc, config);
+	eventdev_common_queue_setup(rsrc, config, event_queue_cfg);
+	eventdev_common_port_setup(rsrc);
+	eventdev_common_adapter_setup(rsrc, config);
+	return rte_event_dev_start(rsrc->event_d_id);
+}
+
+int
+eventdev_common_service_enable(uint32_t service_id)
+{
+	uint8_t min_service_count = UINT8_MAX;
+	uint32_t slcore_array[RTE_MAX_LCORE];
+	unsigned int slcore = 0;
+	uint8_t service_count;
+	int32_t slcore_count;
+
+	if (!rte_service_lcore_count())
+		return -ENOENT;
+	slcore_count = rte_service_lcore_list(slcore_array, RTE_MAX_LCORE);
+	if (slcore_count < 0)
+		return -ENOENT;
+	while (slcore_count--) {
+		if (rte_service_map_lcore_set(service_id, slcore_array[slcore_count], 0))
+			return -ENOENT;
+		service_count = rte_service_lcore_count_services(slcore_array[slcore_count]);
+		if (service_count < min_service_count) {
+			slcore = slcore_array[slcore_count];
+			min_service_count = service_count;
+		}
+	}
+	if (rte_service_map_lcore_set(service_id, slcore, 1))
+		return -ENOENT;
+	rte_service_lcore_start(slcore);
+	return 0;
+}
+
+static void
+ec_vector_array_free(struct rte_event events[], uint16_t num)
+{
+	uint16_t i;
+
+	for (i = 0; i < num; i++) {
+		rte_pktmbuf_free_bulk(&events[i].vec->mbufs[events[i].vec->elem_offset],
+			events[i].vec->nb_elem);
+		rte_mempool_put(rte_mempool_from_obj(events[i].vec), events[i].vec);
+	}
+}
+
+void
+eventdev_common_port_flush(uint8_t event_d_id __rte_unused, struct rte_event event,
+	void *arg __rte_unused)
+{
+	if (event.event_type & RTE_EVENT_TYPE_VECTOR)
+		ec_vector_array_free(&event, 1);
+	else
+		rte_pktmbuf_free(event.mbuf);
+}
+
+void
+eventdev_common_worker_cleanup(uint8_t event_d_id, uint8_t event_p_id,
+	struct rte_event events[], uint16_t nb_enq, uint16_t nb_deq,
+	uint8_t is_vector)
+{
+	int i;
+
+	if (nb_deq) {
+		if (is_vector)
+			ec_vector_array_free(events + nb_enq, nb_deq - nb_enq);
+		else
+			for (i = nb_enq; i < nb_deq; i++)
+				rte_pktmbuf_free(events[i].mbuf);
+		for (i = 0; i < nb_deq; i++)
+			events[i].op = RTE_EVENT_OP_RELEASE;
+		rte_event_enqueue_burst(event_d_id, event_p_id, events, nb_deq);
+	}
+	rte_event_port_quiesce(event_d_id, event_p_id, eventdev_common_port_flush, NULL);
+}
+
+#endif /* RTE_LIB_EVENTDEV */
diff --git a/examples/common/event/eventdev_common.h b/examples/common/event/eventdev_common.h
new file mode 100644
index 0000000000..569efa4ca6
--- /dev/null
+++ b/examples/common/event/eventdev_common.h
@@ -0,0 +1,130 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 NXP
+ */
+
+#ifndef _EXAMPLES_EVENTDEV_COMMON_H_
+#define _EXAMPLES_EVENTDEV_COMMON_H_
+
+#include <stdint.h>
+#include <errno.h>
+
+#include <rte_common.h>
+
+#ifdef RTE_LIB_EVENTDEV
+#include <rte_eventdev.h>
+#include <rte_spinlock.h>
+
+struct rte_mempool;
+
+struct event_queues {
+	uint8_t *event_q_id;
+	uint8_t nb_queues;
+};
+
+struct event_ports {
+	uint8_t *event_p_id;
+	uint8_t nb_ports;
+	uint8_t free_index;
+	rte_spinlock_t lock;
+};
+
+struct event_rx_adptr {
+	uint32_t service_id;
+	uint8_t nb_rx_adptr;
+	uint8_t *rx_adptr;
+};
+
+struct event_tx_adptr {
+	uint32_t service_id;
+	uint8_t nb_tx_adptr;
+	uint8_t *tx_adptr;
+};
+
+/** Resource state embedded in each forwarding example, without copying live locks. */
+struct eventdev_common {
+	struct rte_event_port_conf def_p_conf;
+	struct event_queues evq;
+	struct event_ports evp;
+	struct event_rx_adptr rx_adptr;
+	struct event_tx_adptr tx_adptr;
+	uint8_t event_d_id;
+	uint8_t tx_mode_q;
+	uint8_t deq_depth; /**< Actual configured worker-port dequeue depth. */
+	uint8_t has_burst;
+	uint8_t disable_implicit_release;
+};
+
+/** Borrowed vector settings and pools, needed only during adapter setup. */
+struct eventdev_common_vector {
+	struct rte_mempool **pools;
+	uint64_t timeout_ns;
+	uint16_t size;
+	uint8_t enabled;
+	uint8_t per_port_pool;
+};
+
+/**
+ * Caller-owned setup policy, retaining the original application differences.
+ *
+ * num_workers keeps the application's main/service-core deductions.
+ * L3 generic mode leaves vector.enabled clear, as in its original
+ * setup. Defaults, count clamping, errors and lifecycle ordering are unchanged.
+ */
+struct eventdev_common_config {
+	struct eventdev_common_vector vector;
+	const char *adapter_alloc_error;
+	uint32_t port_mask;
+	uint16_t num_workers;
+	uint8_t sched_type;
+};
+
+/**
+ * Accumulate the original global Tx mode across all available Ethernet ports.
+ *
+ * Uses Eventdev 0, including ports outside the mask. failed_port identifies
+ * the failing query so the caller retains its original panic or exit handling.
+ * No mixed-mode or sparse-port checks are added.
+ */
+int eventdev_common_capability_setup(struct eventdev_common *rsrc,
+	uint16_t *failed_port);
+
+static inline int
+eventdev_common_get_free_event_port(struct event_ports *evp)
+{
+	int port_id;
+
+	rte_spinlock_lock(&evp->lock);
+	if (evp->free_index >= evp->nb_ports)
+		return -ENOSPC;
+
+	port_id = evp->event_p_id[evp->free_index];
+	evp->free_index++;
+	rte_spinlock_unlock(&evp->lock);
+
+	return port_id;
+}
+
+/**
+ * Run the original device/queue/port/adapter setup sequence, then start.
+ *
+ * Capability setup and caller-specific Ethernet setup must precede this call.
+ * Returns the Eventdev start result; callers retain their original fatal
+ * handling. No extra validation, retries or lifecycle changes are added.
+ */
+int eventdev_common_resource_setup(struct eventdev_common *rsrc,
+	const struct eventdev_common_config *config);
+
+/** Original least-loaded service-core mapping helper. */
+int eventdev_common_service_enable(uint32_t service_id);
+
+/** Original packet/vector port-flush callback; pools remain caller-owned. */
+void eventdev_common_port_flush(uint8_t event_d_id, struct rte_event event,
+	void *arg);
+
+/** Original cleanup order and ignored enqueue result, without added retries. */
+void eventdev_common_worker_cleanup(uint8_t event_d_id, uint8_t event_p_id,
+	struct rte_event events[], uint16_t nb_enq, uint16_t nb_deq,
+	uint8_t is_vector);
+
+#endif /* RTE_LIB_EVENTDEV */
+#endif /* _EXAMPLES_EVENTDEV_COMMON_H_ */
-- 
2.43.0


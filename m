Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27281606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Jjdmr5GQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AC4CF427B5;
	Wed,  9 Dec 2026 13:06:21 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 9FC2C40A7F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:17 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 76B1E60000A7;
 Wed,  9 Dec 2026 13:06:17 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LPmwEBB5ktsl; Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 1156F60000BA;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 1156F60000BA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817974;
 bh=PBSgB8DWBRUao+ou8FS99o6vsR2O0ze8deiijNi4F5U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Jjdmr5GQnFCrIgrlZI+R41ryuQE8V1zXV9piyiIeZFvvFOlbiULKVtm+ElmE5KbNo
 jbwqsnDGtNzmEiT3hkJKOJK2k8WMg/DCsgb23p5AAEst7Bn+8RTjk+VwfwVtctifPs
 HV05tKlt8e6u8H/+pcp1k0WaZ/GpaV0YxAH4sm2ELspyIA1SPj2/KXH6V8J3RmN0iM
 +jGiGz+L0Id2lEXuhBwmmac64/PfPO7jCt45qHlT3KgOqaqcmOAbVhPbsfaZC5WDH4
 3jklFA7P2eJQWJ4JkPwXgiW81FGJNxWJ0IeAffJxgSK1cUXeMsHlidbHWHwwSvvM8w
 9HHO/nTs7RWwQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 80FEB180022C;
 Wed,  9 Dec 2026 20:06:13 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 6/9] examples/l3fwd: unify Ethernet setup and event dispatch
Date: Wed,  9 Dec 2026 17:36:05 +0530
Message-ID: <20261209120608.1859214-7-prashant.gupta_3@nxp.com>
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

Share Ethernet port initialization and Rx/Tx queue setup between poll
and event modes, retaining their queue, pool and NUMA policies.
Prepare Eventdev capabilities in main before Ethernet initialization.

Centralize Eventdev worker selection by lookup, vector and Tx modes
and burst capability. Pass event resources through the lcore callback
argument instead of retrieving them in each worker wrapper.

Remove duplicated pool and port policy fields and per-lookup worker
callbacks from the event resource structure.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 examples/l3fwd/l3fwd.h       |  13 ++
 examples/l3fwd/l3fwd_em.c    |  39 ++----
 examples/l3fwd/l3fwd_event.c | 238 ++++++++---------------------------
 examples/l3fwd/l3fwd_event.h |  33 +----
 examples/l3fwd/l3fwd_fib.c   |  36 ++----
 examples/l3fwd/l3fwd_lpm.c   |  36 ++----
 examples/l3fwd/main.c        | 192 ++++++++++++++++++----------
 7 files changed, 218 insertions(+), 369 deletions(-)

diff --git a/examples/l3fwd/l3fwd.h b/examples/l3fwd/l3fwd.h
index 300b400a72..ee05f92b95 100644
--- a/examples/l3fwd/l3fwd.h
+++ b/examples/l3fwd/l3fwd.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2010-2021 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #ifndef __L3_FWD_H__
@@ -85,6 +86,18 @@ struct __rte_cache_aligned lcore_conf {
 	void *ipv6_lookup_struct;
 };
 
+/* Select Longest-Prefix, Exact match, Forwarding Information Base or Access Control. */
+enum L3FWD_LOOKUP_MODE {
+	L3FWD_LOOKUP_DEFAULT,
+	L3FWD_LOOKUP_LPM,
+	L3FWD_LOOKUP_EM,
+	L3FWD_LOOKUP_FIB,
+	L3FWD_LOOKUP_ACL,
+	L3FWD_LOOKUP_MAX
+};
+
+typedef int (*main_loop_cb)(void *arg);
+
 extern volatile bool force_quit;
 
 /* RX and TX queue depths */
diff --git a/examples/l3fwd/l3fwd_em.c b/examples/l3fwd/l3fwd_em.c
index 6ec05dfee0..dcf54e39ed 100644
--- a/examples/l3fwd/l3fwd_em.c
+++ b/examples/l3fwd/l3fwd_em.c
@@ -814,49 +814,36 @@ em_event_loop(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-em_event_main_loop_tx_d(__rte_unused void *dummy)
+em_event_main_loop_tx_d(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	em_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT | L3FWD_EVENT_SINGLE);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_d_burst(__rte_unused void *dummy)
+em_event_main_loop_tx_d_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	em_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT | L3FWD_EVENT_BURST);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_q(__rte_unused void *dummy)
+em_event_main_loop_tx_q(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	em_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ | L3FWD_EVENT_SINGLE);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_q_burst(__rte_unused void *dummy)
+em_event_main_loop_tx_q_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	em_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ | L3FWD_EVENT_BURST);
 	return 0;
 }
 
 /* Same eventdev loop for single and burst of vector */
 static __rte_always_inline void
-em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
-		     const uint8_t flags)
+em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc, const uint8_t flags)
 {
 	struct eventdev_common *com = &evt_rsrc->common;
 	const int event_p_id = eventdev_common_get_free_event_port(&com->evp);
@@ -929,37 +916,29 @@ em_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-em_event_main_loop_tx_d_vector(__rte_unused void *dummy)
+em_event_main_loop_tx_d_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	em_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_d_burst_vector(__rte_unused void *dummy)
+em_event_main_loop_tx_d_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	em_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_q_vector(__rte_unused void *dummy)
+em_event_main_loop_tx_q_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	em_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
 
 int __rte_noinline
-em_event_main_loop_tx_q_burst_vector(__rte_unused void *dummy)
+em_event_main_loop_tx_q_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	em_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
diff --git a/examples/l3fwd/l3fwd_event.c b/examples/l3fwd/l3fwd_event.c
index 1289877d4e..3abc4ecb74 100644
--- a/examples/l3fwd/l3fwd_event.c
+++ b/examples/l3fwd/l3fwd_event.c
@@ -12,15 +12,6 @@
 #include "l3fwd.h"
 #include "l3fwd_event.h"
 
-static void
-print_ethaddr(const char *name, const struct rte_ether_addr *eth_addr)
-{
-	char buf[RTE_ETHER_ADDR_FMT_SIZE];
-
-	rte_ether_format_addr(buf, RTE_ETHER_ADDR_FMT_SIZE, eth_addr);
-	printf("%s%s", name, buf);
-}
-
 struct l3fwd_event_resources *
 l3fwd_get_eventdev_rsrc(void)
 {
@@ -41,191 +32,59 @@ l3fwd_get_eventdev_rsrc(void)
 	return NULL;
 }
 
-static void
-l3fwd_eth_dev_port_setup(struct rte_eth_conf *port_conf)
-{
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-	uint16_t nb_ports = rte_eth_dev_count_avail();
-	unsigned int nb_lcores = rte_lcore_count();
-	struct rte_eth_conf local_port_conf;
-	struct rte_eth_dev_info dev_info;
-	struct rte_eth_txconf txconf;
-	struct rte_eth_rxconf rxconf;
-	unsigned int nb_mbuf;
-	uint16_t port_id;
-	uint8_t eth_qid;
-	int32_t ret;
-
-	/* initialize all ports */
-	RTE_ETH_FOREACH_DEV(port_id) {
-		local_port_conf = *port_conf;
-		/* skip ports that are not enabled */
-		if (!(evt_rsrc->port_mask & (1 << port_id))) {
-			printf("\nSkipping disabled port %d\n", port_id);
-			continue;
-		}
-
-		/* init port */
-		printf("Initializing port %d ... ", port_id);
-		fflush(stdout);
-		printf("Creating queues: nb_rxq=%d nb_txq=1...\n",
-		       evt_rsrc->eth_rx_queues);
-
-		ret = rte_eth_dev_info_get(port_id, &dev_info);
-		if (ret)
-			rte_panic("Error during getting device (port %u) info:"
-				  "%s\n", port_id, strerror(-ret));
-
-		ret = config_port_max_pkt_len(&local_port_conf, &dev_info);
-		if (ret)
-			rte_exit(EXIT_FAILURE,
-				"Invalid max packet length: %u (port %u)\n",
-				max_pkt_len, port_id);
-
-		if (dev_info.tx_offload_capa & RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE)
-			local_port_conf.txmode.offloads |=
-						RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE;
-
-		local_port_conf.rx_adv_conf.rss_conf.rss_hf &=
-						dev_info.flow_type_rss_offloads;
-		if (local_port_conf.rx_adv_conf.rss_conf.rss_hf !=
-				port_conf->rx_adv_conf.rss_conf.rss_hf) {
-			printf("Port %u modified RSS hash function "
-			       "based on hardware support,"
-			       "requested:%#"PRIx64" configured:%#"PRIx64"\n",
-			       port_id,
-			       port_conf->rx_adv_conf.rss_conf.rss_hf,
-			       local_port_conf.rx_adv_conf.rss_conf.rss_hf);
-		}
-
-		ret = rte_eth_dev_configure(port_id, evt_rsrc->eth_rx_queues,
-					    1, &local_port_conf);
-		if (ret < 0)
-			rte_exit(EXIT_FAILURE,
-				 "Cannot configure device: err=%d, port=%d\n",
-				 ret, port_id);
-
-		ret = rte_eth_dev_adjust_nb_rx_tx_desc(port_id, &nb_rxd,
-						       &nb_txd);
-		if (ret < 0)
-			rte_exit(EXIT_FAILURE,
-				 "Cannot adjust number of descriptors: err=%d, "
-				 "port=%d\n", ret, port_id);
-
-		rte_eth_macaddr_get(port_id, &ports_eth_addr[port_id]);
-		print_ethaddr(" Address:", &ports_eth_addr[port_id]);
-		printf(", ");
-		print_ethaddr("Destination:",
-			(const struct rte_ether_addr *)&dest_eth_addr[port_id]);
-		printf(", ");
-
-		/* prepare source MAC for each port. */
-		rte_ether_addr_copy(&ports_eth_addr[port_id],
-			(struct rte_ether_addr *)(val_eth + port_id) + 1);
-
-		/* init memory */
-		if (!evt_rsrc->per_port_pool) {
-			/* port_id = 0; this is *not* signifying the first port,
-			 * rather, it signifies that port_id is ignored.
-			 */
-			nb_mbuf = RTE_MAX(nb_ports * nb_rxd +
-					  nb_ports * nb_txd +
-					  nb_ports * nb_lcores *
-							MAX_PKT_BURST +
-					  nb_lcores * MEMPOOL_CACHE_SIZE,
-					  8192u);
-			ret = init_mem(0, nb_mbuf);
-		} else {
-			nb_mbuf = RTE_MAX(nb_rxd + nb_rxd +
-					  nb_lcores * MAX_PKT_BURST +
-					  nb_lcores * MEMPOOL_CACHE_SIZE,
-					  8192u);
-			ret = init_mem(port_id, nb_mbuf);
-		}
-		/* init Rx queues per port */
-		rxconf = dev_info.default_rxconf;
-		rxconf.offloads = local_port_conf.rxmode.offloads;
-
-		for (eth_qid = 0; eth_qid < evt_rsrc->eth_rx_queues;
-		     eth_qid++) {
-			if (!evt_rsrc->per_port_pool)
-				ret = rte_eth_rx_queue_setup(port_id, eth_qid,
-					nb_rxd, 0, &rxconf,
-					evt_rsrc->pkt_pool[0][0]);
-			else
-				ret = rte_eth_rx_queue_setup(port_id, eth_qid,
-					nb_rxd, 0, &rxconf,
-					evt_rsrc->pkt_pool[port_id][0]);
-			if (ret < 0)
-				rte_exit(EXIT_FAILURE,
-					 "rte_eth_rx_queue_setup: err=%d, "
-					 "port=%d, eth_qid: %d\n",
-					 ret, port_id, eth_qid);
-		}
-
-		/* init one Tx queue per port */
-		txconf = dev_info.default_txconf;
-		txconf.offloads = local_port_conf.txmode.offloads;
-		ret = rte_eth_tx_queue_setup(port_id, 0, nb_txd, 0, &txconf);
-		if (ret < 0)
-			rte_exit(EXIT_FAILURE,
-				 "rte_eth_tx_queue_setup: err=%d, "
-				 "port=%d\n", ret, port_id);
-	}
-}
+static const main_loop_cb event_loop[L3FWD_LOOKUP_MAX][2][2][2] = {
+	[L3FWD_LOOKUP_LPM][0][0][0] = lpm_event_main_loop_tx_d,
+	[L3FWD_LOOKUP_LPM][0][0][1] = lpm_event_main_loop_tx_d_burst,
+	[L3FWD_LOOKUP_LPM][0][1][0] = lpm_event_main_loop_tx_q,
+	[L3FWD_LOOKUP_LPM][0][1][1] = lpm_event_main_loop_tx_q_burst,
+	[L3FWD_LOOKUP_LPM][1][0][0] = lpm_event_main_loop_tx_d_vector,
+	[L3FWD_LOOKUP_LPM][1][0][1] = lpm_event_main_loop_tx_d_burst_vector,
+	[L3FWD_LOOKUP_LPM][1][1][0] = lpm_event_main_loop_tx_q_vector,
+	[L3FWD_LOOKUP_LPM][1][1][1] = lpm_event_main_loop_tx_q_burst_vector,
+
+	[L3FWD_LOOKUP_EM][0][0][0] = em_event_main_loop_tx_d,
+	[L3FWD_LOOKUP_EM][0][0][1] = em_event_main_loop_tx_d_burst,
+	[L3FWD_LOOKUP_EM][0][1][0] = em_event_main_loop_tx_q,
+	[L3FWD_LOOKUP_EM][0][1][1] = em_event_main_loop_tx_q_burst,
+	[L3FWD_LOOKUP_EM][1][0][0] = em_event_main_loop_tx_d_vector,
+	[L3FWD_LOOKUP_EM][1][0][1] = em_event_main_loop_tx_d_burst_vector,
+	[L3FWD_LOOKUP_EM][1][1][0] = em_event_main_loop_tx_q_vector,
+	[L3FWD_LOOKUP_EM][1][1][1] = em_event_main_loop_tx_q_burst_vector,
+
+	[L3FWD_LOOKUP_FIB][0][0][0] = fib_event_main_loop_tx_d,
+	[L3FWD_LOOKUP_FIB][0][0][1] = fib_event_main_loop_tx_d_burst,
+	[L3FWD_LOOKUP_FIB][0][1][0] = fib_event_main_loop_tx_q,
+	[L3FWD_LOOKUP_FIB][0][1][1] = fib_event_main_loop_tx_q_burst,
+	[L3FWD_LOOKUP_FIB][1][0][0] = fib_event_main_loop_tx_d_vector,
+	[L3FWD_LOOKUP_FIB][1][0][1] = fib_event_main_loop_tx_d_burst_vector,
+	[L3FWD_LOOKUP_FIB][1][1][0] = fib_event_main_loop_tx_q_vector,
+	[L3FWD_LOOKUP_FIB][1][1][1] = fib_event_main_loop_tx_q_burst_vector,
+};
 
 void
-l3fwd_event_resource_setup(struct rte_eth_conf *port_conf)
+l3fwd_event_resource_setup(struct rte_mempool **vector_pool,
+	int per_port_pool, enum L3FWD_LOOKUP_MODE lookup_mode,
+	main_loop_cb *main_loop)
 {
 	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
 	struct eventdev_common_config config;
-	uint16_t failed_port;
 	uint8_t vector_en, tx_mode_q, has_burst;
-	const event_loop_cb lpm_event_loop[2][2][2] = {
-		[0][0][0] = lpm_event_main_loop_tx_d,
-		[0][0][1] = lpm_event_main_loop_tx_d_burst,
-		[0][1][0] = lpm_event_main_loop_tx_q,
-		[0][1][1] = lpm_event_main_loop_tx_q_burst,
-		[1][0][0] = lpm_event_main_loop_tx_d_vector,
-		[1][0][1] = lpm_event_main_loop_tx_d_burst_vector,
-		[1][1][0] = lpm_event_main_loop_tx_q_vector,
-		[1][1][1] = lpm_event_main_loop_tx_q_burst_vector,
-	};
-	const event_loop_cb em_event_loop[2][2][2] = {
-		[0][0][0] = em_event_main_loop_tx_d,
-		[0][0][1] = em_event_main_loop_tx_d_burst,
-		[0][1][0] = em_event_main_loop_tx_q,
-		[0][1][1] = em_event_main_loop_tx_q_burst,
-		[1][0][0] = em_event_main_loop_tx_d_vector,
-		[1][0][1] = em_event_main_loop_tx_d_burst_vector,
-		[1][1][0] = em_event_main_loop_tx_q_vector,
-		[1][1][1] = em_event_main_loop_tx_q_burst_vector,
-	};
-	const event_loop_cb fib_event_loop[2][2][2] = {
-		[0][0][0] = fib_event_main_loop_tx_d,
-		[0][0][1] = fib_event_main_loop_tx_d_burst,
-		[0][1][0] = fib_event_main_loop_tx_q,
-		[0][1][1] = fib_event_main_loop_tx_q_burst,
-		[1][0][0] = fib_event_main_loop_tx_d_vector,
-		[1][0][1] = fib_event_main_loop_tx_d_burst_vector,
-		[1][1][0] = fib_event_main_loop_tx_q_vector,
-		[1][1][1] = fib_event_main_loop_tx_q_burst_vector,
-	};
 	int ret;
 
 	if (!evt_rsrc->enabled)
 		return;
 
-	if (!rte_event_dev_count())
-		rte_exit(EXIT_FAILURE, "No Eventdev found");
-
-	ret = eventdev_common_capability_setup(&evt_rsrc->common, &failed_port);
-	if (ret)
-		rte_exit(EXIT_FAILURE,
-			 "Invalid capability for Tx adptr port %d\n", failed_port);
-
-	l3fwd_eth_dev_port_setup(port_conf);
-	config = l3fwd_event_config(evt_rsrc);
+	memset(&config, 0, sizeof(struct eventdev_common_config));
+	config.vector.pools = vector_pool;
+	config.vector.timeout_ns = evt_rsrc->vector_tmo_ns;
+	config.vector.size = evt_rsrc->vector_size;
+	config.vector.enabled = evt_rsrc->vector_enabled && !evt_rsrc->common.tx_mode_q;
+	config.vector.per_port_pool = per_port_pool;
+	config.port_mask = enabled_port_mask,
+	config.adapter_alloc_error = "Failed to allocate memory for Rx adapter\n",
+	config.num_workers = rte_lcore_count() -
+		(evt_rsrc->common.tx_mode_q ? rte_service_lcore_count() : 0),
+	config.sched_type = evt_rsrc->sched_type,
 
 	ret = eventdev_common_resource_setup(&evt_rsrc->common, &config);
 	if (ret < 0)
@@ -233,9 +92,14 @@ l3fwd_event_resource_setup(struct rte_eth_conf *port_conf)
 	vector_en = evt_rsrc->vector_enabled;
 	tx_mode_q = evt_rsrc->common.tx_mode_q;
 	has_burst = evt_rsrc->common.has_burst;
-
-	evt_rsrc->lpm_event_loop = lpm_event_loop[vector_en][tx_mode_q][has_burst];
-	evt_rsrc->em_event_loop = em_event_loop[vector_en][tx_mode_q][has_burst];
-	evt_rsrc->fib_event_loop = fib_event_loop[vector_en][tx_mode_q][has_burst];
+	if (vector_en >= 2 || tx_mode_q >= 2 || has_burst >= 2 ||
+		lookup_mode >= L3FWD_LOOKUP_MAX)
+		rte_exit(EXIT_FAILURE, "Error in select main loop");
+
+	*main_loop = event_loop[lookup_mode][vector_en][tx_mode_q][has_burst];
+	if (!(*main_loop)) {
+		rte_exit(EXIT_FAILURE, "event_loop[%d][%d][%d][%d] not defined",
+			lookup_mode, vector_en, tx_mode_q, has_burst);
+	}
 }
 #endif /* RTE_LIB_EVENTDEV */
diff --git a/examples/l3fwd/l3fwd_event.h b/examples/l3fwd/l3fwd_event.h
index 0fc7df2779..050a2b0be5 100644
--- a/examples/l3fwd/l3fwd_event.h
+++ b/examples/l3fwd/l3fwd_event.h
@@ -7,7 +7,6 @@
 #define __L3FWD_EVENTDEV_H__
 
 #include <rte_common.h>
-#include <rte_lcore.h>
 #include <rte_service.h>
 #include <rte_spinlock.h>
 
@@ -24,17 +23,8 @@
 #define L3FWD_EVENT_TX_DIRECT  0x4
 #define L3FWD_EVENT_TX_ENQ     0x8
 
-typedef int (*event_loop_cb)(void *);
-
 struct l3fwd_event_resources {
 	struct eventdev_common common;
-	event_loop_cb lpm_event_loop;
-	event_loop_cb em_event_loop;
-	event_loop_cb fib_event_loop;
-	struct rte_mempool *(*pkt_pool)[NB_SOCKETS];
-	struct rte_mempool **vec_pool;
-	uint32_t port_mask;
-	uint8_t per_port_pool;
 	uint8_t sched_type;
 	uint8_t enabled;
 	uint8_t vector_enabled;
@@ -43,25 +33,6 @@ struct l3fwd_event_resources {
 	uint64_t vector_tmo_ns;
 };
 
-static inline struct eventdev_common_config
-l3fwd_event_config(struct l3fwd_event_resources *rsrc)
-{
-	return (struct eventdev_common_config) {
-		.vector = {
-			.pools = rsrc->vec_pool,
-			.timeout_ns = rsrc->vector_tmo_ns,
-			.size = rsrc->vector_size,
-			.enabled = rsrc->vector_enabled && !rsrc->common.tx_mode_q,
-			.per_port_pool = rsrc->per_port_pool,
-		},
-		.port_mask = rsrc->port_mask,
-		.adapter_alloc_error = "Failed to allocate memory for Rx adapter\n",
-		.num_workers = rte_lcore_count() -
-			(rsrc->common.tx_mode_q ? rte_service_lcore_count() : 0),
-		.sched_type = rsrc->sched_type,
-	};
-}
-
 #if defined(RTE_ARCH_X86)
 #include "l3fwd_sse.h"
 #elif defined __ARM_NEON
@@ -136,6 +107,8 @@ process_event_vector(struct rte_event_vector *vec, uint16_t *dst_port)
 }
 
 struct l3fwd_event_resources *l3fwd_get_eventdev_rsrc(void);
-void l3fwd_event_resource_setup(struct rte_eth_conf *port_conf);
+void l3fwd_event_resource_setup(struct rte_mempool **vector_pool,
+	int per_port_pool, enum L3FWD_LOOKUP_MODE lookup_mode,
+	main_loop_cb *main_loop);
 #endif /* RTE_LIB_EVENTDEV */
 #endif /* __L3FWD_EVENTDEV_H__ */
diff --git a/examples/l3fwd/l3fwd_fib.c b/examples/l3fwd/l3fwd_fib.c
index 476b21d408..6e38dda5f6 100644
--- a/examples/l3fwd/l3fwd_fib.c
+++ b/examples/l3fwd/l3fwd_fib.c
@@ -395,41 +395,29 @@ fib_event_loop(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_d(__rte_unused void *dummy)
+fib_event_main_loop_tx_d(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-			l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_d_burst(__rte_unused void *dummy)
+fib_event_main_loop_tx_d_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-			l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_q(__rte_unused void *dummy)
+fib_event_main_loop_tx_q(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-			l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_q_burst(__rte_unused void *dummy)
+fib_event_main_loop_tx_q_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-			l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
@@ -598,37 +586,29 @@ fib_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_d_vector(__rte_unused void *dummy)
+fib_event_main_loop_tx_d_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_d_burst_vector(__rte_unused void *dummy)
+fib_event_main_loop_tx_d_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_q_vector(__rte_unused void *dummy)
+fib_event_main_loop_tx_q_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
 
 int __rte_noinline
-fib_event_main_loop_tx_q_burst_vector(__rte_unused void *dummy)
+fib_event_main_loop_tx_q_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	fib_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
diff --git a/examples/l3fwd/l3fwd_lpm.c b/examples/l3fwd/l3fwd_lpm.c
index f1371aff26..e95acf005c 100644
--- a/examples/l3fwd/l3fwd_lpm.c
+++ b/examples/l3fwd/l3fwd_lpm.c
@@ -385,41 +385,29 @@ lpm_event_loop(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_d(__rte_unused void *dummy)
+lpm_event_main_loop_tx_d(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT | L3FWD_EVENT_SINGLE);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_d_burst(__rte_unused void *dummy)
+lpm_event_main_loop_tx_d_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop(evt_rsrc, L3FWD_EVENT_TX_DIRECT | L3FWD_EVENT_BURST);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_q(__rte_unused void *dummy)
+lpm_event_main_loop_tx_q(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ | L3FWD_EVENT_SINGLE);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_q_burst(__rte_unused void *dummy)
+lpm_event_main_loop_tx_q_burst(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc =
-					l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop(evt_rsrc, L3FWD_EVENT_TX_ENQ | L3FWD_EVENT_BURST);
 	return 0;
 }
@@ -519,37 +507,29 @@ lpm_event_loop_vector(struct l3fwd_event_resources *evt_rsrc,
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_d_vector(__rte_unused void *dummy)
+lpm_event_main_loop_tx_d_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_d_burst_vector(__rte_unused void *dummy)
+lpm_event_main_loop_tx_d_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_DIRECT);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_q_vector(__rte_unused void *dummy)
+lpm_event_main_loop_tx_q_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
 
 int __rte_noinline
-lpm_event_main_loop_tx_q_burst_vector(__rte_unused void *dummy)
+lpm_event_main_loop_tx_q_burst_vector(void *evt_rsrc)
 {
-	struct l3fwd_event_resources *evt_rsrc = l3fwd_get_eventdev_rsrc();
-
 	lpm_event_loop_vector(evt_rsrc, L3FWD_EVENT_TX_ENQ);
 	return 0;
 }
diff --git a/examples/l3fwd/main.c b/examples/l3fwd/main.c
index 9a9e2e60f2..8174266cc9 100644
--- a/examples/l3fwd/main.c
+++ b/examples/l3fwd/main.c
@@ -63,14 +63,6 @@ uint32_t tx_burst_size = DEFAULT_PKT_BURST;
 /**< Ports set in promiscuous mode off by default. */
 static int promiscuous_on;
 
-/* Select Longest-Prefix, Exact match, Forwarding Information Base or Access Control. */
-enum L3FWD_LOOKUP_MODE {
-	L3FWD_LOOKUP_DEFAULT,
-	L3FWD_LOOKUP_LPM,
-	L3FWD_LOOKUP_EM,
-	L3FWD_LOOKUP_FIB,
-	L3FWD_LOOKUP_ACL
-};
 static enum L3FWD_LOOKUP_MODE lookup_mode;
 
 /* Global variables. */
@@ -152,7 +144,7 @@ struct l3fwd_lkp_mode {
 	void  (*setup)(int);
 	int   (*check_ptype)(int);
 	rte_rx_callback_fn cb_parse_ptype;
-	int   (*main_loop)(void *);
+	main_loop_cb main_loop;
 	void* (*get_ipv4_lookup_struct)(int);
 	void* (*get_ipv6_lookup_struct)(int);
 	void  (*free_routes)(void);
@@ -1371,30 +1363,51 @@ config_port_max_pkt_len(struct rte_eth_conf *conf,
 	return 0;
 }
 
+static int
+l3fwd_eth_rx_queue_setup(uint16_t portid, uint16_t queueid, int socketid,
+	const struct rte_eth_dev_info *dev_info, const struct rte_eth_conf *conf,
+	struct rte_mempool *pool)
+{
+	struct rte_eth_rxconf rxconf = dev_info->default_rxconf;
+
+	rxconf.offloads = conf->rxmode.offloads;
+	return rte_eth_rx_queue_setup(portid, queueid, nb_rxd, socketid, &rxconf, pool);
+}
+
+static int
+l3fwd_eth_tx_queue_setup(uint16_t portid, uint16_t queueid, int socketid,
+	struct rte_eth_txconf *txconf, const struct rte_eth_conf *conf)
+{
+	txconf->offloads = conf->txmode.offloads;
+	return rte_eth_tx_queue_setup(portid, queueid, nb_txd, socketid, txconf);
+}
+
 static void
-l3fwd_poll_resource_setup(void)
+l3fwd_eth_resource_setup(bool per_lcore_queues, uint16_t uniform_rx_queues)
 {
 	uint8_t socketid;
 	uint16_t nb_rx_queue, queue;
 	struct rte_eth_dev_info dev_info;
 	uint32_t n_tx_queue, nb_lcores;
-	struct rte_eth_txconf *txconf;
+	struct rte_eth_txconf *txconf, tx_conf;
 	struct lcore_conf *qconf;
 	uint16_t queueid, portid;
 	unsigned int nb_ports;
+	unsigned int nb_mbuf;
 	unsigned int lcore_id;
 	int ret;
 
-	if (check_lcore_params() < 0)
-		rte_exit(EXIT_FAILURE, "check_lcore_params failed\n");
-
-	ret = init_lcore_rx_queues();
-	if (ret < 0)
-		rte_exit(EXIT_FAILURE, "init_lcore_rx_queues failed\n");
+	if (per_lcore_queues) {
+		if (check_lcore_params() < 0)
+			rte_exit(EXIT_FAILURE, "check_lcore_params failed\n");
+		ret = init_lcore_rx_queues();
+		if (ret < 0)
+			rte_exit(EXIT_FAILURE, "init_lcore_rx_queues failed\n");
+	}
 
 	nb_ports = rte_eth_dev_count_avail();
 
-	if (check_port_config() < 0)
+	if (per_lcore_queues && check_port_config() < 0)
 		rte_exit(EXIT_FAILURE, "check_port_config failed\n");
 
 	nb_lcores = rte_lcore_count();
@@ -1413,16 +1426,25 @@ l3fwd_poll_resource_setup(void)
 		printf("Initializing port %d ... ", portid );
 		fflush(stdout);
 
-		nb_rx_queue = get_port_n_rx_queues(portid);
-		n_tx_queue = nb_lcores;
-		printf("Creating queues: nb_rxq=%d nb_txq=%u... ",
-			nb_rx_queue, n_tx_queue);
+		nb_rx_queue = per_lcore_queues ?
+			get_port_n_rx_queues(portid) : uniform_rx_queues;
+		n_tx_queue = per_lcore_queues ? nb_lcores : 1;
+		if (per_lcore_queues)
+			printf("Creating queues: nb_rxq=%d nb_txq=%u... ",
+				nb_rx_queue, n_tx_queue);
+		else
+			printf("Creating queues: nb_rxq=%d nb_txq=1...\n", nb_rx_queue);
 
 		ret = rte_eth_dev_info_get(portid, &dev_info);
-		if (ret)
-			rte_exit(EXIT_FAILURE,
-				"Error during getting device (port %u) info: %s\n",
-				portid, strerror(-ret));
+		if (ret) {
+			if (per_lcore_queues)
+				rte_exit(EXIT_FAILURE,
+					"Error during getting device (port %u) info: %s\n",
+					portid, strerror(-ret));
+			else
+				rte_panic("Error during getting device (port %u) info:%s\n",
+					portid, strerror(-ret));
+		}
 
 		ret = config_port_max_pkt_len(&local_port_conf, &dev_info);
 		if (ret)
@@ -1437,8 +1459,8 @@ l3fwd_poll_resource_setup(void)
 		local_port_conf.rx_adv_conf.rss_conf.rss_hf &=
 			dev_info.flow_type_rss_offloads;
 
-		if (disable_rss == 1 || dev_info.max_rx_queues == 1 ||
-				!local_port_conf.rx_adv_conf.rss_conf.rss_hf)
+		if (per_lcore_queues && (disable_rss == 1 || dev_info.max_rx_queues == 1 ||
+			!local_port_conf.rx_adv_conf.rss_conf.rss_hf))
 			local_port_conf.rxmode.mq_mode = RTE_ETH_MQ_RX_NONE;
 
 		if (local_port_conf.rx_adv_conf.rss_conf.rss_hf !=
@@ -1451,8 +1473,9 @@ l3fwd_poll_resource_setup(void)
 		}
 
 		/* Relax Rx offload requirement */
-		if ((local_port_conf.rxmode.offloads & dev_info.rx_offload_capa) !=
-				local_port_conf.rxmode.offloads) {
+		if (per_lcore_queues &&
+			(local_port_conf.rxmode.offloads & dev_info.rx_offload_capa) !=
+			local_port_conf.rxmode.offloads) {
 			printf("Port %u requested Rx offloads 0x%"PRIx64
 				" does not match Rx offloads capabilities 0x%"PRIx64"\n",
 				portid, local_port_conf.rxmode.offloads,
@@ -1480,7 +1503,7 @@ l3fwd_poll_resource_setup(void)
 				 "port=%d\n", ret, portid);
 
 		ret = rte_eth_macaddr_get(portid, &ports_eth_addr[portid]);
-		if (ret < 0)
+		if (per_lcore_queues && ret < 0)
 			rte_exit(EXIT_FAILURE,
 				 "Cannot get MAC address: err=%d, port=%d\n",
 				 ret, portid);
@@ -1498,16 +1521,43 @@ l3fwd_poll_resource_setup(void)
 			(struct rte_ether_addr *)(val_eth + portid) + 1);
 
 		/* init memory */
-		if (!per_port_pool) {
-			/* portid = 0; this is *not* signifying the first port,
-			 * rather, it signifies that portid is ignored.
-			 */
-			ret = init_mem(0, NB_MBUF(nb_ports));
+		if (per_lcore_queues) {
+			if (!per_port_pool)
+				ret = init_mem(0, NB_MBUF(nb_ports));
+			else
+				ret = init_mem(portid, NB_MBUF(1));
+			if (ret < 0)
+				rte_exit(EXIT_FAILURE, "init_mem failed\n");
+		} else if (!per_port_pool) {
+			nb_mbuf = RTE_MAX(nb_ports * nb_rxd + nb_ports * nb_txd +
+				nb_ports * nb_lcores * MAX_PKT_BURST +
+				nb_lcores * MEMPOOL_CACHE_SIZE, 8192u);
+			ret = init_mem(0, nb_mbuf);
 		} else {
-			ret = init_mem(portid, NB_MBUF(1));
+			nb_mbuf = RTE_MAX(nb_rxd + nb_rxd + nb_lcores * MAX_PKT_BURST +
+				nb_lcores * MEMPOOL_CACHE_SIZE, 8192u);
+			ret = init_mem(portid, nb_mbuf);
+		}
+
+		if (!per_lcore_queues) {
+			tx_conf = dev_info.default_txconf;
+			for (queueid = 0; queueid < uniform_rx_queues; queueid++) {
+				ret = l3fwd_eth_rx_queue_setup(portid, queueid, 0,
+					&dev_info, &local_port_conf,
+					pktmbuf_pool[per_port_pool ? portid : 0][0]);
+				if (ret < 0) {
+					rte_exit(EXIT_FAILURE,
+						"rte_eth_rx_queue_setup: err=%d, port=%d, eth_qid: %d\n",
+						ret, portid, queueid);
+				}
+			}
+			ret = l3fwd_eth_tx_queue_setup(portid, 0, 0, &tx_conf, &local_port_conf);
+			if (ret < 0) {
+				rte_exit(EXIT_FAILURE,
+					"rte_eth_tx_queue_setup: err=%d, port=%d\n", ret, portid);
+			}
+			continue;
 		}
-		if (ret < 0)
-			rte_exit(EXIT_FAILURE, "init_mem failed\n");
 
 		/* init one TX queue per couple (lcore,port) */
 		queueid = 0;
@@ -1525,9 +1575,8 @@ l3fwd_poll_resource_setup(void)
 			fflush(stdout);
 
 			txconf = &dev_info.default_txconf;
-			txconf->offloads = local_port_conf.txmode.offloads;
-			ret = rte_eth_tx_queue_setup(portid, queueid, nb_txd,
-						     socketid, txconf);
+			ret = l3fwd_eth_tx_queue_setup(portid, queueid, socketid,
+				txconf, &local_port_conf);
 			if (ret < 0)
 				rte_exit(EXIT_FAILURE,
 					"rte_eth_tx_queue_setup: err=%d, "
@@ -1543,6 +1592,9 @@ l3fwd_poll_resource_setup(void)
 		printf("\n");
 	}
 
+	if (!per_lcore_queues)
+		return;
+
 	for (lcore_id = 0; lcore_id < RTE_MAX_LCORE; lcore_id++) {
 		if (rte_lcore_is_enabled(lcore_id) == 0)
 			continue;
@@ -1552,7 +1604,6 @@ l3fwd_poll_resource_setup(void)
 		/* init RX queues */
 		for(queue = 0; queue < qconf->n_rx_queue; ++queue) {
 			struct rte_eth_conf local_conf;
-			struct rte_eth_rxconf rxq_conf;
 
 			portid = qconf->rx_queue_list[queue].port_id;
 			queueid = qconf->rx_queue_list[queue].queue_id;
@@ -1578,18 +1629,12 @@ l3fwd_poll_resource_setup(void)
 					"Error during getting device (port %u) configuration: %s\n",
 					portid, strerror(-ret));
 
-			rxq_conf = dev_info.default_rxconf;
-			rxq_conf.offloads = local_conf.rxmode.offloads;
 			if (!per_port_pool)
-				ret = rte_eth_rx_queue_setup(portid, queueid,
-						nb_rxd, socketid,
-						&rxq_conf,
-						pktmbuf_pool[0][socketid]);
+				ret = l3fwd_eth_rx_queue_setup(portid, queueid, socketid,
+					&dev_info, &local_conf, pktmbuf_pool[0][socketid]);
 			else
-				ret = rte_eth_rx_queue_setup(portid, queueid,
-						nb_rxd, socketid,
-						&rxq_conf,
-						pktmbuf_pool[portid][socketid]);
+				ret = l3fwd_eth_rx_queue_setup(portid, queueid, socketid,
+					&dev_info, &local_conf, pktmbuf_pool[portid][socketid]);
 			if (ret < 0)
 				rte_exit(EXIT_FAILURE,
 				"rte_eth_rx_queue_setup: err=%d, port=%d\n",
@@ -1693,8 +1738,12 @@ main(int argc, char **argv)
 {
 #ifdef RTE_LIB_EVENTDEV
 	struct l3fwd_event_resources *evt_rsrc;
+	void *main_arg;
+	uint16_t failed_port;
 	int i;
 #endif
+	bool per_lcore_queues = true;
+	uint16_t uniform_rx_queues = 0;
 	struct lcore_conf *qconf;
 	uint16_t queueid, portid;
 	unsigned int lcore_id;
@@ -1740,21 +1789,27 @@ main(int argc, char **argv)
 	l3fwd_lkp.read_config_files();
 
 #ifdef RTE_LIB_EVENTDEV
-	evt_rsrc->per_port_pool = per_port_pool;
-	evt_rsrc->pkt_pool = pktmbuf_pool;
-	evt_rsrc->vec_pool = vector_pool;
-	evt_rsrc->port_mask = enabled_port_mask;
 	if (evt_rsrc->enabled) {
-		l3fwd_event_resource_setup(&port_conf);
-		if (lookup_mode == L3FWD_LOOKUP_EM)
-			l3fwd_lkp.main_loop = evt_rsrc->em_event_loop;
-		else if (lookup_mode == L3FWD_LOOKUP_FIB)
-			l3fwd_lkp.main_loop = evt_rsrc->fib_event_loop;
-		else
-			l3fwd_lkp.main_loop = evt_rsrc->lpm_event_loop;
-	} else
+		if (!rte_event_dev_count())
+			rte_exit(EXIT_FAILURE, "No Eventdev found");
+		ret = eventdev_common_capability_setup(&evt_rsrc->common, &failed_port);
+		if (ret) {
+			rte_exit(EXIT_FAILURE,
+				"Invalid capability for Tx adptr port %d\n", failed_port);
+		}
+		per_lcore_queues = false;
+		uniform_rx_queues = evt_rsrc->eth_rx_queues;
+	}
+#endif
+
+	l3fwd_eth_resource_setup(per_lcore_queues, uniform_rx_queues);
+
+#ifdef RTE_LIB_EVENTDEV
+	if (evt_rsrc->enabled) {
+		l3fwd_event_resource_setup(vector_pool, per_port_pool,
+			lookup_mode, &l3fwd_lkp.main_loop);
+	}
 #endif
-		l3fwd_poll_resource_setup();
 
 	/* start ports */
 	RTE_ETH_FOREACH_DEV(portid) {
@@ -1806,7 +1861,12 @@ main(int argc, char **argv)
 
 	ret = 0;
 	/* launch per-lcore init on every lcore */
+#ifdef RTE_LIB_EVENTDEV
+	main_arg = evt_rsrc->enabled ? evt_rsrc : NULL;
+	rte_eal_mp_remote_launch(l3fwd_lkp.main_loop, main_arg, CALL_MAIN);
+#else
 	rte_eal_mp_remote_launch(l3fwd_lkp.main_loop, NULL, CALL_MAIN);
+#endif
 
 #ifdef RTE_LIB_EVENTDEV
 	if (evt_rsrc->enabled) {
-- 
2.43.0


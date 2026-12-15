Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283D9606A329
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C1ZbjV4Y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6A46F40203;
	Tue, 15 Dec 2026 11:44:17 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 0887440204
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:44:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797331455;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ata+8U47k3G+UgYcIZvP/uAM7u1JTd8HdyKbNz3t3L0=;
 b=C1ZbjV4YaiwqQEHjboMO3m2wG7UgC55FGBsZl0tI6Vy21W2EPkjIkbImJAv44Uz0tokIAA
 9P+XY8Eq2ffEkKmB/jmQwtPcK7c3PRkGgwOIU/Px7xIpwEZWb/v+J0Df2REo86hr7oeAvb
 C+ujUwgxNwfZ6093IB8taz9Xozx6gxA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-48--m-Mv2ewMUeB8j0E3bvCVQ-1; Tue,
 15 Dec 2026 10:44:11 +0000
X-MC-Unique: -m-Mv2ewMUeB8j0E3bvCVQ-1
X-Mimecast-MFC-AGG-ID: -m-Mv2ewMUeB8j0E3bvCVQ_1797331448
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 174BD196562A; Tue, 15 Dec 2026 10:44:08 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D722A30010E9; Tue, 15 Dec 2026 10:44:04 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Sunil Kumar Kori <skori@marvell.com>,
 Rakesh Kudurumalla <rkudurumalla@marvell.com>,
 Jerin Jacob <jerinj@marvell.com>, Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH dpdk v2 3/4] node: use deferred enqueue API in process
 functions
Date: Tue, 15 Dec 2026 11:43:42 +0100
Message-ID: <20261215104338.1057683-9-rjarry@redhat.com>
In-Reply-To: <20261215104338.1057683-6-rjarry@redhat.com>
References: <20260205092630.100488-6-rjarry@redhat.com>
 <20261215104338.1057683-6-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1efJQS4PcxebeeUbe4SXhm1su_ZnHUwnfYc-ohc3THA_1797331448
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the manual speculation pattern with the deferred enqueue API.
This removes the to_next, from, held and last_spec bookkeeping, the
stream get/put calls, and the per-node context fields that only served
to remember the last next edge across invocations.

Each process function keeps its deferred state on the stack, passes the
next edge of every object along with its index, and flushes before
returning.

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2:
    
    * converted to the stack based rte_node_deferred_*() API.
    * removed pkt_cls_priv.h: struct pkt_cls_node_ctx is no longer used.
    * the l2l3_type speculation of pkt_cls is not kept (noted by Stephen).
      There is no speculation left to seed, so it has no effect.
    * updated the per-node prog guide paragraphs that referred to manual
      home run handling.

 app/graph/ip4_output_hook.c         |  38 ++------
 doc/guides/prog_guide/graph_lib.rst |  13 ++-
 lib/node/interface_tx_feature.c     | 108 +++-------------------
 lib/node/ip4_local.c                |  39 ++------
 lib/node/ip4_lookup.c               |  40 ++-------
 lib/node/ip4_lookup_fib.c           |  39 ++------
 lib/node/ip4_lookup_neon.h          | 103 +++------------------
 lib/node/ip4_lookup_sse.h           | 103 +++------------------
 lib/node/ip4_rewrite.c              | 123 +++----------------------
 lib/node/ip6_lookup.c               |  98 +++-----------------
 lib/node/ip6_lookup_fib.c           |  37 +-------
 lib/node/ip6_rewrite.c              | 121 +++----------------------
 lib/node/pkt_cls.c                  | 134 +++-------------------------
 lib/node/pkt_cls_priv.h             |  13 ---
 lib/node/udp4_input.c               |  45 ++--------
 15 files changed, 125 insertions(+), 929 deletions(-)
 delete mode 100644 lib/node/pkt_cls_priv.h

diff --git a/app/graph/ip4_output_hook.c b/app/graph/ip4_output_hook.c
index 8757f294cb41..6a3b3317b6da 100644
--- a/app/graph/ip4_output_hook.c
+++ b/app/graph/ip4_output_hook.c
@@ -48,54 +48,26 @@ static __rte_always_inline uint16_t
 __app_graph_ip4_output_hook_node_process(struct rte_graph *graph, struct rte_node *node,
 					 void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_graph_feature_arc *arc =
 		rte_graph_feature_arc_get(OUTPUT_HOOK_FEATURE_ARC(node->ctx));
 	struct rte_graph_feature_arc_mbuf_dynfields *mbfields = NULL;
-	uint16_t next = OUTPUT_HOOK_PKT_DROP;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
 	struct rte_mbuf *mbuf;
-	uint16_t held = 0;
+	rte_edge_t next;
 	int i;
 
-	/* Speculative next */
-	next_index = OUTPUT_HOOK_LAST_NEXT_INDEX(node->ctx);
-
-	from = objs;
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	rte_node_deferred_init(&d);
 	for (i = 0; i < nb_objs; i++) {
-
 		mbuf = (struct rte_mbuf *)objs[i];
 
 		/* Send mbuf to next enabled feature */
 		mbfields = rte_graph_feature_arc_mbuf_dynfields_get(mbuf, arc->mbuf_dyn_offset);
 		rte_graph_feature_data_next_feature_get(arc, &mbfields->feature_data, &next);
 
-		if (unlikely(next_index != next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-	OUTPUT_HOOK_LAST_NEXT_INDEX(node->ctx) = next;
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/doc/guides/prog_guide/graph_lib.rst b/doc/guides/prog_guide/graph_lib.rst
index e9dce833327c..4a697b2ae4ae 100644
--- a/doc/guides/prog_guide/graph_lib.rst
+++ b/doc/guides/prog_guide/graph_lib.rst
@@ -1009,8 +1009,7 @@ On successful LPM lookup, the result contains the ``next_node`` id and
 
 On LPM lookup failure, objects are redirected to pkt_drop node.
 ``rte_node_ip4_route_add()`` is control path API to add ipv4 routes.
-To achieve home run, node use ``rte_node_stream_move()`` as mentioned in above
-sections.
+Objects are enqueued with ``rte_node_deferred_enqueue()``.
 
 ip4_lookup_fib
 ~~~~~~~~~~~~~~
@@ -1024,7 +1023,7 @@ with which the packet needs to be further processed.
 
 On FIB lookup failure, objects are redirected to pkt_drop node.
 ``rte_node_ip4_fib_route_add()`` is control path API to add IPv4 routes.
-To achieve home run, node use ``rte_node_stream_move()`` as mentioned in above sections.
+Objects are enqueued with ``rte_node_deferred_enqueue()``.
 
 This node is used only when lookup mode is given as FIB in the application.
 Otherwise, the ``ip4_lookup`` node is used by default which does LPM lookup.
@@ -1055,8 +1054,7 @@ and `next-hop`` ID with which the packet needs to be further processed.
 
 On LPM lookup failure, objects are redirected to ``pkt_drop`` node.
 ``rte_node_ip6_route_add()`` is control path API to add IPv6 routes.
-To achieve home run, node use ``rte_node_stream_move()``
-as mentioned in above sections.
+Objects are enqueued with ``rte_node_deferred_enqueue()``.
 
 ip6_lookup_fib
 ~~~~~~~~~~~~~~
@@ -1069,7 +1067,7 @@ with which the packet needs to be further processed.
 
 On FIB lookup failure, objects are redirected to ``pkt_drop`` node.
 ``rte_node_ip6_fib_route_add()`` is control path API to add IPv6 routes.
-To achieve home run, node use ``rte_node_stream_move()`` as mentioned in above sections.
+Objects are enqueued with ``rte_node_deferred_enqueue()``.
 
 This node is used only when lookup mode is given as FIB in the application.
 Otherwise, the ``ip6_lookup`` node is used by default which does LPM lookup.
@@ -1119,8 +1117,7 @@ needs to be further processed.
 On packet_type lookup failure, objects are redirected to ``pkt_drop`` node.
 ``rte_node_ip4_route_add()`` is control path API to add ipv4 address with 32 bit
 depth to receive to packets.
-To achieve home run, node use ``rte_node_stream_move()`` as mentioned in above
-sections.
+Objects are enqueued with ``rte_node_deferred_enqueue()``.
 
 udp4_input
 ~~~~~~~~~~
diff --git a/lib/node/interface_tx_feature.c b/lib/node/interface_tx_feature.c
index c8809d5f913a..3f6242cd4ca6 100644
--- a/lib/node/interface_tx_feature.c
+++ b/lib/node/interface_tx_feature.c
@@ -14,8 +14,6 @@
 #include "node_private.h"
 #include "interface_tx_feature_priv.h"
 
-#define IF_TX_FEATURE_LAST_NEXT_INDEX(ctx) \
-	(((struct if_tx_feature_node_ctx *)ctx)->last_index)
 /*
  * @internal array for mapping port to next node index
  */
@@ -23,10 +21,6 @@ struct if_tx_feature_node_main  {
 	uint16_t next_index[RTE_MAX_ETHPORTS];
 };
 
-struct if_tx_feature_node_ctx {
-	uint16_t last_index;
-};
-
 static struct if_tx_feature_node_main *if_tx_feature_nm;
 
 int
@@ -48,9 +42,7 @@ static int
 if_tx_feature_node_init(const struct rte_graph *graph, struct rte_node *node)
 {
 	RTE_SET_USED(graph);
-
-	/* pkt_drop */
-	IF_TX_FEATURE_LAST_NEXT_INDEX(node->ctx) = 0;
+	RTE_SET_USED(node);
 
 	return 0;
 }
@@ -59,21 +51,17 @@ static uint16_t
 if_tx_feature_node_process(struct rte_graph *graph, struct rte_node *node,
 			   void **objs, uint16_t nb_objs)
 {
-	uint16_t held = 0, next0 = 0, next1 = 0, next2 = 0, next3 = 0;
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
-	uint16_t last_spec = 0, fix_spec = 0;
-	void **to_next, **from;
-	rte_edge_t next_index;
+	rte_edge_t next0, next1, next2, next3;
 	uint16_t n_left_from;
+	int i;
 
-	/* Speculative next */
-	next_index = IF_TX_FEATURE_LAST_NEXT_INDEX(node->ctx);
-
-	from = objs;
+	rte_node_deferred_init(&d);
 	n_left_from = nb_objs;
 	pkts = (struct rte_mbuf **)objs;
 
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	while (n_left_from > 4) {
 		if (likely(n_left_from > 7)) {
 			/* Prefetch next mbuf */
@@ -95,57 +83,11 @@ if_tx_feature_node_process(struct rte_graph *graph, struct rte_node *node,
 		next2 = if_tx_feature_nm->next_index[mbuf2->port];
 		next3 = if_tx_feature_nm->next_index[mbuf3->port];
 
-		fix_spec = (next_index ^ next0) | (next_index ^ next1) |
-			(next_index ^ next2) | (next_index ^ next3);
-
-		if (unlikely(fix_spec)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from,
-				   last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			if (next0 == next_index) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    next0, from[0]);
-			}
-
-			if (next1 == next_index) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    next1, from[1]);
-			}
-
-			if (next2 == next_index) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    next2, from[2]);
-			}
-
-			if (next3 == next_index) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    next3, from[3]);
-			}
-			from += 4;
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		rte_node_deferred_enqueue(graph, node, &d, next1, i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, next2, i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, next3, i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -155,34 +97,12 @@ if_tx_feature_node_process(struct rte_graph *graph, struct rte_node *node,
 		n_left_from -= 1;
 
 		next0 = if_tx_feature_nm->next_index[mbuf0->port];
-		if (unlikely(next0 != next_index)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from,
-				   last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
 
-			rte_node_enqueue_x1(graph, node,
-					    next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
-	IF_TX_FEATURE_LAST_NEXT_INDEX(node->ctx) = next0;
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_local.c b/lib/node/ip4_local.c
index 288f9399ff34..06862ee15e81 100644
--- a/lib/node/ip4_local.c
+++ b/lib/node/ip4_local.c
@@ -24,52 +24,25 @@ static uint16_t
 ip4_local_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 			      void **objs, uint16_t nb_objs)
 {
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf;
-	uint16_t held = 0;
+	rte_edge_t next;
 	uint32_t l4;
 	int i;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP4_LOCAL_NEXT_UDP4_INPUT;
-
-	from = objs;
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	rte_node_deferred_init(&d);
 	for (i = 0; i < nb_objs; i++) {
-		uint16_t next;
-
 		mbuf = (struct rte_mbuf *)objs[i];
 		l4 = mbuf->packet_type & RTE_PTYPE_L4_MASK;
 
 		next = (l4 == RTE_PTYPE_L4_UDP)
-				? next_index
+				? RTE_NODE_IP4_LOCAL_NEXT_UDP4_INPUT
 				: RTE_NODE_IP4_LOCAL_NEXT_PKT_DROP;
 
-		if (unlikely(next_index != next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_lookup.c b/lib/node/ip4_lookup.c
index 42db99314254..402be184586c 100644
--- a/lib/node/ip4_lookup.c
+++ b/lib/node/ip4_lookup.c
@@ -52,28 +52,21 @@ static uint16_t
 ip4_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 			void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_lpm *lpm = IP4_LOOKUP_NODE_LPM(node->ctx);
 	const int dyn = IP4_LOOKUP_NODE_PRIV1_OFF(node->ctx);
 	struct rte_ipv4_hdr *ipv4_hdr;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
 	struct rte_mbuf *mbuf;
-	rte_edge_t next_index;
-	uint16_t held = 0;
 	uint32_t drop_nh;
 	int i, rc;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP4_LOOKUP_NEXT_REWRITE;
+	rte_node_deferred_init(&d);
 	/* Drop node */
 	drop_nh = ((uint32_t)RTE_NODE_IP4_LOOKUP_NEXT_PKT_DROP) << 16;
-	from = objs;
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
 	for (i = 0; i < nb_objs; i++) {
 		uint32_t next_hop;
-		uint16_t next;
+		rte_edge_t next;
 
 		mbuf = (struct rte_mbuf *)objs[i];
 
@@ -90,33 +83,12 @@ ip4_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 		NODE_INCREMENT_XSTAT_ID(node, 0, rc != 0, 1);
 
 		node_mbuf_priv1(mbuf, dyn)->nh = (uint16_t)next_hop;
-		next_hop = next_hop >> 16;
-		next = (uint16_t)next_hop;
+		next = (uint16_t)(next_hop >> 16);
 
-		if (unlikely(next_index != next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_lookup_fib.c b/lib/node/ip4_lookup_fib.c
index 0857d889fca6..15b8f579a379 100644
--- a/lib/node/ip4_lookup_fib.c
+++ b/lib/node/ip4_lookup_fib.c
@@ -44,6 +44,7 @@ static uint16_t
 ip4_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void **objs,
 			    uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	const int dyn = IP4_LOOKUP_FIB_NODE_PRIV1_OFF(node->ctx);
 	struct rte_fib *fib = IP4_LOOKUP_NODE_FIB(node->ctx);
@@ -51,24 +52,14 @@ ip4_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void
 	uint32_t ip[RTE_GRAPH_BURST_SIZE];
 	struct rte_ipv4_hdr *ipv4_hdr;
 	uint16_t lookup_err = 0;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
 	uint16_t n_left_from;
-	uint16_t held = 0;
-	uint16_t next;
+	rte_edge_t next;
 	int i;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP4_LOOKUP_NEXT_REWRITE;
-
+	rte_node_deferred_init(&d);
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
-
 	for (i = 0; i < 4 && i < n_left_from; i++)
 		rte_prefetch0(rte_pktmbuf_mtod_offset(pkts[i], void *,
 					sizeof(struct rte_ether_hdr)));
@@ -161,35 +152,15 @@ ip4_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void
 		node_mbuf_priv1(mbuf0, dyn)->nh = (uint16_t)next_hop[i];
 		next = (uint16_t)(next_hop[i] >> 16);
 
-		if (unlikely(next_index ^ next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
-
 		if (unlikely(next_hop[i] == FIB_DEFAULT_NH))
 			lookup_err += 1;
-	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
 
 	NODE_INCREMENT_XSTAT_ID(node, 0, lookup_err != 0, lookup_err);
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_lookup_neon.h b/lib/node/ip4_lookup_neon.h
index 1bc4ad655461..b816103f351b 100644
--- a/lib/node/ip4_lookup_neon.h
+++ b/lib/node/ip4_lookup_neon.h
@@ -10,15 +10,12 @@ static uint16_t
 ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 			void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	struct rte_lpm *lpm = IP4_LOOKUP_NODE_LPM(node->ctx);
 	const int dyn = IP4_LOOKUP_NODE_PRIV1_OFF(node->ctx);
 	struct rte_ipv4_hdr *ipv4_hdr;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
 	uint16_t n_left_from;
-	uint16_t held = 0;
 	uint32_t drop_nh;
 	rte_xmm_t result;
 	rte_xmm_t priv01;
@@ -26,13 +23,11 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 	int32x4_t dip;
 	int rc, i;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP4_LOOKUP_NEXT_REWRITE;
+	rte_node_deferred_init(&d);
 	/* Drop node */
 	drop_nh = ((uint32_t)RTE_NODE_IP4_LOOKUP_NEXT_PKT_DROP) << 16;
 
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	for (i = OBJS_PER_CLINE; i < RTE_GRAPH_BURST_SIZE; i += OBJS_PER_CLINE)
@@ -43,8 +38,7 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 						sizeof(struct rte_ether_hdr)));
 
 	dip = vdupq_n_s32(0);
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	while (n_left_from >= 4) {
 #if RTE_GRAPH_BURST_SIZE > 64
 		/* Prefetch next-next mbufs */
@@ -126,64 +120,11 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 		node_mbuf_priv1(mbuf2, dyn)->u = priv23.u64[0];
 		node_mbuf_priv1(mbuf3, dyn)->u = priv23.u64[1];
 
-		/* Enqueue four to next node */
-		rte_edge_t fix_spec = ((next_index == result.u16[1]) &&
-				       (result.u16[1] == result.u16[3]) &&
-				       (result.u16[3] == result.u16[5]) &&
-				       (result.u16[5] == result.u16[7]));
-
-		if (unlikely(fix_spec == 0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* Next0 */
-			if (next_index == result.u16[1]) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, result.u16[1],
-						    from[0]);
-			}
-
-			/* Next1 */
-			if (next_index == result.u16[3]) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, result.u16[3],
-						    from[1]);
-			}
-
-			/* Next2 */
-			if (next_index == result.u16[5]) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, result.u16[5],
-						    from[2]);
-			}
-
-			/* Next3 */
-			if (next_index == result.u16[7]) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, result.u16[7],
-						    from[3]);
-			}
-
-			from += 4;
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, result.u16[1], i);
+		rte_node_deferred_enqueue(graph, node, &d, result.u16[3], i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, result.u16[5], i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, result.u16[7], i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -208,33 +149,13 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 
 		NODE_INCREMENT_XSTAT_ID(node, 0, rc != 0, 1);
 		node_mbuf_priv1(mbuf0, dyn)->nh = (uint16_t)next_hop;
-		next_hop = next_hop >> 16;
-		next0 = (uint16_t)next_hop;
+		next0 = (uint16_t)(next_hop >> 16);
 
-		if (unlikely(next_index ^ next0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_lookup_sse.h b/lib/node/ip4_lookup_sse.h
index fb5f9c9b9901..d4ccabece4b2 100644
--- a/lib/node/ip4_lookup_sse.h
+++ b/lib/node/ip4_lookup_sse.h
@@ -10,28 +10,24 @@ static uint16_t
 ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 			void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	struct rte_lpm *lpm = IP4_LOOKUP_NODE_LPM(node->ctx);
 	const int dyn = IP4_LOOKUP_NODE_PRIV1_OFF(node->ctx);
-	rte_edge_t next0, next1, next2, next3, next_index;
+	rte_edge_t next0, next1, next2, next3;
 	struct rte_ipv4_hdr *ipv4_hdr;
 	uint32_t ip0, ip1, ip2, ip3;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
 	uint16_t n_left_from;
-	uint16_t held = 0;
 	uint32_t drop_nh;
 	rte_xmm_t dst;
 	__m128i dip; /* SSE register */
 	int rc, i;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP4_LOOKUP_NEXT_REWRITE;
+	rte_node_deferred_init(&d);
 	/* Drop node */
 	drop_nh = ((uint32_t)RTE_NODE_IP4_LOOKUP_NEXT_PKT_DROP) << 16;
 
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	if (n_left_from >= 4) {
@@ -40,8 +36,7 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 						sizeof(struct rte_ether_hdr)));
 	}
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	while (n_left_from >= 4) {
 		/* Prefetch next-next mbufs */
 		if (likely(n_left_from > 11)) {
@@ -133,64 +128,11 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 		node_mbuf_priv1(mbuf3, dyn)->nh = dst.u32[3] & 0xFFFF;
 		next3 = (dst.u32[3] >> 16);
 
-		/* Enqueue four to next node */
-		rte_edge_t fix_spec =
-			(next_index ^ next0) | (next_index ^ next1) |
-			(next_index ^ next2) | (next_index ^ next3);
-
-		if (unlikely(fix_spec)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* Next0 */
-			if (next_index == next0) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next0,
-						    from[0]);
-			}
-
-			/* Next1 */
-			if (next_index == next1) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next1,
-						    from[1]);
-			}
-
-			/* Next2 */
-			if (next_index == next2) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next2,
-						    from[2]);
-			}
-
-			/* Next3 */
-			if (next_index == next3) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next3,
-						    from[3]);
-			}
-
-			from += 4;
-
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		rte_node_deferred_enqueue(graph, node, &d, next1, i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, next2, i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, next3, i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -216,32 +158,11 @@ ip4_lookup_node_process_vec(struct rte_graph *graph, struct rte_node *node,
 		node_mbuf_priv1(mbuf0, dyn)->nh = next_hop & 0xFFFF;
 		next0 = (next_hop >> 16);
 
-		if (unlikely(next_index ^ next0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-
-	held += last_spec;
-	/* Copy things successfully speculated till now */
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip4_rewrite.c b/lib/node/ip4_rewrite.c
index 37bc3a511fc7..a13331cb35b0 100644
--- a/lib/node/ip4_rewrite.c
+++ b/lib/node/ip4_rewrite.c
@@ -26,8 +26,6 @@ struct ip4_rewrite_node_ctx {
 	int mbuf_priv1_off;
 	/* Dynamic offset to feature arc field */
 	int arc_dyn_off;
-	/* Cached next index */
-	uint16_t next_index;
 	/* tx interface of last mbuf */
 	uint16_t last_tx_if;
 	/* Cached feature arc handle */
@@ -37,9 +35,6 @@ struct ip4_rewrite_node_ctx {
 static struct ip4_rewrite_node_main *ip4_rewrite_nm;
 static int port_to_next_index_diff = -1;
 
-#define IP4_REWRITE_NODE_LAST_NEXT(ctx) \
-	(((struct ip4_rewrite_node_ctx *)ctx)->next_index)
-
 #define IP4_REWRITE_NODE_PRIV1_OFF(ctx) \
 	(((struct ip4_rewrite_node_ctx *)ctx)->mbuf_priv1_off)
 
@@ -187,25 +182,23 @@ __ip4_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 			   const int dyn, const int feat_dyn, const int check_enabled_features,
 			   struct rte_graph_feature_arc *out_feature_arc)
 {
+	struct rte_node_deferred d;
 	rte_graph_feature_data_t feature_data = RTE_GRAPH_FEATURE_DATA_INVALID;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	struct ip4_rewrite_nh_header *nh = ip4_rewrite_nm->nh;
-	uint16_t next0, next1, next2, next3, next_index;
 	struct rte_ipv4_hdr *ip0, *ip1, *ip2, *ip3;
-	uint16_t n_left_from, held = 0, last_spec = 0;
+	rte_edge_t next0, next1, next2, next3;
 	uint16_t last_tx_if, last_next_index;
 	void *d0, *d1, *d2, *d3;
-	void **to_next, **from;
+	uint16_t n_left_from;
 	rte_xmm_t priv01;
 	rte_xmm_t priv23;
 	int i;
 
-	/* Speculative next as last next */
-	next_index = IP4_REWRITE_NODE_LAST_NEXT(node->ctx);
+	rte_node_deferred_init(&d);
 	rte_prefetch0(nh);
 
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	for (i = 0; i < 4 && i < n_left_from; i++)
@@ -233,8 +226,7 @@ __ip4_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 		last_next_index = UINT16_MAX;
 	}
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	/* Update Ethernet header of pkts */
 	while (n_left_from >= 4) {
 		if (likely(n_left_from > 7)) {
@@ -319,76 +311,11 @@ __ip4_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 						    &next0, &next1, &next2, &next3,
 						    &last_next_index, &feature_data, feat_dyn);
 
-		/* Enqueue four to next node */
-		rte_edge_t fix_spec =
-			((next_index == next0) && (next0 == next1) &&
-			 (next1 == next2) && (next2 == next3));
-
-		if (unlikely(fix_spec == 0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* next0 */
-			if (next_index == next0) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next0,
-						    from[0]);
-			}
-
-			/* next1 */
-			if (next_index == next1) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next1,
-						    from[1]);
-			}
-
-			/* next2 */
-			if (next_index == next2) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next2,
-						    from[2]);
-			}
-
-			/* next3 */
-			if (next_index == next3) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next3,
-						    from[3]);
-			}
-
-			from += 4;
-
-			/* Change speculation if last two are same */
-			if ((next_index != next3) && (next2 == next3)) {
-				/* Put the current speculated node */
-				rte_node_next_stream_put(graph, node,
-							 next_index, held);
-				held = 0;
-
-				/* Get next speculated stream */
-				next_index = next3;
-				to_next = rte_node_next_stream_get(
-					graph, node, next_index, nb_objs);
-			}
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		rte_node_deferred_enqueue(graph, node, &d, next1, i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, next2, i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, next3, i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -417,36 +344,14 @@ __ip4_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 						    mbuf0, &next0, &last_next_index,
 						    &feature_data, feat_dyn);
 
-		if (unlikely(next_index ^ next0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-	/* Save the last next used */
-	IP4_REWRITE_NODE_LAST_NEXT(node->ctx) = next_index;
-
 	if (check_enabled_features)
 		IP4_REWRITE_NODE_LAST_TX_IF(node->ctx) = last_tx_if;
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
@@ -515,8 +420,6 @@ ip4_rewrite_node_init(const struct rte_graph *graph, struct rte_node *node)
 			IP4_REWRITE_NODE_FEAT_OFF(node->ctx) =
 				rte_graph_feature_arc_get(feature_arc)->mbuf_dyn_offset;
 
-		/* By default, set cached next node to pkt_drop */
-		IP4_REWRITE_NODE_LAST_NEXT(node->ctx) = 0;
 		IP4_REWRITE_NODE_LAST_TX_IF(node->ctx) = 0;
 
 		init_once = true;
diff --git a/lib/node/ip6_lookup.c b/lib/node/ip6_lookup.c
index 83c0500c76ef..5d783f36305f 100644
--- a/lib/node/ip6_lookup.c
+++ b/lib/node/ip6_lookup.c
@@ -44,25 +44,20 @@ static uint16_t
 ip6_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 			void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	struct rte_lpm6 *lpm6 = IP6_LOOKUP_NODE_LPM(node->ctx);
 	const int dyn = IP6_LOOKUP_NODE_PRIV1_OFF(node->ctx);
 	struct rte_ipv6_hdr *ipv6_hdr;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
 	uint16_t n_left_from;
-	uint16_t held = 0;
 	uint32_t drop_nh;
 	int i, rc;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP6_LOOKUP_NEXT_REWRITE;
+	rte_node_deferred_init(&d);
 	/* Drop node */
 	drop_nh = ((uint32_t)RTE_NODE_IP6_LOOKUP_NEXT_PKT_DROP) << 16;
 
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	for (i = OBJS_PER_CLINE; i < RTE_GRAPH_BURST_SIZE; i += OBJS_PER_CLINE)
@@ -72,8 +67,7 @@ ip6_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 		rte_prefetch0(rte_pktmbuf_mtod_offset(pkts[i], void *,
 						sizeof(struct rte_ether_hdr)));
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	while (n_left_from >= 4) {
 		struct rte_ipv6_addr ip_batch[4];
 		int32_t next_hop[4];
@@ -154,59 +148,11 @@ ip6_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 		node_mbuf_priv1(mbuf3, dyn)->nh = (uint16_t)next_hop[3];
 		next[3] = (uint16_t)(next_hop[3] >> 16);
 
-		rte_edge_t fix_spec = ((next_index == next[0]) &&
-					(next_index == next[1]) &&
-					(next_index == next[2]) &&
-					(next_index == next[3]));
-
-		if (unlikely(fix_spec == 0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* Next0 */
-			if (next_index == next[0]) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next[0], from[0]);
-			}
-
-			/* Next1 */
-			if (next_index == next[1]) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next[1], from[1]);
-			}
-
-			/* Next2 */
-			if (next_index == next[2]) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next[2], from[2]);
-			}
-
-			/* Next3 */
-			if (next_index == next[3]) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next[3], from[3]);
-			}
-
-			from += 4;
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next[0], i);
+		rte_node_deferred_enqueue(graph, node, &d, next[1], i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, next[2], i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, next[3], i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -228,33 +174,13 @@ ip6_lookup_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 		next_hop = (rc == 0) ? next_hop : drop_nh;
 
 		node_mbuf_priv1(mbuf0, dyn)->nh = (uint16_t)next_hop;
-		next_hop = next_hop >> 16;
-		next0 = (uint16_t)next_hop;
+		next0 = (uint16_t)(next_hop >> 16);
 
-		if (unlikely(next_index ^ next0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip6_lookup_fib.c b/lib/node/ip6_lookup_fib.c
index 40c5c753dfac..e81cf500aaf3 100644
--- a/lib/node/ip6_lookup_fib.c
+++ b/lib/node/ip6_lookup_fib.c
@@ -44,6 +44,7 @@ static uint16_t
 ip6_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void **objs,
 			    uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	const int dyn = IP6_LOOKUP_FIB_NODE_PRIV1_OFF(node->ctx);
 	struct rte_fib6 *fib = IP6_LOOKUP_FIB_NODE(node->ctx);
@@ -51,24 +52,14 @@ ip6_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void
 	uint64_t next_hop[RTE_GRAPH_BURST_SIZE];
 	struct rte_ipv6_hdr *ipv6_hdr;
 	uint16_t lookup_err = 0;
-	void **to_next, **from;
-	uint16_t last_spec = 0;
-	rte_edge_t next_index;
 	uint16_t n_left_from;
-	uint16_t held = 0;
 	uint16_t next;
 	int i;
 
-	/* Speculative next */
-	next_index = RTE_NODE_IP6_LOOKUP_NEXT_REWRITE;
-
+	rte_node_deferred_init(&d);
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
-
 	for (i = 0; i < 4 && i < n_left_from; i++)
 		rte_prefetch0(rte_pktmbuf_mtod_offset(pkts[i], void *,
 					sizeof(struct rte_ether_hdr)));
@@ -155,35 +146,15 @@ ip6_lookup_fib_node_process(struct rte_graph *graph, struct rte_node *node, void
 		node_mbuf_priv1(mbuf0, dyn)->nh = (uint16_t)next_hop[i];
 		next = (uint16_t)(next_hop[i] >> 16);
 
-		if (unlikely(next_index ^ next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
-
 		if (unlikely(next_hop[i] == FIB6_DEFAULT_NH))
 			lookup_err += 1;
-	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
 
 	NODE_INCREMENT_XSTAT_ID(node, 0, lookup_err != 0, lookup_err);
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/ip6_rewrite.c b/lib/node/ip6_rewrite.c
index d5488e7fa3f0..f15b79957512 100644
--- a/lib/node/ip6_rewrite.c
+++ b/lib/node/ip6_rewrite.c
@@ -19,15 +19,10 @@
 struct ip6_rewrite_node_ctx {
 	/* Dynamic offset to mbuf priv1 */
 	int mbuf_priv1_off;
-	/* Cached next index */
-	uint16_t next_index;
 };
 
 static struct ip6_rewrite_node_main *ip6_rewrite_nm;
 
-#define IP6_REWRITE_NODE_LAST_NEXT(ctx) \
-	(((struct ip6_rewrite_node_ctx *)ctx)->next_index)
-
 #define IP6_REWRITE_NODE_PRIV1_OFF(ctx) \
 	(((struct ip6_rewrite_node_ctx *)ctx)->mbuf_priv1_off)
 
@@ -35,31 +30,28 @@ static uint16_t
 ip6_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 			 void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
 	struct ip6_rewrite_nh_header *nh = ip6_rewrite_nm->nh;
 	const int dyn = IP6_REWRITE_NODE_PRIV1_OFF(node->ctx);
-	uint16_t next0, next1, next2, next3, next_index;
-	uint16_t n_left_from, held = 0, last_spec = 0;
 	struct rte_ipv6_hdr *ip0, *ip1, *ip2, *ip3;
+	rte_edge_t next0, next1, next2, next3;
 	void *d0, *d1, *d2, *d3;
-	void **to_next, **from;
+	uint16_t n_left_from;
 	rte_xmm_t priv01;
 	rte_xmm_t priv23;
 	int i;
 
-	/* Speculative next as last next */
-	next_index = IP6_REWRITE_NODE_LAST_NEXT(node->ctx);
+	rte_node_deferred_init(&d);
 	rte_prefetch0(nh);
 
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	for (i = 0; i < 4 && i < n_left_from; i++)
 		rte_prefetch0(pkts[i]);
 
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	i = 0;
 	/* Update Ethernet header of pkts */
 	while (n_left_from >= 4) {
 		if (likely(n_left_from > 7)) {
@@ -123,76 +115,11 @@ ip6_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 					      sizeof(struct rte_ether_hdr));
 		ip3->hop_limits = priv23.u16[5] - 1;
 
-		/* Enqueue four packets to next node */
-		rte_edge_t fix_spec =
-			((next_index == next0) && (next0 == next1) &&
-			 (next1 == next2) && (next2 == next3));
-
-		if (unlikely(fix_spec == 0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* next0 */
-			if (next_index == next0) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next0,
-						    from[0]);
-			}
-
-			/* next1 */
-			if (next_index == next1) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next1,
-						    from[1]);
-			}
-
-			/* next2 */
-			if (next_index == next2) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next2,
-						    from[2]);
-			}
-
-			/* next3 */
-			if (next_index == next3) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node, next3,
-						    from[3]);
-			}
-
-			from += 4;
-
-			/* Change speculation if last two are same */
-			if ((next_index != next3) && (next2 == next3)) {
-				/* Put the current speculated node */
-				rte_node_next_stream_put(graph, node,
-							 next_index, held);
-				held = 0;
-
-				/* Get next speculated stream */
-				next_index = next3;
-				to_next = rte_node_next_stream_get(
-					graph, node, next_index, nb_objs);
-			}
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		rte_node_deferred_enqueue(graph, node, &d, next1, i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, next2, i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, next3, i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -210,33 +137,11 @@ ip6_rewrite_node_process(struct rte_graph *graph, struct rte_node *node,
 					      sizeof(struct rte_ether_hdr));
 		ip0->hop_limits = node_mbuf_priv1(mbuf0, dyn)->ttl - 1;
 
-		if (unlikely(next_index ^ next0)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next0, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next0, i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-	/* Save the last next used */
-	IP6_REWRITE_NODE_LAST_NEXT(node->ctx) = next_index;
-
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/pkt_cls.c b/lib/node/pkt_cls.c
index ca323ea5732f..f4f49a458cb9 100644
--- a/lib/node/pkt_cls.c
+++ b/lib/node/pkt_cls.c
@@ -7,7 +7,6 @@
 #include <rte_graph.h>
 #include <rte_graph_worker.h>
 
-#include "pkt_cls_priv.h"
 #include "node_private.h"
 #include "rte_node_pkt_cls_api.h"
 
@@ -46,16 +45,14 @@ static uint16_t
 pkt_cls_node_process(struct rte_graph *graph, struct rte_node *node,
 		     void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_mbuf *mbuf0, *mbuf1, *mbuf2, *mbuf3, **pkts;
-	uint8_t l0, l1, l2, l3, last_type;
-	uint16_t next_index, n_left_from;
-	uint16_t held = 0, last_spec = 0;
-	struct pkt_cls_node_ctx *ctx;
-	void **to_next, **from;
+	uint8_t l0, l1, l2, l3;
+	uint16_t n_left_from;
 	uint32_t i;
 
+	rte_node_deferred_init(&d);
 	pkts = (struct rte_mbuf **)objs;
-	from = objs;
 	n_left_from = nb_objs;
 
 	for (i = OBJS_PER_CLINE; i < RTE_GRAPH_BURST_SIZE; i += OBJS_PER_CLINE)
@@ -66,13 +63,7 @@ pkt_cls_node_process(struct rte_graph *graph, struct rte_node *node,
 		rte_prefetch0(pkts[i]);
 #endif
 
-	ctx = (struct pkt_cls_node_ctx *)node->ctx;
-	last_type = ctx->l2l3_type;
-	next_index = p_nxt[last_type];
-
-	/* Get stream for the speculated next node */
-	to_next = rte_node_next_stream_get(graph, node,
-					   next_index, nb_objs);
+	i = 0;
 	while (n_left_from >= 4) {
 #if RTE_GRAPH_BURST_SIZE > 64
 		if (likely(n_left_from > 7)) {
@@ -99,86 +90,11 @@ pkt_cls_node_process(struct rte_graph *graph, struct rte_node *node,
 		l3 = mbuf3->packet_type &
 			(RTE_PTYPE_L2_MASK | RTE_PTYPE_L3_MASK);
 
-		/* Check if they are destined to same
-		 * next node based on l2l3 packet type.
-		 */
-		uint8_t fix_spec = (last_type ^ l0) | (last_type ^ l1) |
-			(last_type ^ l2) | (last_type ^ l3);
-
-		if (unlikely(fix_spec)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from,
-				   last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			/* l0 */
-			if (p_nxt[l0] == next_index) {
-				to_next[0] = from[0];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    p_nxt[l0], from[0]);
-			}
-
-			/* l1 */
-			if (p_nxt[l1] == next_index) {
-				to_next[0] = from[1];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    p_nxt[l1], from[1]);
-			}
-
-			/* l2 */
-			if (p_nxt[l2] == next_index) {
-				to_next[0] = from[2];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    p_nxt[l2], from[2]);
-			}
-
-			/* l3 */
-			if (p_nxt[l3] == next_index) {
-				to_next[0] = from[3];
-				to_next++;
-				held++;
-			} else {
-				rte_node_enqueue_x1(graph, node,
-						    p_nxt[l3], from[3]);
-			}
-
-			/* Update speculated ptype */
-			if ((last_type != l3) && (l2 == l3) &&
-			    (next_index != p_nxt[l3])) {
-				/* Put the current stream for
-				 * speculated ltype.
-				 */
-				rte_node_next_stream_put(graph, node,
-							 next_index, held);
-
-				held = 0;
-
-				/* Get next stream for new ltype */
-				next_index = p_nxt[l3];
-				last_type = l3;
-				to_next = rte_node_next_stream_get(graph, node,
-								   next_index,
-								   nb_objs);
-			} else if (next_index == p_nxt[l3]) {
-				last_type = l3;
-			}
-
-			from += 4;
-		} else {
-			last_spec += 4;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, p_nxt[l0], i);
+		rte_node_deferred_enqueue(graph, node, &d, p_nxt[l1], i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, p_nxt[l2], i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, p_nxt[l3], i + 3);
+		i += 4;
 	}
 
 	while (n_left_from > 0) {
@@ -189,36 +105,12 @@ pkt_cls_node_process(struct rte_graph *graph, struct rte_node *node,
 
 		l0 = mbuf0->packet_type &
 			(RTE_PTYPE_L2_MASK | RTE_PTYPE_L3_MASK);
-		if (unlikely((l0 != last_type) &&
-			     (p_nxt[l0] != next_index))) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from,
-				   last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
 
-			rte_node_enqueue_x1(graph, node,
-					    p_nxt[l0], from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, p_nxt[l0], i);
+		i += 1;
 	}
 
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-
-	held += last_spec;
-	/* Copy things successfully speculated till now */
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-
-	ctx->l2l3_type = last_type;
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
diff --git a/lib/node/pkt_cls_priv.h b/lib/node/pkt_cls_priv.h
deleted file mode 100644
index 63c26cae2a31..000000000000
--- a/lib/node/pkt_cls_priv.h
+++ /dev/null
@@ -1,13 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright (C) 2020 Marvell.
- */
-#ifndef __INCLUDE_PKT_CLS_PRIV_H__
-#define __INCLUDE_PKT_CLS_PRIV_H__
-
-#include <rte_common.h>
-
-struct pkt_cls_node_ctx {
-	uint16_t l2l3_type;
-};
-
-#endif /* __INCLUDE_PKT_CLS_PRIV_H__ */
diff --git a/lib/node/udp4_input.c b/lib/node/udp4_input.c
index 5a74e28c8586..3e3efd2c969d 100644
--- a/lib/node/udp4_input.c
+++ b/lib/node/udp4_input.c
@@ -26,10 +26,6 @@
 #define UDP4_INPUT_NODE_HASH(ctx) \
 	(((struct udp4_input_node_ctx *)ctx)->hash)
 
-#define UDP4_INPUT_NODE_NEXT_INDEX(ctx) \
-	(((struct udp4_input_node_ctx *)ctx)->next_index)
-
-
 /* UDP4 input  global data struct */
 struct udp4_input_node_main {
 	struct rte_hash *hash_tbl[RTE_MAX_NUMA_NODES];
@@ -40,8 +36,6 @@ static struct udp4_input_node_main udp4_input_nm;
 struct udp4_input_node_ctx {
 	/* Socket's Hash table */
 	struct rte_hash *hash;
-	/* Cached next index */
-	uint16_t next_index;
 };
 
 struct flow_key {
@@ -154,22 +148,14 @@ static uint16_t
 udp4_input_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 			       void **objs, uint16_t nb_objs)
 {
+	struct rte_node_deferred d;
 	struct rte_hash *hash_tbl_handle = UDP4_INPUT_NODE_HASH(node->ctx);
-	rte_edge_t next_index, udplookup_node;
 	struct rte_udp_hdr *pkt_udp_hdr;
-	uint16_t last_spec = 0;
-	void **to_next, **from;
+	rte_edge_t udplookup_node, next;
 	struct rte_mbuf *mbuf;
-	uint16_t held = 0;
-	uint16_t next = 0;
 	int i, rc;
 
-	/* Speculative next */
-	next_index = UDP4_INPUT_NODE_NEXT_INDEX(node->ctx);
-
-	from = objs;
-
-	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+	rte_node_deferred_init(&d);
 	for (i = 0; i < nb_objs; i++) {
 		struct flow_key key_port;
 
@@ -185,31 +171,10 @@ udp4_input_node_process_scalar(struct rte_graph *graph, struct rte_node *node,
 		next = (rc < 0) ? RTE_NODE_UDP4_INPUT_NEXT_PKT_DROP
 				    : udplookup_node;
 
-		if (unlikely(next_index != next)) {
-			/* Copy things successfully speculated till now */
-			rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-			from += last_spec;
-			to_next += last_spec;
-			held += last_spec;
-			last_spec = 0;
-
-			rte_node_enqueue_x1(graph, node, next, from[0]);
-			from += 1;
-		} else {
-			last_spec += 1;
-		}
+		rte_node_deferred_enqueue(graph, node, &d, next, i);
 	}
-	/* !!! Home run !!! */
-	if (likely(last_spec == nb_objs)) {
-		rte_node_next_stream_move(graph, node, next_index);
-		return nb_objs;
-	}
-	held += last_spec;
-	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
-	rte_node_next_stream_put(graph, node, next_index, held);
-	/* Save the last next used */
-	UDP4_INPUT_NODE_NEXT_INDEX(node->ctx) = next;
 
+	rte_node_deferred_flush(graph, node, &d);
 	return nb_objs;
 }
 
-- 
2.56.1


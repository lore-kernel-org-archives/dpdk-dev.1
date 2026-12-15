Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5D8606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E78bNdr2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2308640220;
	Tue, 15 Dec 2026 11:44:18 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 14B9840205
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:44:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797331455;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4uOuLzTE1klrxfIhfd0OuapqFqgLa7Y4ykxbTrav8R8=;
 b=E78bNdr2+Wmwie0eNZcIexc+fo0QqWFEry3RUs7aSHSorZivdnW4+nSOp/n5DMCob/SipW
 dmZKXjqbcLd4U5kCD/DZLvIWQs6LHt7IXEMvhOUYsG5gP5CsdEvSwwIIe5tuudrpp5i9kA
 8r63hZf1SLwmDmltAFMCmZgvexMFVO0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-631-Rt6dPevoNyeDaD6puBdDsw-1; Tue,
 15 Dec 2026 10:44:11 +0000
X-MC-Unique: Rt6dPevoNyeDaD6puBdDsw-1
X-Mimecast-MFC-AGG-ID: Rt6dPevoNyeDaD6puBdDsw_1797331450
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 145561956059; Tue, 15 Dec 2026 10:44:10 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9FA7C30010F6; Tue, 15 Dec 2026 10:44:08 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Jerin Jacob <jerinj@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>
Subject: [PATCH dpdk v2 4/4] test/graph: add per-object enqueue performance
 tests
Date: Tue, 15 Dec 2026 11:43:43 +0100
Message-ID: <20261215104338.1057683-10-rjarry@redhat.com>
In-Reply-To: <20261215104338.1057683-6-rjarry@redhat.com>
References: <20260205092630.100488-6-rjarry@redhat.com>
 <20261215104338.1057683-6-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3OzUX-GE3NM9beUzY0-fA6OIsImejdFdDN3Cya-iZUQ_1797331450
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

The existing perf tests split the objects of each worker into
proportional blocks per next node. They only exercise home run and
bulk copies, and cannot show how an enqueue strategy behaves when
consecutive objects go to different edges.

Add worker nodes that pick the next edge of each object from a fixed
sequence, implemented three ways: rte_node_enqueue_x1() for every
object, the legacy speculation pattern, and the deferred enqueue API.
Run them on home run, tree and fan-out topologies, with the edge
changing on every object or every 8 objects.

Median cycles per object on an isolated core:

  topology               enqueue_x1   speculation   deferred
  home run                    49.90          8.95       7.57
  home run, multi sink        44.79         16.83      12.59
  tree                        32.23         31.79      25.94
  tree, runs of 8             48.55         25.24      13.71
  fanout 4                     5.17          8.45       7.18
  fanout 4, runs of 8          9.91          8.39       3.27
  fanout 6                     7.02          8.49       8.25

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2:
    
    * new patch.

 app/test/test_graph_perf.c | 340 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 338 insertions(+), 2 deletions(-)

diff --git a/app/test/test_graph_perf.c b/app/test/test_graph_perf.c
index 8801714453db..a551c970474a 100644
--- a/app/test/test_graph_perf.c
+++ b/app/test/test_graph_perf.c
@@ -32,6 +32,9 @@ test_graph_perf_func(void)
 #define TEST_GRAPH_SRC_NAME	     "test_graph_perf_source"
 #define TEST_GRAPH_SRC_BRST_ONE_NAME "test_graph_perf_source_one"
 #define TEST_GRAPH_WRK_NAME	     "test_graph_perf_worker"
+#define TEST_GRAPH_WRK_SPEC_NAME     "test_graph_perf_worker_spec"
+#define TEST_GRAPH_WRK_NAIVE_NAME    "test_graph_perf_worker_naive"
+#define TEST_GRAPH_WRK_DEFERRED_NAME "test_graph_perf_worker_deferred"
 #define TEST_GRAPH_SNK_NAME	     "test_graph_perf_sink"
 
 #define SOURCES(map)	     RTE_DIM(map)
@@ -41,11 +44,16 @@ test_graph_perf_func(void)
 
 #define MAX_EDGES_PER_NODE 7
 
+/* Length of the per node interleaved edge sequence (power of 2). */
+#define TEST_SEQ_SZ 128
+
 struct test_node_data {
 	uint8_t node_id;
 	uint8_t is_sink;
 	uint8_t next_nodes[MAX_EDGES_PER_NODE];
 	uint8_t next_percentage[MAX_EDGES_PER_NODE];
+	/* Next edge of each object, interleaved according to percentages. */
+	uint8_t edge_seq[TEST_SEQ_SZ];
 };
 
 struct test_graph_perf {
@@ -59,6 +67,11 @@ struct graph_lcore_data {
 	rte_graph_t graph_id;
 };
 
+/* Worker node cloned by graph_init(), reset to default in graph_fini(). */
+static const char *test_wrk_name = TEST_GRAPH_WRK_NAME;
+/* Consecutive objects sent to the same edge, reset to 1 in graph_fini(). */
+static uint16_t test_seq_run = 1;
+
 static struct test_node_data *
 graph_get_node_data(struct test_graph_perf *graph_data, rte_node_t id)
 {
@@ -225,6 +238,200 @@ static struct rte_node_register test_graph_perf_worker = {
 
 RTE_NODE_REGISTER(test_graph_perf_worker);
 
+/*
+ * Build a sequence of next edges where objects are spread over the edges
+ * according to their percentages, but interleaved instead of contiguous.
+ */
+static int
+test_node_seq_ctx_init(const struct rte_graph *graph, struct rte_node *node)
+{
+	struct test_graph_perf *graph_data;
+	struct test_node_data *node_data;
+	const struct rte_memzone *mz;
+	uint16_t h, cum;
+	uint8_t e;
+	int i;
+
+	RTE_SET_USED(graph);
+
+	mz = rte_memzone_lookup(TEST_GRAPH_PERF_MZ);
+	if (mz == NULL)
+		return -ENOMEM;
+	graph_data = mz->addr;
+	node_data = graph_get_node_data(graph_data, node->id);
+	if (node_data == NULL)
+		return -ENOENT;
+
+	for (i = 0; i < TEST_SEQ_SZ; i++) {
+		/* 37 is odd, i * 37 mod TEST_SEQ_SZ is a permutation */
+		h = (((i / test_seq_run) * 37) & (TEST_SEQ_SZ - 1)) * 100 /
+			TEST_SEQ_SZ;
+		e = 0;
+		cum = node_data->next_percentage[0];
+		while (h >= cum && e < node->nb_edges - 1)
+			cum += node_data->next_percentage[++e];
+		node_data->edge_seq[i] = e;
+	}
+	node->ctx_ptr = node_data->edge_seq;
+	/* Speculated next edge for the spec worker */
+	node->ctx[8] = 0;
+
+	return 0;
+}
+
+#define SEQ(seq, i) ((seq)[(i) & (TEST_SEQ_SZ - 1)])
+
+/*
+ * Worker node using the speculative enqueue pattern that built-in nodes
+ * used before the deferred enqueue API.
+ */
+static uint16_t
+test_perf_node_worker_spec(struct rte_graph *graph, struct rte_node *node,
+			   void **objs, uint16_t nb_objs)
+{
+	const uint8_t *seq = node->ctx_ptr;
+	uint16_t held = 0, last_spec = 0;
+	rte_edge_t next_index, n[4];
+	void **to_next, **from;
+	uint16_t i, k;
+
+	next_index = node->ctx[8];
+	from = objs;
+	to_next = rte_node_next_stream_get(graph, node, next_index, nb_objs);
+
+	for (i = 0; i + 4 <= nb_objs; i += 4) {
+		for (k = 0; k < 4; k++)
+			n[k] = SEQ(seq, i + k);
+
+		if (likely(next_index == n[0] && n[0] == n[1] &&
+			   n[1] == n[2] && n[2] == n[3])) {
+			last_spec += 4;
+			continue;
+		}
+
+		/* Copy things successfully speculated till now */
+		rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
+		from += last_spec;
+		to_next += last_spec;
+		held += last_spec;
+		last_spec = 0;
+
+		for (k = 0; k < 4; k++) {
+			if (next_index == n[k]) {
+				*to_next++ = from[k];
+				held++;
+			} else {
+				rte_node_enqueue_x1(graph, node, n[k], from[k]);
+			}
+		}
+		from += 4;
+
+		/* Change speculation if last two are same */
+		if (next_index != n[3] && n[2] == n[3]) {
+			rte_node_next_stream_put(graph, node, next_index, held);
+			held = 0;
+			next_index = n[3];
+			to_next = rte_node_next_stream_get(graph, node,
+							   next_index, nb_objs);
+		}
+	}
+
+	for (; i < nb_objs; i++) {
+		n[0] = SEQ(seq, i);
+		if (likely(next_index == n[0])) {
+			last_spec++;
+			continue;
+		}
+		rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
+		from += last_spec;
+		to_next += last_spec;
+		held += last_spec;
+		last_spec = 0;
+
+		rte_node_enqueue_x1(graph, node, n[0], from[0]);
+		from++;
+	}
+
+	/* Home run */
+	if (likely(last_spec == nb_objs)) {
+		rte_node_next_stream_move(graph, node, next_index);
+		return nb_objs;
+	}
+
+	held += last_spec;
+	rte_memcpy(to_next, from, last_spec * sizeof(from[0]));
+	rte_node_next_stream_put(graph, node, next_index, held);
+	node->ctx[8] = next_index;
+
+	return nb_objs;
+}
+
+static struct rte_node_register test_graph_perf_worker_spec = {
+	.name = TEST_GRAPH_WRK_SPEC_NAME,
+	.process = test_perf_node_worker_spec,
+	.init = test_node_seq_ctx_init,
+};
+
+RTE_NODE_REGISTER(test_graph_perf_worker_spec);
+
+/* Worker node enqueuing every object with rte_node_enqueue_x1(). */
+static uint16_t
+test_perf_node_worker_naive(struct rte_graph *graph, struct rte_node *node,
+			    void **objs, uint16_t nb_objs)
+{
+	const uint8_t *seq = node->ctx_ptr;
+	uint16_t i;
+
+	for (i = 0; i < nb_objs; i++)
+		rte_node_enqueue_x1(graph, node, SEQ(seq, i), objs[i]);
+
+	return nb_objs;
+}
+
+static struct rte_node_register test_graph_perf_worker_naive = {
+	.name = TEST_GRAPH_WRK_NAIVE_NAME,
+	.process = test_perf_node_worker_naive,
+	.init = test_node_seq_ctx_init,
+};
+
+RTE_NODE_REGISTER(test_graph_perf_worker_naive);
+
+/* Worker node using rte_node_deferred_enqueue(). */
+static uint16_t
+test_perf_node_worker_deferred(struct rte_graph *graph, struct rte_node *node,
+			     void **objs, uint16_t nb_objs)
+{
+	const uint8_t *seq = node->ctx_ptr;
+	struct rte_node_deferred d;
+	uint16_t i;
+
+	RTE_SET_USED(objs);
+
+	rte_node_deferred_init(&d);
+	for (i = 0; i + 4 <= nb_objs; i += 4) {
+		rte_node_deferred_enqueue(graph, node, &d, SEQ(seq, i), i);
+		rte_node_deferred_enqueue(graph, node, &d, SEQ(seq, i + 1),
+					  i + 1);
+		rte_node_deferred_enqueue(graph, node, &d, SEQ(seq, i + 2),
+					  i + 2);
+		rte_node_deferred_enqueue(graph, node, &d, SEQ(seq, i + 3),
+					  i + 3);
+	}
+	for (; i < nb_objs; i++)
+		rte_node_deferred_enqueue(graph, node, &d, SEQ(seq, i), i);
+	rte_node_deferred_flush(graph, node, &d);
+
+	return nb_objs;
+}
+
+static struct rte_node_register test_graph_perf_worker_deferred = {
+	.name = TEST_GRAPH_WRK_DEFERRED_NAME,
+	.process = test_perf_node_worker_deferred,
+	.init = test_node_seq_ctx_init,
+};
+
+RTE_NODE_REGISTER(test_graph_perf_worker_deferred);
+
 /* Last node in graph a.k.a sink node */
 static uint16_t
 test_perf_node_sink(struct rte_graph *graph, struct rte_node *node, void **objs,
@@ -398,8 +605,7 @@ graph_init(const char *gname, uint8_t nb_srcs, uint8_t nb_sinks,
 
 			/* Clone a worker node */
 			snprintf(nname, sizeof(nname), "%d-%d", i, j);
-			node_map[i][j] =
-				graph_node_get(TEST_GRAPH_WRK_NAME, nname);
+			node_map[i][j] = graph_node_get(test_wrk_name, nname);
 			if (node_map[i][j] == RTE_NODE_ID_INVALID) {
 				printf("Failed to create node[%s]\n", nname);
 				graph_data->nb_nodes++;
@@ -683,6 +889,8 @@ graph_fini(void)
 	rte_graph_destroy(graph_data->graph_id);
 	free(graph_data->node_data);
 	rte_memzone_free(rte_memzone_lookup(TEST_GRAPH_PERF_MZ));
+	test_wrk_name = TEST_GRAPH_WRK_NAME;
+	test_seq_run = 1;
 }
 
 static int
@@ -979,6 +1187,96 @@ graph_init_parallel_tree(void)
 			  snk_map, edge_map, 0);
 }
 
+/* Graph Topology
+ * nodes per stage:	1
+ * stages:		1
+ * src:			1
+ * sink:		4
+ */
+static inline int
+graph_init_fanout4(void)
+{
+	uint8_t edge_map[][1][1] = { { {100} } };
+	uint8_t src_map[][1] = { {100} };
+	uint8_t snk_map[][4] = { {25, 25, 25, 25} };
+
+	return graph_init("graph_fanout", SOURCES(src_map), SINKS(snk_map),
+			  STAGES(edge_map), NODES_PER_STAGE(edge_map), src_map,
+			  snk_map, edge_map, 0);
+}
+
+/* Graph Topology
+ * nodes per stage:	1
+ * stages:		1
+ * src:			1
+ * sink:		6 (more than RTE_NODE_STREAM_SLOTS_MAX)
+ */
+static inline int
+graph_init_fanout6(void)
+{
+	uint8_t edge_map[][1][1] = { { {100} } };
+	uint8_t src_map[][1] = { {100} };
+	uint8_t snk_map[][6] = { {16, 16, 17, 17, 17, 17} };
+
+	return graph_init("graph_fanout", SOURCES(src_map), SINKS(snk_map),
+			  STAGES(edge_map), NODES_PER_STAGE(edge_map), src_map,
+			  snk_map, edge_map, 0);
+}
+
+/* Same as fanout4/tree with runs of 8 objects to the same edge. */
+static inline int
+graph_init_fanout4_r8(void)
+{
+	test_seq_run = 8;
+	return graph_init_fanout4();
+}
+
+static inline int
+graph_init_tree_r8(void)
+{
+	test_seq_run = 8;
+	return graph_init_tree();
+}
+
+/*
+ * Same topology as graph_init_<topo>() with workers cloned from <wrk>.
+ * These workers send objects interleaved across their edges.
+ */
+#define GRAPH_PERF_WRK_CASE(topo, wrk, name) \
+static int \
+graph_init_##topo##_##wrk(void) \
+{ \
+	test_wrk_name = name; \
+	return graph_init_##topo(); \
+} \
+static int \
+graph_##topo##_##wrk(void) \
+{ \
+	return measure_perf(); \
+}
+
+GRAPH_PERF_WRK_CASE(hr, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(hr, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(hr, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(hr_multi_snk, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(hr_multi_snk, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(hr_multi_snk, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(tree, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(tree, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(tree, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(tree_r8, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(tree_r8, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(tree_r8, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(fanout4, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(fanout4, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(fanout4, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(fanout4_r8, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(fanout4_r8, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(fanout4_r8, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+GRAPH_PERF_WRK_CASE(fanout6, naive, TEST_GRAPH_WRK_NAIVE_NAME)
+GRAPH_PERF_WRK_CASE(fanout6, spec, TEST_GRAPH_WRK_SPEC_NAME)
+GRAPH_PERF_WRK_CASE(fanout6, deferred, TEST_GRAPH_WRK_DEFERRED_NAME)
+
 /** Graph Creation cheat sheet
  *  edge_map -> dictates graph flow from worker stage 0 to worker stage n-1.
  *  src_map  -> dictates source nodes enqueue percentage to worker stage 0.
@@ -1189,6 +1487,44 @@ static struct unit_test_suite graph_perf_testsuite = {
 			     graph_parallel_tree_5s_4n_4src_4snk),
 		TEST_CASE_ST(graph_init_diamond, graph_fini,
 			     graph_diamond_1src_1snk),
+		TEST_CASE_ST(graph_init_hr_naive, graph_fini, graph_hr_naive),
+		TEST_CASE_ST(graph_init_hr_spec, graph_fini, graph_hr_spec),
+		TEST_CASE_ST(graph_init_hr_deferred, graph_fini, graph_hr_deferred),
+		TEST_CASE_ST(graph_init_hr_multi_snk_naive, graph_fini,
+			     graph_hr_multi_snk_naive),
+		TEST_CASE_ST(graph_init_hr_multi_snk_spec, graph_fini,
+			     graph_hr_multi_snk_spec),
+		TEST_CASE_ST(graph_init_hr_multi_snk_deferred, graph_fini,
+			     graph_hr_multi_snk_deferred),
+		TEST_CASE_ST(graph_init_tree_naive, graph_fini,
+			     graph_tree_naive),
+		TEST_CASE_ST(graph_init_tree_spec, graph_fini, graph_tree_spec),
+		TEST_CASE_ST(graph_init_tree_deferred, graph_fini,
+			     graph_tree_deferred),
+		TEST_CASE_ST(graph_init_tree_r8_naive, graph_fini,
+			     graph_tree_r8_naive),
+		TEST_CASE_ST(graph_init_tree_r8_spec, graph_fini,
+			     graph_tree_r8_spec),
+		TEST_CASE_ST(graph_init_tree_r8_deferred, graph_fini,
+			     graph_tree_r8_deferred),
+		TEST_CASE_ST(graph_init_fanout4_naive, graph_fini,
+			     graph_fanout4_naive),
+		TEST_CASE_ST(graph_init_fanout4_spec, graph_fini,
+			     graph_fanout4_spec),
+		TEST_CASE_ST(graph_init_fanout4_deferred, graph_fini,
+			     graph_fanout4_deferred),
+		TEST_CASE_ST(graph_init_fanout4_r8_naive, graph_fini,
+			     graph_fanout4_r8_naive),
+		TEST_CASE_ST(graph_init_fanout4_r8_spec, graph_fini,
+			     graph_fanout4_r8_spec),
+		TEST_CASE_ST(graph_init_fanout4_r8_deferred, graph_fini,
+			     graph_fanout4_r8_deferred),
+		TEST_CASE_ST(graph_init_fanout6_naive, graph_fini,
+			     graph_fanout6_naive),
+		TEST_CASE_ST(graph_init_fanout6_spec, graph_fini,
+			     graph_fanout6_spec),
+		TEST_CASE_ST(graph_init_fanout6_deferred, graph_fini,
+			     graph_fanout6_deferred),
 		TEST_CASES_END(), /**< NULL terminate unit test array */
 	},
 };
-- 
2.56.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCCC606A33F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VQlyU4GE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8FBC7401D0;
	Tue, 15 Dec 2026 11:44:08 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id C9DB0401CD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:44:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797331445;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jV56Uwj8L2oauctK5M7lSafjRhsqnyGjlj1gWWolI2g=;
 b=VQlyU4GEChF7El/gZ7ceA8XKbkwiFKU/XTvld1crsYt7Nu8pew7DXgqlsjcCu7o3Mm/gEG
 nBwxiPKwap8PTm3lk9bW52LENEf6rtrmk5EzeYJyE5lIrR2jfMcfR3v/YwWAeiP0FsaXe2
 DDCztN6QZWlQMwS5Y5TU/1srZ/DENVE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-3-Sp1i1QsBOn2KWZ1pxP7ueA-1; Tue,
 15 Dec 2026 10:44:03 +0000
X-MC-Unique: Sp1i1QsBOn2KWZ1pxP7ueA-1
X-Mimecast-MFC-AGG-ID: Sp1i1QsBOn2KWZ1pxP7ueA_1797331442
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 510BA18004FF; Tue, 15 Dec 2026 10:44:02 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C886B3001076; Tue, 15 Dec 2026 10:44:00 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Jerin Jacob <jerinj@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>
Subject: [PATCH dpdk v2 1/4] graph: enqueue runs of objects in bulk to next
 nodes
Date: Tue, 15 Dec 2026 11:43:40 +0100
Message-ID: <20261215104338.1057683-7-rjarry@redhat.com>
In-Reply-To: <20261215104338.1057683-6-rjarry@redhat.com>
References: <20260205092630.100488-6-rjarry@redhat.com>
 <20261215104338.1057683-6-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SbJbS9QXLSmZtC0gBlMbOHcV_YIDP_99ihG7Oo7hCEM_1797331442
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

rte_node_enqueue_next() enqueues objects one by one with
rte_node_enqueue_x1(), which touches the next node for every object.
Track runs of consecutive objects going to the same edge and enqueue
each run with rte_node_enqueue() instead.

When all objects go to the same edge and form the node's whole stream
(objs == node->objs and nb_objs == node->idx), move the stream with
rte_node_next_stream_move(), which swaps pointers instead of copying.
Any other input, including part of the stream, is copied.

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2:
    
    * fixed out-of-bounds read of nexts[0] when nb_objs is 0 (reported by
      Stephen).
    * only move the stream when nb_objs == node->idx. In v1, passing part of
      the node's own stream moved all node->idx objects, including the ones
      past nb_objs.
    * added test_enqueue_next in graph_autotest. It covers an empty call,
      mixed runs, part of the stream and the whole stream, and fails if
      either fix is reverted.
    * reworded the title: check-git-log rejects function names in headlines.

 app/test/test_graph.c               | 63 +++++++++++++++++++++++++++++
 lib/graph/rte_graph_worker_common.h | 19 ++++++++-
 2 files changed, 80 insertions(+), 2 deletions(-)

diff --git a/app/test/test_graph.c b/app/test/test_graph.c
index 042fc9d3a2e7..a7922d1ad97f 100644
--- a/app/test/test_graph.c
+++ b/app/test/test_graph.c
@@ -1062,6 +1062,68 @@ test_print_stats(void)
 	return 0;
 }
 
+static int
+enqueue_next_check(struct rte_node *dst, const uintptr_t *expect, uint16_t n)
+{
+	uint16_t i;
+
+	TEST_ASSERT_EQUAL(dst->idx, n, "expected %u objs, got %u", n, dst->idx);
+	for (i = 0; i < n; i++)
+		TEST_ASSERT_EQUAL((uintptr_t)dst->objs[i], expect[i],
+				  "obj %u: expected %" PRIuPTR, i, expect[i]);
+	dst->idx = 0;
+	return 0;
+}
+
+static int
+test_enqueue_next(void)
+{
+	static const uintptr_t mixed0[] = {1, 2, 6, 7, 8};
+	static const uintptr_t mixed1[] = {3, 4, 5};
+	static const uintptr_t all[] = {1, 2, 3, 4, 5, 6, 7, 8};
+	rte_edge_t nexts[] = {0, 0, 1, 1, 1, 0, 0, 0};
+	struct rte_node *src, *dst0, *dst1;
+	struct rte_graph *graph;
+	void **src_objs;
+	uint16_t i;
+
+	graph = rte_graph_lookup("worker0");
+	TEST_ASSERT_NOT_NULL(graph, "graph worker0 not found");
+	src = rte_graph_node_get_by_name("worker0", "test_node00");
+	TEST_ASSERT_NOT_NULL(src, "node test_node00 not found");
+	dst0 = __rte_node_next_node_get(src, 0);
+	dst1 = __rte_node_next_node_get(src, 1);
+	TEST_ASSERT(dst0->idx == 0 && dst1->idx == 0, "next nodes not empty");
+
+	for (i = 0; i < RTE_DIM(all); i++)
+		src->objs[i] = (void *)all[i];
+	src->idx = RTE_DIM(all);
+	src_objs = src->objs;
+
+	/* No objects: nothing must be enqueued. */
+	rte_node_enqueue_next(graph, src, nexts, src->objs, 0);
+	TEST_ASSERT(dst0->idx == 0 && dst1->idx == 0, "enqueued from empty array");
+
+	/* Runs to different edges. */
+	rte_node_enqueue_next(graph, src, nexts, src->objs, RTE_DIM(all));
+	TEST_ASSERT_SUCCESS(enqueue_next_check(dst0, mixed0, RTE_DIM(mixed0)), "mixed edge 0");
+	TEST_ASSERT_SUCCESS(enqueue_next_check(dst1, mixed1, RTE_DIM(mixed1)), "mixed edge 1");
+
+	/* Same edge for part of the stream: objects past nb_objs stay. */
+	memset(nexts, 0, sizeof(nexts));
+	rte_node_enqueue_next(graph, src, nexts, src->objs, 4);
+	TEST_ASSERT(src->objs == src_objs, "partial stream was moved");
+	TEST_ASSERT_SUCCESS(enqueue_next_check(dst0, all, 4), "partial");
+
+	/* Same edge for the whole stream: moved without copy. */
+	rte_node_enqueue_next(graph, src, nexts, src->objs, RTE_DIM(all));
+	TEST_ASSERT(dst0->objs == src_objs, "whole stream was not moved");
+	TEST_ASSERT_SUCCESS(enqueue_next_check(dst0, all, RTE_DIM(all)), "whole");
+	src->idx = 0;
+
+	return TEST_SUCCESS;
+}
+
 static int
 graph_setup(void)
 {
@@ -1140,6 +1202,7 @@ static struct unit_test_suite graph_testsuite = {
 		TEST_CASE(test_graph_lookup_functions),
 		TEST_CASE(test_graph_walk),
 		TEST_CASE(test_print_stats),
+		TEST_CASE(test_enqueue_next),
 		TEST_CASES_END(), /**< NULL terminate unit test array */
 	},
 };
diff --git a/lib/graph/rte_graph_worker_common.h b/lib/graph/rte_graph_worker_common.h
index 7a7da1c34f7e..9e03b54cb380 100644
--- a/lib/graph/rte_graph_worker_common.h
+++ b/lib/graph/rte_graph_worker_common.h
@@ -503,10 +503,25 @@ static inline void
 rte_node_enqueue_next(struct rte_graph *graph, struct rte_node *node,
 		      rte_edge_t *nexts, void **objs, uint16_t nb_objs)
 {
+	uint16_t run_start = 0;
+	rte_edge_t last;
 	uint16_t i;
 
-	for (i = 0; i < nb_objs; i++)
-		rte_node_enqueue_x1(graph, node, nexts[i], objs[i]);
+	if (nb_objs == 0)
+		return;
+
+	last = nexts[0];
+	for (i = 1; i < nb_objs; i++) {
+		if (nexts[i] != last) {
+			rte_node_enqueue(graph, node, last, &objs[run_start], i - run_start);
+			run_start = i;
+			last = nexts[i];
+		}
+	}
+	if (run_start == 0 && objs == node->objs && nb_objs == node->idx)
+		rte_node_next_stream_move(graph, node, last);
+	else
+		rte_node_enqueue(graph, node, last, &objs[run_start], nb_objs - run_start);
 }
 
 /**
-- 
2.56.1


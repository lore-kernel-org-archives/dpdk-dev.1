Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32877606A321
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RNM9+3G0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A433A401F3;
	Tue, 15 Dec 2026 11:44:12 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id D2339401F1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:44:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797331449;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BsIN9WyFIc7RDNw6ZMhBu/ENmAlCzku3JpW2UjExVFk=;
 b=RNM9+3G0zJ8904MmZ2ysPLNt0rYuKtXkcnBn2hcysTXM1FBT3MzCjx/Fmcd/hdoQaywVTT
 Hr2maW6wKT4T6/3mOld5cWqf2hesmOAWmVs3PAQGCuahJlU5w1WAVcC02vC/bp20RasVYk
 HE8bAq1PzE9wYei/tLTwCuqs4nBSZAw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-563-Ty1E3GP-P2mu0kY64JCMLQ-1; Tue,
 15 Dec 2026 10:44:05 +0000
X-MC-Unique: Ty1E3GP-P2mu0kY64JCMLQ-1
X-Mimecast-MFC-AGG-ID: Ty1E3GP-P2mu0kY64JCMLQ_1797331444
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 65FC91800359; Tue, 15 Dec 2026 10:44:04 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D3F2930010F6; Tue, 15 Dec 2026 10:44:02 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Jerin Jacob <jerinj@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>
Subject: [PATCH dpdk v2 2/4] graph: add deferred enqueue API for batch
 processing
Date: Tue, 15 Dec 2026 11:43:41 +0100
Message-ID: <20261215104338.1057683-8-rjarry@redhat.com>
In-Reply-To: <20261215104338.1057683-6-rjarry@redhat.com>
References: <20260205092630.100488-6-rjarry@redhat.com>
 <20261215104338.1057683-6-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: M2EWIAynvi9W6KfbQeUKEwcsLEf8ja75d4ArhZg8c00_1797331444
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

Nodes that pick a next edge per object either enqueue objects one by
one, or implement speculation by hand (to_next, held, last_spec,
memcpy) to keep the zero-copy home run when all objects go to the same
edge. That speculation code is long, duplicated in every node and easy
to get wrong.

Add rte_node_deferred_enqueue(), which tracks runs of consecutive
objects going to the same edge and enqueues each run in bulk when the
edge changes. rte_node_deferred_flush() enqueues the last run, or moves
the whole stream with rte_node_next_stream_move() when all objects go
to the same edge. Runs of a single object use rte_node_enqueue_x1() to
avoid the bulk copy setup.

Keep the state in a small struct on the process function stack rather
than in struct rte_node. This leaves the node layout and
__rte_node_process() untouched, lets the compiler keep the state in
registers, and makes the flush explicit in the caller.

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2:
    
    * changed the approach: the deferred state is no longer stored in struct
      rte_node and flushed by __rte_node_process(). It lives in a struct
      rte_node_deferred on the process function stack, set up with
      rte_node_deferred_init() and flushed explicitly with
      rte_node_deferred_flush().
      This fixes the flush firing on nodes that do not use the API (reported
      by Stephen), leaves struct rte_node and its ABI untouched, and lets
      the compiler keep the state in registers. The cross-invocation
      speculation of v1 is gone. It is not needed: the first object of each
      call starts the run, so nothing is ever mispredicted.
    * renamed rte_node_enqueue_deferred() to rte_node_deferred_enqueue() to
      group the three functions under one prefix.
    * runs of a single object use rte_node_enqueue_x1() instead of a bulk
      rte_node_enqueue(). This cuts the cost of per-object interleaving by
      about 20% in graph_perf_autotest.
    * marked the functions __rte_experimental (reported by Stephen).
    * documented that every object must be accounted for exactly once, by
      increasing index, and not enqueued with any other function, since the
      flush relies on node->idx (reported by Stephen). No RTE_ASSERT: it
      would need extra state to detect other enqueue calls.
    * added a prog guide section and a release note entry.
    * did not add an x4 variant (requested by Pavan). A wrapper making the
      same four calls is 8 to 40% slower than four separate calls in
      graph_perf_autotest, and a version with a single combined check for
      the fast path is 22 to 52% slower. The four calls are kept.
    * did not mark the edge change unlikely(). It speeds up pure home runs
      by 6% but slows down interleaved traffic by up to 21%.
    * use plain inline instead of __rte_always_inline (checkpatch). GCC
      still inlines the three functions at every call site.

 doc/guides/prog_guide/graph_lib.rst    |  21 +++++
 doc/guides/rel_notes/release_27_03.rst |   7 ++
 lib/graph/rte_graph_worker_common.h    | 111 +++++++++++++++++++++++++
 3 files changed, 139 insertions(+)

diff --git a/doc/guides/prog_guide/graph_lib.rst b/doc/guides/prog_guide/graph_lib.rst
index 814553c123d4..e9dce833327c 100644
--- a/doc/guides/prog_guide/graph_lib.rst
+++ b/doc/guides/prog_guide/graph_lib.rst
@@ -386,6 +386,27 @@ Example of intermediate node implementation with home run:
 
 #. Update the ``node->ctx`` with more probable next node.
 
+Deferred enqueue:
+^^^^^^^^^^^^^^^^^
+
+The ``rte_node_deferred_*()`` functions implement home run without
+speculation. A ``struct rte_node_deferred`` declared on the stack of the
+process function tracks runs of consecutive objects going to the same next
+node:
+
+#. Initialize the state with ``rte_node_deferred_init()``.
+
+#. For each object ``node->objs[i]``, call
+   ``rte_node_deferred_enqueue(graph, node, &d, next, i)``. When ``next``
+   differs from the edge of the current run, the run is enqueued in bulk.
+
+#. Before returning, call ``rte_node_deferred_flush()``. If all objects went
+   to the same next node, the stream is moved with
+   ``rte_node_next_stream_move()``. Otherwise the last run is enqueued.
+
+Every object must be accounted exactly once, by increasing index, and must not
+be enqueued with any other function.
+
 Graph object memory layout
 --------------------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca6e..e7399aa14f77 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,13 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added deferred enqueue API in graph library.**
+
+  Added ``rte_node_deferred_init()``, ``rte_node_deferred_enqueue()`` and
+  ``rte_node_deferred_flush()`` to enqueue objects in runs going to the same
+  next node, with zero-copy stream move when all objects go to the same one.
+  The built-in nodes of the node library use this API.
+
 
 Removed Items
 -------------
diff --git a/lib/graph/rte_graph_worker_common.h b/lib/graph/rte_graph_worker_common.h
index 9e03b54cb380..98e0914972a6 100644
--- a/lib/graph/rte_graph_worker_common.h
+++ b/lib/graph/rte_graph_worker_common.h
@@ -265,6 +265,7 @@ __rte_node_process(struct rte_graph *graph, struct rte_node *node)
 	} else {
 		node->process(graph, node, objs, node->idx);
 	}
+
 	node->idx = 0;
 }
 
@@ -483,6 +484,8 @@ rte_node_enqueue_x4(struct rte_graph *graph, struct rte_node *node,
 	node->idx = idx;
 }
 
+static inline void rte_node_next_stream_move(struct rte_graph *, struct rte_node *, rte_edge_t);
+
 /**
  * Enqueue objs to multiple next nodes for further processing and
  * set the next nodes to pending state in the scheduling bitmap.
@@ -622,6 +625,114 @@ rte_node_next_stream_move(struct rte_graph *graph, struct rte_node *src,
 	}
 }
 
+/**
+ * Deferred enqueue state.
+ *
+ * Must be declared on the stack of the node process function, initialized
+ * with rte_node_deferred_init() and flushed with rte_node_deferred_flush().
+ */
+struct rte_node_deferred {
+	rte_edge_t last_edge;	/**< Edge of the current run. */
+	uint16_t run_start;	/**< Index in node->objs[] of the run start. */
+};
+
+/**
+ * Initialize a deferred enqueue state.
+ *
+ * @param d
+ *   Deferred enqueue state.
+ */
+__rte_experimental
+static inline void
+rte_node_deferred_init(struct rte_node_deferred *d)
+{
+	d->last_edge = RTE_EDGE_ID_INVALID;
+	d->run_start = 0;
+}
+
+/**
+ * @internal
+ * Enqueue node->objs[start, end) to an edge.
+ */
+static inline void
+__rte_node_deferred_run(struct rte_graph *graph, struct rte_node *node,
+			rte_edge_t edge, uint16_t start, uint16_t end)
+{
+	if (end == start + 1)
+		rte_node_enqueue_x1(graph, node, edge, node->objs[start]);
+	else if (end > start)
+		rte_node_enqueue(graph, node, edge, &node->objs[start],
+				 end - start);
+}
+
+/**
+ * Enqueue node->objs[idx] to a next node in a deferred manner.
+ *
+ * Runs of consecutive objects going to the same edge are tracked in the
+ * deferred state. When the edge changes, the previous run is enqueued in
+ * bulk. rte_node_deferred_flush() enqueues the last run. When all objects
+ * go to the same edge, rte_node_next_stream_move() is used, which swaps
+ * pointers instead of copying.
+ *
+ * Every object in node->objs[] must be accounted exactly once, by increasing
+ * idx, and must not be enqueued with any other function. idx does not need
+ * to be consecutive between calls (e.g. 0, 4, 8, ... to process batches of
+ * 4): all objects from the previous idx up to the current one are part of
+ * the current run until the edge changes.
+ *
+ * @param graph
+ *   Graph pointer passed to the process function.
+ * @param node
+ *   Node pointer passed to the process function.
+ * @param d
+ *   Deferred enqueue state initialized with rte_node_deferred_init().
+ * @param next
+ *   Next node edge index.
+ * @param idx
+ *   Index of the object in node->objs[].
+ *
+ * @see rte_node_deferred_flush().
+ */
+__rte_experimental
+static inline void
+rte_node_deferred_enqueue(struct rte_graph *graph, struct rte_node *node,
+			  struct rte_node_deferred *d, rte_edge_t next,
+			  uint16_t idx)
+{
+	if (next != d->last_edge) {
+		__rte_node_deferred_run(graph, node, d->last_edge,
+					d->run_start, idx);
+		d->run_start = idx;
+		d->last_edge = next;
+	}
+}
+
+/**
+ * Enqueue the last run of objects.
+ *
+ * Must be called once before the process function returns.
+ *
+ * @param graph
+ *   Graph pointer passed to the process function.
+ * @param node
+ *   Node pointer passed to the process function.
+ * @param d
+ *   Deferred enqueue state initialized with rte_node_deferred_init().
+ */
+__rte_experimental
+static inline void
+rte_node_deferred_flush(struct rte_graph *graph, struct rte_node *node,
+			struct rte_node_deferred *d)
+{
+	if (d->last_edge == RTE_EDGE_ID_INVALID)
+		return;
+	if (likely(d->run_start == 0))
+		rte_node_next_stream_move(graph, node, d->last_edge);
+	else
+		__rte_node_deferred_run(graph, node, d->last_edge,
+					d->run_start, node->idx);
+}
+
 /**
  * Test the validity of model.
  *
-- 
2.56.1


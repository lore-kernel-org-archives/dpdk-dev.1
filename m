Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB72606A327
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G6IRqaal
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D589240169;
	Tue, 15 Dec 2026 11:44:04 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id D1141400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:44:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797331443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IvNxKQmdxZIvgO8qHTVNhDAxKJfGbhwcE7YlWP9O/To=;
 b=G6IRqaalTeU5z/xo81p28iAUt9NKFArpyXVSjqaPrZH9+GWjDg1ktzxwTbwBhobDX+mUuf
 wzERvvAyW8it6jexnt6u0H8VN82kRnDtfzjvuniTrxhIT/tbEyvx5SXBJDO9u9fYb7ilCy
 l8BQijklp3HCSfJ4lfB771ffs8dFLuI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-634-ApCufh4DM3iUshq9cgjBRg-1; Tue,
 15 Dec 2026 10:44:01 +0000
X-MC-Unique: ApCufh4DM3iUshq9cgjBRg-1
X-Mimecast-MFC-AGG-ID: ApCufh4DM3iUshq9cgjBRg_1797331440
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 38EB418004D8
 for <dev@dpdk.org>; Tue, 15 Dec 2026 10:44:00 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7AD0E3000F09; Tue, 15 Dec 2026 10:43:59 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org
Subject: [PATCH dpdk v2 0/4] graph: deferred enqueue API for simplified node
 processing
Date: Tue, 15 Dec 2026 11:43:39 +0100
Message-ID: <20261215104338.1057683-6-rjarry@redhat.com>
In-Reply-To: <20260205092630.100488-6-rjarry@redhat.com>
References: <20260205092630.100488-6-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TfjV94WOu--tThmQbBIrjAwrm8WqOwd8c8JFQ3AyrGo_1797331440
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces a deferred enqueue API for the graph library that
simplifies node development while maintaining performance.

The current node implementations use a manual speculation pattern where
each node pre-allocates destination buffer slots, tracks which packets
diverge from the speculated edge, and handles fixups at the end. This
results in complex boilerplate code with multiple local variables
(to_next, from, held, last_spec), memcpy calls, and stream get/put
operations repeated across every node.

The new API replaces this with three calls around a small state
structure that lives on the process function stack:

  struct rte_node_deferred d;

  rte_node_deferred_init(&d);
  for (i = 0; i < nb_objs; i++)
          rte_node_deferred_enqueue(graph, node, &d, next[i], i);
  rte_node_deferred_flush(graph, node, &d);

It tracks runs of consecutive objects going to the same edge and
enqueues each run in bulk when the edge changes. Runs of a single
object use rte_node_enqueue_x1(). When all objects go to the same edge,
the flush moves the whole stream with rte_node_next_stream_move(),
which swaps pointers instead of copying.

Keeping the state on the stack leaves struct rte_node and
__rte_node_process() untouched. Nodes that do not use the API are not
affected, and the compiler can keep the state in registers.

The node library conversion removes about 800 lines of speculation code
across 13 process functions.

A new set of graph_perf_autotest cases compares three enqueue
strategies on synthetic topologies where each worker picks the next
edge of every object from a fixed sequence. Median cycles per object,
on an isolated P-core of a hybrid x86 CPU:

  TOPOLOGY               ENQUEUE_X1  SPECULATION  DEFERRED
  home run                    49.90         8.95      7.57
  home run, multi sink        44.79        16.83     12.59
  tree                        32.23        31.79     25.94
  tree, runs of 8             48.55        25.24     13.71
  fanout 4                     5.17         8.45      7.18
  fanout 4, runs of 8          9.91         8.39      3.27
  fanout 6                     7.02         8.49      8.25

Deferred is fastest except when the edge changes on every object, where
calling rte_node_enqueue_x1() for each object stays cheaper.

app/graph l3fwd results on baremetal (E810, same setup as v1).

  SCENARIO            SPECULATION  DEFERRED   DIFF  LINE_RATE  PRECISION
  IPv4 forwarding           52.7M     51.8M  -1.7%      74.4M     208.4K
  IPv6 forwarding           39.7M     39.3M  -1.0%      72.7M     156.7K
  IPv4 IMIX forwarding      15.9M     16.4M  +3.1%      16.4M       6.0K
  IPv4 + IPv6 dual-stack    40.2M     39.7M  -1.2%      73.5M     158.8K

v2:

* changed the approach: the deferred state moved from struct rte_node to
  a struct rte_node_deferred on the process function stack, with
  explicit init and flush. This removes the hook in __rte_node_process()
  that could flush nodes not using the API, and the ABI change to struct
  rte_node (reported by Stephen).
* renamed rte_node_enqueue_deferred() to rte_node_deferred_enqueue().
* runs of a single object use rte_node_enqueue_x1().
* fixed out-of-bounds read and partial stream move in
  rte_node_enqueue_next(), with a unit test (the first one reported by
  Stephen).
* marked the API experimental, documented its contract, and added a prog
  guide section and a release note.
* no x4 variant (requested by Pavan): it measured 8 to 40% slower than
  four separate calls.
* added graph_perf_autotest cases for per-object enqueue patterns.
* rebased on main.

Robin Jarry (4):
  graph: enqueue runs of objects in bulk to next nodes
  graph: add deferred enqueue API for batch processing
  node: use deferred enqueue API in process functions
  test/graph: add per-object enqueue performance tests

 app/graph/ip4_output_hook.c            |  38 +--
 app/test/test_graph.c                  |  63 +++++
 app/test/test_graph_perf.c             | 340 ++++++++++++++++++++++++-
 doc/guides/prog_guide/graph_lib.rst    |  34 ++-
 doc/guides/rel_notes/release_27_03.rst |   7 +
 lib/graph/rte_graph_worker_common.h    | 130 +++++++++-
 lib/node/interface_tx_feature.c        | 108 +-------
 lib/node/ip4_local.c                   |  39 +--
 lib/node/ip4_lookup.c                  |  40 +--
 lib/node/ip4_lookup_fib.c              |  39 +--
 lib/node/ip4_lookup_neon.h             | 103 +-------
 lib/node/ip4_lookup_sse.h              | 103 +-------
 lib/node/ip4_rewrite.c                 | 123 +--------
 lib/node/ip6_lookup.c                  |  98 +------
 lib/node/ip6_lookup_fib.c              |  37 +--
 lib/node/ip6_rewrite.c                 | 121 +--------
 lib/node/pkt_cls.c                     | 134 +---------
 lib/node/pkt_cls_priv.h                |  13 -
 lib/node/udp4_input.c                  |  45 +---
 19 files changed, 682 insertions(+), 933 deletions(-)
 delete mode 100644 lib/node/pkt_cls_priv.h

-- 
2.56.1


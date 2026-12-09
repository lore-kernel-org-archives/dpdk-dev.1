Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8BE606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 19:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyFtayG7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA40A40B91;
	Wed,  9 Dec 2026 20:14:50 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id E435040A79
 for <dev@dpdk.org>; Wed,  9 Dec 2026 20:14:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796843690;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=V51TYereqdkBzJZzrBBh7STdMLn8Z1Rx58A6Z6s9K2E=;
 b=WyFtayG7ydm4sJPL9LlNUqQlGDSrdRktRLEJTHCS9C2F3UYXRn8OXS72cTIy3BVC5sZXKa
 OnMTsEWh7zN2G9zEs06QS8yEeGY63Sls1Beohn73HPxIbSSivFDoXd1a8PP5O/TC6MJ/AF
 y1GvZbe3QhvO9MZsKojVOfYtqlri+TM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-682-FKqqkTrjONm_FgllCHWezw-1; Wed,
 9 Dec 2026 19:14:43 +0000
X-MC-Unique: FKqqkTrjONm_FgllCHWezw-1
X-Mimecast-MFC-AGG-ID: FKqqkTrjONm_FgllCHWezw_1796843682
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 52F91187999B; Wed,  9 Dec 2026 19:14:42 +0000 (UTC)
Received: from cfontain-mac.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DA52F1956071; Wed,  9 Dec 2026 19:14:39 +0000 (UTC)
From: Christophe Fontaine <cfontain@redhat.com>
To: jerinj@marvell.com, kirankumark@marvell.com, ndabilpuram@marvell.com,
 yanzhirun_163@163.com
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH] graph: fix node xstat offset computation
Date: Wed,  9 Dec 2026 20:14:25 +0100
Message-ID: <20261209191425.6506-1-cfontain@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ImmN9d6LTNdJz4LRRCE1f3cUzHjtuyJ9b3Ji3L-7S-4_1796843682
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_node_xstat_increment() computes the counter address as the node
pointer plus node->xstat_off, so the offset must be relative to the
start of the node structure. graph_nodes_populate() computes it against
an offset that was already advanced past sizeof(struct rte_node): every
xstat counter is written sizeof(struct rte_node) bytes before its
allocated slot, inside the preceding node memory.

The in-tree nodes that register xstats never call
rte_node_xstat_increment(), so the bad offset was never exercised.

Also zero the counters when they are assigned: the fast path memory
comes from rte_memzone_reserve() which does not clear it, so counters
would start at a stale value instead of zero.

Fixes: 070db97e017b ("graph: support node xstats")
Cc: stable@dpdk.org
Signed-off-by: Christophe Fontaine <cfontain@redhat.com>
---
 lib/graph/graph_populate.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/graph/graph_populate.c b/lib/graph/graph_populate.c
index 5c6829a7c7..3377b0bc34 100644
--- a/lib/graph/graph_populate.c
+++ b/lib/graph/graph_populate.c
@@ -150,7 +150,10 @@ graph_nodes_populate(struct graph *_graph)
 						     ->node->name[0];
 
 		if (graph_node->node->xstats != NULL) {
-			node->xstat_off = xstat_off - off;
+			/* Zero the counters, memzone memory is not cleared */
+			memset(RTE_PTR_ADD(graph, xstat_off), 0,
+			       sizeof(uint64_t) * graph_node->node->xstats->nb_xstats);
+			node->xstat_off = xstat_off - node->off;
 			xstat_off += sizeof(uint64_t) * graph_node->node->xstats->nb_xstats;
 			xstat_off = RTE_ALIGN(xstat_off, RTE_CACHE_LINE_SIZE);
 		}
-- 
2.54.0 (Apple Git-157)


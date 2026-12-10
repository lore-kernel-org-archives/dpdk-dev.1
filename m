Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18770606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=m+/U01oh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4838A42DD1;
	Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id A058740E0B
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:57 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 7D0926000494;
 Thu, 10 Dec 2026 13:29:57 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gz8SHqKaJQIi; Thu, 10 Dec 2026 13:29:55 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id B555360000BE;
 Thu, 10 Dec 2026 13:29:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B555360000BE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905795;
 bh=iDQAT63oGp9fM/0NjGWwy6Nah2DiOrPpesdw+q+oNgs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=m+/U01ohYkLmAeIqChzafJzxZjDA/LM8q7biLef8HQf9vDQq9R2jNwaM/zNmi710N
 MQkHNI5tCBdH/sLwoVPKySqwmFKqa3uaimsV5/N9smNdGXvfJVjtha4+aD24OGaD1T
 dTJBBWJM803wueY6QVdwBxzTLJDDOHPV6thvDt68rKq+3coGqEsCbK3HA2btpeGCD1
 XJfAREyM6YTFokHF0FGqdBXTSaSvIiwjWYMN2nryxRW0l9g5jRW9COL8XNOBb2NYZU
 6aXE6PzpS1JOFMow1vbsIvUM6JJAcAmRivpSSPa6YQP/KFfikxXjnPpk5HVzm7SK6K
 SwrpUT3WaezxQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id DA1C21800226;
 Thu, 10 Dec 2026 20:29:54 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 19/60] mempool/dpaa2: reset mbuf state on buffer acquisition
Date: Thu, 10 Dec 2026 17:59:00 +0530
Message-ID: <20261210122942.1609436-20-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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

Buffers recycled by hardware bypass rte_pktmbuf_prefree_seg() and
can retain stale segment counts, chain pointers and reference counts.
Returning these mbufs without resetting their state violates the
initialization requirements of raw mbuf allocation.

Reset nb_segs to one, next to NULL and the reference count to one
after successful buffer acquisition. Apply the reset at the common
success path for both VA and PA IOVA modes.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/mempool/dpaa2/dpaa2_hw_mempool.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/mempool/dpaa2/dpaa2_hw_mempool.c b/drivers/mempool/dpaa2/dpaa2_hw_mempool.c
index 4186e25ec3..5fb09bd0f2 100644
--- a/drivers/mempool/dpaa2/dpaa2_hw_mempool.c
+++ b/drivers/mempool/dpaa2/dpaa2_hw_mempool.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2019,2022-2025 NXP
+ *   Copyright 2016-2019,2022-2026 NXP
  *
  */
 
@@ -401,8 +401,9 @@ rte_dpaa2_mbuf_alloc_bulk(struct rte_mempool *pool,
 	uint16_t bpid;
 	uint64_t bufs[DPAA2_MBUF_MAX_ACQ_REL];
 	int i, ret;
-	unsigned int n = 0;
+	uint32_t n = 0, j;
 	struct dpaa2_bp_info *bp_info;
+	struct rte_mbuf *m;
 
 	bp_info = mempool_to_bpinfo(pool);
 
@@ -470,6 +471,13 @@ rte_dpaa2_mbuf_alloc_bulk(struct rte_mempool *pool,
 	}
 
 acquire_success:
+	/* Hardware recycling bypasses rte_pktmbuf_prefree_seg(). */
+	for (j = 0; j < n; j++) {
+		m = obj_table[j];
+		m->nb_segs = 1;
+		m->next = NULL;
+		rte_mbuf_refcnt_set(m, 1);
+	}
 #ifdef RTE_LIBRTE_DPAA2_DEBUG_DRIVER
 	alloc += n;
 	DPAA2_MEMPOOL_DP_DEBUG("Total = %d , req = %d done = %d",
-- 
2.43.0


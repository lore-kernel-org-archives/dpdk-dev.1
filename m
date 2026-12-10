Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953B6606A6AF
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Vi9oSpyJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 64BD242EB4;
	Thu, 10 Dec 2026 13:30:25 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id C5D5C427D4;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 9F91760004A0;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kvo_EJcJiJQ6; Thu, 10 Dec 2026 13:29:59 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 64273600048D;
 Thu, 10 Dec 2026 13:29:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 64273600048D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905799;
 bh=MlEnCTl+UxN1smPKO8VK479PV0nVdPJsxyP52D7sIwg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Vi9oSpyJ7NZVEC1rEej/YQCPh4xo4H3yVF4rrX4TjzswjG4VJLjCDSZ3/KwsBeyPJ
 4Oi/Sq7ffetQQQo1wSgysWpd5M1CGFFulrwASBB7EfQet70ayAqHCryLy+s0+RWGg0
 cBPeF16/BlG8bO7sMjsalQOFtViaS9NG5JEfdF4JicWtL6DkUHoF+tDJJtSvQzzGZV
 oPiiPPKmMq2Q+P1en75e0SwWX7qb95niSTotA8RDQgHpmbMcXrdePSRT6UL/U1eIfL
 L1pe3rFApc+u/vAyZz29pwDEZB3atT4QWnBrDkn0l+YMjnL7zI2QNVGdpkXi+1mCfC
 usKYs72tuxHaw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D83431800229;
 Thu, 10 Dec 2026 20:29:58 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 31/60] net/dpaa2: fix annotation prefetch in event callbacks
Date: Thu, 10 Dec 2026 17:59:12 +0530
Message-ID: <20261210122942.1609436-32-prashant.gupta_3@nxp.com>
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

Prefetch parser annotations in Ethernet event callbacks only on
non-LX2160A platforms. Preserve the existing conditional prefetch
for LX2160A VLAN processing.

Introduce a shared always-inline annotation prefetch helper and reuse
it in the event callbacks and next-packet parser prefetch path.
Translate the annotation IOVA to a virtual address and prefetch word3
explicitly instead of casting the FD address and adding a hardcoded
16-byte offset.

Fixes: 8fc28889bd44 ("net/dpaa2: prefetch the annotation in event processing")
Fixes: 16c4a3c46ab7 ("bus/fslmc: add enqueue response read in qbman")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_rxtx.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 170bf20c91..09fe4479b5 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -854,23 +854,23 @@ eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 	return 0;
 }
 
-static inline void
-dpaa2_dev_prefetch_next_psr(const struct qbman_result *dq)
+static __rte_always_inline void
+dpaa2_annotation_prefetch(const struct qbman_fd *fd)
 {
-	const struct qbman_fd *fd;
 	const struct dpaa2_annot_hdr *annotation;
 	uint64_t annot_iova;
 
-	dq++;
-
-	fd = qbman_result_DQ_fd(dq);
 	annot_iova = DPAA2_GET_FD_ADDR(fd) + DPAA2_FD_PTA_SIZE;
 	annotation = DPAA2_IOVA_TO_VADDR(annot_iova);
-
-	/** Prefetch from word3 to parse next header.*/
 	rte_prefetch0(&annotation->word3);
 }
 
+static inline void
+dpaa2_dev_prefetch_next_psr(const struct qbman_result *dq)
+{
+	dpaa2_annotation_prefetch(qbman_result_DQ_fd(dq + 1));
+}
+
 static void
 eth_mbuf_to_fd(struct rte_mbuf *mbuf,
 	       struct qbman_fd *fd,
@@ -1303,8 +1303,8 @@ dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (priv->svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
@@ -1329,8 +1329,8 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	uint8_t dqrr_index;
 
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (priv->svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
@@ -1359,8 +1359,8 @@ dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (priv->svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
-- 
2.43.0


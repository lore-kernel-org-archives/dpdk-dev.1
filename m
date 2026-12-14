Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC86606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=kJkuL9Ui
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2A759400B7;
	Mon, 14 Dec 2026 11:13:01 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 7922F40024;
 Mon, 14 Dec 2026 11:12:54 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 562A9600009B;
 Mon, 14 Dec 2026 11:12:54 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cf979DZ2p1gT; Mon, 14 Dec 2026 11:12:51 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 80BFA60000B2;
 Mon, 14 Dec 2026 11:12:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 80BFA60000B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1797243171;
 bh=WvH1UdmoxKyEhDKx0f7tu4uyNqv/yM6fay9/+vlXRSs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=kJkuL9Uijbohkt3xz+xKIynK4fb4+hu1AqUxHZS0JNnYQz7AW/tFywU5JXTc7wsW9
 PKgrS3TtKt76eWCUGztG0t7FiGZGWrBIlHQr7c14H/e0F3eFAggfpTxoowuDDwf1FE
 6kOoq68C2j+PjLR7riS0lPpl8+bjboBRloNghg3Xdbmq5qpp7+VJsOtfcPa+OwCJic
 dyO14UbRCuaDuXX8MUgAYIB+zGn7m4MUFnw7X1S2mJ0e7eP/Djqww61Zwk5eXGSgcQ
 a9FPWTGPDrKIVzeJV07jz2JA7TWp4rbNAAYInnq2myMONST27xMEfOMMgGbEpfJ+F1
 Mar0Q0zHOh1Ig==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A0B7E18000A6;
 Mon, 14 Dec 2026 18:12:50 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v3-S1 3/6] net/dpaa2: fix annotation prefetch in event Rx
Date: Mon, 14 Dec 2026 15:42:45 +0530
Message-ID: <20261214101248.940244-4-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214101248.940244-1-prashant.gupta_3@nxp.com>
References: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
 <20261214101248.940244-1-prashant.gupta_3@nxp.com>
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

The event Rx callbacks use the frame IOVA as a CPU address, so the
prefetch targets the wrong address in IOVA-as-PA mode.

Translate the IOVA before prefetching annotation word3. Skip this
prefetch on LX2160A, as the polling path does. Force-inline the
next-packet prefetch wrapper to avoid an extra call per packet.

Fixes: 8fc28889bd44 ("net/dpaa2: prefetch the annotation in event processing")
Fixes: 16c4a3c46ab7 ("bus/fslmc: add enqueue response read in qbman")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_rxtx.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 7d0e2c6a39..a3f066d193 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -572,23 +572,23 @@ eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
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
 
+static __rte_always_inline void
+dpaa2_dev_prefetch_next_psr(const struct qbman_result *dq)
+{
+	dpaa2_annotation_prefetch(qbman_result_DQ_fd(dq + 1));
+}
+
 static void
 eth_mbuf_to_fd(struct rte_mbuf *mbuf,
 	       struct qbman_fd *fd,
@@ -1007,8 +1007,8 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 				 struct dpaa2_queue *rxq,
 				 struct rte_event *ev)
 {
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (dpaa2_svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
@@ -1032,8 +1032,8 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 {
 	uint8_t dqrr_index;
 
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (dpaa2_svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
@@ -1059,8 +1059,8 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 				struct dpaa2_queue *rxq,
 				struct rte_event *ev)
 {
-	rte_prefetch0((void *)(size_t)(DPAA2_GET_FD_ADDR(fd) +
-		DPAA2_FD_PTA_SIZE + 16));
+	if (dpaa2_svr_family != SVR_LX2160A)
+		dpaa2_annotation_prefetch(fd);
 
 	ev->flow_id = rxq->ev.flow_id;
 	ev->sub_event_type = rxq->ev.sub_event_type;
-- 
2.43.0


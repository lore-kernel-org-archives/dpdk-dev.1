Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6341A606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=P3S3Zrh2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5C5E8427CF;
	Fri, 11 Dec 2026 14:04:06 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 94A3840DC9;
 Fri, 11 Dec 2026 14:04:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 6597B60000B9;
 Fri, 11 Dec 2026 14:04:02 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sDA9MDep4itK; Fri, 11 Dec 2026 14:04:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 01463600009F;
 Fri, 11 Dec 2026 14:04:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 01463600009F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796994241;
 bh=RrZSoKMozhu++CCyA9h93AS8SvT+aJ+KuFDMINsUr50=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=P3S3Zrh2TVFE0eunN7Txseolra2DgJmfusj8mz6rSaOozEKDUv81G87z54yLqPexO
 7AgFDrNFmoCf9lfjjTN951urocrTaFDoSmmD+MdPr7RLI5PeKMgKsDjLbkj56Qo/p0
 i0+RsFKlnM9X42bI1YbwhjTUp4XPBx8ejuV62T9iCurYcQeFoa0r87mpLQ6Tw9ffeD
 pEefki+KyexTKtGtD+ofhea0N+mk/8Zh/DiSri4LgLyBNAGCBS97qRJBSooDCzbNI3
 //0PD+Fosf4LK/kEewNT7hWM196uRL/+85SMcQMoT/4h6Umv1UAqbU7jvnk29vpjZ9
 AfGR0U1RaY4ow==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 157F918000B6;
 Fri, 11 Dec 2026 21:04:00 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v2 6/6] net/dpaa2: fix scatter-gather conversion in event Rx
Date: Fri, 11 Dec 2026 18:33:56 +0530
Message-ID: <20261211130356.88574-7-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
 <20261211130356.88574-1-prashant.gupta_3@nxp.com>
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

Parallel, atomic and ordered event Rx callbacks use the single-buffer
converter for all descriptors, treating the scatter-gather table as
packet data. Select the existing converter by FD format so SG frames
are delivered as mbuf chains.

Fixes: b677d4c6d281 ("net/dpaa2: add API for event Rx adapter")
Fixes: 2d3788631862 ("net/dpaa2: support atomic queues")
Fixes: 16c4a3c46ab7 ("bus/fslmc: add enqueue response read in qbman")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_rxtx.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index e2109e9e1d..e9008434b1 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1053,6 +1053,15 @@ dpaa2_dev_prefetch_rx_channel(void *queue, struct rte_mbuf **bufs,
 	return dpaa2_dev_prefetch_rx_common(queue, bufs, nb_pkts, true);
 }
 
+static __rte_always_inline struct rte_mbuf *
+dpaa2_event_rx_fd_to_mbuf(const struct qbman_fd *fd, int port_id)
+{
+	if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
+		return eth_sg_fd_to_mbuf(fd, port_id);
+
+	return eth_fd_to_mbuf(fd, port_id);
+}
+
 void __rte_hot
 dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 				 const struct qbman_fd *fd,
@@ -1071,7 +1080,7 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = dpaa2_event_rx_fd_to_mbuf(fd, rxq->eth_data->port_id);
 
 	qbman_swp_dqrr_consume(swp, dq);
 }
@@ -1096,7 +1105,7 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = dpaa2_event_rx_fd_to_mbuf(fd, rxq->eth_data->port_id);
 
 	dqrr_index = qbman_get_dqrr_idx(dq);
 	*dpaa2_seqn(ev->mbuf) = dqrr_index + 1;
@@ -1123,7 +1132,7 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
-	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id);
+	ev->mbuf = dpaa2_event_rx_fd_to_mbuf(fd, rxq->eth_data->port_id);
 
 	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
 	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_odpid(dq) << DPAA2_EQCR_OPRID_SHIFT;
-- 
2.43.0


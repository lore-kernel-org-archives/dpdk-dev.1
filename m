Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0A9606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=l6QTaW1T
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 01781427B5;
	Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id E3A9240E2B
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id BBDA660000BD;
 Thu, 10 Dec 2026 13:29:51 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bT12FBPm9Y9N; Thu, 10 Dec 2026 13:29:49 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id D463F60000AE;
 Thu, 10 Dec 2026 13:29:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com D463F60000AE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905789;
 bh=gl6YMFh3Y/t9GfSSMZfYOQ8EbSYsJap2KfZ/B5T3F3Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=l6QTaW1Tyb6+uN5YN9AwJSCtx74O9dlMBLfYaTgs+1ZFVDsZlpABWU5f8EvvVYl1v
 cxFDkG5TLBHAIz3nkzLhoiU8ZCGg4GGzzYDYjDNuzBeKhMNBHxGaiBrWtqUl05nztE
 jaZnn+s97MtsfmAEIdBmF+cf72yij8ApjtDoH+8bGkdB2SgMGfFfOduilGwknkw/TE
 Ofic1Pq+Dwf2isumP14f+vfFRivf/eXf2ED+8TAEOZAIvj9DqpkNKjwwxHGJSz/GCA
 /6GpSYV5R9Swc08OmF1h7LxCb53ff1h4QvJV9uigrYhC4srQSG7eehqvXR3AbfAkmy
 eO2Dk+iKXvAjw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 62EC1180022C;
 Thu, 10 Dec 2026 20:29:48 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 08/60] drivers: share DPAA2 minimum Rx buffer offset
Date: Thu, 10 Dec 2026 17:58:49 +0530
Message-ID: <20261210122942.1609436-9-prashant.gupta_3@nxp.com>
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

DPAA2_MBUF_HW_ANNOTATION is effectively part of the RX minimum FD
offset requirement and duplicates information already represented by
DPAA2_RX_MIN_FD_OFFSET.

Replace the annotation-based RX headroom calculation with
DPAA2_RX_MIN_FD_OFFSET and validate the headroom requirement with a
compile-time assertion instead of a runtime probe check.

This removes the redundant annotation definition and keeps the RX
buffer layout derived from a single source of truth.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h |  3 ---
 drivers/net/dpaa2/base/dpaa2_hw_dpni.c  |  3 +--
 drivers/net/dpaa2/dpaa2_ethdev.c        | 26 +++++++++----------------
 3 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index a07c4bd871..5009af2dea 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -76,7 +76,6 @@
 #define DPAA2_MEMPOOL_OPS_NAME		"dpaa2"
 
 #define MAX_BPID 256
-#define DPAA2_MBUF_HW_ANNOTATION	64
 #define DPAA2_FD_PTA_SIZE		0
 
 /* we will re-use the HEADROOM for annotation in RX */
@@ -409,8 +408,6 @@ enum qbman_fd_format {
 #define DPAA2_INLINE_MBUF_FROM_BUF(buf, meta_data_size) \
 	((struct rte_mbuf *)((size_t)(buf) - (meta_data_size)))
 
-#define DPAA2_ASAL_VAL (DPAA2_MBUF_HW_ANNOTATION / 64)
-
 #define DPAA2_FD_SET_FORMAT(fd, format)	do {				\
 		(fd)->simple.bpid_offset &= 0xCFFFFFFF;			\
 		(fd)->simple.bpid_offset |= (uint32_t)format << 28;	\
diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
index 9d87e25612..e26412a2a2 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
@@ -558,8 +558,7 @@ dpaa2_dev_set_rx_pools(struct rte_eth_dev *dev)
 	layout.private_data_size = DPAA2_FD_PTA_SIZE;
 	layout.pass_parser_result = 1;
 	layout.data_align = DPAA2_PACKET_LAYOUT_ALIGN;
-	layout.data_head_room = tot_size - DPAA2_FD_PTA_SIZE -
-				DPAA2_MBUF_HW_ANNOTATION;
+	layout.data_head_room = tot_size - DPAA2_RX_MIN_FD_OFFSET;
 	retcode = dpni_set_buffer_layout(dpni, CMD_PRI_LOW, priv->token,
 				DPNI_QUEUE_RX, &layout);
 	if (retcode) {
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index c4c11df82d..737d1185c4 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3912,35 +3912,26 @@ rte_pmd_dpaa2_set_one_step_ts(uint16_t port_id, uint16_t offset, uint8_t ch_upda
 }
 #endif
 
+static_assert(DPAA2_RX_MIN_FD_OFFSET <= RTE_PKTMBUF_HEADROOM);
+
 static int
 rte_dpaa2_probe(struct rte_dpaa2_driver *dpaa2_drv,
-		struct rte_dpaa2_device *dpaa2_dev)
+	struct rte_dpaa2_device *dpaa2_dev)
 {
 	struct rte_eth_dev *eth_dev;
 	struct dpaa2_dev_priv *dev_priv;
 	int diag;
 
-	if ((DPAA2_MBUF_HW_ANNOTATION + DPAA2_FD_PTA_SIZE) >
-		RTE_PKTMBUF_HEADROOM) {
-		DPAA2_PMD_ERR("RTE_PKTMBUF_HEADROOM(%d) < DPAA2 Annotation(%d)",
-			RTE_PKTMBUF_HEADROOM,
-			DPAA2_MBUF_HW_ANNOTATION + DPAA2_FD_PTA_SIZE);
-
-		return -EINVAL;
-	}
-
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
 		eth_dev = rte_eth_dev_allocate(dpaa2_dev->device.name);
 		if (!eth_dev)
 			return -ENODEV;
 		dev_priv = rte_zmalloc("ethdev private structure",
-				       sizeof(struct dpaa2_dev_priv),
-				       RTE_CACHE_LINE_SIZE);
-		if (dev_priv == NULL) {
-			DPAA2_PMD_CRIT(
-				"Unable to allocate memory for private data");
-			rte_eth_dev_release_port(eth_dev);
-			return -ENOMEM;
+			sizeof(struct dpaa2_dev_priv), RTE_CACHE_LINE_SIZE);
+		if (!dev_priv) {
+			DPAA2_PMD_CRIT("Unable to allocate memory for private data");
+			diag = -ENOMEM;
+			goto probe_fail;
 		}
 		eth_dev->data->dev_private = (void *)dev_priv;
 		/* Store a pointer to eth_dev in dev_private */
@@ -3969,6 +3960,7 @@ rte_dpaa2_probe(struct rte_dpaa2_driver *dpaa2_drv,
 		return 0;
 	}
 
+probe_fail:
 	rte_eth_dev_release_port(eth_dev);
 	return diag;
 }
-- 
2.43.0


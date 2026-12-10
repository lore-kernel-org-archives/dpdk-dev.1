Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAD7606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=fLIh2FPl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E57442D35;
	Thu, 10 Dec 2026 13:30:10 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A34940FB5
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:59 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 391726000498;
 Thu, 10 Dec 2026 13:29:59 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cttuLsket12N; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id AA6F8600048D;
 Thu, 10 Dec 2026 13:29:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com AA6F8600048D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905796;
 bh=GaS9yz+mv2lv1Hs22r/KSQlmmPXrMcs0+gyKwvp5y24=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=fLIh2FPlUiIdj7MDPiLAKg5SEwxyIZIb1nPAHEGuu+OVlKy+mRRxwZ3TImEa8aSDN
 +O4nRfbAaERwDsJNCLEeJ7FUvOLAKzR5hHvZsKegg/R+zkFrcswLnRJjaJDlZY+V20
 BIi9lj06zoSfE4NiyOTQT7QSgtLe+3IxpiD7hnSuv6AMrLS98lXcTmRV5HWggjuS2T
 mitlaUkOVWE7MNWv2X+FfKl2kk6MdZuvuparChNmyORGoClLJC0+NvRGmGIQHcrK5l
 dw8PC3qr+Pr/S3k6hmXRjU/fkKx3XVV4B/COlsT5+rD3kHiOmj3+L/p5sqKDNnfXIL
 NI2UfwqedpuHA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 34DFC1800224;
 Thu, 10 Dec 2026 20:29:56 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 23/60] drivers: unify DPAA2 queue allocation and cleanup
Date: Thu, 10 Dec 2026 17:59:04 +0530
Message-ID: <20261210122942.1609436-24-prashant.gupta_3@nxp.com>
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

Allocate Rx, Tx, Tx confirmation and optional Rx error queues from
a single zero-initialized, cache-line-aligned block. Track its base
explicitly in the device private data instead of deriving it from
the first Rx queue.

Clean up partially allocated storage for the current Rx or
confirmation queue when allocation fails, and clear queue pointers
during error unwinding. Release the shared block through its saved
base on both allocation failure and device close, without freeing
the embedded error queue separately.

Zero-initialize and cache-line-align Tx congestion notification
buffers so their initial state does not depend on recycled memory.

Keep queue counts, TC/channel mappings, Tx flow initialization,
confirmation selection and TM behavior unchanged.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst               | 17 +++++
 doc/guides/rel_notes/release_27_03.rst  |  3 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h |  1 +
 drivers/net/dpaa2/dpaa2_ethdev.c        | 91 ++++++++++++-------------
 drivers/net/dpaa2/dpaa2_ethdev.h        |  1 +
 drivers/net/dpaa2/dpaa2_flow.c          |  2 +-
 6 files changed, 65 insertions(+), 50 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index e2998c51d3..a9093f6cad 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -743,6 +743,23 @@ Other Limitations
   Tunnelled flows that share the same inner IP but differ in their outer IP
   may therefore be steered to different Rx queues.
 
+Receive queue mapping
+---------------------
+
+The DPNI ``num_queues`` attribute defines the Rx queue count per traffic
+class (TC). The PMD exposes at most the first 128 Rx queues without changing
+the hardware TC boundaries. For ``Q = num_queues``, Rx queue ``q`` maps to::
+
+   tc   = q / Q
+   flow = q % Q
+
+Configuring fewer Rx queues uses a prefix of this mapping.
+Flow steering uses the same hardware TC boundaries.
+
+For four Rx TCs with 64 queues each, only queues 0 through 127 are exposed:
+queues 0 through 63 belong to TC 0 and queues 64 through 127 belong to TC 1.
+This Rx mapping is independent of the Tx channel/TC mapping.
+
 .. _dpaa2_dptmapi:
 
 Traffic Management API
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index ca487cee0a..b5a92f853a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -66,6 +66,9 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Fixed Rx queue exposure to cap at 128 queues while preserving
+  hardware traffic-class boundaries for queue mapping and flow steering.
+
   Removed the advertised ``RTE_ETH_TX_OFFLOAD_VLAN_INSERT`` capability
   and software VLAN insertion from the Tx paths.
   The implementation provided no hardware acceleration and added
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 331ab91c8d..b58b926442 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -84,6 +84,7 @@
 
 #define DPAA2_DPCI_MAX_QUEUES 2
 #define DPAA2_INVALID_FLOW_ID 0xffff
+#define DPAA2_INVALID_FQ_ID ((uint32_t)(-1))
 #define DPAA2_INVALID_CGID 0xff
 
 #define SEC_FLC_DHR_OUTBOUND	(-114)
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index afb9973eca..e433965176 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -543,47 +543,46 @@ static int
 dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	uint16_t dist_idx;
-	uint32_t vq_id;
-	uint8_t num_rxqueue_per_tc;
-	struct dpaa2_queue *mc_q, *mcq;
+	struct dpaa2_queue *mc_q, *dpaa2_q;
 	uint32_t tot_queues;
 	int i, ret = 0;
-	struct dpaa2_queue *dpaa2_q;
 
 	PMD_INIT_FUNC_TRACE();
 
-	num_rxqueue_per_tc = (priv->nb_rx_queues / priv->num_rx_tc);
 	if (priv->flags & DPAA2_TX_CONF_ENABLE)
 		tot_queues = priv->nb_rx_queues + 2 * priv->nb_tx_queues;
 	else
 		tot_queues = priv->nb_rx_queues + priv->nb_tx_queues;
-	mc_q = rte_malloc(NULL, sizeof(struct dpaa2_queue) * tot_queues,
-			  RTE_CACHE_LINE_SIZE);
+	if (priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG)
+		tot_queues++;
+	mc_q = rte_zmalloc(NULL, sizeof(struct dpaa2_queue) * tot_queues,
+		RTE_CACHE_LINE_SIZE);
 	if (!mc_q) {
 		DPAA2_PMD_ERR("Memory allocation failed for rx/tx queues");
 		return -ENOBUFS;
 	}
+	priv->q_base = mc_q;
 
 	for (i = 0; i < priv->nb_rx_queues; i++) {
 		mc_q->eth_data = dev->data;
+		mc_q->tc_index = i / priv->dist_queues;
+		mc_q->flow_id = i % priv->dist_queues;
+		mc_q->fqid = DPAA2_INVALID_FQ_ID;
 		priv->rx_vq[i] = mc_q++;
 		dpaa2_q = priv->rx_vq[i];
 		ret = dpaa2_queue_storage_alloc(dpaa2_q,
 			RTE_MAX_LCORE);
-		if (ret)
+		if (ret) {
+			dpaa2_queue_storage_free(dpaa2_q, RTE_MAX_LCORE);
+			priv->rx_vq[i] = NULL;
 			goto fail;
+		}
 	}
 
 	if (priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG) {
-		priv->rx_err_vq = rte_zmalloc("dpni_rx_err",
-			sizeof(struct dpaa2_queue), 0);
-		if (!priv->rx_err_vq) {
-			ret = -ENOBUFS;
-			goto fail;
-		}
-
+		priv->rx_err_vq = mc_q++;
 		dpaa2_q = priv->rx_err_vq;
+		dpaa2_q->eth_data = dev->data;
 		ret = dpaa2_queue_storage_alloc(dpaa2_q,
 			RTE_MAX_LCORE);
 		if (ret)
@@ -595,10 +594,11 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 		mc_q->flow_id = DPAA2_INVALID_FLOW_ID;
 		priv->tx_vq[i] = mc_q++;
 		dpaa2_q = (struct dpaa2_queue *)priv->tx_vq[i];
-		dpaa2_q->cscn = rte_malloc(NULL,
-					   sizeof(struct qbman_result), 16);
+		dpaa2_q->cscn = rte_zmalloc(NULL, sizeof(struct qbman_result),
+			RTE_CACHE_LINE_SIZE);
 		if (!dpaa2_q->cscn) {
 			ret = -ENOBUFS;
+			priv->tx_vq[i] = NULL;
 			goto fail_tx;
 		}
 	}
@@ -613,19 +613,14 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 			dpaa2_q = priv->tx_conf_vq[i];
 			ret = dpaa2_queue_storage_alloc(dpaa2_q,
 					RTE_MAX_LCORE);
-			if (ret)
+			if (ret) {
+				dpaa2_queue_storage_free(dpaa2_q, RTE_MAX_LCORE);
+				priv->tx_conf_vq[i] = NULL;
 				goto fail_tx_conf;
+			}
 		}
 	}
 
-	vq_id = 0;
-	for (dist_idx = 0; dist_idx < priv->nb_rx_queues; dist_idx++) {
-		mcq = priv->rx_vq[vq_id];
-		mcq->tc_index = dist_idx / num_rxqueue_per_tc;
-		mcq->flow_id = dist_idx % num_rxqueue_per_tc;
-		vq_id++;
-	}
-
 	return 0;
 fail_tx_conf:
 	i -= 1;
@@ -645,7 +640,6 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 	i = priv->nb_rx_queues;
 fail:
 	i -= 1;
-	mc_q = priv->rx_vq[0];
 	while (i >= 0) {
 		dpaa2_q = priv->rx_vq[i];
 		dpaa2_queue_storage_free(dpaa2_q, RTE_MAX_LCORE);
@@ -655,11 +649,11 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 	if (priv->rx_err_vq) {
 		dpaa2_q = priv->rx_err_vq;
 		dpaa2_queue_storage_free(dpaa2_q, RTE_MAX_LCORE);
-		rte_free(dpaa2_q);
 		priv->rx_err_vq = NULL;
 	}
 
-	rte_free(mc_q);
+	rte_free(priv->q_base);
+	priv->q_base = NULL;
 	return ret;
 }
 
@@ -696,10 +690,7 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 	PMD_INIT_FUNC_TRACE();
 
 	/* Queue allocation base */
-	if (priv->rx_vq[0]) {
-		/* Save base pointer before the loop NULLs rx_vq[] entries */
-		void *mc_q = priv->rx_vq[0];
-
+	if (priv->q_base) {
 		/* cleaning up queue storage */
 		for (i = 0; i < priv->nb_rx_queues; i++) {
 			dpaa2_q = priv->rx_vq[i];
@@ -734,12 +725,11 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 		if (priv->rx_err_vq) {
 			dpaa2_q = priv->rx_err_vq;
 			dpaa2_queue_storage_free(dpaa2_q, RTE_MAX_LCORE);
-			rte_free(dpaa2_q);
 			priv->rx_err_vq = NULL;
 		}
 
-		/*free memory for all queues (RX+TX) */
-		rte_free(mc_q);
+		rte_free(priv->q_base);
+		priv->q_base = NULL;
 	}
 }
 
@@ -1358,6 +1348,7 @@ dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 		dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
 
 	dpaa2_q->mb_pool = NULL;
+	dpaa2_q->fqid = DPAA2_INVALID_FQ_ID;
 }
 
 static int
@@ -3592,6 +3583,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	struct dpaa2_dev_priv *priv = eth_dev->data->dev_private;
 	struct dpni_buffer_layout layout;
 	int ret, hw_id, i;
+	uint16_t num_rx_queues;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -3601,10 +3593,10 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 			return priv->mem_ops_index;
 	}
 
-	dpni_dev = rte_malloc(NULL, sizeof(struct fsl_mc_io), 0);
+	dpni_dev = rte_zmalloc(NULL, sizeof(struct fsl_mc_io), 0);
 	if (!dpni_dev) {
 		DPAA2_PMD_ERR("Memory allocation failed for dpni device");
-		return -1;
+		return -ENOMEM;
 	}
 	dpni_dev->regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
 	eth_dev->process_private = dpni_dev;
@@ -3637,9 +3629,8 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	hw_id = dpaa2_dev->object_id;
 	ret = dpni_open(dpni_dev, CMD_PRI_LOW, hw_id, &priv->token);
 	if (ret) {
-		DPAA2_PMD_ERR(
-			     "Failure in opening dpni@%d with err code %d",
-			     hw_id, ret);
+		DPAA2_PMD_ERR("Failure in opening dpni@%d with err code %d",
+			hw_id, ret);
 		rte_free(dpni_dev);
 		return ret;
 	}
@@ -3651,15 +3642,14 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	ret = dpni_reset(dpni_dev, CMD_PRI_LOW, priv->token);
 	if (ret) {
 		DPAA2_PMD_ERR("Failure cleaning dpni@%d with err code %d",
-			      hw_id, ret);
+			hw_id, ret);
 		goto init_err;
 	}
 
 	ret = dpni_get_attributes(dpni_dev, CMD_PRI_LOW, priv->token, &attr);
 	if (ret) {
-		DPAA2_PMD_ERR(
-			     "Failure in get dpni@%d attribute, err code %d",
-			     hw_id, ret);
+		DPAA2_PMD_ERR("Failure in get dpni@%d attribute, err code %d",
+			hw_id, ret);
 		goto init_err;
 	}
 
@@ -3671,7 +3661,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	}
 
 	ret = dpni_get_api_version(dpni_dev, CMD_PRI_LOW, &priv->dpni_ver_major,
-				   &priv->dpni_ver_minor);
+			&priv->dpni_ver_minor);
 	if (ret) {
 		DPAA2_PMD_ERR("Failure in get dpni@%d API version, err code %d",
 			hw_id, ret);
@@ -3696,8 +3686,11 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	for (i = 0; i < priv->max_cgs; i++)
 		priv->cgid_in_use[i] = 0;
 
-	for (i = 0; i < attr.num_rx_tcs; i++)
-		priv->nb_rx_queues += attr.num_queues;
+	num_rx_queues = (uint16_t)attr.num_rx_tcs * attr.num_queues;
+	if (num_rx_queues > MAX_RX_QUEUES)
+		DPAA2_PMD_WARN("Too many RXQs(%u) > %u, expose only the first %u",
+			num_rx_queues, MAX_RX_QUEUES, MAX_RX_QUEUES);
+	priv->nb_rx_queues = RTE_MIN(num_rx_queues, MAX_RX_QUEUES);
 
 	priv->nb_tx_queues = attr.num_tx_tcs * attr.num_channels;
 
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index f6ed79d8f1..ea7bf214ff 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -420,6 +420,7 @@ struct dpaa2_dev_priv {
 	uint8_t nb_tx_queues;
 	uint8_t nb_rx_queues;
 	uint32_t options;
+	struct dpaa2_queue *q_base;
 	void *rx_vq[MAX_RX_QUEUES];
 	void *tx_vq[MAX_TX_QUEUES];
 	struct rte_mempool *tx_sg_pool;
diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index 73ed4ff33b..f5752a6e0e 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -4915,7 +4915,7 @@ dpaa2_generic_flow_set(struct dpaa2_dev_flow *flow,
 				goto end_flow_set;
 
 			/* Configure FS table first*/
-			dist_size = priv->nb_rx_queues / priv->num_rx_tc;
+			dist_size = priv->dist_queues;
 			if (is_keycfg_configured & DPAA2_FLOW_FS_TYPE) {
 				ret = dpaa2_configure_fs_rss_table(priv,
 								   flow->tc_id,
-- 
2.43.0


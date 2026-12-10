Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181C4606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=HnntbGpc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CA85042ED4;
	Thu, 10 Dec 2026 13:30:31 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 60CA542DC3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 3E8CD600049B;
 Thu, 10 Dec 2026 13:30:06 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YuZAMK0wt9gH; Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id C47196000491;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com C47196000491
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905803;
 bh=eGvccGXLrHPhAioBi6dN3aKLSjPdqRjS1JiPpq2i9HA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=HnntbGpcmPsgrIzeOns75D7zElWAqD+of9Xr1q8gB7aJQp2yQyKRPv7VSFvW2YdVk
 /OR+46xASJLAvm7uw5zWDpTeuh3M4MIZqC5HONvEPKh70mS1hIc+CFaWGa6AS7O8Pc
 m/e6e7/rEvYmJ499xFYCQDglIULGRFN/ujb2fGVkxbOaYRqrcS3Mrw0XuYyTEa3tbW
 EfLNiYZXNQyFrRxmkHgqbuGVWYZM5ZXLMJPPVO697Y0X4thmA3JDBajxUAtCfdiKUs
 ljv/lkUUSNi91177SAxHUxkOIPwypzaOCoYrBvEhz3368YPLJ879aTqrto95wXMCbA
 qIoPHz0+foJcQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 483FA180022D;
 Thu, 10 Dec 2026 20:30:03 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 45/60] net/dpaa2: share Rx congestion groups per traffic class
Date: Thu, 10 Dec 2026 17:59:26 +0530
Message-ID: <20261210122942.1609436-46-prashant.gupta_3@nxp.com>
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

Assign one custom congestion group to each eligible Rx traffic class
instead of allocating a separate group for every Rx queue.

Track queue references and descriptor totals per TC. Set the shared
frame-based taildrop threshold to the sum of configured queue descriptor
counts, updating it on setup and release. Retain per-queue byte-based
taildrop for TCs without a custom congestion group.

Restore the previous shared threshold when queue programming fails and
track failed restoration for recovery before further configuration or
device enable.

Account Rx descriptors on successful setup and remove them on release
or close. Document the shared congestion-group policy.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  13 +
 doc/guides/rel_notes/release_27_03.rst |   3 +
 drivers/net/dpaa2/dpaa2_ethdev.c       | 349 ++++++++++++++-----------
 drivers/net/dpaa2/dpaa2_ethdev.h       |   9 +-
 4 files changed, 226 insertions(+), 148 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 940eb8d5d6..72fab138b8 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -791,6 +791,19 @@ For four Rx TCs with 64 queues each, only queues 0 through 127 are exposed:
 queues 0 through 63 belong to TC 0 and queues 64 through 127 belong to TC 1.
 This Rx mapping is independent of the Tx channel/TC mapping.
 
+Receive congestion groups
+-------------------------
+
+Rx queues in a TC share a custom congestion group when available.
+Its frame-based taildrop threshold is the sum of descriptor counts of
+successfully configured queues in that TC. Otherwise, per-queue byte-based
+taildrop applies. Disabling Rx taildrop disables both forms.
+
+Failed taildrop restoration or queue release is retried before queue setup,
+release or device enable (start or link up). Enable fails if recovery cannot
+complete. Event-bound queues must be detached before pending release can
+finish, and cannot be reattached until release succeeds.
+
 Transmit queue mapping
 ----------------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index fdcfc974fc..2d99e66982 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -90,6 +90,9 @@ New Features
   Fixed Rx queue exposure to cap at 128 queues while preserving
   hardware traffic-class boundaries for queue mapping and flow steering.
 
+  Changed Rx taildrop from per-queue limits to a shared per-TC budget when
+  custom congestion groups are available.
+
   Removed the advertised ``RTE_ETH_TX_OFFLOAD_VLAN_INSERT`` capability
   and software VLAN insertion from the Tx paths.
   The implementation provided no hardware acceleration and added
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index d18d5da462..7ccb6af5e1 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -714,6 +714,7 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 						RTE_MAX_LCORE);
 			dpaa2_queue_storage_free(dpaa2_q,
 				RTE_MAX_LCORE);
+			total_nb_rx_desc -= dpaa2_q->nb_desc;
 			priv->rx_queue_cfg_valid[i] = false;
 			priv->rx_vq[i] = NULL;
 		}
@@ -953,6 +954,118 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+dpaa2_dev_rx_cg_taildrop_set(struct rte_eth_dev *dev, uint8_t tc, uint32_t nb_desc)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpni_taildrop taildrop = {0};
+	int ret;
+
+	taildrop.enable = nb_desc && !(priv->flags & DPAA2_RX_TAILDROP_OFF);
+	taildrop.units = DPNI_CONGESTION_UNIT_FRAMES;
+	taildrop.threshold = nb_desc;
+	ret = dpni_set_taildrop(dev->process_private, CMD_PRI_LOW, priv->token,
+		DPNI_CP_CONGESTION_GROUP, DPNI_QUEUE_RX, tc, tc, &taildrop);
+	if (ret) {
+		DPAA2_PMD_ERR("TC %u: failed to set shared taildrop to %u: %d",
+			tc, nb_desc, ret);
+	}
+	return ret;
+}
+
+static int
+dpaa2_dev_rx_cg_taildrop_restore(struct rte_eth_dev *dev, uint8_t tc)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	int ret;
+
+	ret = dpaa2_dev_rx_cg_taildrop_set(dev, tc, priv->cg_desc[tc].cg_nb_desc);
+	priv->cg_desc[tc].cg_dirty = !!ret;
+	if (ret)
+		DPAA2_PMD_ERR("TC %u: shared taildrop rollback failed; recovery required", tc);
+	return ret;
+}
+
+static int
+dpaa2_dev_rx_queue_release_pending(struct rte_eth_dev *dev, uint16_t rx_queue_id)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *dpaa2_q = priv->rx_vq[rx_queue_id];
+	struct fsl_mc_io *dpni = dev->process_private;
+	uint8_t options = 0;
+	uint32_t cg_nb_desc;
+	int ret;
+	struct dpni_queue cfg;
+
+	if (dpaa2_q->event_ctx.attached) {
+		DPAA2_PMD_ERR("Rx queue %u is still attached to an event destination",
+			rx_queue_id);
+		return -EBUSY;
+	}
+	if (priv->rx_queue_cfg_valid[rx_queue_id])
+		cfg = priv->rx_queue_cfg[rx_queue_id];
+	else
+		memset(&cfg, 0, sizeof(cfg));
+	PMD_INIT_FUNC_TRACE();
+
+	if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
+		options = DPNI_QUEUE_OPT_CLEAR_CGID;
+		cfg.cgid = dpaa2_q->cgid;
+		cg_nb_desc = priv->cg_desc[cfg.cgid].cg_nb_desc - dpaa2_q->nb_desc;
+		ret = dpaa2_dev_rx_cg_taildrop_set(dev, cfg.cgid, cg_nb_desc);
+		if (ret)
+			return ret;
+
+		ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
+			dpaa2_q->tc_index, dpaa2_q->flow_id, options, &cfg);
+		if (ret) {
+			DPAA2_PMD_ERR("Unable to clear CGR from q=%u err=%d", dpaa2_q->fqid, ret);
+			dpaa2_dev_rx_cg_taildrop_restore(dev, cfg.cgid);
+			return ret;
+		}
+		priv->cg_desc[cfg.cgid].cg_nb_desc = cg_nb_desc;
+		priv->cg_desc[cfg.cgid].cgid_in_use--;
+		dpaa2_q->cgid = DPAA2_INVALID_CGID;
+	}
+	total_nb_rx_desc -= dpaa2_q->nb_desc;
+	dpaa2_q->nb_desc = 0;
+	priv->rx_queue_cfg_valid[rx_queue_id] = false;
+
+	/* keep the DPCON on the FQ across a reconfigure; freed at dev_close */
+	if (dpaa2_q->napi_dpcon)
+		dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
+
+	dpaa2_q->mb_pool = NULL;
+	dpaa2_q->fqid = DPAA2_INVALID_FQ_ID;
+	priv->rx_release_pending[rx_queue_id] = false;
+	return 0;
+}
+
+static int
+dpaa2_dev_rx_cg_taildrop_sync(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	uint8_t tc;
+	uint16_t qid;
+	int ret;
+
+	for (tc = 0; tc < MAX_TCS; tc++) {
+		if (!priv->cg_desc[tc].cg_dirty)
+			continue;
+		ret = dpaa2_dev_rx_cg_taildrop_restore(dev, tc);
+		if (ret)
+			return ret;
+	}
+	for (qid = 0; qid < priv->nb_rx_queues; qid++) {
+		if (!priv->rx_release_pending[qid])
+			continue;
+		ret = dpaa2_dev_rx_queue_release_pending(dev, qid);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
 /* Function to setup RX flow information. It contains traffic class ID,
  * flow ID, destination configuration etc.
  */
@@ -971,9 +1084,11 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	struct dpni_queue cfg;
 	struct dpni_queue_id qid;
 	uint8_t options = 0;
-	uint8_t flow_id;
-	uint16_t queue_id;
-	int i, ret;
+	uint16_t queue_id, flow_id;
+	uint32_t cg_nb_desc = 0;
+	struct dpni_taildrop taildrop;
+	struct dpaa2_rx_cg_desc *cg_desc = NULL;
+	int ret;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -985,6 +1100,10 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		DPAA2_PMD_ERR("Detach Rx queue %u before reconfiguration", rx_queue_id);
 		return -EBUSY;
 	}
+	ret = dpaa2_dev_rx_cg_taildrop_sync(dev);
+	if (ret)
+		return ret;
+
 	if (!mb_pool || mb_pool->ops_index != priv->mem_ops_index || !mb_pool->pool_data) {
 		DPAA2_PMD_ERR("Rx queue %u requires a DPAA2 mempool", rx_queue_id);
 		return -EINVAL;
@@ -1006,15 +1125,18 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 			return ret;
 	}
 
-	total_nb_rx_desc += nb_rx_desc;
-	if (total_nb_rx_desc > MAX_NB_RX_DESC_IN_PEB &&
-	    (priv->options & DPNI_OPT_V1_PFDR_IN_PEB)) {
-		DPAA2_PMD_WARN("RX descriptor exceeds limit(%d) to load PFDR in PEB",
-			       MAX_NB_RX_DESC_IN_PEB);
-		DPAA2_PMD_WARN("Suggest removing 0x%08x from DPNI creating options(0x%08x)",
-			       DPNI_OPT_V1_PFDR_IN_PEB, priv->options);
-		DPAA2_PMD_WARN("Or reduce RX descriptor number(%d) per queue",
-			       nb_rx_desc);
+	if (!priv->rx_queue_cfg_valid[rx_queue_id]) {
+		/* Release leaves destination and FLC programmed in hardware. */
+		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
+			dpaa2_q->tc_index, dpaa2_q->flow_id, &cfg, &qid);
+		if (ret) {
+			DPAA2_PMD_ERR("rxq %u: failed to read configuration: %d",
+				rx_queue_id, ret);
+			return ret;
+		}
+		cfg.cgid = DPAA2_INVALID_CGID;
+	} else {
+		cfg = priv->rx_queue_cfg[rx_queue_id];
 	}
 
 	dpaa2_q->offloads = rx_conf->offloads;
@@ -1028,15 +1150,14 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 	if (dev->data->dev_conf.intr_conf.rxq && !dpaa2_q->napi_dpcon) {
 		dpaa2_q->napi_dpcon = rte_dpaa2_alloc_dpcon_dev();
 		if (!dpaa2_q->napi_dpcon) {
-			DPAA2_PMD_ERR("rxq %d: no DPCON for rx-queue interrupts",
-				      rx_queue_id);
+			DPAA2_PMD_ERR("rxq %d: no DPCON for rx-queue interrupts", rx_queue_id);
 			ret = -ENODEV;
 			goto err_free_dpcon;
 		}
 		dpcon_allocated = true;
 		/* the DPCON must be enabled to generate CDAN notifications */
 		ret = dpcon_enable(&dpaa2_q->napi_dpcon->dpcon, CMD_PRI_LOW,
-				   dpaa2_q->napi_dpcon->token);
+				dpaa2_q->napi_dpcon->token);
 		if (ret) {
 			DPAA2_PMD_ERR("rxq %d: dpcon_enable: %d", rx_queue_id, ret);
 			goto err_free_dpcon;
@@ -1058,14 +1179,11 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 		cfg.destination.id = dpaa2_q->napi_dpcon->dpcon_id;
 	}
 
-	if (cfg.cgid == DPAA2_INVALID_CGID) {
-		/* check if a private cgr available. */
-		for (i = 0; i < priv->max_cgs; i++) {
-			if (!priv->cgid_in_use[i]) {
-				cfg.cgid = i;
-				break;
-			}
-		}
+	if (dpaa2_q->tc_index < priv->max_cgs && dpaa2_q->tc_index < MAX_TCS) {
+		cfg.cgid = dpaa2_q->tc_index;
+		cg_desc = &priv->cg_desc[cfg.cgid];
+	} else {
+		cfg.cgid = DPAA2_INVALID_CGID;
 	}
 
 	if (cfg.cgid != DPAA2_INVALID_CGID)
@@ -1091,93 +1209,57 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
 				&cfg.flc.value);
 		}
 	}
+	if (cg_desc) {
+		cg_nb_desc = cg_desc->cg_nb_desc - dpaa2_q->nb_desc + nb_rx_desc;
+		ret = dpaa2_dev_rx_cg_taildrop_set(dev, cfg.cgid, cg_nb_desc);
+		if (ret)
+			goto err_free_dpcon;
+	}
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
 			dpaa2_q->tc_index, flow_id, options, &cfg);
 	if (ret) {
 		DPAA2_PMD_ERR("Error in setting the rx flow: = %d", ret);
+		if (cfg.cgid != DPAA2_INVALID_CGID)
+			dpaa2_dev_rx_cg_taildrop_restore(dev, cfg.cgid);
 		goto err_free_dpcon;
 	}
+	if (cg_desc) {
+		if (!priv->rx_queue_cfg_valid[rx_queue_id])
+			cg_desc->cgid_in_use++;
+		cg_desc->cg_nb_desc = cg_nb_desc;
+	}
 	priv->rx_queue_cfg[rx_queue_id] = cfg;
 	priv->rx_queue_cfg_valid[rx_queue_id] = true;
 	dpaa2_q->cgid = cfg.cgid;
-	if (cfg.cgid != DPAA2_INVALID_CGID)
-		priv->cgid_in_use[cfg.cgid] = 1;
 	/* The committed queue now owns this destination, even if taildrop fails. */
 	dpcon_allocated = false;
 
-	dpaa2_q->nb_desc = nb_rx_desc;
-
-	if (!(priv->flags & DPAA2_RX_TAILDROP_OFF)) {
-		struct dpni_taildrop taildrop;
-
-		taildrop.enable = 1;
-		/* Private CGR will use tail drop length as nb_rx_desc.
-		 * for rest cases we can use standard byte based tail drop.
-		 * There is no HW restriction, but number of CGRs are limited,
-		 * hence this restriction is placed.
-		 */
-		if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
-			/*enabling per rx queue congestion control */
-			taildrop.threshold = nb_rx_desc;
-			taildrop.units = DPNI_CONGESTION_UNIT_FRAMES;
-			taildrop.oal = 0;
-			DPAA2_PMD_DEBUG("Enabling CG Tail Drop on queue = %d",
-					rx_queue_id);
-			ret = dpni_set_taildrop(dpni, CMD_PRI_LOW, priv->token,
-						DPNI_CP_CONGESTION_GROUP,
-						DPNI_QUEUE_RX,
-						dpaa2_q->tc_index,
-						dpaa2_q->cgid, &taildrop);
-		} else {
-			/*enabling per rx queue congestion control */
+	if (cfg.cgid == DPAA2_INVALID_CGID) {
+		memset(&taildrop, 0, sizeof(taildrop));
+		if (!(priv->flags & DPAA2_RX_TAILDROP_OFF)) {
+			taildrop.enable = 1;
 			taildrop.threshold = CONG_THRESHOLD_RX_BYTES_Q;
 			taildrop.units = DPNI_CONGESTION_UNIT_BYTES;
 			taildrop.oal = CONG_RX_OAL;
-			DPAA2_PMD_DEBUG("Enabling Byte based Drop on queue= %d",
-					rx_queue_id);
-			ret = dpni_set_taildrop(dpni, CMD_PRI_LOW, priv->token,
-						DPNI_CP_QUEUE, DPNI_QUEUE_RX,
-						dpaa2_q->tc_index, flow_id,
-						&taildrop);
-		}
-		if (ret) {
-			DPAA2_PMD_ERR("Error in setting taildrop. err=(%d)",
-				ret);
-			goto err_free_dpcon;
-		}
-	} else { /* Disable tail Drop */
-		struct dpni_taildrop taildrop = {0};
-		DPAA2_PMD_INFO("Tail drop is disabled on queue");
-
-		taildrop.enable = 0;
-		if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
-			ret = dpni_set_taildrop(dpni, CMD_PRI_LOW, priv->token,
-					DPNI_CP_CONGESTION_GROUP, DPNI_QUEUE_RX,
-					dpaa2_q->tc_index,
-					dpaa2_q->cgid, &taildrop);
-		} else {
-			ret = dpni_set_taildrop(dpni, CMD_PRI_LOW, priv->token,
-					DPNI_CP_QUEUE, DPNI_QUEUE_RX,
-					dpaa2_q->tc_index, flow_id, &taildrop);
 		}
+		ret = dpni_set_taildrop(dpni, CMD_PRI_LOW, priv->token,
+			DPNI_CP_QUEUE, DPNI_QUEUE_RX, dpaa2_q->tc_index, flow_id, &taildrop);
 		if (ret) {
-			DPAA2_PMD_ERR("Error in setting taildrop. err=(%d)",
-				ret);
+			DPAA2_PMD_ERR("Error in setting taildrop. err=(%d)", ret);
 			goto err_free_dpcon;
 		}
 	}
-	if (!priv->rx_queue_cfg_valid[rx_queue_id]) {
-		/* Release leaves destination and FLC programmed in hardware. */
-		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
-				dpaa2_q->tc_index, dpaa2_q->flow_id, &cfg, &qid);
-		if (ret) {
-			DPAA2_PMD_ERR("rxq %u: failed to read configuration: %d",
-				rx_queue_id, ret);
-			goto err_free_dpcon;
-		}
-		cfg.cgid = DPAA2_INVALID_CGID;
-	} else {
-		cfg = priv->rx_queue_cfg[rx_queue_id];
+
+	total_nb_rx_desc += (int)nb_rx_desc - dpaa2_q->nb_desc;
+	dpaa2_q->nb_desc = nb_rx_desc;
+	if (total_nb_rx_desc > MAX_NB_RX_DESC_IN_PEB &&
+	    (priv->options & DPNI_OPT_V1_PFDR_IN_PEB)) {
+		DPAA2_PMD_WARN("RX descriptor exceeds limit(%d) to load PFDR in PEB",
+			       MAX_NB_RX_DESC_IN_PEB);
+		DPAA2_PMD_WARN("Suggest removing 0x%08x from DPNI creating options(0x%08x)",
+			       DPNI_OPT_V1_PFDR_IN_PEB, priv->options);
+		DPAA2_PMD_WARN("Or reduce RX descriptor number(%d) per queue",
+			       nb_rx_desc);
 	}
 
 	dpaa2_q->mb_pool = mb_pool;
@@ -1209,8 +1291,8 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	struct fsl_mc_io *dpni = dev->process_private;
 	struct dpni_queue tx_conf_cfg;
 	struct dpni_queue tx_flow_cfg;
-	uint8_t options = 0, flow_id;
-	uint16_t channel_id;
+	uint8_t options = 0;
+	uint16_t channel_id, flow_id;
 	struct dpni_queue_id qid;
 	uint32_t tc_id, tx_fqid;
 	int ret;
@@ -1349,49 +1431,16 @@ dpaa2_dev_rx_queue_intr_unbind(struct dpaa2_queue *dpaa2_q)
 static void
 dpaa2_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 {
-	struct dpaa2_queue *dpaa2_q = dev->data->rx_queues[rx_queue_id];
-	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
-	struct fsl_mc_io *dpni = dev->process_private;
-	uint8_t options = 0;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	int ret;
-	struct dpni_queue cfg;
 
 	PMD_INIT_FUNC_TRACE();
 
-	if (dpaa2_q->event_ctx.attached) {
-		DPAA2_PMD_ERR("Detach Rx queue %u before release", rx_queue_id);
-		return;
-	}
-	if (priv->rx_queue_cfg_valid[rx_queue_id])
-		cfg = priv->rx_queue_cfg[rx_queue_id];
-	else
-		memset(&cfg, 0, sizeof(cfg));
-
-	if (dpaa2_q->cgid != DPAA2_INVALID_CGID) {
-		options = DPNI_QUEUE_OPT_CLEAR_CGID;
-		cfg.cgid = dpaa2_q->cgid;
-
-		ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token,
-				     DPNI_QUEUE_RX,
-				     dpaa2_q->tc_index, dpaa2_q->flow_id,
-				     options, &cfg);
-		if (ret) {
-			DPAA2_PMD_ERR("Unable to clear CGR from q=%u err=%d",
-					dpaa2_q->fqid, ret);
-			return;
-		}
-		priv->cgid_in_use[dpaa2_q->cgid] = 0;
-		dpaa2_q->cgid = DPAA2_INVALID_CGID;
-	}
-	total_nb_rx_desc -= dpaa2_q->nb_desc;
-	priv->rx_queue_cfg_valid[rx_queue_id] = false;
-
-	/* keep the DPCON on the FQ across a reconfigure; freed at dev_close */
-	if (dpaa2_q->napi_dpcon)
-		dpaa2_dev_rx_queue_intr_unbind(dpaa2_q);
-
-	dpaa2_q->mb_pool = NULL;
-	dpaa2_q->fqid = DPAA2_INVALID_FQ_ID;
+	/* Ethdev clears its queue pointer even when this callback cannot finish. */
+	priv->rx_release_pending[rx_queue_id] = true;
+	ret = dpaa2_dev_rx_cg_taildrop_sync(dev);
+	if (ret)
+		DPAA2_PMD_ERR("rxq %u: release deferred after error %d", rx_queue_id, ret);
 }
 
 static int
@@ -1629,6 +1678,10 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 		return -EPERM;
 	}
 
+	ret = dpaa2_dev_rx_cg_taildrop_sync(dev);
+	if (ret)
+		return ret;
+
 	/* napi: FQs are scheduled to their DPCON at rx_queue_setup, not here; just
 	 * select the channel burst (the worker subscribes its portal later)
 	 */
@@ -2250,7 +2303,7 @@ dpaa2_dev_xstats_get(struct rte_eth_dev *dev,
 	struct rte_eth_xstat *xstats, unsigned int n)
 {
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
-	unsigned int i = 0, j = 0, num = RTE_DIM(dpaa2_xstats_strings);
+	unsigned int i = 0, num = RTE_DIM(dpaa2_xstats_strings);
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	union dpni_statistics value[13] = {};
 	struct dpni_rx_tc_policing_cfg cfg;
@@ -2283,17 +2336,11 @@ dpaa2_dev_xstats_get(struct rte_eth_dev *dev,
 	if (retcode)
 		goto err;
 
-	for (j = 0; j < priv->max_cgs; j++) {
-		if (!priv->cgid_in_use[j]) {
-			/* Get Counters from page_4*/
-			retcode = dpni_get_statistics(dpni, CMD_PRI_LOW,
-						      priv->token,
-						      4, 0, &value[4]);
-			if (retcode)
-				goto err;
-			break;
-		}
-	}
+	/* Get Counters from page_4, as in dpaa2_xstats_get_by_id(). */
+	retcode = dpni_get_statistics(dpni, CMD_PRI_LOW, priv->token,
+				      4, 0, &value[4]);
+	if (retcode)
+		goto err;
 
 	for (tc = 0; tc < priv->num_rx_tc; tc++) {
 		retcode = dpni_get_rx_tc_policing(dpni, CMD_PRI_LOW,
@@ -2578,6 +2625,9 @@ dpaa2_dev_set_link_up(struct rte_eth_dev *dev)
 
 	/* Enable link if not already enabled */
 	if (!en) {
+		ret = dpaa2_dev_rx_cg_taildrop_sync(dev);
+		if (ret)
+			return ret;
 		ret = dpni_enable(dpni, CMD_PRI_LOW, priv->token);
 		if (ret) {
 			DPAA2_PMD_ERR("Interface Link UP failed (%d)", ret);
@@ -3018,8 +3068,9 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	dpaa2_ethq = eth_priv->rx_vq[eth_rx_queue_id];
 	ctx = &dpaa2_ethq->event_ctx;
 	flow_id = dpaa2_ethq->flow_id;
-	if (ctx->attached || dpaa2_ethq->napi_dpcon) {
-		DPAA2_PMD_ERR("Rx queue %d already has an event or interrupt destination",
+	if (ctx->attached || dpaa2_ethq->napi_dpcon ||
+		eth_priv->rx_release_pending[eth_rx_queue_id]) {
+		DPAA2_PMD_ERR("Rx queue %d already has a destination or pending release",
 			eth_rx_queue_id);
 		return -EBUSY;
 	}
@@ -3848,8 +3899,12 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	else
 		priv->max_cgs = 0;
 
-	for (i = 0; i < priv->max_cgs; i++)
-		priv->cgid_in_use[i] = 0;
+	memset(priv->cg_desc, 0, sizeof(struct dpaa2_rx_cg_desc) * MAX_TCS);
+	memset(priv->rx_release_pending, 0, sizeof(priv->rx_release_pending));
+	if (priv->max_cgs && priv->max_cgs < priv->num_rx_tc) {
+		DPAA2_PMD_WARN("Only %u CGIDs for %u Rx TCs; remaining TCs use queue taildrop",
+			priv->max_cgs, priv->num_rx_tc);
+	}
 
 	num_rx_queues = (uint16_t)attr.num_rx_tcs * attr.num_queues;
 	if (num_rx_queues > MAX_RX_QUEUES)
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index bea67ecca4..47055239b1 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -410,6 +410,12 @@ struct extract_s {
 	uint8_t *tc_extract_param[MAX_TCS];
 };
 
+struct dpaa2_rx_cg_desc {
+	uint8_t cgid_in_use;
+	uint32_t cg_nb_desc;
+	bool cg_dirty;
+};
+
 struct dpaa2_dev_priv {
 	void *hw;
 	int32_t hw_id;
@@ -440,7 +446,8 @@ struct dpaa2_dev_priv {
 	uint8_t num_channels;
 	uint8_t en_loose_ordered;
 	uint8_t max_cgs;
-	uint8_t cgid_in_use[MAX_RX_QUEUES];
+	struct dpaa2_rx_cg_desc cg_desc[MAX_TCS];
+	bool rx_release_pending[MAX_RX_QUEUES];
 	uint16_t evq_attach_num;
 
 	/* Current hash distribution size per RX TC, written by
-- 
2.43.0


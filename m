Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B51606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=kQPCE1xU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CA76542E60;
	Thu, 10 Dec 2026 13:30:13 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 00196427A5
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:00 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id CDFB5600049D;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0_TynJZ08tzw; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 0C0F2600048F;
 Thu, 10 Dec 2026 13:29:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 0C0F2600048F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905797;
 bh=JssHqovD67GU+NhHb17eq7W5NPbYv1VM85Cfa072RBM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=kQPCE1xUAMmtmFm8HpOQvBaKZHgFn44ovos7g2wkWowgPxk3rWzGbApw47XTutrQ1
 0svk5yUhHyC8Fraqa70EqjtFXqLbTDsim/MGV0vjuj3lmer0CUvcaEREsWcsJZCaAs
 MIhQUvuONVJgcfjvKH0rB+Oca+M6eLVOynlJkkdT5ONYU0G7teNZBreCtgR8GdAuhg
 +/4igci6arW/DrQzZLl2WFtU0/+4/+T1Owe8fgMtViiAMfcI4O9IcuOOlrhFdi3Ytg
 X+L5LoMTEF2AVWo5Mr2VvCKvwHUuGxmC1uB/li8dg67BtTXf7PcF2VTKmuZgS3SnUy
 9U2ale9hPVV8w==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 873F21800229;
 Thu, 10 Dec 2026 20:29:56 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 24/60] net/dpaa2: align Tx queues and TM with channel topology
Date: Thu, 10 Dec 2026 17:59:05 +0530
Message-ID: <20261210122942.1609436-25-prashant.gupta_3@nxp.com>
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

Expose one Tx queue per channel and traffic class, using sender flow
zero. Limit the exposed topology to 16 channels and 128 Tx queues,
retaining complete sets of traffic classes for each exposed channel.

Initialize Tx and confirmation queue identifiers during allocation.
Use the FQID to identify configured Tx queues and publish it only
after queue, congestion and confirmation setup succeeds.

Validate TM node IDs, parent levels and child limits. Reuse available
channel IDs and require a leaf for every configured Tx queue.
Reset TC assignment on each commit, update confirmation mappings
alongside Tx queues and propagate queue configuration failures.

Freeze the mapping after the first successful hardware enable through
either port start or link-up. Keep it frozen across stop/start cycles
and failures in subsequent start steps, preventing remapping from
abandoning pending Tx confirmations. Close and reprobe the device to
build a new hierarchy.

Disable channel shaping when no profile is assigned, so a reused
channel does not retain the previous node's rate limit.

Document the Tx mapping and TM requirements. Replace the start-stop
TM example with the required initialization order: configure the port,
set up queues, commit the hierarchy, then start the port.

Preserve the unified queue allocation, Rx mapping and existing
software congestion handling.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              | 158 +++++++++++-----------
 doc/guides/rel_notes/release_27_03.rst |   6 +
 drivers/net/dpaa2/dpaa2_ethdev.c       |  88 +++++++-----
 drivers/net/dpaa2/dpaa2_ethdev.h       |   5 +-
 drivers/net/dpaa2/dpaa2_tm.c           | 180 +++++++++++++++++++------
 5 files changed, 285 insertions(+), 152 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index a9093f6cad..bbcc5a3442 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -760,6 +760,43 @@ For four Rx TCs with 64 queues each, only queues 0 through 127 are exposed:
 queues 0 through 63 belong to TC 0 and queues 64 through 127 belong to TC 1.
 This Rx mapping is independent of the Tx channel/TC mapping.
 
+Transmit queue mapping
+----------------------
+
+The PMD exposes one Tx queue per channel/traffic-class (TC) pair and always
+uses sender flow zero. For ``C`` exposed channels and ``T`` Tx TCs per
+channel, the maximum number of Tx queues is ``C * T``. The default mapping
+for Tx queue ``q`` is::
+
+   channel = q / T
+   tc      = q % T
+   flow    = 0
+
+The division above is integer division. For two channels and four TCs,
+the eight Tx queues are mapped as follows:
+
+.. csv-table::
+   :header: "Tx queue", "Channel", "TC", "Flow"
+
+   0, 0, 0, 0
+   1, 0, 1, 0
+   2, 0, 2, 0
+   3, 0, 3, 0
+   4, 1, 0, 0
+   5, 1, 1, 0
+   6, 1, 2, 0
+   7, 1, 3, 0
+
+The PMD exposes at most 16 channels and 128 Tx queues. If needed, it reduces
+the number of exposed channels so that every exposed channel retains all
+its TCs. Configuring fewer Tx queues uses a prefix of the mapping.
+
+This mapping applies both with and without ``DPNI_OPT_SINGLE_SENDER``.
+Additional sender flows provided by the DPNI are not exposed as ethdev
+Tx queues; ``num_queues`` still determines the Rx distribution resources.
+Tx confirmation uses the same channel, TC and flow as the corresponding
+Tx queue. Each Tx queue has its own congestion notification buffer.
+
 .. _dpaa2_dptmapi:
 
 Traffic Management API
@@ -772,20 +809,32 @@ configure the following features:
 
 #. Traffic shaping
 
-Internally TM is represented by a hierarchy (tree) of nodes.
-Node which has a parent is called a leaf whereas node without
-parent is called a non-leaf (root).
+Internally TM is represented by a three-level hierarchy:
+the port (root), channels (non-leaf nodes), and Tx queues (leaf nodes).
 
 Nodes hold following types of settings:
 
 - for egress scheduler configuration: weight
 - for egress rate limiter: private shaper
 
-Hierarchy is always constructed from the top, i.e first a root node is added
-then some number of leaf nodes. Number of leaf nodes cannot exceed number
-of configured tx queues.
-
-After hierarchy is complete it can be committed.
+Construct the hierarchy from the root, adding channel nodes before their
+Tx queue leaves. Each configured Tx queue must have exactly one leaf, whose
+node ID is the Tx queue ID. Non-leaf IDs must be outside the configured
+Tx queue ID range. Each channel supports at most one leaf per Tx TC.
+
+Commit the complete hierarchy before the port is enabled for the first time.
+Once enabled, the mapping remains frozen, including after a stop or a failure
+in a later start step. Further hierarchy commits return ``EBUSY``.
+Enabling the DPNI through link-up also freezes the mapping.
+Stopping or reconfiguring the port does not unlock the mapping;
+close and reprobe the device to build a new hierarchy.
+TM replaces the default mapping: a leaf uses its parent channel, a TC assigned
+in priority order, and sender flow zero. Channel IDs are allocated from the
+lowest available ID when channel nodes are added. Tx confirmation and congestion
+notifications follow the new mapping. Incomplete hierarchies are rejected
+to prevent unmapped queues from sharing a remapped channel/TC.
+Channels without a shaper profile have shaping disabled during commit,
+so a reused channel does not inherit a previous node's rate limit.
 
 For an additional description please refer to DPDK :doc:`/prog_guide/ethdev/traffic_management`.
 
@@ -794,85 +843,40 @@ Supported Features
 
 The following capabilities are supported:
 
-- Level0 (root node), Level1 and Level2 are supported.
-- 1 private shaper at root node (port level) is supported.
-- 8 TX queues per port supported (1 channel per port)
-- Both SP and WFQ scheduling mechanisms are supported on all 8 queues.
+- Level 0 (port), level 1 (channel) and level 2 (Tx queue) are supported.
+- Private shaping is supported at port and channel levels, not per leaf.
+- The channel and TC counts depend on the DPNI attributes and PMD limits.
+  TM supports DPNIs with up to 8 Tx TCs per channel; larger TC configurations
+  are not supported by this TM implementation.
+- SP and WFQ scheduling mechanisms are supported between TCs in a channel.
 - Congestion notification is supported. It means if there is congestion on
     the network, DPDK driver will not enqueue any packet (no taildrop or WRED)
 
   User can also check node, level capabilities using testpmd commands.
 
-Usage example
-~~~~~~~~~~~~~
+Application setup
+~~~~~~~~~~~~~~~~~
 
 For a detailed usage description please refer to :ref:`testpmd_traffic_management`.
 
-#. Run testpmd as follows:
-
-   .. code-block:: console
-
-	./dpdk-testpmd  -l 0-3 -n 1 -- -i --portmask 0x3 --nb-cores=1 --txq=4 --rxq=4
-
-#. Stop all ports:
-
-   .. code-block:: console
-
-	testpmd> port stop all
-
-#. Add shaper profile:
+#. Call ``rte_eth_dev_configure()`` and set up all configured Rx and Tx queues.
+   Do not start the port or enable it through link-up yet.
 
-   One port level shaper and strict priority on all 4 queues of port 0:
+#. Add any private shaper profiles with ``rte_tm_shaper_profile_add()``.
 
-   .. code-block:: console
-
-	add port tm node shaper profile 0 1 104857600 64 100 0 0
-	add port tm nonleaf node 0 8 -1 0 1 0 1 1 1 0
-	add port tm leaf node 0 0 8 0 1 1 -1 0 0 0 0
-	add port tm leaf node 0 1 8 1 1 1 -1 0 0 0 0
-	add port tm leaf node 0 2 8 2 1 1 -1 0 0 0 0
-	add port tm leaf node 0 3 8 3 1 1 -1 0 0 0 0
-	port tm hierarchy commit 0 no
-
-	or
-
-   One port level shaper and WFQ on all 4 queues of port 0:
-
-   .. code-block:: console
-
-	add port tm node shaper profile 0 1 104857600 64 100 0 0
-	add port tm nonleaf node 0 8 -1 0 1 0 1 1 1 0
-	add port tm leaf node 0 0 8 0 200 1 -1 0 0 0 0
-	add port tm leaf node 0 1 8 0 300 1 -1 0 0 0 0
-	add port tm leaf node 0 2 8 0 400 1 -1 0 0 0 0
-	add port tm leaf node 0 3 8 0 500 1 -1 0 0 0 0
-	port tm hierarchy commit 0 no
-
-#. Create flows as per the source IP addresses:
-
-   .. code-block:: console
+#. Use ``rte_tm_node_add()`` to add the root, its channels, and a leaf for
+   every configured Tx queue. For four Tx queues on a DPNI with at least
+   four TCs per channel, use root ID 8 at level 0, channel ID 9 at level 1,
+   and leaf IDs 0 through 3 at level 2, all parented by node 9.
+   Distinct leaf priorities select strict priority; equal priorities form
+   a weighted group using the leaf weights.
 
-	flow create 1 group 0 priority 1 ingress pattern ipv4 src is \
-	10.10.10.1 / end actions queue index 0 / end
-	flow create 1 group 0 priority 2 ingress pattern ipv4 src is \
-	10.10.10.2 / end actions queue index 1 / end
-	flow create 1 group 0 priority 3 ingress pattern ipv4 src is \
-	10.10.10.3 / end actions queue index 2 / end
-	flow create 1 group 0 priority 4 ingress pattern ipv4 src is \
-	10.10.10.4 / end actions queue index 3 / end
-
-#. Start all ports
-
-   .. code-block:: console
-
-	testpmd> port start all
-
-
-
-#. Enable forwarding
-
-   .. code-block:: console
+#. Call ``rte_tm_hierarchy_commit()`` and check its return value.
+   Do not start traffic after a failed commit; correct the hierarchy and
+   successfully commit it before starting.
 
-		testpmd> start
+#. Call ``rte_eth_dev_start()`` and begin forwarding only after it succeeds.
 
-#. Inject the traffic on port1 as per the configured flows, you will see shaped and scheduled forwarded traffic on port0
+The usual testpmd sequence of starting ports, stopping them, and then
+committing TM is not supported by this driver. The application's setup must
+provide a TM commit point between queue setup and the first hardware enable.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index b5a92f853a..2de13e8ac1 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -66,6 +66,12 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Aligned Tx queue mapping with the DPNI channel/traffic-class topology,
+  exposing one sender-flow-zero queue per pair, up to 16 channels and
+  128 queues while retaining complete TC sets.
+  Hierarchy commits are restricted to before the first hardware enable;
+  stopping the port does not permit Tx remapping.
+
   Fixed Rx queue exposure to cap at 128 queues while preserving
   hardware traffic-class boundaries for queue mapping and flow steering.
 
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index e433965176..7084275ef6 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -591,7 +591,9 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 
 	for (i = 0; i < priv->nb_tx_queues; i++) {
 		mc_q->eth_data = dev->data;
-		mc_q->flow_id = DPAA2_INVALID_FLOW_ID;
+		mc_q->tc_index = i % priv->num_tx_tc;
+		mc_q->flow_id = 0;
+		mc_q->fqid = DPAA2_INVALID_FQ_ID;
 		priv->tx_vq[i] = mc_q++;
 		dpaa2_q = (struct dpaa2_queue *)priv->tx_vq[i];
 		dpaa2_q->cscn = rte_zmalloc(NULL, sizeof(struct qbman_result),
@@ -607,8 +609,9 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 		/*Setup tx confirmation queues*/
 		for (i = 0; i < priv->nb_tx_queues; i++) {
 			mc_q->eth_data = dev->data;
-			mc_q->tc_index = i;
+			mc_q->tc_index = i % priv->num_tx_tc;
 			mc_q->flow_id = 0;
+			mc_q->fqid = DPAA2_INVALID_FQ_ID;
 			priv->tx_conf_vq[i] = mc_q++;
 			dpaa2_q = priv->tx_conf_vq[i];
 			ret = dpaa2_queue_storage_alloc(dpaa2_q,
@@ -1176,55 +1179,50 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	uint8_t options = 0, flow_id;
 	uint16_t channel_id;
 	struct dpni_queue_id qid;
-	uint32_t tc_id;
+	uint32_t tc_id, tx_fqid;
 	int ret;
 	uint64_t iova;
 
 	PMD_INIT_FUNC_TRACE();
 
-	dpaa2_q->nb_desc = UINT16_MAX;
-	dpaa2_q->offloads = tx_conf->offloads;
-
 	/* Return if queue already configured */
-	if (dpaa2_q->flow_id != DPAA2_INVALID_FLOW_ID) {
+	if (dpaa2_q->fqid != DPAA2_INVALID_FQ_ID) {
+		DPAA2_PMD_WARN("%s: TXQ[%d] has been setup",
+			dev->data->name, tx_queue_id);
 		dev->data->tx_queues[tx_queue_id] = dpaa2_q;
 		return 0;
 	}
 
+	dpaa2_q->nb_desc = nb_tx_desc;
+	dpaa2_q->offloads = tx_conf->offloads;
 	memset(&tx_conf_cfg, 0, sizeof(struct dpni_queue));
 	memset(&tx_flow_cfg, 0, sizeof(struct dpni_queue));
 
-	tc_id = tx_queue_id % priv->num_tx_tc;
-	channel_id = (uint8_t)(tx_queue_id / priv->num_tx_tc) % priv->num_channels;
-	flow_id = 0;
+	tc_id = dpaa2_q->tc_index;
+	channel_id = tx_queue_id / priv->num_tx_tc;
+	flow_id = dpaa2_q->flow_id;
 
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_TX,
-			((channel_id << 8) | tc_id), flow_id, options, &tx_flow_cfg);
+			DPNI_BUILD_PARAM(channel_id, tc_id), flow_id, options, &tx_flow_cfg);
 	if (ret) {
 		DPAA2_PMD_ERR("Error in setting the tx flow: "
 			"tc_id=%d, flow=%d err=%d",
 			tc_id, flow_id, ret);
-			return ret;
+		return ret;
 	}
 
-	dpaa2_q->flow_id = flow_id;
-
-	dpaa2_q->tc_index = tc_id;
-
 	ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
-			DPNI_QUEUE_TX, ((channel_id << 8) | dpaa2_q->tc_index),
-			dpaa2_q->flow_id, &tx_flow_cfg, &qid);
+			DPNI_QUEUE_TX, DPNI_BUILD_PARAM(channel_id, tc_id),
+			flow_id, &tx_flow_cfg, &qid);
 	if (ret) {
 		DPAA2_PMD_ERR("Error in getting LFQID err=%d", ret);
 		return ret;
 	}
-	dpaa2_q->fqid = qid.fqid;
+	tx_fqid = qid.fqid;
 
 	if (!(priv->flags & DPAA2_TX_CGR_OFF)) {
 		struct dpni_congestion_notification_cfg cong_notif_cfg = {0};
 
-		dpaa2_q->nb_desc = nb_tx_desc;
-
 		cong_notif_cfg.units = DPNI_CONGESTION_UNIT_FRAMES;
 		cong_notif_cfg.threshold_entry = nb_tx_desc;
 		/* Notify that the queue is not congested when the data in
@@ -1252,7 +1250,7 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 
 		ret = dpni_set_congestion_notification(dpni,
 				CMD_PRI_LOW, priv->token, DPNI_QUEUE_TX,
-				((channel_id << 8) | tc_id), &cong_notif_cfg);
+				DPNI_BUILD_PARAM(channel_id, tc_id), &cong_notif_cfg);
 		if (ret) {
 			DPAA2_PMD_ERR("Set TX congestion notification err=%d",
 			   ret);
@@ -1260,17 +1258,17 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 		}
 	}
 	dpaa2_q->cb_eqresp_free = dpaa2_dev_free_eqresp_buf;
-	dev->data->tx_queues[tx_queue_id] = dpaa2_q;
 
 	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+		tc_id = dpaa2_tx_conf_q->tc_index;
+		flow_id = dpaa2_tx_conf_q->flow_id;
 		dpaa2_q->tx_conf_queue = dpaa2_tx_conf_q;
 		options = options | DPNI_QUEUE_OPT_USER_CTX;
 		tx_conf_cfg.user_context = (size_t)(dpaa2_q);
 		ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token,
 				DPNI_QUEUE_TX_CONFIRM,
-				((channel_id << 8) | dpaa2_tx_conf_q->tc_index),
-				dpaa2_tx_conf_q->flow_id,
-				options, &tx_conf_cfg);
+				DPNI_BUILD_PARAM(channel_id, tc_id),
+				flow_id, options, &tx_conf_cfg);
 		if (ret) {
 			DPAA2_PMD_ERR("Set TC[%d].TX[%d] conf flow err=%d",
 				dpaa2_tx_conf_q->tc_index,
@@ -1280,14 +1278,16 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 
 		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
 				DPNI_QUEUE_TX_CONFIRM,
-				((channel_id << 8) | dpaa2_tx_conf_q->tc_index),
-				dpaa2_tx_conf_q->flow_id, &tx_conf_cfg, &qid);
+				DPNI_BUILD_PARAM(channel_id, tc_id),
+				flow_id, &tx_conf_cfg, &qid);
 		if (ret) {
 			DPAA2_PMD_ERR("Error in getting LFQID err=%d", ret);
 			return ret;
 		}
 		dpaa2_tx_conf_q->fqid = qid.fqid;
 	}
+	dpaa2_q->fqid = tx_fqid;
+	dev->data->tx_queues[tx_queue_id] = dpaa2_q;
 	return 0;
 }
 
@@ -1622,6 +1622,9 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 		return ret;
 	}
 
+	/* Keep the mapping frozen even if a later start step fails. */
+	priv->tm_mapping_frozen = true;
+
 	for (i = 0; i < data->nb_rx_queues; i++) {
 		dpaa2_q = data->rx_queues[i];
 		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
@@ -2525,6 +2528,7 @@ dpaa2_dev_set_link_up(struct rte_eth_dev *dev)
 			return ret;
 		}
 	}
+	priv->tm_mapping_frozen = true;
 	ret = dpni_get_link_state(dpni, CMD_PRI_LOW, priv->token, &state);
 	if (ret < 0) {
 		DPAA2_PMD_DEBUG("Unable to get link state (%d)", ret);
@@ -3089,8 +3093,15 @@ dpaa2_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 }
 
 static int
-dpaa2_tm_ops_get(struct rte_eth_dev *dev __rte_unused, void *ops)
+dpaa2_tm_ops_get(struct rte_eth_dev *dev, void *ops)
 {
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+
+	if (priv->num_tx_tc > DPNI_MAX_TC) {
+		DPAA2_PMD_ERR("TM does not support more than %u Tx TCs per channel",
+			DPNI_MAX_TC);
+		return -ENOTSUP;
+	}
 	*(const void **)ops = &dpaa2_tm_ops;
 
 	return 0;
@@ -3692,7 +3703,24 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 			num_rx_queues, MAX_RX_QUEUES, MAX_RX_QUEUES);
 	priv->nb_rx_queues = RTE_MIN(num_rx_queues, MAX_RX_QUEUES);
 
-	priv->nb_tx_queues = attr.num_tx_tcs * attr.num_channels;
+	if (!priv->num_tx_tc || priv->num_tx_tc > MAX_TX_QUEUES ||
+		!priv->num_channels) {
+		DPAA2_PMD_ERR("Invalid Tx topology: %u channels, %u TCs",
+			priv->num_channels, priv->num_tx_tc);
+		ret = -EINVAL;
+		goto init_err;
+	}
+	if (priv->num_channels > DPAA2_MAX_CHANNELS) {
+		DPAA2_PMD_WARN("Too many TX channels(%d) > %d, reduce it to %d",
+			priv->num_channels, DPAA2_MAX_CHANNELS, DPAA2_MAX_CHANNELS);
+		priv->num_channels = DPAA2_MAX_CHANNELS;
+	}
+	if (priv->num_channels > MAX_TX_QUEUES / priv->num_tx_tc) {
+		DPAA2_PMD_WARN("Reducing TX channels from %u to %u to fit the queue limit",
+			priv->num_channels, MAX_TX_QUEUES / priv->num_tx_tc);
+		priv->num_channels = MAX_TX_QUEUES / priv->num_tx_tc;
+	}
+	priv->nb_tx_queues = priv->num_channels * priv->num_tx_tc;
 
 	DPAA2_PMD_DEBUG("RX-TC= %d, rx_queues= %d, tx_queues=%d, max_cgs=%d",
 			priv->num_rx_tc, priv->nb_rx_queues,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index ea7bf214ff..ea0bc2d3a3 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -33,7 +33,7 @@
 
 #define MAX_TCS			DPNI_MAX_TC
 #define MAX_RX_QUEUES		128
-#define MAX_TX_QUEUES		16
+#define MAX_TX_QUEUES		128
 #define MAX_DPNI		8
 #define DPAA2_MAX_CHANNELS	16
 
@@ -425,7 +425,7 @@ struct dpaa2_dev_priv {
 	void *tx_vq[MAX_TX_QUEUES];
 	struct rte_mempool *tx_sg_pool;
 	bool tx_sg_pool_owned; /**< False when borrowing an application Rx pool */
-	void *tx_conf_vq[MAX_TX_QUEUES * DPAA2_MAX_CHANNELS];
+	void *tx_conf_vq[MAX_TX_QUEUES];
 	void *rx_err_vq;
 	uint32_t flags; /*dpaa2 config flags */
 	uint8_t max_mac_filters;
@@ -469,6 +469,7 @@ struct dpaa2_dev_priv {
 	rte_spinlock_t lpbk_qp_lock;
 
 	bool sp_protocol;
+	bool tm_mapping_frozen;
 	uint8_t channel_inuse;
 	/* Rx-interrupt mode latched at the first dev_configure */
 	uint8_t intr_mode;
diff --git a/drivers/net/dpaa2/dpaa2_tm.c b/drivers/net/dpaa2/dpaa2_tm.c
index bff21b80d7..5425ced333 100644
--- a/drivers/net/dpaa2/dpaa2_tm.c
+++ b/drivers/net/dpaa2/dpaa2_tm.c
@@ -31,6 +31,7 @@ dpaa2_tm_init(struct rte_eth_dev *dev)
 
 	LIST_INIT(&priv->shaper_profiles);
 	LIST_INIT(&priv->nodes);
+	priv->channel_inuse = 0;
 
 	return 0;
 }
@@ -171,8 +172,8 @@ dpaa2_level_capabilities_get(struct rte_eth_dev *dev,
 		cap->nonleaf.sched_wfq_weight_max = DPAA2_WEIGHT_MAX / 100;
 	} else { /* leaf nodes */
 		/* queues per channels * channel */
-		cap->n_nodes_max = priv->num_tx_tc * priv->num_channels;
-		cap->n_nodes_leaf_max = priv->num_tx_tc * priv->num_channels;
+		cap->n_nodes_max = RTE_MIN(dev->data->nb_tx_queues, priv->nb_tx_queues);
+		cap->n_nodes_leaf_max = cap->n_nodes_max;
 		cap->leaf_nodes_identical = 1;
 
 		cap->leaf.shaper_private_supported = 0;
@@ -443,6 +444,7 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_tm_shaper_profile *profile = NULL;
 	struct dpaa2_tm_node *node, *parent = NULL;
+	uint8_t channel_id = 0;
 	int ret;
 
 	if (0/* If device is started*/)
@@ -455,6 +457,11 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 	if (ret)
 		return ret;
 
+	if ((level_id == QUEUE_LEVEL && node_id >= dev->data->nb_tx_queues) ||
+			(level_id != QUEUE_LEVEL && node_id < dev->data->nb_tx_queues))
+		return -rte_tm_error_set(error, EINVAL,
+			RTE_TM_ERROR_TYPE_NODE_ID, NULL, "Node id does not match its level\n");
+
 	if (params->shaper_profile_id != RTE_TM_SHAPER_PROFILE_ID_NONE) {
 		profile = dpaa2_shaper_profile_from_id(priv,
 						     params->shaper_profile_id);
@@ -464,6 +471,10 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 					NULL, "Shaper id does not exist\n");
 	}
 	if (parent_node_id == RTE_TM_NODE_ID_NULL) {
+		if (level_id != LNI_LEVEL)
+			return -rte_tm_error_set(error, EINVAL,
+				RTE_TM_ERROR_TYPE_NODE_PARENT_NODE_ID, NULL,
+				"Only the root can have no parent\n");
 		LIST_FOREACH(node, &priv->nodes, next) {
 			if (node->level_id != LNI_LEVEL)
 				continue;
@@ -478,6 +489,29 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 			return -rte_tm_error_set(error, EINVAL,
 					RTE_TM_ERROR_TYPE_NODE_PARENT_NODE_ID,
 					NULL, "Parent node id not exist\n");
+		if (parent->level_id + 1 != level_id)
+			return -rte_tm_error_set(error, EINVAL,
+				RTE_TM_ERROR_TYPE_NODE_PARENT_NODE_ID, NULL,
+				"Parent must be at the preceding level\n");
+		if ((level_id == CHANNEL_LEVEL && parent->refcnt >= priv->num_channels) ||
+			(level_id == QUEUE_LEVEL && parent->refcnt >= priv->num_tx_tc))
+			return -rte_tm_error_set(error, EINVAL,
+				RTE_TM_ERROR_TYPE_NODE_PARENT_NODE_ID, NULL,
+				"Too many children for this parent\n");
+	}
+
+	if (level_id == CHANNEL_LEVEL) {
+		for (channel_id = 0; channel_id < priv->num_channels; channel_id++) {
+			LIST_FOREACH(node, &priv->nodes, next)
+				if (node->level_id == CHANNEL_LEVEL &&
+						node->channel_id == channel_id)
+					break;
+			if (!node)
+				break;
+		}
+		if (channel_id == priv->num_channels)
+			return -rte_tm_error_set(error, ENOSPC,
+				RTE_TM_ERROR_TYPE_NODE_ID, NULL, "No channel available\n");
 	}
 
 	node = dpaa2_node_from_id(priv, node_id);
@@ -494,19 +528,15 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 
 	node->id = node_id;
 
-	if (node_id > dev->data->nb_tx_queues)
+	if (node_id >= dev->data->nb_tx_queues)
 		node->type = NON_LEAF_NODE;
 	else
 		node->type = LEAF_NODE;
 
 	node->level_id = level_id;
 	if (node->level_id == CHANNEL_LEVEL) {
-		if (priv->channel_inuse < priv->num_channels) {
-			node->channel_id = priv->channel_inuse;
-			priv->channel_inuse++;
-		} else {
-			DPAA2_PMD_ERR("error no channel id available");
-		}
+		node->channel_id = channel_id;
+		priv->channel_inuse++;
 	}
 
 	if (parent) {
@@ -514,8 +544,6 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 		parent->refcnt++;
 	}
 
-	/* TODO: add check if refcnt is more than supported children */
-
 	if (profile) {
 		node->profile = profile;
 		profile->refcnt++;
@@ -558,6 +586,9 @@ dpaa2_node_delete(struct rte_eth_dev *dev, uint32_t node_id,
 	if (node->parent)
 		node->parent->refcnt--;
 
+	if (node->level_id == CHANNEL_LEVEL)
+		priv->channel_inuse--;
+
 	if (node->profile)
 		node->profile->refcnt--;
 
@@ -571,7 +602,7 @@ static int
 dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 {
 	int ret = 0;
-	uint32_t tc_id;
+	uint32_t tc_id, tx_fqid;
 	uint8_t flow_id, options = 0;
 	struct dpni_queue tx_flow_cfg;
 	struct dpni_queue_id qid;
@@ -583,7 +614,6 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 	memset(&tx_flow_cfg, 0, sizeof(struct dpni_queue));
 	dpaa2_q = (struct dpaa2_queue *)dev->data->tx_queues[node->id];
 	tc_id = node->parent->tc_id;
-	node->parent->tc_id++;
 	flow_id = 0;
 
 	if (!dpaa2_q) {
@@ -595,7 +625,7 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 	DPAA2_PMD_DEBUG("tc_id = %d, channel = %d", tc_id,
 			node->parent->channel_id);
 	ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_TX,
-			((node->parent->channel_id << 8) | tc_id),
+			DPNI_BUILD_PARAM(node->parent->channel_id, tc_id),
 			flow_id, options, &tx_flow_cfg);
 	if (ret) {
 		DPAA2_PMD_ERR("Set the TC[%d].ch[%d].TX flow[%d] (err=%d)",
@@ -604,18 +634,15 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 		return ret;
 	}
 
-	dpaa2_q->flow_id = flow_id;
-	dpaa2_q->tc_index = tc_id;
-
 	ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
 			DPNI_QUEUE_TX,
-			((node->parent->channel_id << 8) | dpaa2_q->tc_index),
-			dpaa2_q->flow_id, &tx_flow_cfg, &qid);
+			DPNI_BUILD_PARAM(node->parent->channel_id, tc_id),
+			flow_id, &tx_flow_cfg, &qid);
 	if (ret) {
 		DPAA2_PMD_ERR("Error in getting LFQID err=%d", ret);
 		return ret;
 	}
-	dpaa2_q->fqid = qid.fqid;
+	tx_fqid = qid.fqid;
 
 	/* setting taildrop through congestion notification */
 	struct dpni_congestion_notification_cfg cong_notif_cfg = {0};
@@ -644,31 +671,60 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 
 	ret = dpni_set_congestion_notification(dpni, CMD_PRI_LOW,
 			priv->token, DPNI_QUEUE_TX,
-			((node->parent->channel_id << 8) | tc_id),
+			DPNI_BUILD_PARAM(node->parent->channel_id, tc_id),
 			&cong_notif_cfg);
 	if (ret) {
 		DPAA2_PMD_ERR("Error in setting tx congestion notification: "
 			"err=%d", ret);
-		return -ret;
+		return ret;
 	}
+
+	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+		struct dpaa2_queue *conf_q = priv->tx_conf_vq[node->id];
+		struct dpni_queue conf_cfg = {0};
+		uint16_t param = DPNI_BUILD_PARAM(node->parent->channel_id, tc_id);
+
+		conf_cfg.user_context = (size_t)dpaa2_q;
+		ret = dpni_set_queue(dpni, CMD_PRI_LOW, priv->token,
+			DPNI_QUEUE_TX_CONFIRM, param, flow_id,
+			DPNI_QUEUE_OPT_USER_CTX, &conf_cfg);
+		if (ret) {
+			DPAA2_PMD_ERR("Set TM Tx confirmation queue failed: %d", ret);
+			return ret;
+		}
+		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token,
+			DPNI_QUEUE_TX_CONFIRM, param, flow_id, &conf_cfg, &qid);
+		if (ret) {
+			DPAA2_PMD_ERR("Get TM Tx confirmation queue failed: %d", ret);
+			return ret;
+		}
+		conf_q->tc_index = tc_id;
+		conf_q->flow_id = flow_id;
+		conf_q->fqid = qid.fqid;
+		dpaa2_q->tx_conf_queue = conf_q;
+	}
+
+	dpaa2_q->flow_id = flow_id;
+	dpaa2_q->tc_index = tc_id;
+	dpaa2_q->fqid = tx_fqid;
 	dpaa2_q->tm_sw_td = true;
+	node->parent->tc_id++;
 
 	return 0;
 }
 
-static void
+static int
 dpaa2_tm_sort_and_configure(struct rte_eth_dev *dev,
 			    struct dpaa2_tm_node **nodes, int n)
 {
 	struct dpaa2_tm_node *temp_node;
-	int i;
+	int i, ret;
 
 	if (n == 1) {
 		DPAA2_PMD_DEBUG("node id = %d, priority = %d, index = %d",
 				nodes[n - 1]->id, nodes[n - 1]->priority,
 				n - 1);
-		dpaa2_tm_configure_queue(dev, nodes[n - 1]);
-		return;
+		return dpaa2_tm_configure_queue(dev, nodes[n - 1]);
 	}
 
 	for (i = 0; i < n - 1; i++) {
@@ -678,14 +734,18 @@ dpaa2_tm_sort_and_configure(struct rte_eth_dev *dev,
 			nodes[i + 1] = temp_node;
 		}
 	}
-	dpaa2_tm_sort_and_configure(dev, nodes, n - 1);
+	ret = dpaa2_tm_sort_and_configure(dev, nodes, n - 1);
+	if (ret)
+		return ret;
 
 	DPAA2_PMD_DEBUG("node id = %d, priority = %d, index = %d",
 			nodes[n - 1]->id, nodes[n - 1]->priority,
 			n - 1);
-	dpaa2_tm_configure_queue(dev, nodes[n - 1]);
+	return dpaa2_tm_configure_queue(dev, nodes[n - 1]);
 }
 
+#define BYTES_2_MBITS(bytes) ((bytes) / (1024 * 1024) * 8)
+
 static int
 dpaa2_hierarchy_commit(struct rte_eth_dev *dev, int clear_on_fail,
 		       struct rte_tm_error *error)
@@ -696,6 +756,33 @@ dpaa2_hierarchy_commit(struct rte_eth_dev *dev, int clear_on_fail,
 	struct fsl_mc_io *dpni = (struct fsl_mc_io *)dev->process_private;
 	int ret, t;
 	bool conf_schedule = false;
+	uint16_t n_leaves = 0;
+	struct dpni_tx_shaping_cfg tx_cr_shaper, tx_er_shaper;
+	uint32_t param;
+	struct rte_tm_shaper_params *params;
+
+	if (dev->data->dev_started || priv->tm_mapping_frozen) {
+		ret = -rte_tm_error_set(error, EBUSY, RTE_TM_ERROR_TYPE_UNSPECIFIED,
+			NULL, "TM hierarchy must be committed before the first port enable\n");
+		goto out;
+	}
+	LIST_FOREACH(node, &priv->nodes, next) {
+		if (node->level_id != QUEUE_LEVEL)
+			continue;
+		if (node->id >= dev->data->nb_tx_queues ||
+				!dev->data->tx_queues[node->id]) {
+			ret = -rte_tm_error_set(error, EINVAL, RTE_TM_ERROR_TYPE_NODE_ID,
+				NULL, "TM leaf requires a configured Tx queue\n");
+			goto out;
+		}
+		n_leaves++;
+	}
+	/* Unmapped queues could otherwise alias a remapped channel/TC. */
+	if (n_leaves != dev->data->nb_tx_queues) {
+		ret = -rte_tm_error_set(error, EINVAL, RTE_TM_ERROR_TYPE_UNSPECIFIED,
+			NULL, "Every configured Tx queue must have a TM leaf\n");
+		goto out;
+	}
 
 	/* Populate TCs */
 	LIST_FOREACH(channel_node, &priv->nodes, next) {
@@ -705,13 +792,14 @@ dpaa2_hierarchy_commit(struct rte_eth_dev *dev, int clear_on_fail,
 		if (channel_node->level_id != CHANNEL_LEVEL)
 			continue;
 
+		channel_node->tc_id = 0;
 		LIST_FOREACH(leaf_node, &priv->nodes, next) {
 			if (leaf_node->level_id == LNI_LEVEL ||
 			    leaf_node->level_id == CHANNEL_LEVEL)
 				continue;
 
 			if (leaf_node->parent == channel_node) {
-				if (i >= DPNI_MAX_TC) {
+				if (i >= priv->num_tx_tc || i >= DPNI_MAX_TC) {
 					ret = -rte_tm_error_set(error, EINVAL,
 						RTE_TM_ERROR_TYPE_UNSPECIFIED, NULL,
 						"More children than supported\n");
@@ -722,27 +810,33 @@ dpaa2_hierarchy_commit(struct rte_eth_dev *dev, int clear_on_fail,
 		}
 		if (i > 0) {
 			DPAA2_PMD_DEBUG("Configure queues");
-			dpaa2_tm_sort_and_configure(dev, nodes, i);
+			ret = dpaa2_tm_sort_and_configure(dev, nodes, i);
+			if (ret) {
+				ret = -rte_tm_error_set(error, -ret,
+					RTE_TM_ERROR_TYPE_UNSPECIFIED, NULL,
+					"Failed to configure TM Tx queues\n");
+				goto out;
+			}
 		}
 	}
 
 	/* Shaping */
 	LIST_FOREACH(node, &priv->nodes, next) {
 		if (node->type == NON_LEAF_NODE) {
-			if (!node->profile)
+			if (!node->profile && node->level_id != CHANNEL_LEVEL)
 				continue;
-			struct dpni_tx_shaping_cfg tx_cr_shaper, tx_er_shaper;
-			uint32_t param = 0;
-
-			tx_cr_shaper.max_burst_size =
-				node->profile->params.committed.size;
-			tx_cr_shaper.rate_limit =
-				(node->profile->params.committed.rate /
-				(1024 * 1024)) * 8;
-			tx_er_shaper.max_burst_size =
-				node->profile->params.peak.size;
-			tx_er_shaper.rate_limit =
-				(node->profile->params.peak.rate / (1024 * 1024)) * 8;
+			memset(&tx_cr_shaper, 0, sizeof(tx_cr_shaper));
+			memset(&tx_er_shaper, 0, sizeof(tx_er_shaper));
+			param = 0;
+
+			/* A channel without a profile must not retain a previous shaper. */
+			if (node->profile) {
+				params = &node->profile->params;
+				tx_cr_shaper.max_burst_size = params->committed.size;
+				tx_cr_shaper.rate_limit = BYTES_2_MBITS(params->committed.rate);
+				tx_er_shaper.max_burst_size = params->peak.size;
+				tx_er_shaper.rate_limit = BYTES_2_MBITS(params->peak.rate);
+			}
 			/* root node */
 			if (node->parent == NULL) {
 				DPAA2_PMD_DEBUG("LNI S.rate = %u, burst =%u",
-- 
2.43.0


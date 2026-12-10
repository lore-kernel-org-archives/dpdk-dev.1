Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72F2606A339
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=IB8CCVsb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A57DA42EC3;
	Thu, 10 Dec 2026 13:30:28 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 77010427DA
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 53C5760004A6;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pUGHO2gC9GL0; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id F1C4E6000495;
 Thu, 10 Dec 2026 13:29:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com F1C4E6000495
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905798;
 bh=dQNkxFpwlEdOtFrjJwjSIkndiyxNngj9brlCWXy9P28=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=IB8CCVsbcP1nMiHLm0oMyzWl1u3XeZZEq0AYbyPTSvSc2nZXrVVHQG+uW6+XWEM2B
 zmJI/G05nAQvbEZi7idTiKFMsiQzbiKqAJYFsdMy6R+7Ufwu3KVH9ZXCWuSc+Q5CJJ
 /T6bn9r/Tn4X9ny+XUoXr6gE5svHy0MHj3tw7v5yi5t22NiqRKRaCSEWJnMgu50aVX
 jsKR65rfQzHrDqdSxz5YULjM+QJmTA9y+89aLWhkisxZtlQTsdE6KT4U7j4US3stSo
 hBo5Yjk5WCa+p+YDlUNFj3k0BEQMEl++Ahdwo1Kc+hUU9s6K2X+XK6RlmkDWdFtkTF
 xMzfWN3QilvOQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7D1891800226;
 Thu, 10 Dec 2026 20:29:57 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 27/60] drivers: support FSLMC DPCI peers and dynamic queues
Date: Thu, 10 Dec 2026 17:59:08 +0530
Message-ID: <20261210122942.1609436-28-prashant.gupta_3@nxp.com>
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

Query DPCI peer attributes using the peer response layout and allocate
Rx queues from the local priority count. Discover usable Tx queues with
dpci_get_tx_queue() rather than relying on MC versions that report the
local priority count in the peer attributes. Retain local Rx FQIDs for
event injection when no peer is connected.

Preserve dequeue storage for each Rx queue and release it on creation
failure and device teardown. Validate CMDIF priorities against the
actual Rx and Tx queue counts.

Add DPCI link attach and detach helpers. Bind a local Rx queue to its
destination and return the peer Tx queue that targets it. Validate the
peer mapping and clear each callback only after hardware detachment
succeeds. Prevent attached DPCI devices from being returned to the free
pool and report the actual MC errors during creation rollback.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/mc/dpci.c              |  37 ++-
 drivers/bus/fslmc/mc/fsl_dpci.h          |  12 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpci.c | 344 ++++++++++++++++++-----
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |  28 +-
 drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c    |  12 +-
 5 files changed, 354 insertions(+), 79 deletions(-)

diff --git a/drivers/bus/fslmc/mc/dpci.c b/drivers/bus/fslmc/mc/dpci.c
index 4188325fb9..1c09ba1af5 100644
--- a/drivers/bus/fslmc/mc/dpci.c
+++ b/drivers/bus/fslmc/mc/dpci.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause OR GPL-2.0
  *
  * Copyright 2013-2016 Freescale Semiconductor Inc.
- * Copyright 2017-2019 NXP
+ * Copyright 2017-2019, 2026 NXP
  *
  */
 #include <fsl_mc_sys.h>
@@ -304,6 +304,41 @@ int dpci_get_attributes(struct fsl_mc_io *mc_io,
 	return 0;
 }
 
+/**
+ * dpci_get_peer_attributes() - Retrieve DPCI peer attributes.
+ * @mc_io:	Pointer to MC portal's I/O object
+ * @cmd_flags:	Command flags; one or more of 'MC_CMD_FLAG_'
+ * @token:	Token of DPCI object
+ * @attr:	Returned DPCI peer's attributes
+ *
+ * Return:	'0' on Success; Error code otherwise.
+ */
+int dpci_get_peer_attributes(struct fsl_mc_io *mc_io,
+			uint32_t cmd_flags,
+			uint16_t token,
+			struct dpci_peer_attr *attr)
+{
+	struct dpci_rsp_get_peer_attr *rsp_params;
+	struct mc_command cmd = { 0 };
+	int err;
+
+	/* prepare command */
+	cmd.header = mc_encode_cmd_header(DPCI_CMDID_GET_PEER_ATTR,
+					cmd_flags, token);
+
+	/* send command to mc*/
+	err = mc_send_command(mc_io, &cmd);
+	if (err)
+		return err;
+
+	/* retrieve response parameters */
+	rsp_params = (struct dpci_rsp_get_peer_attr *)cmd.params;
+	attr->peer_id = le32_to_cpu(rsp_params->id);
+	attr->num_of_priorities = rsp_params->num_of_priorities;
+
+	return 0;
+}
+
 /**
  * dpci_set_rx_queue() - Set Rx queue configuration
  * @mc_io:	Pointer to MC portal's I/O object
diff --git a/drivers/bus/fslmc/mc/fsl_dpci.h b/drivers/bus/fslmc/mc/fsl_dpci.h
index 55b67244c1..a1fb747011 100644
--- a/drivers/bus/fslmc/mc/fsl_dpci.h
+++ b/drivers/bus/fslmc/mc/fsl_dpci.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause OR GPL-2.0
  *
  * Copyright 2013-2016 Freescale Semiconductor Inc.
- * Copyright 2017-2019 NXP
+ * Copyright 2017-2019, 2026 NXP
  *
  */
 #ifndef __FSL_DPCI_H
@@ -111,6 +111,16 @@ int dpci_get_attributes(struct fsl_mc_io *mc_io,
 			uint16_t token,
 			struct dpci_attr *attr);
 
+struct dpci_peer_attr {
+	int peer_id;
+	uint8_t num_of_priorities;
+};
+
+int dpci_get_peer_attributes(struct fsl_mc_io *mc_io,
+			uint32_t cmd_flags,
+			uint16_t token,
+			struct dpci_peer_attr *attr);
+
 /**
  * enum dpci_dest - DPCI destination types
  * @DPCI_DEST_NONE:	Unassigned destination; The queue is set in parked mode
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
index 20371fe062..8fbff2db6c 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpci.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
- *   Copyright 2017, 2020, 2023 NXP
+ *   Copyright 2017, 2020, 2023, 2026 NXP
  *
  */
 
@@ -45,19 +45,25 @@ static struct dpaa2_dpci_dev *get_dpci_from_id(uint32_t dpci_id)
 }
 
 static int
-rte_dpaa2_create_dpci_device(int vdev_fd __rte_unused,
+dpaa2_create_dpci_device(int vdev_fd __rte_unused,
 	struct vfio_device_info *obj_info __rte_unused,
 	struct rte_dpaa2_device *obj)
 {
 	struct dpaa2_dpci_dev *dpci_node;
 	struct dpci_attr attr;
+	struct dpci_peer_attr peer_attr;
 	struct dpci_rx_queue_cfg rx_queue_cfg;
 	struct dpci_rx_queue_attr rx_attr;
 	struct dpci_tx_queue_attr tx_attr;
-	int ret, i, dpci_id = obj->object_id;
+	uint32_t tx_fqids[DPCI_PRIO_NUM];
+	int ret, i, dpci_id = obj->object_id, err;
+	struct dpaa2_queue *rxq;
+
+	memset(&attr, 0, sizeof(struct dpci_attr));
+	memset(&peer_attr, 0, sizeof(struct dpci_peer_attr));
 
 	/* Allocate DPAA2 dpci handle */
-	dpci_node = rte_malloc(NULL, sizeof(struct dpaa2_dpci_dev), 0);
+	dpci_node = rte_zmalloc(NULL, sizeof(struct dpaa2_dpci_dev), 0);
 	if (!dpci_node) {
 		DPAA2_BUS_ERR("Memory allocation failed for DPCI Device");
 		return -ENOMEM;
@@ -65,88 +71,159 @@ rte_dpaa2_create_dpci_device(int vdev_fd __rte_unused,
 
 	/* Open the dpci object */
 	dpci_node->dpci.regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
-	ret = dpci_open(&dpci_node->dpci,
-			CMD_PRI_LOW, dpci_id, &dpci_node->token);
+	ret = dpci_open(&dpci_node->dpci, CMD_PRI_LOW, dpci_id, &dpci_node->token);
 	if (ret) {
 		DPAA2_BUS_ERR("Resource alloc failure with err code: %d", ret);
-		goto err;
+		goto open_err;
 	}
 
 	/* Get the device attributes */
 	ret = dpci_get_attributes(&dpci_node->dpci,
-				  CMD_PRI_LOW, dpci_node->token, &attr);
-	if (ret != 0) {
+		CMD_PRI_LOW, dpci_node->token, &attr);
+	if (ret) {
 		DPAA2_BUS_ERR("Reading device failed with err code: %d", ret);
-		goto err;
+		goto open_err;
+	} else {
+		if (dpci_id != attr.id) {
+			DPAA2_BUS_ERR("DPCI.%d returned unexpected ID %d", dpci_id, attr.id);
+			ret = -EINVAL;
+			goto open_err;
+		}
+		if (!attr.num_of_priorities || attr.num_of_priorities > DPCI_PRIO_NUM) {
+			DPAA2_BUS_ERR("DPCI.%d invalid Rx priority count %u",
+				dpci_id, attr.num_of_priorities);
+			ret = -EINVAL;
+			goto open_err;
+		}
+		dpci_node->dpci_id = attr.id;
+		dpci_node->rx_queue_num = attr.num_of_priorities;
 	}
 
-	for (i = 0; i < DPAA2_DPCI_MAX_QUEUES; i++) {
-		struct dpaa2_queue *rxq;
+	if (dpci_node->rx_queue_num) {
+		dpci_node->rx_queue = rte_zmalloc(NULL,
+			sizeof(struct dpaa2_queue) * dpci_node->rx_queue_num, 0);
+		if (!dpci_node->rx_queue) {
+			DPAA2_BUS_ERR("DPCI.%d alloc rxq failed!", dpci_id);
+			ret = -ENOMEM;
+			goto open_err;
+		}
+	}
+
+	for (i = 0; i < dpci_node->rx_queue_num; i++) {
+		rxq = &dpci_node->rx_queue[i];
+		ret = dpaa2_queue_storage_alloc(rxq, 1);
+		if (ret) {
+			DPAA2_BUS_ERR("DPCI.%d Rx queue%d storage allocation failed: %d",
+				dpci_id, i, ret);
+			goto queue_err;
+		}
 
 		memset(&rx_queue_cfg, 0, sizeof(struct dpci_rx_queue_cfg));
-		ret = dpci_set_rx_queue(&dpci_node->dpci,
-					CMD_PRI_LOW,
-					dpci_node->token,
-					i, &rx_queue_cfg);
+		rx_queue_cfg.options = DPCI_QUEUE_OPT_DEST | DPCI_QUEUE_OPT_USER_CTX;
+		rx_queue_cfg.user_ctx = (uint64_t)&dpci_node->rx_queue[i];
+		rx_queue_cfg.dest_cfg.dest_type = DPCI_DEST_NONE;
+		ret = dpci_set_rx_queue(&dpci_node->dpci, CMD_PRI_LOW,
+			dpci_node->token, i, &rx_queue_cfg);
 		if (ret) {
-			DPAA2_BUS_ERR("Setting Rx queue failed with err code: %d",
-				      ret);
-			goto err;
+			DPAA2_BUS_ERR("Setting Rx queue failed with err code: %d", ret);
+			goto queue_err;
 		}
 
-		/* Allocate DQ storage for the DPCI Rx queues */
-		rxq = &dpci_node->rx_queue[i];
-		ret = dpaa2_queue_storage_alloc(rxq, 1);
-		if (ret)
-			goto err;
+		ret = dpci_get_rx_queue(&dpci_node->dpci, CMD_PRI_LOW,
+			dpci_node->token, i, &rx_attr);
+		if (ret) {
+			DPAA2_BUS_ERR("Rx queue fetch failed with err code: %d", ret);
+			goto queue_err;
+		}
+		dpci_node->rx_queue[i].fqid = rx_attr.fqid;
 	}
 
 	/* Enable the device */
-	ret = dpci_enable(&dpci_node->dpci,
-			  CMD_PRI_LOW, dpci_node->token);
-	if (ret != 0) {
+	ret = dpci_enable(&dpci_node->dpci, CMD_PRI_LOW, dpci_node->token);
+	if (ret) {
 		DPAA2_BUS_ERR("Enabling device failed with err code: %d", ret);
-		goto err;
-	}
-
-	for (i = 0; i < DPAA2_DPCI_MAX_QUEUES; i++) {
-		/* Get the Rx FQID's */
-		ret = dpci_get_rx_queue(&dpci_node->dpci,
-					CMD_PRI_LOW,
-					dpci_node->token, i,
-					&rx_attr);
-		if (ret != 0) {
-			DPAA2_BUS_ERR("Rx queue fetch failed with err code: %d",
-				      ret);
-			goto err;
+		goto enable_err;
+	}
+
+	ret = dpci_get_peer_attributes(&dpci_node->dpci,
+		CMD_PRI_LOW, dpci_node->token, &peer_attr);
+	if (ret) {
+		DPAA2_BUS_ERR("Getting peer failed with err code: %d", ret);
+		goto enable_err;
+	} else if (peer_attr.peer_id < 0) {
+		DPAA2_BUS_INFO("DPCI.%d has no peer, self connected.", dpci_node->dpci_id);
+		/** Connect to self.*/
+		dpci_node->peer_id = dpci_node->dpci_id;
+		dpci_node->tx_queue_num = dpci_node->rx_queue_num;
+	} else {
+		dpci_node->peer_id = peer_attr.peer_id;
+		/* Some MC versions report the local priority count as the peer's. */
+		for (i = 0; i < DPCI_PRIO_NUM; i++) {
+			ret = dpci_get_tx_queue(&dpci_node->dpci, CMD_PRI_LOW,
+				dpci_node->token, i, &tx_attr);
+			if (ret) {
+				DPAA2_BUS_ERR("DPCI.%d Tx queue%d fetch failed: %d",
+					dpci_id, i, ret);
+				goto enable_err;
+			}
+			if (tx_attr.fqid == DPCI_FQID_NOT_VALID)
+				break;
+			tx_fqids[i] = tx_attr.fqid;
+			dpci_node->tx_queue_num++;
 		}
-		dpci_node->rx_queue[i].fqid = rx_attr.fqid;
+		if (!dpci_node->tx_queue_num) {
+			DPAA2_BUS_ERR("DPCI.%d peer %u has no usable Tx queues",
+				dpci_id, dpci_node->peer_id);
+			ret = -ENODEV;
+			goto enable_err;
+		}
+	}
 
-		ret = dpci_get_tx_queue(&dpci_node->dpci,
-					CMD_PRI_LOW,
-					dpci_node->token, i,
-					&tx_attr);
-		if (ret != 0) {
-			DPAA2_BUS_ERR("Reading device failed with err code: %d",
-				      ret);
-			goto err;
+	if (dpci_node->tx_queue_num) {
+		dpci_node->tx_queue = rte_zmalloc(NULL,
+			sizeof(struct dpaa2_queue) * dpci_node->tx_queue_num, 0);
+		if (!dpci_node->tx_queue) {
+			DPAA2_BUS_ERR("DPCI.%d alloc txq failed!", dpci_id);
+			ret = -ENOMEM;
+			goto enable_err;
 		}
-		dpci_node->tx_queue[i].fqid = tx_attr.fqid;
 	}
 
-	dpci_node->dpci_id = dpci_id;
+	for (i = 0; i < dpci_node->tx_queue_num; i++) {
+		if (dpci_node->peer_id != dpci_node->dpci_id)
+			dpci_node->tx_queue[i].fqid = tx_fqids[i];
+		else
+			dpci_node->tx_queue[i].fqid = dpci_node->rx_queue[i].fqid;
+	}
+
 	rte_atomic_store_explicit(&dpci_node->in_use, 0, rte_memory_order_relaxed);
 
 	TAILQ_INSERT_TAIL(&dpci_dev_list, dpci_node, next);
 
 	return 0;
 
-err:
-	for (i = 0; i < DPAA2_DPCI_MAX_QUEUES; i++) {
-		struct dpaa2_queue *rxq = &dpci_node->rx_queue[i];
-
+enable_err:
+	if (dpci_node->tx_queue)
+		rte_free(dpci_node->tx_queue);
+	err = dpci_disable(&dpci_node->dpci, CMD_PRI_LOW, dpci_node->token);
+	if (err) {
+		DPAA2_BUS_ERR("Failed(%d) to disable dpci.%d in error rollback",
+			err, dpci_node->dpci_id);
+	}
+queue_err:
+	for (i = 0; i < dpci_node->rx_queue_num; i++) {
+		rxq = &dpci_node->rx_queue[i];
 		dpaa2_queue_storage_free(rxq, 1);
 	}
+	if (dpci_node->rx_queue)
+		rte_free(dpci_node->rx_queue);
+open_err:
+	err = dpci_close(&dpci_node->dpci, CMD_PRI_LOW, dpci_node->token);
+	if (err) {
+		DPAA2_BUS_ERR("Failed(%d) to close dpci.%d in error rollback",
+			err, dpci_node->dpci_id);
+	}
+
 	rte_free(dpci_node);
 
 	return ret;
@@ -156,14 +233,14 @@ RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_alloc_dpci_dev)
 struct dpaa2_dpci_dev *rte_dpaa2_alloc_dpci_dev(void)
 {
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
+	uint16_t expected;
 
 	/* Get DPCI dev handle from list using index */
 	TAILQ_FOREACH(dpci_dev, &dpci_dev_list, next) {
-		uint16_t expected = 0;
-
+		expected = 0;
 		if (rte_atomic_compare_exchange_strong_explicit(&dpci_dev->in_use,
-				&expected, 1, rte_memory_order_acquire,
-				rte_memory_order_relaxed))
+			&expected, 1, rte_memory_order_acquire,
+			rte_memory_order_relaxed))
 			break;
 	}
 
@@ -174,37 +251,160 @@ RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_free_dpci_dev)
 void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci)
 {
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
+	uint16_t i;
 
 	/* Match DPCI handle and mark it free */
 	TAILQ_FOREACH(dpci_dev, &dpci_dev_list, next) {
-		if (dpci_dev == dpci) {
-			rte_atomic_store_explicit(&dpci_dev->in_use, 0,
-						  rte_memory_order_release);
-			return;
+		if (dpci_dev != dpci)
+			continue;
+		for (i = 0; i < dpci_dev->rx_queue_num; i++) {
+			if (dpci_dev->rx_queue[i].cb) {
+				DPAA2_BUS_ERR("DPCI.%d Rx queue%d is still attached",
+					dpci_dev->dpci_id, i);
+				return;
+			}
 		}
+		rte_atomic_fetch_sub_explicit(&dpci_dev->in_use, 1,
+			rte_memory_order_acq_rel);
+		return;
 	}
 }
 
-
 static void
-rte_dpaa2_close_dpci_device(int object_id)
+dpaa2_close_dpci_device(int object_id)
 {
 	struct dpaa2_dpci_dev *dpci_dev = NULL;
+	struct dpaa2_queue *rxq;
+	uint16_t i;
+	int ret;
 
 	dpci_dev = get_dpci_from_id((uint32_t)object_id);
+	if (!dpci_dev) {
+		DPAA2_BUS_ERR("dpci.%d was not created?", object_id);
+		return;
+	}
 
-	if (dpci_dev) {
-		rte_dpaa2_free_dpci_dev(dpci_dev);
-		dpci_close(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token);
-		TAILQ_REMOVE(&dpci_dev_list, dpci_dev, next);
-		rte_free(dpci_dev);
+	if (rte_atomic_load_explicit(&dpci_dev->in_use, rte_memory_order_relaxed)) {
+		DPAA2_BUS_ERR("DPCI.%u is still owned", dpci_dev->dpci_id);
+		return;
 	}
+	ret = dpci_disable(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token);
+	if (ret) {
+		DPAA2_BUS_ERR("Failed(%d) to disable dpci.%d", ret, dpci_dev->dpci_id);
+		return;
+	}
+	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
+		rxq = &dpci_dev->rx_queue[i];
+		dpaa2_queue_storage_free(rxq, 1);
+	}
+	rte_free(dpci_dev->rx_queue);
+	rte_free(dpci_dev->tx_queue);
+	ret = dpci_close(&dpci_dev->dpci, CMD_PRI_LOW, dpci_dev->token);
+	if (ret)
+		DPAA2_BUS_ERR("Failed(%d) to close dpci.%d", ret, dpci_dev->dpci_id);
+	TAILQ_REMOVE(&dpci_dev_list, dpci_dev, next);
+	rte_free(dpci_dev);
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_attach)
+int
+rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
+	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
+	dpaa2_queue_cb_dqrr_t *rx_cb, struct dpaa2_queue **txq)
+{
+	struct dpci_rx_queue_cfg rx_queue_cfg;
+	uint16_t i;
+	int ret;
+	struct dpaa2_dpci_dev *peer_dpci;
+
+	if (!rx_cb) {
+		DPAA2_BUS_ERR("DPCI.%d attach requires an Rx callback",
+			dpci_dev->dpci_id);
+		return -EINVAL;
+	}
+
+	memset(&rx_queue_cfg, 0, sizeof(struct dpci_rx_queue_cfg));
+	if (dpci_dev->dpci_id == dpci_dev->peer_id) {
+		peer_dpci = dpci_dev;
+	} else {
+		peer_dpci = get_dpci_from_id(dpci_dev->peer_id);
+		if (!peer_dpci) {
+			DPAA2_BUS_ERR("Get peer of DPCI.%d failed", dpci_dev->dpci_id);
+			return -ENODEV;
+		}
+		if (peer_dpci->peer_id != dpci_dev->dpci_id ||
+			peer_dpci->tx_queue_num != dpci_dev->rx_queue_num) {
+			DPAA2_BUS_ERR("DPCI.%d peer %u has inconsistent queue mapping",
+				dpci_dev->dpci_id, peer_dpci->dpci_id);
+			return -EINVAL;
+		}
+	}
+
+	/*Do settings to get the frame on a DPCON object*/
+	rx_queue_cfg.options = DPCI_QUEUE_OPT_DEST |
+		  DPCI_QUEUE_OPT_USER_CTX;
+	rx_queue_cfg.dest_cfg.dest_type = dest_type;
+	rx_queue_cfg.dest_cfg.dest_id = dest_id;
+	rx_queue_cfg.dest_cfg.priority = priority;
+	rx_queue_cfg.order_preservation_en = 0;
+
+	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
+		if (!dpci_dev->rx_queue[i].cb)
+			break;
+	}
+	if (i >= dpci_dev->rx_queue_num || i >= peer_dpci->tx_queue_num) {
+		DPAA2_BUS_ERR("DPCI.%d No queue pair available!", dpci_dev->dpci_id);
+		return -EBUSY;
+	}
+
+	rx_queue_cfg.user_ctx = (uint64_t)(&dpci_dev->rx_queue[i]);
+	ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
+		dpci_dev->token, i, &rx_queue_cfg);
+	if (ret) {
+		DPAA2_BUS_ERR("DPCI.%d Rx queue%d setup failed: err(%d)",
+			dpci_dev->dpci_id, i, ret);
+		return ret;
+	}
+	dpci_dev->rx_queue[i].cb = rx_cb;
+
+	/* The peer's Tx queue targets the local Rx queue configured above. */
+	if (txq)
+		*txq = &peer_dpci->tx_queue[i];
+
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_dpci_link_detach)
+int
+rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev)
+{
+	struct dpci_rx_queue_cfg cfg = {
+		.options = DPCI_QUEUE_OPT_DEST | DPCI_QUEUE_OPT_USER_CTX,
+		.dest_cfg = { .dest_type = DPCI_DEST_NONE },
+	};
+	uint16_t i;
+	int ret;
+
+	for (i = 0; i < dpci_dev->rx_queue_num; i++) {
+		if (!dpci_dev->rx_queue[i].cb)
+			continue;
+		ret = dpci_set_rx_queue(&dpci_dev->dpci, CMD_PRI_LOW,
+			dpci_dev->token, i, &cfg);
+		if (ret) {
+			DPAA2_BUS_ERR("DPCI.%d Rx queue%d detach failed: %d",
+				dpci_dev->dpci_id, i, ret);
+			return ret;
+		}
+		dpci_dev->rx_queue[i].cb = NULL;
+	}
+
+	return 0;
 }
 
 static struct rte_dpaa2_object rte_dpaa2_dpci_obj = {
 	.dev_type = DPAA2_CI,
-	.create = rte_dpaa2_create_dpci_device,
-	.close = rte_dpaa2_close_dpci_device,
+	.create = dpaa2_create_dpci_device,
+	.close = dpaa2_close_dpci_device,
 };
 
 RTE_PMD_REGISTER_DPAA2_OBJECT(dpci, rte_dpaa2_dpci_obj);
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index e154f6b10f..fdb046ed23 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -14,6 +14,7 @@
 #include <dpaax_iova_table.h>
 
 #include <mc/fsl_mc_sys.h>
+#include <mc/fsl_dpci.h>
 #include <fsl_qbman_portal.h>
 #include <bus_fslmc_driver.h>
 
@@ -82,7 +83,6 @@
 #define DPAA2_HW_BUF_RESERVE	0
 #define DPAA2_PACKET_LAYOUT_ALIGN	64 /*changing from 256 */
 
-#define DPAA2_DPCI_MAX_QUEUES 2
 #define DPAA2_INVALID_FLOW_ID 0xffff
 #define DPAA2_INVALID_FQ_ID ((uint32_t)(-1))
 #define DPAA2_INVALID_CGID 0xff
@@ -269,13 +269,16 @@ struct dpaa2_dprc_dev {
 
 struct dpaa2_dpci_dev {
 	TAILQ_ENTRY(dpaa2_dpci_dev) next;
-		/**< Pointer to Next device instance */
+	/**< Pointer to Next device instance */
 	struct fsl_mc_io dpci;  /** handle to DPCI portal object */
 	uint16_t token;
 	RTE_ATOMIC(uint16_t) in_use;
 	uint32_t dpci_id; /*HW ID for DPCI object */
-	struct dpaa2_queue rx_queue[DPAA2_DPCI_MAX_QUEUES];
-	struct dpaa2_queue tx_queue[DPAA2_DPCI_MAX_QUEUES];
+	uint32_t peer_id;
+	uint16_t rx_queue_num;
+	uint16_t tx_queue_num;
+	struct dpaa2_queue *rx_queue;
+	struct dpaa2_queue *tx_queue;
 };
 
 struct dpaa2_dpcon_dev {
@@ -593,6 +596,23 @@ struct dpaa2_dpci_dev *rte_dpaa2_alloc_dpci_dev(void);
 __rte_internal
 void rte_dpaa2_free_dpci_dev(struct dpaa2_dpci_dev *dpci);
 
+__rte_internal
+int rte_dpaa2_dpci_link_attach(struct dpaa2_dpci_dev *dpci_dev,
+	enum dpci_dest dest_type, uint32_t dest_id, uint8_t priority,
+	dpaa2_queue_cb_dqrr_t *rx_cb, struct dpaa2_queue **txq);
+
+/**
+ * Detach all attached Rx queues of an exclusively owned DPCI.
+ * The caller must quiesce producers and drain pending dequeues first.
+ * Successfully detached queues are reusable; on an MC error, the failed
+ * queue and remaining queues retain their callbacks for a subsequent retry.
+ * Do not release the DPCI or its destinations until this returns zero.
+ *
+ * @return 0 on success, or the MC error code on failure.
+ */
+__rte_internal
+int rte_dpaa2_dpci_link_detach(struct dpaa2_dpci_dev *dpci_dev);
+
 /* Global MCP pointer */
 __rte_internal
 void *dpaa2_get_mcp_ptr(int portal_idx);
diff --git a/drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c b/drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c
index 34a3c4f6af..ca3d6f247e 100644
--- a/drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c
+++ b/drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2019, 2024 NXP
+ * Copyright 2018-2019, 2024-2026 NXP
  */
 
 #include <stdio.h>
@@ -76,6 +76,11 @@ dpaa2_cmdif_enqueue_bufs(struct rte_rawdev *dev,
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	cmdif_send_cnxt = (struct rte_dpaa2_cmdif_context *)(context);
+	if (cmdif_send_cnxt->priority >= cidev->tx_queue_num) {
+		DPAA2_CMDIF_ERR("Tx priority %u exceeds DPCI queue count %u",
+			cmdif_send_cnxt->priority, cidev->tx_queue_num);
+		return -EINVAL;
+	}
 	txq = &(cidev->tx_queue[cmdif_send_cnxt->priority]);
 
 	/* Prepare enqueue descriptor */
@@ -141,6 +146,11 @@ dpaa2_cmdif_dequeue_bufs(struct rte_rawdev *dev,
 	swp = DPAA2_PER_LCORE_PORTAL;
 
 	cmdif_rcv_cnxt = (struct rte_dpaa2_cmdif_context *)(context);
+	if (cmdif_rcv_cnxt->priority >= cidev->rx_queue_num) {
+		DPAA2_CMDIF_ERR("Rx priority %u exceeds DPCI queue count %u",
+			cmdif_rcv_cnxt->priority, cidev->rx_queue_num);
+		return -EINVAL;
+	}
 	rxq = &(cidev->rx_queue[cmdif_rcv_cnxt->priority]);
 	dq_storage = rxq->q_storage[0]->dq_storage[0];
 
-- 
2.43.0


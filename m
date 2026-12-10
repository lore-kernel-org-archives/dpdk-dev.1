Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D913606A330
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Sifh0gkt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C2DF40E03;
	Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id BE0C540E03
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 90CD760000B6;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3cDGe7__RXdA; Thu, 10 Dec 2026 13:29:49 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 9505460000AD;
 Thu, 10 Dec 2026 13:29:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 9505460000AD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905788;
 bh=Z+dAICIK+1naVTt8u5Giyof+mZRl90vQhxyGL9eaKQI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Sifh0gkt5vjZpsgOA7bgqdBwR9sckeyCxI1sYsVefR2/xi8HIC2SpMXsm+ZVdaPAI
 Ba3MRfiJObaVRl7wzU34ogCQWW7sSQxeVqEMe28Uv5eSl/mQUxwiGo8FhvMXpES3oh
 7L4DfGj946MkqslClM8O2zmsr6ocxR5KkGbcVj+HCq8FWTlnsjhsvUKmvFB9J2aCR1
 1G4S9XB6UpwnUAUtCpha+RVPtRom2NZKPxNWpKKAXSjB9i/JQJPyzte4zWbZEKWI+8
 hz8Ie8dJyOcSizgmFOOQ9yb969r9lxWjbmU40XFlxq2eOvLMS76eYZkiI43jlTGHui
 h0wQ+3JEsoYoA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C020D1800226;
 Thu, 10 Dec 2026 20:29:47 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 06/60] net/dpaa2: select a per-device Tx SG pool at start
Date: Thu, 10 Dec 2026 17:58:47 +0530
Message-ID: <20261210122942.1609436-7-prashant.gupta_3@nxp.com>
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

Replace the global Tx scatter-gather pool and device count with a
pool reference and ownership flag in each DPNI private structure.

At primary device start, scan configured Rx queues in queue-ID
order and borrow the first DPAA2 pool with enough data room for
128 SG entries after the mbuf headroom. Reuse the cached mempool
ops index for backend identification. Otherwise, create a dedicated
hardware pool named for the DPNI.

Retain dedicated pools across stop/start cycles and free them after
a successful DPNI reset during close. Keep borrowed pools under
application ownership. Secondary processes use the shared reference.

Update all SG Tx call sites and validate segment counts and table
space. Handle post-enable start failures and preserve close errors
during removal. Document pool selection, lifetime and Rx contention.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst        |  22 +++++-
 drivers/net/dpaa2/dpaa2_ethdev.c | 119 +++++++++++++++++++------------
 drivers/net/dpaa2/dpaa2_ethdev.h |   4 +-
 drivers/net/dpaa2/dpaa2_rxtx.c   |  29 ++++++--
 4 files changed, 119 insertions(+), 55 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index c33c312c4f..bc63e11ae7 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -1,5 +1,5 @@
 ..  SPDX-License-Identifier: BSD-3-Clause
-    Copyright 2016,2020-2021 NXP
+    Copyright 2016,2020-2021, 2026 NXP
 
 
 DPAA2 Poll Mode Driver
@@ -423,6 +423,26 @@ Stop the port before changing pools, and keep each pool alive while any
 configured Rx queue uses it. Tx copies from non-DPAA2 pools use the first
 configured Rx queue's pool and reject packets that do not fit its buffers.
 
+Tx scatter-gather pool
+^^^^^^^^^^^^^^^^^^^^^
+
+At primary device start, the PMD checks Rx pools in queue-ID order and
+borrows the first DPAA2 pool with room for 128 scatter-gather entries after
+``RTE_PKTMBUF_HEADROOM``. Tx tables compete with Rx packets for buffers,
+so size the pool accordingly. Borrowed pools remain application-owned and
+must stay alive until device close, including after Rx queue reconfiguration.
+
+If no suitable Rx pool exists, including for Tx-only devices, the PMD
+creates a per-DPNI DPAA2 pool with 2048 objects and a cache size of 256.
+Its data room includes headroom plus space for 128 entries, and it requires
+an available DPBP. Dedicated pools are reused across stop/start and freed
+only after a successful DPNI reset during close.
+Secondary processes use the shared pool reference without creating or
+destroying it; device start must be performed by the primary process.
+
+The Tx fast path neither creates pools nor selects a fallback pool on
+allocation failure; packets not accepted remain application-owned.
+
 
 Supported DPAA2 SoCs
 --------------------
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index eb4306094e..f772a53206 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -10,6 +10,7 @@
 
 #include <eal_export.h>
 #include <rte_mbuf.h>
+#include <rte_errno.h>
 #include <ethdev_driver.h>
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
@@ -109,9 +110,6 @@ dpaa2_dist_size_is_supported(uint16_t n)
 	return false;
 }
 
-int dpaa2_valid_dev;
-struct rte_mempool *dpaa2_tx_sg_pool;
-
 struct rte_dpaa2_xstats_name_off {
 	char name[RTE_ETH_XSTATS_NAME_SIZE];
 	uint8_t page_id; /* dpni statistics page id */
@@ -1493,6 +1491,49 @@ dpaa2_dev_disable(struct rte_eth_dev *dev)
 	return -ETIMEDOUT;
 }
 
+static int
+dpaa2_tx_sg_pool_init(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	const uint16_t data_room_size = RTE_PKTMBUF_HEADROOM +
+		DPAA2_MAX_SGS * sizeof(struct qbman_sge);
+	struct dpaa2_queue *rxq;
+	struct rte_mempool *mp;
+	char name[RTE_MEMPOOL_NAMESIZE];
+	uint16_t queue_id;
+	int ret;
+
+	if (priv->tx_sg_pool_owned)
+		return 0;
+
+	priv->tx_sg_pool = NULL;
+	if (!dev->data->nb_tx_queues)
+		return 0;
+
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		rxq = dev->data->rx_queues[queue_id];
+		mp = rxq->mb_pool;
+		if (mp && mp->ops_index == priv->mem_ops_index &&
+			rte_pktmbuf_data_room_size(mp) >= data_room_size) {
+			priv->tx_sg_pool = mp;
+			return 0;
+		}
+	}
+
+	snprintf(name, sizeof(name), "dpaa2_tx_sg_%d", priv->hw_id);
+	mp = rte_pktmbuf_pool_create_by_ops(name, DPAA2_POOL_SIZE,
+		DPAA2_POOL_CACHE_SIZE, 0, data_room_size, rte_socket_id(),
+		DPAA2_MEMPOOL_OPS_NAME);
+	if (!mp) {
+		ret = -rte_errno;
+		DPAA2_PMD_ERR("dpni.%d: SG pool creation failed: %d", priv->hw_id, ret);
+		return ret;
+	}
+	priv->tx_sg_pool = mp;
+	priv->tx_sg_pool_owned = true;
+	return 0;
+}
+
 static int
 dpaa2_dev_start(struct rte_eth_dev *dev)
 {
@@ -1504,7 +1545,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	struct dpni_error_cfg	err_cfg;
 	struct dpni_queue_id qid;
 	struct dpaa2_queue *dpaa2_q;
-	int ret, i;
+	int ret, i, disable_ret;
 	struct rte_intr_handle *intr_handle;
 
 	dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *dpaa2_dev);
@@ -1512,6 +1553,11 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_PMD_ERR("Device start must be performed by the primary process");
+		return -EPERM;
+	}
+
 	/* napi: FQs are scheduled to their DPCON at rx_queue_setup, not here; just
 	 * select the channel burst (the worker subscribes its portal later)
 	 */
@@ -1556,7 +1602,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 		if (ret) {
 			DPAA2_PMD_ERR("Error in getting flow information: "
 				      "err=%d", ret);
-			return ret;
+			goto disable;
 		}
 		dpaa2_q->fqid = qid.fqid;
 	}
@@ -1567,7 +1613,7 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 		if (ret) {
 			DPAA2_PMD_ERR("Error getting rx err flow information: err=%d",
 						ret);
-			return ret;
+			goto disable;
 		}
 		dpaa2_q = priv->rx_err_vq;
 		dpaa2_q->fqid = qid.fqid;
@@ -1594,9 +1640,13 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 	if (ret) {
 		DPAA2_PMD_ERR("Error to dpni_set_errors_behavior: code = %d",
 			      ret);
-		return ret;
+		goto disable;
 	}
 
+	ret = dpaa2_tx_sg_pool_init(dev);
+	if (ret)
+		goto disable;
+
 	/* if the interrupts were configured on this devices*/
 	if (intr_handle && rte_intr_fd_get(intr_handle) &&
 	    dev->data->dev_conf.intr_conf.lsc != 0) {
@@ -1631,6 +1681,13 @@ dpaa2_dev_start(struct rte_eth_dev *dev)
 		dev->data->tx_queue_state[i] = RTE_ETH_QUEUE_STATE_STARTED;
 
 	return 0;
+
+disable:
+	disable_ret = dpni_disable(dpni, CMD_PRI_LOW, priv->token);
+	if (disable_ret)
+		DPAA2_PMD_ERR("dpni.%d: disable after start failure failed: %d",
+			priv->hw_id, disable_ret);
+	return ret;
 }
 
 /**
@@ -1716,6 +1773,11 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 		return ret;
 	}
 
+	if (priv->tx_sg_pool_owned)
+		rte_mempool_free(priv->tx_sg_pool);
+	priv->tx_sg_pool = NULL;
+	priv->tx_sg_pool_owned = false;
+
 	memset(&link, 0, sizeof(link));
 	rte_eth_linkstatus_set(dev, &link);
 
@@ -3877,35 +3939,6 @@ rte_pmd_dpaa2_set_one_step_ts(uint16_t port_id, uint16_t offset, uint8_t ch_upda
 }
 #endif
 
-static int dpaa2_tx_sg_pool_init(void)
-{
-	char name[RTE_MEMZONE_NAMESIZE];
-
-	if (dpaa2_tx_sg_pool)
-		return 0;
-
-	sprintf(name, "dpaa2_mbuf_tx_sg_pool");
-	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
-		dpaa2_tx_sg_pool = rte_pktmbuf_pool_create(name,
-			DPAA2_POOL_SIZE,
-			DPAA2_POOL_CACHE_SIZE, 0,
-			DPAA2_MAX_SGS * sizeof(struct qbman_sge),
-			rte_socket_id());
-		if (!dpaa2_tx_sg_pool) {
-			DPAA2_PMD_ERR("SG pool creation failed");
-			return -ENOMEM;
-		}
-	} else {
-		dpaa2_tx_sg_pool = rte_mempool_lookup(name);
-		if (!dpaa2_tx_sg_pool) {
-			DPAA2_PMD_ERR("SG pool lookup failed");
-			return -ENOMEM;
-		}
-	}
-
-	return 0;
-}
-
 static int
 rte_dpaa2_probe(struct rte_dpaa2_driver *dpaa2_drv,
 		struct rte_dpaa2_device *dpaa2_dev)
@@ -3959,11 +3992,7 @@ rte_dpaa2_probe(struct rte_dpaa2_driver *dpaa2_drv,
 	/* Invoke PMD device initialization function */
 	diag = dpaa2_dev_init(eth_dev);
 	if (!diag) {
-		diag = dpaa2_tx_sg_pool_init();
-		if (diag)
-			return diag;
 		rte_eth_dev_probing_finish(eth_dev);
-		dpaa2_valid_dev++;
 		return 0;
 	}
 
@@ -3980,18 +4009,14 @@ rte_dpaa2_remove(struct rte_dpaa2_device *dpaa2_dev)
 	eth_dev = rte_eth_dev_allocated(dpaa2_dev->device.name);
 	if (eth_dev) {
 		ret = dpaa2_dev_close(eth_dev);
-		if (ret)
+		if (ret) {
 			DPAA2_PMD_ERR("dpaa2_dev_close ret= %d", ret);
+			return ret;
+		}
 
 		ret = rte_eth_dev_release_port(eth_dev);
 	}
 
-	dpaa2_valid_dev--;
-	if (!dpaa2_valid_dev) {
-		rte_mempool_free(dpaa2_tx_sg_pool);
-		dpaa2_tx_sg_pool = NULL;
-	}
-
 	return ret;
 }
 
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index ee6c3727f4..aeb3886036 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -167,8 +167,6 @@
 #define DPAA2_MAC_STATS_INDEX_DMA_SIZE (DPAA2_MAC_NUM_STATS * sizeof(uint32_t))
 #define DPAA2_MAC_STATS_VALUE_DMA_SIZE (DPAA2_MAC_NUM_STATS * sizeof(uint64_t))
 
-/* Global pool used by driver for SG list TX */
-extern struct rte_mempool *dpaa2_tx_sg_pool;
 /* Maximum SG segments */
 #define DPAA2_MAX_SGS 128
 /* SG pool size */
@@ -420,6 +418,8 @@ struct dpaa2_dev_priv {
 	uint32_t options;
 	void *rx_vq[MAX_RX_QUEUES];
 	void *tx_vq[MAX_TX_QUEUES];
+	struct rte_mempool *tx_sg_pool;
+	bool tx_sg_pool_owned; /**< False when borrowing an application Rx pool */
 	void *tx_conf_vq[MAX_TX_QUEUES * DPAA2_MAX_CHANNELS];
 	void *rx_err_vq;
 	uint32_t flags; /*dpaa2 config flags */
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 682bd4e6c9..344b838dc3 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -457,6 +457,7 @@ eth_fd_to_mbuf(const struct qbman_fd *fd,
 
 static int __rte_noinline __rte_hot
 eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
+		  struct rte_mempool *sg_pool,
 		  struct qbman_fd *fd,
 		  struct sw_buf_free *free_buf,
 		  uint32_t *free_count,
@@ -465,15 +466,20 @@ eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 {
 	struct rte_mbuf *cur_seg = mbuf, *mi, *temp;
 	struct qbman_sge *sgt, *sge = NULL;
+	uint16_t sg_size = mbuf->nb_segs * sizeof(struct qbman_sge);
 	int i, offset = 0;
 
+	if (unlikely(!mbuf->nb_segs || mbuf->nb_segs > DPAA2_MAX_SGS)) {
+		DPAA2_PMD_DP_DEBUG("Invalid S/G segment count: %u", mbuf->nb_segs);
+		return -EINVAL;
+	}
+
 #ifdef RTE_LIBRTE_IEEE1588
 	/* annotation area for timestamp in first buffer */
 	offset = 0x64;
 #endif
 	if (RTE_MBUF_DIRECT(mbuf) &&
-		(mbuf->data_off > (mbuf->nb_segs * sizeof(struct qbman_sge)
-		+ offset))) {
+		(mbuf->data_off > sg_size + offset)) {
 		temp = mbuf;
 		if (rte_mbuf_refcnt_read(temp) > 1) {
 			/* If refcnt > 1, invalid bpid is set to ensure
@@ -491,12 +497,21 @@ eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
 		}
 		DPAA2_SET_FD_OFFSET(fd, offset);
 	} else {
-		temp = rte_pktmbuf_alloc(dpaa2_tx_sg_pool);
-		if (temp == NULL) {
+		if (unlikely(!sg_pool)) {
+			DPAA2_PMD_DP_DEBUG("No S/G pool configured");
+			return -ENODEV;
+		}
+		temp = rte_pktmbuf_alloc(sg_pool);
+		if (!temp) {
 			DPAA2_PMD_DP_DEBUG("No memory to allocate S/G table");
 			return -ENOMEM;
 		}
-		DPAA2_SET_ONLY_FD_BPID(fd, mempool_to_bpid(dpaa2_tx_sg_pool));
+		if (unlikely(rte_pktmbuf_tailroom(temp) < sg_size)) {
+			DPAA2_PMD_DP_DEBUG("Insufficient space for S/G table: %u", sg_size);
+			rte_pktmbuf_free(temp);
+			return -ENOSPC;
+		}
+		DPAA2_SET_ONLY_FD_BPID(fd, mempool_to_bpid(sg_pool));
 		DPAA2_SET_FD_OFFSET(fd, temp->data_off);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 		rte_mempool_check_cookies(rte_mempool_from_obj((void *)temp),
@@ -1504,6 +1519,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					mp = (*bufs)->pool;
 					if (eth_mbuf_to_sg_fd(*bufs,
+							      priv->tx_sg_pool,
 							      &fd_arr[loop],
 							      buf_to_free,
 							      &free_count,
@@ -1552,6 +1568,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				bpid = mempool_to_bpid(mp);
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					if (eth_mbuf_to_sg_fd(*bufs,
+							priv->tx_sg_pool,
 							&fd_arr[loop],
 							buf_to_free,
 							&free_count,
@@ -1835,6 +1852,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			bpid = mempool_to_bpid(mp);
 			if (unlikely((*bufs)->nb_segs > 1)) {
 				if (eth_mbuf_to_sg_fd(*bufs,
+						      priv->tx_sg_pool,
 						      &fd_arr[loop],
 						      buf_to_free,
 						      &free_count,
@@ -2007,6 +2025,7 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				bpid = mempool_to_bpid(mp);
 				if (unlikely((*bufs)->nb_segs > 1)) {
 					if (eth_mbuf_to_sg_fd(*bufs,
+							      priv->tx_sg_pool,
 							      &fd_arr[loop],
 							      buf_to_free,
 							      &free_count,
-- 
2.43.0


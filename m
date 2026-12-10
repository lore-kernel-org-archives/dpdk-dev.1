Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6094D606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=VKKTcpZS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E96842F83;
	Thu, 10 Dec 2026 13:30:45 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 4A41A42E15
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:11 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 1EF22600048D;
 Thu, 10 Dec 2026 13:30:11 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1mZrF1yTFR8R; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id AC1066000496;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com AC1066000496
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905809;
 bh=iPzrxqN3tpK3zpqC+NCLkwxO6E40VMe7n3YkpB0gXN4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=VKKTcpZSYagQcEvQaYLNcAQmXIHgoHrP22+42xnWqnIcoJNlxNSFnGPBtWP5aYVt3
 xwVKyjpHZBKpBMkKv4jV5vfqjYp3EgNu8AxlnZtaxiWr9CIwk3+II55eyPcLE6j67U
 ICB5WgsndHos5cLb2XuB8cvLSx4/xeKBgy/8avfz5DhAeRBOsnqXfV2w1OFvAOlzPo
 5KR+kIapV+Lrmo+rnp8oZ92PORhJop7tNbc5eZUtXXHUE+lkwSAwwYK0KVqgW8JMqf
 EarvAi1S2EHYyfx1nHLsG3Ok76HaSIJEO5WbBd1bKCBALuh4b8GYZmhma9h5QM34fb
 cLe12W4H7YjzQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 2C46018000B6;
 Thu, 10 Dec 2026 20:30:08 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 59/60] drivers: unify DPAA2 Tx confirmation handling
Date: Thu, 10 Dec 2026 17:59:40 +0530
Message-ID: <20261210122942.1609436-60-prashant.gupta_3@nxp.com>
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

Rework DPAA2 Tx fast path and confirmation flow to keep behavior
consistent between dynamic confirmation mode and absolute confirmation
mode.

- Make single-segment Tx use confirmation FD path when confirmation is
  needed, including dynamic-conf cases.
- Keep absolute-conf path explicit and aligned with existing confirm
  accounting.
- Consolidate segment-copy helper usage in Tx FD build path to avoid
  duplicated logic and mismatched offset handling.
- Drop unnecessary packet argument from fast mbuf-to-FD helper and keep
  debug cookie handling at call site.
- Preserve no-conf SG fallback behavior for non-hw-pool buffers.

This keeps Tx confirmation accounting/release paths consistent across
dynamic-conf and absolute-conf modes and avoids regressions in ordered Tx.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst                    |   38 +-
 doc/guides/rel_notes/release_27_03.rst       |    6 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h      |    8 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni.c       |    2 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h |    4 +
 drivers/net/dpaa2/dpaa2_ethdev.c             |  106 +-
 drivers/net/dpaa2/dpaa2_ethdev.h             |   32 +-
 drivers/net/dpaa2/dpaa2_ptp.c                |    4 +-
 drivers/net/dpaa2/dpaa2_rxtx.c               | 1666 ++++++++++--------
 drivers/net/dpaa2/dpaa2_tm.c                 |    3 +-
 10 files changed, 1109 insertions(+), 760 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 03da7b66ce..7a8522554a 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -562,10 +562,44 @@ so the last valid value takes precedence.
   of the packet pull command which is issued  in the previous cycle.
   e.g. ``fslmc:dpni.1,drv_no_prefetch=1``
 
-* Use dev arg option  ``drv_tx_conf=1`` to enable TX confirmation mode.
-  In this mode tx conf queues need to be polled to free the buffers.
+* Use dev arg option  ``drv_tx_conf=1`` to enable absolute TX confirmation mode.
+  In this mode every transmitted buffer is returned on a tx conf queue which
+  needs to be polled to free the buffers.
   e.g. ``fslmc:dpni.1,drv_tx_conf=1``
 
+  The driver loopback path also polls Tx confirmations in this mode.
+  Loopback frames retain their Rx buffer-pool identifiers and are reclaimed
+  from their frame descriptors, rather than treating the Rx FLC as an mbuf
+  pointer. Outstanding loopback confirmations are included in the stop drain.
+
+* Use dev arg option  ``drv_tx_dyn_conf=1`` to enable dynamic TX confirmation
+  mode. In this mode only buffers that cannot be released directly by the
+  hardware (for example indirect, external or shared buffers) are returned on
+  a tx conf queue which needs to be polled to free the buffers.
+  e.g. ``fslmc:dpni.1,drv_tx_dyn_conf=1``
+
+  The two confirmation options are mutually exclusive: enabling both
+  causes initialization to fail. Setting either option to zero disables
+  only that option, not the other confirmation mode.
+
+  Copy fallback retains the original buffers until enqueue accepts the
+  corresponding frames. A short Tx return leaves the unsent packets owned
+  by the caller and releases their temporary copies and S/G tables.
+
+  Stop all worker accesses to the port before stopping it.
+  The driver reclaims prefetched confirmations from every lcore and waits
+  for outstanding confirmations before taking the link down and disabling
+  the device. It also consumes this port's per-Tx-queue ordered enqueue
+  responses, reclaiming rejected frames without consuming responses
+  belonging to other ports or devices.
+  The drain has a shared one-second timeout, including enqueue-response
+  and portal waits.
+  If confirmations do not complete, port stop returns ``-ETIMEDOUT``
+  without disabling the device or freeing its queues.
+  Resolve the outstanding traffic and retry stop before closing the port.
+  Close and device removal also check confirmations before resetting
+  the device and releasing queue storage.
+
 * Use dev arg option ``drv_rx_parse_drop=1`` to configure the system
   to start dropping the error packets in hardware (parse errors).
   e.g. ``fslmc:dpni.1,drv_rx_parse_drop=1``
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 08a85b1f7a..20790f2b78 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -87,6 +87,12 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Added dynamic Tx confirmation with ``drv_tx_dyn_conf=1``, mutually exclusive
+  with absolute confirmation selected by ``drv_tx_conf=1``.
+  For enabled confirmation modes, stop/close drain outstanding confirmations
+  with a shared one-second timeout and return ``-ETIMEDOUT`` if drain cannot
+  complete.
+
   Aligned Tx queue mapping with the DPNI channel/traffic-class topology,
   exposing one sender-flow-zero queue per pair, up to 16 channels and
   128 queues while retaining complete TC sets.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 5fc4b4496f..4e65941629 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -449,7 +449,6 @@ struct __rte_cache_aligned dpaa2_queue {
 	struct dpaa2_queue *tx_conf_queue;
 	int32_t eventfd;	/*!< Event Fd of this queue */
 	uint16_t nb_desc;
-	uint16_t tm_sw_td;	/*!< TM software taildrop */
 	uint64_t offloads;
 	uint64_t lpbk_cntx;
 	uint8_t data_stashing_off;
@@ -660,7 +659,9 @@ enum qbman_fd_format {
 	(((uint64_t)((fd)->simple.flc_hi) << 32) + (fd)->simple.flc_lo)
 #define DPAA2_GET_FD_ERR(fd)   ((fd)->simple.ctrl & 0x000000FF)
 #define DPAA2_GET_FD_FA_ERR(fd)   ((fd)->simple.ctrl & 0x00000040)
-#define DPAA2_GET_FLE_OFFSET(fle) (((fle)->fin_bpid_offset & 0x0FFF0000) >> 16)
+#define DPAA2_FLE_OFFSET_MASK 0xFFF
+#define DPAA2_GET_FLE_OFFSET(fle) \
+	(((fle)->fin_bpid_offset >> 16) & DPAA2_FLE_OFFSET_MASK)
 #define DPAA2_SET_FLE_SG_EXT(fle) ((fle)->fin_bpid_offset |= (uint64_t)1 << 29)
 #define DPAA2_IS_SET_FLE_SG_EXT(fle)	\
 	(((fle)->fin_bpid_offset & ((uint64_t)1 << 29)) ? 1 : 0)
@@ -674,6 +675,7 @@ enum qbman_fd_format {
 } while (0)
 #define DPAA2_FD_GET_FORMAT(fd)	(((fd)->simple.bpid_offset >> 28) & 0x3)
 
+#define DPAA2_SG_OFFSET_MASK 0xFFF
 #define DPAA2_SG_SET_FORMAT(sg, format)	do {				\
 		(sg)->fin_bpid_offset &= 0xCFFFFFFF;			\
 		(sg)->fin_bpid_offset |= (uint32_t)format << 28;	\
@@ -684,6 +686,8 @@ enum qbman_fd_format {
 		(sg)->fin_bpid_offset |= (uint32_t)fin << 31;		\
 } while (0)
 #define DPAA2_SG_IS_FINAL(sg) (!!((sg)->fin_bpid_offset >> 31))
+#define DPAA2_GET_SG_IVP(sg) \
+	(((sg)->fin_bpid_offset & 0x00004000) >> 14)
 /* Only Enqueue Error responses will be
  * pushed on FQID_ERR of Enqueue FQ
  */
diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
index e26412a2a2..d99298ba6b 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni.c
@@ -531,7 +531,7 @@ dpaa2_dev_set_rx_pools(struct rte_eth_dev *dev)
 		bpool_cfg.pools[0].priority_mask = 0;
 
 	/* ... rx buffer layout ... */
-	if (priv->flags & DPAA2_TX_DYNAMIC_CONF_ENABLE) {
+	if (priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF) {
 		/** Additional headroom layout for IPSec with TX configure
 		 * dynamic enabled.
 		 */
diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
index 4b655f5a9e..f0d78e42a2 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
@@ -295,6 +295,10 @@ struct dpaa2_faead {
 /*UPD (Update prepended data)*/
 #define DPAA2_ANNOT_FAEAD_UPD		0x00000010
 
+#define DPAA2_TX_CONFIRM_ENABLE \
+	(DPAA2_ANNOT_FAEAD_A4V | DPAA2_ANNOT_FAEAD_EBDD | \
+	DPAA2_ANNOT_FAEAD_EBDDV)
+
 /* Debug frame, otherwise supposed to be discarded */
 #define DPAA2_ETH_FAS_DISC	      0x80000000
 /* MACSEC frame */
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index b31867ffc4..0e45d0aca9 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -70,11 +70,27 @@ dpaa2_dev_args_set_rx_intr_dpio_mode(void *vdev, const char *key, int val)
 	priv->rx_intr_dpio_mode = val;
 }
 
+#define DRIVER_TX_CONF "drv_tx_conf"
+#define DRIVER_TX_DYNAMIC_CONF "drv_tx_dyn_conf"
+
+static void
+dpaa2_dev_args_set_tx_conf(void *vdev, const char *key, int val)
+{
+	struct rte_eth_dev *dev = vdev;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+
+	if (!strcmp(DRIVER_TX_CONF, key))
+		priv->tx_conf_requested = !!val;
+	else if (!strcmp(DRIVER_TX_DYNAMIC_CONF, key))
+		priv->tx_dyn_conf_requested = !!val;
+}
+
 /* Generate the parse table and registered keys from the same list. */
 #define DPAA2_DEVARGS(ENTRY) \
 	ENTRY("drv_loopback", NULL, DPAA2_RX_LOOPBACK_MODE) \
 	ENTRY("drv_no_prefetch", NULL, DPAA2_NO_PREFETCH_RX) \
-	ENTRY("drv_tx_conf", NULL, DPAA2_TX_CONF_ENABLE) \
+	ENTRY(DRIVER_TX_CONF, dpaa2_dev_args_set_tx_conf, 0) \
+	ENTRY(DRIVER_TX_DYNAMIC_CONF, dpaa2_dev_args_set_tx_conf, 0) \
 	ENTRY("drv_rx_parse_drop", NULL, DPAA2_PARSE_ERR_DROP) \
 	ENTRY("drv_rx_rss_hash", NULL, DPAA2_RX_RSS_HASH_FLAG) \
 	ENTRY("drv_rx_print_parser_result", NULL, DPAA2_RX_PRINT_PSR_RESULT_FLAG) \
@@ -572,7 +588,7 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
-	if (priv->flags & DPAA2_TX_CONF_ENABLE)
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF)
 		tot_queues = priv->nb_rx_queues + 2 * priv->nb_tx_queues;
 	else
 		tot_queues = priv->nb_rx_queues + priv->nb_tx_queues;
@@ -630,7 +646,7 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 		}
 	}
 
-	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
 		/*Setup tx confirmation queues*/
 		for (i = 0; i < priv->nb_tx_queues; i++) {
 			mc_q->eth_data = dev->data;
@@ -921,7 +937,7 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 			rte_free(dpaa2_q->cscn);
 			priv->tx_vq[i] = NULL;
 		}
-		if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+		if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
 			/* cleanup tx conf queue storage */
 			for (i = 0; i < priv->nb_tx_queues; i++) {
 				dpaa2_q = priv->tx_conf_vq[i];
@@ -1761,7 +1777,7 @@ dpaa2_dev_tx_queue_setup(struct rte_eth_dev *dev,
 		return ret;
 	}
 
-	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
 		tc_id = dpaa2_tx_conf_q->tc_index;
 		flow_id = dpaa2_tx_conf_q->flow_id;
 		dpaa2_q->tx_conf_queue = dpaa2_tx_conf_q;
@@ -2198,6 +2214,11 @@ dpaa2_dev_stop(struct rte_eth_dev *dev)
 					     dpaa2_interrupt_handler,
 					     (void *)dev);
 	}
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
+		ret = dpaa2_dev_tx_conf_drain(dev);
+		if (ret)
+			return ret;
+	}
 
 	dpaa2_dev_set_link_down(dev);
 
@@ -2260,7 +2281,11 @@ dpaa2_dev_close(struct rte_eth_dev *dev)
 	ret = dpaa2_quiesce_rx_intr_queues(dev);
 	if (ret)
 		return ret;
-
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
+		ret = dpaa2_dev_tx_conf_drain(dev);
+		if (ret)
+			return ret;
+	}
 	if (priv->q_base) {
 		for (i = 0; i < priv->nb_tx_queues; i++) {
 			if (!priv->tx_vq[i])
@@ -4210,17 +4235,33 @@ dpaa2_dev_ep_init(struct rte_dpaa2_device *dpaa2_dev,
 	return 0;
 }
 
-static void __rte_noinline
+static int __rte_noinline
 dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 {
 	struct dpaa2_dev_priv *priv = eth_dev->data->dev_private;
 
 	priv->flags = 0;
 	priv->en_loose_ordered = 1;
+	priv->tx_conf_requested = false;
+	priv->tx_dyn_conf_requested = false;
+	priv->tx_conf_type = DPAA2_TX_NO_CONF;
 	priv->rx_intr_dpio_mode = DPAA2_RX_INTR_DPIO_PER_LCORE;
 	if (priv->svr_family == SVR_LX2160A)
 		priv->flags |= DPAA2_RX_RSS_HASH_FLAG;
 	dpaax_get_devargs(s_dpaa2_devargs, eth_dev, &priv->flags, dpaa2_logtype_pmd);
+	if (priv->tx_conf_requested && priv->tx_dyn_conf_requested) {
+		DPAA2_PMD_ERR("drv_tx_conf and drv_tx_dyn_conf are mutually exclusive");
+		return -EINVAL;
+	}
+	if (priv->tx_conf_requested)
+		priv->tx_conf_type = DPAA2_TX_ABSOLUTE_CONF;
+	else if (priv->tx_dyn_conf_requested)
+		priv->tx_conf_type = DPAA2_TX_DYNAMIC_CONF;
+	priv->flags &= ~(DPAA2_TX_CONF_ENABLE | DPAA2_TX_DYNAMIC_CONF_ENABLE);
+	if (priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF)
+		priv->flags |= DPAA2_TX_CONF_ENABLE;
+	else if (priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF)
+		priv->flags |= DPAA2_TX_CONF_ENABLE | DPAA2_TX_DYNAMIC_CONF_ENABLE;
 	if ((priv->flags & DPAA2_RX_RSS_HASH_FLAG) && priv->svr_family != SVR_LX2160A) {
 		DPAA2_PMD_WARN("RSS hash reporting enables hash FLC; "
 			"on LS2 this disables data/annotation stashing for hash FLC frames");
@@ -4236,6 +4277,8 @@ dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 		priv->flags |= DPAA2_RX_PRINT_PSR_RESULT_FLAG;
 	if (getenv("DPAA2_STRICT_ORDERING_ENABLE"))
 		priv->en_loose_ordered = 0;
+
+	return 0;
 }
 
 static int
@@ -4268,7 +4311,13 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
 		priv->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
-		dpaa2_dev_args_init(eth_dev);
+		ret = dpaa2_dev_args_init(eth_dev);
+		if (ret) {
+			DPAA2_PMD_ERR("Invalid DPAA2 devargs");
+			rte_free(dpni_dev);
+			eth_dev->process_private = NULL;
+			return ret;
+		}
 	}
 
 	eth_dev->dev_ops = &dpaa2_ethdev_ops;
@@ -4395,8 +4444,13 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	priv->options = attr.options;
 	priv->max_mac_filters = attr.mac_filter_entries;
 	priv->max_vlan_filters = attr.vlan_filter_entries;
+	rte_atomic_store_explicit(&priv->tx_conf_pending, 0, rte_memory_order_relaxed);
 #if defined(RTE_LIBRTE_IEEE1588)
 	DPAA2_PMD_INFO("DPDK IEEE1588 is enabled");
+	priv->tx_conf_requested = true;
+	priv->tx_dyn_conf_requested = false;
+	priv->tx_conf_type = DPAA2_TX_ABSOLUTE_CONF;
+	priv->flags &= ~DPAA2_TX_DYNAMIC_CONF_ENABLE;
 	priv->flags |= DPAA2_TX_CONF_ENABLE;
 #endif
 	/* Allocate memory for hardware structure for queues */
@@ -4408,7 +4462,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	for (i = 0; i < priv->num_channels; i++) {
 		/*Set tx-conf and error configuration*/
-		if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+		if (priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF) {
 			ret = dpni_set_tx_confirmation_mode(dpni_dev,
 				CMD_PRI_LOW, priv->token, i, DPNI_CONF_AFFINE);
 		} else {
@@ -4425,12 +4479,11 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	 * Table of mac_filter_entries size is allocated so that RTE ether lib
 	 * can add MAC entries when rte_eth_dev_mac_addr_add is called.
 	 */
-	eth_dev->data->mac_addrs = rte_zmalloc("dpni",
+	eth_dev->data->mac_addrs = rte_zmalloc(NULL,
 		RTE_ETHER_ADDR_LEN * attr.mac_filter_entries, 0);
-	if (eth_dev->data->mac_addrs == NULL) {
-		DPAA2_PMD_ERR(
-		   "Failed to allocate %d bytes needed to store MAC addresses",
-		   RTE_ETHER_ADDR_LEN * attr.mac_filter_entries);
+	if (!eth_dev->data->mac_addrs) {
+		DPAA2_PMD_ERR("Failed to allocate memory for %d MAC filter entries",
+			attr.mac_filter_entries);
 		ret = -ENOMEM;
 		goto init_err;
 	}
@@ -4445,34 +4498,23 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 
 	/* ... tx buffer layout ... */
 	memset(&layout, 0, sizeof(struct dpni_buffer_layout));
-	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
-		layout.options = DPNI_BUF_LAYOUT_OPT_FRAME_STATUS |
-				 DPNI_BUF_LAYOUT_OPT_TIMESTAMP;
+	layout.options = DPNI_BUF_LAYOUT_OPT_FRAME_STATUS;
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
+		layout.options |= DPNI_BUF_LAYOUT_OPT_TIMESTAMP;
 		layout.pass_timestamp = true;
-	} else {
-		layout.options = DPNI_BUF_LAYOUT_OPT_FRAME_STATUS;
 	}
 	layout.pass_frame_status = 1;
 	ret = dpni_set_buffer_layout(dpni_dev, CMD_PRI_LOW, priv->token,
-				     DPNI_QUEUE_TX, &layout);
+		DPNI_QUEUE_TX, &layout);
 	if (ret) {
 		DPAA2_PMD_ERR("Error (%d) in setting tx buffer layout", ret);
 		goto init_err;
 	}
-
-	/* ... tx-conf and error buffer layout ... */
-	memset(&layout, 0, sizeof(struct dpni_buffer_layout));
-	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
-		layout.options = DPNI_BUF_LAYOUT_OPT_TIMESTAMP;
-		layout.pass_timestamp = true;
-	}
-	layout.options |= DPNI_BUF_LAYOUT_OPT_FRAME_STATUS;
-	layout.pass_frame_status = 1;
+	/** Tx conf has same layout as TX.*/
 	ret = dpni_set_buffer_layout(dpni_dev, CMD_PRI_LOW, priv->token,
-				     DPNI_QUEUE_TX_CONFIRM, &layout);
+		DPNI_QUEUE_TX_CONFIRM, &layout);
 	if (ret) {
-		DPAA2_PMD_ERR("Error (%d) in setting tx-conf buffer layout",
-			     ret);
+		DPAA2_PMD_ERR("Error (%d) in setting tx-conf buffer layout", ret);
 		goto init_err;
 	}
 
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index d7af815951..29df6c2255 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -9,6 +9,7 @@
 #define _DPAA2_ETHDEV_H
 
 #include <rte_compat.h>
+#include <rte_stdatomic.h>
 #include <rte_event_eth_rx_adapter.h>
 #include <rte_pmd_dpaa2.h>
 
@@ -144,12 +145,8 @@ dpaa2_napi_sub_dpio_set(struct dpaa2_queue_napi *napi, struct dpaa2_dpio_dev *dp
 
 #define DPAA2_TX_DPNI_LOOPBACK_MODE	RTE_BIT32(7)
 
-/* Tx confirmation enabled */
 #define DPAA2_TX_CONF_ENABLE	RTE_BIT32(8)
 
-/* Tx dynamic confirmation enabled,
- * only valid with Tx confirmation enabled.
- */
 #define DPAA2_TX_DYNAMIC_CONF_ENABLE	RTE_BIT32(9)
 
 /* Disable data stashing (prefetch of packet data into CPU cache) */
@@ -233,15 +230,6 @@ dpaa2_napi_sub_dpio_set(struct dpaa2_queue_napi *napi, struct dpaa2_dpio_dev *dp
 #define DPAA2_POOL_SIZE 2048
 /* SG pool cache size */
 #define DPAA2_POOL_CACHE_SIZE 256
-/* structure to free external and indirect
- * buffers.
- */
-struct sw_buf_free {
-	/* To which packet this segment belongs */
-	uint16_t pkt_id;
-	/* The actual segment */
-	struct rte_mbuf *seg;
-};
 
 /* enable timestamp in mbuf*/
 extern bool dpaa2_enable_ts[];
@@ -471,6 +459,12 @@ enum dpaa2_rx_intr_dpio_mode {
 	DPAA2_RX_INTR_DPIO_PER_QUEUE = 1
 };
 
+enum dpaa2_tx_conf_type {
+	DPAA2_TX_NO_CONF,
+	DPAA2_TX_ABSOLUTE_CONF,
+	DPAA2_TX_DYNAMIC_CONF
+};
+
 struct dpaa2_dev_priv {
 	void *hw;
 	int32_t hw_id;
@@ -490,6 +484,11 @@ struct dpaa2_dev_priv {
 	bool tx_sg_pool_owned; /**< False when borrowing an application Rx pool */
 	void *tx_conf_vq[MAX_TX_QUEUES];
 	void *rx_err_vq;
+	enum dpaa2_tx_conf_type tx_conf_type;
+	bool tx_conf_requested;
+	bool tx_dyn_conf_requested;
+
+	RTE_ATOMIC(uint64_t) tx_conf_pending;
 	uint32_t flags; /*dpaa2 config flags */
 	uint8_t max_mac_filters;
 	uint8_t max_vlan_filters;
@@ -525,10 +524,10 @@ struct dpaa2_dev_priv {
 	uint64_t rx_timestamp;
 	/*stores timestamp of last received tx confirmation packet on dev*/
 	uint64_t tx_timestamp;
-	/* stores pointer to next tx_conf queue that should be processed,
+	/* stores next tx queue to be confirmed that should be processed,
 	 * it corresponds to last packet transmitted
 	 */
-	struct dpaa2_queue *next_tx_conf_queue;
+	struct dpaa2_queue *next_txq_to_cnf;
 
 	rte_spinlock_t lpbk_qp_lock;
 
@@ -721,7 +720,8 @@ uint16_t dpaa2_dev_tx_multi_txq_ordered(void **queue,
 
 struct rte_mbuf *dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *dpaa2_q);
 void dpaa2_flow_clean(struct rte_eth_dev *dev);
-uint16_t dpaa2_dev_tx_conf(void *queue)  __rte_unused;
+uint16_t dpaa2_dev_tx_conf(void *txq, int drain);
+int dpaa2_dev_tx_conf_drain(struct rte_eth_dev *dev);
 
 int dpaa2_timesync_enable(struct rte_eth_dev *dev);
 int dpaa2_timesync_disable(struct rte_eth_dev *dev);
diff --git a/drivers/net/dpaa2/dpaa2_ptp.c b/drivers/net/dpaa2/dpaa2_ptp.c
index 49e83fea15..1774e187dc 100644
--- a/drivers/net/dpaa2/dpaa2_ptp.c
+++ b/drivers/net/dpaa2/dpaa2_ptp.c
@@ -103,9 +103,9 @@ int dpaa2_timesync_read_tx_timestamp(struct rte_eth_dev *dev,
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 
-	if (priv->next_tx_conf_queue) {
+	if (priv->next_txq_to_cnf) {
 		while (!priv->tx_timestamp)
-			dpaa2_dev_tx_conf(priv->next_tx_conf_queue);
+			dpaa2_dev_tx_conf(priv->next_txq_to_cnf, 1);
 	} else {
 		return -1;
 	}
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 66746fcb7f..41053c2442 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -7,6 +7,7 @@
 
 #include <time.h>
 #include <net/if.h>
+#include <inttypes.h>
 #include <sys/types.h>
 
 #include <eal_export.h>
@@ -15,6 +16,7 @@
 #include <rte_malloc.h>
 #include <rte_memcpy.h>
 #include <rte_pause.h>
+#include <rte_cycles.h>
 #include <rte_string_fns.h>
 #include <dev_driver.h>
 
@@ -29,6 +31,12 @@
 #include "base/dpaa2_hw_dpni_annot.h"
 #include "dpaa2_parser_decode.h"
 
+#define DPAA2_TX_FD_FAEAD_OFFSET \
+	(DPAA2_FD_PTA_SIZE + DPAA2_FD_HW_ANNOT_FAEAD_OFFSET)
+
+#define DPAA2_DYN_TX_FD_MIN_HEADROOM \
+	(DPAA2_TX_FD_FAEAD_OFFSET + sizeof(struct dpaa2_faead))
+
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV4 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4)
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV6 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6)
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP \
@@ -109,6 +117,15 @@ dpaa2_timestamp_dynfield(struct rte_mbuf *mbuf)
 	DPAA2_RESET_FD_FLC(_fd);		\
 } while (0)
 
+#define DPAA2_MBUF_TO_CONF_CONTIG_FD(_mbuf, _fd) do { \
+	const struct rte_mbuf *conf_pkt = (_mbuf); \
+	struct qbman_fd *conf_desc = (_fd); \
+	\
+	DPAA2_MBUF_TO_CONTIG_FD(conf_pkt, conf_desc, MAX_BPID); \
+	DPAA2_SET_FD_IVP(conf_desc); \
+	DPAA2_SET_FD_FLC(conf_desc, conf_pkt); \
+} while (0)
+
 static __rte_noinline void
 dpaa2_dev_rx_parse_vlan(struct rte_mbuf *m, uint32_t *packet_type,
 	const struct dpaa2_annot_hdr *annotation, bool qinq, bool sp)
@@ -860,139 +877,10 @@ dpaa2_dev_rx_active_dq_storage(struct queue_storage_info_t *q_storage,
 	set_swp_active_dqs(dpio, dq_storage);
 }
 
-static int __rte_noinline __rte_hot
-eth_mbuf_to_sg_fd(struct rte_mbuf *mbuf,
-		  struct rte_mempool *sg_pool,
-		  struct qbman_fd *fd,
-		  struct sw_buf_free *free_buf,
-		  uint32_t *free_count,
-		  uint32_t pkt_id,
-		  uint16_t bpid)
-{
-	struct rte_mbuf *cur_seg = mbuf, *mi, *temp;
-	struct qbman_sge *sgt, *sge = NULL;
-	uint16_t sg_size = mbuf->nb_segs * sizeof(struct qbman_sge);
-	int i, offset = 0;
-
-	if (unlikely(!mbuf->nb_segs || mbuf->nb_segs > DPAA2_MAX_SGS)) {
-		DPAA2_PMD_DP_DEBUG("Invalid S/G segment count: %u", mbuf->nb_segs);
-		return -EINVAL;
-	}
-
-#ifdef RTE_LIBRTE_IEEE1588
-	/* annotation area for timestamp in first buffer */
-	offset = 0x64;
-#endif
-	if (RTE_MBUF_DIRECT(mbuf) &&
-		(mbuf->data_off > sg_size + offset)) {
-		temp = mbuf;
-		if (rte_mbuf_refcnt_read(temp) > 1) {
-			/* If refcnt > 1, invalid bpid is set to ensure
-			 * buffer is not freed by HW
-			 */
-			fd->simple.bpid_offset = 0;
-			DPAA2_SET_FD_IVP(fd);
-			rte_mbuf_refcnt_update(temp, -1);
-		} else {
-			DPAA2_SET_ONLY_FD_BPID(fd, bpid);
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-			rte_mempool_check_cookies(rte_mempool_from_obj((void *)temp),
-					(void **)&temp, 1, 0);
-#endif
-		}
-		DPAA2_SET_FD_OFFSET(fd, offset);
-	} else {
-		if (unlikely(!sg_pool)) {
-			DPAA2_PMD_DP_DEBUG("No S/G pool configured");
-			return -ENODEV;
-		}
-		temp = rte_pktmbuf_alloc(sg_pool);
-		if (!temp) {
-			DPAA2_PMD_DP_DEBUG("No memory to allocate S/G table");
-			return -ENOMEM;
-		}
-		if (unlikely(rte_pktmbuf_tailroom(temp) < sg_size)) {
-			DPAA2_PMD_DP_DEBUG("Insufficient space for S/G table: %u", sg_size);
-			rte_pktmbuf_free(temp);
-			return -ENOSPC;
-		}
-#ifdef RTE_LIBRTE_IEEE1588
-		/* Confirmation reads the timestamp request from the FD buffer. */
-		temp->ol_flags |= mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST;
-#endif
-		DPAA2_SET_ONLY_FD_BPID(fd, mempool_to_bpid(sg_pool));
-		DPAA2_SET_FD_OFFSET(fd, temp->data_off);
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-		rte_mempool_check_cookies(rte_mempool_from_obj((void *)temp),
-			(void **)&temp, 1, 0);
-#endif
-	}
-	DPAA2_SET_FD_ADDR(fd, DPAA2_MBUF_VADDR_TO_IOVA(temp));
-	DPAA2_SET_FD_LEN(fd, mbuf->pkt_len);
-	DPAA2_FD_SET_FORMAT(fd, qbman_fd_sg);
-	DPAA2_RESET_FD_FRC(fd);
-	DPAA2_RESET_FD_CTRL(fd);
-	DPAA2_RESET_FD_FLC(fd);
-	/*Set Scatter gather table and Scatter gather entries*/
-	sgt = (struct qbman_sge *)(
-			(size_t)DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd))
-			+ DPAA2_GET_FD_OFFSET(fd));
-
-	for (i = 0; i < mbuf->nb_segs; i++) {
-		sge = &sgt[i];
-		/*Resetting the buffer pool id and offset field*/
-		sge->fin_bpid_offset = 0;
-		DPAA2_SET_FLE_ADDR(sge, rte_pktmbuf_iova(cur_seg));
-		sge->length = cur_seg->data_len;
-		if (RTE_MBUF_DIRECT(cur_seg)) {
-			/* if we are using inline SGT in same buffers
-			 * set the FLE FMT as Frame Data Section
-			 */
-			if (temp == cur_seg) {
-				DPAA2_SG_SET_FORMAT(sge, qbman_fd_list);
-				DPAA2_SET_FLE_IVP(sge);
-			} else {
-				if (rte_mbuf_refcnt_read(cur_seg) > 1) {
-				/* If refcnt > 1, invalid bpid is set to ensure
-				 * buffer is not freed by HW
-				 */
-					DPAA2_SET_FLE_IVP(sge);
-					rte_mbuf_refcnt_update(cur_seg, -1);
-				} else {
-					DPAA2_SET_FLE_BPID(sge,
-						mempool_to_bpid(cur_seg->pool));
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-				rte_mempool_check_cookies(rte_mempool_from_obj((void *)cur_seg),
-					(void **)&cur_seg, 1, 0);
-#endif
-				}
-			}
-		} else if (RTE_MBUF_HAS_EXTBUF(cur_seg)) {
-			free_buf[*free_count].seg = cur_seg;
-			free_buf[*free_count].pkt_id = pkt_id;
-			++*free_count;
-			DPAA2_SET_FLE_IVP(sge);
-		} else {
-			/* Get owner MBUF from indirect buffer */
-			mi = rte_mbuf_from_indirect(cur_seg);
-			if (rte_mbuf_refcnt_read(mi) > 1) {
-				/* If refcnt > 1, invalid bpid is set to ensure
-				 * owner buffer is not freed by HW
-				 */
-				DPAA2_SET_FLE_IVP(sge);
-			} else {
-				DPAA2_SET_FLE_BPID(sge,
-						   mempool_to_bpid(mi->pool));
-				rte_mbuf_refcnt_update(mi, 1);
-			}
-			free_buf[*free_count].seg = cur_seg;
-			free_buf[*free_count].pkt_id = pkt_id;
-			++*free_count;
-		}
-		cur_seg = cur_seg->next;
-	}
-	DPAA2_SG_SET_FINAL(sge, true);
-	return 0;
+static __rte_always_inline bool
+dpaa2_dev_tx_headroom_private(const struct rte_mbuf *mbuf)
+{
+	return RTE_MBUF_DIRECT(mbuf) && rte_mbuf_refcnt_read(mbuf) == 1;
 }
 
 static __rte_always_inline void
@@ -1017,131 +905,6 @@ dpaa2_dev_prefetch_next_psr_dummy(const struct qbman_result *dq __rte_unused)
 {
 }
 
-static void
-eth_mbuf_to_fd(struct rte_mbuf *mbuf,
-	       struct qbman_fd *fd,
-	       struct sw_buf_free *buf_to_free,
-	       uint32_t *free_count,
-	       uint32_t pkt_id,
-	       uint16_t bpid) __rte_unused;
-
-static void __rte_noinline __rte_hot
-eth_mbuf_to_fd(struct rte_mbuf *mbuf,
-	       struct qbman_fd *fd,
-	       struct sw_buf_free *buf_to_free,
-	       uint32_t *free_count,
-	       uint32_t pkt_id,
-	       uint16_t bpid)
-{
-	DPAA2_MBUF_TO_CONTIG_FD(mbuf, fd, bpid);
-
-	DPAA2_PMD_DP_DEBUG("mbuf =%p, mbuf->buf_addr =%p, off = %d,"
-		"fd_off=%d fd =%" PRIx64 ", meta = %d  bpid =%d, len=%d",
-		mbuf, mbuf->buf_addr, mbuf->data_off,
-		DPAA2_GET_FD_OFFSET(fd), DPAA2_GET_FD_ADDR(fd),
-		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size,
-		DPAA2_GET_FD_BPID(fd), DPAA2_GET_FD_LEN(fd));
-	if (RTE_MBUF_DIRECT(mbuf)) {
-		if (rte_mbuf_refcnt_read(mbuf) > 1) {
-			DPAA2_SET_FD_IVP(fd);
-			rte_mbuf_refcnt_update(mbuf, -1);
-		}
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-		else
-			rte_mempool_check_cookies(rte_mempool_from_obj((void *)mbuf),
-				(void **)&mbuf, 1, 0);
-#endif
-	} else if (RTE_MBUF_HAS_EXTBUF(mbuf)) {
-		buf_to_free[*free_count].seg = mbuf;
-		buf_to_free[*free_count].pkt_id = pkt_id;
-		++*free_count;
-		DPAA2_SET_FD_IVP(fd);
-	} else {
-		struct rte_mbuf *mi;
-
-		mi = rte_mbuf_from_indirect(mbuf);
-		if (rte_mbuf_refcnt_read(mi) > 1)
-			DPAA2_SET_FD_IVP(fd);
-		else
-			rte_mbuf_refcnt_update(mi, 1);
-
-		buf_to_free[*free_count].seg = mbuf;
-		buf_to_free[*free_count].pkt_id = pkt_id;
-		++*free_count;
-	}
-}
-
-static inline int __rte_hot
-eth_copy_mbuf_to_fd(struct rte_eth_dev_data *eth_data,
-	struct rte_mbuf *mbuf, struct qbman_fd *fd)
-{
-	struct dpaa2_queue *rxq = eth_data->nb_rx_queues ? eth_data->rx_queues[0] : NULL;
-	struct rte_mempool *mp;
-	uint16_t data_room_size;
-	struct rte_mbuf *m;
-
-	if (!rxq || !rxq->mb_pool) {
-		DPAA2_PMD_ERR("Port %u has no Rx mempool for Tx copies", eth_data->port_id);
-		return -EINVAL;
-	}
-	mp = rxq->mb_pool;
-	data_room_size = rte_pktmbuf_data_room_size(mp);
-	if (mbuf->data_off > data_room_size ||
-		mbuf->pkt_len > (uint32_t)(data_room_size - mbuf->data_off)) {
-		DPAA2_PMD_ERR("Packet length %u at offset %u exceeds Tx copy pool %s buffer size %u",
-			mbuf->pkt_len, mbuf->data_off, mp->name, data_room_size);
-		return -ENOSPC;
-	}
-	m = rte_pktmbuf_alloc(mp);
-	if (!m) {
-		DPAA2_PMD_ERR("Unable to allocate Tx copy buffer from pool %s", mp->name);
-		return -ENOMEM;
-	}
-	memcpy((char *)m->buf_addr + mbuf->data_off,
-	       (void *)((char *)mbuf->buf_addr + mbuf->data_off),
-		mbuf->pkt_len);
-
-	/* Copy required fields */
-	m->data_off = mbuf->data_off;
-	m->data_len = mbuf->data_len;
-	m->pkt_len = mbuf->pkt_len;
-	m->ol_flags = mbuf->ol_flags & ~(RTE_MBUF_F_INDIRECT | RTE_MBUF_F_EXTERNAL);
-	m->packet_type = mbuf->packet_type;
-	m->tx_offload = mbuf->tx_offload;
-
-	DPAA2_MBUF_TO_CONTIG_FD(m, fd, mempool_to_bpid(mp));
-
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-	rte_mempool_check_cookies(rte_mempool_from_obj((void *)m),
-		(void **)&m, 1, 0);
-#endif
-	DPAA2_PMD_DP_DEBUG(
-		"mbuf: %p, BMAN buf addr: %p, fdaddr: %" PRIx64 ", bpid: %d,"
-		" meta: %d, off: %d, len: %d",
-		(void *)mbuf,
-		mbuf->buf_addr,
-		DPAA2_GET_FD_ADDR(fd),
-		DPAA2_GET_FD_BPID(fd),
-		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size,
-		DPAA2_GET_FD_OFFSET(fd),
-		DPAA2_GET_FD_LEN(fd));
-
-return 0;
-}
-
-static void
-dpaa2_dev_free_unsent_copy(const struct qbman_fd *fd)
-{
-	void *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-	struct rte_mbuf *m = DPAA2_INLINE_MBUF_FROM_BUF(addr,
-		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
-
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-	rte_mempool_check_cookies(m->pool, (void **)&m, 1, 1);
-#endif
-	rte_pktmbuf_free_seg(m);
-}
-
 static __rte_always_inline uint16_t
 dpaa2_dev_rx_common(struct dpaa2_queue *dpaa2_q, struct qbman_fd *fds,
 	struct queue_storage_info_t *q_storage, struct rte_mbuf **bufs,
@@ -1632,235 +1395,819 @@ dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	return num_rx;
 }
 
-static __rte_always_inline void
-dpaa2_dev_tx_conf_cb(struct dpaa2_queue *dpaa2_q __rte_unused,
-	const struct qbman_fd *fd, struct qbman_fd *out_fd __rte_unused,
-	struct rte_mbuf **out_mbuf __rte_unused)
-{
-	struct qbman_swp *swp = DPAA2_PER_LCORE_PORTAL;
-	struct qbman_release_desc releasedesc;
-	uint32_t bpid = DPAA2_GET_FD_BPID(fd);
-	uint64_t buf = DPAA2_GET_FD_ADDR(fd);
-	int ret;
-#if defined(RTE_LIBRTE_IEEE1588)
-	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
-	void *v_addr = DPAA2_IOVA_TO_VADDR(buf);
-	struct rte_mbuf *mbuf = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
-		rte_dpaa2_bpid_info[bpid].meta_data_size);
-	struct dpaa2_annot_hdr *annotation;
+static int
+dpaa2_dev_tx_conf_free_sgt(const struct qbman_fd *fd,
+	struct rte_mbuf *mbuf, const struct dpaa2_dev_priv *priv)
+{
+	struct rte_mbuf *sg_mbuf;
+	void *addr;
+	size_t metadata_size;
 
-	/* Read the annotation before returning the buffer to hardware. */
-	if (mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-		annotation = (void *)((char *)v_addr + DPAA2_FD_PTA_SIZE);
-		priv->tx_timestamp = annotation->word2;
+	if (DPAA2_FD_GET_FORMAT(fd) != qbman_fd_sg ||
+		DPAA2_GET_FD_ADDR(fd) == DPAA2_MBUF_VADDR_TO_IOVA(mbuf))
+		return 0;
+	addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	if (!addr || !priv->tx_sg_pool) {
+		DPAA2_PMD_ERR("Missing Tx S/G table or its pool");
+		return -EINVAL;
 	}
-#endif
-
-	qbman_release_desc_clear(&releasedesc);
-	qbman_release_desc_set_bpid(&releasedesc, bpid);
-	do {
-		ret = qbman_swp_release(swp, &releasedesc, &buf, 1);
-	} while (ret == -EBUSY);
+	metadata_size = sizeof(struct rte_mbuf) + rte_pktmbuf_priv_size(priv->tx_sg_pool);
+	sg_mbuf = DPAA2_INLINE_MBUF_FROM_BUF(addr, metadata_size);
+	rte_pktmbuf_free_seg(sg_mbuf);
+	return 0;
 }
 
-uint16_t
-dpaa2_dev_tx_conf(void *queue)
+static int
+dpaa2_dev_free_tx_fd(const struct qbman_fd *fd, const struct dpaa2_dev_priv *priv)
 {
-	struct dpaa2_queue *dpaa2_q = queue;
-	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
-	dpaa2_dev_dq_prefetch dq_prefetch;
-	uint32_t num_tx_conf = 0;
-	uint16_t num_pulled;
-	uint8_t pull_size;
+	struct rte_mbuf *mbufs[DPAA2_MAX_SGS + 1], *m;
+	const struct qbman_sge *sgt;
+	void *fd_addr, *addr;
+	uint64_t flc = DPAA2_GET_FD_FLC(fd);
+	uint32_t format = DPAA2_FD_GET_FORMAT(fd);
+	uint16_t bpid, count = 0, i, j;
+	bool final = false;
 	int ret;
 
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
+	if (format != qbman_fd_single && format != qbman_fd_sg) {
+		DPAA2_PMD_ERR("Unsupported Tx FD format: %u", format);
+		return -ENOTSUP;
+	}
+	if (DPAA2_GET_FD_IVP(fd) && flc) {
+		m = (void *)(uintptr_t)flc;
+		ret = dpaa2_dev_tx_conf_free_sgt(fd, m, priv);
+		if (ret)
+			return ret;
+		rte_pktmbuf_free(m);
+		return 0;
+	}
+	fd_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	if (!fd_addr) {
+		DPAA2_PMD_ERR("Invalid Tx FD buffer address");
+		return -EINVAL;
+	}
+	if (format == qbman_fd_sg) {
+		sgt = (const void *)((const char *)fd_addr + DPAA2_GET_FD_OFFSET(fd));
+		for (i = 0; i < DPAA2_MAX_SGS && !final; i++) {
+			final = DPAA2_SG_IS_FINAL(&sgt[i]);
+			if (DPAA2_GET_SG_IVP(&sgt[i]))
+				continue;
+			bpid = DPAA2_GET_FLE_BPID(&sgt[i]);
+			if (bpid >= MAX_BPID) {
+				DPAA2_PMD_ERR("Invalid Tx SGE BPID: %u", bpid);
+				return -EINVAL;
+			}
+			addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FLE_ADDR(&sgt[i]));
+			if (!addr) {
+				DPAA2_PMD_ERR("Invalid Tx SGE buffer address");
+				return -EINVAL;
+			}
+			if (addr == fd_addr)
+				continue;
+			m = DPAA2_INLINE_MBUF_FROM_BUF(addr,
+				rte_dpaa2_bpid_info[bpid].meta_data_size);
+			for (j = 0; j < count; j++) {
+				if (mbufs[j] == m) {
+					DPAA2_PMD_ERR("Duplicate buffer in Tx SGT");
+					return -EINVAL;
+				}
+			}
+			mbufs[count++] = m;
+		}
+		if (!final) {
+			DPAA2_PMD_ERR("Tx SGT has no final entry");
+			return -EINVAL;
 		}
 	}
-	pull_size = DPAA2_PER_LCORE_DPIO->max_pull_size;
-	dq_prefetch = priv->svr_family == SVR_LX2160A ?
-		dpaa2_dev_prefetch_next_psr_dummy : dpaa2_dev_prefetch_next_psr;
-	do {
-		num_pulled = dpaa2_dev_rx_common(dpaa2_q, NULL, dpaa2_q->q_storage[0],
-			NULL, pull_size, dpaa2_dev_tx_conf_cb, dq_prefetch);
-		num_tx_conf += num_pulled;
-	} while (num_pulled == pull_size);
-
-	dpaa2_q->rx_pkts += num_tx_conf;
-
-	return num_tx_conf;
+	if (!DPAA2_GET_FD_IVP(fd)) {
+		bpid = DPAA2_GET_FD_BPID(fd);
+		if (bpid >= MAX_BPID) {
+			DPAA2_PMD_ERR("Invalid Tx FD BPID: %u", bpid);
+			return -EINVAL;
+		}
+		mbufs[count++] = DPAA2_INLINE_MBUF_FROM_BUF(fd_addr,
+			rte_dpaa2_bpid_info[bpid].meta_data_size);
+	}
+	for (i = 0; i < count; i++) {
+		mbufs[i]->ol_flags = 0;
+		rte_mbuf_refcnt_set(mbufs[i], 1);
+		mbufs[i]->next = NULL;
+		mbufs[i]->nb_segs = 1;
+		mbufs[i]->data_len = 0;
+		mbufs[i]->pkt_len = 0;
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+		rte_mempool_check_cookies(mbufs[i]->pool, (void **)&mbufs[i], 1, 1);
+#endif
+	}
+	if (count)
+		rte_pktmbuf_free_bulk(mbufs, count);
+	return 0;
 }
 
-/* Configure the egress frame annotation for timestamp update */
-static void enable_tx_tstamp(struct qbman_fd *fd)
+static __rte_always_inline bool
+dpaa2_dev_tx_conf_counted(const struct dpaa2_dev_priv *priv, const struct qbman_fd *fd)
 {
-	struct dpaa2_faead *fd_faead;
-
-	/* Set frame annotation status field as valid */
-	(fd)->simple.frc |= DPAA2_FD_FRC_FASV;
-
-	/* Set frame annotation egress action descriptor as valid */
-	(fd)->simple.frc |= DPAA2_FD_FRC_FAEADV;
+	return priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF ||
+		(priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF &&
+		 DPAA2_GET_FD_IVP(fd) && DPAA2_GET_FD_FLC(fd));
+}
 
-	/* Set Annotation Length as 128B */
-	(fd)->simple.ctrl |= DPAA2_FD_CTRL_ASAL;
+static int
+dpaa2_dev_tx_conf_mbuf(const struct qbman_fd *fd, struct dpaa2_dev_priv *priv,
+	struct rte_mbuf **mbuf_out)
+{
+	struct rte_mbuf *mbuf = NULL;
+	int ret;
 
-	/* enable update of confirmation frame annotation */
-	fd_faead = (struct dpaa2_faead *)((size_t)
-			DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd)) +
-			DPAA2_FD_PTA_SIZE + DPAA2_FD_HW_ANNOT_FAEAD_OFFSET);
-	fd_faead->ctrl = DPAA2_ANNOT_FAEAD_A2V | DPAA2_ANNOT_FAEAD_UPDV |
-				DPAA2_ANNOT_FAEAD_UPD;
+	*mbuf_out = NULL;
+	if (DPAA2_GET_FD_IVP(fd)) {
+		mbuf = (void *)(uintptr_t)DPAA2_GET_FD_FLC(fd);
+		if (!mbuf) {
+			DPAA2_PMD_ERR("Missing mbuf in software-owned Tx confirmation");
+			return -EINVAL;
+		}
+	}
+#if defined(RTE_LIBRTE_IEEE1588)
+	if ((fd->simple.frc & DPAA2_FD_FRC_FASV) ||
+		(mbuf && (mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST))) {
+		uint8_t *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+		struct dpaa2_annot_hdr *annotation;
+
+		if (!addr) {
+			DPAA2_PMD_ERR("Invalid Tx timestamp annotation address");
+			return -EINVAL;
+		}
+		annotation = (void *)(addr + DPAA2_FD_PTA_SIZE);
+		priv->tx_timestamp = annotation->word2;
+	}
+#endif
+	if (!mbuf)
+		return dpaa2_dev_free_tx_fd(fd, priv);
+	ret = dpaa2_dev_tx_conf_free_sgt(fd, mbuf, priv);
+	if (ret)
+		return ret;
+	*mbuf_out = mbuf;
+	return 0;
 }
 
-struct rte_mbuf *
-dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *dpaa2_q)
+uint16_t
+dpaa2_dev_tx_conf(void *queue, int drain)
 {
-	struct rte_mbuf *m;
-	void *v_addr;
+	struct dpaa2_queue *q = queue;
+	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
+	struct dpaa2_dpio_dev *dpio;
+	struct rte_mbuf *mbufs[DPAA2_MAX_PULL_SIZE], *mbuf;
+	struct qbman_fd fds[DPAA2_MAX_PULL_SIZE];
+	uint32_t total = 0;
+	uint16_t pull_size, num_rx, count, pending, i;
 
-	RTE_SET_USED(dpaa2_q);
+	if (unlikely(rte_lcore_id() >= RTE_MAX_LCORE)) {
+		DPAA2_PMD_ERR("Tx confirmation requires a registered lcore");
+		return 0;
+	}
+	dpio = dpaa2_dev_rxtx_dpio(NULL, true);
+	if (unlikely(!dpio)) {
+		DPAA2_PMD_ERR("Failed to allocate Tx confirmation portal");
+		return 0;
+	}
+	pull_size = dpio->max_pull_size;
+	do {
+		num_rx = dpaa2_dev_prefetch_rx_common(q, fds, NULL, pull_size,
+			dpaa2_dev_rx_fd_cb, dpaa2_dev_prefetch_next_psr_dummy);
+		count = 0;
+		pending = 0;
+		for (i = 0; i < num_rx; i++) {
+			if (dpaa2_dev_tx_conf_mbuf(&fds[i], priv, &mbuf))
+				continue;
+			pending += dpaa2_dev_tx_conf_counted(priv, &fds[i]);
+			if (mbuf)
+				mbufs[count++] = mbuf;
+		}
+		if (count)
+			rte_pktmbuf_free_bulk(mbufs, count);
+		if (pending) {
+			rte_atomic_fetch_sub_explicit(&priv->tx_conf_pending, pending,
+				rte_memory_order_relaxed);
+		}
+		q->rx_pkts += num_rx;
+		total += num_rx;
+	} while (drain && num_rx == pull_size);
+	return total;
+}
 
-	v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-	m = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
-		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
-	m->ol_flags = 0;
-	rte_mbuf_refcnt_set(m, 1);
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-	rte_mempool_check_cookies(rte_mempool_from_obj((void *)m),
-		(void **)&m, 1, 1);
-#endif
-	/* S/G tails may be shared or already released; recycle only the container. */
-	m->next = NULL;
-	m->nb_segs = 1;
-	m->data_len = 0;
-	m->pkt_len = 0;
-	return m;
+static bool
+dpaa2_tx_conf_drain_expired(uint64_t start)
+{
+	return rte_get_timer_cycles() - start >= rte_get_timer_hz();
 }
 
-static __rte_always_inline int
-dpaa2_dev_tx_build_slow_fd(struct rte_eth_dev_data *eth_data, struct rte_mbuf *m,
-	struct rte_mempool *mp, struct qbman_fd *fd,
-	struct sw_buf_free *buf_to_free, uint32_t *free_count,
-	uint32_t pkt_id, bool *copied)
+static int
+dpaa2_tx_conf_drain_storage(struct dpaa2_queue *q,
+	struct queue_storage_info_t *qs, uint64_t start)
 {
-	const struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	uint16_t bpid;
+	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
+	struct qbman_result *dq = qs->active_dqs;
+	struct rte_mbuf *mbuf;
+	uint32_t i, count;
 	int ret;
 
-	if (unlikely(!mp)) {
-		DPAA2_PMD_ERR("Tx packet has no mempool");
-		return -EINVAL;
-	}
-
-	if (unlikely(RTE_MBUF_HAS_EXTBUF(m))) {
-		if (m->nb_segs > 1)
-			return eth_mbuf_to_sg_fd(m, priv->tx_sg_pool, fd,
-				buf_to_free, free_count, pkt_id, 0);
-		eth_mbuf_to_fd(m, fd, buf_to_free, free_count, pkt_id, 0);
+	if (!dq)
 		return 0;
+	for (i = 0; i < qs->last_num_pkts; i++) {
+		while (!qbman_check_command_complete(&dq[i])) {
+			if (dpaa2_tx_conf_drain_expired(start))
+				return -ETIMEDOUT;
+			rte_pause();
+		}
+		if (qbman_result_DQ_is_pull_complete(&dq[i]))
+			break;
 	}
-
-	if (mp->ops_index != priv->mem_ops_index) {
-		DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-		if (unlikely(m->nb_segs > 1)) {
-			DPAA2_PMD_ERR("S/G not supp for non hw offload buffer");
-			return -ENOTSUP;
+	count = i < qs->last_num_pkts ? i + 1 : qs->last_num_pkts;
+	if (dq == get_swp_active_dqs(qs->active_dpio))
+		clear_swp_active_dqs(qs->active_dpio);
+	for (i = 0; i < count; i++) {
+		if (!(qbman_result_DQ_flags(&dq[i]) & QBMAN_DQ_STAT_VALIDFRAME)) {
+			(void)qbman_check_new_result(&dq[i]);
+			continue;
 		}
-		ret = eth_copy_mbuf_to_fd(eth_data, m, fd);
-		if (ret)
+		ret = dpaa2_dev_tx_conf_mbuf(qbman_result_DQ_fd(&dq[i]), priv, &mbuf);
+		if (ret) {
+			qs->active_dqs = &dq[i];
+			qs->last_num_pkts = count - i;
 			return ret;
-		*copied = true;
-		buf_to_free[*free_count].seg = m;
-		buf_to_free[(*free_count)++].pkt_id = pkt_id;
-	} else {
-		bpid = mempool_to_bpid(mp);
-		if (unlikely(m->nb_segs > 1))
-			return eth_mbuf_to_sg_fd(m, priv->tx_sg_pool, fd,
-				buf_to_free, free_count, pkt_id, bpid);
-		eth_mbuf_to_fd(m, fd, buf_to_free, free_count, pkt_id, bpid);
+		}
+		if (mbuf)
+			rte_pktmbuf_free(mbuf);
+		if (dpaa2_dev_tx_conf_counted(priv, qbman_result_DQ_fd(&dq[i]))) {
+			rte_atomic_fetch_sub_explicit(&priv->tx_conf_pending, 1,
+				rte_memory_order_relaxed);
+		}
+		q->rx_pkts++;
+		(void)qbman_check_new_result(&dq[i]);
 	}
+	qs->active_dqs = NULL;
+	qs->active_dpio = NULL;
 	return 0;
 }
 
-static __rte_always_inline int
-dpaa2_dev_tx_enqueue_ordered(struct dpaa2_dpio_dev *dpio,
-	struct qbman_eq_desc *eqdesc, struct qbman_fd *fd,
-	struct rte_mbuf **mbufs, struct dpaa2_seq_t *saved,
-	const uint32_t *dca_flags, uint32_t count)
+static int
+dpaa2_tx_conf_drain_prefetched(struct dpaa2_dev_priv *priv, uint64_t start)
 {
+	struct dpaa2_queue *txq, *q;
+	uint32_t i, lcore;
 	int ret;
 
-	dpaa2_eq_seq_prepare(mbufs, saved, count);
-	ret = qbman_swp_enqueue_multiple_desc(dpio->sw_portal, eqdesc, fd, count);
-	dpaa2_eq_seq_finish(dpio, mbufs, saved, dca_flags, count, ret);
-	return ret;
+	for (i = 0; i < priv->nb_tx_queues; i++) {
+		txq = priv->tx_vq[i];
+		if (!txq || !txq->tx_conf_queue)
+			continue;
+		q = txq->tx_conf_queue;
+		if (q->fqid == DPAA2_INVALID_FQ_ID)
+			continue;
+		for (lcore = 0; lcore < RTE_MAX_LCORE; lcore++) {
+			if (dpaa2_tx_conf_drain_expired(start))
+				return -ETIMEDOUT;
+			if (!q->q_storage[lcore])
+				continue;
+			ret = dpaa2_tx_conf_drain_storage(q, q->q_storage[lcore], start);
+			if (ret)
+				return ret;
+		}
+	}
+	return 0;
 }
 
-static __rte_always_inline void
-dpaa2_dev_tx_free_copies(struct qbman_fd *fd, const bool *copied,
-	uint32_t sent, uint32_t count)
+static int
+dpaa2_tx_conf_drain_eqresp(struct dpaa2_dev_priv *priv, uint64_t start, bool *pending)
 {
+	struct dpaa2_queue *q;
 	uint32_t i;
 
-	for (i = sent; i < count; i++) {
-		if (copied[i])
-			dpaa2_dev_free_unsent_copy(&fd[i]);
+	*pending = false;
+	for (i = 0; i < priv->nb_tx_queues; i++) {
+		q = priv->tx_vq[i];
+		if (!q || !q->eq_resp.pool_len)
+			continue;
+		if (dpaa2_tx_conf_drain_expired(start))
+			return -ETIMEDOUT;
+		dpaa2_enq_rsp_process(q, q->eq_resp.pool_len, dpaa2_dev_eqresp_log_error);
+		if (rte_ring_count(q->eq_resp.free_ring) != q->eq_resp.pool_len - 1U)
+			*pending = true;
 	}
+	return 0;
 }
 
-static __rte_always_inline void
-dpaa2_dev_tx_free_sent_bufs(struct sw_buf_free *buf_to_free,
-	uint32_t free_count, uint32_t sent)
+static int
+dpaa2_tx_conf_drain_pull(struct dpaa2_queue *q, struct dpaa2_dpio_dev *dpio,
+	uint64_t start)
 {
-	uint32_t i;
+	struct queue_storage_info_t *qs = q->q_storage[0];
+	struct qbman_pull_desc pull;
+	struct qbman_result *rst;
+	int ret;
 
-	for (i = 0; i < free_count; i++) {
-		if (buf_to_free[i].pkt_id < sent)
-			rte_pktmbuf_free_seg(buf_to_free[i].seg);
+	if (!qs)
+		return -EINVAL;
+	rst = get_swp_active_dqs(dpio);
+	while (rst && !qbman_check_command_complete(rst)) {
+		if (dpaa2_tx_conf_drain_expired(start))
+			return -ETIMEDOUT;
+		rte_pause();
+	}
+	clear_swp_active_dqs(dpio);
+	qs->toggle = 0;
+	rst = qs->dq_storage[0];
+	qs->last_num_pkts = dpio->max_pull_size;
+	dpaa2_dev_qbman_pull(&pull, q->fqid, qs->last_num_pkts, rst,
+		qs->iova_dq_storage[0], false, qbman_pull_type_active);
+	while ((ret = qbman_swp_pull(dpio->sw_portal, &pull))) {
+		if (ret != -EBUSY)
+			return ret;
+		if (dpaa2_tx_conf_drain_expired(start))
+			return -ETIMEDOUT;
+		rte_pause();
 	}
+	qs->active_dqs = rst;
+	qs->active_dpio = dpio;
+	set_swp_active_dqs(dpio, rst);
+	return dpaa2_tx_conf_drain_storage(q, qs, start);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_tx_multi_txq_ordered)
-uint16_t
-dpaa2_dev_tx_multi_txq_ordered(void **queue,
-	struct rte_mbuf **bufs, uint16_t nb_pkts, bool same_q)
+int
+dpaa2_dev_tx_conf_drain(struct rte_eth_dev *dev)
 {
-	/* Function to transmit the frames to multiple queues respectively.*/
-	uint32_t loop, retry_count;
-	int32_t ret;
-	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	uint32_t frames_to_send, finish;
-	struct rte_mempool *mp;
-	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
-	struct dpaa2_queue *dpaa2_q[MAX_TX_RING_SLOTS];
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *txq;
 	struct dpaa2_dpio_dev *dpio;
-	struct rte_mbuf *mi;
-	struct rte_eth_dev_data *eth_data;
-	struct dpaa2_dev_priv *priv;
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
-	uint32_t free_count = 0;
-	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
-	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
-	uint32_t dca_flags[MAX_TX_RING_SLOTS];
-	uint16_t response_slot[MAX_TX_RING_SLOTS];
-	bool copied[MAX_TX_RING_SLOTS];
-#ifdef RTE_LIBRTE_IEEE1588
-	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
-	struct dpaa2_dev_priv *ts_priv;
+	uint64_t start;
 	uint32_t i;
-#endif
+	bool responses_pending;
+	int ret;
 
-	if (!nb_pkts)
-		return 0;
-	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
-	if (unlikely(!dpio)) {
-		DPAA2_PMD_ERR("Failed to allocate IO portal");
+	if (!priv->q_base || priv->tx_conf_type == DPAA2_TX_NO_CONF)
+		return 0;
+	start = rte_get_timer_cycles();
+	ret = dpaa2_tx_conf_drain_prefetched(priv, start);
+	if (ret)
+		goto error;
+	while (true) {
+		ret = dpaa2_tx_conf_drain_eqresp(priv, start, &responses_pending);
+		if (ret)
+			goto error;
+		if (!responses_pending &&
+			!rte_atomic_load_explicit(&priv->tx_conf_pending, rte_memory_order_relaxed))
+			return 0;
+		if (dpaa2_tx_conf_drain_expired(start)) {
+			ret = -ETIMEDOUT;
+			goto error;
+		}
+		if (rte_atomic_load_explicit(&priv->tx_conf_pending, rte_memory_order_relaxed)) {
+			dpio = dpaa2_dev_rxtx_dpio(NULL, true);
+			if (unlikely(!dpio)) {
+				ret = -ENODEV;
+				goto error;
+			}
+			for (i = 0; i < priv->nb_tx_queues; i++) {
+				if (!rte_atomic_load_explicit(&priv->tx_conf_pending,
+					rte_memory_order_relaxed))
+					break;
+				txq = priv->tx_vq[i];
+				if (!txq || !txq->tx_conf_queue ||
+					txq->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)
+					continue;
+				ret = dpaa2_tx_conf_drain_pull(txq->tx_conf_queue, dpio, start);
+				if (ret)
+					goto error;
+			}
+		}
+		rte_pause();
+	}
+error:
+	DPAA2_PMD_ERR("Port %u: Tx confirmation drain failed: %d", priv->port_id, ret);
+	return ret;
+}
+
+static __rte_always_inline void
+dpaa2_dev_tx_conf_account(struct dpaa2_dev_priv *priv, const struct qbman_fd *fds,
+	uint32_t count)
+{
+	uint32_t i, pending = 0;
+
+	if (priv->tx_conf_type == DPAA2_TX_NO_CONF)
+		return;
+	for (i = 0; i < count; i++)
+		pending += dpaa2_dev_tx_conf_counted(priv, &fds[i]);
+	if (pending) {
+		rte_atomic_fetch_add_explicit(&priv->tx_conf_pending, pending,
+			rte_memory_order_relaxed);
+	}
+}
+
+static __rte_always_inline bool
+dpaa2_tx_timestamp_conf_supported(const struct dpaa2_dev_priv *priv)
+{
+	return priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
+}
+
+static __rte_always_inline bool
+dpaa2_tx_dynamic_need_conf(const struct dpaa2_dev_priv *priv, const struct rte_mbuf *m)
+{
+	const struct rte_mbuf *seg;
+	uint16_t i;
+
+	if (priv->tx_conf_type != DPAA2_TX_DYNAMIC_CONF)
+		return false;
+	for (seg = m, i = 0; seg && i < DPAA2_MAX_SGS; seg = seg->next, i++) {
+		if (!RTE_MBUF_DIRECT(seg) || seg->pool->ops_index != priv->mem_ops_index ||
+			rte_mbuf_refcnt_read(seg) > 1)
+			return true;
+	}
+	return false;
+}
+
+static __rte_always_inline int
+dpaa2_tx_config_dynamic_conf(struct qbman_fd *fd, struct dpaa2_queue *txq)
+{
+	uint8_t *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	struct dpaa2_faead *faead;
+
+	if (!addr || DPAA2_GET_FD_OFFSET(fd) < DPAA2_DYN_TX_FD_MIN_HEADROOM ||
+		!txq->tx_conf_queue) {
+		DPAA2_PMD_ERR("Invalid dynamic Tx confirmation annotation or queue");
+		return -EINVAL;
+	}
+	faead = (void *)(addr + DPAA2_TX_FD_FAEAD_OFFSET);
+	DPAA2_SET_FD_FRC(fd, DPAA2_GET_FD_FRC(fd) | DPAA2_FD_FRC_FAEADV);
+	faead->fqid = txq->tx_conf_queue->fqid;
+	faead->ctrl = DPAA2_TX_CONFIRM_ENABLE;
+	return 0;
+}
+
+struct dpaa2_tx_release {
+	struct rte_mbuf *original;
+	struct rte_mbuf *copy;
+};
+
+struct dpaa2_tx_pending {
+	struct dpaa2_tx_release release[DPAA2_MAX_SGS];
+	uint16_t count;
+};
+
+struct dpaa2_tx_packet {
+	struct rte_mbuf *sgt;
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	struct rte_mbuf *cookie_mbuf;
+	const struct qbman_sge *cookie_sgt;
+	uint16_t cookie_sge_count;
+#endif
+	uint16_t first;
+	uint16_t last;
+	uint16_t index;
+};
+
+static __rte_always_inline struct rte_mempool *
+dpaa2_dev_tx_copy_pool(const struct rte_eth_dev_data *data)
+{
+	const struct dpaa2_queue *rxq = data->nb_rx_queues ? data->rx_queues[0] : NULL;
+
+	return rxq ? rxq->mb_pool : NULL;
+}
+
+static __rte_always_inline int
+dpaa2_dev_copy_seg_payload(struct rte_mbuf *dst, const struct rte_mbuf *src, uint32_t len)
+{
+	if (src->data_off > dst->buf_len ||
+		len > (uint32_t)(dst->buf_len - src->data_off))
+		return -ENOSPC;
+	dst->data_off = src->data_off;
+	rte_memcpy(rte_pktmbuf_mtod(dst, void *), rte_pktmbuf_mtod(src, const void *), len);
+	return 0;
+}
+
+static int
+dpaa2_dev_mbuf_copy_one_seg(const struct rte_mbuf *src, struct rte_mempool *mp,
+	struct rte_mbuf **copy)
+{
+	struct rte_mbuf *m;
+	int ret;
+
+	if (!mp) {
+		DPAA2_PMD_ERR("No Rx mempool available for Tx copies");
+		return -ENODEV;
+	}
+	m = rte_pktmbuf_alloc(mp);
+	if (!m) {
+		DPAA2_PMD_ERR("No Tx copy buffer available in pool %s", mp->name);
+		return -ENOMEM;
+	}
+	ret = dpaa2_dev_copy_seg_payload(m, src, src->data_len);
+	if (ret) {
+		DPAA2_PMD_ERR("Tx segment length %u at offset %u exceeds pool %s buffer size %u",
+			src->data_len, src->data_off, mp->name, m->buf_len);
+		rte_pktmbuf_free(m);
+		return ret;
+	}
+	m->data_len = src->data_len;
+	m->pkt_len = m->data_len;
+	m->ol_flags = src->ol_flags & ~(RTE_MBUF_F_INDIRECT | RTE_MBUF_F_EXTERNAL);
+	m->packet_type = src->packet_type;
+	m->tx_offload = src->tx_offload;
+	*copy = m;
+	return 0;
+}
+
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+static void
+dpaa2_dev_tx_sge_cookies(const struct qbman_sge *sgt, uint16_t count, int op)
+{
+	struct rte_mbuf *m;
+	void *addr;
+	uint16_t i, bpid;
+
+	for (i = 0; i < count; i++) {
+		if (DPAA2_GET_SG_IVP(&sgt[i]))
+			continue;
+		bpid = DPAA2_GET_FLE_BPID(&sgt[i]);
+		addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FLE_ADDR(&sgt[i]));
+		m = DPAA2_INLINE_MBUF_FROM_BUF(addr, rte_dpaa2_bpid_info[bpid].meta_data_size);
+		rte_mempool_check_cookies(m->pool, (void **)&m, 1, op);
+	}
+}
+#endif
+
+static void
+dpaa2_dev_tx_finish_packet(const struct dpaa2_tx_packet *packet,
+	const struct dpaa2_tx_pending *pending, bool accepted)
+{
+	const struct dpaa2_tx_release *release;
+	uint16_t i;
+
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	if (!accepted) {
+		dpaa2_dev_tx_sge_cookies(packet->cookie_sgt, packet->cookie_sge_count, 1);
+		if (packet->cookie_mbuf) {
+			rte_mempool_check_cookies(packet->cookie_mbuf->pool,
+				(void * const *)&packet->cookie_mbuf, 1, 1);
+		}
+	}
+#endif
+	for (i = packet->first; i < packet->last; i++) {
+		release = &pending->release[i];
+		if (accepted)
+			rte_pktmbuf_free_seg(release->original);
+		else
+			rte_pktmbuf_free_seg(release->copy);
+	}
+	if (!accepted && packet->sgt)
+		rte_pktmbuf_free_seg(packet->sgt);
+}
+
+static void
+dpaa2_dev_tx_finish_batch(const struct dpaa2_tx_packet *packets,
+	const struct dpaa2_tx_pending *pending, uint32_t count, uint32_t sent)
+{
+	uint32_t i;
+
+	for (i = 0; i < count; i++)
+		dpaa2_dev_tx_finish_packet(&packets[i], pending, packets[i].index < sent);
+}
+
+static int __rte_noinline __rte_hot
+dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
+	struct qbman_fd *fd, struct dpaa2_queue *txq,
+	struct dpaa2_tx_pending *pending, struct dpaa2_tx_packet *packet)
+{
+	struct dpaa2_dev_priv *priv = txq->eth_data->dev_private;
+	struct rte_mbuf *seg, *sg_mbuf, *data_seg;
+	struct qbman_sge *sgt, *sge;
+	bool dynamic = dpaa2_tx_dynamic_need_conf(priv, mbuf);
+	bool confirm = dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
+	uint16_t i, offset = 0, nb_segs = mbuf->nb_segs;
+	uint32_t sg_size = (uint32_t)nb_segs * sizeof(*sgt);
+	int ret;
+
+	if (!nb_segs || nb_segs > DPAA2_MAX_SGS) {
+		DPAA2_PMD_ERR("Invalid Tx segment count: %u", nb_segs);
+		return -EINVAL;
+	}
+	for (seg = mbuf, i = 0; i < nb_segs; seg = seg->next, i++) {
+		if (!seg || seg->data_off > DPAA2_SG_OFFSET_MASK) {
+			DPAA2_PMD_ERR("Invalid Tx segment or offset at index %u", i);
+			return -EINVAL;
+		}
+	}
+	if (seg) {
+		DPAA2_PMD_ERR("Tx segment chain exceeds nb_segs");
+		return -EINVAL;
+	}
+#ifdef RTE_LIBRTE_IEEE1588
+	offset = 0x64;
+#endif
+	if (confirm)
+		offset = RTE_MAX(offset, DPAA2_DYN_TX_FD_MIN_HEADROOM);
+	if ((confirm || mbuf->pool->ops_index == priv->mem_ops_index) &&
+		dpaa2_dev_tx_headroom_private(mbuf) &&
+		mbuf->data_off >= RTE_ALIGN(sg_size + offset, 8)) {
+		sg_mbuf = mbuf;
+	} else {
+		sg_mbuf = priv->tx_sg_pool ? rte_pktmbuf_alloc(priv->tx_sg_pool) : NULL;
+		if (!sg_mbuf) {
+			DPAA2_PMD_ERR("No Tx S/G table buffer available");
+			return -ENOMEM;
+		}
+		packet->sgt = sg_mbuf;
+		if (confirm)
+			sg_mbuf->data_off = RTE_ALIGN(offset, 8);
+		offset = sg_mbuf->data_off;
+	}
+	if ((uint32_t)offset + sg_size > sg_mbuf->buf_len) {
+		DPAA2_PMD_ERR("Insufficient space for Tx S/G table");
+		return -ENOSPC;
+	}
+	sgt = (void *)((char *)sg_mbuf->buf_addr + offset);
+	DPAA2_SET_FD_ADDR(fd, DPAA2_MBUF_VADDR_TO_IOVA(sg_mbuf));
+	DPAA2_SET_FD_LEN(fd, mbuf->pkt_len);
+	DPAA2_SET_ONLY_FD_BPID(fd, confirm ? MAX_BPID : mempool_to_bpid(sg_mbuf->pool));
+	if (confirm)
+		DPAA2_SET_FD_IVP(fd);
+	DPAA2_SET_FD_OFFSET(fd, offset);
+	DPAA2_FD_SET_FORMAT(fd, qbman_fd_sg);
+	DPAA2_RESET_FD_FRC(fd);
+	DPAA2_RESET_FD_CTRL(fd);
+	DPAA2_RESET_FD_FLC(fd);
+	if (confirm)
+		DPAA2_SET_FD_FLC(fd, mbuf);
+	for (seg = mbuf, i = 0; i < nb_segs; seg = seg->next, i++) {
+		data_seg = seg;
+		if (!confirm && (!RTE_MBUF_DIRECT(seg) ||
+			seg->pool->ops_index != priv->mem_ops_index ||
+			rte_mbuf_refcnt_read(seg) > 1)) {
+			ret = dpaa2_dev_mbuf_copy_one_seg(seg, hw_mp, &data_seg);
+			if (ret)
+				return ret;
+			pending->release[pending->count++] =
+				(struct dpaa2_tx_release){seg, data_seg};
+		}
+		sge = &sgt[i];
+		sge->fin_bpid_offset = 0;
+		DPAA2_SET_FLE_ADDR(sge, DPAA2_MBUF_VADDR_TO_IOVA(data_seg));
+		DPAA2_SET_FLE_OFFSET(sge, data_seg->data_off);
+		DPAA2_SET_FLE_LEN(sge, data_seg->data_len);
+		if (confirm || data_seg == sg_mbuf) {
+			DPAA2_SET_FLE_BPID(sge, MAX_BPID);
+			DPAA2_SET_FLE_IVP(sge);
+		} else {
+			DPAA2_SET_FLE_BPID(sge, mempool_to_bpid(data_seg->pool));
+		}
+		if (data_seg == sg_mbuf)
+			DPAA2_SG_SET_FORMAT(sge, qbman_fd_list);
+	}
+	DPAA2_SG_SET_FINAL(&sgt[nb_segs - 1], true);
+	if (dynamic)
+		return dpaa2_tx_config_dynamic_conf(fd, txq);
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	if (!confirm) {
+		packet->cookie_sgt = sgt;
+		packet->cookie_sge_count = nb_segs;
+		dpaa2_dev_tx_sge_cookies(sgt, nb_segs, 0);
+		packet->cookie_mbuf = sg_mbuf;
+		rte_mempool_check_cookies(sg_mbuf->pool, (void **)&sg_mbuf, 1, 0);
+	}
+#endif
+	return 0;
+}
+
+static __rte_always_inline int
+dpaa2_dev_tx_build_packet(struct dpaa2_queue *txq, struct rte_mbuf *mbuf,
+	struct qbman_fd *fd, struct dpaa2_tx_pending *pending, struct dpaa2_tx_packet *packet)
+{
+	struct dpaa2_dev_priv *priv = txq->eth_data->dev_private;
+	struct rte_mempool *hw_mp = dpaa2_dev_tx_copy_pool(txq->eth_data);
+	struct rte_mbuf *m = mbuf;
+	bool dynamic = dpaa2_tx_dynamic_need_conf(priv, mbuf);
+	bool confirm = dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
+	int ret;
+
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF &&
+		(!txq->tx_conf_queue || txq->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)) {
+		DPAA2_PMD_ERR("Missing configured Tx confirmation queue");
+		return -EINVAL;
+	}
+	if (mbuf->nb_segs != 1 || (confirm &&
+		(!dpaa2_dev_tx_headroom_private(mbuf) ||
+		 mbuf->data_off < DPAA2_DYN_TX_FD_MIN_HEADROOM))) {
+		ret = dpaa2_dev_tx_mbuf_to_sg_fd(hw_mp, mbuf, fd, txq, pending, packet);
+		packet->last = pending->count;
+		return ret;
+	}
+	if (mbuf->data_off > DPAA2_SG_OFFSET_MASK) {
+		DPAA2_PMD_ERR("Tx offset %u exceeds FD limit", mbuf->data_off);
+		return -EINVAL;
+	}
+	if (confirm) {
+		DPAA2_MBUF_TO_CONF_CONTIG_FD(mbuf, fd);
+		return dynamic ? dpaa2_tx_config_dynamic_conf(fd, txq) : 0;
+	}
+	if (!RTE_MBUF_DIRECT(mbuf) || mbuf->pool->ops_index != priv->mem_ops_index ||
+		rte_mbuf_refcnt_read(mbuf) > 1) {
+		ret = dpaa2_dev_mbuf_copy_one_seg(mbuf, hw_mp, &m);
+		if (ret)
+			return ret;
+		pending->release[pending->count++] = (struct dpaa2_tx_release){mbuf, m};
+		packet->last = pending->count;
+	}
+	DPAA2_MBUF_TO_CONTIG_FD(m, fd, mempool_to_bpid(m->pool));
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+	packet->cookie_mbuf = m;
+	rte_mempool_check_cookies(m->pool, (void **)&m, 1, 0);
+#endif
+	return 0;
+}
+
+/* Configure the egress frame annotation for timestamp update */
+static void enable_tx_tstamp(struct qbman_fd *fd)
+{
+	struct dpaa2_faead *fd_faead;
+	uint32_t ctrl = 0;
+
+	fd_faead = (struct dpaa2_faead *)((size_t)
+			DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd)) +
+			DPAA2_TX_FD_FAEAD_OFFSET);
+	/* Preserve control bits only when the existing FAEAD is valid. */
+	if (fd->simple.frc & DPAA2_FD_FRC_FAEADV)
+		ctrl = fd_faead->ctrl;
+
+	/* Set frame annotation status field as valid */
+	(fd)->simple.frc |= DPAA2_FD_FRC_FASV;
+
+	/* Set frame annotation egress action descriptor as valid */
+	(fd)->simple.frc |= DPAA2_FD_FRC_FAEADV;
+
+	/* Set Annotation Length as 128B */
+	(fd)->simple.ctrl |= DPAA2_FD_CTRL_ASAL;
+
+	/* enable update of confirmation frame annotation */
+	fd_faead->ctrl = ctrl | DPAA2_ANNOT_FAEAD_A2V | DPAA2_ANNOT_FAEAD_UPDV |
+				DPAA2_ANNOT_FAEAD_UPD;
+}
+
+struct rte_mbuf *
+dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *queue)
+{
+	struct dpaa2_queue *q = queue;
+	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
+	bool confirmed = dpaa2_dev_tx_conf_counted(priv, fd);
+
+	if (dpaa2_dev_free_tx_fd(fd, priv))
+		return NULL;
+	if (confirmed) {
+		rte_atomic_fetch_sub_explicit(&priv->tx_conf_pending, 1,
+			rte_memory_order_relaxed);
+	}
+	return NULL;
+}
+
+static __rte_always_inline int
+dpaa2_dev_tx_enqueue_ordered(struct dpaa2_dpio_dev *dpio,
+	struct qbman_eq_desc *eqdesc, struct qbman_fd *fd,
+	struct rte_mbuf **mbufs, struct dpaa2_seq_t *saved,
+	const uint32_t *dca_flags, uint32_t count)
+{
+	int ret;
+
+	dpaa2_eq_seq_prepare(mbufs, saved, count);
+	ret = qbman_swp_enqueue_multiple_desc(dpio->sw_portal, eqdesc, fd, count);
+	dpaa2_eq_seq_finish(dpio, mbufs, saved, dca_flags, count, ret);
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dev_tx_multi_txq_ordered)
+uint16_t
+dpaa2_dev_tx_multi_txq_ordered(void **queue,
+	struct rte_mbuf **bufs, uint16_t nb_pkts, bool same_q)
+{
+	uint32_t loop, retry_count, finish, frames_to_send;
+	int32_t ret;
+	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
+	struct dpaa2_tx_packet packets[MAX_TX_RING_SLOTS];
+	struct dpaa2_tx_pending pending = {.count = 0};
+	struct qbman_eq_desc eqdesc[MAX_TX_RING_SLOTS];
+	struct dpaa2_queue *dpaa2_q[MAX_TX_RING_SLOTS];
+	struct dpaa2_dpio_dev *dpio;
+	struct dpaa2_dev_priv *priv;
+	struct rte_mbuf *mbufs[MAX_TX_RING_SLOTS];
+	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
+	uint32_t dca_flags[MAX_TX_RING_SLOTS];
+	uint16_t response_slot[MAX_TX_RING_SLOTS];
+#ifdef RTE_LIBRTE_IEEE1588
+	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
+#endif
+
+	if (!nb_pkts)
+		return 0;
+	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
+	if (unlikely(!dpio)) {
+		DPAA2_PMD_ERR("Failed to allocate IO portal");
 		return 0;
 	}
 
@@ -1869,36 +2216,34 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		dpaa2_enq_rsp_process(queue[0], frames_to_send, dpaa2_dev_eqresp_log_error);
 
 	for (loop = 0; loop < frames_to_send; loop++) {
-		mbufs[loop] = *bufs;
-		copied[loop] = false;
-		dca_flags[loop] = dpaa2_eq_atomic_flags(*bufs,
-			dpaa2_seq(*bufs), dpio);
-		dpaa2_q[loop] = queue[loop];
-		eth_data = dpaa2_q[loop]->eth_data;
-		priv = eth_data->dev_private;
+		if (pending.count && bufs[loop]->nb_segs > DPAA2_MAX_SGS - pending.count) {
+			frames_to_send = loop;
+			break;
+		}
+		mbufs[loop] = bufs[loop];
+		dpaa2_q[loop] = queue[same_q ? 0 : loop];
 		if (!same_q)
 			dpaa2_enq_rsp_process(dpaa2_q[loop], 1, dpaa2_dev_eqresp_log_error);
+		if ((!same_q || !loop) && dpaa2_q[loop]->tx_conf_queue)
+			dpaa2_dev_tx_conf(dpaa2_q[loop]->tx_conf_queue, 0);
 		response_slot[loop] = DPAA2_EQRESP_NO_SLOT;
-
-		DPAA2_PMD_DP_DEBUG("===> eth_data =%p, fqid =%d",
-				   eth_data, dpaa2_q[loop]->fqid);
-
-		/* Check if the queue is congested */
 		retry_count = 0;
 		while (qbman_result_SCN_state(dpaa2_q[loop]->cscn)) {
-			retry_count++;
-			/* Retry for some time before giving up */
-			if (retry_count > CONG_RETRY_COUNT)
+			if (++retry_count > CONG_RETRY_COUNT)
 				goto send_frames;
 		}
-
-		/* Prepare enqueue descriptor */
-		if (dpaa2_set_enqueue_desc(dpaa2_q[loop], *dpaa2_seqn(*bufs), &eqdesc[loop],
+		dca_flags[loop] = dpaa2_eq_atomic_flags(bufs[loop], dpaa2_seq(bufs[loop]), dpio);
+		if (dpaa2_set_enqueue_desc(dpaa2_q[loop], *dpaa2_seqn(bufs[loop]), &eqdesc[loop],
 			dca_flags[loop], &response_slot[loop]))
 			goto send_frames;
 #ifdef RTE_LIBRTE_IEEE1588
+		priv = dpaa2_q[loop]->eth_data->dev_private;
 		timestamp_queue[loop] = NULL;
-		if ((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+		if (bufs[loop]->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+			if (!dpaa2_tx_timestamp_conf_supported(priv)) {
+				DPAA2_PMD_ERR("Tx timestamp requires absolute Tx confirm");
+				goto send_frames;
+			}
 			if (!dpaa2_q[loop]->tx_conf_queue) {
 				DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
 				goto send_frames;
@@ -1906,43 +2251,20 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			timestamp_queue[loop] = dpaa2_q[loop]->tx_conf_queue;
 		}
 #endif
-
-		if (likely(RTE_MBUF_DIRECT(*bufs))) {
-			mp = (*bufs)->pool;
-			/* Check the basic scenario and set
-			 * the FD appropriately here itself.
-			 */
-			if (likely(mp && mp->ops_index ==
-				priv->mem_ops_index &&
-				(*bufs)->nb_segs == 1 &&
-				rte_mbuf_refcnt_read((*bufs)) == 1)) {
-				DPAA2_MBUF_TO_CONTIG_FD((*bufs),
-					&fd_arr[loop],
-					mempool_to_bpid(mp));
-#ifdef RTE_LIBRTE_IEEE1588
-				enable_tx_tstamp(&fd_arr[loop]);
-				if (timestamp_queue[loop])
-					dpaa2_dev_tx_conf(timestamp_queue[loop]);
-#endif
-				bufs++;
-				continue;
-			}
-		} else if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
-			mp = (*bufs)->pool;
-		} else {
-			mi = rte_mbuf_from_indirect(*bufs);
-			mp = mi->pool;
-		}
-		if (dpaa2_dev_tx_build_slow_fd(eth_data, *bufs, mp, &fd_arr[loop],
-			buf_to_free, &free_count, loop, &copied[loop]))
+		packets[loop] = (struct dpaa2_tx_packet) {
+			.first = pending.count,
+			.last = pending.count,
+			.index = loop,
+		};
+		ret = dpaa2_dev_tx_build_packet(dpaa2_q[loop], bufs[loop],
+			&fd_arr[loop], &pending, &packets[loop]);
+		if (ret) {
+			dpaa2_dev_tx_finish_packet(&packets[loop], &pending, false);
 			goto send_frames;
+		}
 #ifdef RTE_LIBRTE_IEEE1588
 		enable_tx_tstamp(&fd_arr[loop]);
-		if (timestamp_queue[loop])
-			dpaa2_dev_tx_conf(timestamp_queue[loop]);
 #endif
-
-		bufs++;
 	}
 
 send_frames:
@@ -1958,15 +2280,16 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			&fd_arr[loop], &mbufs[loop], &saved[loop],
 			&dca_flags[loop], frames_to_send - loop);
 		if (likely(ret > 0)) {
+			for (finish = loop; finish < loop + (uint32_t)ret; finish++) {
+				priv = dpaa2_q[finish]->eth_data->dev_private;
+				dpaa2_dev_tx_conf_account(priv, &fd_arr[finish], 1);
 #ifdef RTE_LIBRTE_IEEE1588
-			for (i = loop; i < loop + (uint32_t)ret; i++) {
-				if (timestamp_queue[i]) {
-					ts_priv = timestamp_queue[i]->eth_data->dev_private;
-					ts_priv->next_tx_conf_queue = timestamp_queue[i];
-					ts_priv->tx_timestamp = 0;
+				if (timestamp_queue[finish]) {
+					priv->next_txq_to_cnf = timestamp_queue[finish];
+					priv->tx_timestamp = 0;
 				}
-			}
 #endif
+			}
 			loop += ret;
 			retry_count = 0;
 		} else {
@@ -1978,8 +2301,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		}
 	}
 
-	dpaa2_dev_tx_free_copies(fd_arr, copied, loop, frames_to_send);
-	dpaa2_dev_tx_free_sent_bufs(buf_to_free, free_count, loop);
+	dpaa2_dev_tx_finish_batch(packets, &pending, frames_to_send, loop);
 	for (finish = 0; finish < frames_to_send; finish++) {
 		dpaa2_eqresp_finish(dpaa2_q[finish], response_slot[finish],
 			finish < loop, dpaa2_dev_eqresp_log_error);
@@ -2009,11 +2331,8 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
 			retry_count++;
 			/* Retry for some time before giving up */
-			if (retry_count > CONG_RETRY_COUNT) {
-				if (dpaa2_q->tm_sw_td)
-					goto sw_td;
+			if (retry_count > CONG_RETRY_COUNT)
 				goto skip_tx;
-			}
 		}
 
 		frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
@@ -2029,14 +2348,32 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 skip_tx:
 	dpaa2_q->tx_pkts += num_tx;
 	return num_tx;
-sw_td:
-	/* free the pending buffers */
-	rte_pktmbuf_free_bulk(bufs, nb_pkts);
+}
 
-	num_tx += nb_pkts;
-	dpaa2_q->tx_pkts += num_tx;
+static __rte_always_inline uint32_t
+dpaa2_dev_tx_enqueue_range(struct qbman_swp *swp,
+	const struct qbman_eq_desc *eqdesc, struct qbman_fd *fd_arr,
+	uint32_t count)
+{
+	uint32_t sent = 0, retry_count = 0;
+	int32_t ret;
 
-	return num_tx;
+	while (sent < count) {
+		ret = qbman_swp_enqueue_multiple(swp, eqdesc, &fd_arr[sent],
+			NULL, count - sent);
+		if (unlikely(ret <= 0)) {
+			retry_count++;
+			if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
+				DPAA2_PMD_ERR("Enqueue made no progress");
+				break;
+			}
+		} else {
+			sent += ret;
+			retry_count = 0;
+		}
+	}
+
+	return sent;
 }
 
 /*
@@ -2045,244 +2382,159 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 uint16_t
 dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
-	/* Function to transmit the frames to given device and VQ*/
-	uint32_t loop, retry_count;
+	uint32_t loop, retry_count, sent;
 	int32_t ret;
 	struct qbman_fd fd_arr[MAX_TX_RING_SLOTS];
-	struct rte_mbuf *mi;
-	uint32_t frames_to_send;
-	struct rte_mempool *mp;
+	struct dpaa2_tx_packet packets[MAX_TX_RING_SLOTS];
+	struct dpaa2_tx_pending pending;
 	struct qbman_eq_desc eqdesc;
-	struct dpaa2_queue *dpaa2_q = (struct dpaa2_queue *)queue;
+	struct dpaa2_queue *dpaa2_q = queue;
+	struct dpaa2_dpio_dev *dpio;
 	struct qbman_swp *swp;
-	uint16_t num_tx = 0;
-	uint16_t bpid;
+	struct rte_mbuf *mbuf;
+	uint16_t num_tx = 0, packet_count, frames_to_send;
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	uint32_t flags[MAX_TX_RING_SLOTS] = {0};
-	struct sw_buf_free buf_to_free[DPAA2_MAX_SGS * MAX_TX_RING_SLOTS];
-	uint32_t free_count = 0;
-	uint32_t batch_free_start;
-	uint32_t prefix_sent = 0;
-	bool ordered = false;
+	bool ordered, quit_sending, native_pool;
+#ifdef RTE_LIBRTE_IEEE1588
+	bool timestamp_requested[MAX_TX_RING_SLOTS];
+	uint32_t i;
+#endif
 
 	if (!nb_pkts)
 		return 0;
-
-	if (unlikely(!DPAA2_PER_LCORE_DPIO)) {
-		ret = dpaa2_affine_qbman_swp();
-		if (ret) {
-			DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d",
-				rte_gettid());
-			return 0;
-		}
+	dpio = dpaa2_dev_rxtx_dpio(NULL, false);
+	if (unlikely(!dpio)) {
+		DPAA2_PMD_ERR("Failed to allocate IO portal, tid: %d", rte_gettid());
+		return 0;
 	}
-	swp = DPAA2_PER_LCORE_PORTAL;
-
-	/*Prepare enqueue descriptor*/
+	swp = dpio->sw_portal;
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF &&
+		(!dpaa2_q->tx_conf_queue ||
+		dpaa2_q->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)) {
+		DPAA2_PMD_ERR("Missing configured Tx confirmation queue");
+		return 0;
+	}
+	if (dpaa2_q->tx_conf_queue)
+		dpaa2_dev_tx_conf(dpaa2_q->tx_conf_queue, 0);
 	qbman_eq_desc_clear(&eqdesc);
 	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
 	qbman_eq_desc_set_fq(&eqdesc, dpaa2_q->fqid);
 
-	/*Clear the unused FD fields before sending*/
 	while (nb_pkts) {
-		frames_to_send = RTE_MIN(nb_pkts, DPAA2_PER_LCORE_DPIO->max_eqcr_size);
-		batch_free_start = free_count;
-
-		/*Check if the queue is congested*/
 		retry_count = 0;
 		while (qbman_result_SCN_state(dpaa2_q->cscn)) {
-			retry_count++;
-			/* Retry for some time before giving up */
-			if (retry_count > CONG_RETRY_COUNT) {
-				if (dpaa2_q->tm_sw_td)
-					goto sw_td;
+			if (++retry_count > CONG_RETRY_COUNT)
 				goto skip_tx;
-			}
 		}
-
+		frames_to_send = RTE_MIN(nb_pkts, dpio->max_eqcr_size);
+		pending.count = 0;
+		packet_count = 0;
+		ordered = false;
+		quit_sending = false;
 		for (loop = 0; loop < frames_to_send; loop++) {
-			if (unlikely(*dpaa2_seqn(*bufs) &
-				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA)))
-				goto send_ordered;
-#ifdef RTE_LIBRTE_IEEE1588
-			if (!num_tx && !loop &&
-				((*bufs)->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST)) {
-				priv->next_tx_conf_queue = dpaa2_q->tx_conf_queue;
-				dpaa2_dev_tx_conf(dpaa2_q->tx_conf_queue);
-				priv->tx_timestamp = 0;
+			mbuf = bufs[loop];
+			if (unlikely(!mbuf->pool)) {
+				DPAA2_PMD_ERR("Tx packet has no mempool");
+				quit_sending = true;
+				break;
 			}
-#endif
-			if (likely(RTE_MBUF_DIRECT(*bufs))) {
-				mp = (*bufs)->pool;
-				/* Check the basic scenario and set
-				 * the FD appropriately here itself.
-				 */
-				if (likely(mp && mp->ops_index ==
-				    priv->mem_ops_index &&
-				    (*bufs)->nb_segs == 1 &&
-				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
-					DPAA2_MBUF_TO_CONTIG_FD((*bufs),
-						&fd_arr[loop],
-						mempool_to_bpid(mp));
-#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
-					rte_mempool_check_cookies
-						(rte_mempool_from_obj((void *)*bufs),
-						(void **)bufs, 1, 0);
-#endif
-					bufs++;
-#ifdef RTE_LIBRTE_IEEE1588
-					enable_tx_tstamp(&fd_arr[loop]);
-#endif
-					continue;
-				}
-			} else {
-				mi = rte_mbuf_from_indirect(*bufs);
-				mp = mi->pool;
+			if (unlikely(*dpaa2_seqn(mbuf) &
+				(DPAA2_ENQUEUE_FLAG_ORP | QBMAN_ENQUEUE_FLAG_DCA))) {
+				ordered = true;
+				break;
 			}
-			if (unlikely(RTE_MBUF_HAS_EXTBUF(*bufs))) {
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					mp = (*bufs)->pool;
-					if (eth_mbuf_to_sg_fd(*bufs, priv->tx_sg_pool,
-						&fd_arr[loop], buf_to_free, &free_count,
-						loop, mempool_to_bpid(mp)))
-						goto send_n_return;
-				} else {
-					eth_mbuf_to_fd(*bufs, &fd_arr[loop],
-						buf_to_free, &free_count, loop, 0);
-				}
-				bufs++;
+			if (pending.count && mbuf->nb_segs > DPAA2_MAX_SGS - pending.count)
+				break;
 #ifdef RTE_LIBRTE_IEEE1588
-				enable_tx_tstamp(&fd_arr[loop]);
+			timestamp_requested[loop] =
+				!!(mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST);
+			if (timestamp_requested[loop] && !dpaa2_tx_timestamp_conf_supported(priv)) {
+				DPAA2_PMD_ERR("Tx timestamp requires absolute Tx confirm");
+				quit_sending = true;
+				break;
+			}
 #endif
-				continue;
+			ret = -EAGAIN;
+			if (likely(RTE_MBUF_DIRECT(mbuf) && mbuf->nb_segs == 1 &&
+				rte_mbuf_refcnt_read(mbuf) == 1 &&
+				mbuf->data_off <= DPAA2_SG_OFFSET_MASK)) {
+				native_pool = mbuf->pool->ops_index == priv->mem_ops_index;
+				if (likely(priv->tx_conf_type == DPAA2_TX_NO_CONF) ||
+					(priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF &&
+					 native_pool)) {
+					if (native_pool) {
+						DPAA2_MBUF_TO_CONTIG_FD(mbuf, &fd_arr[loop],
+							mempool_to_bpid(mbuf->pool));
+						ret = 0;
+					}
+				} else if (mbuf->data_off >= DPAA2_DYN_TX_FD_MIN_HEADROOM) {
+					DPAA2_MBUF_TO_CONF_CONTIG_FD(mbuf, &fd_arr[loop]);
+					ret = 0;
+					if (priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF) {
+						ret = dpaa2_tx_config_dynamic_conf(&fd_arr[loop],
+							dpaa2_q);
+					}
+				}
 			}
-			/* Not a hw_pkt pool allocated frame */
-			if (unlikely(!mp)) {
-				DPAA2_PMD_ERR("Tx packet has no mempool");
-				goto send_n_return;
+#ifdef RTE_LIBRTE_MEMPOOL_DEBUG
+			if (!ret && !DPAA2_GET_FD_IVP(&fd_arr[loop])) {
+				rte_mempool_check_cookies(mbuf->pool, (void **)&mbuf, 1, 0);
+				packets[packet_count++] = (struct dpaa2_tx_packet) {
+					.cookie_mbuf = mbuf,
+					.first = pending.count,
+					.last = pending.count,
+					.index = loop,
+				};
 			}
-
-			if (mp->ops_index != priv->mem_ops_index) {
-				DPAA2_PMD_WARN("Non DPAA2 buffer pool");
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					DPAA2_PMD_ERR(
-						"S/G not supp for non hw offload buffer");
-					goto send_n_return;
-				}
-				if (eth_copy_mbuf_to_fd(eth_data, *bufs,
-							&fd_arr[loop])) {
-					goto send_n_return;
-				}
-				/* free the original packet */
-				rte_pktmbuf_free(*bufs);
-			} else {
-				bpid = mempool_to_bpid(mp);
-				if (unlikely((*bufs)->nb_segs > 1)) {
-					if (eth_mbuf_to_sg_fd(*bufs,
-							priv->tx_sg_pool,
-							&fd_arr[loop],
-							buf_to_free,
-							&free_count,
-							loop,
-							bpid))
-						goto send_n_return;
+#endif
+			if (ret == -EAGAIN) {
+				packets[packet_count] = (struct dpaa2_tx_packet) {
+					.first = pending.count,
+					.last = pending.count,
+					.index = loop,
+				};
+				ret = dpaa2_dev_tx_build_packet(dpaa2_q, mbuf,
+					&fd_arr[loop], &pending, &packets[packet_count]);
+				if (ret) {
+					dpaa2_dev_tx_finish_packet(&packets[packet_count],
+						&pending, false);
 				} else {
-					eth_mbuf_to_fd(*bufs,
-							&fd_arr[loop],
-							buf_to_free,
-							&free_count,
-							loop, bpid);
+					packet_count++;
 				}
 			}
+			if (unlikely(ret)) {
+				quit_sending = true;
+				break;
+			}
 #ifdef RTE_LIBRTE_IEEE1588
 			enable_tx_tstamp(&fd_arr[loop]);
 #endif
-			bufs++;
 		}
 
-		loop = 0;
-		retry_count = 0;
-		while (loop < frames_to_send) {
-			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
-					&fd_arr[loop], &flags[loop],
-					frames_to_send - loop);
-			if (unlikely(ret < 0)) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
-					num_tx += loop;
-					nb_pkts -= loop;
-					goto send_n_return;
-				}
-			} else {
-				loop += ret;
-				retry_count = 0;
+		sent = dpaa2_dev_tx_enqueue_range(swp, &eqdesc, fd_arr, loop);
+		dpaa2_dev_tx_conf_account(priv, fd_arr, sent);
+#ifdef RTE_LIBRTE_IEEE1588
+		for (i = 0; i < sent; i++) {
+			if (timestamp_requested[i]) {
+				priv->next_txq_to_cnf = dpaa2_q->tx_conf_queue;
+				priv->tx_timestamp = 0;
 			}
 		}
-
-		num_tx += loop;
-		nb_pkts -= loop;
-	}
-	dpaa2_q->tx_pkts += num_tx;
-
-	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	return num_tx;
-
-send_ordered:
-	/* Do not submit the event suffix until the ordinary prefix is accepted. */
-	frames_to_send = loop;
-	ordered = true;
-send_n_return:
-	/* send any already prepared fd */
-	if (loop) {
-		retry_count = 0;
-		while (prefix_sent < loop) {
-			ret = qbman_swp_enqueue_multiple(swp, &eqdesc,
-				&fd_arr[prefix_sent], &flags[prefix_sent],
-				loop - prefix_sent);
-			if (unlikely(ret < 0 || (ordered && !ret))) {
-				retry_count++;
-				if (retry_count > DPAA2_MAX_TX_RETRY_COUNT) {
-					if (ordered)
-						DPAA2_PMD_ERR("Enqueue made no progress");
-					break;
-				}
-			} else {
-				prefix_sent += ret;
-				retry_count = 0;
-			}
+#endif
+		dpaa2_dev_tx_finish_batch(packets, &pending, packet_count, sent);
+		num_tx += sent;
+		bufs += sent;
+		nb_pkts -= sent;
+		if (sent < loop || quit_sending)
+			break;
+		if (ordered) {
+			dpaa2_q->tx_pkts += num_tx;
+			return num_tx + dpaa2_dev_tx_ordered(queue, bufs, nb_pkts);
 		}
-		num_tx += prefix_sent;
 	}
 skip_tx:
 	dpaa2_q->tx_pkts += num_tx;
-	for (loop = 0; loop < free_count; loop++) {
-		if (ordered ?
-			(loop < batch_free_start || buf_to_free[loop].pkt_id < prefix_sent) :
-			buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	if (ordered && prefix_sent == frames_to_send)
-		return num_tx + dpaa2_dev_tx_ordered(queue, bufs,
-			nb_pkts - frames_to_send);
-	return num_tx;
-sw_td:
-	for (loop = 0; loop < free_count; loop++) {
-		if (buf_to_free[loop].pkt_id < num_tx)
-			rte_pktmbuf_free_seg(buf_to_free[loop].seg);
-	}
-
-	/* free the pending buffers */
-	rte_pktmbuf_free_bulk(bufs, nb_pkts);
-
-	num_tx += nb_pkts;
-	dpaa2_q->tx_pkts += num_tx;
-
 	return num_tx;
 }
 
@@ -2305,6 +2557,8 @@ dpaa2_dev_loopback_rx(void *queue,
 
 	if (unlikely(!nb_pkts))
 		return 0;
+	if (tx_q->tx_conf_queue)
+		dpaa2_dev_tx_conf(tx_q->tx_conf_queue, 0);
 
 	qbman_eq_desc_clear(&eqdesc);
 	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
@@ -2329,6 +2583,12 @@ dpaa2_dev_loopback_rx(void *queue,
 		}
 		num_tx += ret;
 	}
+	if (priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF && num_tx) {
+		rte_atomic_fetch_add_explicit(&priv->tx_conf_pending, num_tx,
+			rte_memory_order_relaxed);
+	}
+	if (priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF && tx_q->tx_conf_queue)
+		dpaa2_dev_tx_conf(tx_q->tx_conf_queue, 0);
 
 	dpaa2_q->rx_pkts += num_rx;
 	dpaa2_q->tx_pkts += num_tx;
diff --git a/drivers/net/dpaa2/dpaa2_tm.c b/drivers/net/dpaa2/dpaa2_tm.c
index 5425ced333..dd71cce2b5 100644
--- a/drivers/net/dpaa2/dpaa2_tm.c
+++ b/drivers/net/dpaa2/dpaa2_tm.c
@@ -679,7 +679,7 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 		return ret;
 	}
 
-	if (priv->flags & DPAA2_TX_CONF_ENABLE) {
+	if (priv->tx_conf_type != DPAA2_TX_NO_CONF) {
 		struct dpaa2_queue *conf_q = priv->tx_conf_vq[node->id];
 		struct dpni_queue conf_cfg = {0};
 		uint16_t param = DPNI_BUILD_PARAM(node->parent->channel_id, tc_id);
@@ -707,7 +707,6 @@ dpaa2_tm_configure_queue(struct rte_eth_dev *dev, struct dpaa2_tm_node *node)
 	dpaa2_q->flow_id = flow_id;
 	dpaa2_q->tc_index = tc_id;
 	dpaa2_q->fqid = tx_fqid;
-	dpaa2_q->tm_sw_td = true;
 	node->parent->tc_id++;
 
 	return 0;
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E989606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=jfMjlroC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 457AD427E2;
	Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 5031D40E32
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 2EA3060000B1;
 Thu, 10 Dec 2026 13:29:53 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g60N7GzoNbpe; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 5D2C8600008F;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 5D2C8600008F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905790;
 bh=CZ9H18pgdx2z5xNFDTfDsQRsYkytbOwgscErhWxlv5A=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=jfMjlroCtlIYA2kXR9E9gRBk+w1xbGl/+Vt0bUZw618OtjYw191pRWKLrRWfLYQuR
 +6UNq2LZ6q9nmkdGsNkJxUXYDUUG7ePnNYuc3/b3QviSUd++mEsXZCUwGj7gmEqWBv
 MYpAsh0gdEWxbxTfR7B32Km+CzkEsUk+nO4VIyC6XX8PRjPFMq4K6mIf8NCu7gz8qL
 4/3cCdSKDYnlaJw+LbjBS32eLEX0LjQ8WbUzvCOFQE5kn+I5Dcn06Q6uepz6GVECkY
 Q2YWZpNNW5FuDQqZzMowN6Ju8NrChK9N91JIZlu1qKd/fB4y9jPpaQx46FeZUMGHu6
 6t3Jm8hd4icZw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D13E51800224;
 Thu, 10 Dec 2026 20:29:49 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 12/60] net/dpaa2: make Rx RSS hash reporting configurable
Date: Thu, 10 Dec 2026 17:58:53 +0530
Message-ID: <20261210122942.1609436-13-prashant.gupta_3@nxp.com>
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

Move FLC metadata extraction out of the LX2160A packet parser into
a shared helper used by contiguous and scatter-gather receive paths.
Keep flow-marked TC and flow ID extraction available on all platforms.

Add the drv_rx_rss_hash devarg to control RSS hash reporting per port.
Enable it by default on LX2160A and disable it by default elsewhere.
Explicit values of 0 or 1 override the platform default.

Use the per-port setting for DPNI_FLCTYPE_HASH configuration, RSS hash
extraction and RTE_ETH_RX_OFFLOAD_RSS_HASH capability reporting. This
avoids advertising hash reporting on ports where it is disabled and
interpreting unmarked software FLC as a hash when hash FLC is disabled.
Secondary processes use the primary's shared per-port setting.

Add public TC offset and flow ID mask macros in rte_pmd_dpaa2.h,
with an example for decoding hash.fdir.hi when RTE_MBUF_F_RX_FDIR
is set.

Document the devarg and warn that enabling hash FLC on LS2 disables
data/annotation stashing for frames using that format. FS forwarding,
TC/flow ID reporting and RSS queue distribution are not controlled
by this option.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              | 21 +++++++++++
 doc/guides/rel_notes/release_27_03.rst |  7 ++++
 drivers/net/dpaa2/dpaa2_ethdev.c       | 46 +++++++++++++++---------
 drivers/net/dpaa2/dpaa2_ethdev.h       |  1 +
 drivers/net/dpaa2/dpaa2_rxtx.c         | 50 +++++++++++++++-----------
 drivers/net/dpaa2/rte_pmd_dpaa2.h      | 13 ++++++-
 6 files changed, 99 insertions(+), 39 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 3526f01e68..fe0c06ae4d 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -562,6 +562,27 @@ overrides the corresponding device
 arguments, including an explicit zero.
 Builds with IEEE1588 support force Tx confirmation on even with ``drv_tx_conf=0``.
 
+RSS hash reporting
+------------------
+
+``drv_rx_rss_hash``
+   Control extraction of the RSS hash from FD FLC into ``mbuf->hash.rss``.
+   Enabled by default on LX2160A and disabled by default on other platforms.
+   Zero disables reporting and a nonzero integer enables it on any platform,
+   for example ``fslmc:dpni.1,drv_rx_rss_hash=1``.
+   Repeated options use the last valid value; invalid values are warned about
+   and ignored, following the common device argument rules.
+   The driver configures ``DPNI_FLCTYPE_HASH`` to match this setting.
+   On LS2, hash FLC mode disables data/annotation stashing for frames using
+   that format; LX2160A does not have this limitation.
+
+The port advertises ``RTE_ETH_RX_OFFLOAD_RSS_HASH`` only when reporting is
+enabled. Requesting this offload when disabled fails ethdev configuration.
+When enabled, reporting does not require an explicit offload request.
+Flow-marked packets report TC/flow ID instead of RSS hash, independently of
+this option. This option does not enable or disable FS forwarding or RSS
+queue distribution. Secondary processes use the primary's per-port setting.
+
 Enabling logs
 -------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a2aeb10a7a..b36bd7f2de 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -66,6 +66,13 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Added ``drv_rx_rss_hash`` to control RSS hash reporting in mbufs.
+  It defaults to enabled on LX2160A and disabled on other platforms;
+  zero disables reporting and a nonzero integer enables it.
+  RSS hash capability follows this setting. Enabling hash FLC on LS2
+  disables data/annotation stashing for hash FLC frames.
+  FS TC/flow ID reporting and RSS queue distribution are unchanged.
+
   Added the per-port ``drv_rx_print_parser_result`` device argument.
   The legacy ``DPAA2_PRINT_RX_PARSER_RESULT`` environment variable remains
   supported and, when present, overrides an explicit zero device argument.
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 6f65f44353..08efa47b5e 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -50,6 +50,7 @@ dpaa2_dev_args_set_strict_order(void *vdev, const char *key, int val)
 	ENTRY("drv_no_prefetch", NULL, DPAA2_NO_PREFETCH_RX) \
 	ENTRY("drv_tx_conf", NULL, DPAA2_TX_CONF_ENABLE) \
 	ENTRY("drv_rx_parse_drop", NULL, DPAA2_PARSE_ERR_DROP) \
+	ENTRY("drv_rx_rss_hash", NULL, DPAA2_RX_RSS_HASH_FLAG) \
 	ENTRY("drv_rx_print_parser_result", NULL, DPAA2_RX_PRINT_PSR_RESULT_FLAG) \
 	ENTRY("drv_err_queue", NULL, DPAA2_RX_ERROR_QUEUE_FLAG) \
 	ENTRY("drv_no_taildrop", NULL, DPAA2_RX_TAILDROP_OFF) \
@@ -73,9 +74,16 @@ static uint64_t dev_rx_offloads_sup =
 		RTE_ETH_RX_OFFLOAD_TIMESTAMP;
 
 /* Rx offloads which cannot be disabled */
-static uint64_t dev_rx_offloads_nodis =
-		RTE_ETH_RX_OFFLOAD_RSS_HASH |
-		RTE_ETH_RX_OFFLOAD_SCATTER;
+static uint64_t
+dpaa2_dev_rx_offloads_nodis(const struct dpaa2_dev_priv *priv)
+{
+	uint64_t offloads = RTE_ETH_RX_OFFLOAD_SCATTER;
+
+	if (priv->flags & DPAA2_RX_RSS_HASH_FLAG)
+		offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;
+
+	return offloads;
+}
 
 /* Supported Tx offloads */
 static uint64_t dev_tx_offloads_sup =
@@ -452,7 +460,7 @@ dpaa2_dev_info_get(struct rte_eth_dev *dev,
 	dev_info->max_rx_queues = (uint16_t)priv->nb_rx_queues;
 	dev_info->max_tx_queues = (uint16_t)priv->nb_tx_queues;
 	dev_info->rx_offload_capa = dev_rx_offloads_sup |
-					dev_rx_offloads_nodis;
+					dpaa2_dev_rx_offloads_nodis(priv);
 	dev_info->tx_offload_capa = dev_tx_offloads_sup |
 					dev_tx_offloads_nodis;
 	dev_info->dev_capa &= ~RTE_ETH_DEV_CAPA_FLOW_RULE_KEEP;
@@ -757,11 +765,11 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 	priv->intr_mode_set = 1;
 
 	/* Rx offloads which are enabled by default */
-	if (dev_rx_offloads_nodis & ~rx_offloads) {
+	if (dpaa2_dev_rx_offloads_nodis(priv) & ~rx_offloads) {
 		DPAA2_PMD_INFO(
 		"Some of rx offloads enabled by default - requested 0x%" PRIx64
 		" fixed are 0x%" PRIx64,
-		rx_offloads, dev_rx_offloads_nodis);
+		rx_offloads, dpaa2_dev_rx_offloads_nodis(priv));
 	}
 
 	/* Tx offloads which are enabled by default */
@@ -872,13 +880,11 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 	 * stashing. For LX2 this is fixed in hardware and thus hash result and
 	 * parse results can be received in FD using this option.
 	 */
-	if (priv->svr_family == SVR_LX2160A) {
-		ret = dpni_set_offload(dpni, CMD_PRI_LOW, priv->token,
-				       DPNI_FLCTYPE_HASH, true);
-		if (ret) {
-			DPAA2_PMD_ERR("Error setting FLCTYPE: Err = %d", ret);
-			return ret;
-		}
+	ret = dpni_set_offload(dpni, CMD_PRI_LOW, priv->token,
+			DPNI_FLCTYPE_HASH, !!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+	if (ret) {
+		DPAA2_PMD_ERR("Error setting FLCTYPE: Err = %d", ret);
+		return ret;
 	}
 
 	if (rx_offloads & RTE_ETH_RX_OFFLOAD_VLAN_FILTER)
@@ -3494,7 +3500,13 @@ dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 
 	priv->flags = 0;
 	priv->en_loose_ordered = 1;
+	if (priv->svr_family == SVR_LX2160A)
+		priv->flags |= DPAA2_RX_RSS_HASH_FLAG;
 	dpaax_get_devargs(s_dpaa2_devargs, eth_dev, &priv->flags, dpaa2_logtype_pmd);
+	if ((priv->flags & DPAA2_RX_RSS_HASH_FLAG) && priv->svr_family != SVR_LX2160A) {
+		DPAA2_PMD_WARN("RSS hash reporting enables hash FLC; "
+			"on LS2 this disables data/annotation stashing for hash FLC frames");
+	}
 	/** Preserve support for the legacy environment variables.
 	 * The equivalent devargs control already exists, but existing
 	 * deployments may still rely on the environment variable.
@@ -3533,9 +3545,12 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	}
 	dpni_dev->regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
 	eth_dev->process_private = dpni_dev;
+	dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, *dpaa2_dev);
 
-	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+		priv->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
 		dpaa2_dev_args_init(eth_dev);
+	}
 
 	eth_dev->dev_ops = &dpaa2_ethdev_ops;
 	eth_dev->rx_queue_count = dpaa2_dev_rx_queue_count;
@@ -3554,9 +3569,6 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 		return 0;
 	}
 
-	dpaa2_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, *dpaa2_dev);
-
-	priv->svr_family = rte_fslmc_get_svr_family(dpaa2_dev->bus_info->svr);
 	priv->mc_rev = dpaa2_dev->bus_info->mc_rev;
 	hw_id = dpaa2_dev->object_id;
 	ret = dpni_open(dpni_dev, CMD_PRI_LOW, hw_id, &priv->token);
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 5aeaca9a66..ca9c031a18 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -107,6 +107,7 @@
 
 #define DPAA2_RX_ERROR_QUEUE_FLAG	RTE_BIT32(11)
 #define DPAA2_RX_PRINT_PSR_RESULT_FLAG RTE_BIT32(12)
+#define DPAA2_RX_RSS_HASH_FLAG RTE_BIT32(13)
 
 /* DPDMUX index for DPMAC */
 #define DPAA2_DPDMUX_DPMAC_IDX 0
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 7e3fd0439b..df26a9ddc0 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -51,14 +51,32 @@ dpaa2_timestamp_dynfield(struct rte_mbuf *mbuf)
 	DPAA2_RESET_FD_FLC(_fd);		\
 } while (0)
 
+static inline void
+dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
+	const struct qbman_fd *fd, bool rx_rss_hash)
+{
+	uint32_t flc_lo, tc, flow;
+
+	flc_lo = fd->simple.flc_lo;
+	if (flc_lo & (RTE_BIT32(DPAA2_FS_FLC_FS_MARK_OFFSET))) {
+		tc = (flc_lo >> DPAA2_FS_FLC_TC_OFFSET) & DPAA2_FS_FLC_TC_MASK;
+		flow = flc_lo >> DPAA2_FS_FLC_FLOW_OFFSET;
+		m->hash.fdir.hi = (tc << RTE_DPAA2_MBUF_F_RX_FDIR_TC_OFFSET) | flow;
+		m->ol_flags |= RTE_MBUF_F_RX_FDIR;
+		DPAA2_PMD_DP_DEBUG("FS frame received from TC[%d].flow%d", tc, flow);
+	} else if (rx_rss_hash) {
+		m->hash.rss = fd->simple.flc_hi;
+		m->ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
+		DPAA2_PMD_DP_DEBUG("Hash frame received with RSS(%08x)", m->hash.rss);
+	}
+}
+
 static inline void __rte_hot
 dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
-		       void *hw_annot_addr)
+	void *hw_annot_addr)
 {
 	uint16_t frc = DPAA2_GET_FD_FRC_PARSE_SUM(fd);
-	struct dpaa2_annot_hdr *annotation =
-			(struct dpaa2_annot_hdr *)hw_annot_addr;
-	uint32_t flc_lo, tc, flow;
+	struct dpaa2_annot_hdr *annotation = hw_annot_addr;
 
 	m->packet_type = RTE_PTYPE_UNKNOWN;
 	switch (frc) {
@@ -144,21 +162,6 @@ dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
 	default:
 		m->packet_type = dpaa2_dev_rx_parse_slow(m, annotation);
 	}
-	flc_lo = fd->simple.flc_lo;
-	if (flc_lo & (1 << DPAA2_FS_FLC_FS_MARK_OFFSET)) {
-		tc = (flc_lo >> DPAA2_FS_FLC_TC_OFFSET) &
-			DPAA2_FS_FLC_TC_MASK;
-		flow = flc_lo >> DPAA2_FS_FLC_FLOW_OFFSET;
-		m->ol_flags |= RTE_MBUF_F_RX_FDIR;
-		m->hash.fdir.hi = (tc << 16) | flow;
-		DPAA2_PMD_DP_DEBUG("FS frame received from TC[%d]->flow%d",
-			tc, flow);
-	} else {
-		m->hash.rss = fd->simple.flc_hi;
-		m->ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
-		DPAA2_PMD_DP_DEBUG("Hash frame received with RSS(%08x)",
-			m->hash.rss);
-	}
 
 	if (dpaa2_enable_ts[m->port]) {
 		*dpaa2_timestamp_dynfield(m) = annotation->word2;
@@ -276,8 +279,7 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 static inline uint32_t __rte_hot
 dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 {
-	struct dpaa2_annot_hdr *annotation =
-			(struct dpaa2_annot_hdr *)hw_annot_addr;
+	struct dpaa2_annot_hdr *annotation = hw_annot_addr;
 
 	DPAA2_PMD_DP_DEBUG("(fast parse) Annotation = 0x%" PRIx64 "\t",
 			   annotation->word4);
@@ -364,6 +366,9 @@ dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	else
 		first_seg->packet_type = dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
 
+	dpaa2_dev_rx_mbuf_flc_offload(first_seg, fd,
+		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+
 	rte_mbuf_refcnt_set(first_seg, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)first_seg),
@@ -438,6 +443,9 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	else
 		mbuf->packet_type = dpaa2_dev_rx_parse(mbuf, hw_annot_addr);
 
+	dpaa2_dev_rx_mbuf_flc_offload(mbuf, fd,
+		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+
 	DPAA2_PMD_DP_DEBUG("to mbuf - mbuf =%p, mbuf->buf_addr =%p, off = %d,"
 		"fd_off=%d fd =%" PRIx64 ", meta = %d  bpid =%d, len=%d",
 		mbuf, mbuf->buf_addr, mbuf->data_off,
diff --git a/drivers/net/dpaa2/rte_pmd_dpaa2.h b/drivers/net/dpaa2/rte_pmd_dpaa2.h
index 237c3cd6e7..f0b07abb71 100644
--- a/drivers/net/dpaa2/rte_pmd_dpaa2.h
+++ b/drivers/net/dpaa2/rte_pmd_dpaa2.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2024 NXP
+ * Copyright 2018-2026 NXP
  */
 
 #ifndef _RTE_PMD_DPAA2_H
@@ -14,6 +14,17 @@
 #include <rte_compat.h>
 #include <rte_flow.h>
 
+/**
+ * Decode the DPAA2 flow-steering TC and flow ID when RX_FDIR is set.
+ * if (m->ol_flags & RTE_MBUF_F_RX_FDIR) {
+ * tc = (m->hash.fdir.hi >> RTE_DPAA2_MBUF_F_RX_FDIR_TC_OFFSET);
+ * flow = m->hash.fdir.hi & RTE_DPAA2_MBUF_F_RX_FDIR_FLOW_MASK;
+ * }
+ */
+#define RTE_DPAA2_MBUF_F_RX_FDIR_TC_OFFSET 16
+#define RTE_DPAA2_MBUF_F_RX_FDIR_FLOW_MASK \
+	((UINT32_C(1) << RTE_DPAA2_MBUF_F_RX_FDIR_TC_OFFSET) - 1)
+
 /**
  * Create a flow rule to demultiplex ethernet traffic to separate network
  * interfaces.
-- 
2.43.0


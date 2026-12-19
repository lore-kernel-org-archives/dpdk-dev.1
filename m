Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25022606A338
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B497F40E31;
	Sat, 19 Dec 2026 11:22:58 +0100 (CET)
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 61C8540E21
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:56 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675744t8c7ec464
X-QQ-Originating-IP: d5D1MEZCg8hfLhHksYedlWqihUyIxZPDKLJVLlvHwZc=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14640462987314527287
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 22/26] net/rnpgbe: add Rx VLAN stripping
Date: Sat, 19 Dec 2026 18:21:25 +0800
Message-ID: <44DE81889D0C52FD+20261219102129.927297-23-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NELwyfGakffPcv1D54rD2C7zLcWVDi6BjyPe1OARYGjVTuvbKtLPFeHS
 d0Pm9KrlcdXA0qsiRXhnQZD9s41oxUsT2zNH9xzKj0iesW8BcKeQnmHXb/a36jWZKZsKVOl
 AxGlhxXJ2hfJJHih653AUPwbCDaFOUJRcGR78CkChCWRubR0RiqRhWlvGFNhGLIG0G1C3WH
 RKGwPPQk6yIQ1jqkej9bxLzBx1pdnkpanBVWv1lpGXL0zqc+ffQMevq9P8K55jzIE7i12q0
 k7AU0kn1IrtgXnkfeIi81hmfFi1XUr8ZVO5mB9Xf70VlIB3qg9wAsAlKtBo7bdE0JD0rYM0
 fcEEYGFWhymAY3P4IzYwvUD3/v55ulrvDCXbV9xtHui4RJQZjTRTcg0I2fECY4w6LxnDj4/
 +ISOPFVNe2BCzIZB7stZNkkLGAovHoGWyMSvmr+NhrWJueOVKvlxotZWwmhPM1FHLG8QFqH
 f/OhKyE+bdecv4Kw2sg0eTCjebDiUi3WyuUlFgLZ9N/t+ZlYNG1uHbrdXR9RMcJ3MlizVDc
 AwPoQ9gcoi7sdMBuV/MQoCeJGPbOdNGZmgmbmtSlfv+fxSXBiqVr7sz4tQzFYlAhvXF74Aq
 QP5TfY76uA/LERoMWuw3EjpvQw0wVy49q0WMTvqA1IuG5KhDnE4RG7sVY6a2SlH81hdzURC
 CwRc04Jo8+BuWaSC7EK83zLR+/B3hU5fszop/ZtMLnaR2hCKIIgxLmdyay3qqaLTxv22GZq
 ukJM96jREuroXU1emGscjB7b/9SatTETRJP3yj5YKfkfK83MM8smzn0P8T1m6wOuep2U9kp
 BtI7tdUxFYiE139Wo8AWlr8vL0Xu0zuUs8dQ/4G9JtFhybmfutg3dL4pAt9g1jDIpGL+Op/
 VOk0tVh7D8CBxXEFa5PRHBc0MorrVbruZhIJYVUvSU6qVUC++oL+wICfmvqoNrFWBICmK/E
 HZFwinGW3hIAfSdx3g+RFc2KZ6Zc7C5Yi+VMFw6pspkq0SMvvQaq3kkRAGuabl9XcagTzMJ
 whhDqrTgUwuyP5P1LGNrhbgATwaEH2oJXrJ+ZIKhaGTD0FSmNRRg3azXjMA0QVmN3IFordI
 R3UNMeGodzkL7+20VsTfGY=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Program port and per-queue stripping, restore the settings on start
and report VLAN metadata and L2 packet types to the application.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini   |   2 +
 doc/guides/nics/rnpgbe.rst            |   7 ++
 drivers/net/rnpgbe/base/rnpgbe_vlan.c |  25 ++++++
 drivers/net/rnpgbe/base/rnpgbe_vlan.h |   2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c   | 105 +++++++++++++++++++++++---
 drivers/net/rnpgbe/rnpgbe_rxtx.c      |  34 +++++++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h      |   2 +
 7 files changed, 167 insertions(+), 10 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 13c4b20087..012bb14b0d 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -20,4 +20,6 @@ RSS hash             = Y
 RSS key update       = Y
 RSS reta update      = Y
 VLAN filter          = Y
+VLAN offload         = P
+Packet type parsing  = P
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index ca93c37d30..e41d4b83b1 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -87,6 +87,13 @@ smallest Rx buffer limits the DMA segment size, which is rounded down
 to a multiple of 16 bytes and capped at 4096 bytes. Enable Rx scatter
 when the frame including Ethernet and VLAN headers exceeds this size.
 
+VLAN stripping can be configured for each Rx queue through the
+``vlan_strip_queue_set`` operation. The port-level VLAN offload operation
+controls VLAN filtering and stripping. Rx packet type parsing reports
+``RTE_PTYPE_L2_ETHER`` for untagged Ethernet and
+``RTE_PTYPE_L2_ETHER_VLAN`` when a VLAN header is detected. Deeper L3/L4
+packet types are not reported by this PMD. Applications can query these
+types with ``rte_eth_dev_get_supported_ptypes``.
 For ports reported as SGMII by firmware, set ``link_speeds`` to zero
 to advertise all supported modes or select a subset of 10 Mbps and
 100 Mbps half- and full-duplex
diff --git a/drivers/net/rnpgbe/base/rnpgbe_vlan.c b/drivers/net/rnpgbe/base/rnpgbe_vlan.c
index b65c664871..4a1c841bcb 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_vlan.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_vlan.c
@@ -10,6 +10,7 @@
 #define RNPGBE_ETH_BASE		0x10000
 #define RNPGBE_VLAN_FILTER_CTRL	0x9118
 #define RNPGBE_VLAN_FILTER_ENABLE	(UINT32_C(1) << 30)
+#define RNPGBE_VLAN_STRIP_CTRL		0x8040
 #define RNPGBE_VLAN_TABLE(i)		(0xb000 + (i) * sizeof(uint32_t))
 
 #define RNPGBE_ETH_REG(offset)	(RNPGBE_ETH_BASE + (offset))
@@ -86,3 +87,27 @@ rnpgbe_vlan_filter_restore(struct rnpgbe_hw *hw, const uint32_t *table)
 
 	return 0;
 }
+
+int
+rnpgbe_vlan_strip_queue_set(struct rnpgbe_hw *hw, uint16_t queue_id,
+		bool enable)
+{
+	uint32_t ctrl;
+	uint32_t bit;
+	int ret;
+
+	if (queue_id >= 8)
+		return -EINVAL;
+	ret = rnpgbe_vlan_check_bar(hw, RNPGBE_VLAN_STRIP_CTRL);
+	if (ret != 0)
+		return ret;
+	bit = UINT32_C(1) << queue_id;
+	ctrl = rnpgbe_bar2_read(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_STRIP_CTRL));
+	if (enable)
+		ctrl |= bit;
+	else
+		ctrl &= ~bit;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_STRIP_CTRL), ctrl);
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_vlan.h b/drivers/net/rnpgbe/base/rnpgbe_vlan.h
index 67d375447f..d9b436bc57 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_vlan.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_vlan.h
@@ -16,5 +16,7 @@ int rnpgbe_vlan_filter_set(struct rnpgbe_hw *hw, uint32_t *table,
 		uint16_t vlan_id, bool on);
 int rnpgbe_vlan_filter_enable(struct rnpgbe_hw *hw, bool enable);
 int rnpgbe_vlan_filter_restore(struct rnpgbe_hw *hw, const uint32_t *table);
+int rnpgbe_vlan_strip_queue_set(struct rnpgbe_hw *hw, uint16_t queue_id,
+		bool enable);
 
 #endif /* _RNPGBE_VLAN_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index fd6f1ce2f8..040494e61f 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -30,15 +30,16 @@
 
 #define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
 		RTE_ETH_RX_OFFLOAD_VLAN_FILTER | \
-		RTE_ETH_RX_OFFLOAD_SCATTER)
+		RTE_ETH_RX_OFFLOAD_VLAN_STRIP | RTE_ETH_RX_OFFLOAD_SCATTER)
 #define RNPGBE_TX_OFFLOAD_CAPA RTE_ETH_TX_OFFLOAD_MULTI_SEGS
 
 static int rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
 static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
+static int rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask);
+static int rnpgbe_vlan_strip_replay(struct rte_eth_dev *dev);
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
 static int rnpgbe_rss_configure(struct rte_eth_dev *dev);
-static int rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask);
 
 static const struct {
 	uint32_t speed;
@@ -600,6 +601,9 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 	if (ret != 0)
 		goto stop_tx;
 	ret = rnpgbe_vlan_offload_set(dev, RTE_ETH_VLAN_FILTER_MASK);
+	if (ret != 0)
+		goto stop_tx;
+	ret = rnpgbe_vlan_strip_replay(dev);
 	if (ret != 0)
 		goto stop_tx;
 	ret = rnpgbe_speed_link_setup(dev);
@@ -821,7 +825,10 @@ rnpgbe_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 	qinfo->conf.rx_free_thresh = rxq->free_thresh;
 	qinfo->conf.rx_drop_en = 0;
 	qinfo->conf.rx_deferred_start = rxq->deferred_start;
-	qinfo->conf.offloads = rxq->offloads;
+	qinfo->conf.offloads = rxq->offloads &
+		~RTE_ETH_RX_OFFLOAD_VLAN_STRIP;
+	if (rxq->vlan_strip)
+		qinfo->conf.offloads |= RTE_ETH_RX_OFFLOAD_VLAN_STRIP;
 }
 
 static void
@@ -1078,21 +1085,80 @@ rnpgbe_dev_vlan_filter_set(struct rte_eth_dev *dev, uint16_t vlan_id, int on)
 		on != 0);
 }
 
+static int
+rnpgbe_vlan_strip_replay(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t queue_id;
+	int ret;
+
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+		bool enabled;
+
+		if (rxq == NULL)
+			continue;
+		enabled = rxq->vlan_strip;
+		ret = rnpgbe_vlan_strip_queue_set(&port->hw, queue_id, enabled);
+		if (ret != 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int
 rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t queue_id;
 	bool enabled;
 	int ret;
 
-	if ((mask & ~RTE_ETH_VLAN_FILTER_MASK) != 0)
+	if ((mask & ~(RTE_ETH_VLAN_FILTER_MASK | RTE_ETH_VLAN_STRIP_MASK)) != 0)
 		return -ENOTSUP;
-	enabled = (dev->data->dev_conf.rxmode.offloads &
-		RTE_ETH_RX_OFFLOAD_VLAN_FILTER) != 0;
-	ret = rnpgbe_vlan_filter_enable(&port->hw, enabled);
-	if (ret != 0)
-		return ret;
-	return rnpgbe_vlan_filter_restore(&port->hw, port->vlan_table);
+	if (mask & RTE_ETH_VLAN_FILTER_MASK) {
+		enabled = (dev->data->dev_conf.rxmode.offloads &
+			RTE_ETH_RX_OFFLOAD_VLAN_FILTER) != 0;
+		ret = rnpgbe_vlan_filter_enable(&port->hw, enabled);
+		if (ret != 0)
+			return ret;
+		ret = rnpgbe_vlan_filter_restore(&port->hw, port->vlan_table);
+		if (ret != 0)
+			return ret;
+	}
+	if (mask & RTE_ETH_VLAN_STRIP_MASK) {
+		enabled = (dev->data->dev_conf.rxmode.offloads &
+			RTE_ETH_RX_OFFLOAD_VLAN_STRIP) != 0;
+		for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+			struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+			if (rxq == NULL)
+				continue;
+			ret = rnpgbe_vlan_strip_queue_set(&port->hw, queue_id, enabled);
+			if (ret != 0)
+				return ret;
+			rxq->vlan_strip = enabled;
+		}
+	}
+
+	return 0;
+}
+
+static void
+rnpgbe_dev_vlan_strip_queue_set(struct rte_eth_dev *dev, uint16_t queue_id,
+		int on)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rnpgbe_rx_queue *rxq;
+	int ret;
+
+	if (queue_id >= RNPGBE_MAX_RX_QUEUES)
+		return;
+	rxq = dev->data->rx_queues[queue_id];
+	ret = rnpgbe_vlan_strip_queue_set(&port->hw, queue_id, on != 0);
+	if (ret == 0 && rxq != NULL)
+		rxq->vlan_strip = on != 0;
 }
 
 /* The shared DMA limit is programmed in units of 16 bytes. */
@@ -1285,6 +1351,22 @@ rnpgbe_stats_reset(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static const uint32_t rnpgbe_supported_ptypes[] = {
+	RTE_PTYPE_L2_ETHER,
+	RTE_PTYPE_L2_ETHER_VLAN,
+	RTE_PTYPE_UNKNOWN,
+};
+
+static const uint32_t *
+rnpgbe_dev_supported_ptypes_get(struct rte_eth_dev *dev __rte_unused,
+		size_t *no_of_elements)
+{
+	if (no_of_elements == NULL)
+		return NULL;
+	*no_of_elements = RTE_DIM(rnpgbe_supported_ptypes);
+	return rnpgbe_supported_ptypes;
+}
+
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -1326,6 +1408,7 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	info->max_rx_bufsize = RNPGBE_DMA_SCATTER_LEN_MAX;
 	info->rx_seg_capa.max_nseg = RNPGBE_RX_MAX_SEGS;
 	info->rx_offload_capa = RNPGBE_RX_OFFLOAD_CAPA;
+	info->rx_queue_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP;
 	info->tx_offload_capa = RNPGBE_TX_OFFLOAD_CAPA;
 	info->default_rxconf = (struct rte_eth_rxconf) {
 		.rx_free_thresh = RNPGBE_RX_FREE_THRESH,
@@ -1370,9 +1453,11 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.allmulticast_disable = rnpgbe_allmulticast_disable,
 	.vlan_filter_set = rnpgbe_dev_vlan_filter_set,
 	.vlan_offload_set = rnpgbe_vlan_offload_set,
+	.vlan_strip_queue_set = rnpgbe_dev_vlan_strip_queue_set,
 	.mtu_set = rnpgbe_mtu_set,
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
+	.dev_supported_ptypes_get = rnpgbe_dev_supported_ptypes_get,
 	.rx_queue_setup = rnpgbe_rx_queue_setup,
 	.rx_queue_release = rnpgbe_dev_rx_queue_release,
 	.rx_queue_start = rnpgbe_dev_rx_queue_start,
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index 88505402a2..4557c211d6 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -7,6 +7,7 @@
 
 #include <ethdev_driver.h>
 #include <rte_cycles.h>
+#include <rte_ether.h>
 #include <rte_io.h>
 #include <rte_malloc.h>
 
@@ -65,6 +66,37 @@ rnpgbe_tx_reset(struct rnpgbe_tx_queue *txq)
 	txq->nb_free = txq->nb_desc - 1;
 }
 
+static inline void
+rnpgbe_rx_parse_vlan(struct rte_mbuf *mbuf, uint32_t status)
+{
+	uint16_t cmd = status >> RNPGBE_RX_DESC_STATE_SHIFT;
+	const struct rte_ether_hdr *eth_hdr;
+	uint16_t ether_type;
+	bool stripped;
+
+	if (cmd & RNPGBE_RX_DESC_VLAN) {
+		mbuf->packet_type = RTE_PTYPE_L2_ETHER_VLAN;
+		mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN;
+		mbuf->vlan_tci = status & UINT16_MAX;
+		/* The descriptor VLAN bit reports VLAN detection.  Check the
+		 * packet itself before claiming that hardware removed the header.
+		 */
+		stripped = false;
+		if (mbuf->data_len >= sizeof(*eth_hdr)) {
+			eth_hdr = rte_pktmbuf_mtod(mbuf, const struct rte_ether_hdr *);
+			ether_type = rte_be_to_cpu_16(eth_hdr->ether_type);
+			stripped = ether_type != RTE_ETHER_TYPE_VLAN &&
+				ether_type != RTE_ETHER_TYPE_QINQ &&
+				ether_type != UINT16_C(0x9100) &&
+				ether_type != UINT16_C(0x9200);
+		}
+		if (stripped)
+			mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN_STRIPPED;
+	} else {
+		mbuf->packet_type = RTE_PTYPE_L2_ETHER;
+	}
+}
+
 int
 rnpgbe_rx_queue_release(struct rte_eth_dev *dev, struct rnpgbe_rx_queue *rxq)
 {
@@ -156,6 +188,7 @@ rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	if (dev->data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG)
 		rte_atomic_store_explicit(&rxq->rss_hf, port->rss_conf.rss_hf,
 			rte_memory_order_relaxed);
+	rxq->vlan_strip = (rxq->offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP) != 0;
 	rxq->deferred_start = conf->rx_deferred_start != 0;
 	rxq->port_id = dev->data->port_id;
 	rxq->free_thresh = conf->rx_free_thresh == 0 ? RNPGBE_RX_FREE_THRESH :
@@ -770,6 +803,7 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			goto next;
 		rxq->partial_first->nb_segs = rxq->partial_segs;
 		rxq->partial_first->port = rxq->port_id;
+		rnpgbe_rx_parse_vlan(rxq->partial_first, status);
 		rxq->partial_first->hash.rss = rss_hash;
 		if (rnpgbe_rx_rss_hash_valid(rxq, status, ext_status))
 			rxq->partial_first->ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index c9bba76fd8..ab905d67d8 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -29,6 +29,7 @@
 #define RNPGBE_RX_DESC_L4_MASK	(UINT32_C(3) << 6)
 #define RNPGBE_RX_EXT_L2_VALID	(UINT32_C(1) << 2)
 #define RNPGBE_RX_EXT_ARP	(UINT32_C(1) << 4)
+#define RNPGBE_RX_DESC_VLAN	(UINT32_C(1) << 15)
 
 #define RNPGBE_RX_FREE_THRESH	32
 #define RNPGBE_TX_FREE_THRESH	32
@@ -100,6 +101,7 @@ struct rnpgbe_rx_queue {
 	struct rnpgbe_counter errors;
 	struct rnpgbe_counter alloc_failed;
 	bool deferred_start;
+	bool vlan_strip;
 	bool started;
 	bool stopping;
 };
-- 
2.43.0


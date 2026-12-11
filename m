Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51522606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 311D541157;
	Fri, 11 Dec 2026 02:49:17 +0100 (CET)
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com
 [115.124.28.169])
 by mails.dpdk.org (Postfix) with ESMTPS id E104C40E2E
 for <dev@dpdk.org>; Fri, 11 Dec 2026 02:49:11 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00612475-0.000568476-0.993307;
 FP=13909266416592030827|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033024148021; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kLIKj4U_1796953748; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kLIKj4U_1796953748 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 09:49:08 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v4 08/11] net/nbl: support draco Tx and Rx burst
Date: Fri, 11 Dec 2026 09:48:46 +0800
Message-ID: <20261211014850.1964287-9-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211014850.1964287-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261211014850.1964287-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the Draco PCI IDs now that the common Tx and Rx burst
paths handle the Draco extended headers.

Enable half-offload on Draco Rx queues so the hardware writes the
16-byte extension header expected by the Rx burst path.

Keep single-segment and multi-segment packet handling in the
existing unified burst functions.

Restrict software VLAN insertion and stripping to Leonis and
leave Draco VLAN offload capabilities disabled until hardware
VLAN support is implemented.

Fix Rx tail encoding by putting the wrap flag in bit 15 of the
16-bit tail value (bit 31 of the doorbell). ORing the flag into
bit 0 could change an even producer index into an odd one.

Use the same doorbell format for Leonis and Draco. In addition to
the initial Rx notification, issue one MMIO doorbell write after
each refill batch on both products.

Verified packet transmission and reception on Leonis hardware with
the new Tx doorbell encoding and Rx refill notifications.

Use the reserved 32-byte Tx header slot stride for the software
header pointer and the descriptor DMA address to avoid overlapping
Leonis VLAN fallback headers. Check at compile time that the Leonis
fallback header fits in the slot.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c         |  9 ++--
 drivers/net/nbl/nbl_ethdev.c              |  9 ++++
 drivers/net/nbl/nbl_hw/nbl_txrx.c         | 51 +++++++++++++++++------
 drivers/net/nbl/nbl_include/nbl_include.h |  1 +
 4 files changed, 54 insertions(+), 16 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index cafe9cc8ba..55c879ed92 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -81,7 +81,8 @@ static int nbl_dev_txrx_start(struct rte_eth_dev *eth_dev)
 		param.local_queue_id = i + ring_mgt->queue_offset;
 		param.intr_en = 0;
 		param.intr_mask = 0;
-		param.half_offload_en = 0;
+		/* Enable the 16-byte Rx extension header on Draco. */
+		param.half_offload_en = adapter->caps.product_type == NBL_DRACO_TYPE;
 		param.extend_header = 1;
 		param.split = 0;
 		param.rxcsum = 1;
@@ -448,14 +449,14 @@ int nbl_dev_infos_get(struct rte_eth_dev *eth_dev, struct rte_eth_dev_info *dev_
 	dev_info->flow_type_rss_offloads = NBL_RSS_OFFLOAD_TYPE;
 	dev_info->hash_key_size = NBL_EPRO_RSS_SK_SIZE;
 	dev_info->tx_desc_lim = (struct rte_eth_desc_lim) {
-		.nb_max = 32768,
+		.nb_max = NBL_MAX_QUEUE_DESC,
 		.nb_min = 128,
 		.nb_align = 1,
 		.nb_seg_max = 128,
 		.nb_mtu_seg_max = 128,
 	};
 	dev_info->rx_desc_lim = (struct rte_eth_desc_lim) {
-		.nb_max = 32768,
+		.nb_max = NBL_MAX_QUEUE_DESC,
 		.nb_min = 128,
 		.nb_align = 1,
 		.nb_seg_max = 128,
@@ -465,7 +466,7 @@ int nbl_dev_infos_get(struct rte_eth_dev *eth_dev, struct rte_eth_dev_info *dev_
 	dev_info->default_txportconf.nb_queues = ring_mgt->tx_ring_num;
 	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
 	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_SCATTER;
-	if (!common->is_vf) {
+	if (adapter->caps.product_type == NBL_LEONIS_TYPE && !common->is_vf) {
 		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_VLAN_INSERT;
 		dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_VLAN_STRIP;
 	}
diff --git a/drivers/net/nbl/nbl_ethdev.c b/drivers/net/nbl/nbl_ethdev.c
index 5a7d8266a4..f714fdccbe 100644
--- a/drivers/net/nbl/nbl_ethdev.c
+++ b/drivers/net/nbl/nbl_ethdev.c
@@ -133,6 +133,15 @@ static const struct rte_pci_id pci_id_nbl_map[] = {
 	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18120_BASE_T_OCP) },
 	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18120_LX_BASE_T_OCP) },
 	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18100_VF) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_LX) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_BASE_T) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_LX_BASE_T) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_OCP) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_LX_OCP) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_BASE_T_OCP) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_LX_BASE_T_OCP) },
+	{ RTE_PCI_DEVICE(NBL_VENDOR_ID, NBL_DEVICE_ID_M18305_VF) },
 	{ .vendor_id = 0, /* sentinel */ },
 };
 
diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index 3c30364e60..c027abedec 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -6,6 +6,20 @@
 #include "nbl_include.h"
 #include "nbl_txrx_ops.h"
 
+/* Doorbell bit 31 holds the wrap flag, leaving 15 bits for the tail index. */
+static_assert(NBL_MAX_QUEUE_DESC <= (1U << 15),
+	      "Queue size exceeds the doorbell tail field");
+
+static_assert(sizeof(struct nbl_tx_ehdr_leonis) + sizeof(struct rte_ether_hdr) +
+	      sizeof(struct rte_vlan_hdr) <= NBL_TX_HEADER_LEN,
+	      "VLAN fallback header exceeds Tx header slot size");
+
+static inline u32 nbl_res_txrx_notify_value(u16 qid, u16 next_to_use, u16 flags)
+{
+	return qid | ((u32)next_to_use << 16) |
+		((u32)!!(flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 31);
+}
+
 static int nbl_res_txrx_alloc_rings(void *priv, u16 tx_num, u16 rx_num, u16 queue_offset)
 {
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
@@ -465,11 +479,13 @@ static void nbl_res_txrx_update_rx_ring(void *priv, u16 index)
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
 	const struct nbl_hw_ops *hw_ops = NBL_RES_MGT_TO_HW_OPS(res_mgt);
 	struct nbl_res_rx_ring *rx_ring = NBL_RES_MGT_TO_RX_RING(res_mgt, index);
+	u16 tail_ptr;
+
+	tail_ptr = rx_ring->next_to_use |
+		   ((u16)!!(rx_ring->avail_used_flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 15);
 
 	hw_ops->update_tail_ptr(NBL_RES_MGT_TO_HW_PRIV(res_mgt),
-				 rx_ring->notify_qid,
-				 ((!!(rx_ring->avail_used_flags & NBL_PACKED_DESC_F_AVAIL_BIT)) |
-				 rx_ring->next_to_use));
+				 rx_ring->notify_qid, tail_ptr);
 }
 
 static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
@@ -507,6 +523,9 @@ static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
 		rx_desc->flags = flags;
 	}
 
+	rte_write32(nbl_res_txrx_notify_value(rxq->notify_qid, desc_index,
+					    rxq->avail_used_flags), rxq->notify);
+
 	rxq->vq_free_cnt -= fill_num;
 	rxq->next_to_use = desc_index;
 }
@@ -532,7 +551,7 @@ static u16
 nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u16 extend_set)
 {
 	struct nbl_res_tx_ring *txq;
-	union nbl_tx_extend_head *tx_region;
+	void *tx_region;
 	volatile struct nbl_packed_desc *tx_ring;
 	struct nbl_tx_entry *sw_ring;
 	volatile struct nbl_packed_desc *tx_desc, *head_desc;
@@ -540,6 +559,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 	struct rte_mbuf *tx_pkt;
 	union nbl_tx_extend_head *u;
 	rte_iova_t net_hdr_mem;
+	size_t hdr_offset;
 	uint64_t dma_addr;
 	u16 nb_xmit_pkts;
 	u16 desc_index, head_index, head_flags;
@@ -549,6 +569,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 	u16 required_headroom;
 	u16 tx_extend_len;
 	u16 addr_offset;
+	u32 notify_val;
 
 	txq = tx_queue;
 	tx_ring = txq->desc;
@@ -562,13 +583,16 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 		nbl_tx_free_bufs(txq);
 
 	for (nb_xmit_pkts = 0; nb_xmit_pkts < nb_pkts; nb_xmit_pkts++) {
+		hdr_offset = (size_t)desc_index * NBL_TX_HEADER_LEN;
+
 		required_headroom = txq->exthdr_len;
 		tx_extend_len = txq->exthdr_len;
 		addr_offset = 0;
 
 		tx_pkt = *tx_pkts++;
 
-		if (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN) {
+		if (txq->product == NBL_LEONIS_TYPE &&
+		    (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN)) {
 			required_headroom += sizeof(struct rte_vlan_hdr);
 			/* extend_hdr + ether_hdr + vlan_hdr */
 			tx_extend_len = required_headroom + sizeof(struct rte_ether_hdr);
@@ -583,14 +607,15 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 						    -required_headroom);
 		} else {
 			can_push = 0;
-			u = (union nbl_tx_extend_head *)(&tx_region[desc_index]);
+			u = RTE_PTR_ADD(tx_region, hdr_offset);
 		}
 
-		if (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN) {
+		if (txq->product == NBL_LEONIS_TYPE &&
+		    (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN)) {
 			if (likely(can_push)) {
 				if (rte_vlan_insert(&tx_pkt)) {
 					can_push = 0;
-					u = (union nbl_tx_extend_head *)(&tx_region[desc_index]);
+					u = RTE_PTR_ADD(tx_region, hdr_offset);
 				}
 			}
 			if (unlikely(!can_push)) {
@@ -627,8 +652,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 			head_flags |= NBL_VRING_DESC_F_NEXT;
 			txe->mbuf = NULL;
 			/* padding */
-			head_desc->addr = net_hdr_mem +
-					RTE_PTR_DIFF(&tx_region[desc_index], tx_region);
+			head_desc->addr = net_hdr_mem + hdr_offset;
 			head_desc->len = tx_extend_len;
 			txe->first_id = head_index;
 			desc_index++;
@@ -677,7 +701,9 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 
 exit:
 	/* kick hw_notify_addr */
-	rte_write32(txq->notify_qid, txq->notify);
+	notify_val = nbl_res_txrx_notify_value(txq->notify_qid, txq->next_to_use,
+					      txq->avail_used_flags);
+	rte_write32(notify_val, txq->notify);
 	txq->txq_stats.tx_packets += nb_xmit_pkts;
 	return nb_xmit_pkts;
 }
@@ -754,7 +780,8 @@ nbl_res_txrx_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
 		if (--num_sg)
 			continue;
 
-		if (rxq->eth_dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP)
+		if (rxq->product == NBL_LEONIS_TYPE &&
+		    (rxq->eth_dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP))
 			rte_vlan_strip(rx_mbuf);
 
 		if (drop) {
diff --git a/drivers/net/nbl/nbl_include/nbl_include.h b/drivers/net/nbl/nbl_include/nbl_include.h
index 0203e435e4..fbf200a559 100644
--- a/drivers/net/nbl/nbl_include/nbl_include.h
+++ b/drivers/net/nbl/nbl_include/nbl_include.h
@@ -60,6 +60,7 @@ typedef int8_t s8;
 #define NBL_NAME(x)				x
 #define BIT(a)					(1 << (a))
 #define NBL_SAFE_THREADS_WAIT_TIME		(20)
+#define NBL_MAX_QUEUE_DESC			32768
 
 enum {
 	NBL_VSI_DATA = 0,	/* default vsi in kernel or independent dpdk */
-- 
2.53.0


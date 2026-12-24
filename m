Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F27606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:24:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 47E98402D8;
	Thu, 24 Dec 2026 03:23:11 +0100 (CET)
Received: from out28-4.mail.aliyun.com (out28-4.mail.aliyun.com [115.124.28.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 1CC60402A4
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:23:04 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.0743627|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00318454-4.79787e-05-0.996768;
 FP=13863048367939858166|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033032106048; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUxB0Wx_1798078980; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUxB0Wx_1798078980 cluster:ay29) by smtp.aliyun-inc.com;
 Thu, 24 Dec 2026 10:23:01 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v8 09/11] net/nbl: support draco Tx and Rx burst
Date: Thu, 24 Dec 2026 10:22:42 +0800
Message-ID: <20261224022246.2272959-10-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022246.2272959-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261224022246.2272959-1-dimon.zhao@nebula-matrix.com>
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

Draco uses the producer index and wrap flag in the shared Tx
doorbell format and the notifications after each Rx refill batch.

Tested Tx and Rx with 1024 descriptors on physical Draco hardware,
covering PFs in coexistence mode and VFs in standalone mode.

Check at compile time that the Leonis VLAN fallback header fits
in the reserved Tx header slot.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c |  5 +++--
 drivers/net/nbl/nbl_ethdev.c      |  9 +++++++++
 drivers/net/nbl/nbl_hw/nbl_txrx.c | 13 ++++++++++---
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 541edf6282..a57727f3d6 100644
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
index 703c89e9e0..fa46f9419b 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -10,6 +10,10 @@
 static_assert(NBL_MAX_QUEUE_DESC <= (1U << 15),
 	      "Queue size exceeds the doorbell tail field");
 
+static_assert(sizeof(struct nbl_tx_ehdr_leonis) + sizeof(struct rte_ether_hdr) +
+	      sizeof(struct rte_vlan_hdr) <= NBL_TX_HEADER_LEN,
+	      "VLAN fallback header exceeds Tx header slot size");
+
 static inline u32 nbl_res_txrx_notify_value(u16 qid, u16 next_to_use, u16 flags)
 {
 	return rte_cpu_to_le_32(qid | ((u32)next_to_use << 16) |
@@ -583,7 +587,8 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 
 		tx_pkt = *tx_pkts++;
 
-		if (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN) {
+		if (txq->product == NBL_LEONIS_TYPE &&
+		    (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN)) {
 			required_headroom += sizeof(struct rte_vlan_hdr);
 			/* extend_hdr + ether_hdr + vlan_hdr */
 			tx_extend_len = required_headroom + sizeof(struct rte_ether_hdr);
@@ -601,7 +606,8 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 			u = RTE_PTR_ADD(tx_region, hdr_offset);
 		}
 
-		if (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN) {
+		if (txq->product == NBL_LEONIS_TYPE &&
+		    (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN)) {
 			if (likely(can_push)) {
 				if (rte_vlan_insert(&tx_pkt)) {
 					can_push = 0;
@@ -771,7 +777,8 @@ nbl_res_txrx_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
 		if (--num_sg)
 			continue;
 
-		if (rxq->eth_dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP)
+		if (rxq->product == NBL_LEONIS_TYPE &&
+		    (rxq->eth_dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP))
 			rte_vlan_strip(rx_mbuf);
 
 		if (drop) {
-- 
2.53.0


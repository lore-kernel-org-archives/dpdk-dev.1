Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF8B606A33C
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:23:12 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 17E2B4028B;
	Thu, 24 Dec 2026 03:23:04 +0100 (CET)
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com
 [115.124.28.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 32E654024D
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:23:00 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07439664|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.107909-0.00223562-0.889855;
 FP=17370364094085334287|2|2|2|0|-1|-1|-1;
 HT=maildocker-contentspam033071069091; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUxB0Su_1798078976; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUxB0Su_1798078976 cluster:ay29) by smtp.aliyun-inc.com;
 Thu, 24 Dec 2026 10:22:57 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v8 01/11] net/nbl: publish producer index in doorbells
Date: Thu, 24 Dec 2026 10:22:34 +0800
Message-ID: <20261224022246.2272959-2-dimon.zhao@nebula-matrix.com>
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

Include the producer index and wrap flag in Tx doorbells and notify
hardware after each Rx refill batch. Ring the Tx doorbell only when
the burst publishes at least one packet.
Use the same encoder for initial Rx, Rx refill and Tx doorbells.
Convert the encoded value to little endian before each MMIO write.

Prepare the shared datapath for Draco, which requires these producer
updates. Leonis uses the Tx queue ID and ignores the added tail and
wrap fields and the Rx refill doorbells. It continues to discover
refilled Rx descriptors through its existing mechanism.

Check that the advertised descriptor limit fits the 15-bit index
field.

Verified the Tx doorbell format and Rx refill notifications on
physical Leonis hardware.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c             |  4 +--
 drivers/net/nbl/nbl_hw/nbl_hw.h               |  1 -
 .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c | 13 --------
 drivers/net/nbl/nbl_hw/nbl_txrx.c             | 32 +++++++++++++------
 drivers/net/nbl/nbl_include/nbl_def_hw.h      |  1 -
 drivers/net/nbl/nbl_include/nbl_include.h     |  1 +
 6 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index d28eea082f..a61b901eb9 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -448,14 +448,14 @@ int nbl_dev_infos_get(struct rte_eth_dev *eth_dev, struct rte_eth_dev_info *dev_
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
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw.h b/drivers/net/nbl/nbl_hw/nbl_hw.h
index 03500a0d07..ab6aac6bf7 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw.h
+++ b/drivers/net/nbl/nbl_hw/nbl_hw.h
@@ -7,7 +7,6 @@
 
 #include "nbl_ethdev.h"
 
-#define NBL_NOTIFY_ADDR			(0x00000000)
 #define NBL_BYTES_IN_REG		(4)
 #define NBL_TAIL_PTR_OFT		(16)
 #define NBL_LO_DWORD(x)			((u32)((x) & 0xFFFFFFFF))
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
index 69cbc38584..019599299b 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
@@ -4,13 +4,6 @@
 
 #include "nbl_hw_leonis_snic.h"
 
-static inline void nbl_wr32(void *priv, u64 reg, u32 value)
-{
-	struct nbl_hw_mgt *hw_mgt = (struct nbl_hw_mgt *)priv;
-
-	rte_write32(rte_cpu_to_le_32(value), ((hw_mgt)->hw_addr + (reg)));
-}
-
 static inline u32 nbl_mbx_rd32(struct nbl_hw_mgt *hw_mgt, u64 reg)
 {
 	return rte_le_to_cpu_32(rte_read32(hw_mgt->mailbox_bar_hw_addr + reg));
@@ -51,11 +44,6 @@ static void nbl_hw_write_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
 	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
 }
 
-static void nbl_hw_update_tail_ptr(void *priv, u16 notify_qid, u16 tail_ptr)
-{
-	nbl_wr32(priv, NBL_NOTIFY_ADDR, ((u32)tail_ptr << NBL_TAIL_PTR_OFT | (u32)notify_qid));
-}
-
 static u8 *nbl_hw_get_tail_ptr(void *priv)
 {
 	struct nbl_hw_mgt *hw_mgt = (struct nbl_hw_mgt *)priv;
@@ -143,7 +131,6 @@ static void nbl_hw_update_mailbox_queue_tail_ptr(void *priv, u16 tail_ptr, u8 tx
 }
 
 const struct nbl_hw_ops nbl_hw_ops = {
-	.update_tail_ptr		= nbl_hw_update_tail_ptr,
 	.get_tail_ptr			= nbl_hw_get_tail_ptr,
 
 	/* mailbox */
diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index c488bb7052..d923c30b9a 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -6,6 +6,16 @@
 #include "nbl_include.h"
 #include "nbl_txrx_ops.h"
 
+/* Doorbell bit 31 holds the wrap flag, leaving 15 bits for the tail index. */
+static_assert(NBL_MAX_QUEUE_DESC <= (1U << 15),
+	      "Queue size exceeds the doorbell tail field");
+
+static inline u32 nbl_res_txrx_notify_value(u16 qid, u16 next_to_use, u16 flags)
+{
+	return rte_cpu_to_le_32(qid | ((u32)next_to_use << 16) |
+				((u32)!!(flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 31));
+}
+
 static int nbl_res_txrx_alloc_rings(void *priv, u16 tx_num, u16 rx_num, u16 queue_offset)
 {
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
@@ -443,15 +453,12 @@ static int nbl_res_alloc_rx_bufs(void *priv, u16 queue_idx)
 static void nbl_res_txrx_update_rx_ring(void *priv, u16 index)
 {
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
-	const struct nbl_hw_ops *hw_ops = NBL_RES_MGT_TO_HW_OPS(res_mgt);
 	struct nbl_res_rx_ring *rx_ring = NBL_RES_MGT_TO_RX_RING(res_mgt, index);
-	u16 tail_ptr;
-
-	tail_ptr = rx_ring->next_to_use |
-		   ((u16)!!(rx_ring->avail_used_flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 15);
+	u32 notify_val;
 
-	hw_ops->update_tail_ptr(NBL_RES_MGT_TO_HW_PRIV(res_mgt),
-				 rx_ring->notify_qid, tail_ptr);
+	notify_val = nbl_res_txrx_notify_value(rx_ring->notify_qid, rx_ring->next_to_use,
+					       rx_ring->avail_used_flags);
+	rte_write32(notify_val, rx_ring->notify);
 }
 
 static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
@@ -489,6 +496,9 @@ static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
 		rx_desc->flags = flags;
 	}
 
+	rte_write32(nbl_res_txrx_notify_value(rxq->notify_qid, desc_index,
+					    rxq->avail_used_flags), rxq->notify);
+
 	rxq->vq_free_cnt -= fill_num;
 	rxq->next_to_use = desc_index;
 }
@@ -531,6 +541,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 	u16 required_headroom;
 	u16 tx_extend_len;
 	u16 addr_offset;
+	u32 notify_val;
 
 	txq = tx_queue;
 	tx_ring = txq->desc;
@@ -659,8 +670,11 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 	}
 
 exit:
-	/* kick hw_notify_addr */
-	rte_write32(txq->notify_qid, txq->notify);
+	if (likely(nb_xmit_pkts)) {
+		notify_val = nbl_res_txrx_notify_value(txq->notify_qid, txq->next_to_use,
+						      txq->avail_used_flags);
+		rte_write32(notify_val, txq->notify);
+	}
 	txq->txq_stats.tx_packets += nb_xmit_pkts;
 	return nb_xmit_pkts;
 }
diff --git a/drivers/net/nbl/nbl_include/nbl_def_hw.h b/drivers/net/nbl/nbl_include/nbl_def_hw.h
index 285ca98570..0d1b3a67a6 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_hw.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_hw.h
@@ -12,7 +12,6 @@
 
 struct nbl_hw_ops {
 	/* queue */
-	void (*update_tail_ptr)(void *priv, u16 notify_qid, u16 tail_ptr);
 	u8 *(*get_tail_ptr)(void *priv);
 
 	/* mailbox */
diff --git a/drivers/net/nbl/nbl_include/nbl_include.h b/drivers/net/nbl/nbl_include/nbl_include.h
index ba99b9f8e7..fbe2d60146 100644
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


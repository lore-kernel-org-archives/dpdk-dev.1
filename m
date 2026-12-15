Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942BE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:50:36 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4424A401CB;
	Tue, 15 Dec 2026 04:50:21 +0100 (CET)
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com
 [115.124.28.77])
 by mails.dpdk.org (Postfix) with ESMTPS id DB23440193
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:50:18 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07440329|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0357519-0.00088182-0.963366;
 FP=8432830033527572131|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033037028158;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=4; RT=4; SR=0;
 TI=SMTPD_---.kO82qXz_1797306612; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kO82qXz_1797306612 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 11:50:13 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 2/2] net/nbl: update Leonis Tx and Rx doorbell notifications
Date: Tue, 15 Dec 2026 11:50:01 +0800
Message-ID: <20261215035002.930103-3-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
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

Include the producer index and wrap flag in the Tx doorbell along
with the queue ID. Issue one Rx doorbell write after each descriptor
refill batch to publish the updated producer index and wrap flag.

Tie the advertised descriptor limit to the 15-bit doorbell index
field with a compile-time check.

Verified packet transmission and reception on Leonis hardware with
the new Tx doorbell encoding and Rx refill notifications.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c         |  4 ++--
 drivers/net/nbl/nbl_hw/nbl_txrx.c         | 18 +++++++++++++++++-
 drivers/net/nbl/nbl_include/nbl_include.h |  1 +
 3 files changed, 20 insertions(+), 3 deletions(-)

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
diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index 34e62fbb68..0aac3ceaaa 100644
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
+	return qid | ((u32)next_to_use << 16) |
+		((u32)!!(flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 31);
+}
+
 static int nbl_res_txrx_alloc_rings(void *priv, u16 tx_num, u16 rx_num, u16 queue_offset)
 {
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
@@ -487,6 +497,9 @@ static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
 		rx_desc->flags = flags;
 	}
 
+	rte_write32(nbl_res_txrx_notify_value(rxq->notify_qid, desc_index,
+					    rxq->avail_used_flags), rxq->notify);
+
 	rxq->vq_free_cnt -= fill_num;
 	rxq->next_to_use = desc_index;
 }
@@ -529,6 +542,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 	u16 required_headroom;
 	u16 tx_extend_len;
 	u16 addr_offset;
+	u32 notify_val;
 
 	txq = tx_queue;
 	tx_ring = txq->desc;
@@ -658,7 +672,9 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 
 exit:
 	/* kick hw_notify_addr */
-	rte_write32(txq->notify_qid, txq->notify);
+	notify_val = nbl_res_txrx_notify_value(txq->notify_qid, txq->next_to_use,
+					      txq->avail_used_flags);
+	rte_write32(notify_val, txq->notify);
 	txq->txq_stats.tx_packets += nb_xmit_pkts;
 	return nb_xmit_pkts;
 }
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE5F606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:51:27 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 64FD3402ED;
	Wed,  2 Dec 2026 03:51:20 +0100 (CET)
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com
 [115.124.28.100])
 by mails.dpdk.org (Postfix) with ESMTPS id D767B402DB;
 Wed,  2 Dec 2026 03:51:17 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436509|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.00326444-3.53499e-05-0.9967;
 FP=17255385414323242568|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037071049; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=5; RT=5; SR=0; TI=SMTPD_---.kEfSuQJ_1796179873; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kEfSuQJ_1796179873 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 02 Dec 2026 10:51:13 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>, stable@dpdk.org,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 1/1] net/nbl: fix Tx VLAN fallback header overlap
Date: Wed,  2 Dec 2026 10:50:50 +0800
Message-ID: <20261202025050.3738018-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202025050.3738018-1-dimon.zhao@nebula-matrix.com>
References: <20261202025050.3738018-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tx fallback uses the extended header size as the slot stride.
On Leonis this is 12 bytes, but the VLAN fallback writes a 30-byte
header. A single-segment fallback packet consumes two descriptors,
so consecutive headers start 24 bytes apart. The second header
overwrites the first packet's EtherType and VLAN fields.

Use the reserved 32-byte NBL_TX_HEADER_LEN stride for both the
software header pointer and the descriptor DMA address.

Fixes: 9d7757dce874 ("net/nbl: simulate VLAN offload")
Cc: stable@dpdk.org
Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_txrx.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index 7beae85..34e62fb 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -512,7 +512,7 @@ static u16
 nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u16 extend_set)
 {
 	struct nbl_res_tx_ring *txq;
-	union nbl_tx_extend_head *tx_region;
+	void *tx_region;
 	volatile struct nbl_packed_desc *tx_ring;
 	struct nbl_tx_entry *sw_ring;
 	volatile struct nbl_packed_desc *tx_desc, *head_desc;
@@ -542,6 +542,8 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 		nbl_tx_free_bufs(txq);
 
 	for (nb_xmit_pkts = 0; nb_xmit_pkts < nb_pkts; nb_xmit_pkts++) {
+		size_t hdr_offset = (size_t)desc_index * NBL_TX_HEADER_LEN;
+
 		required_headroom = txq->exthdr_len;
 		tx_extend_len = txq->exthdr_len;
 		addr_offset = 0;
@@ -563,14 +565,14 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 						    -required_headroom);
 		} else {
 			can_push = 0;
-			u = (union nbl_tx_extend_head *)(&tx_region[desc_index]);
+			u = RTE_PTR_ADD(tx_region, hdr_offset);
 		}
 
 		if (tx_pkt->ol_flags & RTE_MBUF_F_TX_VLAN) {
 			if (likely(can_push)) {
 				if (rte_vlan_insert(&tx_pkt)) {
 					can_push = 0;
-					u = (union nbl_tx_extend_head *)(&tx_region[desc_index]);
+					u = RTE_PTR_ADD(tx_region, hdr_offset);
 				}
 			}
 			if (unlikely(!can_push)) {
@@ -607,8 +609,7 @@ nbl_res_txrx_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts, u
 			head_flags |= NBL_VRING_DESC_F_NEXT;
 			txe->mbuf = NULL;
 			/* padding */
-			head_desc->addr = net_hdr_mem +
-					RTE_PTR_DIFF(&tx_region[desc_index], tx_region);
+			head_desc->addr = net_hdr_mem + hdr_offset;
 			head_desc->len = tx_extend_len;
 			txe->first_id = head_index;
 			desc_index++;
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A0B606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:10 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1989A40653;
	Sat, 19 Dec 2026 11:22:06 +0100 (CET)
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by mails.dpdk.org (Postfix) with ESMTPS id 807BB402EA
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:04 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675715t161955dd
X-QQ-Originating-IP: qD86QImcg2dOmrHF/ddE0hyPdfA595FO7L8M89Ibai0=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4990088007327764576
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 09/26] net/rnpgbe: add basic Rx and Tx datapaths
Date: Sat, 19 Dec 2026 18:21:12 +0800
Message-ID: <E1AAE330748ED4DE+20261219102129.927297-10-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NsKw77UaNFtDFBqneqXiLhn3vUvNBVx5pfgI7KyDy+97Fzshyw7S0B+Q
 KmgZ8tTHKcagAedg6bOOxLYoaTBkwgoECcHNjNlgn+aKcNNXjIqpu/y+0wCev7YgFR7NSxa
 Hr5LaHKJ13e9OvarU0h4QUXNrdckGIm1qXumLRCfIfgT2Vb9TpIeOUnQiHU5jsv1LE0KBA6
 /pcSmxjLXX/jaWKa2jkuTr5f5mr+kaxdTGVrs9aubsClXspiECMYBNDzAPFhh17oZxq1IvX
 WSGLdgyTvCQCqadMlVD3oaXa++nGrGHRktZDy1tP+68OljCiDoZobphaNBgv60JUrK5k+sv
 JJNiuQequ6pAT+zy49ArUqiR0rbuL1d3Bvo1UkMBj55CynsFjs2mCub1i8QbdpRGU4tKr0y
 g+CNDaJj0YsZUdKO6+LicpBfPvDN5Bjzckhw2tGkfVRG6aNMROsEqfif43EigQc901BMQAY
 n5GTMKJWmDYQUC2FgkMLQAL/CkQpHr6A9/EFz2EAlXkxNDAK154l6XQEHynBTy9WM97bVg/
 wDYtSoagQb+Lh8I/gk+OzETRIZ1fdavFfVzdUV1GhkLA5VbrZ8DZXOEirsa3Ytc/ew6tSbq
 UoDTJHJ3hx9m4Ks8/bL3aT0HWcV2epeV0IO4mTG/RWWolsD6OyHQ3tUVzszwoJ0GRfApX/F
 uFIPMp9pscrYirYmhKuQu+4ulvle6Ni2N7r9cLFbPdDAcaQDuEiJJNW68bO0pqY9DFdF3PS
 1tggtZenJlOFNybijFCofSS1BLr6q1TAxbxFYxmZ2Zvu9j3pBcgLZu9TFv5muMOawuOz7Ir
 Bk21moLnMoQ9i+yE8nWjg+3Rkz/F3rOkb435Lxu8r6yHg+S3YyiwnXcrNy4BSH6KRwo9bvd
 OgqWIgPtGiCPI698YKVmPblhDyxk2rs//ub/vxK1Qw6Dvpl+o5+FRLZniYDFWTTYQiqWKwf
 UlS+ccpGVOobPNreRX3FElxNWAJGVNHZ72uw5ov4qKIs0NAuiq2CfDQLqWFtkxJjQKIh4i2
 AmDYgBSpdtR+O1FwOPcpHRizx6BvHK6szZgpnA0J7XGI9QlMN7ZFh/Qbt0h5i3XLhQmSljK
 x6Yt0biB8NU
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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

Implement packet reception and transmission using DMA descriptor
rings.

Replenish Rx descriptors as packets are received and batch Rx tail
updates according to the configured threshold.

Reclaim completed Tx descriptors when the free descriptor count
falls below the cleanup threshold or is insufficient for the next
packet.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/rnpgbe_rxtx.c | 196 +++++++++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h |   4 +
 2 files changed, 200 insertions(+)

diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index 3d3083685b..ed36135ded 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -593,3 +593,199 @@ rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq)
 
 	return rnpgbe_stop_rings(NULL, 0, &queue, 1, false);
 }
+
+static uint16_t
+rnpgbe_tx_clean(struct rnpgbe_tx_queue *txq)
+{
+	uint16_t cleaned = 0;
+	uint16_t index;
+	uint16_t last;
+	uint16_t used;
+
+	while (txq->nb_free != txq->nb_desc - 1) {
+		index = txq->next_to_clean;
+		last = txq->last_desc[index];
+		if ((rte_le_to_cpu_16(txq->descs[last].cmd) & RNPGBE_DESC_DONE) == 0)
+			break;
+		used = (uint16_t)((last - index + txq->nb_desc) &
+			(txq->nb_desc - 1));
+		used++;
+		rte_pktmbuf_free(txq->sw_ring[last]);
+		txq->sw_ring[last] = NULL;
+		txq->last_desc[index] = 0;
+		txq->next_to_clean = (last + 1) & (txq->nb_desc - 1);
+		txq->nb_free += used;
+		cleaned++;
+	}
+
+	return cleaned;
+}
+
+uint16_t
+rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
+{
+	struct rnpgbe_rx_queue *rxq = queue;
+	volatile struct rnpgbe_rx_desc *desc;
+	struct rte_mbuf *mbuf;
+	struct rte_mbuf *replacement;
+	rte_iova_t iova;
+	uint32_t status;
+	uint16_t count = 0;
+	uint16_t index;
+	uint16_t length;
+	uint16_t processed = 0;
+
+	if (!rxq->started || rxq->stopping)
+		return 0;
+	while (count < nb_pkts) {
+		index = rxq->next_to_clean;
+		desc = &rxq->descs[index];
+		status = rte_le_to_cpu_32(desc->write.vlan_cmd);
+		if ((status & RNPGBE_RX_DESC_DONE) == 0)
+			break;
+		/* Observe descriptor contents after the device completion write. */
+		rte_io_rmb();
+
+		replacement = rte_pktmbuf_alloc(rxq->mb_pool);
+		if (replacement == NULL) {
+			rnpgbe_count(&rxq->alloc_failed, 1);
+			break;
+		}
+		iova = rte_mbuf_data_iova_default(replacement);
+		if (!rnpgbe_dma_addr_valid(iova, rte_pktmbuf_tailroom(replacement))) {
+			rte_pktmbuf_free(replacement);
+			rnpgbe_count(&rxq->errors, 1);
+			break;
+		}
+		mbuf = rxq->sw_ring[index];
+		rxq->sw_ring[index] = replacement;
+		desc->write.vlan_cmd = 0;
+		desc->read.pkt_addr = rte_cpu_to_le_64(rnpgbe_dma_addr(rxq->hw, iova));
+		length = rte_le_to_cpu_32(desc->write.len_cmd) & UINT16_MAX;
+		/* A damaged packet can span several bursts and wrap the ring. */
+		if (rxq->discard_until_eop) {
+			rxq->discard_until_eop = (status & RNPGBE_RX_DESC_EOP) == 0;
+			rte_pktmbuf_free(mbuf);
+			goto next;
+		}
+		if (length == 0 || length > rte_pktmbuf_tailroom(mbuf)) {
+			rte_pktmbuf_free(mbuf);
+			goto drop_packet;
+		}
+		rte_pktmbuf_reset(mbuf);
+		mbuf->data_len = length;
+		mbuf->next = NULL;
+		if (rxq->partial_first == NULL) {
+			rxq->partial_first = mbuf;
+			rxq->partial_last = mbuf;
+			rxq->partial_segs = 1;
+		} else {
+			rxq->partial_last->next = mbuf;
+			rxq->partial_last = mbuf;
+			rxq->partial_segs++;
+		}
+		if (rxq->partial_segs > RNPGBE_RX_MAX_SEGS)
+			goto drop_packet;
+		rxq->partial_first->pkt_len += length;
+		if ((status & RNPGBE_RX_DESC_EOP) == 0)
+			goto next;
+		rxq->partial_first->nb_segs = rxq->partial_segs;
+		rxq->partial_first->port = rxq->port_id;
+		rx_pkts[count++] = rxq->partial_first;
+		rnpgbe_count(&rxq->packets, 1);
+		rnpgbe_count(&rxq->bytes, rxq->partial_first->pkt_len);
+		rxq->partial_first = NULL;
+		rxq->partial_last = NULL;
+		rxq->partial_segs = 0;
+		goto next;
+drop_packet:
+		rxq->discard_until_eop = (status & RNPGBE_RX_DESC_EOP) == 0;
+		rte_pktmbuf_free(rxq->partial_first);
+		rxq->partial_first = NULL;
+		rxq->partial_last = NULL;
+		rxq->partial_segs = 0;
+		rnpgbe_count(&rxq->errors, 1);
+next:
+		rxq->next_to_clean = (index + 1) & (rxq->nb_desc - 1);
+		processed++;
+	}
+	rxq->nb_rx_hold += processed;
+	if (rxq->nb_rx_hold >= rxq->free_thresh) {
+		rxq->nb_rx_hold = 0;
+		rte_io_wmb();
+		rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_TAIL(rxq->queue_id),
+			(rxq->next_to_clean - 1) & (rxq->nb_desc - 1));
+	}
+
+	return count;
+}
+
+uint16_t
+rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
+{
+	struct rnpgbe_tx_queue *txq = queue;
+	struct rte_mbuf *mbuf;
+	struct rte_mbuf *segment;
+	rte_iova_t iova;
+	uint16_t count = 0;
+	uint16_t index;
+	uint16_t last;
+	uint16_t segs;
+	uint16_t used;
+
+	if (!txq->started || txq->stopping)
+		return 0;
+	if (txq->nb_free < txq->free_thresh)
+		rnpgbe_tx_clean(txq);
+	while (count < nb_pkts && txq->nb_free != 0) {
+		mbuf = tx_pkts[count];
+		segs = mbuf->nb_segs;
+		if (segs == 0 || segs > RNPGBE_TX_MAX_SEGS)
+			break;
+		/* A packet can need more descriptors than the cleanup threshold. */
+		if (unlikely(segs > txq->nb_free)) {
+			rnpgbe_tx_clean(txq);
+			if (segs > txq->nb_free)
+				break;
+		}
+		index = txq->next_to_use;
+		segment = mbuf;
+		for (used = 0; used < segs; used++) {
+			if (segment == NULL || segment->data_len == 0)
+				goto invalid_packet;
+			iova = rte_mbuf_data_iova(segment);
+			if (!rnpgbe_dma_addr_valid(iova, segment->data_len))
+				goto invalid_packet;
+			txq->descs[index].pkt_addr =
+				rte_cpu_to_le_64(rnpgbe_dma_addr(txq->hw, iova));
+			txq->descs[index].buf_len = rte_cpu_to_le_16(segment->data_len);
+			txq->descs[index].header_len = 0;
+			txq->descs[index].vlan_tci = 0;
+			txq->descs[index].cmd = 0;
+			index = (index + 1) & (txq->nb_desc - 1);
+			segment = segment->next;
+		}
+		if (segment != NULL)
+			goto invalid_packet;
+		last = (index - 1) & (txq->nb_desc - 1);
+		txq->descs[last].cmd = rte_cpu_to_le_16(RNPGBE_DESC_EOP | RNPGBE_DESC_RS);
+		txq->sw_ring[last] = mbuf;
+		txq->last_desc[txq->next_to_use] = last;
+		txq->next_to_use = index;
+		txq->nb_free -= segs;
+		rnpgbe_count(&txq->packets, 1);
+		rnpgbe_count(&txq->bytes, mbuf->pkt_len);
+		count++;
+		continue;
+invalid_packet:
+		rnpgbe_count(&txq->errors, 1);
+		break;
+	}
+	if (count != 0) {
+		rte_io_wmb();
+		rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_TAIL(txq->queue_id),
+			txq->next_to_use);
+	}
+
+	return count;
+}
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index 16a0c66fa9..591ff29e51 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -128,5 +128,9 @@ int rnpgbe_rx_queue_start(struct rnpgbe_rx_queue *rxq);
 int rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq);
 int rnpgbe_rx_queue_stop(struct rnpgbe_rx_queue *rxq);
 int rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq);
+uint16_t rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts,
+		uint16_t nb_pkts);
+uint16_t rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts,
+		uint16_t nb_pkts);
 
 #endif /* _RNPGBE_RXTX_H_ */
-- 
2.43.0


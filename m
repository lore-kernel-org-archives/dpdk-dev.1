Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB67606A684
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:01 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 48CBB40A7F;
	Sat, 19 Dec 2026 11:22:03 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id 212DD40A77
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:58 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675713t2aee389b
X-QQ-Originating-IP: rW+CsAdMPzLpFOOobzQ2OZuls0j+5L2DTM6/ozWuMB4=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16948918533302804385
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 08/26] net/rnpgbe: add Rx and Tx queue management
Date: Sat, 19 Dec 2026 18:21:11 +0800
Message-ID: <686AA0046755ADB0+20261219102129.927297-9-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: ORKp4oz66c+QWAm0l+hJF9WpXTUt4WgtHm5qAoGG2ozbJM93didTBjNn
 UIE1XiYt84DGz7170+04/7VW25BKMf1HM0+0rbjsmAqpjoPxtxcTCdx5LoZZw7ahtc0YXph
 RNqOlJVds75xEncftZMuNT6KIR0OJENsk4Zh+fwruUMQEF8WNAL6Jc3enU6Tbm+t+plZVbz
 kksgayJSKln/E76ImlGHHeXlbwNYcYQi6C+JEJNIEengnApPc0gBGTws95rhoDLlejDQpb9
 XbVjulQ/8rlw/aT7Uwakra3/wlnE8TTp2nGm90CHGIBikd0XSvt8PGB30sa40deMYS+gQN7
 vAP5Cp6W08iP/GuX0qwCN60McRedkPLeVZ2daPLdFdGZgXS5IW0GH/XKOrnt+C31N037I9n
 3dzEpgcWrXFjguIjlbiGvNaNAPHU51A0iJ+CBsnjp6z03gfNkoEiriT5p6p4i5eUwYPoW0d
 fLc4/sHEKClmuQv5XpzTolOYLLTdqzdeImInrLO3b6iyfU2CdFHJXaxmcgPZVCgVm9LFp2Q
 VosHkeWLfeGvbxHQ8OmcYjSIYovUrPycFGxrRa/SPvr8DzC1nEtcRgr+Eu66mBVgVa55xMF
 J3v3Z/t1zSJQMurgaGuE3Ff51PE/luFp/kq7W1SPo9tg616cd9Nb9etWqYf084OFk249SSS
 8630MAqW9PMhrZcD+MbKyBzqb6Z6t4zv3V/IQsF1LtrRj6a6Hvf7D7a5mLPCq92vaWONQ9u
 VzEBDPVdPMD8rog8UWExk7NrH0f+gmVJU7oaVjYlBZG83dpywH1brnT0YXFSJmm3KFKuet9
 YUADahBb71Mb6juL8nnVkJoBg4dfeXaE6YVA32j71EPIfLuEXljzhcuZXrIFVoDZ6LOwWXf
 wEnKJG0KyNoNFzAMBCu4TXlRx2XMH19fXrpK143zsHxfSOepz9NFEPOAzmjD+qEvZ7mxpy7
 6E5MH/PO1wXC0+43bC6FIfP98ZUZ68xjJlSuBfokbVsZPEEatePVPoEhujBqqnNkxfj/r5Y
 dLXCp1NfMEBtcnFdlcLI04woMqgH6cK82YGHapA0BkWvuS1H5mD0KGE+pDawEGanJYAxXjc
 P8vU1Mm34FZpqdy/+y3ciYjgBbxgTy4NymV1ZDWkrKO
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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

Allocate descriptor rings and manage queue resources across
starts and stops.

Check outstanding Tx descriptors before stopping the ring,
as stopping it can reset the hardware head.

Check that DMA is idle before releasing buffers.
Preserve queue resources on timeout.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/rnpgbe_dma.h |  51 +++
 drivers/net/rnpgbe/base/rnpgbe_hw.c  |  15 +
 drivers/net/rnpgbe/base/rnpgbe_hw.h  |   1 +
 drivers/net/rnpgbe/meson.build       |   1 +
 drivers/net/rnpgbe/rnpgbe_rxtx.c     | 595 +++++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h     | 132 ++++++
 6 files changed, 795 insertions(+)
 create mode 100644 drivers/net/rnpgbe/rnpgbe_rxtx.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_rxtx.h

diff --git a/drivers/net/rnpgbe/base/rnpgbe_dma.h b/drivers/net/rnpgbe/base/rnpgbe_dma.h
index a62012f38d..966b69970e 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_dma.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_dma.h
@@ -6,6 +6,8 @@
 #define _RNPGBE_DMA_H_
 
 #include <stdint.h>
+
+#include <rte_io.h>
 #include <rte_memory.h>
 
 #include "rnpgbe_hw.h"
@@ -39,6 +41,31 @@ rnpgbe_dma_addr(const struct rnpgbe_hw *hw, rte_iova_t addr)
 	return addr | ((uint64_t)hw->pfvfnum << RNPGBE_DMA_ADDR_BITS);
 }
 
+/* Drain status offsets are relative to BAR2, without RNPGBE_DMA_BASE. */
+#define RNPGBE_DMA_STATUS             0x008
+#define RNPGBE_DMA_TX_IDLE            (UINT32_C(3) << 22)
+#define RNPGBE_DMA_RX_IDLE            (UINT32_C(3) << 20)
+#define RNPGBE_RX_AXI_STATUS          0x100
+#define RNPGBE_RX_AXI_OUTSTANDING     0x104
+#define RNPGBE_RX_CTRL_STATUS         0x110
+#define RNPGBE_RX_INPUT_FIFO          0x118
+#define RNPGBE_RX_OUTPUT_FIFO         0x120
+#define RNPGBE_TX_AXI_STATUS          0x138
+#define RNPGBE_TX_AXI_OUTSTANDING     0x13c
+#define RNPGBE_TX_CTRL_STATUS         0x148
+#define RNPGBE_TX_RESPONSE_FIFO       0x14c
+
+/* AXI state machine idle and response ID FIFO empty. */
+#define RNPGBE_AXI_STATUS_MASK        0x7f
+#define RNPGBE_AXI_IDLE               0x40
+#define RNPGBE_RX_CTRL_BUSY_MASK      0x3f
+/* Only queues 0 through 3 have individual FIFO indicators here. */
+#define RNPGBE_RX_DESC_FIFO_EMPTY     0xf40
+#define RNPGBE_RX_FIFO_EMPTY          0x0a
+#define RNPGBE_TX_CTRL_MASK           0x50001fff
+#define RNPGBE_TX_CTRL_IDLE           0x50001000
+#define RNPGBE_TX_RESPONSE_EMPTY      0x01
+
 #define RNPGBE_DMA_BASE               0x1000
 #define RNPGBE_DMA_CTRL               0x0004
 #define RNPGBE_DMA_SCATTER_MEM_SHIFT  16
@@ -66,4 +93,28 @@ rnpgbe_dma_addr(const struct rnpgbe_hw *hw, rte_iova_t addr)
 #define RNPGBE_DMA_TX_Q_TAIL(q)       (0x0070 + RNPGBE_DMA_QUEUE_STRIDE * (q))
 #define RNPGBE_DMA_TX_Q_FETCH_CTRL(q) (0x0074 + RNPGBE_DMA_QUEUE_STRIDE * (q))
 
+static inline uint32_t
+rnpgbe_dma_read(const struct rnpgbe_hw *hw, uint32_t offset)
+{
+	uint64_t reg = RNPGBE_DMA_BASE + (uint64_t)offset;
+
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		reg > hw->bar2_len - sizeof(uint32_t))
+		return 0;
+
+	return rte_read32(hw->bar2 + reg);
+}
+
+static inline void
+rnpgbe_dma_write(const struct rnpgbe_hw *hw, uint32_t offset, uint32_t value)
+{
+	uint64_t reg = RNPGBE_DMA_BASE + (uint64_t)offset;
+
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		reg > hw->bar2_len - sizeof(uint32_t))
+		return;
+
+	rte_write32(value, hw->bar2 + reg);
+}
+
 #endif /* _RNPGBE_DMA_H_ */
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index ec92cb2fee..23e4865777 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -13,6 +13,7 @@
 #include "rnpgbe_hw.h"
 #include "rnpgbe_mbx.h"
 
+#define RNPGBE_EXCEPTION_DROP_REG		0x10470
 #define RNPGBE_ETH_BASE				0x10000
 #define RNPGBE_ETH_BYPASS			0x8000
 #define RNPGBE_HOST_FILTER			0x800c
@@ -45,6 +46,20 @@ rnpgbe_hw_init(struct rnpgbe_hw *hw, const struct rte_pci_device *pci_dev)
 	return ret;
 }
 
+int
+rnpgbe_hw_exception_drop_set(struct rnpgbe_hw *hw, bool drop)
+{
+	if (hw == NULL || hw->bar2 == NULL ||
+		hw->bar2_len < sizeof(uint32_t) ||
+		RNPGBE_EXCEPTION_DROP_REG >
+			hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+
+	rte_write32(drop ? 1 : 0,
+		hw->bar2 + RNPGBE_EXCEPTION_DROP_REG);
+	return 0;
+}
+
 uint32_t
 rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset)
 {
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index 751615843c..5a43b5afcb 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -52,6 +52,7 @@ uint32_t rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset);
 void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
 		uint32_t value);
 
+int rnpgbe_hw_exception_drop_set(struct rnpgbe_hw *hw, bool drop);
 int rnpgbe_hw_start(struct rnpgbe_hw *hw);
 
 #endif /* _RNPGBE_HW_H_ */
diff --git a/drivers/net/rnpgbe/meson.build b/drivers/net/rnpgbe/meson.build
index e25d08d394..00aa613bff 100644
--- a/drivers/net/rnpgbe/meson.build
+++ b/drivers/net/rnpgbe/meson.build
@@ -13,4 +13,5 @@ objs = [base_objs]
 sources = files(
         'rnpgbe_ethdev.c',
         'rnpgbe_pmd_ops.c',
+        'rnpgbe_rxtx.c',
 )
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
new file mode 100644
index 0000000000..3d3083685b
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -0,0 +1,595 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+#include <string.h>
+
+#include <ethdev_driver.h>
+#include <rte_cycles.h>
+#include <rte_io.h>
+#include <rte_malloc.h>
+
+#include "base/rnpgbe_dma.h"
+#include "rnpgbe.h"
+#include "rnpgbe_rxtx.h"
+
+static bool
+rnpgbe_desc_count_valid(uint16_t nb_desc)
+{
+	return rte_is_power_of_2(nb_desc) && nb_desc >= RNPGBE_RX_DESC_MIN &&
+		nb_desc <= RNPGBE_DESC_MAX;
+}
+
+static bool
+rnpgbe_dma_offset_valid(const struct rnpgbe_hw *hw, uint32_t offset)
+{
+	return hw->bar2 != NULL && hw->bar2_len >= RNPGBE_DMA_BASE + (uint64_t)offset +
+		sizeof(uint32_t);
+}
+
+static void
+rnpgbe_rx_free_mbufs(struct rnpgbe_rx_queue *rxq)
+{
+	uint16_t i;
+
+	for (i = 0; i < rxq->nb_desc; i++) {
+		if (rxq->sw_ring[i] != NULL) {
+			rte_pktmbuf_free(rxq->sw_ring[i]);
+			rxq->sw_ring[i] = NULL;
+		}
+	}
+}
+
+static void
+rnpgbe_tx_reset(struct rnpgbe_tx_queue *txq)
+{
+	uint16_t i;
+
+	for (i = 0; i < txq->nb_desc; i++) {
+		if (txq->sw_ring[i] != NULL) {
+			rte_pktmbuf_free(txq->sw_ring[i]);
+			txq->sw_ring[i] = NULL;
+		}
+		txq->last_desc[i] = i;
+		txq->descs[i].pkt_addr = 0;
+		txq->descs[i].buf_len = 0;
+		txq->descs[i].header_len = 0;
+		txq->descs[i].vlan_tci = 0;
+		txq->descs[i].cmd = rte_cpu_to_le_16(RNPGBE_DESC_DONE);
+	}
+	txq->next_to_clean = 0;
+	txq->next_to_use = 0;
+	/* Keep one descriptor unused so a wrapped tail never looks empty. */
+	txq->nb_free = txq->nb_desc - 1;
+}
+
+int
+rnpgbe_rx_queue_release(struct rte_eth_dev *dev, struct rnpgbe_rx_queue *rxq)
+{
+	int ret;
+
+	if (rxq == NULL)
+		return 0;
+
+	ret = rnpgbe_rx_queue_stop(rxq);
+	if (ret != 0)
+		return ret;
+	rnpgbe_rx_free_mbufs(rxq);
+	if (rxq->mz != NULL)
+		rte_eth_dma_zone_free(dev, "rnpgbe_rx_ring", rxq->queue_id);
+	rte_free(rxq->sw_ring);
+	rte_free(rxq);
+	return 0;
+}
+
+int
+rnpgbe_tx_queue_release(struct rte_eth_dev *dev, struct rnpgbe_tx_queue *txq)
+{
+	uint16_t i;
+	int ret;
+
+	if (txq == NULL)
+		return 0;
+
+	ret = rnpgbe_tx_queue_stop(txq);
+	if (ret != 0)
+		return ret;
+	for (i = 0; i < txq->nb_desc; i++)
+		rte_pktmbuf_free(txq->sw_ring[i]);
+	if (txq->mz != NULL)
+		rte_eth_dma_zone_free(dev, "rnpgbe_tx_ring", txq->queue_id);
+	rte_free(txq->sw_ring);
+	rte_free(txq->last_desc);
+	rte_free(txq);
+	return 0;
+}
+
+int
+rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
+		uint16_t nb_desc, unsigned int socket_id,
+		const struct rte_eth_rxconf *conf, struct rte_mempool *mb_pool)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rnpgbe_rx_queue *rxq;
+	size_t ring_size;
+
+	if (queue_id >= RNPGBE_MAX_RX_QUEUES || !rnpgbe_desc_count_valid(nb_desc) ||
+		conf == NULL || mb_pool == NULL)
+		return -EINVAL;
+	if (!rnpgbe_dma_offset_valid(&port->hw, RNPGBE_DMA_RX_Q_TAIL(queue_id)))
+		return -ENODEV;
+
+	if (dev->data->rx_queues[queue_id] != NULL) {
+		int ret = rnpgbe_rx_queue_release(dev, dev->data->rx_queues[queue_id]);
+
+		if (ret != 0)
+			return ret;
+		dev->data->rx_queues[queue_id] = NULL;
+	}
+
+	rxq = rte_zmalloc_socket("rnpgbe_rx_queue", sizeof(*rxq),
+		RTE_CACHE_LINE_SIZE, socket_id);
+	if (rxq == NULL)
+		return -ENOMEM;
+	rxq->sw_ring = rte_zmalloc_socket("rnpgbe_rx_sw_ring",
+		nb_desc * sizeof(*rxq->sw_ring), RTE_CACHE_LINE_SIZE, socket_id);
+	if (rxq->sw_ring == NULL)
+		goto error;
+
+	ring_size = (size_t)nb_desc * sizeof(*rxq->descs);
+	rxq->mz = rte_eth_dma_zone_reserve(dev, "rnpgbe_rx_ring", queue_id,
+		ring_size, RTE_CACHE_LINE_SIZE, socket_id);
+	if (rxq->mz == NULL)
+		goto error;
+
+	rxq->hw = &port->hw;
+	rxq->descs = rxq->mz->addr;
+	rxq->mb_pool = mb_pool;
+	rxq->nb_desc = nb_desc;
+	rxq->queue_id = queue_id;
+	rxq->port_id = dev->data->port_id;
+	rxq->free_thresh = conf->rx_free_thresh == 0 ? RNPGBE_RX_FREE_THRESH :
+		conf->rx_free_thresh;
+	if (rxq->free_thresh >= nb_desc) {
+		rte_eth_dma_zone_free(dev, "rnpgbe_rx_ring", queue_id);
+		rte_free(rxq->sw_ring);
+		rte_free(rxq);
+		return -EINVAL;
+	}
+
+	dev->data->rx_queues[queue_id] = rxq;
+	return 0;
+
+error:
+	rte_free(rxq->sw_ring);
+	rte_free(rxq);
+	return -ENOMEM;
+}
+
+int
+rnpgbe_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
+		uint16_t nb_desc, unsigned int socket_id,
+		const struct rte_eth_txconf *conf)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rnpgbe_tx_queue *txq;
+	size_t last_desc_size;
+	size_t ring_size;
+
+	if (queue_id >= RNPGBE_MAX_TX_QUEUES || !rnpgbe_desc_count_valid(nb_desc) ||
+		conf == NULL)
+		return -EINVAL;
+	if (!rnpgbe_dma_offset_valid(&port->hw, RNPGBE_DMA_TX_Q_TAIL(queue_id)))
+		return -ENODEV;
+
+	if (dev->data->tx_queues[queue_id] != NULL) {
+		int ret = rnpgbe_tx_queue_release(dev, dev->data->tx_queues[queue_id]);
+
+		if (ret != 0)
+			return ret;
+		dev->data->tx_queues[queue_id] = NULL;
+	}
+
+	txq = rte_zmalloc_socket("rnpgbe_tx_queue", sizeof(*txq),
+		RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq == NULL)
+		return -ENOMEM;
+	txq->sw_ring = rte_zmalloc_socket("rnpgbe_tx_sw_ring",
+		nb_desc * sizeof(*txq->sw_ring), RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq->sw_ring == NULL)
+		goto error;
+	last_desc_size = (size_t)nb_desc << 1;
+	txq->last_desc = rte_zmalloc_socket("rnpgbe_tx_last_desc", last_desc_size,
+		RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq->last_desc == NULL)
+		goto error;
+
+	ring_size = (size_t)nb_desc * sizeof(*txq->descs);
+	txq->mz = rte_eth_dma_zone_reserve(dev, "rnpgbe_tx_ring", queue_id,
+		ring_size, RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq->mz == NULL)
+		goto error;
+
+	txq->hw = &port->hw;
+	txq->descs = txq->mz->addr;
+	txq->nb_desc = nb_desc;
+	txq->queue_id = queue_id;
+	txq->port_id = dev->data->port_id;
+	txq->free_thresh = conf->tx_free_thresh == 0 ? RNPGBE_TX_FREE_THRESH :
+		conf->tx_free_thresh;
+	rnpgbe_tx_reset(txq);
+	if (txq->free_thresh >= nb_desc) {
+		rte_eth_dma_zone_free(dev, "rnpgbe_tx_ring", queue_id);
+		rte_free(txq->sw_ring);
+		rte_free(txq->last_desc);
+		rte_free(txq);
+		return -EINVAL;
+	}
+
+	dev->data->tx_queues[queue_id] = txq;
+	return 0;
+
+error:
+	rte_free(txq->last_desc);
+	rte_free(txq->sw_ring);
+	rte_free(txq);
+	return -ENOMEM;
+}
+
+int
+rnpgbe_rx_queue_start(struct rnpgbe_rx_queue *rxq)
+{
+	rte_iova_t iova;
+	uint16_t i;
+	int ret = -ENOMEM;
+
+	if (rxq->stopping)
+		return -EBUSY;
+	if (rxq->started)
+		return 0;
+	if (!rnpgbe_dma_addr_valid(rxq->mz->iova,
+			(size_t)rxq->nb_desc * sizeof(*rxq->descs)))
+		return -ERANGE;
+	rxq->next_to_clean = 0;
+	rxq->nb_rx_hold = 0;
+	rxq->next_to_use = 0;
+	for (i = 0; i < rxq->nb_desc; i++) {
+		rxq->sw_ring[i] = rte_pktmbuf_alloc(rxq->mb_pool);
+		if (rxq->sw_ring[i] == NULL)
+			goto error;
+		iova = rte_mbuf_data_iova_default(rxq->sw_ring[i]);
+		if (!rnpgbe_dma_addr_valid(iova, rte_pktmbuf_tailroom(rxq->sw_ring[i]))) {
+			ret = -ERANGE;
+			goto error;
+		}
+		rxq->descs[i].write.vlan_cmd = 0;
+		rxq->descs[i].read.pkt_addr = rte_cpu_to_le_64(rnpgbe_dma_addr(rxq->hw, iova));
+	}
+	rte_io_wmb();
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_BASE_HI(rxq->queue_id),
+		(uint32_t)(rnpgbe_dma_addr(rxq->hw, rxq->mz->iova) >> 32));
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_BASE_LO(rxq->queue_id),
+		(uint32_t)rxq->mz->iova);
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_LEN(rxq->queue_id), rxq->nb_desc);
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_FETCH_CTRL(rxq->queue_id),
+		(RNPGBE_RX_DEFAULT_BURST << 16) | RNPGBE_RX_DESC_HIGH_WATER_TH);
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_TIMEOUT_TH(rxq->queue_id),
+		RNPGBE_RX_TIMEOUT_TH);
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_Q_TAIL(rxq->queue_id),
+		rxq->nb_desc - 1);
+	rnpgbe_dma_write(rxq->hw, RNPGBE_DMA_RX_START(rxq->queue_id), 1);
+	rxq->started = true;
+	return 0;
+
+error:
+	rnpgbe_rx_free_mbufs(rxq);
+	return ret;
+}
+
+int
+rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq)
+{
+	if (txq->stopping)
+		return -EBUSY;
+	if (txq->started)
+		return 0;
+	if (!rnpgbe_dma_addr_valid(txq->mz->iova,
+			(size_t)txq->nb_desc * sizeof(*txq->descs)))
+		return -ERANGE;
+
+	rte_io_wmb();
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_BASE_HI(txq->queue_id),
+		(uint32_t)(rnpgbe_dma_addr(txq->hw, txq->mz->iova) >> 32));
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_BASE_LO(txq->queue_id),
+		(uint32_t)txq->mz->iova);
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_LEN(txq->queue_id), txq->nb_desc);
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_FETCH_CTRL(txq->queue_id),
+		(RNPGBE_TX_DEFAULT_BURST << 16) | RNPGBE_TX_DESC_HIGH_WATER_TH);
+	/* Initialize the doorbell only when preparing the ring for START. */
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_TAIL(txq->queue_id), 0);
+	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_START(txq->queue_id), 1);
+	txq->started = true;
+	return 0;
+}
+
+#define RNPGBE_DRAIN_SAMPLES      2
+#define RNPGBE_DRAIN_INTERVAL_US  10
+#define RNPGBE_DRAIN_TIMEOUT_MS   100
+
+struct rnpgbe_drain_check {
+	uint32_t offset;
+	uint32_t mask;
+	uint32_t expected;
+};
+
+static int
+rnpgbe_drain_check(const struct rnpgbe_hw *hw, uint32_t offset,
+		uint32_t mask, uint32_t expected)
+{
+	uint32_t value;
+
+	if (hw->bar2 == NULL || hw->bar2_len < offset + sizeof(value))
+		return -ENODEV;
+	value = rte_read32(hw->bar2 + offset);
+	if (value == UINT32_MAX || value == UINT32_C(0xadbaadba))
+		return -ENODEV;
+	return (value & mask) == expected ? 0 : -EAGAIN;
+}
+
+static int
+rnpgbe_check_drain_regs(const struct rnpgbe_hw *hw,
+		const struct rnpgbe_drain_check *checks, unsigned int count)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < count; i++) {
+		ret = rnpgbe_drain_check(hw, checks[i].offset, checks[i].mask,
+				checks[i].expected);
+		if (ret != 0)
+			return ret;
+	}
+	return 0;
+}
+
+/* DMA_STATUS can indicate idle before the last AXI request under backpressure.
+ * After STOP, bracket the controller and FIFO checks with DMA_STATUS reads.
+ */
+static int
+rnpgbe_drain_sample(const struct rnpgbe_hw *hw, uint32_t mask, bool post, bool all)
+{
+	static const struct rnpgbe_drain_check rx[] = {
+		{RNPGBE_RX_AXI_STATUS, RNPGBE_AXI_STATUS_MASK, RNPGBE_AXI_IDLE},
+		{RNPGBE_RX_AXI_OUTSTANDING, UINT32_MAX, 0},
+		{RNPGBE_RX_INPUT_FIFO, RNPGBE_RX_FIFO_EMPTY, RNPGBE_RX_FIFO_EMPTY},
+		{RNPGBE_RX_OUTPUT_FIFO, RNPGBE_RX_FIFO_EMPTY, RNPGBE_RX_FIFO_EMPTY},
+	};
+	static const struct rnpgbe_drain_check tx[] = {
+		{RNPGBE_TX_AXI_STATUS, RNPGBE_AXI_STATUS_MASK, RNPGBE_AXI_IDLE},
+		{RNPGBE_TX_AXI_OUTSTANDING, UINT32_MAX, 0},
+		{RNPGBE_TX_CTRL_STATUS, RNPGBE_TX_CTRL_MASK, RNPGBE_TX_CTRL_IDLE},
+		{RNPGBE_TX_RESPONSE_FIFO, RNPGBE_TX_RESPONSE_EMPTY, RNPGBE_TX_RESPONSE_EMPTY},
+	};
+	int ret;
+
+	if (post) {
+		ret = rnpgbe_drain_check(hw, RNPGBE_DMA_STATUS, mask, mask);
+		if (ret != 0)
+			return ret;
+	}
+	if (mask & RNPGBE_DMA_RX_IDLE) {
+		/* Other running queues may still have prefetched descriptors. */
+		uint32_t empty = post && all ? RNPGBE_RX_DESC_FIFO_EMPTY : 0;
+
+		ret = rnpgbe_drain_check(hw, RNPGBE_RX_CTRL_STATUS,
+				RNPGBE_RX_CTRL_BUSY_MASK | empty, empty);
+		if (ret != 0)
+			return ret;
+		ret = rnpgbe_check_drain_regs(hw, rx, RTE_DIM(rx));
+		if (ret != 0)
+			return ret;
+	}
+	if (post && (mask & RNPGBE_DMA_TX_IDLE)) {
+		ret = rnpgbe_check_drain_regs(hw, tx, RTE_DIM(tx));
+		if (ret != 0)
+			return ret;
+	}
+	return post ? rnpgbe_drain_check(hw, RNPGBE_DMA_STATUS, mask, mask) : 0;
+}
+
+static int
+rnpgbe_tx_drained(void **queues, uint16_t count)
+{
+	uint16_t i;
+
+	for (i = 0; i < count; i++) {
+		struct rnpgbe_tx_queue *q = queues[i];
+		uint32_t head, tail;
+
+		/* STOP can reset HEAD. Never compare it with the old TAIL on retry. */
+		if (q == NULL || !q->started || q->stop_requested)
+			continue;
+		head = rnpgbe_dma_read(q->hw, RNPGBE_DMA_TX_Q_HEAD(q->queue_id));
+		tail = rnpgbe_dma_read(q->hw, RNPGBE_DMA_TX_Q_TAIL(q->queue_id));
+		if (head == UINT32_MAX || tail == UINT32_MAX)
+			return -ENODEV;
+		if (head >= q->nb_desc || tail >= q->nb_desc)
+			return -EIO;
+		if (head != tail)
+			return -EAGAIN;
+	}
+	return 0;
+}
+
+static int
+rnpgbe_wait_drain(const struct rnpgbe_hw *hw, uint32_t mask, bool post,
+		bool all, void **tx, uint16_t nt)
+{
+	uint64_t start = rte_get_timer_cycles();
+	uint64_t budget = rte_get_timer_hz() * RNPGBE_DRAIN_TIMEOUT_MS / 1000;
+	unsigned int stable = 0;
+	int ret;
+
+	do {
+		ret = post ? 0 : rnpgbe_tx_drained(tx, nt);
+		if (ret == 0)
+			ret = rnpgbe_drain_sample(hw, mask, post, all);
+		if (ret == 0) {
+			/* Repeat the non-atomic scan to reject transient idle states. */
+			if (++stable == RNPGBE_DRAIN_SAMPLES)
+				return 0;
+		} else if (ret == -EAGAIN) {
+			stable = 0;
+		} else {
+			return ret;
+		}
+		rte_delay_us_block(RNPGBE_DRAIN_INTERVAL_US);
+	} while (rte_get_timer_cycles() - start < budget);
+	return -ETIMEDOUT;
+}
+
+static int
+rnpgbe_ring_stopped(struct rnpgbe_hw *hw, uint32_t reg)
+{
+	uint32_t value;
+
+	value = rnpgbe_dma_read(hw, reg);
+	if (value == UINT32_MAX)
+		return -ENODEV;
+	return value == 0 ? 0 : -EIO;
+}
+
+static int
+rnpgbe_stop_rings(void **rx, uint16_t nr, void **tx, uint16_t nt, bool all)
+{
+	struct rnpgbe_hw *hw = NULL;
+	struct rnpgbe_rx_queue *rxq;
+	struct rnpgbe_tx_queue *txq;
+	uint32_t mask = 0;
+	uint16_t i;
+	int ret;
+
+	for (i = 0; i < nt; i++) {
+		txq = tx[i];
+		if (txq == NULL || !txq->started)
+			continue;
+		txq->stopping = true;
+		hw = txq->hw;
+		mask |= RNPGBE_DMA_TX_IDLE;
+	}
+	for (i = 0; i < nr; i++) {
+		rxq = rx[i];
+		if (rxq == NULL || !rxq->started)
+			continue;
+		rxq->stopping = true;
+		hw = rxq->hw;
+		mask |= RNPGBE_DMA_RX_IDLE;
+	}
+	if (mask != 0) {
+		if (all)
+			mask = RNPGBE_DMA_RX_IDLE | RNPGBE_DMA_TX_IDLE;
+		if (hw == NULL || hw->bar2 == NULL)
+			return -ENODEV;
+		for (i = 0; i < nt; i++) {
+			txq = tx[i];
+			if (txq != NULL && txq->started &&
+					!rnpgbe_dma_offset_valid(hw,
+						RNPGBE_DMA_TX_Q_TAIL(txq->queue_id)))
+				return -ENODEV;
+		}
+		for (i = 0; i < nr; i++) {
+			rxq = rx[i];
+			if (rxq != NULL && rxq->started &&
+					!rnpgbe_dma_offset_valid(hw,
+						RNPGBE_DMA_RX_START(rxq->queue_id)))
+				return -ENODEV;
+		}
+		ret = rnpgbe_wait_drain(hw, mask, false, all, tx, nt);
+		if (ret != 0)
+			return ret;
+		for (i = 0; i < nt; i++) {
+			txq = tx[i];
+			if (txq == NULL || !txq->started)
+				continue;
+			rnpgbe_dma_write(hw, RNPGBE_DMA_TX_START(txq->queue_id), 0);
+			ret = rnpgbe_ring_stopped(hw, RNPGBE_DMA_TX_START(txq->queue_id));
+			if (ret != 0)
+				return ret;
+			txq->stop_requested = true;
+		}
+		for (i = 0; i < nr; i++) {
+			rxq = rx[i];
+			if (rxq == NULL || !rxq->started)
+				continue;
+			rnpgbe_dma_write(hw, RNPGBE_DMA_RX_START(rxq->queue_id), 0);
+			ret = rnpgbe_ring_stopped(hw, RNPGBE_DMA_RX_START(rxq->queue_id));
+			if (ret != 0)
+				return ret;
+		}
+		ret = rnpgbe_wait_drain(hw, mask, true, all, tx, nt);
+		if (ret != 0)
+			return ret;
+		/* Recheck all START bits after the shared status scans. */
+		for (i = 0; i < nt; i++) {
+			txq = tx[i];
+			if (txq == NULL || !txq->started)
+				continue;
+			ret = rnpgbe_ring_stopped(hw, RNPGBE_DMA_TX_START(txq->queue_id));
+			if (ret != 0)
+				return ret;
+		}
+		for (i = 0; i < nr; i++) {
+			rxq = rx[i];
+			if (rxq == NULL || !rxq->started)
+				continue;
+			ret = rnpgbe_ring_stopped(hw, RNPGBE_DMA_RX_START(rxq->queue_id));
+			if (ret != 0)
+				return ret;
+		}
+	}
+
+	/* No ring may be reclaimed until every participating direction passed. */
+	for (i = 0; i < nt; i++) {
+		txq = tx[i];
+		if (txq == NULL)
+			continue;
+		txq->started = false;
+		txq->stopping = false;
+		txq->stop_requested = false;
+		rnpgbe_tx_reset(txq);
+	}
+	for (i = 0; i < nr; i++) {
+		rxq = rx[i];
+		if (rxq == NULL)
+			continue;
+		rxq->started = false;
+		rxq->stopping = false;
+		rte_pktmbuf_free(rxq->partial_first);
+		rxq->partial_first = NULL;
+		rxq->partial_last = NULL;
+		rxq->partial_segs = 0;
+		rxq->discard_until_eop = false;
+		rnpgbe_rx_free_mbufs(rxq);
+		rxq->next_to_clean = 0;
+		rxq->nb_rx_hold = 0;
+		rxq->next_to_use = 0;
+	}
+	return 0;
+}
+
+int
+rnpgbe_rx_queue_stop(struct rnpgbe_rx_queue *rxq)
+{
+	void *queue = rxq;
+
+	return rnpgbe_stop_rings(&queue, 1, NULL, 0, false);
+}
+
+int
+rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq)
+{
+	void *queue = txq;
+
+	return rnpgbe_stop_rings(NULL, 0, &queue, 1, false);
+}
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
new file mode 100644
index 0000000000..16a0c66fa9
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -0,0 +1,132 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_RXTX_H_
+#define _RNPGBE_RXTX_H_
+
+#include <stdint.h>
+
+#include <rte_common.h>
+#include <rte_mbuf.h>
+#include <rte_memzone.h>
+#include <rte_mempool.h>
+#include <rte_stdatomic.h>
+
+#include "base/rnpgbe_hw.h"
+
+#define RNPGBE_DESC_DONE	(UINT16_C(1) << 1)
+#define RNPGBE_DESC_EOP	(UINT16_C(1) << 0)
+#define RNPGBE_DESC_RS		(UINT16_C(1) << 2)
+
+#define RNPGBE_RX_DESC_EOP	(UINT32_C(1) << 16)
+#define RNPGBE_RX_DESC_DONE	(UINT32_C(1) << 17)
+
+#define RNPGBE_RX_FREE_THRESH	32
+#define RNPGBE_TX_FREE_THRESH	32
+
+struct rnpgbe_rx_desc {
+	union {
+		struct {
+			uint64_t pkt_addr;
+			uint8_t reserved[6];
+			uint16_t cmd;
+		} read;
+		struct {
+			uint32_t rss_hash;
+			uint32_t ext_vlan_cmd;
+			uint32_t len_cmd;
+			uint32_t vlan_cmd;
+		} write;
+	};
+};
+
+struct rnpgbe_tx_desc {
+	uint64_t pkt_addr;
+	uint16_t buf_len;
+	uint16_t header_len;
+	uint16_t vlan_tci;
+	uint16_t cmd;
+};
+
+static_assert(sizeof(struct rnpgbe_rx_desc) == 16,
+		"RNPGBE Rx descriptor must be 16 bytes");
+static_assert(sizeof(struct rnpgbe_tx_desc) == 16,
+		"RNPGBE Tx descriptor must be 16 bytes");
+
+struct rnpgbe_counter {
+	__rte_atomic uint64_t value;
+	uint64_t baseline;
+};
+
+/* Only the queue owner advances the counter. Reset moves the baseline. */
+static inline void
+rnpgbe_count(struct rnpgbe_counter *counter, uint64_t delta)
+{
+	uint64_t value = rte_atomic_load_explicit(&counter->value, rte_memory_order_relaxed);
+
+	rte_atomic_store_explicit(&counter->value, value + delta, rte_memory_order_relaxed);
+}
+
+struct rnpgbe_rx_queue {
+	struct rnpgbe_hw *hw;
+	volatile struct rnpgbe_rx_desc *descs;
+	struct rte_mbuf **sw_ring;
+	struct rte_mempool *mb_pool;
+	const struct rte_memzone *mz;
+	uint16_t nb_desc;
+	uint16_t next_to_clean;
+	uint16_t next_to_use;
+	uint16_t queue_id;
+	uint16_t port_id;
+	uint16_t free_thresh;
+	uint16_t nb_rx_hold;
+	uint16_t partial_segs;
+	bool discard_until_eop;
+	struct rte_mbuf *partial_first;
+	struct rte_mbuf *partial_last;
+	struct rnpgbe_counter packets;
+	struct rnpgbe_counter bytes;
+	struct rnpgbe_counter errors;
+	struct rnpgbe_counter alloc_failed;
+	bool started;
+	bool stopping;
+};
+
+struct rnpgbe_tx_queue {
+	struct rnpgbe_hw *hw;
+	volatile struct rnpgbe_tx_desc *descs;
+	struct rte_mbuf **sw_ring;
+	uint16_t *last_desc;
+	const struct rte_memzone *mz;
+	uint16_t nb_desc;
+	uint16_t next_to_clean;
+	uint16_t next_to_use;
+	uint16_t nb_free;
+	uint16_t queue_id;
+	uint16_t port_id;
+	uint16_t free_thresh;
+	struct rnpgbe_counter packets;
+	struct rnpgbe_counter bytes;
+	struct rnpgbe_counter errors;
+	bool started;
+	bool stopping;
+	bool stop_requested;
+};
+
+int rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
+		uint16_t nb_desc, unsigned int socket_id,
+		const struct rte_eth_rxconf *conf, struct rte_mempool *mb_pool);
+int rnpgbe_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
+		uint16_t nb_desc, unsigned int socket_id,
+		const struct rte_eth_txconf *conf);
+int rnpgbe_rx_queue_release(struct rte_eth_dev *dev,
+		struct rnpgbe_rx_queue *rxq);
+int rnpgbe_tx_queue_release(struct rte_eth_dev *dev,
+		struct rnpgbe_tx_queue *txq);
+int rnpgbe_rx_queue_start(struct rnpgbe_rx_queue *rxq);
+int rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq);
+int rnpgbe_rx_queue_stop(struct rnpgbe_rx_queue *rxq);
+int rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq);
+
+#endif /* _RNPGBE_RXTX_H_ */
-- 
2.43.0


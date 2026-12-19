Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C55606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E247B40E15;
	Sat, 19 Dec 2026 11:22:29 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id 502A640DCE
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:26 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675717tb67d6b03
X-QQ-Originating-IP: qThKLFcsnUs3wCu32H5PxTPrCWuAoQWw/w92TTYVh/U=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12801851416960377138
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 10/26] net/rnpgbe: add queue lifecycle operations
Date: Sat, 19 Dec 2026 18:21:13 +0800
Message-ID: <440401360BF13D6A+20261219102129.927297-11-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N6Z8ql75NfdwUddkGUN/3ATuPCujCcJnO93OgXAmu2QlCETwMgScOTsK
 tU8Ary0hC05N5k8bZoyoDQQLk3tjjtQWmTsRYtpKYc4gt1h9E78+/JiOmv2DV7YNrDaWvpO
 JKSZPJhpPPrqzBz07fGc/Thi39IHAF6aFbxbZ6v0Y0DHaNtX9TYrhzITumSBACxtHd3Xnht
 D3jHOq+PDWyRbzgw2MfIcFIL4+vcfPhO0PM5cp4AMaJg4Ql1kJ2plMZpII30sAJ70rqY1NY
 QTX/Wbt/IG4zbALxK9WIT44dOVM9CRUCIdTkSVwxwmdGYMj83+2wFCXwI/aBwBcuEcJJ7nS
 MaAavS0JR/ICy8/EUWe/3Uc72cBVFrq2nhsvPEIisseDEGEqjhzcbfFjsgTKAVs0zjyhbZB
 tDUlHe2Dtdx0JHb8BFn1j8OW8n5DZLQ5IhvS+fyr2zj6BxUEPB/HNF3udu3CwB08cRZh9KM
 Dl/F0rNUzN64mCZaAt03ZZejhfH3CJsOZMrZc2QxQNKA3JNyWL+w/fYpX2JKsllJ1AO/LQu
 JPPi1b49UIvw6/xt4p0D9VTivQQJ+LcRZR2ssom/eskDA8nBGIsfhz7v2zD6lTOgthnOO+d
 ZE5GXK6O49LDfo2XEhIuNnhvz5NIUhbsD2jUYEznQkSHL7QHOGuxm8UgeZde9reBaa98UY0
 DUJ0QNi98rz78sWQcqRMd8UyNFzVAnVkpcgoMyGD8i25iAeZSE5PO/ysH4WHuWb2/P1YQF2
 0pEj8Jb6gL2v5qEi5noCBanlekslx8qnqb35h033/CRDpI9IqRhK1o7JiZiUJ201x3IQ73M
 9HXoGMVKNZ7nllxsdR+ZouyZ+L0t3pdfAAiMvwTV4/6SFWPGVQUk+AWopS8mbhDIop0qNK5
 lsJiK0mG77dtv/evJ5Bpgp8fwnhMiYUFmNrJzIyq7/tMUf+xhi95MUGLMMBtbYDnhWeuiyn
 V9UIbhKUVaSLlHcHTMjJ7FZxbzYbsQcZsCucYA0hqwwtZBPxiAxa/1DJ5zLdFCcP3NbDoTO
 fXDeO16j2r9TV7IrVcCw5IDfKM42e6Pc7fKjiUjHMQHBrJ0dS+XfQxyfovqLL4/xzAaKIFM
 F8sIqrzMHYmjJdCoxwKzm0=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

Connect Rx and Tx queue setup, start, stop and release operations
to ethdev. Support deferred start and individual queue control.

During port shutdown, release buffers only after both Rx
and Tx have stopped.
Preserve queue resources on timeout and allow stop to be
retried after a failed start rollback.

Block restart until stop succeeds and stop active ports before
PCI removal.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |   1 +
 doc/guides/nics/rnpgbe.rst          |  21 +++
 drivers/net/rnpgbe/rnpgbe_ethdev.c  |  10 +-
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 274 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h |   1 +
 drivers/net/rnpgbe/rnpgbe_rxtx.c    |  32 ++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h    |   5 +
 7 files changed, 343 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 5bfe8428ea..878822084d 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -6,3 +6,4 @@
 [Features]
 Linux                = Y
 x86-64               = Y
+Queue start/stop     = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index f1fd9fbebf..f45cd57ba1 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -30,5 +30,26 @@ Prerequisites
 #. Bind the intended device to ``igb_uio``, ``uio_pci_generic``, or
    ``vfio-pci``.
 
+The PMD provides the basic PF Rx/Tx datapath and queue start/stop operations.
+The queue information callbacks used by ``show rxq info`` and ``show txq
+info`` report descriptor counts, buffer or mempool information, thresholds,
+queue offloads, queue state, and deferred start status.
+Per-queue drop configuration (rx_drop_en) is unsupported.
+The PMD updates the Rx tail at the end of a burst once at least
+``rx_free_thresh`` descriptors have been replenished across bursts.
+Rx and Tx descriptor counts must be powers of two from 128 to 4096.
+
+Stop packet processing on the affected queues before stopping them.
+The hardware reports DMA idle per direction rather than per queue. Stopping
+a queue may therefore time out while other queues in that direction remain
+active. A timeout can also occur before the driver issues a hardware stop
+if outstanding Tx descriptors have not drained. On a drain timeout, the PMD retains
+the rings and buffers and blocks further bursts on the affected queues.
+Quiesce the other queues and retry the
+failed queue or port stop before restarting or releasing resources.
+If start fails and the PMD reports a rollback error, retry port stop
+until it succeeds. Start is blocked during recovery. A successful stop
+allows restart with the existing configuration.
+
 During probe, the PMD discovers the permanent MAC address and the initial
 link state reported by firmware.
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index fac6ba9fdc..977cb214b6 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -105,11 +105,19 @@ int
 rnpgbe_dev_close(struct rte_eth_dev *eth_dev)
 {
 	struct rnpgbe_eth_port *port = eth_dev->data->dev_private;
+	int powerdown_ret;
+	int ret;
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
-	return rnpgbe_fw_set_driver_state(&port->hw, false);
+	ret = rnpgbe_pmd_close(eth_dev);
+	if (ret != 0)
+		return ret;
+	powerdown_ret = rnpgbe_fw_set_driver_state(&port->hw, false);
+	if (ret == 0)
+		ret = powerdown_ret;
+	return ret;
 }
 
 static int
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index c5835efb7e..c72698bfe1 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -6,12 +6,16 @@
 #include <rte_ether.h>
 
 #include "rnpgbe.h"
+#include "rnpgbe_logs.h"
 #include "rnpgbe_pmd_ops.h"
+#include "rnpgbe_rxtx.h"
+#include "base/rnpgbe_dma.h"
 #include "base/rnpgbe_fw.h"
 
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
 #define RNPGBE_MAX_FRAME_LEN 9722
+static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
 static int
 rnpgbe_dev_configure(struct rte_eth_dev *dev)
@@ -26,6 +30,195 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+rnpgbe_dev_rx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	int ret;
+
+	if (queue_id >= dev->data->nb_rx_queues ||
+		dev->data->rx_queues[queue_id] == NULL)
+		return -EINVAL;
+
+	ret = rnpgbe_rx_queue_start(dev->data->rx_queues[queue_id]);
+	if (ret == 0)
+		dev->data->rx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
+	return ret;
+}
+
+static int
+rnpgbe_dev_tx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	int ret;
+
+	if (queue_id >= dev->data->nb_tx_queues ||
+		dev->data->tx_queues[queue_id] == NULL)
+		return -EINVAL;
+
+	ret = rnpgbe_tx_queue_start(dev->data->tx_queues[queue_id]);
+	if (ret == 0)
+		dev->data->tx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
+	return ret;
+}
+
+static int
+rnpgbe_dev_rx_queue_stop(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	int ret;
+
+	if (queue_id >= dev->data->nb_rx_queues)
+		return -EINVAL;
+
+	ret = rnpgbe_rx_queue_stop(dev->data->rx_queues[queue_id]);
+	if (ret == 0)
+		dev->data->rx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STOPPED;
+	return ret;
+}
+
+static int
+rnpgbe_dev_tx_queue_stop(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	struct rnpgbe_tx_queue *txq;
+	int ret;
+
+	if (queue_id >= dev->data->nb_tx_queues)
+		return -EINVAL;
+
+	txq = dev->data->tx_queues[queue_id];
+	ret = rnpgbe_tx_queue_stop(txq);
+	if (txq == NULL || !txq->started)
+		dev->data->tx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STOPPED;
+	return ret;
+}
+
+static void
+rnpgbe_dev_rx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	if (queue_id >= RNPGBE_MAX_RX_QUEUES)
+		return;
+
+	if (rnpgbe_rx_queue_release(dev, dev->data->rx_queues[queue_id]) == 0)
+		dev->data->rx_queues[queue_id] = NULL;
+}
+
+static void
+rnpgbe_dev_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	if (queue_id >= RNPGBE_MAX_TX_QUEUES)
+		return;
+
+	if (rnpgbe_tx_queue_release(dev, dev->data->tx_queues[queue_id]) == 0)
+		dev->data->tx_queues[queue_id] = NULL;
+}
+
+static int
+rnpgbe_dev_start(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t queue_id;
+	int stop_ret;
+	int ret;
+
+	ret = rnpgbe_fw_set_interface_state(&port->hw, true);
+	if (ret != 0)
+		return ret;
+
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+		if (rxq == NULL || rxq->deferred_start)
+			continue;
+		ret = rnpgbe_dev_rx_queue_start(dev, queue_id);
+		if (ret != 0)
+			goto stop_rx;
+	}
+	for (queue_id = 0; queue_id < dev->data->nb_tx_queues; queue_id++) {
+		struct rnpgbe_tx_queue *txq = dev->data->tx_queues[queue_id];
+
+		if (txq == NULL || txq->deferred_start)
+			continue;
+		ret = rnpgbe_dev_tx_queue_start(dev, queue_id);
+		if (ret != 0)
+			goto stop_tx;
+	}
+
+	dev->rx_pkt_burst = rnpgbe_rx_burst;
+	dev->tx_pkt_burst = rnpgbe_tx_burst;
+	return 0;
+
+stop_tx:
+stop_rx:
+	/* Stop every queue before waiting on direction-wide DMA status. */
+	stop_ret = rnpgbe_dev_stop(dev);
+	if (stop_ret != 0) {
+		/* Protect live rings from close and allow another stop. */
+		dev->data->dev_started = 1;
+		RNPGBE_LOG(ERR, "start failed (%d), rollback failed (%d), retry port stop",
+			ret, stop_ret);
+	}
+	return ret;
+}
+
+static int
+rnpgbe_port_quiesce(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	int ret;
+	int err;
+
+	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
+	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	ret = rnpgbe_stop_queues(dev);
+	if (ret != 0)
+		return ret;
+	err = rnpgbe_fw_set_interface_state(&port->hw, false);
+	if (ret == 0)
+		ret = err;
+	return ret;
+}
+
+static int
+rnpgbe_dev_stop(struct rte_eth_dev *dev)
+{
+	int ret = rnpgbe_port_quiesce(dev);
+
+	/* ethdev checks configured before treating a started port as
+	 * already running. Block start until stop has fully succeeded.
+	 */
+	dev->data->dev_configured = ret == 0;
+	return ret;
+}
+
+int
+rnpgbe_pmd_close(struct rte_eth_dev *dev)
+{
+	uint16_t queue_id;
+	int ret;
+
+	/* Only PCI removal can reach close with the port still running. */
+	if (dev->data->dev_started) {
+		ret = rnpgbe_dev_stop(dev);
+		if (ret != 0)
+			return ret;
+		dev->data->dev_started = 0;
+	}
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		ret = rnpgbe_rx_queue_release(dev, dev->data->rx_queues[queue_id]);
+		if (ret != 0)
+			return ret;
+		dev->data->rx_queues[queue_id] = NULL;
+	}
+	dev->data->nb_rx_queues = 0;
+	for (queue_id = 0; queue_id < dev->data->nb_tx_queues; queue_id++) {
+		ret = rnpgbe_tx_queue_release(dev, dev->data->tx_queues[queue_id]);
+		if (ret != 0)
+			return ret;
+		dev->data->tx_queues[queue_id] = NULL;
+	}
+	dev->data->nb_tx_queues = 0;
+
+	return 0;
+}
+
 static int
 rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
 {
@@ -48,6 +241,44 @@ rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
 	return rte_eth_linkstatus_set(dev, &link);
 }
 
+static void
+rnpgbe_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
+		struct rte_eth_rxq_info *qinfo)
+{
+	struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+	if (rxq == NULL)
+		return;
+
+	qinfo->mp = rxq->mb_pool;
+	qinfo->scattered_rx = dev->data->scattered_rx;
+	qinfo->nb_desc = rxq->nb_desc;
+	qinfo->rx_buf_size = rte_pktmbuf_data_room_size(rxq->mb_pool) -
+		RTE_PKTMBUF_HEADROOM;
+	qinfo->conf.rx_thresh.pthresh = RNPGBE_RX_DESC_HIGH_WATER_TH;
+	qinfo->conf.rx_free_thresh = rxq->free_thresh;
+	qinfo->conf.rx_drop_en = 0;
+	qinfo->conf.rx_deferred_start = rxq->deferred_start;
+	qinfo->conf.offloads = rxq->offloads;
+}
+
+static void
+rnpgbe_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
+		struct rte_eth_txq_info *qinfo)
+{
+	struct rnpgbe_tx_queue *txq = dev->data->tx_queues[queue_id];
+
+	if (txq == NULL)
+		return;
+
+	qinfo->nb_desc = txq->nb_desc;
+	qinfo->conf.tx_thresh.pthresh = RNPGBE_TX_DESC_HIGH_WATER_TH;
+	qinfo->conf.tx_rs_thresh = 1;
+	qinfo->conf.tx_free_thresh = txq->free_thresh;
+	qinfo->conf.tx_deferred_start = txq->deferred_start;
+	qinfo->conf.offloads = txq->offloads;
+}
+
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -55,20 +286,63 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 
 	info->max_rx_queues = RNPGBE_MAX_RX_QUEUES;
 	info->max_tx_queues = RNPGBE_MAX_TX_QUEUES;
+	info->rx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_min = RNPGBE_RX_DESC_MIN,
+		.nb_max = RNPGBE_DESC_MAX,
+		.nb_align = RNPGBE_DESC_ALIGN,
+		.nb_seg_max = RNPGBE_RX_MAX_SEGS,
+		.nb_mtu_seg_max = RNPGBE_RX_MAX_SEGS,
+	};
+	info->tx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_min = RNPGBE_TX_DESC_MIN,
+		.nb_max = RNPGBE_DESC_MAX,
+		.nb_align = RNPGBE_DESC_ALIGN,
+		.nb_seg_max = RNPGBE_TX_MAX_SEGS,
+		.nb_mtu_seg_max = RNPGBE_TX_MAX_SEGS,
+	};
+	info->min_rx_bufsize = RTE_ETHER_MIN_LEN;
 	info->max_mac_addrs = 1;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
 		RTE_ETHER_CRC_LEN;
 	info->max_rx_pktlen = RNPGBE_MAX_FRAME_LEN;
+	info->default_rxconf = (struct rte_eth_rxconf) {
+		.rx_free_thresh = RNPGBE_RX_FREE_THRESH,
+	};
+	info->default_txconf = (struct rte_eth_txconf) {
+		.tx_free_thresh = RNPGBE_TX_FREE_THRESH,
+	};
+	info->default_rxportconf = (struct rte_eth_dev_portconf) {
+		.nb_queues = RNPGBE_MAX_RX_QUEUES,
+		.ring_size = 1024,
+		.burst_size = RNPGBE_RX_DEFAULT_BURST,
+	};
+	info->default_txportconf = (struct rte_eth_dev_portconf) {
+		.nb_queues = RNPGBE_MAX_TX_QUEUES,
+		.ring_size = 1024,
+		.burst_size = RNPGBE_TX_DEFAULT_BURST,
+	};
 
 	return 0;
 }
 
 static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_configure = rnpgbe_dev_configure,
+	.dev_start = rnpgbe_dev_start,
+	.dev_stop = rnpgbe_dev_stop,
 	.dev_close = rnpgbe_dev_close,
 	.dev_infos_get = rnpgbe_dev_infos_get,
 	.link_update = rnpgbe_link_update,
+	.rx_queue_setup = rnpgbe_rx_queue_setup,
+	.rx_queue_release = rnpgbe_dev_rx_queue_release,
+	.rx_queue_start = rnpgbe_dev_rx_queue_start,
+	.rx_queue_stop = rnpgbe_dev_rx_queue_stop,
+	.rxq_info_get = rnpgbe_rxq_info_get,
+	.tx_queue_setup = rnpgbe_tx_queue_setup,
+	.tx_queue_release = rnpgbe_dev_tx_queue_release,
+	.tx_queue_start = rnpgbe_dev_tx_queue_start,
+	.tx_queue_stop = rnpgbe_dev_tx_queue_stop,
+	.txq_info_get = rnpgbe_txq_info_get,
 };
 
 void
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
index 262df1340e..9f27f2015e 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
@@ -11,5 +11,6 @@ struct rte_eth_dev;
 void rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port,
 		struct rte_eth_dev *dev);
 int rnpgbe_dev_close(struct rte_eth_dev *dev);
+int rnpgbe_pmd_close(struct rte_eth_dev *dev);
 
 #endif /* _RNPGBE_PMD_OPS_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index ed36135ded..b45681d3cf 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -11,6 +11,7 @@
 #include <rte_malloc.h>
 
 #include "base/rnpgbe_dma.h"
+#include "base/rnpgbe_hw.h"
 #include "rnpgbe.h"
 #include "rnpgbe_rxtx.h"
 
@@ -117,6 +118,8 @@ rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	if (queue_id >= RNPGBE_MAX_RX_QUEUES || !rnpgbe_desc_count_valid(nb_desc) ||
 		conf == NULL || mb_pool == NULL)
 		return -EINVAL;
+	if (conf->rx_drop_en)
+		return -ENOTSUP;
 	if (!rnpgbe_dma_offset_valid(&port->hw, RNPGBE_DMA_RX_Q_TAIL(queue_id)))
 		return -ENODEV;
 
@@ -148,6 +151,9 @@ rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->mb_pool = mb_pool;
 	rxq->nb_desc = nb_desc;
 	rxq->queue_id = queue_id;
+	rxq->offloads = dev->data->dev_conf.rxmode.offloads |
+		conf->offloads;
+	rxq->deferred_start = conf->rx_deferred_start != 0;
 	rxq->port_id = dev->data->port_id;
 	rxq->free_thresh = conf->rx_free_thresh == 0 ? RNPGBE_RX_FREE_THRESH :
 		conf->rx_free_thresh;
@@ -215,6 +221,9 @@ rnpgbe_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	txq->descs = txq->mz->addr;
 	txq->nb_desc = nb_desc;
 	txq->queue_id = queue_id;
+	txq->offloads = dev->data->dev_conf.txmode.offloads |
+		conf->offloads;
+	txq->deferred_start = conf->tx_deferred_start != 0;
 	txq->port_id = dev->data->port_id;
 	txq->free_thresh = conf->tx_free_thresh == 0 ? RNPGBE_TX_FREE_THRESH :
 		conf->tx_free_thresh;
@@ -290,6 +299,8 @@ rnpgbe_rx_queue_start(struct rnpgbe_rx_queue *rxq)
 int
 rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq)
 {
+	int ret;
+
 	if (txq->stopping)
 		return -EBUSY;
 	if (txq->started)
@@ -297,6 +308,9 @@ rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq)
 	if (!rnpgbe_dma_addr_valid(txq->mz->iova,
 			(size_t)txq->nb_desc * sizeof(*txq->descs)))
 		return -ERANGE;
+	ret = rnpgbe_hw_exception_drop_set(txq->hw, false);
+	if (ret != 0)
+		return ret;
 
 	rte_io_wmb();
 	rnpgbe_dma_write(txq->hw, RNPGBE_DMA_TX_Q_BASE_HI(txq->queue_id),
@@ -594,6 +608,24 @@ rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq)
 	return rnpgbe_stop_rings(NULL, 0, &queue, 1, false);
 }
 
+int
+rnpgbe_stop_queues(struct rte_eth_dev *dev)
+{
+	struct rte_eth_dev_data *data = dev->data;
+	uint16_t i;
+	int ret;
+
+	ret = rnpgbe_stop_rings(data->rx_queues, data->nb_rx_queues,
+		data->tx_queues, data->nb_tx_queues, true);
+	if (ret != 0)
+		return ret;
+	for (i = 0; i < data->nb_rx_queues; i++)
+		data->rx_queue_state[i] = RTE_ETH_QUEUE_STATE_STOPPED;
+	for (i = 0; i < data->nb_tx_queues; i++)
+		data->tx_queue_state[i] = RTE_ETH_QUEUE_STATE_STOPPED;
+	return 0;
+}
+
 static uint16_t
 rnpgbe_tx_clean(struct rnpgbe_tx_queue *txq)
 {
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index 591ff29e51..d1cf359ebe 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -85,10 +85,12 @@ struct rnpgbe_rx_queue {
 	bool discard_until_eop;
 	struct rte_mbuf *partial_first;
 	struct rte_mbuf *partial_last;
+	uint64_t offloads;
 	struct rnpgbe_counter packets;
 	struct rnpgbe_counter bytes;
 	struct rnpgbe_counter errors;
 	struct rnpgbe_counter alloc_failed;
+	bool deferred_start;
 	bool started;
 	bool stopping;
 };
@@ -106,9 +108,11 @@ struct rnpgbe_tx_queue {
 	uint16_t queue_id;
 	uint16_t port_id;
 	uint16_t free_thresh;
+	uint64_t offloads;
 	struct rnpgbe_counter packets;
 	struct rnpgbe_counter bytes;
 	struct rnpgbe_counter errors;
+	bool deferred_start;
 	bool started;
 	bool stopping;
 	bool stop_requested;
@@ -128,6 +132,7 @@ int rnpgbe_rx_queue_start(struct rnpgbe_rx_queue *rxq);
 int rnpgbe_tx_queue_start(struct rnpgbe_tx_queue *txq);
 int rnpgbe_rx_queue_stop(struct rnpgbe_rx_queue *rxq);
 int rnpgbe_tx_queue_stop(struct rnpgbe_tx_queue *txq);
+int rnpgbe_stop_queues(struct rte_eth_dev *dev);
 uint16_t rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts,
 		uint16_t nb_pkts);
 uint16_t rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts,
-- 
2.43.0


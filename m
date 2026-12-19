Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD00E606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:35 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0DC6040A82;
	Sat, 19 Dec 2026 11:22:53 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id AB757406B6
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:51 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675739tef2703ed
X-QQ-Originating-IP: x4FZkOFc5BZw2QeDPGOSFaqGVaM48wzcnMMhJE1ZZWw=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14237374312349809620
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 20/26] net/rnpgbe: add MTU control and multi-segment support
Date: Sat, 19 Dec 2026 18:21:23 +0800
Message-ID: <1F0C128F994B7752+20261219102129.927297-21-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OfLzXF8J7Ric65hTJM44l04AS7OnVacm5CYSBGnNxNLY27UjuO0dEzgP
 uwqZFwqbL8PTPkscN1IlMexOnwGg5z7p1Ze4PetJs7X3POkOgDPBSVFWai5vtth5WS1sEt3
 sj8EiTkI3IN446g5Lb0s3oyqFXBO0umAHGe5yErKKKz0VTVw05FZ2aSvP/ngV/zFsg3eQe3
 BdZTPseXQx60jYHtM4w/SOX4EYyzY1ThSACwFhYMNSVLtYvqwHh7NxNexuGnEv8jLcic0de
 r1z6Vk1oGJUXKOKuDtnf4jfJAgtke8TnA9+TebdlGw4cZZjMbJbj+WN/JVgcjg43gIPpQ30
 2G2nSf2YFO15azSNfiXIRnXNGHX90RnQE//UHPLVc36HzfpNkEqILlyCamZG/kWuQq72vCf
 5UzJ9ZzB18IlI371NlBLROXqYlBYw/BZCVURof6L5hC4t32dl9r1m3t09FixgBZh3RX2VFb
 m/SliRKgOXlrApmDnA1ei2RhfTguZ6/K6wC9KiAeeeHBBnv+ICpkU8hKevMyq+P0gD7P1Vm
 glY8BH3TMwlVK8PGZSoG/9YuQHhJ/k+liv4o0K8/1/rdAb66Fm9CLtmxxfz6LUlp3p37MWC
 EGF66N1Q+LJUtotglxF/MX48sdrIZaL+QP3vGkvMf+m44sErEem59KocOJwyfZ6D9n78Myh
 5t47vlh10AZzouowJQqsGT68I+Ptu7kApcQK4DHIY9PFPoP/DdOrupt4q4ey7YB6s5pVFVa
 8CoD+icM9KvheOGSS/a7PWV2z6Oo9lO5l1u8K8mvwqB2cZhCjG64e9jwRsSxorQfl/VYVdU
 jOJHcDGMdp9n+KdlKiI1TR+n4+0ZUc3do/5+1wnd5mXDN+jySC+HHU5qyaPpKCe3VK9Mi/V
 yEftSfS86JxGy0fPvJY34k/ur38P+qq7vRFEddQo9KTAN1Q7o5k2HSR6JOWwPXKC1eIbTL4
 68ExuNPk3ti+LpHbvdZEawv0fpeKJEI5q7qslweQ8lcSDDLbi+Nx+Ge4twL+Kjtl5lMqDzH
 fx++s6afXPhs8fQimkN6WNFLCebAjbCsmMPErivNMVWzb6+0lR5tSphN4sA2+fArqsmij49
 DgIlwfZTf4N31YFH0eDn1E=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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

Configure the maximum frame size and GMAC jumbo mode according
to the requested MTU.

Determine whether scattered Rx is required from the smallest
available Rx buffer and the hardware DMA alignment constraints.
Validate the segment limit at port start and on MTU changes.

Enable multi-segment Tx and support transmit-only ports.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |   2 +
 doc/guides/nics/rnpgbe.rst          |   5 ++
 drivers/net/rnpgbe/base/rnpgbe_hw.c |  23 +++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h |   1 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 126 +++++++++++++++++++++++++++-
 5 files changed, 155 insertions(+), 2 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index bdab3cefd3..bac060e051 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -10,6 +10,8 @@ Link status event    = Y
 Linux                = Y
 x86-64               = Y
 Queue start/stop     = Y
+MTU update           = Y
+Scattered Rx         = Y
 Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 4b58721f73..dbf7417950 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -78,6 +78,11 @@ Basic packet, byte, and error counters are available through the ethdev
 statistics callbacks, including per-queue packet and byte counters. The
 counters can be cleared with the statistics reset operation.
 
+The PMD supports MTU updates up to the hardware frame-size limit. The
+smallest Rx buffer limits the DMA segment size, which is rounded down
+to a multiple of 16 bytes and capped at 4096 bytes. Enable Rx scatter
+when the frame including Ethernet and VLAN headers exceeds this size.
+
 For ports reported as SGMII by firmware, set ``link_speeds`` to zero
 to advertise all supported modes or select a subset of 10 Mbps and
 100 Mbps half- and full-duplex
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index 440105b121..8a23dd7810 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -20,6 +20,10 @@
 #define RNPGBE_HOST_FILTER			0x800c
 #define RNPGBE_REDIRECT_ENABLE			0x8030
 #define RNPGBE_PKT_LEN_ERR_DROP			0x807c
+#define RNPGBE_MIN_FRAME_CTRL			0x80f0
+#define RNPGBE_MAX_FRAME_CTRL			0x80f4
+#define RNPGBE_MIN_FRAME_SIZE			60
+#define RNPGBE_MAX_FRAME_SIZE			9722
 
 int
 rnpgbe_hw_init(struct rnpgbe_hw *hw, const struct rte_pci_device *pci_dev)
@@ -81,6 +85,25 @@ rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset, uint32_t value)
 	rte_write32(value, hw->bar2 + offset);
 }
 
+int
+rnpgbe_hw_mtu_set(struct rnpgbe_hw *hw, uint16_t frame_size)
+{
+	uint32_t max_frame_reg = RNPGBE_ETH_BASE + RNPGBE_MAX_FRAME_CTRL;
+
+	if (frame_size < RNPGBE_MIN_FRAME_SIZE ||
+		frame_size > RNPGBE_MAX_FRAME_SIZE)
+		return -EINVAL;
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		max_frame_reg > hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_MIN_FRAME_CTRL,
+		RNPGBE_MIN_FRAME_SIZE);
+	rnpgbe_bar2_write(hw, max_frame_reg, frame_size);
+
+	return 0;
+}
+
 int
 rnpgbe_hw_start(struct rnpgbe_hw *hw)
 {
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index cf5ac61dcd..33f0782dce 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -54,6 +54,7 @@ void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
 		uint32_t value);
 
 int rnpgbe_hw_exception_drop_set(struct rnpgbe_hw *hw, bool drop);
+int rnpgbe_hw_mtu_set(struct rnpgbe_hw *hw, uint16_t frame_size);
 int rnpgbe_hw_start(struct rnpgbe_hw *hw);
 int rnpgbe_hw_tx_drop_set(struct rnpgbe_hw *hw, bool drop);
 
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index aa30f93d07..b4553782cf 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -5,6 +5,7 @@
 #include <ethdev_driver.h>
 #include <rte_alarm.h>
 #include <rte_cycles.h>
+#include <rte_mbuf.h>
 #include <rte_ether.h>
 
 #include <errno.h>
@@ -16,6 +17,7 @@
 #include "rnpgbe_rxtx.h"
 #include "base/rnpgbe_dma.h"
 #include "base/rnpgbe_fw.h"
+#include "base/rnpgbe_hw.h"
 #include "base/rnpgbe_mac.h"
 #include "base/rnpgbe_rss.h"
 
@@ -23,6 +25,14 @@
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
 #define RNPGBE_MAX_FRAME_LEN 9722
+#define RNPGBE_VLAN_OVERHEAD (2 * RTE_VLAN_HLEN)
+
+#define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
+		RTE_ETH_RX_OFFLOAD_SCATTER)
+#define RNPGBE_TX_OFFLOAD_CAPA RTE_ETH_TX_OFFLOAD_MULTI_SEGS
+
+static int rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
+static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
 static int rnpgbe_rss_configure(struct rte_eth_dev *dev);
@@ -79,6 +89,10 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 	if (ret != 0)
 		return ret;
 
+	if ((conf->rxmode.offloads & ~RNPGBE_RX_OFFLOAD_CAPA) != 0)
+		return -ENOTSUP;
+	if ((conf->txmode.offloads & ~RNPGBE_TX_OFFLOAD_CAPA) != 0)
+		return -ENOTSUP;
 	if (conf->txmode.mq_mode != RTE_ETH_MQ_TX_NONE)
 		return -ENOTSUP;
 	if (conf->rxmode.mq_mode != RTE_ETH_MQ_RX_NONE &&
@@ -550,6 +564,13 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 	int stop_ret;
 	int ret;
 
+	ret = rnpgbe_rx_scatter_setup(dev);
+	if (ret != 0)
+		return ret;
+	ret = rnpgbe_mtu_set(dev, dev->data->mtu);
+	if (ret != 0)
+		return ret;
+
 	rte_spinlock_lock(&port->event_poll_lock);
 	port->state = RNPGBE_PORT_STARTING;
 	rte_spinlock_unlock(&port->event_poll_lock);
@@ -1042,6 +1063,103 @@ rnpgbe_allmulticast_disable(struct rte_eth_dev *dev)
 		false);
 }
 
+/* The shared DMA limit is programmed in units of 16 bytes. */
+static uint32_t
+rnpgbe_rx_dma_buf_size(const struct rte_eth_dev *dev)
+{
+	uint32_t dma_buf_size = UINT32_MAX;
+	uint16_t queue_id;
+
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+		uint32_t rx_buf_size;
+
+		if (rxq == NULL)
+			continue;
+		rx_buf_size = rte_pktmbuf_data_room_size(rxq->mb_pool);
+		if (rx_buf_size <= RTE_PKTMBUF_HEADROOM)
+			return 0;
+		rx_buf_size -= RTE_PKTMBUF_HEADROOM;
+		if (rx_buf_size < dma_buf_size)
+			dma_buf_size = rx_buf_size;
+	}
+	/* MTU can be set before any queue has been set up. */
+	if (dma_buf_size == UINT32_MAX)
+		return dma_buf_size;
+	if (dma_buf_size > RNPGBE_DMA_SCATTER_LEN_MAX)
+		dma_buf_size = RNPGBE_DMA_SCATTER_LEN_MAX;
+	return RTE_ALIGN_FLOOR(dma_buf_size, 16);
+}
+
+static bool
+rnpgbe_frame_fits(uint32_t frame_size, uint32_t buf_size, bool scatter)
+{
+	/* MTU may be set before any Rx queue exists. */
+	if (buf_size == UINT32_MAX)
+		return true;
+	return frame_size <= buf_size * (scatter ? RNPGBE_RX_MAX_SEGS : 1);
+}
+
+static int
+rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint32_t frame_size = mtu + RTE_ETHER_HDR_LEN + RNPGBE_VLAN_OVERHEAD;
+	bool scatter = (dev->data->dev_conf.rxmode.offloads &
+		RTE_ETH_RX_OFFLOAD_SCATTER) != 0;
+	int ret;
+
+	if (mtu < RTE_ETHER_MIN_MTU || frame_size > RNPGBE_MAX_FRAME_LEN)
+		return -EINVAL;
+	if (!rnpgbe_frame_fits(frame_size, rnpgbe_rx_dma_buf_size(dev), scatter))
+		return -EINVAL;
+
+	ret = rnpgbe_hw_mtu_set(&port->hw, frame_size);
+	if (ret != 0)
+		return ret;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	ret = rnpgbe_mac_configure(&port->hw, mtu > RTE_ETHER_MTU);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	return ret;
+}
+
+static int
+rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool scatter = (dev->data->dev_conf.rxmode.offloads &
+		RTE_ETH_RX_OFFLOAD_SCATTER) != 0;
+	uint32_t dma_buf_size;
+	uint32_t dma_ctrl;
+	uint32_t frame_size;
+	uint16_t queue_id;
+
+	if (dev->data->nb_rx_queues == 0) {
+		dev->data->scattered_rx = 0;
+		return 0;
+	}
+	dma_buf_size = rnpgbe_rx_dma_buf_size(dev);
+	frame_size = dev->data->mtu + RTE_ETHER_HDR_LEN + RNPGBE_VLAN_OVERHEAD;
+	if (dma_buf_size == UINT32_MAX ||
+		!rnpgbe_frame_fits(frame_size, dma_buf_size, scatter))
+		return -EINVAL;
+	dev->data->scattered_rx = scatter;
+
+	dma_ctrl = rnpgbe_bar2_read(&port->hw, RNPGBE_DMA_CTRL);
+	dma_ctrl &= ~RNPGBE_DMA_SCATTER_MEM_MASK;
+	dma_ctrl |= (dma_buf_size / 16) << RNPGBE_DMA_SCATTER_MEM_SHIFT;
+	rnpgbe_bar2_write(&port->hw, RNPGBE_DMA_CTRL, dma_ctrl);
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		if (dev->data->rx_queues[queue_id] == NULL)
+			continue;
+		rnpgbe_dma_write(&port->hw, RNPGBE_DMA_RX_Q_SCATTER(queue_id),
+			dma_buf_size < 2048 ? 0 : dma_buf_size / 16);
+	}
+
+	return 0;
+}
+
 static uint64_t
 rnpgbe_counter_read(const struct rnpgbe_counter *counter)
 {
@@ -1169,11 +1287,14 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	info->hash_key_size = RNPGBE_RSS_KEY_SIZE;
 	info->reta_size = RNPGBE_RSS_RETA_SIZE;
 	info->rss_algo_capa = RNPGBE_RSS_ALGO_CAPA;
-	info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_RSS_HASH;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
-		RTE_ETHER_CRC_LEN;
+		RNPGBE_VLAN_OVERHEAD;
 	info->max_rx_pktlen = RNPGBE_MAX_FRAME_LEN;
+	info->max_rx_bufsize = RNPGBE_DMA_SCATTER_LEN_MAX;
+	info->rx_seg_capa.max_nseg = RNPGBE_RX_MAX_SEGS;
+	info->rx_offload_capa = RNPGBE_RX_OFFLOAD_CAPA;
+	info->tx_offload_capa = RNPGBE_TX_OFFLOAD_CAPA;
 	info->default_rxconf = (struct rte_eth_rxconf) {
 		.rx_free_thresh = RNPGBE_RX_FREE_THRESH,
 	};
@@ -1215,6 +1336,7 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.promiscuous_disable = rnpgbe_promiscuous_disable,
 	.allmulticast_enable = rnpgbe_allmulticast_enable,
 	.allmulticast_disable = rnpgbe_allmulticast_disable,
+	.mtu_set = rnpgbe_mtu_set,
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
 	.rx_queue_setup = rnpgbe_rx_queue_setup,
-- 
2.43.0


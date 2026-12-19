Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37215606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:41 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BC4B340DDE;
	Sat, 19 Dec 2026 11:22:28 +0100 (CET)
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
 by mails.dpdk.org (Postfix) with ESMTPS id 7B5CA40B92
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:25 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675726tb9829329
X-QQ-Originating-IP: aFWx2U39JZuhUBqVU0JGaTe+fcfjiLWd7v2JGefnskY=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8119492772875380432
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 14/26] net/rnpgbe: add link configuration and MAC control
Date: Sat, 19 Dec 2026 18:21:17 +0800
Message-ID: <5179E34C49E847EF+20261219102129.927297-15-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N7MSp95pYuqVa6daEGwOLb0eKzQARLSORUWsIOWM4bqBpgRXF6/eTQPz
 a/NsyMVsjzbVToGC9JVRdFmgS1n5/6g9rOrTh5ma+gem0ZrHxcl8UaRlrJQCqd1U/Ym6EP6
 x9lLOkgULL29Zh3jab+7xHnoOpzYIL7CKViqJnGXBKucyiOdM5QknVl03tVqkWZIgX4whPD
 wzLTs9EvDHoMc6Ke5NvGpX1gsh9JzJ6pervWrbrWpg59Xpw4zhoqZck/+IHNoOM4sssSAZ4
 JUDnQsTXR3hG3t+8I3YkkVRyQv4CQ7gGU6OX03NWVY6qxewra8ccnq2EloYGP+HqWxw54EN
 0RNZMk0VS+C5LHEBpk0ty/M1cSHcFFKnswbchL6gb+lMgUsYeuJiOALUBU6L/EbzfkufdaB
 wibMCpm5RL6IFohJJ0AzpoEf2HeNr17zPV9qXZ7tUXuIRpcp6SYm19cAHHNY9NY40Pdy6N1
 uwOdYxpFS6NKYhVr1gtbUKNYl7pyVTMIA63t7tU7YsrZPFASJKQgdBHDprF8fZTSK7mAOjK
 4962gnJdGqqWv25FBl1xRBSxuCV7FBN4HLnfren3J7aHciVbj5tYeWerC5CVD/nvICtdnea
 HfntwHaWYT1rTHerM4IzrMSfYPYDVZIJ8KznOYeQeHBMw4bF3uTfKtLyNvSoDczg83EXUVd
 6Jbe8YiOvCVpHgl9OFUmAu9542DS4jzktUrOtP5ZFi7Dyt91luyx8VMM+m1i2F5l6g6g1DX
 pbBbXQovr3l3hAafpwB5GuwQXL3p23KwdQ0q9U8LlnirOqvw0Mol/mKB8crNRGCdpjMkG7e
 r3n7agoXSaaqII+YifpApObvsGSy0PkqrELwX6cJFt5kyqRb/ZLDQ5dU1nlGfmJgI6DAZXV
 p29JczQihmRoDYM9tWJs+zi1oKdS9XOSvyd9aTD4I9BxGgszimf3c5c0eb3jPhOaodBR1LU
 Jf1+Qmngt1QH1ODi1G7UqhWVSq46Hny0hv22Awvcg9Y5vJlNlX8sWdq3sBpYMpVm8YUCCsI
 nt2fJ7GVoaepnOl0wSy7rekhPG8XtnUKUxbTf64j7L38itBBSQmA4V+3Se/PnikEwTurvfB
 mJP1e7sHJ/wMSSp+OpFBds=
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

Support SGMII auto-negotiation with configurable advertised
speeds and fixed 10 Mbps or 100 Mbps operation in half or
full duplex.

Use firmware lane status to obtain negotiated speed and duplex
and report the auto-negotiation setting on non-SGMII ports.

Discard stale replies and invalid link modes before updating
the MAC. Restore receive filters on link-up and block ingress
before draining Tx queues.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini  |   2 +
 doc/guides/nics/rnpgbe.rst           |   7 +
 drivers/net/rnpgbe/base/rnpgbe_fw.h  |   1 +
 drivers/net/rnpgbe/base/rnpgbe_hw.c  |   2 +
 drivers/net/rnpgbe/base/rnpgbe_mac.c |  25 +-
 drivers/net/rnpgbe/rnpgbe.h          |  37 +++
 drivers/net/rnpgbe/rnpgbe_ethdev.c   |   2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c  | 336 ++++++++++++++++++++++++++-
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h  |   4 +
 9 files changed, 404 insertions(+), 12 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 0a83c9aea5..150b17bc2e 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -4,6 +4,8 @@
 ; Refer to default.ini for the full list of available PMD features.
 ;
 [Features]
+Speed capabilities   = Y
+Link speed configuration = Y
 Linux                = Y
 x86-64               = Y
 Queue start/stop     = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 76f5f423f5..6b51d44c67 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -57,3 +57,10 @@ link state reported by firmware.
 Basic packet, byte, and error counters are available through the ethdev
 statistics callbacks, including per-queue packet and byte counters. The
 counters can be cleared with the statistics reset operation.
+
+For ports reported as SGMII by firmware, set ``link_speeds`` to zero
+to advertise all supported modes or select a subset of 10 Mbps and
+100 Mbps half- and full-duplex
+and 1 Gbps full-duplex modes for autonegotiation. The PMD also supports fixed
+10 Mbps or 100 Mbps half- or full-duplex link configuration. Fixed 1 Gbps and
+non-SGMII link speed configuration are not supported by the PMD.
diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.h b/drivers/net/rnpgbe/base/rnpgbe_fw.h
index ace04a165d..fd90c16bc3 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_fw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.h
@@ -31,6 +31,7 @@
 #define RNPGBE_FW_LINK_100M_HALF		(UINT32_C(1) << 11)
 
 #define RNPGBE_FW_LANE_LINK_UP		(UINT16_C(1) << 0)
+#define RNPGBE_FW_LANE_AUTONEG		(UINT16_C(1) << 2)
 #define RNPGBE_FW_LANE_SGMII		(UINT16_C(1) << 7)
 #define RNPGBE_FW_LANE_FULL_DUPLEX	(UINT16_C(1) << 1)
 
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index 7fab2b1812..440105b121 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -103,6 +103,8 @@ rnpgbe_hw_start(struct rnpgbe_hw *hw)
 	}
 
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_ETH_BYPASS, 0);
+	rnpgbe_bar2_write(hw, RNPGBE_EXCEPTION_DROP_REG, 1);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_TX_MUX_DROP, 1);
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_HOST_FILTER, 1);
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_REDIRECT_ENABLE, 1);
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_PKT_LEN_ERR_DROP, 1);
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index 271e9eb050..791bbbd251 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -5,6 +5,7 @@
 #include <errno.h>
 
 #include <rte_common.h>
+#include <rte_ethdev.h>
 
 #include "rnpgbe_mac.h"
 
@@ -167,6 +168,24 @@ rnpgbe_mac_config_invalid(uint32_t config)
 	return config == UINT32_MAX || config == UINT32_C(0xadbaadba);
 }
 
+static uint32_t
+rnpgbe_mac_duplex(const struct rnpgbe_hw *hw, uint32_t config)
+{
+	/* Preserve the current setting until SGMII negotiation completes. */
+	if (!hw->is_sgmii)
+		return config | RNPGBE_GMAC_DUPLEX;
+	switch (hw->link_speed) {
+	case RTE_ETH_SPEED_NUM_10M:
+	case RTE_ETH_SPEED_NUM_100M:
+	case RTE_ETH_SPEED_NUM_1G:
+		if (hw->link_full_duplex)
+			return config | RNPGBE_GMAC_DUPLEX;
+		return config & ~RNPGBE_GMAC_DUPLEX;
+	default:
+		return config;
+	}
+}
+
 int
 rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo)
 {
@@ -177,7 +196,8 @@ rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo)
 	config = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_CONFIG);
 	if (rnpgbe_mac_config_invalid(config))
 		return -ENODEV;
-	config |= RNPGBE_GMAC_DUPLEX | RNPGBE_GMAC_TX_CONFIG |
+	config = rnpgbe_mac_duplex(hw, config);
+	config |= RNPGBE_GMAC_TX_CONFIG |
 		RNPGBE_GMAC_IP_CHECKSUM | RNPGBE_GMAC_AUTO_CRC_STRIP |
 		RNPGBE_GMAC_CRC_STRIP;
 	if (jumbo) {
@@ -198,6 +218,9 @@ rnpgbe_mac_rx_enable(struct rnpgbe_hw *hw, bool enable)
 
 	if (rnpgbe_mac_config_invalid(config))
 		return -ENODEV;
+	/* Apply a link event without reprogramming the MTU. */
+	if (hw->is_sgmii)
+		config = rnpgbe_mac_duplex(hw, config);
 	if (enable)
 		config |= RNPGBE_GMAC_RX_ENABLE;
 	else
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 132de3d95e..5012afb826 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -8,15 +8,52 @@
 #include <stdint.h>
 
 #include <rte_ether.h>
+#include <rte_ethdev.h>
 #include <rte_spinlock.h>
 
 #include "base/rnpgbe_hw.h"
 
+enum rnpgbe_port_state {
+	RNPGBE_PORT_STOPPED,
+	RNPGBE_PORT_STARTING,
+	RNPGBE_PORT_STARTED,
+	RNPGBE_PORT_STOPPING,
+};
+
 struct rnpgbe_eth_port {
+	enum rnpgbe_port_state state;
+	bool link_applied;
+	bool lane_autoneg;
 	struct rnpgbe_hw hw;
+	rte_spinlock_t event_poll_lock;
+	bool link_events_enabled;
+	uint64_t link_generation;
 	rte_spinlock_t stats_lock;
 	uint16_t port_id;
 	struct rte_ether_addr permanent_mac_addr;
 };
 
+static inline uint8_t
+rnpgbe_link_autoneg(const struct rnpgbe_eth_port *port, uint32_t speeds)
+{
+	if (!port->hw.is_sgmii)
+		return port->lane_autoneg ? RTE_ETH_LINK_AUTONEG : RTE_ETH_LINK_FIXED;
+	return (speeds & RTE_ETH_LINK_SPEED_FIXED) ? RTE_ETH_LINK_FIXED : RTE_ETH_LINK_AUTONEG;
+}
+
+static inline bool
+rnpgbe_sgmii_mode(struct rnpgbe_hw *hw, struct rte_eth_link *link,
+		uint32_t speed, bool full_duplex)
+{
+	if (speed != RTE_ETH_SPEED_NUM_10M && speed != RTE_ETH_SPEED_NUM_100M &&
+			!(speed == RTE_ETH_SPEED_NUM_1G && full_duplex))
+		return false;
+
+	hw->link_speed = speed;
+	hw->link_full_duplex = full_duplex;
+	link->link_speed = speed;
+	link->link_duplex = full_duplex ? RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
+	return true;
+}
+
 #endif /* _RNPGBE_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index 977cb214b6..d0f6e5237f 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -56,6 +56,7 @@ rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 		return ret;
 	hw->supported_link = lane_status.supported_link;
 	hw->link_speed = lane_status.speed;
+	port->lane_autoneg = (lane_status.flags & RNPGBE_FW_LANE_AUTONEG) != 0;
 	hw->is_sgmii = (lane_status.flags & RNPGBE_FW_LANE_SGMII) != 0;
 	hw->link_full_duplex =
 		(lane_status.flags & RNPGBE_FW_LANE_FULL_DUPLEX) != 0;
@@ -87,6 +88,7 @@ rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 	rte_ether_addr_copy(&port->permanent_mac_addr,
 		eth_dev->data->mac_addrs);
 
+	rte_spinlock_init(&port->event_poll_lock);
 	rnpgbe_pmd_ops_setup(port, eth_dev);
 
 	return 0;
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index 20978afeb8..291ab00677 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -13,16 +13,63 @@
 #include "rnpgbe_rxtx.h"
 #include "base/rnpgbe_dma.h"
 #include "base/rnpgbe_fw.h"
+#include "base/rnpgbe_mac.h"
 
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
 #define RNPGBE_MAX_FRAME_LEN 9722
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
+static const struct {
+	uint32_t speed;
+	uint32_t fw_mode;
+} rnpgbe_link_modes[] = {
+	{ RTE_ETH_LINK_SPEED_10M_HD, RNPGBE_FW_LINK_10M_HALF },
+	{ RTE_ETH_LINK_SPEED_10M, RNPGBE_FW_LINK_10M_FULL },
+	{ RTE_ETH_LINK_SPEED_100M_HD, RNPGBE_FW_LINK_100M_HALF },
+	{ RTE_ETH_LINK_SPEED_100M, RNPGBE_FW_LINK_100M_FULL },
+	{ RTE_ETH_LINK_SPEED_1G, RNPGBE_FW_LINK_1G_FULL },
+};
+
+static int
+rnpgbe_link_advertise(const struct rnpgbe_hw *hw, uint32_t cfg, uint32_t *advertised)
+{
+	uint32_t speeds = cfg & ~RTE_ETH_LINK_SPEED_FIXED;
+	unsigned int i;
+
+	*advertised = 0;
+	if (!hw->is_sgmii)
+		return cfg == RTE_ETH_LINK_SPEED_AUTONEG ? 0 : -ENOTSUP;
+	if (cfg & RTE_ETH_LINK_SPEED_FIXED) {
+		if (speeds == 0 || (speeds & (speeds - 1)) != 0)
+			return -EINVAL;
+		if (speeds == RTE_ETH_LINK_SPEED_1G)
+			return -ENOTSUP;
+	}
+
+	for (i = 0; i < RTE_DIM(rnpgbe_link_modes); i++) {
+		if (!(hw->supported_link & rnpgbe_link_modes[i].fw_mode))
+			continue;
+		if (cfg == RTE_ETH_LINK_SPEED_AUTONEG || (speeds & rnpgbe_link_modes[i].speed)) {
+			*advertised |= rnpgbe_link_modes[i].fw_mode;
+			speeds &= ~rnpgbe_link_modes[i].speed;
+		}
+	}
+
+	return speeds == 0 && *advertised != 0 ? 0 : -ENOTSUP;
+}
+
 static int
 rnpgbe_dev_configure(struct rte_eth_dev *dev)
 {
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	const struct rte_eth_conf *conf = &dev->data->dev_conf;
+	uint32_t advertised;
+	int ret;
+
+	ret = rnpgbe_link_advertise(&port->hw, conf->link_speeds, &advertised);
+	if (ret != 0)
+		return ret;
 
 	if (conf->txmode.mq_mode != RTE_ETH_MQ_TX_NONE)
 		return -ENOTSUP;
@@ -35,12 +82,16 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 static int
 rnpgbe_dev_rx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
 {
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	int ret;
 
 	if (queue_id >= dev->data->nb_rx_queues ||
 		dev->data->rx_queues[queue_id] == NULL)
 		return -EINVAL;
 
+	if (port->state != RNPGBE_PORT_STARTING && port->state != RNPGBE_PORT_STARTED)
+		return -EBUSY;
+
 	ret = rnpgbe_rx_queue_start(dev->data->rx_queues[queue_id]);
 	if (ret == 0)
 		dev->data->rx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
@@ -50,12 +101,16 @@ rnpgbe_dev_rx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
 static int
 rnpgbe_dev_tx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
 {
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	int ret;
 
 	if (queue_id >= dev->data->nb_tx_queues ||
 		dev->data->tx_queues[queue_id] == NULL)
 		return -EINVAL;
 
+	if (port->state != RNPGBE_PORT_STARTING && port->state != RNPGBE_PORT_STARTED)
+		return -EBUSY;
+
 	ret = rnpgbe_tx_queue_start(dev->data->tx_queues[queue_id]);
 	if (ret == 0)
 		dev->data->tx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
@@ -112,17 +167,207 @@ rnpgbe_dev_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id)
 		dev->data->tx_queues[queue_id] = NULL;
 }
 
+/* Serialize MAC changes and publish the link only after programming it. */
+bool
+rnpgbe_link_apply_locked(struct rte_eth_dev *dev, struct rte_eth_link *link,
+		bool event)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool up = link->link_status == RTE_ETH_LINK_UP;
+	struct rte_eth_link old;
+	int ret;
+
+	/* A status-only poll cannot recover a previous negotiation. */
+	if ((!port->hw.is_sgmii || link->link_autoneg == RTE_ETH_LINK_AUTONEG) &&
+			(!up || link->link_speed == RTE_ETH_SPEED_NUM_UNKNOWN)) {
+		port->hw.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+		port->hw.link_full_duplex = false;
+		link->link_duplex = RTE_ETH_LINK_HALF_DUPLEX;
+	}
+	rte_eth_linkstatus_get(dev, &old);
+	/* An event may require filter replay even after a successful poll. */
+	if (!event && port->link_applied && old.link_status == link->link_status &&
+			old.link_speed == link->link_speed &&
+			old.link_duplex == link->link_duplex &&
+			old.link_autoneg == link->link_autoneg)
+		return false;
+
+	ret = rnpgbe_mac_rx_enable(&port->hw, up && dev->data->nb_rx_queues != 0);
+	/* Restore the receive filter with the MAC running. */
+	if (ret == 0 && up)
+		ret = rnpgbe_mac_filter_replay(&port->hw);
+	if (ret == 0)
+		ret = rnpgbe_hw_tx_drop_set(&port->hw, !up);
+	port->link_applied = ret == 0;
+	if (ret != 0) {
+		RNPGBE_LOG(ERR, "failed to apply link state: %d", ret);
+		rnpgbe_mac_rx_enable(&port->hw, false);
+		rnpgbe_hw_tx_drop_set(&port->hw, true);
+		link->link_status = RTE_ETH_LINK_DOWN;
+		link->link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+		link->link_duplex = RTE_ETH_LINK_HALF_DUPLEX;
+	}
+	rnpgbe_fw_mark_link_status(&port->hw, link->link_status == RTE_ETH_LINK_UP,
+		link->link_speed, link->link_duplex == RTE_ETH_LINK_FULL_DUPLEX);
+	rte_eth_linkstatus_set(dev, link);
+	return old.link_status != link->link_status || old.link_speed != link->link_speed ||
+		old.link_duplex != link->link_duplex || old.link_autoneg != link->link_autoneg;
+}
+
+static void
+rnpgbe_link_events_set_locked(struct rnpgbe_eth_port *port, bool enable)
+{
+	port->link_generation++;
+	port->link_applied = false;
+	port->link_events_enabled = enable;
+}
+
 static int
-rnpgbe_dev_start(struct rte_eth_dev *dev)
+rnpgbe_link_shutdown(struct rte_eth_dev *dev);
+
+static int
+rnpgbe_link_start(struct rte_eth_dev *dev)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
-	uint16_t queue_id;
-	int stop_ret;
 	int ret;
 
+	rte_spinlock_lock(&port->event_poll_lock);
+	if (port->state != RNPGBE_PORT_STARTING && port->state != RNPGBE_PORT_STARTED) {
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return -EBUSY;
+	}
+	if (port->link_events_enabled) {
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return 0;
+	}
+	ret = rnpgbe_mac_configure(&port->hw, dev->data->mtu > RTE_ETHER_MTU);
+	if (ret == 0)
+		ret = rnpgbe_mac_tx_enable(&port->hw, true);
+	if (ret == 0)
+		rnpgbe_link_events_set_locked(port, true);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	if (ret != 0)
+		return ret;
 	ret = rnpgbe_fw_set_interface_state(&port->hw, true);
+	if (ret != 0)
+		goto events_down;
+	return 0;
+
+events_down:
+	rnpgbe_link_shutdown(dev);
+	return ret;
+}
+
+static int
+rnpgbe_dev_set_link_up(struct rte_eth_dev *dev)
+{
+	if (!dev->data->dev_started)
+		return -EINVAL;
+	return rnpgbe_link_start(dev);
+}
+
+static void
+rnpgbe_link_disable_locked(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_eth_link link = {
+		.link_status = RTE_ETH_LINK_DOWN,
+		.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN,
+		.link_duplex = RTE_ETH_LINK_HALF_DUPLEX,
+		.link_autoneg = rnpgbe_link_autoneg(port, dev->data->dev_conf.link_speeds),
+	};
+
+	if (!port->hw.is_sgmii || link.link_autoneg == RTE_ETH_LINK_AUTONEG) {
+		port->hw.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+		port->hw.link_full_duplex = false;
+	}
+	rnpgbe_link_events_set_locked(port, false);
+	rte_eth_linkstatus_set(dev, &link);
+}
+
+static int
+rnpgbe_link_shutdown(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	int err;
+	int ret;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	rnpgbe_link_disable_locked(dev);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	ret = rnpgbe_mac_tx_enable(&port->hw, false);
+	err = rnpgbe_mac_rx_enable(&port->hw, false);
+	if (ret == 0)
+		ret = err;
+	err = rnpgbe_fw_set_interface_state(&port->hw, false);
+	if (ret == 0)
+		ret = err;
+	rnpgbe_fw_mark_link_status(&port->hw, false, 0, false);
+	err = rnpgbe_hw_tx_drop_set(&port->hw, true);
+	if (ret == 0)
+		ret = err;
+
+	return ret;
+}
+
+static int
+rnpgbe_dev_set_link_down(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	/* Keep Tx available for a pending queue drain. */
+	if (port->state == RNPGBE_PORT_STOPPING)
+		return -EBUSY;
+	return rnpgbe_link_shutdown(dev);
+}
+
+static int
+rnpgbe_speed_link_setup(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint32_t speed_cfg = dev->data->dev_conf.link_speeds;
+	uint32_t advertised;
+	uint32_t speed = RTE_ETH_SPEED_NUM_NONE;
+	bool autoneg = (speed_cfg & RTE_ETH_LINK_SPEED_FIXED) == 0;
+	bool full_duplex = true;
+	int ret;
+
+	ret = rnpgbe_link_advertise(&port->hw, speed_cfg, &advertised);
 	if (ret != 0)
 		return ret;
+	if (autoneg) {
+		port->hw.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+		port->hw.link_full_duplex = false;
+		if (!port->hw.is_sgmii)
+			return 0;
+	} else {
+		speed = speed_cfg & (RTE_ETH_LINK_SPEED_10M | RTE_ETH_LINK_SPEED_10M_HD) ?
+			RTE_ETH_SPEED_NUM_10M : RTE_ETH_SPEED_NUM_100M;
+		full_duplex = !(speed_cfg & (RTE_ETH_LINK_SPEED_10M_HD |
+			RTE_ETH_LINK_SPEED_100M_HD));
+	}
+
+	ret = rnpgbe_fw_set_link_posted(&port->hw, advertised, autoneg,
+		speed, full_duplex);
+	if (ret == 0 && !autoneg) {
+		port->hw.link_speed = speed;
+		port->hw.link_full_duplex = full_duplex;
+	}
+
+	return ret;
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
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->state = RNPGBE_PORT_STARTING;
+	rte_spinlock_unlock(&port->event_poll_lock);
 
 	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
 		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
@@ -142,9 +387,18 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 		if (ret != 0)
 			goto stop_tx;
 	}
+	ret = rnpgbe_speed_link_setup(dev);
+	if (ret != 0)
+		goto stop_tx;
+	ret = rnpgbe_link_start(dev);
+	if (ret != 0)
+		goto stop_tx;
 
+	rte_spinlock_lock(&port->event_poll_lock);
 	dev->rx_pkt_burst = rnpgbe_rx_burst;
 	dev->tx_pkt_burst = rnpgbe_tx_burst;
+	port->state = RNPGBE_PORT_STARTED;
+	rte_spinlock_unlock(&port->event_poll_lock);
 	return 0;
 
 stop_tx:
@@ -165,16 +419,27 @@ rnpgbe_port_quiesce(struct rte_eth_dev *dev)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	int ret;
-	int err;
+
+	/* ethdev retains dev_started on failure so stop can be retried. */
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->state = RNPGBE_PORT_STOPPING;
+	rnpgbe_link_disable_locked(dev);
+	rte_spinlock_unlock(&port->event_poll_lock);
 
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	ret = rnpgbe_mac_rx_enable(&port->hw, false);
+	if (ret != 0)
+		return ret;
 	ret = rnpgbe_stop_queues(dev);
 	if (ret != 0)
 		return ret;
-	err = rnpgbe_fw_set_interface_state(&port->hw, false);
-	if (ret == 0)
-		ret = err;
+	ret = rnpgbe_link_shutdown(dev);
+	if (ret == 0) {
+		rte_spinlock_lock(&port->event_poll_lock);
+		port->state = RNPGBE_PORT_STOPPED;
+		rte_spinlock_unlock(&port->event_poll_lock);
+	}
 	return ret;
 }
 
@@ -226,21 +491,62 @@ rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	struct rte_eth_link link = {
-		.link_duplex = RTE_ETH_LINK_FULL_DUPLEX,
-		.link_autoneg = RTE_ETH_LINK_FIXED,
+		.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN,
+		.link_duplex = RTE_ETH_LINK_HALF_DUPLEX,
 	};
+	uint64_t generation;
 	struct rnpgbe_fw_lane_status lane = {0};
 	bool link_up;
 	int ret;
 
 	RTE_SET_USED(wait_to_complete);
+	rte_spinlock_lock(&port->event_poll_lock);
+	if (!port->link_events_enabled) {
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return -1;
+	}
+	generation = port->link_generation;
+	rte_spinlock_unlock(&port->event_poll_lock);
+
 	ret = rnpgbe_fw_get_lane_status(&port->hw, &lane);
 	if (ret != 0)
 		return ret;
 	link_up = (lane.flags & RNPGBE_FW_LANE_LINK_UP) != 0;
 
+	rte_spinlock_lock(&port->event_poll_lock);
+	/* Discard stale replies before updating the negotiated mode. */
+	if (generation != port->link_generation) {
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return -1;
+	}
+	port->lane_autoneg = (lane.flags & RNPGBE_FW_LANE_AUTONEG) != 0;
 	link.link_status = link_up ? RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
-	return rte_eth_linkstatus_set(dev, &link);
+	if (link_up && port->hw.is_sgmii &&
+			!(dev->data->dev_conf.link_speeds & RTE_ETH_LINK_SPEED_FIXED)) {
+		if (!rnpgbe_sgmii_mode(&port->hw, &link, lane.speed,
+				(lane.flags & RNPGBE_FW_LANE_FULL_DUPLEX) != 0)) {
+			rte_spinlock_unlock(&port->event_poll_lock);
+			return -1;
+		}
+	} else if (link_up && !port->hw.is_sgmii) {
+		if (lane.speed == 0 || lane.speed == RTE_ETH_SPEED_NUM_UNKNOWN) {
+			rte_spinlock_unlock(&port->event_poll_lock);
+			return -1;
+		}
+		link.link_speed = lane.speed;
+		link.link_duplex = (lane.flags & RNPGBE_FW_LANE_FULL_DUPLEX) ?
+			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
+		port->hw.link_speed = link.link_speed;
+		port->hw.link_full_duplex = link.link_duplex == RTE_ETH_LINK_FULL_DUPLEX;
+	} else if (link_up) {
+		link.link_speed = port->hw.link_speed;
+		link.link_duplex = port->hw.link_full_duplex ?
+			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
+	}
+	link.link_autoneg = rnpgbe_link_autoneg(port, dev->data->dev_conf.link_speeds);
+	ret = rnpgbe_link_apply_locked(dev, &link, false) ? 0 : -1;
+	rte_spinlock_unlock(&port->event_poll_lock);
+	return ret;
 }
 
 static void
@@ -377,7 +683,13 @@ rnpgbe_stats_reset(struct rte_eth_dev *dev)
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
-	RTE_SET_USED(dev);
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	unsigned int i;
+
+	for (i = 0; i < RTE_DIM(rnpgbe_link_modes); i++) {
+		if (port->hw.supported_link & rnpgbe_link_modes[i].fw_mode)
+			info->speed_capa |= rnpgbe_link_modes[i].speed;
+	}
 
 	info->max_rx_queues = RNPGBE_MAX_RX_QUEUES;
 	info->max_tx_queues = RNPGBE_MAX_TX_QUEUES;
@@ -426,6 +738,8 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_start = rnpgbe_dev_start,
 	.dev_stop = rnpgbe_dev_stop,
 	.dev_close = rnpgbe_dev_close,
+	.dev_set_link_up = rnpgbe_dev_set_link_up,
+	.dev_set_link_down = rnpgbe_dev_set_link_down,
 	.dev_infos_get = rnpgbe_dev_infos_get,
 	.link_update = rnpgbe_link_update,
 	.stats_get = rnpgbe_stats_get,
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
index 9f27f2015e..b69d8e4d41 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
@@ -7,6 +7,10 @@
 
 struct rnpgbe_eth_port;
 struct rte_eth_dev;
+struct rte_eth_link;
+
+bool rnpgbe_link_apply_locked(struct rte_eth_dev *dev,
+		struct rte_eth_link *link, bool event);
 
 void rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port,
 		struct rte_eth_dev *dev);
-- 
2.43.0


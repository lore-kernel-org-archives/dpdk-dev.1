Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEF5606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:25:20 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id AC77340E5F;
	Sat, 19 Dec 2026 11:23:08 +0100 (CET)
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
 by mails.dpdk.org (Postfix) with ESMTPS id 8CFCF40DD6
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:23:04 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675748t66e495ae
X-QQ-Originating-IP: QOL7IyA5w/9bc6cFaWU1Kc5WpF3dz/31iMSgdIvftLg=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12496542073326736516
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 24/26] net/rnpgbe: add MAC flow control
Date: Sat, 19 Dec 2026 18:21:27 +0800
Message-ID: <920B4CD06404A97B+20261219102129.927297-25-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MvEJ+bjyN/5DzPKNAN4PHec8cilB2qSO7v5nv0XKa3+WIcT7+3keWVSx
 a3D6uW9yIMTIG7nVfxw3nL7jFfEypM6mNUHr7NHDXGlvpSuOgdZ6TTOq6FE+tT9UBR0EQxp
 /e/rDHfwBmnuKIkvqPGIv2KJ+sdxnVpSosIN5Uw1zLch2LF3hyOPOKRYnsEKC9Gl/+wHjbw
 8lmNhxrpWMaaOxu9AVxC6ptB2ep6CQwlZNm5UCrqbtvFObD6B3qewPufeRlGsfd599Nwj1t
 9SOrDNzASEZM839i3JgP0zqf/1z+HpFoWzmJsPDF66mmHOhR8axgTxeD3EwwNGoyCaqL1JT
 8u6hWsIbaKPFxURzYHkkxgr+sJJEkYd8Fg5HruaTq9GBj157n37XJGIPOTkh49mBGHxenbc
 mYP/+UOmD0AVhDlryacWMM31RmRLdtRV2j9sxmPj91DlNbvELz/ir67lfg0SXwiYDidymd8
 cZooL9qYQwdXnOwvC4SCfzHqqA3lTyZF0qELoOQ0qKLsrv2tQUMebLCMervRk4+igL8DuB7
 1fbrO6/LyD/FYR5Rpn4WsjDOniUwn4ptgQeUWdrFZtAAqzGcXNweCTQ551/RO4+LlwiWA6f
 SNd+cQR3eiawChqer6qsIW++vhg5Cdqmmyne2c6u2N+u6GAnvvcB1kFiusKQjBk0SWxSZ5v
 5X4/+x0gYOcIlKHNqLV75Agua1px5S+/PIy5O1wVHpOhPEEwaqT93olfS6Crrg8rVD3elCc
 T2icJIoqbogGwfwqrAHEJBFd3dTc1gWQGCy5VEy12b+0lSYfWy4lRWpClwxDwOZSjexMOH/
 UDV0upQavP5iFP5UOY83tH1YEgLnh5dVjDSJcBUSNWlKl8XTzCz56mfkkSqBpzsnB+1Vagl
 w4UoHCkTl0a6Jbb82lZxQG/FjD1Qxq7euWRGm2nrXkQBcSVVk6XSsFYwVgWqjr8xJ7FJVot
 2TAGa5wDZBAFAVMf/l1mekdjuUlgw8ArpF5ccGgX1vPETKUHa4dGT9bIlNF5aWSJdynMkId
 w66b4SyxLmDUliNBw96nud+az1yKn6A0HhtV8VdJYENUZcAk51xll+oYq9L1caJBgV1Hv0K
 KoRHC19UU/0
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

Support MAC pause-frame configuration through ethdev.
Reject unsupported pause auto-negotiation and explicit XON
requests.

Serialize updates to the MAC filter register with link event
processing.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini  |  1 +
 doc/guides/nics/rnpgbe.rst           |  2 ++
 drivers/net/rnpgbe/base/rnpgbe_mac.c | 46 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_mac.h |  3 ++
 drivers/net/rnpgbe/rnpgbe.h          |  3 +-
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c  | 39 +++++++++++++++++++++++
 6 files changed, 93 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 012bb14b0d..d1ddcd1e75 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -20,6 +20,7 @@ RSS hash             = Y
 RSS key update       = Y
 RSS reta update      = Y
 VLAN filter          = Y
+Flow control         = Y
 VLAN offload         = P
 Packet type parsing  = P
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index c13382846c..3fdb44c9c0 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -96,6 +96,8 @@ packet types are not reported by this PMD. Applications can query these
 types with ``rte_eth_dev_get_supported_ptypes``.
 
 The Tx datapath supports VLAN insertion.
+MAC flow control can be queried and configured through the ethdev flow-control
+operations. Pause autonegotiation and explicit XON requests are unsupported.
 For ports reported as SGMII by firmware, set ``link_speeds`` to zero
 to advertise all supported modes or select a subset of 10 Mbps and
 100 Mbps half- and full-duplex
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index 72609edf76..285987591d 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -20,6 +20,14 @@
 #define RNPGBE_GMAC_STANDARD_FRAME		(UINT32_C(1) << 27)
 #define RNPGBE_GMAC_RX_ENABLE			(UINT32_C(1) << 2)
 #define RNPGBE_GMAC_TX_ENABLE			(UINT32_C(1) << 3)
+#define RNPGBE_GMAC_FLOW_CONTROL		0x18
+#define RNPGBE_GMAC_FILTER_PCF			(UINT32_C(3) << 6)
+#define RNPGBE_GMAC_FILTER_PCF_NO_PAUSE		(UINT32_C(1) << 6)
+#define RNPGBE_GMAC_FLOW_RX_ENABLE		(UINT32_C(1) << 2)
+#define RNPGBE_GMAC_FLOW_TX_ENABLE		(UINT32_C(1) << 1)
+#define RNPGBE_GMAC_FLOW_PAUSE_TIME_SHIFT	16
+#define RNPGBE_RX_FC_HI_WATER			0x80c0
+#define RNPGBE_RX_FC_LO_WATER			0x80c4
 
 #define RNPGBE_PROMISC_CTRL		0x9110
 #define RNPGBE_PROMISC_MULTICAST	(UINT32_C(1) << 8)
@@ -300,3 +308,41 @@ rnpgbe_mac_tx_enable(struct rnpgbe_hw *hw, bool enable)
 
 	return rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_CONFIG, config);
 }
+
+int
+rnpgbe_mac_flow_ctrl_set(struct rnpgbe_hw *hw, uint8_t mode,
+		uint16_t pause_time, uint32_t high_water, uint32_t low_water,
+		bool ctrl_frame_forward)
+{
+	uint32_t filter;
+	uint32_t flow_ctrl;
+	uint64_t high_water_reg = RNPGBE_ETH_BASE + RNPGBE_RX_FC_HI_WATER;
+	uint64_t low_water_reg = RNPGBE_ETH_BASE + RNPGBE_RX_FC_LO_WATER;
+	int ret;
+
+	if (hw == NULL || mode > 3)
+		return -EINVAL;
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		high_water_reg > hw->bar2_len - sizeof(uint32_t) ||
+		low_water_reg > hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+	flow_ctrl = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_FLOW_CONTROL);
+	flow_ctrl &= ~(RNPGBE_GMAC_FLOW_RX_ENABLE |
+		RNPGBE_GMAC_FLOW_TX_ENABLE | UINT32_C(0xffff0000));
+	if (mode == 1 || mode == 3)
+		flow_ctrl |= RNPGBE_GMAC_FLOW_TX_ENABLE |
+			((uint32_t)pause_time << RNPGBE_GMAC_FLOW_PAUSE_TIME_SHIFT);
+	if (mode == 2 || mode == 3)
+		flow_ctrl |= RNPGBE_GMAC_FLOW_RX_ENABLE;
+	ret = rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_FLOW_CONTROL, flow_ctrl);
+	if (ret != 0)
+		return ret;
+	rnpgbe_bar2_write(hw, high_water_reg, high_water);
+	rnpgbe_bar2_write(hw, low_water_reg, low_water);
+	filter = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_FILTER);
+	filter &= ~RNPGBE_GMAC_FILTER_PCF;
+	if (ctrl_frame_forward)
+		filter |= RNPGBE_GMAC_FILTER_PCF_NO_PAUSE;
+
+	return rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_FILTER, filter);
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
index 762b7d64f7..0d86dd0931 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -30,5 +30,8 @@ uint32_t rnpgbe_mac_read(const struct rnpgbe_hw *hw, uint8_t port_id,
 int rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo);
 int rnpgbe_mac_rx_enable(struct rnpgbe_hw *hw, bool enable);
 int rnpgbe_mac_tx_enable(struct rnpgbe_hw *hw, bool enable);
+int rnpgbe_mac_flow_ctrl_set(struct rnpgbe_hw *hw, uint8_t mode,
+		uint16_t pause_time, uint32_t high_water, uint32_t low_water,
+		bool ctrl_frame_forward);
 
 #endif /* _RNPGBE_MAC_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index e20f4dbd00..b4ff59ec60 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -8,9 +8,9 @@
 #include <stdint.h>
 
 #include <rte_ether.h>
-#include <rte_ethdev.h>
 #include <rte_spinlock.h>
 #include <rte_thread.h>
+#include <rte_ethdev.h>
 
 #include "base/rnpgbe_hw.h"
 #include "base/rnpgbe_rss.h"
@@ -57,6 +57,7 @@ struct rnpgbe_eth_port {
 	uint16_t rss_reta_queues;
 	struct rte_eth_rss_conf rss_conf;
 	uint8_t rss_key[RNPGBE_RSS_KEY_SIZE];
+	struct rte_eth_fc_conf flow_ctrl;
 	uint32_t vlan_table[RNPGBE_VLAN_FILTER_WORDS];
 };
 
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index 277cfbd33c..fb6b7306f0 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -117,6 +117,43 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+rnpgbe_flow_ctrl_get(struct rte_eth_dev *dev, struct rte_eth_fc_conf *fc_conf)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	if (fc_conf == NULL)
+		return -EINVAL;
+	rte_spinlock_lock(&port->event_poll_lock);
+	*fc_conf = port->flow_ctrl;
+	rte_spinlock_unlock(&port->event_poll_lock);
+
+	return 0;
+}
+
+static int
+rnpgbe_flow_ctrl_set(struct rte_eth_dev *dev,
+		struct rte_eth_fc_conf *fc_conf)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	int ret;
+
+	if (fc_conf == NULL || fc_conf->mode > RTE_ETH_FC_FULL || fc_conf->autoneg)
+		return -EINVAL;
+	if (fc_conf->send_xon)
+		return -ENOTSUP;
+	/* Link events replay the same GMAC filter register. */
+	rte_spinlock_lock(&port->event_poll_lock);
+	ret = rnpgbe_mac_flow_ctrl_set(&port->hw, fc_conf->mode,
+		fc_conf->pause_time, fc_conf->high_water, fc_conf->low_water,
+		fc_conf->mac_ctrl_frame_fwd);
+	if (ret == 0)
+		port->flow_ctrl = *fc_conf;
+	rte_spinlock_unlock(&port->event_poll_lock);
+
+	return ret;
+}
+
 static int
 rnpgbe_dev_rx_queue_start(struct rte_eth_dev *dev, uint16_t queue_id)
 {
@@ -1455,6 +1492,8 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.vlan_filter_set = rnpgbe_dev_vlan_filter_set,
 	.vlan_offload_set = rnpgbe_vlan_offload_set,
 	.vlan_strip_queue_set = rnpgbe_dev_vlan_strip_queue_set,
+	.flow_ctrl_get = rnpgbe_flow_ctrl_get,
+	.flow_ctrl_set = rnpgbe_flow_ctrl_set,
 	.mtu_set = rnpgbe_mtu_set,
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
-- 
2.43.0


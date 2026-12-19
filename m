Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE72A606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:25:13 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BDDC740E45;
	Sat, 19 Dec 2026 11:23:07 +0100 (CET)
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
 by mails.dpdk.org (Postfix) with ESMTPS id BAD0040E0A
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:23:03 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675752t456d7cfc
X-QQ-Originating-IP: K3NLEht5tGVucOApGQETY2uq91r5uWSBKJ6iafYStD4=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6404205145529302362
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 26/26] net/rnpgbe: add extended statistics
Date: Sat, 19 Dec 2026 18:21:29 +0800
Message-ID: <9159142E00886540+20261219102129.927297-27-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MPSjHV7KTINVLPpDSSTFZxQ4Q31h0xqmAiVseIq+1aSvpMx4hqaKuDrH
 tCGFE3BCkRQEt1GqKWJZ+h2ZHQaS85ismUVX2kc4suNr9qlR2Ncp9FUHbqvT171eJgKIyFH
 NhnRh8nWQ75JR6k0MUHVXB14u3pyh6EADYlpEVjGD/HnvoxOgU3GqKr6rtcRBNSbJTkPyI+
 AvRn9F3pC/IDXB4DhMx9Ame1JWq/Hur3+j5Ev/Qr2T2pNBcE52sZ9jtSLjy1N11pah3aGKM
 1yvtIf2cCXKWxI6FVt+ty4sjBpN4ueVMIvjoOy6MMr8YtuH6wlvImxA/iEP+mCd6fsCTPAR
 1XdzppSQCGYR2LLrWNLaYBclE7CqUBxPhXkXGh16aAE3wE6xcML6KsNRjfak0S/SufJr4pk
 K8hCQdLSjqcGgC0SnQAFxoKfzxsk5fxOciMbbdXc1Kq2TBL5WF37fS2G9oFulWE2nPeucUH
 1UcMp04MtscYSrY6CBgXB7EaIaibH6Mhwe7+2dXcoZLkcUxf0CmO74F2Z3GRPKgqxP1NHrl
 4DTcIR7dpslwXDGQ6h2CItJd1y4fbJbp+rdDzQXsAo4StondBNKclNe4D3tPytsTcU7yIPQ
 xpffHSShj2TGRXxmYzPaC6w/rtKsnWCWyRAtKED9LTURLPOm5w2X942xttxet2HdKqS+Gey
 aiQBNLV3KYRzwWPTvokWWogE7I0PzPV6a2/Tdnu/v/2hO8Ek8Q60twTWB/1ANKFcytsylIg
 2Q1nWWrs0xBsbwp9KO/UIkpNgbHVtAwcDCkVBxVqKiMbz8LmDwzVT/oEIgJLM9kCo2p8sff
 iUc3ECt3a0fZD61Zarcn6fa2MJuZsSmv8DNuIDBtpETMcp5Ss/qxxG2jzx1RrPWWoLEXAyf
 8SKmsZlhCV5zlrx2t3LWgS49gMvC/nFiKDvHKppk9ZnkHud9tqg/0G9NKjw534Jjn/VGO2e
 WnGtJHSQMf7pi2BvIwMNDQWqwtNLAFivVfBh015bD7KxPxwU3j2DoPwh3420U72XDnxMqCa
 91tJAu3+Dg1tK9E0S12sySsmhEMNAyoaEh8mZFKTujmGlHwtSVz5nRT2H7WNWiwSzSFM3YB
 u01BCXe8LUv1UPD+yOOe+x2JrWyma1wnqFgpojJlbdz
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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

Periodically sample 32-bit MAC counters and accumulate their
deltas in software to account for counter wraparound.

Report totals relative to port start or the most recent
xstats reset.

Expose fw_link_query_fault to report three consecutive
firmware link query failures. Clear the flag on a successful
query or link shutdown. Resetting statistics leaves it unchanged.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini  |   1 +
 doc/guides/nics/rnpgbe.rst           |  18 +++
 drivers/net/rnpgbe/base/rnpgbe_mac.c |  15 ++
 drivers/net/rnpgbe/base/rnpgbe_mac.h |   1 +
 drivers/net/rnpgbe/rnpgbe.h          |  14 +-
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c  | 216 +++++++++++++++++++++++++++
 6 files changed, 264 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index a3cae5bae7..d2b8536e72 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -26,3 +26,4 @@ Packet type parsing  = P
 L3 checksum offload  = Y
 L4 checksum offload  = Y
 Stats per queue      = Y
+Extended stats       = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index a98637aa67..0b48dc8ccb 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -154,3 +154,21 @@ autonegotiation mode, the link event reports the speed and duplex resolved by
 the local PHY. If the link partner is forced, the local PHY may resolve the
 duplex as half-duplex through parallel detection because the partner's forced
 duplex is not advertised.
+
+The ``fw_link_query_fault`` extended statistic is a per-port status flag.
+It becomes 1 after three consecutive firmware link query failures.
+A successful query, administrative link shutdown or port stop clears it.
+Resetting statistics does not clear it. Failed queries leave the last
+reported link unchanged. The flag reflects queries performed by the PMD.
+A value of 0 does not guarantee firmware health. Reading the flag does
+not trigger a query.
+
+MAC receive and transmit hardware counters are available through the
+ethdev extended statistics interface. The counters are reported as deltas
+from device start or the most recent extended-statistics reset.
+The PMD samples the 32-bit hardware counters every second while the device
+is started and accumulates them in 64-bit software counters, independently
+of application statistics queries. Sampling must run before a hardware
+counter completes a full wrap; prolonged scheduling stalls can lose wraps.
+Device stop cancels the statistics alarm, and device close synchronously
+unregisters the interrupt callback before releasing port resources.
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index 285987591d..5dbc0301ee 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -21,6 +21,10 @@
 #define RNPGBE_GMAC_RX_ENABLE			(UINT32_C(1) << 2)
 #define RNPGBE_GMAC_TX_ENABLE			(UINT32_C(1) << 3)
 #define RNPGBE_GMAC_FLOW_CONTROL		0x18
+#define RNPGBE_GMAC_MMC_CONTROL			0x100
+#define RNPGBE_GMAC_MMC_STOP_ROLLOVER		(UINT32_C(1) << 1)
+#define RNPGBE_GMAC_MMC_RESET_ON_READ		(UINT32_C(1) << 2)
+#define RNPGBE_GMAC_MMC_FREEZE			(UINT32_C(1) << 3)
 #define RNPGBE_GMAC_FILTER_PCF			(UINT32_C(3) << 6)
 #define RNPGBE_GMAC_FILTER_PCF_NO_PAUSE		(UINT32_C(1) << 6)
 #define RNPGBE_GMAC_FLOW_RX_ENABLE		(UINT32_C(1) << 2)
@@ -221,6 +225,17 @@ rnpgbe_mac_write(const struct rnpgbe_hw *hw, uint8_t port_id,
 	return 0;
 }
 
+int
+rnpgbe_mac_stats_configure(struct rnpgbe_hw *hw)
+{
+	uint32_t control;
+
+	control = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_MMC_CONTROL);
+	control &= ~(RNPGBE_GMAC_MMC_STOP_ROLLOVER |
+		RNPGBE_GMAC_MMC_RESET_ON_READ | RNPGBE_GMAC_MMC_FREEZE);
+	return rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_MMC_CONTROL, control);
+}
+
 static bool
 rnpgbe_mac_config_invalid(uint32_t config)
 {
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
index 0d86dd0931..df86bc1200 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -28,6 +28,7 @@ int rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
 uint32_t rnpgbe_mac_read(const struct rnpgbe_hw *hw, uint8_t port_id,
 		uint32_t offset);
 int rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo);
+int rnpgbe_mac_stats_configure(struct rnpgbe_hw *hw);
 int rnpgbe_mac_rx_enable(struct rnpgbe_hw *hw, bool enable);
 int rnpgbe_mac_tx_enable(struct rnpgbe_hw *hw, bool enable);
 int rnpgbe_mac_flow_ctrl_set(struct rnpgbe_hw *hw, uint8_t mode,
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index b4ff59ec60..d6f150ee94 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -5,17 +5,21 @@
 #ifndef _RNPGBE_H_
 #define _RNPGBE_H_
 
+#include <pthread.h>
+#include <stdbool.h>
 #include <stdint.h>
 
 #include <rte_ether.h>
+#include <rte_ethdev.h>
 #include <rte_spinlock.h>
 #include <rte_thread.h>
-#include <rte_ethdev.h>
 
 #include "base/rnpgbe_hw.h"
 #include "base/rnpgbe_rss.h"
 #include "base/rnpgbe_vlan.h"
 
+#define RNPGBE_MAC_XSTATS_MAX 64
+
 #define RNPGBE_LINK_QUERY_LIMIT 3
 
 enum rnpgbe_port_state {
@@ -59,6 +63,14 @@ struct rnpgbe_eth_port {
 	uint8_t rss_key[RNPGBE_RSS_KEY_SIZE];
 	struct rte_eth_fc_conf flow_ctrl;
 	uint32_t vlan_table[RNPGBE_VLAN_FILTER_WORDS];
+	struct {
+		rte_spinlock_t lock;
+		uint32_t last[RNPGBE_MAC_XSTATS_MAX];
+		uint64_t total[RNPGBE_MAC_XSTATS_MAX];
+		bool initialized;
+		bool polling;
+		bool retry;
+	} mac_xstats;
 };
 
 static inline uint8_t
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index c5f4615cac..69d7c4e865 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -7,6 +7,7 @@
 #include <rte_cycles.h>
 #include <rte_mbuf.h>
 #include <rte_ether.h>
+#include <rte_string_fns.h>
 
 #include <errno.h>
 #include <string.h>
@@ -26,6 +27,7 @@
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
 #define RNPGBE_MAX_FRAME_LEN 9722
+#define RNPGBE_XSTATS_INTERVAL_US UINT64_C(1000000)
 #define RNPGBE_VLAN_OVERHEAD (2 * RTE_VLAN_HLEN)
 
 #define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
@@ -43,10 +45,72 @@
 		RTE_ETH_TX_OFFLOAD_TCP_CKSUM | \
 		RTE_ETH_TX_OFFLOAD_SCTP_CKSUM)
 
+struct rnpgbe_mac_xstat {
+	const char *name;
+	uint32_t offset;
+};
+
+static const struct rnpgbe_mac_xstat rnpgbe_mac_xstats[] = {
+	{"mac_rx_frames", 0x0180},
+	{"mac_rx_bytes", 0x0184},
+	{"mac_rx_good_bytes", 0x0188},
+	{"mac_rx_broadcast", 0x018c},
+	{"mac_rx_multicast", 0x0190},
+	{"mac_rx_crc_errors", 0x0194},
+	{"mac_rx_alignment_errors", 0x0198},
+	{"mac_rx_runt_errors", 0x019c},
+	{"mac_rx_jabber_errors", 0x01a0},
+	{"mac_rx_undersize", 0x01a4},
+	{"mac_rx_oversize", 0x01a8},
+	{"mac_rx_64_bytes", 0x01ac},
+	{"mac_rx_65_to_127_bytes", 0x01b0},
+	{"mac_rx_128_to_255_bytes", 0x01b4},
+	{"mac_rx_256_to_511_bytes", 0x01b8},
+	{"mac_rx_512_to_1023_bytes", 0x01bc},
+	{"mac_rx_1024_to_max_bytes", 0x01c0},
+	{"mac_rx_unicast", 0x01c4},
+	{"mac_rx_length_errors", 0x01c8},
+	{"mac_rx_out_of_range", 0x01cc},
+	{"mac_rx_pause", 0x01d0},
+	{"mac_rx_fifo_overflow", 0x01d4},
+	{"mac_rx_vlan", 0x01d8},
+	{"mac_rx_watchdog_errors", 0x01dc},
+	{"mac_rx_receive_errors", 0x01e0},
+	{"mac_rx_good_control", 0x01e4},
+	{"mac_tx_bytes", 0x0114},
+	{"mac_tx_frames", 0x0118},
+	{"mac_tx_broadcast", 0x011c},
+	{"mac_tx_multicast", 0x0120},
+	{"mac_tx_64_bytes", 0x0124},
+	{"mac_tx_65_to_127_bytes", 0x0128},
+	{"mac_tx_128_to_255_bytes", 0x012c},
+	{"mac_tx_256_to_511_bytes", 0x0130},
+	{"mac_tx_512_to_1023_bytes", 0x0134},
+	{"mac_tx_1024_to_max_bytes", 0x0138},
+	{"mac_tx_unicast", 0x013c},
+	{"mac_tx_all_multicast", 0x0140},
+	{"mac_tx_all_broadcast", 0x0144},
+	{"mac_tx_underflow_errors", 0x0148},
+	{"mac_tx_good_bytes", 0x0164},
+	{"mac_tx_good_frames", 0x0168},
+	{"mac_tx_excess_deferral", 0x016c},
+	{"mac_tx_pause", 0x0170},
+	{"mac_tx_vlan", 0x0174},
+	{"mac_tx_oversize", 0x0178},
+};
+
+#define RNPGBE_MAC_XSTATS_COUNT RTE_DIM(rnpgbe_mac_xstats)
+
+static_assert(RNPGBE_MAC_XSTATS_COUNT <= RNPGBE_MAC_XSTATS_MAX,
+		"RNPGBE MAC xstats state is too small");
+
 static int rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
 static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
 static int rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask);
 static int rnpgbe_vlan_strip_replay(struct rte_eth_dev *dev);
+static void rnpgbe_mac_xstats_reset(struct rnpgbe_eth_port *port);
+static int rnpgbe_mac_xstats_start(struct rnpgbe_eth_port *port);
+static void rnpgbe_mac_xstats_stop(struct rnpgbe_eth_port *port);
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
 static int rnpgbe_rss_configure(struct rte_eth_dev *dev);
@@ -665,6 +729,9 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 	if (ret != 0)
 		goto stop_tx;
 	ret = rnpgbe_link_start(dev);
+	if (ret != 0)
+		goto stop_tx;
+	ret = rnpgbe_mac_xstats_start(port);
 	if (ret != 0)
 		goto stop_tx;
 
@@ -712,6 +779,7 @@ rnpgbe_port_quiesce(struct rte_eth_dev *dev)
 	rnpgbe_refresh_stop(dev);
 	rte_eal_alarm_cancel(rnpgbe_start_lsc, dev);
 
+	rnpgbe_mac_xstats_stop(port);
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
@@ -1424,6 +1492,150 @@ rnpgbe_dev_supported_ptypes_get(struct rte_eth_dev *dev __rte_unused,
 	return rnpgbe_supported_ptypes;
 }
 
+/* Caller holds mac_xstats.lock across the hardware snapshot and accumulation. */
+static void
+rnpgbe_mac_xstats_update(struct rnpgbe_eth_port *port)
+{
+	uint32_t current;
+	unsigned int i;
+
+	for (i = 0; i < RNPGBE_MAC_XSTATS_COUNT; i++) {
+		current = rnpgbe_mac_read(&port->hw, 0,
+			rnpgbe_mac_xstats[i].offset);
+		if (port->mac_xstats.initialized)
+			port->mac_xstats.total[i] +=
+				(uint32_t)(current - port->mac_xstats.last[i]);
+		port->mac_xstats.last[i] = current;
+	}
+	port->mac_xstats.initialized = true;
+}
+
+static void
+rnpgbe_mac_xstats_reset(struct rnpgbe_eth_port *port)
+{
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	port->mac_xstats.initialized = false;
+	rnpgbe_mac_xstats_update(port);
+	memset(port->mac_xstats.total, 0, sizeof(port->mac_xstats.total));
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+}
+
+static void
+rnpgbe_mac_xstats_alarm(void *arg)
+{
+	struct rnpgbe_eth_port *port = arg;
+	int ret;
+
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	if (port->mac_xstats.polling) {
+		rnpgbe_mac_xstats_update(port);
+		ret = rte_eal_alarm_set(RNPGBE_XSTATS_INTERVAL_US,
+			rnpgbe_mac_xstats_alarm, port);
+		if (ret != 0) {
+			port->mac_xstats.polling = false;
+			port->mac_xstats.retry = true;
+			RNPGBE_LOG(ERR, "failed to reschedule MAC statistics: %d", ret);
+		}
+	}
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+}
+
+static int
+rnpgbe_mac_xstats_start(struct rnpgbe_eth_port *port)
+{
+	int ret;
+
+	ret = rnpgbe_mac_stats_configure(&port->hw);
+	if (ret != 0)
+		return ret;
+	rnpgbe_mac_xstats_reset(port);
+	/* Sample independently of application reads, before 32-bit counters wrap. */
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	ret = rte_eal_alarm_set(RNPGBE_XSTATS_INTERVAL_US,
+		rnpgbe_mac_xstats_alarm, port);
+	port->mac_xstats.polling = ret == 0;
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+	return ret;
+}
+
+static void
+rnpgbe_mac_xstats_stop(struct rnpgbe_eth_port *port)
+{
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	port->mac_xstats.polling = false;
+	port->mac_xstats.retry = false;
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+	/* Cancel outside the lock: an executing callback may be waiting for it. */
+	rte_eal_alarm_cancel(rnpgbe_mac_xstats_alarm, port);
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	if (port->mac_xstats.initialized)
+		rnpgbe_mac_xstats_update(port);
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+}
+
+static int
+rnpgbe_xstats_get_names(struct rte_eth_dev *dev,
+			struct rte_eth_xstat_name *xstats_names, unsigned int size)
+{
+	unsigned int i;
+
+	RTE_SET_USED(dev);
+	if (!xstats_names || size <= RNPGBE_MAC_XSTATS_COUNT)
+		return RNPGBE_MAC_XSTATS_COUNT + 1;
+
+	for (i = 0; i < RNPGBE_MAC_XSTATS_COUNT; i++)
+		rte_strscpy(xstats_names[i].name, rnpgbe_mac_xstats[i].name,
+			RTE_ETH_XSTATS_NAME_SIZE);
+	rte_strscpy(xstats_names[i].name, "fw_link_query_fault", RTE_ETH_XSTATS_NAME_SIZE);
+
+	return RNPGBE_MAC_XSTATS_COUNT + 1;
+}
+
+static int
+rnpgbe_xstats_get(struct rte_eth_dev *dev, struct rte_eth_xstat *xstats,
+			unsigned int n)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	unsigned int i;
+
+	if (!xstats || n <= RNPGBE_MAC_XSTATS_COUNT)
+		return RNPGBE_MAC_XSTATS_COUNT + 1;
+	rte_spinlock_lock(&port->mac_xstats.lock);
+	rnpgbe_mac_xstats_update(port);
+	/* Resume periodic sampling after a transient allocation failure. */
+	if (port->mac_xstats.retry && rte_eal_alarm_set(RNPGBE_XSTATS_INTERVAL_US,
+			rnpgbe_mac_xstats_alarm, port) == 0) {
+		port->mac_xstats.retry = false;
+		port->mac_xstats.polling = true;
+	}
+	for (i = 0; i < RNPGBE_MAC_XSTATS_COUNT; i++) {
+		xstats[i].id = i;
+		xstats[i].value = port->mac_xstats.total[i];
+	}
+	rte_spinlock_unlock(&port->mac_xstats.lock);
+
+	xstats[i].id = i;
+	rte_spinlock_lock(&port->event_poll_lock);
+	xstats[i].value = port->link_query_failures == RNPGBE_LINK_QUERY_LIMIT;
+	rte_spinlock_unlock(&port->event_poll_lock);
+
+	return RNPGBE_MAC_XSTATS_COUNT + 1;
+}
+
+static int
+rnpgbe_xstats_reset(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	int ret;
+
+	ret = rnpgbe_stats_reset(dev);
+	if (ret != 0)
+		return ret;
+	rnpgbe_mac_xstats_reset(port);
+
+	return 0;
+}
+
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -1517,6 +1729,9 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
 	.dev_supported_ptypes_get = rnpgbe_dev_supported_ptypes_get,
+	.xstats_get = rnpgbe_xstats_get,
+	.xstats_get_names = rnpgbe_xstats_get_names,
+	.xstats_reset = rnpgbe_xstats_reset,
 	.rx_queue_setup = rnpgbe_rx_queue_setup,
 	.rx_queue_release = rnpgbe_dev_rx_queue_release,
 	.rx_queue_start = rnpgbe_dev_rx_queue_start,
@@ -1534,6 +1749,7 @@ rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port, struct rte_eth_dev *dev)
 {
 	port->port_id = dev->data->port_id;
 	rte_spinlock_init(&port->stats_lock);
+	rte_spinlock_init(&port->mac_xstats.lock);
 	dev->data->dev_flags |= RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS;
 	dev->dev_ops = &rnpgbe_eth_dev_ops;
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
-- 
2.43.0


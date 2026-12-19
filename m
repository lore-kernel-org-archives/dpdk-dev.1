Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD91A606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:25:04 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A15C940E42;
	Sat, 19 Dec 2026 11:23:05 +0100 (CET)
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
 by mails.dpdk.org (Postfix) with ESMTPS id 3C91940DD6
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:23:03 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675750t94e75dfe
X-QQ-Originating-IP: LqxD/Yqck4gXg1InWIW7Jg1YSSElxmVDXz1YBk4lX9I=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10747481981398035943
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 25/26] net/rnpgbe: add Rx and Tx checksum offloads
Date: Sat, 19 Dec 2026 18:21:28 +0800
Message-ID: <74EA0D06A5B80984+20261219102129.927297-26-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NRkWGnbnkwTmeAuTPPOkboODJhZTfq0LPMHSsgWEz/d5xZPEXElaQ34R
 wvtvtDWeiln44FE2lIwRow2d5KKZY3jyHSD4gRhETy+3caSPhyGBXF17dGetfhzLI6/7TIV
 OCLQkMJGywoTDZs/x1nWU4rf94Tvy1s2oVoX7ssOcWqdmbGKmOdX1pR/HytChxvGepE7Vha
 26kpRLvUka/nJ7nLq+NvT+obFBaVE0u9jFGWtDy8vAVJJNwA/s61u79lKrbxWPdrrCQxGxh
 WRaSaBwLFrc7il0i8VeOJm/Z3kE1OQnh4gTK+MRo64thH/m/fbmGSLkHvjuNtYXS1c6/F8h
 OGLY6PnxswazQxVdaN0cbLDq4NWZTANSUT+uHBXAvzgoOvbH2PGwlTDG2H2c1iLW13s+CEQ
 8mT0vb08P31GvE05hkmOspkZiuSMOgXCHgpsaIgIkDFGxLNIz+wE4atVNNBfDqAbM1B5f9+
 XudJr0jGAtJ10kvw8exprAmVoVhrweqOQCMCMlVmLvsvxVaYqAqzc5vX+Tkppq7ThBgk4mt
 dBae4yFXaeUcrCxL6KMmZ3X7sGkZA3ZwRP/yhzoxVEq9V1fbxHdsozb3FuSgh2UrS0gGSf+
 X+bm575eYeMT4+CEHYb58X/GvH7WZQjX63vjkp98nLFlpHRPywhUUS/kWXBlXyX7jdsGvN5
 2jw2qFhSPSrKJ6MT8fQVwFDWzXmO36BcPy7V6j3jcmyQ/S9VklHwBWBFqPtGb/7LgVjeOFw
 vmckkOwz7dWt8rqtTdKBCjx9I4f9RBgVIvNH5jdYYZcfogQp/nMWyyz3tUqdKpJpW3rLDkK
 egfuQEilkq+csxr7BEfCXuOo3URTF4xxerggs2zHDEWYNDh2gorUgqIJkSrcKvbPrR1eE+j
 PKSlXQKAQVr63ZD3zOUj/1n5uCsFZ03uuR11EUtBOtWwIwc7+2+zTCnGwS46dNi7gCMa/Lm
 AH+QqjqnYoo88mFdF/7njWh9Lu/84I25amVq6qQi9luNJ5YVge+hiTt74WcJTdqk8Fsllrv
 P+JgMaQUEYYdPUfYo8JZlL/2sJd3sPWyqajEhezSabxkD9ECI1U0Xd1w9b+xo=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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

Support Rx checksum verification and Tx checksum generation for
IPv4 headers and for TCP, UDP and SCTP over IPv4 and IPv6.

Report Rx checksum status through mbuf offload flags. Prepare
TCP and UDP pseudo-header checksums and initialize the SCTP
checksum field for hardware generation.

Validate header contiguity and segment limits before preparing
or submitting packets.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |   2 +
 doc/guides/nics/rnpgbe.rst          |  44 ++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.c |  31 ++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h |   2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c |  24 ++-
 drivers/net/rnpgbe/rnpgbe_rxtx.c    | 237 +++++++++++++++++++++++++++-
 drivers/net/rnpgbe/rnpgbe_rxtx.h    |  11 ++
 7 files changed, 344 insertions(+), 7 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index d1ddcd1e75..a3cae5bae7 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -23,4 +23,6 @@ VLAN filter          = Y
 Flow control         = Y
 VLAN offload         = P
 Packet type parsing  = P
+L3 checksum offload  = Y
+L4 checksum offload  = Y
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 3fdb44c9c0..a98637aa67 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -96,6 +96,50 @@ packet types are not reported by this PMD. Applications can query these
 types with ``rte_eth_dev_get_supported_ptypes``.
 
 The Tx datapath supports VLAN insertion.
+
+Checksum offload
+----------------
+
+The PMD advertises the following checksum offloads through
+``rte_eth_dev_info``:
+
+* Rx: ``RTE_ETH_RX_OFFLOAD_IPV4_CKSUM``,
+  ``RTE_ETH_RX_OFFLOAD_UDP_CKSUM``, ``RTE_ETH_RX_OFFLOAD_TCP_CKSUM``, and
+  ``RTE_ETH_RX_OFFLOAD_SCTP_CKSUM``.
+* Tx: ``RTE_ETH_TX_OFFLOAD_IPV4_CKSUM``,
+  ``RTE_ETH_TX_OFFLOAD_UDP_CKSUM``, ``RTE_ETH_TX_OFFLOAD_TCP_CKSUM``, and
+  ``RTE_ETH_TX_OFFLOAD_SCTP_CKSUM``.
+
+For Rx, IPv4 header validation is enabled with
+``RTE_ETH_RX_OFFLOAD_IPV4_CKSUM``. The PMD reports
+``RTE_MBUF_F_RX_IP_CKSUM_GOOD`` or ``RTE_MBUF_F_RX_IP_CKSUM_BAD`` for IPv4
+packets according to the descriptor status. It reports
+``RTE_MBUF_F_RX_L4_CKSUM_GOOD`` or ``RTE_MBUF_F_RX_L4_CKSUM_BAD`` for the
+enabled TCP, UDP, or SCTP checksum check. IPv6 packets receive the L4 result
+when a corresponding L4 offload is enabled; no IPv4 header checksum flag is
+set for IPv6, and packets without an enabled or recognized checksum offload
+leave the checksum flags unset.
+
+For Tx, set ``RTE_MBUF_F_TX_IP_CKSUM`` with ``RTE_MBUF_F_TX_IPV4`` when the
+IPv4 header checksum should be generated. For TCP, UDP, or SCTP, set the
+corresponding ``RTE_MBUF_F_TX_TCP_CKSUM``, ``RTE_MBUF_F_TX_UDP_CKSUM``, or
+``RTE_MBUF_F_TX_SCTP_CKSUM`` flag together with either
+``RTE_MBUF_F_TX_IPV4`` or ``RTE_MBUF_F_TX_IPV6``. Applications should provide
+the packet ``l2_len`` and ``l3_len`` fields when requesting these offloads.
+The first segment must contain the headers needed for checksum preparation,
+including the fixed TCP, UDP or SCTP header for L4 offload.
+The PMD rejects split headers but accepts segmented payloads.
+The ``l4_len`` field may be zero.
+Tx accepts up to 32 segments per packet.
+Prepare SCTP checksums before sharing packet data.
+Direct Tx requires a zero SCTP checksum for shared, indirect or external buffers.
+``rte_eth_tx_prepare`` rejects unsupported offload flags, conflicting IPv4 and
+IPv6 flags, an IPv4 header checksum request for IPv6, and checksum requests
+without an IP version. IPv6 header checksum generation, outer or tunneled
+checksum offloads, and TSO are not advertised by this PMD.
+
+N500 hardware validation covers IPv4 and IPv6 TCP, UDP, and SCTP Rx good/bad
+metadata and the corresponding Tx wire checksums.
 MAC flow control can be queried and configured through the ethdev flow-control
 operations. Pause autonegotiation and explicit XON requests are unsupported.
 For ports reported as SGMII by firmware, set ``link_speeds`` to zero
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index 8a23dd7810..001b6640cd 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -24,6 +24,12 @@
 #define RNPGBE_MAX_FRAME_CTRL			0x80f4
 #define RNPGBE_MIN_FRAME_SIZE			60
 #define RNPGBE_MAX_FRAME_SIZE			9722
+#define RNPGBE_HW_SCTP_CKSUM_CTRL		0x8038
+#define RNPGBE_HW_CHECK_ERR_CTRL		0x8060
+#define RNPGBE_HW_L3_CKSUM_ERR			(UINT32_C(1) << 2)
+#define RNPGBE_HW_L4_CKSUM_ERR			(UINT32_C(1) << 3)
+#define RNPGBE_HW_SCTP_CKSUM_ERR		(UINT32_C(1) << 4)
+#define RNPGBE_HW_CHECK_ERR_MASK		(UINT32_C(0x1f))
 
 int
 rnpgbe_hw_init(struct rnpgbe_hw *hw, const struct rte_pci_device *pci_dev)
@@ -153,3 +159,28 @@ rnpgbe_hw_tx_drop_set(struct rnpgbe_hw *hw, bool drop)
 
 	return 0;
 }
+
+int
+rnpgbe_hw_rx_cksum_configure(struct rnpgbe_hw *hw, bool ipv4, bool l4,
+		bool sctp)
+{
+	uint64_t sctp_reg = RNPGBE_ETH_BASE + RNPGBE_HW_SCTP_CKSUM_CTRL;
+	uint64_t check_reg = RNPGBE_ETH_BASE + RNPGBE_HW_CHECK_ERR_CTRL;
+	uint32_t check_ctrl = RNPGBE_HW_CHECK_ERR_MASK;
+
+	if (hw == NULL || hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		sctp_reg > hw->bar2_len - sizeof(uint32_t) ||
+		check_reg > hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+	if (ipv4)
+		check_ctrl &= ~RNPGBE_HW_L3_CKSUM_ERR;
+	if (l4)
+		check_ctrl &= ~RNPGBE_HW_L4_CKSUM_ERR;
+	if (sctp)
+		check_ctrl &= ~RNPGBE_HW_SCTP_CKSUM_ERR;
+
+	rnpgbe_bar2_write(hw, sctp_reg, sctp ? 1 : 0);
+	rnpgbe_bar2_write(hw, check_reg, check_ctrl);
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index 33f0782dce..4d2ac99631 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -57,5 +57,7 @@ int rnpgbe_hw_exception_drop_set(struct rnpgbe_hw *hw, bool drop);
 int rnpgbe_hw_mtu_set(struct rnpgbe_hw *hw, uint16_t frame_size);
 int rnpgbe_hw_start(struct rnpgbe_hw *hw);
 int rnpgbe_hw_tx_drop_set(struct rnpgbe_hw *hw, bool drop);
+int rnpgbe_hw_rx_cksum_configure(struct rnpgbe_hw *hw, bool ipv4,
+		bool l4, bool sctp);
 
 #endif /* _RNPGBE_HW_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index fb6b7306f0..c5f4615cac 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -30,9 +30,18 @@
 
 #define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
 		RTE_ETH_RX_OFFLOAD_VLAN_FILTER | \
-		RTE_ETH_RX_OFFLOAD_VLAN_STRIP | RTE_ETH_RX_OFFLOAD_SCATTER)
+		RTE_ETH_RX_OFFLOAD_VLAN_STRIP | \
+		RTE_ETH_RX_OFFLOAD_SCATTER | \
+		RTE_ETH_RX_OFFLOAD_IPV4_CKSUM | \
+		RTE_ETH_RX_OFFLOAD_UDP_CKSUM | \
+		RTE_ETH_RX_OFFLOAD_TCP_CKSUM | \
+		RTE_ETH_RX_OFFLOAD_SCTP_CKSUM)
 #define RNPGBE_TX_OFFLOAD_CAPA (RTE_ETH_TX_OFFLOAD_VLAN_INSERT | \
-		RTE_ETH_TX_OFFLOAD_MULTI_SEGS)
+		RTE_ETH_TX_OFFLOAD_MULTI_SEGS | \
+		RTE_ETH_TX_OFFLOAD_IPV4_CKSUM | \
+		RTE_ETH_TX_OFFLOAD_UDP_CKSUM | \
+		RTE_ETH_TX_OFFLOAD_TCP_CKSUM | \
+		RTE_ETH_TX_OFFLOAD_SCTP_CKSUM)
 
 static int rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
 static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
@@ -602,6 +611,7 @@ static int
 rnpgbe_dev_start(struct rte_eth_dev *dev)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint64_t rx_offloads = dev->data->dev_conf.rxmode.offloads;
 	uint16_t queue_id;
 	int stop_ret;
 	int ret;
@@ -612,6 +622,13 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 	ret = rnpgbe_mtu_set(dev, dev->data->mtu);
 	if (ret != 0)
 		return ret;
+	ret = rnpgbe_hw_rx_cksum_configure(&port->hw,
+		(rx_offloads & RTE_ETH_RX_OFFLOAD_IPV4_CKSUM) != 0,
+		(rx_offloads & (RTE_ETH_RX_OFFLOAD_UDP_CKSUM |
+			RTE_ETH_RX_OFFLOAD_TCP_CKSUM)) != 0,
+		(rx_offloads & RTE_ETH_RX_OFFLOAD_SCTP_CKSUM) != 0);
+	if (ret != 0)
+		return ret;
 
 	rte_spinlock_lock(&port->event_poll_lock);
 	port->state = RNPGBE_PORT_STARTING;
@@ -661,6 +678,7 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 	}
 	dev->rx_pkt_burst = rnpgbe_rx_burst;
 	dev->tx_pkt_burst = rnpgbe_tx_burst;
+	dev->tx_pkt_prepare = rnpgbe_tx_prepare;
 	/* Publish close protection before an LSC callback can run. */
 	dev->data->dev_started = 1;
 	port->state = RNPGBE_PORT_STARTED;
@@ -696,6 +714,7 @@ rnpgbe_port_quiesce(struct rte_eth_dev *dev)
 
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	dev->tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
 	ret = rnpgbe_mac_rx_enable(&port->hw, false);
 	if (ret != 0)
 		return ret;
@@ -1519,4 +1538,5 @@ rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port, struct rte_eth_dev *dev)
 	dev->dev_ops = &rnpgbe_eth_dev_ops;
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	dev->tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
 }
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index be4945d9c5..e61af7edee 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -11,6 +11,8 @@
 #include <rte_io.h>
 #include <rte_ip.h>
 #include <rte_malloc.h>
+#include <rte_net.h>
+#include <rte_sctp.h>
 
 #include "base/rnpgbe_dma.h"
 #include "base/rnpgbe_hw.h"
@@ -98,6 +100,86 @@ rnpgbe_rx_parse_vlan(struct rte_mbuf *mbuf, uint32_t status)
 	}
 }
 
+static inline bool
+rnpgbe_rx_is_ipv4(const struct rte_mbuf *mbuf)
+{
+	const struct rte_ether_hdr *eth_hdr;
+	const struct rte_vlan_hdr *vlan_hdr;
+	struct rte_ether_hdr eth_hdr_copy;
+	struct rte_vlan_hdr vlan_hdr_copy;
+	uint16_t ether_type;
+	uint32_t offset = sizeof(*eth_hdr);
+	unsigned int vlan_depth = 0;
+
+	eth_hdr = rte_pktmbuf_read(mbuf, 0, sizeof(*eth_hdr), &eth_hdr_copy);
+	if (eth_hdr == NULL)
+		return false;
+	ether_type = rte_be_to_cpu_16(eth_hdr->ether_type);
+	while (ether_type == RTE_ETHER_TYPE_VLAN ||
+		ether_type == RTE_ETHER_TYPE_QINQ ||
+		ether_type == RTE_ETHER_TYPE_QINQ1 ||
+		ether_type == RTE_ETHER_TYPE_QINQ2 ||
+		ether_type == RTE_ETHER_TYPE_QINQ3) {
+		if (++vlan_depth > 8)
+			return false;
+		vlan_hdr = rte_pktmbuf_read(mbuf, offset, sizeof(*vlan_hdr),
+			&vlan_hdr_copy);
+		if (vlan_hdr == NULL)
+			return false;
+		ether_type = rte_be_to_cpu_16(vlan_hdr->eth_proto);
+		offset += sizeof(*vlan_hdr);
+	}
+
+	return ether_type == RTE_ETHER_TYPE_IPV4;
+}
+
+static inline void
+rnpgbe_rx_parse_offloads(struct rnpgbe_rx_queue *rxq,
+		struct rte_mbuf *mbuf, uint32_t status)
+{
+	uint16_t cmd = status >> RNPGBE_RX_DESC_STATE_SHIFT;
+	uint64_t offloads = rxq->offloads;
+
+	rnpgbe_rx_parse_vlan(mbuf, status);
+	if ((offloads & RTE_ETH_RX_OFFLOAD_IPV4_CKSUM) != 0 &&
+		(cmd & RNPGBE_RX_DESC_IPV6) == 0 && rnpgbe_rx_is_ipv4(mbuf)) {
+		if (cmd & RNPGBE_RX_DESC_L3_ERR)
+			mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
+		else
+			mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_GOOD;
+	}
+
+	switch (cmd & RNPGBE_RX_DESC_L4_MASK) {
+	case RNPGBE_RX_DESC_L4_TCP:
+		if ((offloads & RTE_ETH_RX_OFFLOAD_TCP_CKSUM) != 0) {
+			if (cmd & RNPGBE_RX_DESC_L4_ERR)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
+			else
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+		}
+		break;
+	case RNPGBE_RX_DESC_L4_UDP:
+		if ((offloads & RTE_ETH_RX_OFFLOAD_UDP_CKSUM) != 0) {
+			if (cmd & RNPGBE_RX_DESC_L4_ERR)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
+			else
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+		}
+		break;
+	case RNPGBE_RX_DESC_L4_SCTP:
+		if ((offloads & RTE_ETH_RX_OFFLOAD_SCTP_CKSUM) != 0) {
+			if (cmd & (RNPGBE_RX_DESC_L4_ERR |
+				RNPGBE_RX_DESC_SCTP_ERR))
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
+			else
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+		}
+		break;
+	default:
+		break;
+	}
+}
+
 static inline uint16_t
 rnpgbe_tx_vlan_cmd(const struct rte_mbuf *mbuf)
 {
@@ -108,6 +190,33 @@ rnpgbe_tx_vlan_cmd(const struct rte_mbuf *mbuf)
 		(RNPGBE_TX_DESC_VLAN_INSERT << RNPGBE_TX_DESC_VLAN_ACTION_SHIFT);
 }
 
+static inline uint16_t
+rnpgbe_tx_offload_cmd(const struct rte_mbuf *mbuf)
+{
+	uint64_t flags = mbuf->ol_flags;
+	uint16_t cmd = rnpgbe_tx_vlan_cmd(mbuf);
+
+	if (flags & RTE_MBUF_F_TX_IP_CKSUM)
+		cmd |= RNPGBE_TX_DESC_L3_CKSUM;
+	if (flags & RTE_MBUF_F_TX_IPV6)
+		cmd |= RNPGBE_TX_DESC_IPV6;
+	switch (flags & RTE_MBUF_F_TX_L4_MASK) {
+	case RTE_MBUF_F_TX_TCP_CKSUM:
+		cmd |= RNPGBE_TX_DESC_L4_CKSUM | RNPGBE_TX_DESC_L4_TCP;
+		break;
+	case RTE_MBUF_F_TX_UDP_CKSUM:
+		cmd |= RNPGBE_TX_DESC_L4_CKSUM | RNPGBE_TX_DESC_L4_UDP;
+		break;
+	case RTE_MBUF_F_TX_SCTP_CKSUM:
+		cmd |= RNPGBE_TX_DESC_L4_CKSUM | RNPGBE_TX_DESC_L4_SCTP;
+		break;
+	default:
+		break;
+	}
+
+	return cmd;
+}
+
 static inline uint16_t
 rnpgbe_tx_header_len(const struct rte_mbuf *mbuf)
 {
@@ -150,6 +259,75 @@ rnpgbe_tx_header_len(const struct rte_mbuf *mbuf)
 		((l2_len & UINT16_C(0x7f)) << 9));
 }
 
+static inline bool
+rnpgbe_tx_segs_valid(uint16_t segs)
+{
+	return segs != 0 && segs <= RNPGBE_TX_MAX_SEGS;
+}
+
+/* L4 checksum preparation can run with l4_len unset. */
+static inline bool
+rnpgbe_tx_headers_valid(const struct rte_mbuf *m)
+{
+	uint64_t flags = m->ol_flags;
+	uint32_t l4 = m->l4_len;
+	uint32_t ip_len;
+
+	if (!(flags & (RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4_MASK)))
+		return true;
+
+	ip_len = flags & RTE_MBUF_F_TX_IPV4 ?
+		sizeof(struct rte_ipv4_hdr) : sizeof(struct rte_ipv6_hdr);
+	if (m->l2_len == 0 || m->l3_len < ip_len)
+		return false;
+
+	switch (flags & RTE_MBUF_F_TX_L4_MASK) {
+	case RTE_MBUF_F_TX_TCP_CKSUM:
+		l4 = RTE_MAX(l4, (uint32_t)sizeof(struct rte_tcp_hdr));
+		break;
+	case RTE_MBUF_F_TX_UDP_CKSUM:
+		l4 = RTE_MAX(l4, (uint32_t)sizeof(struct rte_udp_hdr));
+		break;
+	case RTE_MBUF_F_TX_SCTP_CKSUM:
+		l4 = RTE_MAX(l4, (uint32_t)sizeof(struct rte_sctp_hdr));
+		break;
+	default:
+		break;
+	}
+	return m->data_len >= m->l2_len + m->l3_len + l4;
+}
+
+static inline int
+rnpgbe_tx_sctp_cksum_prepare(struct rte_mbuf *mbuf, bool burst)
+{
+	struct rte_sctp_hdr *sctp_hdr;
+	uint32_t l4_offset;
+
+	if ((mbuf->ol_flags & RTE_MBUF_F_TX_L4_MASK) !=
+		RTE_MBUF_F_TX_SCTP_CKSUM)
+		return 0;
+
+	if (mbuf->l2_len == 0 || mbuf->l3_len == 0)
+		return -EINVAL;
+
+	l4_offset = mbuf->l2_len + mbuf->l3_len;
+	if (rte_pktmbuf_data_len(mbuf) < l4_offset + sizeof(*sctp_hdr))
+		return -EINVAL;
+
+	sctp_hdr = rte_pktmbuf_mtod_offset(mbuf, struct rte_sctp_hdr *,
+		l4_offset);
+	if (burst) {
+		if (sctp_hdr->cksum == 0)
+			return 0;
+		/* A private mbuf can still refer to shared packet data. */
+		if (!RTE_MBUF_DIRECT(mbuf) || rte_mbuf_refcnt_read(mbuf) != 1)
+			return -EINVAL;
+	}
+	sctp_hdr->cksum = 0;
+
+	return 0;
+}
+
 int
 rnpgbe_rx_queue_release(struct rte_eth_dev *dev, struct rnpgbe_rx_queue *rxq)
 {
@@ -856,7 +1034,7 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			goto next;
 		rxq->partial_first->nb_segs = rxq->partial_segs;
 		rxq->partial_first->port = rxq->port_id;
-		rnpgbe_rx_parse_vlan(rxq->partial_first, status);
+		rnpgbe_rx_parse_offloads(rxq, rxq->partial_first, status);
 		rxq->partial_first->hash.rss = rss_hash;
 		if (rnpgbe_rx_rss_hash_valid(rxq, status, ext_status))
 			rxq->partial_first->ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
@@ -909,7 +1087,7 @@ rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 	while (count < nb_pkts && txq->nb_free != 0) {
 		mbuf = tx_pkts[count];
 		segs = mbuf->nb_segs;
-		if (segs == 0 || segs > RNPGBE_TX_MAX_SEGS)
+		if (!rnpgbe_tx_segs_valid(segs))
 			break;
 		/* A packet can need more descriptors than the cleanup threshold. */
 		if (unlikely(segs > txq->nb_free)) {
@@ -917,6 +1095,8 @@ rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 			if (segs > txq->nb_free)
 				break;
 		}
+		if (!rnpgbe_tx_headers_valid(mbuf))
+			goto invalid_packet;
 		index = txq->next_to_use;
 		segment = mbuf;
 		for (used = 0; used < segs; used++) {
@@ -929,16 +1109,18 @@ rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 				rte_cpu_to_le_64(rnpgbe_dma_addr(txq->hw, iova));
 			txq->descs[index].buf_len = rte_cpu_to_le_16(segment->data_len);
 			txq->descs[index].header_len = used == 0 &&
-				(mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) != 0 ?
+				(mbuf->ol_flags & (RTE_MBUF_F_TX_VLAN |
+				 RTE_MBUF_F_TX_IP_CKSUM |
+				 RTE_MBUF_F_TX_L4_MASK)) != 0 ?
 				rnpgbe_tx_header_len(mbuf) : 0;
 			txq->descs[index].vlan_tci = used == 0 ?
 				rte_cpu_to_le_16(mbuf->vlan_tci) : 0;
 			txq->descs[index].cmd = rte_cpu_to_le_16(used == 0 ?
-				rnpgbe_tx_vlan_cmd(mbuf) : 0);
+				rnpgbe_tx_offload_cmd(mbuf) : 0);
 			index = (index + 1) & (txq->nb_desc - 1);
 			segment = segment->next;
 		}
-		if (segment != NULL)
+		if (segment != NULL || rnpgbe_tx_sctp_cksum_prepare(mbuf, true) != 0)
 			goto invalid_packet;
 		last = (index - 1) & (txq->nb_desc - 1);
 		txq->descs[last].cmd =
@@ -964,3 +1146,48 @@ rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 
 	return count;
 }
+
+uint16_t
+rnpgbe_tx_prepare(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
+{
+	const uint64_t supported = RTE_MBUF_F_TX_VLAN |
+		RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4_MASK |
+		RTE_MBUF_F_TX_IPV4 | RTE_MBUF_F_TX_IPV6;
+	int ret;
+	uint16_t i;
+
+	RTE_SET_USED(queue);
+
+	for (i = 0; i < nb_pkts; i++) {
+		struct rte_mbuf *mbuf = tx_pkts[i];
+		uint64_t flags;
+
+		if (mbuf == NULL || !rnpgbe_tx_segs_valid(mbuf->nb_segs)) {
+			rte_errno = EINVAL;
+			break;
+		}
+		flags = mbuf->ol_flags;
+		if (!rnpgbe_tx_headers_valid(mbuf) ||
+			(flags & RTE_MBUF_F_TX_OFFLOAD_MASK & ~supported) != 0 ||
+			((flags & RTE_MBUF_F_TX_IPV4) != 0 &&
+			 (flags & RTE_MBUF_F_TX_IPV6) != 0) ||
+			((flags & RTE_MBUF_F_TX_IP_CKSUM) != 0 &&
+			 (flags & RTE_MBUF_F_TX_IPV6) != 0) ||
+			((flags & (RTE_MBUF_F_TX_IP_CKSUM |
+			 RTE_MBUF_F_TX_L4_MASK)) != 0 &&
+			 (flags & (RTE_MBUF_F_TX_IPV4 |
+			 RTE_MBUF_F_TX_IPV6)) == 0)) {
+			rte_errno = EINVAL;
+			break;
+		}
+		ret = rte_net_intel_cksum_flags_prepare(mbuf, flags);
+		if (ret == 0)
+			ret = rnpgbe_tx_sctp_cksum_prepare(mbuf, false);
+		if (ret != 0) {
+			rte_errno = -ret;
+			break;
+		}
+	}
+
+	return i;
+}
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index 0917f544d7..76ab7a105d 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -30,10 +30,19 @@
 #define RNPGBE_RX_EXT_L2_VALID	(UINT32_C(1) << 2)
 #define RNPGBE_RX_EXT_ARP	(UINT32_C(1) << 4)
 #define RNPGBE_RX_DESC_VLAN	(UINT32_C(1) << 15)
+#define RNPGBE_RX_DESC_L3_ERR	(UINT32_C(1) << 8)
+#define RNPGBE_RX_DESC_L4_ERR	(UINT32_C(1) << 9)
+#define RNPGBE_RX_DESC_SCTP_ERR	(UINT32_C(1) << 10)
 
 #define RNPGBE_TX_DESC_VLAN	(UINT16_C(1) << 15)
 #define RNPGBE_TX_DESC_VLAN_ACTION_SHIFT	13
 #define RNPGBE_TX_DESC_VLAN_INSERT	2
+#define RNPGBE_TX_DESC_IPV6	(UINT16_C(1) << 5)
+#define RNPGBE_TX_DESC_L4_TCP	(UINT16_C(1) << 6)
+#define RNPGBE_TX_DESC_L4_SCTP	(UINT16_C(2) << 6)
+#define RNPGBE_TX_DESC_L4_UDP	(UINT16_C(3) << 6)
+#define RNPGBE_TX_DESC_L3_CKSUM	(UINT16_C(1) << 11)
+#define RNPGBE_TX_DESC_L4_CKSUM	(UINT16_C(1) << 12)
 
 #define RNPGBE_RX_FREE_THRESH	32
 #define RNPGBE_TX_FREE_THRESH	32
@@ -152,5 +161,7 @@ uint16_t rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts,
 		uint16_t nb_pkts);
 uint16_t rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts,
 		uint16_t nb_pkts);
+uint16_t rnpgbe_tx_prepare(void *queue, struct rte_mbuf **tx_pkts,
+		uint16_t nb_pkts);
 
 #endif /* _RNPGBE_RXTX_H_ */
-- 
2.43.0


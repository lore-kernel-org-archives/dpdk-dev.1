Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCE5606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:15 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3922740E2A;
	Sat, 19 Dec 2026 11:22:36 +0100 (CET)
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
 by mails.dpdk.org (Postfix) with ESMTPS id 8D6F240E20
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:32 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675733t41f90bb9
X-QQ-Originating-IP: nzOnivdZGzkhh9yixU13jKqZ3/QcMgfOe9DXaRlHnBk=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1248091178887365738
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 17/26] net/rnpgbe: add multicast hash filtering
Date: Sat, 19 Dec 2026 18:21:20 +0800
Message-ID: <A427F211B0C6D8B0+20261219102129.927297-18-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OYcWkDQesdWF/2yvSh2qV3ldnEBkwD8pA4kAmeUOXBtNSzZLkMlcAPQn
 pxfUMhjRPB9vI3CvwPLK0G0dxOmfW0UDuN0RUJfsBF5L5e+fy4R0UyoiFPGIZnfaQnXOEh7
 NoXFGKKAADIkUwdGZdpEr69DPk1pUdDCRH1DS2h7klzbOl6PPFuEmZoWsnXF2p6vXf9C2Kk
 868SfM6HGITtk0sE0DLqXd2Ew7PH4iYas/UW7W0heIzA8m6UlxK6/A01v97194YUkEfKwVI
 b4ADD0sG5H+L42R+cQwG4ifQ+3xdFX25Bbe7wwshAOBB1mmw1fdETxFEOsupXdc4228Mpd+
 DWy5Wk0VIuGh1ZTbhrsXmfzdvEkgc8//R3jaOPmWmqiLiPmF/sYYHcx0zgFEwvPcXhx7a+c
 gjIfaRB3r3lFaAGhHJPEMFoJe39YzsUHwKEbnHS9cF/Uzx9KiAiC6QaoQV+dV3v/015RPVu
 fgfkFCkm+TIWXIcLLV8w2wYUPXe9KyymP4Y7JcL3azDL/vdh62Lw3nLRSthEsDeG7IJ6gkF
 wu0CWM18Oc2t4YPu54cs5UAVRrb1RdvDdQUzni9JFUVWDRJJxFDuWxhgTuSfWBbmB6Zwg5g
 cijV+hzo+Yil/a2w38XvW5zYz2t5Zz7TXR/gOmpyWVLJ/N6idGXlNwV6vjdb9Tn7692VGam
 0m4LHJJC7ePTccjWClj5aSkHhK7trd8w3oYpiCSXdHqvKj6NAsXX3FjF+beopFDF+hVrnND
 x8q55WqGRD+disCQBOWTELcqzYUKRM/s5yDFgeYdT7IFk9RKZpRnCP4fJfdPqshqn5C4dfM
 O3WSMZqc3KvPTwEExGJL/uLXiyeGwMopwokd0FML/wX601KKUQiNSZX2UiWCHbQICr+E3Th
 ELbVrz1YjJvyH+9oK/uJD7NSdxNff/NFFmHvor5XHKJhwZvpu1j8TRMJroUBaf27hWus/5F
 HLg/HK2FC8R9CxUc7ep3pqpyj6ZXM8CIow4hcDtRW6YPJ7dI0SnD3nlAR7Zx7JO6cMgG4yI
 sJtOkCrScd3UCnuAcxhzCtE8bKGmwafbTLCr0ch1aiFR0fgw2xtlNdt/uNDXehhQiWG2XRu
 NmBtiB2tZFaR4p9m4AQjxQ=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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

Program the multicast hash table from the ethdev multicast list and
advertise the supported hash filter capacity.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini  |  1 +
 doc/guides/nics/rnpgbe.rst           |  4 +--
 drivers/net/rnpgbe/base/rnpgbe_mac.c | 51 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_mac.h |  6 ++++
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c  | 12 +++++++
 5 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 2b2bc50ef3..66864785c0 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -13,4 +13,5 @@ Queue start/stop     = Y
 Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
+Multicast MAC filter = Y
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 73b38f17ed..0bc0ed35a8 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -58,8 +58,8 @@ allows restart with the existing configuration.
 During probe, the PMD discovers the permanent MAC address and the initial
 link state reported by firmware.
 
-The PMD supports runtime unicast MAC address filtering,
-promiscuous mode and all-multicast mode.
+The PMD supports runtime unicast and multicast MAC address filters, as well
+as promiscuous and all-multicast mode control.
 
 Basic packet, byte, and error counters are available through the ethdev
 statistics callbacks, including per-queue packet and byte counters. The
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index 791bbbd251..72609edf76 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -31,6 +31,14 @@
 #define RNPGBE_MAC_ADDR_LOW(i)	(0xa000 + (i) * sizeof(uint32_t))
 #define RNPGBE_MAC_ADDR_HIGH(i)	(0xa400 + (i) * sizeof(uint32_t))
 #define RNPGBE_MAC_ADDR_ENABLE		(UINT32_C(1) << 31)
+#define RNPGBE_MAC_HASH_TB_BASE		0xac00
+#define RNPGBE_MAC_HASH_TB_SIZE		128
+#define RNPGBE_MAC_HASH_TB(i)		(RNPGBE_MAC_HASH_TB_BASE + \
+			(i) * sizeof(uint32_t))
+#define RNPGBE_MAC_HASH_MASK		0xfff
+#define RNPGBE_MAC_HASH_ROW_SHIFT	5
+#define RNPGBE_MAC_HASH_COL_MASK	((UINT32_C(1) << \
+			RNPGBE_MAC_HASH_ROW_SHIFT) - 1)
 #define RNPGBE_ETH_BASE			0x10000
 #define RNPGBE_MAC_BASE			0x20000
 #define RNPGBE_GMAC_FILTER		0x4
@@ -82,6 +90,49 @@ rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index)
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_HIGH(index)), 0);
 }
 
+int
+rnpgbe_mac_set_mc_addr_list(struct rnpgbe_hw *hw,
+		const struct rte_ether_addr *mc_addr_list, uint32_t nb_mc_addr)
+{
+	uint32_t vector;
+	uint32_t row;
+	uint32_t col;
+	uint32_t value;
+	uint32_t i;
+	int ret;
+
+	if (nb_mc_addr > RNPGBE_MAC_MAX_MC_ADDRS ||
+		(nb_mc_addr != 0 && mc_addr_list == NULL))
+		return -EINVAL;
+	for (i = 0; i < nb_mc_addr; i++) {
+		if (!rte_is_multicast_ether_addr(&mc_addr_list[i]))
+			return -EINVAL;
+	}
+
+	ret = rnpgbe_mac_check_bar(hw,
+		RNPGBE_MAC_HASH_TB(RNPGBE_MAC_HASH_TB_SIZE - 1));
+	if (ret != 0)
+		return ret;
+
+	/* Use the low 12 bits of the multicast address as the vector. */
+	for (i = 0; i < RNPGBE_MAC_HASH_TB_SIZE; i++)
+		rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_HASH_TB(i)), 0);
+
+	for (i = 0; i < nb_mc_addr; i++) {
+		vector = (((uint32_t)mc_addr_list[i].addr_bytes[4] << 8) |
+			mc_addr_list[i].addr_bytes[5]) & RNPGBE_MAC_HASH_MASK;
+		row = vector >> RNPGBE_MAC_HASH_ROW_SHIFT;
+		col = vector & RNPGBE_MAC_HASH_COL_MASK;
+		value = rnpgbe_bar2_read(hw,
+			RNPGBE_ETH_REG(RNPGBE_MAC_HASH_TB(row)));
+		value |= UINT32_C(1) << col;
+		rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_HASH_TB(row)),
+			value);
+	}
+
+	return 0;
+}
+
 static int
 rnpgbe_mac_filter_set(struct rnpgbe_hw *hw, uint32_t set, uint32_t clear)
 {
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
index 9c0a495196..762b7d64f7 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -8,13 +8,19 @@
 #include <stdbool.h>
 #include <stdint.h>
 
+#include <rte_ether.h>
+
 #include "rnpgbe_hw.h"
 
 #define RNPGBE_MAC_ADDR_TABLE_SIZE	32
+#define RNPGBE_MAC_MAX_MC_ADDRS	32
 
 int rnpgbe_mac_addr_set(struct rnpgbe_hw *hw, uint32_t index,
 		const uint8_t *addr);
 void rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index);
+int rnpgbe_mac_set_mc_addr_list(struct rnpgbe_hw *hw,
+		const struct rte_ether_addr *mc_addr_list,
+		uint32_t nb_mc_addr);
 int rnpgbe_mac_filter_replay(struct rnpgbe_hw *hw);
 int rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
 		bool allmulticast);
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index b29554970f..cdeedd151e 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -824,6 +824,16 @@ rnpgbe_dev_mac_addr_remove(struct rte_eth_dev *dev, uint32_t index)
 		rnpgbe_mac_addr_clear(&port->hw, index);
 }
 
+static int
+rnpgbe_dev_set_mc_addr_list(struct rte_eth_dev *dev,
+		struct rte_ether_addr *mc_addr_list, uint32_t nb_mc_addr)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_mac_set_mc_addr_list(&port->hw, mc_addr_list,
+		nb_mc_addr);
+}
+
 static int
 rnpgbe_set_rx_mode(struct rnpgbe_eth_port *port, bool promisc, bool allmulti)
 {
@@ -993,6 +1003,7 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	};
 	info->min_rx_bufsize = RTE_ETHER_MIN_LEN;
 	info->max_mac_addrs = RNPGBE_MAC_ADDR_TABLE_SIZE;
+	info->max_hash_mac_addrs = RNPGBE_MAC_MAX_MC_ADDRS;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
 		RTE_ETHER_CRC_LEN;
@@ -1029,6 +1040,7 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.mac_addr_set = rnpgbe_dev_mac_addr_set,
 	.mac_addr_add = rnpgbe_dev_mac_addr_add,
 	.mac_addr_remove = rnpgbe_dev_mac_addr_remove,
+	.set_mc_addr_list = rnpgbe_dev_set_mc_addr_list,
 	.promiscuous_enable = rnpgbe_promiscuous_enable,
 	.promiscuous_disable = rnpgbe_promiscuous_disable,
 	.allmulticast_enable = rnpgbe_allmulticast_enable,
-- 
2.43.0


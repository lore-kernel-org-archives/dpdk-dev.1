Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0699606A331
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:57 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BCD8540E53;
	Sat, 19 Dec 2026 11:22:59 +0100 (CET)
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
 by mails.dpdk.org (Postfix) with ESMTPS id F1FDF40DD0
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:56 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675742t828811a9
X-QQ-Originating-IP: gvTdr8ZrG2rh72AhzbUK1S3Ve3QSbpPWmKa1lI+jz5Q=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10810790319842268346
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 21/26] net/rnpgbe: add VLAN filtering
Date: Sat, 19 Dec 2026 18:21:24 +0800
Message-ID: <9BD4537E47BE6256+20261219102129.927297-22-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: McfvTdNTSvcB14d2PfsTMP0c+BajHBRAWeNkcWfDobvFKwOCKT8LHTNO
 QsRs2+V2agpvDiVw7v8mDh0R1TTME9CINLLH8dgQFgQCmpYQ98ODFq5TOBgnZNlBBoIwCb2
 ih2K63UwP5lCdtiT1ZF5odZ3CLyrWTzK8WuUvuUE2LxYf0XFdQ9Xjq/Pe61sth1Dw0Q8i85
 thSN5YPIB4nFPjwMmdTuW0cYU0qczZHkPfP5Fo7QryMQhLFP1lQ0LlyTKkXV61txenEwWCT
 FrqL+TRDtiGV/tG19I8MBPI9iIM3nK4HU08f5LFmoh6prYD/ox1DfqFGzmx2weSLjsFA0m/
 Cz9aMl6ImHayA1HwwTlIxYxywcPaxswiM8yz3HlPmJ8CFX/mF4Oj4zAUBxFJMJmihBGoG5+
 eVcpHplFbazIIobYsWVRh9S9jSo+tYjVjsJPSUTEibf7HiPzhUz8hRc+EXiJWGPSLj9WmUv
 xiGq0Lw9sOmodxqIsG89gNkZpinp38C7Onj40cuN9SCMx2Dn1XYpYFYFLXoYSDTYIGLvwgr
 FGngMmg8A8wKE8jCdbkiYnGYyHQ2k0gOAahc8BqoTfe9W+PogMMYk6fcwzmdFm7zgPsA3bS
 HvJL9ThsC1upVhZRYr2e1kModATm9aB/TGw1ZhddsSH63tJXGxHjgtBvJRvLO6I+Q9/0s+v
 RfvEmCAEs6RkHrd8lOxVv+M678EPXv/JYiHixOjS9Kxx0HW7kAwHRZwGedLChU+ACFJz6Nd
 CmSUI+VphY3uGRjAL6XUUFPbV8SWIL6M81fqz5jE/cftyqyMtwEg7yGHyDJLaEx+Io0XX1g
 P0HqNqPMEDkUVeyIwzObPMN0JvsR2W6rNKrMVw1VB+ILjDTimpCtsly4dTgQhn9+hIu3Cs/
 tyhxBVzcGfgXDvULGOb3R2tc+U0bf0tJtqozZdiNg8sJgVMo7W9VC3gjyBUwALs7hxgBLiO
 fJRnxTJqTIEcQU9L7dgngqtob2A/fuWjT8XGxAT3BFtwZahFgRjTd98a6oDz6LELytMtaYy
 T9Hc5EW8dnFq6+3W1FStag01oX6SPGVEjKrzPckf9ZvQA69+FkEtYmOEhZ2thWkEjnsmV++
 R9L2+wrOx95Y29ug2fnhSlKlJnYb7rovQ44yVlWB/7F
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

Add VLAN hash-table and filter-enable controls through
ethdev.

Apply the filter mode and restore the VLAN table on port start.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini   |  1 +
 doc/guides/nics/rnpgbe.rst            |  4 ++
 drivers/net/rnpgbe/base/meson.build   |  1 +
 drivers/net/rnpgbe/base/rnpgbe_vlan.c | 88 +++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_vlan.h | 20 ++++++
 drivers/net/rnpgbe/rnpgbe.h           |  2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c   | 34 +++++++++++
 7 files changed, 150 insertions(+)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_vlan.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_vlan.h

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index bac060e051..13c4b20087 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -19,4 +19,5 @@ Multicast MAC filter = Y
 RSS hash             = Y
 RSS key update       = Y
 RSS reta update      = Y
+VLAN filter          = Y
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index dbf7417950..ca93c37d30 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -74,6 +74,10 @@ are advertised through ``rte_eth_dev_info.rss_algo_capa``.
 The PMD supports runtime unicast and multicast MAC address filters, as well
 as promiscuous and all-multicast mode control.
 
+VLAN filtering can be enabled and configured through the ethdev VLAN filter
+API. Configured VLAN table entries are restored when filtering is enabled or
+disabled.
+
 Basic packet, byte, and error counters are available through the ethdev
 statistics callbacks, including per-queue packet and byte counters. The
 counters can be cleared with the statistics reset operation.
diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index a3b5a9a959..0e4425549b 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -7,6 +7,7 @@ sources = files(
         'rnpgbe_hw.c',
         'rnpgbe_mac.c',
         'rnpgbe_rss.c',
+        'rnpgbe_vlan.c',
 )
 
 base_lib = static_library('rnpgbe_base', sources,
diff --git a/drivers/net/rnpgbe/base/rnpgbe_vlan.c b/drivers/net/rnpgbe/base/rnpgbe_vlan.c
new file mode 100644
index 0000000000..b65c664871
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_vlan.c
@@ -0,0 +1,88 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+#include <stddef.h>
+
+#include "rnpgbe_vlan.h"
+
+#define RNPGBE_ETH_BASE		0x10000
+#define RNPGBE_VLAN_FILTER_CTRL	0x9118
+#define RNPGBE_VLAN_FILTER_ENABLE	(UINT32_C(1) << 30)
+#define RNPGBE_VLAN_TABLE(i)		(0xb000 + (i) * sizeof(uint32_t))
+
+#define RNPGBE_ETH_REG(offset)	(RNPGBE_ETH_BASE + (offset))
+
+static int
+rnpgbe_vlan_check_bar(const struct rnpgbe_hw *hw, uint32_t last_reg)
+{
+	if (hw == NULL || hw->bar2 == NULL ||
+		hw->bar2_len < RNPGBE_ETH_REG(last_reg) + sizeof(uint32_t))
+		return -ENODEV;
+
+	return 0;
+}
+
+int
+rnpgbe_vlan_filter_set(struct rnpgbe_hw *hw, uint32_t *table,
+		uint16_t vlan_id, bool on)
+{
+	uint32_t word;
+	uint32_t bit;
+	int ret;
+
+	if (table == NULL || vlan_id > 4095)
+		return -EINVAL;
+	word = vlan_id / 32;
+	bit = UINT32_C(1) << (vlan_id % 32);
+	ret = rnpgbe_vlan_check_bar(hw, RNPGBE_VLAN_TABLE(word));
+	if (ret != 0)
+		return ret;
+	if (on)
+		table[word] |= bit;
+	else
+		table[word] &= ~bit;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_TABLE(word)),
+		table[word]);
+
+	return 0;
+}
+
+int
+rnpgbe_vlan_filter_enable(struct rnpgbe_hw *hw, bool enable)
+{
+	uint32_t ctrl;
+	int ret;
+
+	ret = rnpgbe_vlan_check_bar(hw, RNPGBE_VLAN_FILTER_CTRL);
+	if (ret != 0)
+		return ret;
+	ctrl = rnpgbe_bar2_read(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_FILTER_CTRL));
+	if (enable)
+		ctrl |= RNPGBE_VLAN_FILTER_ENABLE;
+	else
+		ctrl &= ~RNPGBE_VLAN_FILTER_ENABLE;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_FILTER_CTRL), ctrl);
+
+	return 0;
+}
+
+int
+rnpgbe_vlan_filter_restore(struct rnpgbe_hw *hw, const uint32_t *table)
+{
+	uint16_t word;
+	int ret;
+
+	if (table == NULL)
+		return -EINVAL;
+	ret = rnpgbe_vlan_check_bar(hw,
+		RNPGBE_VLAN_TABLE(RNPGBE_VLAN_FILTER_WORDS - 1));
+	if (ret != 0)
+		return ret;
+	for (word = 0; word < RNPGBE_VLAN_FILTER_WORDS; word++)
+		rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_VLAN_TABLE(word)),
+			table[word]);
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_vlan.h b/drivers/net/rnpgbe/base/rnpgbe_vlan.h
new file mode 100644
index 0000000000..67d375447f
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_vlan.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_VLAN_H_
+#define _RNPGBE_VLAN_H_
+
+#include <stdbool.h>
+#include <stdint.h>
+
+#include "rnpgbe_hw.h"
+
+#define RNPGBE_VLAN_FILTER_WORDS	128
+
+int rnpgbe_vlan_filter_set(struct rnpgbe_hw *hw, uint32_t *table,
+		uint16_t vlan_id, bool on);
+int rnpgbe_vlan_filter_enable(struct rnpgbe_hw *hw, bool enable);
+int rnpgbe_vlan_filter_restore(struct rnpgbe_hw *hw, const uint32_t *table);
+
+#endif /* _RNPGBE_VLAN_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 20042d1f22..e20f4dbd00 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -14,6 +14,7 @@
 
 #include "base/rnpgbe_hw.h"
 #include "base/rnpgbe_rss.h"
+#include "base/rnpgbe_vlan.h"
 
 #define RNPGBE_LINK_QUERY_LIMIT 3
 
@@ -56,6 +57,7 @@ struct rnpgbe_eth_port {
 	uint16_t rss_reta_queues;
 	struct rte_eth_rss_conf rss_conf;
 	uint8_t rss_key[RNPGBE_RSS_KEY_SIZE];
+	uint32_t vlan_table[RNPGBE_VLAN_FILTER_WORDS];
 };
 
 static inline uint8_t
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index b4553782cf..fd6f1ce2f8 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -20,6 +20,7 @@
 #include "base/rnpgbe_hw.h"
 #include "base/rnpgbe_mac.h"
 #include "base/rnpgbe_rss.h"
+#include "base/rnpgbe_vlan.h"
 
 #define RNPGBE_START_LSC_DELAY_US 1000
 #define RNPGBE_MAX_RX_QUEUES 8
@@ -28,6 +29,7 @@
 #define RNPGBE_VLAN_OVERHEAD (2 * RTE_VLAN_HLEN)
 
 #define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
+		RTE_ETH_RX_OFFLOAD_VLAN_FILTER | \
 		RTE_ETH_RX_OFFLOAD_SCATTER)
 #define RNPGBE_TX_OFFLOAD_CAPA RTE_ETH_TX_OFFLOAD_MULTI_SEGS
 
@@ -36,6 +38,7 @@ static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
 static int rnpgbe_rss_configure(struct rte_eth_dev *dev);
+static int rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask);
 
 static const struct {
 	uint32_t speed;
@@ -594,6 +597,9 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 			goto stop_tx;
 	}
 	ret = rnpgbe_rss_configure(dev);
+	if (ret != 0)
+		goto stop_tx;
+	ret = rnpgbe_vlan_offload_set(dev, RTE_ETH_VLAN_FILTER_MASK);
 	if (ret != 0)
 		goto stop_tx;
 	ret = rnpgbe_speed_link_setup(dev);
@@ -1063,6 +1069,32 @@ rnpgbe_allmulticast_disable(struct rte_eth_dev *dev)
 		false);
 }
 
+static int
+rnpgbe_dev_vlan_filter_set(struct rte_eth_dev *dev, uint16_t vlan_id, int on)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_vlan_filter_set(&port->hw, port->vlan_table, vlan_id,
+		on != 0);
+}
+
+static int
+rnpgbe_vlan_offload_set(struct rte_eth_dev *dev, int mask)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool enabled;
+	int ret;
+
+	if ((mask & ~RTE_ETH_VLAN_FILTER_MASK) != 0)
+		return -ENOTSUP;
+	enabled = (dev->data->dev_conf.rxmode.offloads &
+		RTE_ETH_RX_OFFLOAD_VLAN_FILTER) != 0;
+	ret = rnpgbe_vlan_filter_enable(&port->hw, enabled);
+	if (ret != 0)
+		return ret;
+	return rnpgbe_vlan_filter_restore(&port->hw, port->vlan_table);
+}
+
 /* The shared DMA limit is programmed in units of 16 bytes. */
 static uint32_t
 rnpgbe_rx_dma_buf_size(const struct rte_eth_dev *dev)
@@ -1336,6 +1368,8 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.promiscuous_disable = rnpgbe_promiscuous_disable,
 	.allmulticast_enable = rnpgbe_allmulticast_enable,
 	.allmulticast_disable = rnpgbe_allmulticast_disable,
+	.vlan_filter_set = rnpgbe_dev_vlan_filter_set,
+	.vlan_offload_set = rnpgbe_vlan_offload_set,
 	.mtu_set = rnpgbe_mtu_set,
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
-- 
2.43.0


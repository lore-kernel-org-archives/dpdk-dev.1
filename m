Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFAF606A337
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:21:59 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1EE984069F;
	Sat, 19 Dec 2026 11:21:50 +0100 (CET)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by mails.dpdk.org (Postfix) with ESMTPS id 24145402CB
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:45 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675699t8e3c5fd7
X-QQ-Originating-IP: qJne+sA1FuFLCPQHN4K5BxuP1/THgwGGdTVS/l7ZoTs=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14839195182564140936
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 02/26] net/rnpgbe: add control plane framework
Date: Sat, 19 Dec 2026 18:21:05 +0800
Message-ID: <13CB8C78B5C28104+20261219102129.927297-3-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OCBj5Amv9vLxHKf0HKjZLzKb+wccCT9g20DaPWN/jBgq2rleR3FcAzNV
 hUjjAjf4f2nAJKJwVTQPIy+gdah8V1bb71pnWYq4+vu9IgnHYv2xMjHY5sCkkMAjBppYCos
 myY6Db3HlWp0bcbUDRhycgTimcw7FlRwiKjPoOHyjRUb+wyKouUMMskPoRLEz1S0fgibEaF
 zQSZTveN1tmKCEOkL0HqCSUGr2nU73BUV/DhdhxDuqyCtMKDA8KeBqSZNFPucrXcTUPPNZ2
 FvE5kGTup/5/Kk4JDwGii2kB1OxxPtYWJbsMI2TlgYf5cJaGsbeQ561ctAjMphwLuiCIpxp
 LTO9yQa+0OGlaTWAKVuGVtBmTi4Eu7rLFfEJ+6ZTi2EXjUvDehK6d/ARXgKK68AX+fJRJ9e
 4XdAfT2vBqemuIzog+U0QZ2JKHBuPjKvaetI+4VqjKg/V2jdGfjyRTagZkxi+C4shly7Ma0
 bkzvzhe7UC5rqQRzDUs5dqtlQsdsJv+3Y4cJEHVKXtMr9YMogxWsG7rH0bfSP4txajItA2+
 tJYgOP/8NP5kwR2xro69vGEJP1fcxS6qKf9aKpYaN5t00gsuXhsD4aWy/13i5ilNSHBi/26
 CpY5QpIWOOsJuMinQoAsEDJM5fT4OCUOoNVRbJeUxZcTBAzuqvu3rmtaqTB1/FVaBiIt623
 zagIthAJIwsjcAkEN9yTvq2Mc+tMGjr8NRVD884rBwLFB3AUi6J7GXjUpoZhB/73jN2znMA
 a6WIh//wYEnUGhjJNQ3v6HzQj+GWf8r2psZe/s1c9PRAOXWwA2SBKWmKPS5qq8OfJlZ1wkC
 Wco/WogvjUefe0SZf8o9gjoFFZnyP2DDF/yh1Q1nmnhTFsWldvtPKtd8O4XPkzCSah+8BQ0
 UPlgbCMZafO6zkuecOYpMrUJvSpIXuofC1JrPggfkGal5vneUltK/u6X9Iq+uAup+zWmSIE
 2+pYbHsmB1zrRYPHMkqbBVE4iwJ24ddreLmnepUjgxd1PyoQ+5PIRuRuBNiVg5TGV3h/Emo
 mvl4YRA8P6ucGZSg9xcwqAwvtzPZ2AuFXc1ocBbMucBJGidPANmCfJ7UudY0d/+P1G/BPcM
 pPlUr0x0mjU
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

Register the ethdev configuration and device information callbacks
during PCI probe. Report queue and frame size limits and reject
unsupported multi-queue modes.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/meson.build      |  5 ++-
 drivers/net/rnpgbe/rnpgbe.h         | 10 ++++++
 drivers/net/rnpgbe/rnpgbe_ethdev.c  |  9 +++--
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 55 +++++++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h | 14 ++++++++
 5 files changed, 89 insertions(+), 4 deletions(-)
 create mode 100644 drivers/net/rnpgbe/rnpgbe_pmd_ops.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_pmd_ops.h

diff --git a/drivers/net/rnpgbe/meson.build b/drivers/net/rnpgbe/meson.build
index 7d104e0eaa..e25d08d394 100644
--- a/drivers/net/rnpgbe/meson.build
+++ b/drivers/net/rnpgbe/meson.build
@@ -10,4 +10,7 @@ endif
 subdir('base')
 objs = [base_objs]
 
-sources = files('rnpgbe_ethdev.c')
+sources = files(
+        'rnpgbe_ethdev.c',
+        'rnpgbe_pmd_ops.c',
+)
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index dd8e2827ea..99e842dd67 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -7,13 +7,23 @@
 
 #include <stdint.h>
 
+#include <rte_ether.h>
+
 #define PCI_VENDOR_ID_MUCSE                    0x8848
 #define RNPGBE_DEV_ID_N210                     0x8208
 #define RNPGBE_DEV_ID_N500                     0x8308
 #define RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD   0x8318
 
+struct rnpgbe_hw {
+	volatile uint8_t *bar2;
+	uint64_t bar2_len;
+	uint16_t device_id;
+};
+
 struct rnpgbe_eth_port {
+	struct rnpgbe_hw hw;
 	uint16_t port_id;
+	struct rte_ether_addr permanent_mac_addr;
 };
 
 #endif /* _RNPGBE_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index df0de80ca2..5fd769e13d 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -10,6 +10,7 @@
 
 #include "rnpgbe.h"
 #include "rnpgbe_logs.h"
+#include "rnpgbe_pmd_ops.h"
 
 int rnpgbe_logtype;
 
@@ -18,9 +19,11 @@ RTE_LOG_REGISTER_SUFFIX(rnpgbe_logtype, rnpgbe, NOTICE);
 static int
 rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 {
-	RTE_SET_USED(eth_dev);
+	struct rnpgbe_eth_port *port = eth_dev->data->dev_private;
+
+	rnpgbe_pmd_ops_setup(port, eth_dev);
 
-	return -ENODEV;
+	return 0;
 }
 
 static int
@@ -28,7 +31,7 @@ rnpgbe_eth_dev_uninit(struct rte_eth_dev *eth_dev)
 {
 	RTE_SET_USED(eth_dev);
 
-	return -ENODEV;
+	return 0;
 }
 
 static int
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
new file mode 100644
index 0000000000..0a62cefe22
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -0,0 +1,55 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <ethdev_driver.h>
+#include <rte_ether.h>
+
+#include "rnpgbe.h"
+#include "rnpgbe_pmd_ops.h"
+
+#define RNPGBE_MAX_RX_QUEUES 8
+#define RNPGBE_MAX_TX_QUEUES 8
+#define RNPGBE_MAX_FRAME_LEN 9722
+
+static int
+rnpgbe_dev_configure(struct rte_eth_dev *dev)
+{
+	const struct rte_eth_conf *conf = &dev->data->dev_conf;
+
+	if (conf->txmode.mq_mode != RTE_ETH_MQ_TX_NONE)
+		return -ENOTSUP;
+	if (conf->rxmode.mq_mode != RTE_ETH_MQ_RX_NONE)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int
+rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
+{
+	RTE_SET_USED(dev);
+
+	info->max_rx_queues = RNPGBE_MAX_RX_QUEUES;
+	info->max_tx_queues = RNPGBE_MAX_TX_QUEUES;
+	info->min_mtu = RTE_ETHER_MIN_MTU;
+	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
+		RTE_ETHER_CRC_LEN;
+	info->max_rx_pktlen = RNPGBE_MAX_FRAME_LEN;
+
+	return 0;
+}
+
+static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
+	.dev_configure = rnpgbe_dev_configure,
+	.dev_infos_get = rnpgbe_dev_infos_get,
+};
+
+void
+rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port, struct rte_eth_dev *dev)
+{
+	port->port_id = dev->data->port_id;
+	dev->dev_ops = &rnpgbe_eth_dev_ops;
+	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
+	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
+}
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
new file mode 100644
index 0000000000..ed2ed7ff61
--- /dev/null
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_PMD_OPS_H_
+#define _RNPGBE_PMD_OPS_H_
+
+struct rnpgbe_eth_port;
+struct rte_eth_dev;
+
+void rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port,
+		struct rte_eth_dev *dev);
+
+#endif /* _RNPGBE_PMD_OPS_H_ */
-- 
2.43.0


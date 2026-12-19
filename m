Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC13606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:16 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C249A406B6;
	Sat, 19 Dec 2026 11:21:53 +0100 (CET)
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
 by mails.dpdk.org (Postfix) with ESMTPS id 17E63406B6
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:50 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675701tf0a08660
X-QQ-Originating-IP: AjfzQvbM9ag4r21xuBgD0Frxj1M3onuuT9k+Su8GWvs=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16043408176838101535
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 03/26] net/rnpgbe: add hardware definitions and register access
Date: Sat, 19 Dec 2026 18:21:06 +0800
Message-ID: <EE28FD6555A5164D+20261219102129.927297-4-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N9Wt7AOzP+URh5nN0HzaC3pT8BzKveUXe5tjZIlDbXog35VWSbnm3RwY
 BP/XaP7huqfVMIi7LZLELeg4Ot2njqKiiraM553CFmXXWxPXkocNZnEVS/ASFjLczo9g7vh
 1lrIX/2kM30+7FW0u5DgCi4eItHrOp3bQ+EGx1QNJOZfU9K6PfilrxVJj376U/mtE39KRp6
 1z9EWWZNaqh/sjKUNy9GI6jWrlW6PLODFZupr7OUeb8SeAcxJ7+fRq5RlYDfQ+U6VE80n5h
 KziGZ7emeimpABM5iuupBQvqa6p4in6G8xbRxPLeC5ZGJZOdmPw0qa+ovUhArG86oel1tGf
 2LRAsueVRLNqbol0how2ouM5HTxi0E2D0uDKomDy6GScol1+kTcwWRrr23+/gNR/644eKso
 QwPQ6OJMXRPQM6DKgoAQB6K/HtaZSwOCDhPY0PdzzhnC650V8gUIMn23bmfj5/cukwVK6rq
 iTkraaCyfxloWrImdX+IlIRj1pWO9nvVEaC469CZlGcVdDiiQR5n17ocaIaKuUTuh2045im
 N6+oC5rY5ga+YXA9eOGO7WyLoQeBhD6uKbfpSNmd6TRgXqSctpcvm+NmJznyRqS+U5n9JQa
 m4g21P1s9vfjMSMxyNuHLJ7HKXZcggJKHj0tr9ZARY4bQ/7xvUqiX8bXqdw2vv527rZaSbd
 opQlYDdywdp2QIZrR1aTfZcvHM0+N5IcbgpPhr8txqB3cVbYHZLOeogtZ2zMwYVh3Fix0wg
 3MS6T0Il9IeKZWLtRVlacEQifC86cEwvrl03QEc7kU4p0hDWU1IolTkMQIJzQ3B4gjzTdLE
 Y70UkGpRgICEtv1qS2y70LahRFc5ItC/4Cb9F1QOlI8vaM+Sw8BZC4gn0Y2LDEABdjuY0qv
 7zJTYlvcgEK271b6anCgp2/9h4mWuqVubP1u4hMdscbatQi+1/aspxjfVGEZMaBPogYF0lm
 2w9XWffqIFHYhlGS8YYCAxy8nCCF8U3g2CFOuU/YPc50XGa9XeXcvFYUdvCqi+6/OP0psvI
 YkxbcllK7gqGRacUXIxlexISSOQrgi314OHx9dbn6uu3xB0ki+B/UxYikCv63PzjmfF40YT
 sZJo9WxmbYb/gR1mRFDlVI=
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

Define the hardware state and DMA address limits. Provide helpers
to validate DMA ranges, encode device addresses and access BAR2
registers within the mapped region.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/meson.build  |  7 ++-
 drivers/net/rnpgbe/base/rnpgbe_dma.h | 69 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.c  | 27 +++++++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h  | 31 +++++++++++++
 drivers/net/rnpgbe/rnpgbe.h          | 11 +----
 5 files changed, 134 insertions(+), 11 deletions(-)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_dma.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_hw.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_hw.h

diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index b00690e4e8..56200a4484 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -1,4 +1,9 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(c) 2026 Mucse IC Design Ltd.
 
-base_objs = []
+sources = files('rnpgbe_hw.c')
+
+base_lib = static_library('rnpgbe_base', sources,
+    dependencies: [static_rte_eal, static_rte_net, static_rte_ethdev],
+    c_args: cflags)
+base_objs = base_lib.extract_all_objects(recursive: true)
diff --git a/drivers/net/rnpgbe/base/rnpgbe_dma.h b/drivers/net/rnpgbe/base/rnpgbe_dma.h
new file mode 100644
index 0000000000..a62012f38d
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_dma.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_DMA_H_
+#define _RNPGBE_DMA_H_
+
+#include <stdint.h>
+#include <rte_memory.h>
+
+#include "rnpgbe_hw.h"
+
+#define RNPGBE_MAX_RX_QUEUES          8
+#define RNPGBE_MAX_TX_QUEUES          8
+#define RNPGBE_RX_DESC_MIN            128
+#define RNPGBE_TX_DESC_MIN            128
+#define RNPGBE_DESC_MAX               4096
+#define RNPGBE_DESC_ALIGN             2
+#define RNPGBE_TX_MAX_SEGS            32
+#define RNPGBE_RX_MAX_SEGS            64
+#define RNPGBE_RX_DESC_HIGH_WATER_TH  64
+#define RNPGBE_RX_DEFAULT_BURST       32
+#define RNPGBE_RX_TIMEOUT_TH          UINT32_C(500000000)
+#define RNPGBE_TX_DESC_HIGH_WATER_TH  8
+#define RNPGBE_TX_DEFAULT_BURST       8
+#define RNPGBE_DMA_ADDR_BITS          56
+#define RNPGBE_DMA_ADDR_MAX           ((UINT64_C(1) << RNPGBE_DMA_ADDR_BITS) - 1)
+
+static inline bool
+rnpgbe_dma_addr_valid(rte_iova_t addr, uint64_t len)
+{
+	return len != 0 && addr <= RNPGBE_DMA_ADDR_MAX &&
+		len - 1 <= RNPGBE_DMA_ADDR_MAX - addr;
+}
+
+static inline uint64_t
+rnpgbe_dma_addr(const struct rnpgbe_hw *hw, rte_iova_t addr)
+{
+	return addr | ((uint64_t)hw->pfvfnum << RNPGBE_DMA_ADDR_BITS);
+}
+
+#define RNPGBE_DMA_BASE               0x1000
+#define RNPGBE_DMA_CTRL               0x0004
+#define RNPGBE_DMA_SCATTER_MEM_SHIFT  16
+#define RNPGBE_DMA_SCATTER_MEM_MASK   UINT32_C(0xffff0000)
+#define RNPGBE_DMA_SCATTER_LEN_MAX    4096
+#define RNPGBE_DMA_AXI_ENABLE         0x0010
+#define RNPGBE_DMA_AXI_STATUS         0x0014
+#define RNPGBE_DMA_QUEUE_STRIDE       0x100
+#define RNPGBE_DMA_RX_START(q)        (0x0010 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_START(q)        (0x0018 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+
+#define RNPGBE_DMA_RX_Q_BASE_HI(q)    (0x0030 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_BASE_LO(q)    (0x0034 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_LEN(q)        (0x0038 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_HEAD(q)       (0x003c + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_TAIL(q)       (0x0040 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_FETCH_CTRL(q) (0x0044 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_TIMEOUT_TH(q) (0x0054 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_RX_Q_SCATTER(q)    (0x0058 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+
+#define RNPGBE_DMA_TX_Q_BASE_HI(q)    (0x0060 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_Q_BASE_LO(q)    (0x0064 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_Q_LEN(q)        (0x0068 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_Q_HEAD(q)       (0x006c + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_Q_TAIL(q)       (0x0070 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+#define RNPGBE_DMA_TX_Q_FETCH_CTRL(q) (0x0074 + RNPGBE_DMA_QUEUE_STRIDE * (q))
+
+#endif /* _RNPGBE_DMA_H_ */
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
new file mode 100644
index 0000000000..bfbe5d98cb
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <rte_io.h>
+
+#include "rnpgbe_hw.h"
+
+uint32_t
+rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset)
+{
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		offset > hw->bar2_len - sizeof(uint32_t))
+		return 0;
+
+	return rte_read32(hw->bar2 + offset);
+}
+
+void
+rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset, uint32_t value)
+{
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		offset > hw->bar2_len - sizeof(uint32_t))
+		return;
+
+	rte_write32(value, hw->bar2 + offset);
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
new file mode 100644
index 0000000000..28cfb3bcda
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_HW_H_
+#define _RNPGBE_HW_H_
+
+#include <stdbool.h>
+#include <stdint.h>
+
+#define PCI_VENDOR_ID_MUCSE                    0x8848
+#define RNPGBE_DEV_ID_N210                     0x8208
+#define RNPGBE_DEV_ID_N500                     0x8308
+#define RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD   0x8318
+
+#define RNPGBE_CFG_BAR                         2
+
+struct rnpgbe_hw {
+	volatile uint8_t *bar2;
+	uint64_t bar2_len;
+	uint16_t device_id;
+	uint16_t vendor_id;
+	uint8_t function;
+	uint8_t pfvfnum;
+};
+
+uint32_t rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset);
+void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
+		uint32_t value);
+
+#endif /* _RNPGBE_HW_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 99e842dd67..2baf29b3b6 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -9,16 +9,7 @@
 
 #include <rte_ether.h>
 
-#define PCI_VENDOR_ID_MUCSE                    0x8848
-#define RNPGBE_DEV_ID_N210                     0x8208
-#define RNPGBE_DEV_ID_N500                     0x8308
-#define RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD   0x8318
-
-struct rnpgbe_hw {
-	volatile uint8_t *bar2;
-	uint64_t bar2_len;
-	uint16_t device_id;
-};
+#include "base/rnpgbe_hw.h"
 
 struct rnpgbe_eth_port {
 	struct rnpgbe_hw hw;
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA0A606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:22 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B3AA40E1B;
	Sat, 19 Dec 2026 11:22:40 +0100 (CET)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by mails.dpdk.org (Postfix) with ESMTPS id 07A8340E2F
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:37 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675735ta4ae2207
X-QQ-Originating-IP: vnrmFVelsj6TaLt+8mT/6ZxOlhGjSs1oE++3raCTKfE=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5127554769790257251
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 18/26] net/rnpgbe: add RSS base operations
Date: Sat, 19 Dec 2026 18:21:21 +0800
Message-ID: <B3B9DF002FAA2D7E+20261219102129.927297-19-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NafyJWIkf4MPvVW2FzrSheJK68SuYy9NpoCS0bEVV+lQVFpnTBzaZ9BV
 ke7QWnhlF8gQbnWKFMHaI+B/ZUNp21SUKXXXRQwIOTe6O5NnIbIbdbU3GLu++a409c53ACG
 9Ecnn2h1QIFPxBoqltw/KwvZvsat604BOkzufRz9G9uyc6dQvwbH/udnHtQNL1m5Q4ms5Vr
 6xLHzkVrn5PXeiEgGdxjVLjIdFaya/xGewpdKRkBDi+B/WodKg2K5gzUpAAKHoow6Y9pvwO
 gFgSpdwjxTCEtYDuyccpbchu1UeIVBi+LiR/NOkssVdvLgsDJik6L5D7ug5YPbfVb+DNEUv
 Qt+g/2mgaKEGlJb5BI/6C89HxoROmz9YdzoMW01B4QNn8Dx9RYyju5CUftFk+VqeRxl3cmV
 Hi57kU7u95zQqCRZHjsTDrE2jJh3LCQGYpJrBopScdZlOGynnzgrugHv0i9oCiR0BQFt9ZH
 Xhe1WXy8vluK8zx68qtvy3DgD11Xo2/Gr5kS7pUk6YGMVyIVjN2wKtiGF1yQcyIOeHAmLGw
 hy6h6TLWBErf9Ur4DLsDW14rbnqymWZ+6G/yWPgeCcgScBjq7xGqezSUl94oybX21EXqsR/
 AdwmCNJ6+h9kNv8sNmdmfC8mhSDjnvBUL13iEC52HMZ6RVLiG6h2UNYmda7TvB0H5pRFqOw
 r/e40+LbkHouwsSmUFCSEb6USTQtNnR3ctDNrTKoOlVFqlnKaDoGWhBUZoY9k+ZcUMwvGDR
 vAQo+PPas//y0loMCtpCbaTv/3wLas1O0A/uzLi1JvBCRd9c9I80ydUPWAGnbDqdojl4NwT
 nBeTvFIQLKV5tPRks0sZ113yanpccuHPvxUegYiu5TP3ajTe4fF+Qb5XkfHvZdxZCth909M
 TGcLlGQht9Y/aJl6lhdjTN5w+uPfQMhJWUFyvm9DLleHM5Go4kl7S7bTsrHpBSHl2y1+NEE
 hf2uouYFBC1p42dU39zijwg5xDwhd2AXZFfyHpEdLz57KuX5XJGCKbqSqD3iu5x9MOaYsdP
 FJ+AuAU/05zTuW6XOhdysbRR/I9AwnqTa7yFB7/txtXKUB8F1xIdCZcJEmAfaAmHjW/2NVb
 BOuMNE2kMbvyOHxcgOLm2z6LNVqHIRCVjpq5qEVasJV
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

Provide register accessors for the RSS key, hash input types,
hash algorithm and redirection table. Validate register offsets
against the BAR2 mapping before accessing the hardware.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/meson.build  |   1 +
 drivers/net/rnpgbe/base/rnpgbe_rss.c | 228 +++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_rss.h |  45 ++++++
 3 files changed, 274 insertions(+)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_rss.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_rss.h

diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index 9c527d73cf..a3b5a9a959 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -6,6 +6,7 @@ sources = files(
         'rnpgbe_mbx.c',
         'rnpgbe_hw.c',
         'rnpgbe_mac.c',
+        'rnpgbe_rss.c',
 )
 
 base_lib = static_library('rnpgbe_base', sources,
diff --git a/drivers/net/rnpgbe/base/rnpgbe_rss.c b/drivers/net/rnpgbe/base/rnpgbe_rss.c
new file mode 100644
index 0000000000..98c95a4518
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_rss.c
@@ -0,0 +1,228 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+#include <stdbool.h>
+#include <string.h>
+
+#include <rte_byteorder.h>
+
+#include "rnpgbe_rss.h"
+
+#define RNPGBE_RSS_XOR_EN	RTE_BIT32(14)
+#define RNPGBE_RSS_ORDER_EN	RTE_BIT32(15)
+#define RNPGBE_RSS_IPV4_TCP	RTE_BIT32(16)
+#define RNPGBE_RSS_IPV4	RTE_BIT32(17)
+#define RNPGBE_RSS_IPV6	RTE_BIT32(20)
+#define RNPGBE_RSS_IPV6_TCP	RTE_BIT32(21)
+#define RNPGBE_RSS_IPV4_UDP	RTE_BIT32(22)
+#define RNPGBE_RSS_IPV6_UDP	RTE_BIT32(23)
+#define RNPGBE_RSS_IPV4_SCTP	RTE_BIT32(24)
+#define RNPGBE_RSS_IPV6_SCTP	RTE_BIT32(25)
+#define RNPGBE_ETH_BASE		0x10000
+
+#define RNPGBE_ETH_REG(offset)	(RNPGBE_ETH_BASE + (offset))
+
+static uint32_t
+rnpgbe_rss_hf_to_mrqc(uint64_t rss_hf)
+{
+	uint32_t mrqc = 0;
+
+	if (rss_hf & (RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 |
+		      RTE_ETH_RSS_NONFRAG_IPV4_OTHER))
+		mrqc |= RNPGBE_RSS_IPV4;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_TCP)
+		mrqc |= RNPGBE_RSS_IPV4_TCP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_UDP)
+		mrqc |= RNPGBE_RSS_IPV4_UDP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
+		mrqc |= RNPGBE_RSS_IPV4_SCTP;
+	if (rss_hf & (RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 |
+		      RTE_ETH_RSS_NONFRAG_IPV6_OTHER))
+		mrqc |= RNPGBE_RSS_IPV6;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_TCP)
+		mrqc |= RNPGBE_RSS_IPV6_TCP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_UDP)
+		mrqc |= RNPGBE_RSS_IPV6_UDP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
+		mrqc |= RNPGBE_RSS_IPV6_SCTP;
+
+	return mrqc;
+}
+
+static uint64_t
+rnpgbe_rss_mrqc_to_hf(uint32_t mrqc)
+{
+	uint64_t rss_hf = 0;
+
+	if (mrqc & RNPGBE_RSS_IPV4)
+		rss_hf |= RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 |
+			RTE_ETH_RSS_NONFRAG_IPV4_OTHER;
+	if (mrqc & RNPGBE_RSS_IPV4_TCP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV4_TCP;
+	if (mrqc & RNPGBE_RSS_IPV4_UDP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV4_UDP;
+	if (mrqc & RNPGBE_RSS_IPV4_SCTP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV4_SCTP;
+	if (mrqc & RNPGBE_RSS_IPV6)
+		rss_hf |= RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 |
+			RTE_ETH_RSS_NONFRAG_IPV6_OTHER;
+	if (mrqc & RNPGBE_RSS_IPV6_TCP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV6_TCP;
+	if (mrqc & RNPGBE_RSS_IPV6_UDP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV6_UDP;
+	if (mrqc & RNPGBE_RSS_IPV6_SCTP)
+		rss_hf |= RTE_ETH_RSS_NONFRAG_IPV6_SCTP;
+
+	return rss_hf;
+}
+
+static enum rte_eth_hash_function
+rnpgbe_rss_mrqc_to_algorithm(uint32_t mrqc)
+{
+	if (mrqc & RNPGBE_RSS_ORDER_EN)
+		return RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ_SORT;
+	if (mrqc & RNPGBE_RSS_XOR_EN)
+		return RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ;
+	/* With both mode bits clear, no RSS input type selects DEFAULT. */
+	if (rnpgbe_rss_mrqc_to_hf(mrqc) == 0)
+		return RTE_ETH_HASH_FUNCTION_DEFAULT;
+
+	return RTE_ETH_HASH_FUNCTION_TOEPLITZ;
+}
+
+static bool
+rnpgbe_rss_algorithm_supported(enum rte_eth_hash_function algorithm)
+{
+	switch (algorithm) {
+	case RTE_ETH_HASH_FUNCTION_DEFAULT:
+	case RTE_ETH_HASH_FUNCTION_TOEPLITZ:
+		return true;
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ:
+		return true;
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ_SORT:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static int
+rnpgbe_rss_check_bar(const struct rnpgbe_hw *hw, uint32_t last_reg)
+{
+	if (hw == NULL || hw->bar2 == NULL ||
+		hw->bar2_len < RNPGBE_ETH_REG(last_reg) + sizeof(uint32_t))
+		return -ENODEV;
+
+	return 0;
+}
+int
+rnpgbe_rss_hash_update_hw(struct rnpgbe_hw *hw,
+		enum rte_eth_hash_function algorithm, const uint8_t *key,
+		uint16_t key_len, uint64_t rss_hf)
+{
+	uint32_t value;
+	uint32_t mrqc;
+	uint16_t i;
+	int ret;
+
+	if (!rnpgbe_rss_algorithm_supported(algorithm))
+		return -ENOTSUP;
+	if ((rss_hf & ~RNPGBE_RSS_HF_SUPPORTED) != 0 ||
+		(key != NULL && key_len != RNPGBE_RSS_KEY_SIZE) ||
+		(key == NULL && key_len != 0))
+		return -EINVAL;
+	ret = rnpgbe_rss_check_bar(hw, RNPGBE_RSS_KEY(9));
+	if (ret != 0)
+		return ret;
+
+	if (key != NULL) {
+		for (i = 0; i < RNPGBE_RSS_KEY_SIZE / sizeof(value); i++) {
+			memcpy(&value, key + i * sizeof(value), sizeof(value));
+			rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_RSS_KEY(9 - i)),
+				rte_cpu_to_be_32(value));
+		}
+	}
+	mrqc = rnpgbe_rss_hf_to_mrqc(rss_hf);
+	switch (algorithm) {
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ:
+		mrqc |= RNPGBE_RSS_XOR_EN;
+		break;
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ_SORT:
+		mrqc |= RNPGBE_RSS_ORDER_EN;
+		break;
+	default:
+		break;
+	}
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_RSS_MRQC), mrqc);
+
+	return 0;
+}
+
+int
+rnpgbe_rss_hash_get_hw(const struct rnpgbe_hw *hw, uint8_t *key,
+		uint16_t key_len, uint64_t *rss_hf,
+		enum rte_eth_hash_function *algorithm)
+{
+	uint32_t value;
+	uint32_t mrqc;
+	uint16_t i;
+	int ret;
+
+	if (rss_hf == NULL || algorithm == NULL ||
+		(key != NULL && key_len < RNPGBE_RSS_KEY_SIZE))
+		return -EINVAL;
+	ret = rnpgbe_rss_check_bar(hw, RNPGBE_RSS_KEY(9));
+	if (ret != 0)
+		return ret;
+
+	if (key != NULL) {
+		for (i = 0; i < RNPGBE_RSS_KEY_SIZE / sizeof(value); i++) {
+			value = rte_be_to_cpu_32(rnpgbe_bar2_read(hw,
+				RNPGBE_ETH_REG(RNPGBE_RSS_KEY(9 - i))));
+			memcpy(key + i * sizeof(value), &value, sizeof(value));
+		}
+	}
+	mrqc = rnpgbe_bar2_read(hw, RNPGBE_ETH_REG(RNPGBE_RSS_MRQC));
+	*rss_hf = rnpgbe_rss_mrqc_to_hf(mrqc);
+	*algorithm = rnpgbe_rss_mrqc_to_algorithm(mrqc);
+
+	return 0;
+}
+
+int
+rnpgbe_rss_reta_update_hw(struct rnpgbe_hw *hw, const uint16_t *reta,
+		uint16_t reta_size)
+{
+	uint16_t i;
+	int ret;
+
+	if (reta == NULL || reta_size != RNPGBE_RSS_RETA_SIZE)
+		return -EINVAL;
+	ret = rnpgbe_rss_check_bar(hw, RNPGBE_RSS_RETA(reta_size - 1));
+	if (ret != 0)
+		return ret;
+	for (i = 0; i < reta_size; i++)
+		rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_RSS_RETA(i)), reta[i]);
+
+	return 0;
+}
+
+int
+rnpgbe_rss_reta_get_hw(const struct rnpgbe_hw *hw, uint16_t *reta,
+		uint16_t reta_size)
+{
+	uint16_t i;
+	int ret;
+
+	if (reta == NULL || reta_size != RNPGBE_RSS_RETA_SIZE)
+		return -EINVAL;
+	ret = rnpgbe_rss_check_bar(hw, RNPGBE_RSS_RETA(reta_size - 1));
+	if (ret != 0)
+		return ret;
+	for (i = 0; i < reta_size; i++)
+		reta[i] = rnpgbe_bar2_read(hw, RNPGBE_ETH_REG(RNPGBE_RSS_RETA(i)));
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_rss.h b/drivers/net/rnpgbe/base/rnpgbe_rss.h
new file mode 100644
index 0000000000..7e3101be23
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_rss.h
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_RSS_H_
+#define _RNPGBE_RSS_H_
+
+#include <stdint.h>
+
+#include <rte_ethdev.h>
+
+#include "rnpgbe_hw.h"
+
+#define RNPGBE_RSS_KEY_SIZE	40
+#define RNPGBE_RSS_RETA_SIZE	128
+#define RNPGBE_RSS_ALGO_CAPA \
+	(RTE_ETH_HASH_ALGO_CAPA_MASK(DEFAULT) | \
+	 RTE_ETH_HASH_ALGO_CAPA_MASK(TOEPLITZ) | \
+	 RTE_ETH_HASH_ALGO_CAPA_MASK(SYMMETRIC_TOEPLITZ) | \
+	 RTE_ETH_HASH_ALGO_CAPA_MASK(SYMMETRIC_TOEPLITZ_SORT))
+
+#define RNPGBE_RSS_MRQC		0x92a0
+#define RNPGBE_RSS_KEY(i)	(0x92d0 + (i) * sizeof(uint32_t))
+#define RNPGBE_RSS_RETA(i)	(0xe000 + (i) * sizeof(uint32_t))
+
+#define RNPGBE_RSS_HF_SUPPORTED \
+	(RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 | \
+	 RTE_ETH_RSS_NONFRAG_IPV4_OTHER | RTE_ETH_RSS_NONFRAG_IPV4_TCP | \
+	 RTE_ETH_RSS_NONFRAG_IPV4_UDP | RTE_ETH_RSS_NONFRAG_IPV4_SCTP | \
+	 RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 | \
+	 RTE_ETH_RSS_NONFRAG_IPV6_OTHER | RTE_ETH_RSS_NONFRAG_IPV6_TCP | \
+	 RTE_ETH_RSS_NONFRAG_IPV6_UDP | RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
+
+int rnpgbe_rss_hash_update_hw(struct rnpgbe_hw *hw,
+		enum rte_eth_hash_function algorithm, const uint8_t *key,
+		uint16_t key_len, uint64_t rss_hf);
+int rnpgbe_rss_hash_get_hw(const struct rnpgbe_hw *hw, uint8_t *key,
+		uint16_t key_len, uint64_t *rss_hf,
+		enum rte_eth_hash_function *algorithm);
+int rnpgbe_rss_reta_update_hw(struct rnpgbe_hw *hw, const uint16_t *reta,
+		uint16_t reta_size);
+int rnpgbe_rss_reta_get_hw(const struct rnpgbe_hw *hw, uint16_t *reta,
+		uint16_t reta_size);
+
+#endif /* _RNPGBE_RSS_H_ */
-- 
2.43.0


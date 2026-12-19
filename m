Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED80606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:19 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 50C664069F;
	Sat, 19 Dec 2026 11:22:25 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id 54EC640A89
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:23 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675722t0f8d28b5
X-QQ-Originating-IP: pNG3xYxSEH1xZJ9RvlYXFwPKBqNlriZ/UDTJtYmbN40=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16910300800378511889
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 12/26] net/rnpgbe: add MAC configuration and enable controls
Date: Sat, 19 Dec 2026 18:21:15 +0800
Message-ID: <8A6A60B24552A6F3+20261219102129.927297-13-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NR3PJyWXADsZ49ERw1paYclt8UqkFIMI6x+/vSbXv2yPWIBkPFqHSrC+
 afZmvfKUZyWxqTBbUhUISbbpOT9fBvebo49bjyEQopyRHFKjxlnv1PIuJdOHBcKIuWAf4/H
 jVuo8NhxNgK5HR6Pmcphz3U3DvwdBfhZKS9YYyigdrUtNY5qJPWs5WAwx5/gGQqckSWKMR0
 uQ5XMuP7NOHgNYTC4lOZwpyEw6ER7K69vYBzkxx7/Lm8o379j2s1rXRLobIkgz0ZpPIA313
 tlYkN2a8wfL+Y/OHzHvXziS3CzctBoKW2QgpHEAYqVEzm6EZsc9gbfKsmA4f10PnOwX9YLV
 9zk3eCMxFPLOOf7pilyENg13AIKg/wJBu6tTMa+6PIZhePX9Pd8We3hGGkl4PRsl4CnwUoU
 dHbPlqXuzg49RAwlda2lgNiwcNDs8w0fnUPS+F9MJdkhxTQPPdX9p828G1d9NK7xon7lOgB
 LzBgizJOIU2twfV984MhT1TPmtrMRZ9AsJktb7daUzgIMZdkg4CYJ7joU3iFtJEijoBAd4G
 I68VI56TXVBFMMtzCKpTt6HHXXs2bpM+xp/zttc4/Y0Kz34O7Yx59C3KRsdtO7m2Cx953cg
 s5vLkcBs9dBVu/O9f6gg6EWhDjCRhDfh82qGZ9IVtwieyduG0FUGa7xE3lFnqLUVLXC1fyz
 ojWJ1LAp0srbB5AljL5lKGL58H0a0xsG89syZU/uT8LTwe+BvSFMSVOhBnqZ0Naw6Ikw6aX
 bZCiMKH+B6WJaAr9ZETFAMcR+sklcxShUl1LoFvU/HJXfjav2FiF/cCD/tcF1gOQFia2aIC
 KwQx44L6CvWhZSjgxntPs7u9EccAUgPXfP8OQaXMUmXqVMhTiG4LipzQGTR0Eu+QAPeeTwL
 fa/iz/p0cM8oYDxfZeX63zpcD3WrO1V60LNvCcBgTAn89McrXJnt4SWh8g5pPoaJUf9qNZh
 IaYp2FgulhehG/EjZgQ9Ny5Fd+JQXaWLs8IdEm+TP1jPOTyEt8QaNcxvhPFRnBDkQPUpB6J
 AB3L1nfVDpr4aRh9ApWjeT140OL7OOX9h7dvSUzGXfdBKWNCRgkBE6DoU4TioUAqErk1Vyv
 iAyXV/sEsI+CsdocnL6Fw4=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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

Provide bounded MAC register access and configure GMAC frame
handling and receive filtering.

Control reception and transmission independently. Verify that the
Rx enable bit clears when disabling reception.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/rnpgbe_mac.c | 168 ++++++++++++++++++++++++++-
 drivers/net/rnpgbe/base/rnpgbe_mac.h |   9 ++
 2 files changed, 175 insertions(+), 2 deletions(-)

diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index d81b1f817d..8c5a71aa74 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -8,10 +8,34 @@
 
 #include "rnpgbe_mac.h"
 
+#define RNPGBE_MAC_STRIDE			0x40000
+#define RNPGBE_GMAC_CONFIG			0x0
+#define RNPGBE_GMAC_AUTO_CRC_STRIP		(UINT32_C(1) << 7)
+#define RNPGBE_GMAC_IP_CHECKSUM			(UINT32_C(1) << 10)
+#define RNPGBE_GMAC_DUPLEX			(UINT32_C(1) << 11)
+#define RNPGBE_GMAC_JUMBO_ENABLE		(UINT32_C(1) << 20)
+#define RNPGBE_GMAC_TX_CONFIG			(UINT32_C(1) << 24)
+#define RNPGBE_GMAC_CRC_STRIP			(UINT32_C(1) << 25)
+#define RNPGBE_GMAC_STANDARD_FRAME		(UINT32_C(1) << 27)
+#define RNPGBE_GMAC_RX_ENABLE			(UINT32_C(1) << 2)
+#define RNPGBE_GMAC_TX_ENABLE			(UINT32_C(1) << 3)
+
+#define RNPGBE_PROMISC_CTRL		0x9110
+#define RNPGBE_PROMISC_MULTICAST	(UINT32_C(1) << 8)
+#define RNPGBE_PROMISC_UNICAST		(UINT32_C(1) << 9)
+#define RNPGBE_PROMISC_BROADCAST	(UINT32_C(1) << 10)
+#define RNPGBE_MAC_FILTER_CTRL		0x9114
+#define RNPGBE_MAC_FILTER_UNICAST	(UINT32_C(1) << 3)
+#define RNPGBE_MAC_FILTER_MULTICAST	(UINT32_C(1) << 4)
 #define RNPGBE_MAC_ADDR_LOW(i)	(0xa000 + (i) * sizeof(uint32_t))
 #define RNPGBE_MAC_ADDR_HIGH(i)	(0xa400 + (i) * sizeof(uint32_t))
-#define RNPGBE_MAC_ADDR_ENABLE	(UINT32_C(1) << 31)
-#define RNPGBE_ETH_BASE		0x10000
+#define RNPGBE_MAC_ADDR_ENABLE		(UINT32_C(1) << 31)
+#define RNPGBE_ETH_BASE			0x10000
+#define RNPGBE_MAC_BASE			0x20000
+#define RNPGBE_GMAC_FILTER		0x4
+#define RNPGBE_GMAC_FILTER_PR		(UINT32_C(1) << 0)
+#define RNPGBE_GMAC_FILTER_PM		(UINT32_C(1) << 4)
+#define RNPGBE_GMAC_FILTER_RA		(UINT32_C(1) << 31)
 
 #define RNPGBE_ETH_REG(offset)		(RNPGBE_ETH_BASE + (offset))
 
@@ -56,3 +80,143 @@ rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index)
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_LOW(index)), 0);
 	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_HIGH(index)), 0);
 }
+
+static int
+rnpgbe_mac_filter_set(struct rnpgbe_hw *hw, uint32_t set, uint32_t clear)
+{
+	uint32_t filter;
+	uint32_t gmac_filter;
+	uint32_t promisc;
+	int ret;
+
+	ret = rnpgbe_mac_check_bar(hw, RNPGBE_MAC_FILTER_CTRL);
+	if (ret != 0)
+		return ret;
+	promisc = rnpgbe_bar2_read(hw, RNPGBE_ETH_REG(RNPGBE_PROMISC_CTRL));
+	promisc |= RNPGBE_PROMISC_BROADCAST;
+	promisc |= set;
+	promisc &= ~clear;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_PROMISC_CTRL), promisc);
+	filter = RNPGBE_MAC_FILTER_UNICAST | RNPGBE_MAC_FILTER_MULTICAST;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_FILTER_CTRL), filter);
+	if (hw->bar2 == NULL || hw->bar2_len <
+		RNPGBE_MAC_BASE + RNPGBE_GMAC_FILTER + sizeof(uint32_t))
+		return -ENODEV;
+	gmac_filter = rnpgbe_bar2_read(hw,
+		RNPGBE_MAC_BASE + RNPGBE_GMAC_FILTER);
+	gmac_filter |= RNPGBE_GMAC_FILTER_PM | RNPGBE_GMAC_FILTER_PR;
+	gmac_filter &= ~RNPGBE_GMAC_FILTER_RA;
+	rnpgbe_bar2_write(hw, RNPGBE_MAC_BASE + RNPGBE_GMAC_FILTER,
+		gmac_filter);
+
+	return 0;
+}
+
+int
+rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
+		bool allmulticast)
+{
+	uint32_t mask = RNPGBE_PROMISC_UNICAST | RNPGBE_PROMISC_MULTICAST;
+	uint32_t set = 0;
+
+	if (promiscuous)
+		set |= RNPGBE_PROMISC_UNICAST;
+	if (promiscuous || allmulticast)
+		set |= RNPGBE_PROMISC_MULTICAST;
+	return rnpgbe_mac_filter_set(hw, set, mask & ~set);
+}
+
+uint32_t
+rnpgbe_mac_read(const struct rnpgbe_hw *hw, uint8_t port_id,
+		uint32_t offset)
+{
+	uint64_t reg = RNPGBE_MAC_BASE + (uint64_t)port_id * RNPGBE_MAC_STRIDE +
+		offset;
+
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		reg > hw->bar2_len - sizeof(uint32_t))
+		return 0;
+
+	return rnpgbe_bar2_read(hw, reg);
+}
+
+static int
+rnpgbe_mac_write(const struct rnpgbe_hw *hw, uint8_t port_id,
+		uint32_t offset, uint32_t value)
+{
+	uint64_t reg = RNPGBE_MAC_BASE + (uint64_t)port_id * RNPGBE_MAC_STRIDE +
+		offset;
+
+	if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		reg > hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+
+	rnpgbe_bar2_write(hw, reg, value);
+	return 0;
+}
+
+static bool
+rnpgbe_mac_config_invalid(uint32_t config)
+{
+	return config == UINT32_MAX || config == UINT32_C(0xadbaadba);
+}
+
+int
+rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo)
+{
+	uint32_t config;
+
+	if (hw == NULL)
+		return -EINVAL;
+	config = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_CONFIG);
+	if (rnpgbe_mac_config_invalid(config))
+		return -ENODEV;
+	config |= RNPGBE_GMAC_DUPLEX | RNPGBE_GMAC_TX_CONFIG |
+		RNPGBE_GMAC_IP_CHECKSUM | RNPGBE_GMAC_AUTO_CRC_STRIP |
+		RNPGBE_GMAC_CRC_STRIP;
+	if (jumbo) {
+		config |= RNPGBE_GMAC_JUMBO_ENABLE;
+	} else {
+		config &= ~RNPGBE_GMAC_JUMBO_ENABLE;
+		config |= RNPGBE_GMAC_STANDARD_FRAME;
+	}
+
+	return rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_CONFIG, config);
+}
+
+int
+rnpgbe_mac_rx_enable(struct rnpgbe_hw *hw, bool enable)
+{
+	uint32_t config = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_CONFIG);
+	int ret;
+
+	if (rnpgbe_mac_config_invalid(config))
+		return -ENODEV;
+	if (enable)
+		config |= RNPGBE_GMAC_RX_ENABLE;
+	else
+		config &= ~RNPGBE_GMAC_RX_ENABLE;
+
+	ret = rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_CONFIG, config);
+	if (ret != 0 || enable)
+		return ret;
+	config = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_CONFIG);
+	if (rnpgbe_mac_config_invalid(config))
+		return -ENODEV;
+	return (config & RNPGBE_GMAC_RX_ENABLE) ? -EIO : 0;
+}
+
+int
+rnpgbe_mac_tx_enable(struct rnpgbe_hw *hw, bool enable)
+{
+	uint32_t config = rnpgbe_mac_read(hw, 0, RNPGBE_GMAC_CONFIG);
+
+	if (rnpgbe_mac_config_invalid(config))
+		return -ENODEV;
+	if (enable)
+		config |= RNPGBE_GMAC_TX_ENABLE;
+	else
+		config &= ~RNPGBE_GMAC_TX_ENABLE;
+
+	return rnpgbe_mac_write(hw, 0, RNPGBE_GMAC_CONFIG, config);
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
index c4b26d9148..b0c3fa8f71 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -5,6 +5,7 @@
 #ifndef _RNPGBE_MAC_H_
 #define _RNPGBE_MAC_H_
 
+#include <stdbool.h>
 #include <stdint.h>
 
 #include "rnpgbe_hw.h"
@@ -14,5 +15,13 @@
 int rnpgbe_mac_addr_set(struct rnpgbe_hw *hw, uint32_t index,
 		const uint8_t *addr);
 void rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index);
+int rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
+		bool allmulticast);
+
+uint32_t rnpgbe_mac_read(const struct rnpgbe_hw *hw, uint8_t port_id,
+		uint32_t offset);
+int rnpgbe_mac_configure(struct rnpgbe_hw *hw, bool jumbo);
+int rnpgbe_mac_rx_enable(struct rnpgbe_hw *hw, bool enable);
+int rnpgbe_mac_tx_enable(struct rnpgbe_hw *hw, bool enable);
 
 #endif /* _RNPGBE_MAC_H_ */
-- 
2.43.0


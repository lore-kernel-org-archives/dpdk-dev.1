Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD58606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:50 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 468A040B99;
	Sat, 19 Dec 2026 11:22:01 +0100 (CET)
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by mails.dpdk.org (Postfix) with ESMTPS id E135240A77
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:57 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675710t3a445506
X-QQ-Originating-IP: FDznZ9W57SOOrn0rF8CBYniEIOaKIwipdTtfF/jxI3M=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6271852606210321699
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 07/26] net/rnpgbe: discover MAC address and link state
Date: Sat, 19 Dec 2026 18:21:10 +0800
Message-ID: <E8FFDFCB8D388528+20261219102129.927297-8-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NafyJWIkf4MPK+WjiVoMVON4tmrAoBXYsQOQjoLsNXRakhSSiYBGg5nF
 oy2qnMuaXWdZcPrMIAAx5sPibptuUJgEakKHKUKu3m/7sjB3djP/Ymrlrczd/pYS6TJ2qVq
 4sbKv29drru3Tt1AUNNtn1IyEoyanQdYbgvXmSYXrpV2hAZ7Bhlf8OQ+LensU9Sihdoq233
 MNOP4fEqDrCw3x1ER2l8YUXhgulMQh+YCWFG7yOS4H3csfCfsZtvTk53BzJb0TL7B3BKa5W
 fgqTH8txQpbnOqwi2MtdiHN23+0/RhurANXUXwcSWdqpMAQW6eX4+IjJoWdXZYXPhfsxhWU
 Ei6H0HlVSKMKwQ6iGf0q/TGAmQd5qODVPdu78FkJgHH4oRehf+jfrm88t91H9997oeKjIMv
 wCX9OWtFg1Un6DsEwhnfY0snacMHGUyFUwNamOcJxTZEambpkr8KY241N61WLnwp1wukg5f
 85+o2nuFBHVn0DEBomBC3fHRssxKYdKXOKOT0oAoI9GKpln6MCuYq7GZs9oEPrDZ0bt4A5h
 ecDjldF3jCtIibhPpJJhT13cmeA3FCtUVHhHVQIVdohtVEMZ6AvP0M12g4C74p079CpICWY
 BCoNG7qjNRQ6/iz3BZq6DxtddEN6rITR8e2bp05Losx/0mrBDmCfmD5UI+b7B+wGP33BUca
 ikZy2w0tF7/ekUXicErLlz57GCaO+UAxs8EprTQC5ORl9h8wDy9UPhCKjg4rLNoC2ugE2WJ
 kJqaUBBe0C/Fu2HT8Bo2MMnCz2TbG7Ep8EtffJoB0vwBxsVEyemp5dRuclOW7KwvpWemlEz
 DcMLw5azyH2ynaJpl+OsiNjmvw13FGMOQF9p+mSo6aHj73mkV19r8oqBHWdJnoKxMLHo93B
 Av5H/cx3D189G2QWNNMTt+ptVX9A9Z0aovjXIpmi6vXwk2nF/P5+bnbfJWoYSrCqDBAqzZV
 CNuap6OzF+xkfxPBbGDnyeg6HI/9FiWdTAK5G65DurDjxA++LldYRC6J34UzjbwRdXtA6V2
 skDGbxT0EahEA55tqIoLiysVaa3Pf6nI6ZfSA+fM/VKLJexFjC6HbvERVHCtbe01DJVIKgQ
 iR7H9RZ6SneX88e0eIsvsv0aPhAeEb8k6ZjnETNPezV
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

Retrieve the permanent MAC address and link capabilities from
firmware during probe. Register the MAC address with ethdev.

Use the firmware lane status command for link queries on all
ports and publish link changes atomically.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/rnpgbe.rst           |   3 +
 drivers/net/rnpgbe/base/meson.build  |   1 +
 drivers/net/rnpgbe/base/rnpgbe_fw.h  |   1 +
 drivers/net/rnpgbe/base/rnpgbe_hw.c  |  35 +++++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h  |   6 ++
 drivers/net/rnpgbe/base/rnpgbe_mac.c |  58 +++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_mac.h |  18 +++++
 drivers/net/rnpgbe/rnpgbe_ethdev.c   | 104 +++++++++++++++++++++++++--
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c  |  26 +++++++
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h  |   1 +
 10 files changed, 249 insertions(+), 4 deletions(-)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mac.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mac.h

diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index a547169968..f1fd9fbebf 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -29,3 +29,6 @@ Prerequisites
 
 #. Bind the intended device to ``igb_uio``, ``uio_pci_generic``, or
    ``vfio-pci``.
+
+During probe, the PMD discovers the permanent MAC address and the initial
+link state reported by firmware.
diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index 6c2dedd967..9c527d73cf 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -5,6 +5,7 @@ sources = files(
         'rnpgbe_fw.c',
         'rnpgbe_mbx.c',
         'rnpgbe_hw.c',
+        'rnpgbe_mac.c',
 )
 
 base_lib = static_library('rnpgbe_base', sources,
diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.h b/drivers/net/rnpgbe/base/rnpgbe_fw.h
index 2ca92769cd..4622d2792b 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_fw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.h
@@ -21,6 +21,7 @@
 #define RNPGBE_FW_REQ_DATA_DWORDS		8
 #define RNPGBE_FW_REPLY_DATA_DWORDS		10
 
+#define RNPGBE_FW_LANE_LINK_UP		(UINT16_C(1) << 0)
 #define RNPGBE_FW_LANE_SGMII		(UINT16_C(1) << 7)
 #define RNPGBE_FW_LANE_FULL_DUPLEX	(UINT16_C(1) << 1)
 
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index 37a24145d2..ec92cb2fee 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -9,9 +9,16 @@
 #include <rte_common.h>
 #include <rte_io.h>
 
+#include "rnpgbe_dma.h"
 #include "rnpgbe_hw.h"
 #include "rnpgbe_mbx.h"
 
+#define RNPGBE_ETH_BASE				0x10000
+#define RNPGBE_ETH_BYPASS			0x8000
+#define RNPGBE_HOST_FILTER			0x800c
+#define RNPGBE_REDIRECT_ENABLE			0x8030
+#define RNPGBE_PKT_LEN_ERR_DROP			0x807c
+
 int
 rnpgbe_hw_init(struct rnpgbe_hw *hw, const struct rte_pci_device *pci_dev)
 {
@@ -57,3 +64,31 @@ rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset, uint32_t value)
 
 	rte_write32(value, hw->bar2 + offset);
 }
+
+int
+rnpgbe_hw_start(struct rnpgbe_hw *hw)
+{
+	static const uint32_t offsets[] = {
+		RNPGBE_DMA_AXI_ENABLE,
+		RNPGBE_ETH_BASE + RNPGBE_ETH_BYPASS,
+		RNPGBE_ETH_BASE + RNPGBE_HOST_FILTER,
+		RNPGBE_ETH_BASE + RNPGBE_REDIRECT_ENABLE,
+		RNPGBE_ETH_BASE + RNPGBE_PKT_LEN_ERR_DROP,
+	};
+	unsigned int i;
+
+	if (hw == NULL || hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t))
+		return -ENODEV;
+	for (i = 0; i < RTE_DIM(offsets); i++) {
+		if (offsets[i] > hw->bar2_len - sizeof(uint32_t))
+			return -ENODEV;
+	}
+
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_ETH_BYPASS, 0);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_HOST_FILTER, 1);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_REDIRECT_ENABLE, 1);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_BASE + RNPGBE_PKT_LEN_ERR_DROP, 1);
+	rnpgbe_bar2_write(hw, RNPGBE_DMA_AXI_ENABLE, 0xf);
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index 277147b7dc..751615843c 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -39,6 +39,10 @@ struct rnpgbe_hw {
 	uint16_t vendor_id;
 	uint8_t function;
 	uint8_t pfvfnum;
+	uint32_t supported_link;
+	uint32_t link_speed;
+	bool is_sgmii;
+	bool link_full_duplex;
 	struct rnpgbe_mbx_info mbx;
 };
 
@@ -48,4 +52,6 @@ uint32_t rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset);
 void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
 		uint32_t value);
 
+int rnpgbe_hw_start(struct rnpgbe_hw *hw);
+
 #endif /* _RNPGBE_HW_H_ */
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
new file mode 100644
index 0000000000..d81b1f817d
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -0,0 +1,58 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+
+#include <rte_common.h>
+
+#include "rnpgbe_mac.h"
+
+#define RNPGBE_MAC_ADDR_LOW(i)	(0xa000 + (i) * sizeof(uint32_t))
+#define RNPGBE_MAC_ADDR_HIGH(i)	(0xa400 + (i) * sizeof(uint32_t))
+#define RNPGBE_MAC_ADDR_ENABLE	(UINT32_C(1) << 31)
+#define RNPGBE_ETH_BASE		0x10000
+
+#define RNPGBE_ETH_REG(offset)		(RNPGBE_ETH_BASE + (offset))
+
+static int
+rnpgbe_mac_check_bar(const struct rnpgbe_hw *hw, uint32_t last_reg)
+{
+	if (hw == NULL || hw->bar2 == NULL ||
+		hw->bar2_len < RNPGBE_ETH_REG(last_reg) + sizeof(uint32_t))
+		return -ENODEV;
+
+	return 0;
+}
+
+int
+rnpgbe_mac_addr_set(struct rnpgbe_hw *hw, uint32_t index, const uint8_t *addr)
+{
+	uint32_t high;
+	uint32_t low;
+	int ret;
+
+	if (addr == NULL || index >= RNPGBE_MAC_ADDR_TABLE_SIZE)
+		return -EINVAL;
+	ret = rnpgbe_mac_check_bar(hw, RNPGBE_MAC_ADDR_HIGH(index));
+	if (ret != 0)
+		return ret;
+
+	high = ((uint32_t)addr[0] << 8) | addr[1] | RNPGBE_MAC_ADDR_ENABLE;
+	low = ((uint32_t)addr[2] << 24) | ((uint32_t)addr[3] << 16) |
+		((uint32_t)addr[4] << 8) | addr[5];
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_HIGH(index)), high);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_LOW(index)), low);
+
+	return 0;
+}
+
+void
+rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index)
+{
+	if (index >= RNPGBE_MAC_ADDR_TABLE_SIZE ||
+		rnpgbe_mac_check_bar(hw, RNPGBE_MAC_ADDR_HIGH(index)) != 0)
+		return;
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_LOW(index)), 0);
+	rnpgbe_bar2_write(hw, RNPGBE_ETH_REG(RNPGBE_MAC_ADDR_HIGH(index)), 0);
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
new file mode 100644
index 0000000000..c4b26d9148
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_MAC_H_
+#define _RNPGBE_MAC_H_
+
+#include <stdint.h>
+
+#include "rnpgbe_hw.h"
+
+#define RNPGBE_MAC_ADDR_TABLE_SIZE	32
+
+int rnpgbe_mac_addr_set(struct rnpgbe_hw *hw, uint32_t index,
+		const uint8_t *addr);
+void rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index);
+
+#endif /* _RNPGBE_MAC_H_ */
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index b657ebed51..fac6ba9fdc 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -6,8 +6,14 @@
 
 #include <ethdev_pci.h>
 #include <rte_common.h>
+#include <rte_malloc.h>
+#include <rte_memory.h>
 #include <rte_pci.h>
 
+#include "base/rnpgbe_fw.h"
+#include "base/rnpgbe_dma.h"
+#include "base/rnpgbe_hw.h"
+#include "base/rnpgbe_mac.h"
 #include "rnpgbe.h"
 #include "rnpgbe_logs.h"
 #include "rnpgbe_pmd_ops.h"
@@ -23,23 +29,113 @@ rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 		RTE_CLASS_TO_BUS_DEVICE(eth_dev, *pci_dev);
 	struct rnpgbe_eth_port *port = eth_dev->data->dev_private;
 	struct rnpgbe_hw *hw = &port->hw;
+	struct rnpgbe_fw_capability capability;
+	struct rnpgbe_fw_lane_status lane_status;
+	bool driver_loaded = false;
 	int ret;
 
 	ret = rnpgbe_hw_init(hw, pci_dev);
 	if (ret != 0)
 		return ret;
+	if (rte_mem_check_dma_mask(RNPGBE_DMA_ADDR_BITS) != 0) {
+		RNPGBE_LOG(ERR, "memory exceeds the 56-bit DMA address limit");
+		return -ENODEV;
+	}
+	ret = rnpgbe_fw_get_capability(hw, &capability);
+	if (ret != 0)
+		return ret;
+	hw->pfvfnum = (uint8_t)rte_le_to_cpu_16(capability.pf_num);
+	ret = rnpgbe_fw_reset_hw(hw);
+	if (ret != 0)
+		return ret;
+	ret = rnpgbe_hw_start(hw);
+	if (ret != 0)
+		return ret;
+	ret = rnpgbe_fw_get_lane_status(hw, &lane_status);
+	if (ret != 0)
+		return ret;
+	hw->supported_link = lane_status.supported_link;
+	hw->link_speed = lane_status.speed;
+	hw->is_sgmii = (lane_status.flags & RNPGBE_FW_LANE_SGMII) != 0;
+	hw->link_full_duplex =
+		(lane_status.flags & RNPGBE_FW_LANE_FULL_DUPLEX) != 0;
+	RNPGBE_LOG(DEBUG, "lane flags=0x%x speed=%u supported=0x%x sgmii=%d",
+		lane_status.flags, lane_status.speed, lane_status.supported_link,
+		hw->is_sgmii);
+	ret = rnpgbe_fw_set_driver_state(hw, true);
+	if (ret != 0)
+		return ret;
+	driver_loaded = true;
+	ret = rnpgbe_fw_get_mac_addr(hw, capability.pf_num,
+		port->permanent_mac_addr.addr_bytes);
+	if (ret != 0)
+		goto driver_unload;
+	if (!rte_is_valid_assigned_ether_addr(&port->permanent_mac_addr)) {
+		ret = -EADDRNOTAVAIL;
+		goto driver_unload;
+	}
+	ret = rnpgbe_mac_addr_set(hw, 0, port->permanent_mac_addr.addr_bytes);
+	if (ret != 0)
+		goto driver_unload;
+
+	eth_dev->data->mac_addrs = rte_zmalloc("rnpgbe_mac_addrs",
+		RNPGBE_MAC_ADDR_TABLE_SIZE * sizeof(*eth_dev->data->mac_addrs), 0);
+	if (eth_dev->data->mac_addrs == NULL) {
+		ret = -ENOMEM;
+		goto driver_unload;
+	}
+	rte_ether_addr_copy(&port->permanent_mac_addr,
+		eth_dev->data->mac_addrs);
 
 	rnpgbe_pmd_ops_setup(port, eth_dev);
 
 	return 0;
+
+driver_unload:
+	if (eth_dev->data->mac_addrs != NULL) {
+		rte_free(eth_dev->data->mac_addrs);
+		eth_dev->data->mac_addrs = NULL;
+	}
+	if (driver_loaded)
+		rnpgbe_fw_set_driver_state(hw, false);
+	return ret;
+}
+
+int
+rnpgbe_dev_close(struct rte_eth_dev *eth_dev)
+{
+	struct rnpgbe_eth_port *port = eth_dev->data->dev_private;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	return rnpgbe_fw_set_driver_state(&port->hw, false);
 }
 
 static int
 rnpgbe_eth_dev_uninit(struct rte_eth_dev *eth_dev)
 {
-	RTE_SET_USED(eth_dev);
+	int ret;
 
-	return 0;
+	ret = rnpgbe_dev_close(eth_dev);
+	if (ret != 0)
+		return ret;
+	rte_free(eth_dev->data->mac_addrs);
+	eth_dev->data->mac_addrs = NULL;
+
+	return ret;
+}
+
+static int
+rnpgbe_pci_uninit(struct rte_eth_dev *eth_dev)
+{
+	int ret;
+
+	ret = rnpgbe_eth_dev_uninit(eth_dev);
+	if (ret != 0)
+		RNPGBE_LOG(ERR, "device shutdown failed during PCI removal: %d", ret);
+
+	return ret;
 }
 
 static int
@@ -49,9 +145,9 @@ rnpgbe_pci_remove(struct rte_pci_device *pci_dev)
 
 	eth_dev = rte_eth_dev_allocated(pci_dev->device.name);
 	if (eth_dev == NULL)
-		return -ENODEV;
+		return 0;
 
-	return rte_eth_dev_pci_generic_remove(pci_dev, rnpgbe_eth_dev_uninit);
+	return rte_eth_dev_pci_generic_remove(pci_dev, rnpgbe_pci_uninit);
 }
 
 static int
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index 0a62cefe22..c5835efb7e 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -7,6 +7,7 @@
 
 #include "rnpgbe.h"
 #include "rnpgbe_pmd_ops.h"
+#include "base/rnpgbe_fw.h"
 
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
@@ -25,6 +26,28 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_eth_link link = {
+		.link_duplex = RTE_ETH_LINK_FULL_DUPLEX,
+		.link_autoneg = RTE_ETH_LINK_FIXED,
+	};
+	struct rnpgbe_fw_lane_status lane = {0};
+	bool link_up;
+	int ret;
+
+	RTE_SET_USED(wait_to_complete);
+	ret = rnpgbe_fw_get_lane_status(&port->hw, &lane);
+	if (ret != 0)
+		return ret;
+	link_up = (lane.flags & RNPGBE_FW_LANE_LINK_UP) != 0;
+
+	link.link_status = link_up ? RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
+	return rte_eth_linkstatus_set(dev, &link);
+}
+
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -32,6 +55,7 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 
 	info->max_rx_queues = RNPGBE_MAX_RX_QUEUES;
 	info->max_tx_queues = RNPGBE_MAX_TX_QUEUES;
+	info->max_mac_addrs = 1;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
 		RTE_ETHER_CRC_LEN;
@@ -42,7 +66,9 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 
 static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_configure = rnpgbe_dev_configure,
+	.dev_close = rnpgbe_dev_close,
 	.dev_infos_get = rnpgbe_dev_infos_get,
+	.link_update = rnpgbe_link_update,
 };
 
 void
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
index ed2ed7ff61..262df1340e 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
@@ -10,5 +10,6 @@ struct rte_eth_dev;
 
 void rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port,
 		struct rte_eth_dev *dev);
+int rnpgbe_dev_close(struct rte_eth_dev *dev);
 
 #endif /* _RNPGBE_PMD_OPS_H_ */
-- 
2.43.0


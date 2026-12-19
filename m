Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077A4606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:32 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6830940A70;
	Sat, 19 Dec 2026 11:21:57 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id 999D540A67
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:54 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675708t5ab769b8
X-QQ-Originating-IP: kURcMm36xEjWA6QyP83WPSOKcnsyc3HMPqrhzZegYNA=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:47 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13855948761640310797
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 06/26] net/rnpgbe: add firmware command interface
Date: Sat, 19 Dec 2026 18:21:09 +0800
Message-ID: <1BADEE5638184E44+20261219102129.927297-7-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OMM1lJuT3MNK392EVJ4HAADoNuR2sqEvPJHiMHL2ZkVHs8HrkwDo1jW0
 la6/XdPpuToqhGTUE6Zodzj7lRT7RgfpZcxLfqjRaCh9jOC1pG41mV7iqBMRhijPGHKxLSC
 tAbqOuKdUrNJ5RdIHXv8ZR7MOkevQVSaxVaPplIinLDLkImAnx6dtTW15t62CInJpPOmWm4
 FvyTXjIDC+AHCvtJswTWwFFeqKsGhL2dEPQjoaRSrAJF64TJn4SvIa5QDbt3leEiJ3Jriog
 4CeS1eQ0JeyH4QhUkkMtixMqzv14gAKJgbWOH/vudcK0j1yr7lzHHEz319Qx9wK3tSPdTtB
 U7th/yOdFYJUtv7UYXsRJOXjiajAs1ocNXKboFq1+R4rS/xeMQVNuvaKLmgKP6lZG+VwX0p
 tr9ac2BVUG+Ai2L81PvXfnL/+rKluCyLTogQ3f2eJcUHNeDaJU/1S7wGXdI65Elq5rqQNlg
 FYweEdoHT+8sCkzAqXC0TiQjw0dKQfP7w07P46m5LrKkkXWOvp2N8eS8vg+7qvvvNRwJqPC
 GQPbuFexOEAw3MIF+9ZL2FMMqWS2PSfkmTrxFyAbvyOnlK4pRw6YZEwbcsxa/Ex8em/LUD8
 5FLoQvJILrJEEZlNhNkTn+ukKlf+JEkktSZaxjUzUH3DD2Gl0FSFDljpJOA/JoRLFCJZj0O
 pOQBy6bY3NNpUMqCeb8a/UY6M/3Ls5xzy8fHDlYmE89LeCKs5E5rfveQNqhaLECfwdu2jgW
 cE7H1KvclUSpAERyVdDLR+IMGnJZAdW1G7MGFrd27srBq/Aqh4C7hkBrCkqHoxTUjy6mibV
 nV6DybLvgshmCjCOfiO3Xsv+zbijra/8CL/qNs4PBq70v3Wxq4D+6TLYp4199PCKvq9BH4/
 YuSkHpVwmGFPqAyvE06mlCAJM9EYifzPW+d/kQlIs/cr803L5AptX3SpZNIRvZt3FmCl9ey
 U9keqcOnQTjdrS2nxYdK+l/7MIlPzZxQ4gbKz6U7bT/2XinJqlXmPXHuEVutKh7JkDvkaSA
 9DdkQE4+3LEuzYd5ArdYD8Ka/dYW6vM+p0BamaznQnkEAhXqTdlnwFGiEzPdyoad7reSWrt
 SCprKTLmeZ5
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

Implement firmware requests and responses over the PF mailbox
for device initialization, capability discovery, MAC address
retrieval and link management.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/meson.build |   1 +
 drivers/net/rnpgbe/base/rnpgbe_fw.c | 242 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_fw.h |  83 ++++++++++
 3 files changed, 326 insertions(+)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_fw.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_fw.h

diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index ff1511b27e..6c2dedd967 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -2,6 +2,7 @@
 # Copyright(c) 2026 Mucse IC Design Ltd.
 
 sources = files(
+        'rnpgbe_fw.c',
         'rnpgbe_mbx.c',
         'rnpgbe_hw.c',
 )
diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.c b/drivers/net/rnpgbe/base/rnpgbe_fw.c
new file mode 100644
index 0000000000..37dd51d6c8
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.c
@@ -0,0 +1,242 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_cycles.h>
+#include <rte_ether.h>
+
+#include "rnpgbe_dma.h"
+#include "rnpgbe_fw.h"
+#include "rnpgbe_mbx.h"
+#include "../rnpgbe_logs.h"
+
+#define RNPGBE_FW_CAPABILITY_RETRIES	11
+
+struct rnpgbe_fw_request {
+	uint16_t flags;
+	uint16_t opcode;
+	uint16_t data_len;
+	uint16_t ret_value;
+	uint32_t cookie_lo;
+	uint32_t cookie_hi;
+	uint32_t reply_lo;
+	uint32_t reply_hi;
+	uint32_t data[RNPGBE_FW_REQ_DATA_DWORDS];
+};
+
+static_assert(sizeof(struct rnpgbe_fw_request) ==
+		RNPGBE_MBX_MSG_DWORDS * sizeof(uint32_t),
+		"firmware request must fit the mailbox");
+static_assert(sizeof(struct rnpgbe_fw_reply) ==
+		RNPGBE_MBX_MSG_DWORDS * sizeof(uint32_t),
+		"firmware reply must fit the mailbox");
+
+static int
+rnpgbe_fw_cmd_post(struct rnpgbe_hw *hw, uint16_t opcode,
+		const uint32_t *data, uint16_t data_words)
+{
+	struct rnpgbe_fw_request request;
+	uint16_t request_words;
+
+	if (hw == NULL || data_words > RNPGBE_FW_REQ_DATA_DWORDS ||
+		(data_words != 0 && data == NULL))
+		return -EINVAL;
+
+	memset(&request, 0, sizeof(request));
+	request.opcode = opcode;
+	/* The wire field is the payload length; the header is sent separately. */
+	request.data_len = data_words * sizeof(*data);
+	if (data_words != 0)
+		memcpy(request.data, data, data_words * sizeof(*data));
+
+	request_words = (RNPGBE_FW_REQ_HDR_LEN + request.data_len) /
+		sizeof(uint32_t);
+	return rnpgbe_mbx_write_posted_pf(hw, (const uint32_t *)&request,
+		request_words, RNPGBE_FW_CMD_TIMEOUT_US);
+}
+
+int
+rnpgbe_fw_cmd_exec(struct rnpgbe_hw *hw, uint16_t opcode,
+		const uint32_t *data, uint16_t data_words,
+		struct rnpgbe_fw_reply *reply)
+{
+	int ret;
+
+	if (hw == NULL || reply == NULL ||
+		data_words > RNPGBE_FW_REQ_DATA_DWORDS ||
+		(data_words != 0 && data == NULL))
+		return -EINVAL;
+
+	memset(reply, 0, sizeof(*reply));
+	/*
+	 * Keep the request, firmware acknowledgment, and reply read in one
+	 * mailbox transaction so an asynchronous link event cannot consume the
+	 * command response between the write and read.
+	 */
+	{
+		struct rnpgbe_fw_request request;
+		uint16_t request_words;
+
+		memset(&request, 0, sizeof(request));
+		request.opcode = opcode;
+		/* The wire field is the payload length; the header is sent separately. */
+		request.data_len = data_words * sizeof(*data);
+		if (data_words != 0)
+			memcpy(request.data, data, data_words * sizeof(*data));
+		request_words = (RNPGBE_FW_REQ_HDR_LEN + request.data_len) /
+			sizeof(uint32_t);
+		ret = rnpgbe_mbx_write_posted_read_pf(hw,
+			(const uint32_t *)&request, request_words,
+			RNPGBE_FW_CMD_TIMEOUT_US, (uint32_t *)reply,
+			RNPGBE_MBX_MSG_DWORDS);
+	}
+	if (ret != 0)
+		return ret;
+	if (reply->opcode != opcode)
+		return -EIO;
+	if (reply->error_code != 0)
+		return -(int)reply->error_code;
+
+	return 0;
+}
+
+int
+rnpgbe_fw_get_mac_addr(struct rnpgbe_hw *hw, uint16_t pfvf_num,
+		uint8_t *mac_addr)
+{
+	struct rnpgbe_fw_reply reply;
+	uint32_t request_data[2] = { 1, pfvf_num };
+	uint32_t lane_mask;
+	int ret;
+
+	if (mac_addr == NULL)
+		return -EINVAL;
+
+	ret = rnpgbe_fw_cmd_exec(hw, RNPGBE_FW_CMD_GET_MAC_ADDRESS,
+		request_data, RTE_DIM(request_data), &reply);
+	if (ret != 0)
+		return ret;
+
+	lane_mask = reply.data[0];
+	if ((lane_mask & 1) == 0)
+		return -ENODATA;
+	memcpy(mac_addr, &reply.data[1], RTE_ETHER_ADDR_LEN);
+
+	return 0;
+}
+
+int
+rnpgbe_fw_get_capability(struct rnpgbe_hw *hw,
+		struct rnpgbe_fw_capability *capability)
+{
+	struct rnpgbe_fw_reply reply;
+	const uint8_t *data;
+	unsigned int tries;
+	int ret;
+
+	if (capability == NULL)
+		return -EINVAL;
+	for (tries = 0; tries < RNPGBE_FW_CAPABILITY_RETRIES; tries++) {
+		ret = rnpgbe_fw_cmd_exec(hw, RNPGBE_FW_CMD_GET_PHY_ABILITY,
+			NULL, 0, &reply);
+		if (ret == 0)
+			break;
+	}
+	if (ret != 0) {
+		RNPGBE_LOG(ERR, "failed to query PHY capability after %u attempts: %d",
+			RNPGBE_FW_CAPABILITY_RETRIES, ret);
+		return ret;
+	}
+
+	data = (const uint8_t *)reply.data;
+	memset(capability, 0, sizeof(*capability));
+	capability->link_status = data[0];
+	capability->lane_mask = data[1];
+	memcpy(&capability->speed, data + 2, sizeof(capability->speed));
+	memcpy(&capability->phy_type, data + 6, sizeof(capability->phy_type));
+	memcpy(&capability->nic_mode, data + 8, sizeof(capability->nic_mode));
+	memcpy(&capability->pf_num, data + 10, sizeof(capability->pf_num));
+	memcpy(&capability->fw_version, data + 12,
+		sizeof(capability->fw_version));
+	memcpy(&capability->axi_mhz, data + 16,
+		sizeof(capability->axi_mhz));
+
+	return 0;
+}
+
+int
+rnpgbe_fw_set_interface_state(struct rnpgbe_hw *hw, bool up)
+{
+	uint32_t request_data[2] = { 0, up ? 1 : 0 };
+	int ret;
+
+	ret = rnpgbe_fw_cmd_post(hw, RNPGBE_FW_CMD_IFUP_DOWN,
+		request_data, RTE_DIM(request_data));
+	if (ret != 0 || !up)
+		return ret;
+
+	request_data[0] = rnpgbe_bar2_read(hw, 0x000c);
+	request_data[0] &= ~UINT32_C(0xf0ff0000);
+	request_data[0] |= UINT32_C(0xa0a40000);
+	request_data[0] &= ~UINT32_C(1);
+	rnpgbe_bar2_write(hw, 0x000c, request_data[0]);
+
+	return 0;
+}
+
+int
+rnpgbe_fw_set_driver_state(struct rnpgbe_hw *hw, bool loaded)
+{
+	uint32_t request_data[2] = { 0, loaded ? 1 : 0 };
+
+	return rnpgbe_fw_cmd_post(hw, RNPGBE_FW_CMD_DRIVER_INSMOD,
+		request_data, RTE_DIM(request_data));
+}
+
+int
+rnpgbe_fw_get_lane_status(struct rnpgbe_hw *hw,
+	struct rnpgbe_fw_lane_status *status)
+{
+	struct rnpgbe_fw_reply reply;
+	uint32_t lane = 0;
+	int ret;
+
+	if (status == NULL)
+		return -EINVAL;
+	ret = rnpgbe_fw_cmd_exec(hw, RNPGBE_FW_CMD_GET_LANE_STATUS,
+		&lane, 1, &reply);
+	if (ret != 0)
+		return ret;
+	memcpy(status, reply.data, sizeof(*status));
+	RNPGBE_LOG(DEBUG, "lane=%u flags=0x%x speed=%u supported=0x%x",
+		status->lane, status->flags, status->speed,
+		status->supported_link);
+
+	return 0;
+}
+
+int
+rnpgbe_fw_reset_hw(struct rnpgbe_hw *hw)
+{
+	unsigned int tries;
+	struct rnpgbe_fw_reply reply;
+
+	if (hw == NULL || hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
+		hw->bar2_len - sizeof(uint32_t) < RNPGBE_DMA_AXI_ENABLE)
+		return -ENODEV;
+	rnpgbe_bar2_write(hw, RNPGBE_DMA_AXI_ENABLE, 0);
+	for (tries = 0; tries < 2000; tries++) {
+		if (rnpgbe_bar2_read(hw, RNPGBE_DMA_AXI_STATUS) != 0)
+			break;
+		rte_delay_us_block(1000);
+	}
+	if (tries == 2000)
+		return -ETIMEDOUT;
+
+	return rnpgbe_fw_cmd_exec(hw, RNPGBE_FW_CMD_RESET_HW, NULL, 0,
+		&reply);
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.h b/drivers/net/rnpgbe/base/rnpgbe_fw.h
new file mode 100644
index 0000000000..2ca92769cd
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.h
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_FW_H_
+#define _RNPGBE_FW_H_
+
+#include <stdbool.h>
+#include <stdint.h>
+
+#include <rte_common.h>
+
+#include "rnpgbe_hw.h"
+
+#define RNPGBE_FW_CMD_GET_VERSION		0x0001
+#define RNPGBE_FW_CMD_IFUP_DOWN		0x0800
+#define RNPGBE_FW_CMD_DRIVER_INSMOD		0x0803
+
+#define RNPGBE_FW_CMD_TIMEOUT_US		4000000
+#define RNPGBE_FW_REQ_HDR_LEN		24
+#define RNPGBE_FW_REQ_DATA_DWORDS		8
+#define RNPGBE_FW_REPLY_DATA_DWORDS		10
+
+#define RNPGBE_FW_LANE_SGMII		(UINT16_C(1) << 7)
+#define RNPGBE_FW_LANE_FULL_DUPLEX	(UINT16_C(1) << 1)
+
+struct rnpgbe_fw_lane_status {
+	uint8_t lane;
+	uint8_t pci;
+	uint8_t pma_type;
+	uint8_t phy_type;
+	uint16_t flags;
+	uint8_t phy_addr;
+	uint8_t reserved;
+	uint32_t speed;
+	uint32_t si_main;
+	uint32_t si_pre;
+	uint32_t si_post;
+	uint32_t si_tx_boost;
+	uint32_t supported_link;
+	uint32_t phy_id;
+	uint32_t advertised_link;
+};
+
+static_assert(sizeof(struct rnpgbe_fw_lane_status) ==
+	RNPGBE_FW_REPLY_DATA_DWORDS * sizeof(uint32_t),
+	"firmware lane status must fit the mailbox reply");
+
+struct rnpgbe_fw_reply {
+	uint16_t flags;
+	uint16_t opcode;
+	uint16_t error_code;
+	uint16_t data_len;
+	uint32_t cookie_lo;
+	uint32_t cookie_hi;
+	uint32_t data[RNPGBE_FW_REPLY_DATA_DWORDS];
+};
+
+struct rnpgbe_fw_capability {
+	uint8_t link_status;
+	uint8_t lane_mask;
+	uint32_t speed;
+	uint16_t phy_type;
+	uint16_t nic_mode;
+	uint16_t pf_num;
+	uint32_t fw_version;
+	uint32_t axi_mhz;
+};
+
+int rnpgbe_fw_cmd_exec(struct rnpgbe_hw *hw, uint16_t opcode,
+		const uint32_t *data, uint16_t data_words,
+		struct rnpgbe_fw_reply *reply);
+int rnpgbe_fw_get_mac_addr(struct rnpgbe_hw *hw, uint16_t pfvf_num,
+		uint8_t *mac_addr);
+int rnpgbe_fw_get_capability(struct rnpgbe_hw *hw,
+		struct rnpgbe_fw_capability *capability);
+int rnpgbe_fw_set_interface_state(struct rnpgbe_hw *hw, bool up);
+int rnpgbe_fw_set_driver_state(struct rnpgbe_hw *hw, bool loaded);
+int rnpgbe_fw_get_lane_status(struct rnpgbe_hw *hw,
+		struct rnpgbe_fw_lane_status *status);
+int rnpgbe_fw_reset_hw(struct rnpgbe_hw *hw);
+
+#endif /* _RNPGBE_FW_H_ */
-- 
2.43.0


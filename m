Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E608606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:34 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F254240DD9;
	Sat, 19 Dec 2026 11:22:27 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id 72F5F4069F
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:24 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675724t167a9905
X-QQ-Originating-IP: WNYgJHx0+pK8ISk1kT/0cGS+H1PWV1DG/InxbJ1K8Vw=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:03 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4130502335827312749
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 13/26] net/rnpgbe: add firmware link event operations
Date: Sat, 19 Dec 2026 18:21:16 +0800
Message-ID: <338F217FEA64A8F3+20261219102129.927297-14-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Mq4JDf7uqLpkWKMV6OSREamdOYdMo7eBx0aqFYsN21a8yyW2S7wDUGon
 dLStYGwBsbYlFo5ZvFuCf6dtyoHfi3Lr7gwqTUuKK5sd70z726OJnU4jcRpBMvwebQ+UpnG
 5SFxuFxKvuzgP+EsZ3TOdP/4qTUTVMKRoBDuET+DlclxetN7VhcfQu6HQ9/PiMxuiHo7eJY
 OydI3VL7S3STH1NcZeJ2fFeFXLAb/h95/RD+evZeJaSfvK5QTSIzNOC7u4uQhqihaPjDVhe
 SUQFoZCslz2iGDOjlkbYypKoFGN//VOrsoVbUIrOQyL2L0gZlsg7oWEftWD30x4WMhHVNjg
 AAJtDffjdUoIbvklxu2CxHNmvBoDByR7Qgp6mkUuAC/eDd2EqpOhTEPCwItyIDOQ3MgYtAP
 3IxMTqcDoZ7gdZTKHnmSQzNkeMM00NdDWI/AhVtuaZ5QNVTJd0qujZb8ld9CnQKMr9T6wHC
 d5voPiNs/a+XwjWmd75RAFW5+N8QMoO1ytGRpJpNEWKLEyAcZ2DW7BXm9DIBXsHpv5/tw5s
 znNzBhx+vtlXmI4jVC4O8tmZDg6wn3y1smvQjTVlqqcVCcpTgD0NWEcYS3ZZQRdX5aTCeC2
 bKSTA++2rVIpUaPqNC3/bFTzqc1GC2QvXeSwnNkBMYzH1mISp5bCuDnCULc4nCkY2pvXuff
 ceY7l+38XbiSPQKyzliT3acBlCwn9RMmsT4e2ftuo3in8F7tNB83nPMl6bPdZKoV2faaMoE
 vmv3PV3Kaj81gyYBuboaD9zFMbreODcq34twk3M2b1AaAAGVX3LxB+rI5am2JBqflOxm/53
 rJSEKobf8eL1KUlz9XnCfccROACHZEkmUmjEwKd/LgTB2nKNdFANSAlKkZf/Tj4lweZIIju
 7n1obz7SsJb7TaXeZml56ocHcmvT3zrJC5DA/jRBqTKletval3m5dIqw5p0URr7sapZtVQ0
 OnYslLKMvxin4Dh7/3lIkTentVKSTFgtVUdaeE8AEBsBv9ipgel1U8EIovTevxVgvdRV8zv
 msIs/2qGfK6Xj63PArIcesyDQN/BDFH7D8eqbu/LNVhOwy8GOW/gHYra8bltQzC4AXKQfjz
 048u4JRWP2ngpMklq/T4JE=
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

Provide firmware commands for link configuration and event masks.
Read link notifications and update the firmware link status for
recognized speeds.

Add helpers to control Tx packet dropping and restore receive
filters during link transitions.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/rnpgbe_fw.c  | 86 ++++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_fw.h  | 51 +++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.c  | 21 +++++++
 drivers/net/rnpgbe/base/rnpgbe_hw.h  |  2 +
 drivers/net/rnpgbe/base/rnpgbe_mac.c |  6 ++
 drivers/net/rnpgbe/base/rnpgbe_mac.h |  1 +
 6 files changed, 167 insertions(+)

diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.c b/drivers/net/rnpgbe/base/rnpgbe_fw.c
index 37dd51d6c8..e6eca5ca7e 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_fw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.c
@@ -219,6 +219,92 @@ rnpgbe_fw_get_lane_status(struct rnpgbe_hw *hw,
 	return 0;
 }
 
+int
+rnpgbe_fw_set_link_posted(struct rnpgbe_hw *hw, uint32_t advertised,
+	bool autoneg, uint32_t speed, bool full_duplex)
+{
+	uint32_t request_data[6] = { advertised, autoneg ? 1 : 0, speed,
+		full_duplex ? 1 : 0, 0, 0 };
+
+	RNPGBE_LOG(DEBUG, "PHY_LINK_SET advertised=0x%x autoneg=%u speed=%u duplex=%u",
+		advertised, autoneg, speed, full_duplex);
+
+	return rnpgbe_fw_cmd_post(hw, RNPGBE_FW_CMD_PHY_LINK_SET,
+		request_data, RTE_DIM(request_data));
+}
+
+int
+rnpgbe_fw_set_link_events(struct rnpgbe_hw *hw, bool enable)
+{
+	uint32_t request_data;
+
+	if (enable) {
+		request_data = rnpgbe_bar2_read(hw, 0x000c);
+		request_data &= ~UINT32_C(0xffff0000);
+		request_data |= UINT32_C(0xa5a40000);
+		rnpgbe_bar2_write(hw, 0x000c, request_data);
+		request_data = UINT32_C(0x00020002);
+	} else {
+		rnpgbe_bar2_write(hw, 0x000c, 0);
+		request_data = UINT32_C(0x00020000);
+	}
+
+	return rnpgbe_fw_cmd_post(hw, RNPGBE_FW_CMD_SET_EVENT_MASK,
+		&request_data, 1);
+}
+
+int
+rnpgbe_fw_read_message(struct rnpgbe_hw *hw,
+	struct rnpgbe_fw_message *message)
+{
+	return rnpgbe_mbx_read_available_pf(hw, (uint32_t *)message,
+		RNPGBE_MBX_MSG_DWORDS);
+}
+
+void
+rnpgbe_fw_mark_link_status(struct rnpgbe_hw *hw, bool up,
+	uint32_t speed, bool full_duplex)
+{
+	uint32_t value;
+	uint32_t speed_code;
+
+	value = rnpgbe_bar2_read(hw, 0x000c);
+	value &= ~UINT32_C(0x0f000f11);
+	value |= UINT32_C(0xa0000000);
+	if (!up) {
+		rnpgbe_bar2_write(hw, 0x000c, value);
+		return;
+	}
+
+	switch (speed) {
+	case 10:
+		speed_code = 0;
+		break;
+	case 100:
+		speed_code = 1;
+		break;
+	case 1000:
+		speed_code = 2;
+		break;
+	case 10000:
+		speed_code = 3;
+		break;
+	case 25000:
+		speed_code = 4;
+		break;
+	case 40000:
+		speed_code = 5;
+		break;
+	default:
+		/* Zero encodes 10 Mbps. Wait for a valid speed report. */
+		return;
+	}
+	value |= UINT32_C(1) | (speed_code << 8);
+	if (full_duplex)
+		value |= UINT32_C(1) << 4;
+	rnpgbe_bar2_write(hw, 0x000c, value);
+}
+
 int
 rnpgbe_fw_reset_hw(struct rnpgbe_hw *hw)
 {
diff --git a/drivers/net/rnpgbe/base/rnpgbe_fw.h b/drivers/net/rnpgbe/base/rnpgbe_fw.h
index 4622d2792b..ace04a165d 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_fw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_fw.h
@@ -11,20 +11,64 @@
 #include <rte_common.h>
 
 #include "rnpgbe_hw.h"
+#include "rnpgbe_mbx.h"
 
 #define RNPGBE_FW_CMD_GET_VERSION		0x0001
 #define RNPGBE_FW_CMD_IFUP_DOWN		0x0800
 #define RNPGBE_FW_CMD_DRIVER_INSMOD		0x0803
+#define RNPGBE_FW_CMD_SET_EVENT_MASK		0x0613
+#define RNPGBE_FW_CMD_PHY_LINK_SET		0x0630
 
 #define RNPGBE_FW_CMD_TIMEOUT_US		4000000
 #define RNPGBE_FW_REQ_HDR_LEN		24
 #define RNPGBE_FW_REQ_DATA_DWORDS		8
 #define RNPGBE_FW_REPLY_DATA_DWORDS		10
 
+#define RNPGBE_FW_LINK_10M_FULL		(UINT32_C(1) << 2)
+#define RNPGBE_FW_LINK_100M_FULL		(UINT32_C(1) << 3)
+#define RNPGBE_FW_LINK_1G_FULL		(UINT32_C(1) << 4)
+#define RNPGBE_FW_LINK_10M_HALF		(UINT32_C(1) << 10)
+#define RNPGBE_FW_LINK_100M_HALF		(UINT32_C(1) << 11)
+
 #define RNPGBE_FW_LANE_LINK_UP		(UINT16_C(1) << 0)
 #define RNPGBE_FW_LANE_SGMII		(UINT16_C(1) << 7)
 #define RNPGBE_FW_LANE_FULL_DUPLEX	(UINT16_C(1) << 1)
 
+#define RNPGBE_FW_LINK_EVENT_SPEED_VALID	UINT32_C(0xa4a6a8a9)
+
+struct __rte_packed_begin rnpgbe_fw_port_status {
+	uint8_t phy_id;
+	uint8_t flags;
+	uint16_t speed;
+	uint16_t pause;
+} __rte_packed_end;
+
+struct __rte_packed_begin rnpgbe_fw_link_event {
+	uint16_t changed_lanes;
+	uint16_t lane_status;
+	uint32_t status_magic;
+	struct rnpgbe_fw_port_status port[4];
+} __rte_packed_end;
+
+static_assert(sizeof(struct rnpgbe_fw_link_event) == 8 * sizeof(uint32_t),
+	"firmware link event must fit the mailbox request");
+
+struct rnpgbe_fw_message {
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
+static_assert(sizeof(struct rnpgbe_fw_message) ==
+	sizeof(uint32_t) * RNPGBE_MBX_MSG_DWORDS,
+	"firmware message must fit the mailbox");
+
 struct rnpgbe_fw_lane_status {
 	uint8_t lane;
 	uint8_t pci;
@@ -79,6 +123,13 @@ int rnpgbe_fw_set_interface_state(struct rnpgbe_hw *hw, bool up);
 int rnpgbe_fw_set_driver_state(struct rnpgbe_hw *hw, bool loaded);
 int rnpgbe_fw_get_lane_status(struct rnpgbe_hw *hw,
 		struct rnpgbe_fw_lane_status *status);
+int rnpgbe_fw_set_link_posted(struct rnpgbe_hw *hw, uint32_t advertised,
+		bool autoneg, uint32_t speed, bool full_duplex);
+int rnpgbe_fw_set_link_events(struct rnpgbe_hw *hw, bool enable);
+int rnpgbe_fw_read_message(struct rnpgbe_hw *hw,
+		struct rnpgbe_fw_message *message);
+void rnpgbe_fw_mark_link_status(struct rnpgbe_hw *hw, bool up,
+		uint32_t speed, bool full_duplex);
 int rnpgbe_fw_reset_hw(struct rnpgbe_hw *hw);
 
 #endif /* _RNPGBE_FW_H_ */
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.c b/drivers/net/rnpgbe/base/rnpgbe_hw.c
index 23e4865777..7fab2b1812 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.c
@@ -16,6 +16,7 @@
 #define RNPGBE_EXCEPTION_DROP_REG		0x10470
 #define RNPGBE_ETH_BASE				0x10000
 #define RNPGBE_ETH_BYPASS			0x8000
+#define RNPGBE_TX_MUX_DROP			0x0098
 #define RNPGBE_HOST_FILTER			0x800c
 #define RNPGBE_REDIRECT_ENABLE			0x8030
 #define RNPGBE_PKT_LEN_ERR_DROP			0x807c
@@ -86,6 +87,8 @@ rnpgbe_hw_start(struct rnpgbe_hw *hw)
 	static const uint32_t offsets[] = {
 		RNPGBE_DMA_AXI_ENABLE,
 		RNPGBE_ETH_BASE + RNPGBE_ETH_BYPASS,
+		RNPGBE_EXCEPTION_DROP_REG,
+		RNPGBE_ETH_BASE + RNPGBE_TX_MUX_DROP,
 		RNPGBE_ETH_BASE + RNPGBE_HOST_FILTER,
 		RNPGBE_ETH_BASE + RNPGBE_REDIRECT_ENABLE,
 		RNPGBE_ETH_BASE + RNPGBE_PKT_LEN_ERR_DROP,
@@ -107,3 +110,21 @@ rnpgbe_hw_start(struct rnpgbe_hw *hw)
 
 	return 0;
 }
+
+int
+rnpgbe_hw_tx_drop_set(struct rnpgbe_hw *hw, bool drop)
+{
+	uint64_t except_drop = RNPGBE_EXCEPTION_DROP_REG;
+	uint64_t tx_mux_drop = RNPGBE_ETH_BASE + RNPGBE_TX_MUX_DROP;
+
+	if (hw == NULL || hw->bar2 == NULL ||
+		hw->bar2_len < sizeof(uint32_t) ||
+		except_drop > hw->bar2_len - sizeof(uint32_t) ||
+		tx_mux_drop > hw->bar2_len - sizeof(uint32_t))
+		return -ENODEV;
+
+	rnpgbe_bar2_write(hw, except_drop, drop ? 1 : 0);
+	rnpgbe_bar2_write(hw, tx_mux_drop, drop ? 1 : 0);
+
+	return 0;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index 5a43b5afcb..cf5ac61dcd 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -43,6 +43,7 @@ struct rnpgbe_hw {
 	uint32_t link_speed;
 	bool is_sgmii;
 	bool link_full_duplex;
+	bool intr_registered;
 	struct rnpgbe_mbx_info mbx;
 };
 
@@ -54,5 +55,6 @@ void rnpgbe_bar2_write(const struct rnpgbe_hw *hw, uint32_t offset,
 
 int rnpgbe_hw_exception_drop_set(struct rnpgbe_hw *hw, bool drop);
 int rnpgbe_hw_start(struct rnpgbe_hw *hw);
+int rnpgbe_hw_tx_drop_set(struct rnpgbe_hw *hw, bool drop);
 
 #endif /* _RNPGBE_HW_H_ */
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.c b/drivers/net/rnpgbe/base/rnpgbe_mac.c
index 8c5a71aa74..271e9eb050 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.c
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.c
@@ -112,6 +112,12 @@ rnpgbe_mac_filter_set(struct rnpgbe_hw *hw, uint32_t set, uint32_t clear)
 	return 0;
 }
 
+int
+rnpgbe_mac_filter_replay(struct rnpgbe_hw *hw)
+{
+	return rnpgbe_mac_filter_set(hw, 0, 0);
+}
+
 int
 rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
 		bool allmulticast)
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mac.h b/drivers/net/rnpgbe/base/rnpgbe_mac.h
index b0c3fa8f71..9c0a495196 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_mac.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_mac.h
@@ -15,6 +15,7 @@
 int rnpgbe_mac_addr_set(struct rnpgbe_hw *hw, uint32_t index,
 		const uint8_t *addr);
 void rnpgbe_mac_addr_clear(struct rnpgbe_hw *hw, uint32_t index);
+int rnpgbe_mac_filter_replay(struct rnpgbe_hw *hw);
 int rnpgbe_mac_filter_mode_set(struct rnpgbe_hw *hw, bool promiscuous,
 		bool allmulticast);
 
-- 
2.43.0


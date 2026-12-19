Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC14606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:23 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A609940A67;
	Sat, 19 Dec 2026 11:21:56 +0100 (CET)
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
 by mails.dpdk.org (Postfix) with ESMTPS id 4F80F40663
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:52 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675704tb070e543
X-QQ-Originating-IP: hOfhV7XLR9Rq0rX1GnbBfqgSnwrCdUfjB7b7viJ3uYE=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7390853608589899475
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 04/26] net/rnpgbe: add PF mailbox transport
Date: Sat, 19 Dec 2026 18:21:07 +0800
Message-ID: <C4F0225B4E988CC2+20261219102129.927297-5-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M6x2tnEVru4egy7yb30MKQah1Cd4qd30dXkQW9/SRLc2p35xP/TW/K/T
 qvFF3cWc6fC5YgUaEuCFynlPMrMAHkaaQihBSgPBVgifqrxxxkLHcab7sDymiur6MWYz5sH
 Nv5FEr0IapjYpGLHWyNvXIQ64L4xT/0jXd26ot535+gpvRa9J4+4ixDJ+sU5fc3RRDYB5f+
 QptsFm1ufg3Cm/eeSFWcunO5pMV1+tBs3bHY7Dv2RHeLjvnHStmfBQSJn1IrchCCdg9o9wk
 dizHn/bUIjXyQjy9OlcHFFKzlBc4SyzYpePP9Zf50Qr3QEflT1TwhlrIGTEdNK6v7U1Um4/
 adaV8Z4s+yP40AlBv25FDLFwXyelXhIvaLevEMTqCXTD8dGo7V0NaG9ZoGyOqEIQGojBbA6
 BcrcESreSGdkcjTadzvV4xGt2eT8WKMEvNkaJo9cJfNIkQY8EYoisdszZpC27OOsyul7Oje
 0kGfkc2/52GY6tCtWpFLZ6Dw/uQ3UwYHWfnIf9i1sDE/v38wTO8Zpoa1K2SK/hbAEbMvIVn
 Tna8aZ8M61qxjHIjT8545uW3/gIe+QWLWGAWmrS4uXBGFR3j/KYNOG3tziTtUlb/xgr5vO9
 gPkeDgjR0LU2z/ibdsN68MicrmMjl8gMQhzfBh7nYcUk/dHmSngVAO5yFW0cUo8R+Onhg6H
 vLRv6JLlhkGWB3QKAz/MIEAqX3Yz/uQ9eYvNghBwO3o5cp14a+ZqrEyE0gK0uAEjfUQ2V3y
 azBtYhy1X5vx4J/M+ir0kh4dEeexHkJXUfTSep2X6qN0JqFQr+HXl0xuVFHOTlulJduIRo1
 sH+06KujnU+JLh35/Q+AjHtcdty2qlvVvVbJq1k39NOorrqOzG7Eft6A3l1yecIoP2+on9j
 Y9sO1ezWt7UqsD3r3tnE6iNUAfgiXSshFFSRyzzIw4cIULiQugP/zIzn0CguiZcO6Rsqkqt
 y0Jo3qS4bsh8Ya+KwR8Ywmd3/bt+f9gUqfE+EtSNqFLnFGkIetJyVMmynly3ay820lSwfef
 +W8jqMrJKGJRda6r+Ax/UFcYCpvj5YqrSZT0Tm9kf/vzX4pU+SgdcWCqm7oU8ViGr9gUuKN
 g==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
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

Serialize commands over the shared BAR2 mailbox and provide
non-blocking reads for asynchronous notifications.

Acknowledge link events received while waiting for a command
reply without updating the link snapshot.

Validate the completion bit, opcode and request cookie.
Discard recognized late replies without extending the timeout.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 drivers/net/rnpgbe/base/meson.build  |   5 +-
 drivers/net/rnpgbe/base/rnpgbe_hw.h  |  16 ++
 drivers/net/rnpgbe/base/rnpgbe_mbx.c | 396 +++++++++++++++++++++++++++
 drivers/net/rnpgbe/base/rnpgbe_mbx.h |  34 +++
 4 files changed, 450 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mbx.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mbx.h

diff --git a/drivers/net/rnpgbe/base/meson.build b/drivers/net/rnpgbe/base/meson.build
index 56200a4484..8f135ac2ca 100644
--- a/drivers/net/rnpgbe/base/meson.build
+++ b/drivers/net/rnpgbe/base/meson.build
@@ -1,7 +1,10 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(c) 2026 Mucse IC Design Ltd.
 
-sources = files('rnpgbe_hw.c')
+sources = files(
+        'rnpgbe_mbx.c',
+        'rnpgbe_hw.c',
+)
 
 base_lib = static_library('rnpgbe_base', sources,
     dependencies: [static_rte_eal, static_rte_net, static_rte_ethdev],
diff --git a/drivers/net/rnpgbe/base/rnpgbe_hw.h b/drivers/net/rnpgbe/base/rnpgbe_hw.h
index 28cfb3bcda..af2d6bb9a6 100644
--- a/drivers/net/rnpgbe/base/rnpgbe_hw.h
+++ b/drivers/net/rnpgbe/base/rnpgbe_hw.h
@@ -8,12 +8,27 @@
 #include <stdbool.h>
 #include <stdint.h>
 
+#include <rte_spinlock.h>
+
 #define PCI_VENDOR_ID_MUCSE                    0x8848
 #define RNPGBE_DEV_ID_N210                     0x8208
 #define RNPGBE_DEV_ID_N500                     0x8308
 #define RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD   0x8318
 
 #define RNPGBE_CFG_BAR                         2
+#define RNPGBE_MBX_MSG_DWORDS                  14
+
+struct rnpgbe_mbx_info {
+	uint32_t cpu_pf_shm_base;
+	uint32_t pf2cpu_mbox_ctrl;
+	uint32_t cpu_pf_mbox_mask;
+	uint16_t cpu_req;
+	uint16_t cpu_ack;
+	uint64_t cookie_base;
+	uint64_t cookie;
+	rte_spinlock_t lock;
+	bool initialized;
+};
 
 struct rnpgbe_hw {
 	volatile uint8_t *bar2;
@@ -22,6 +37,7 @@ struct rnpgbe_hw {
 	uint16_t vendor_id;
 	uint8_t function;
 	uint8_t pfvfnum;
+	struct rnpgbe_mbx_info mbx;
 };
 
 uint32_t rnpgbe_bar2_read(const struct rnpgbe_hw *hw, uint32_t offset);
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mbx.c b/drivers/net/rnpgbe/base/rnpgbe_mbx.c
new file mode 100644
index 0000000000..26eb0c11cc
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_mbx.c
@@ -0,0 +1,396 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#include <errno.h>
+#include <string.h>
+
+#include <rte_bitops.h>
+#include <rte_cycles.h>
+
+#include "rnpgbe_hw.h"
+#include "rnpgbe_mbx.h"
+
+#define RNPGBE_MBX_COUNTER_CPU_TO_PF 0
+#define RNPGBE_MBX_COUNTER_PF_TO_CPU 4
+#define RNPGBE_MBX_DATA_OFFSET       8
+#define RNPGBE_MBX_CTRL_REQUEST      RTE_BIT32(0)
+#define RNPGBE_MBX_CTRL_PF_HOLD      RTE_BIT32(3)
+#define RNPGBE_MBX_RETRY_DELAY_US    100
+#define RNPGBE_MBX_LOCK_RETRIES      5000
+
+static int
+rnpgbe_mbx_offsets_init(struct rnpgbe_hw *hw)
+{
+	switch (hw->device_id) {
+	case RNPGBE_DEV_ID_N500:
+	case RNPGBE_DEV_ID_N500_YELLOW_RIVER_CARD:
+		hw->mbx.cpu_pf_shm_base = 0x2d000;
+		hw->mbx.pf2cpu_mbox_ctrl = 0x2e000;
+		hw->mbx.cpu_pf_mbox_mask = 0x2e200;
+		break;
+	case RNPGBE_DEV_ID_N210:
+		hw->mbx.cpu_pf_shm_base = 0x2d900;
+		hw->mbx.pf2cpu_mbox_ctrl = 0x2e900;
+		hw->mbx.cpu_pf_mbox_mask = 0x2eb00;
+		break;
+	default:
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
+static bool
+rnpgbe_mbx_is_ready(const struct rnpgbe_hw *hw)
+{
+	return hw != NULL && hw->bar2 != NULL && hw->mbx.initialized;
+}
+
+static uint16_t
+rnpgbe_mbx_get_req(const struct rnpgbe_hw *hw)
+{
+	uint32_t value;
+
+	value = rnpgbe_bar2_read(hw, hw->mbx.cpu_pf_shm_base +
+			RNPGBE_MBX_COUNTER_CPU_TO_PF);
+	return value & UINT16_MAX;
+}
+
+static uint16_t
+rnpgbe_mbx_get_ack(const struct rnpgbe_hw *hw)
+{
+	uint32_t value;
+
+	value = rnpgbe_bar2_read(hw, hw->mbx.cpu_pf_shm_base +
+			RNPGBE_MBX_COUNTER_CPU_TO_PF);
+	return value >> 16;
+}
+
+bool
+rnpgbe_mbx_msg_available_pf(const struct rnpgbe_hw *hw)
+{
+	uint16_t req;
+
+	if (!rnpgbe_mbx_is_ready(hw))
+		return false;
+
+	req = rnpgbe_mbx_get_req(hw);
+	/* Firmware reset clears the counter before the reset reply is ready. */
+	return req != 0 && req != hw->mbx.cpu_req;
+}
+
+static int
+rnpgbe_mbx_hw_lock_pf(const struct rnpgbe_hw *hw, bool wait)
+{
+	uint32_t tries;
+
+	for (tries = 0; tries < RNPGBE_MBX_LOCK_RETRIES; tries++) {
+		rnpgbe_bar2_write(hw, hw->mbx.pf2cpu_mbox_ctrl,
+			RNPGBE_MBX_CTRL_PF_HOLD);
+		if ((rnpgbe_bar2_read(hw, hw->mbx.pf2cpu_mbox_ctrl) &
+			RNPGBE_MBX_CTRL_PF_HOLD) != 0)
+			return 0;
+		if (!wait)
+			return -EBUSY;
+		rte_delay_us_block(RNPGBE_MBX_RETRY_DELAY_US);
+	}
+
+	return -ETIMEDOUT;
+}
+static void
+rnpgbe_mbx_inc_req(const struct rnpgbe_hw *hw)
+{
+	uint32_t offset = hw->mbx.cpu_pf_shm_base + RNPGBE_MBX_COUNTER_PF_TO_CPU;
+	uint32_t value;
+
+	value = rnpgbe_bar2_read(hw, offset);
+	value = (value & UINT32_C(0xffff0000)) | ((value + 1) & UINT16_MAX);
+	rnpgbe_bar2_write(hw, offset, value);
+}
+
+static void
+rnpgbe_mbx_inc_ack(const struct rnpgbe_hw *hw)
+{
+	uint32_t offset = hw->mbx.cpu_pf_shm_base + RNPGBE_MBX_COUNTER_PF_TO_CPU;
+	uint32_t value;
+	uint16_t ack;
+
+	value = rnpgbe_bar2_read(hw, offset);
+	ack = (value >> 16) + 1;
+	value = (value & UINT16_MAX) | ((uint32_t)ack << 16);
+	rnpgbe_bar2_write(hw, offset, value);
+}
+
+int
+rnpgbe_mbx_init_pf(struct rnpgbe_hw *hw)
+{
+	uint32_t value;
+	int ret;
+
+	if (hw == NULL || hw->bar2 == NULL)
+		return -ENODEV;
+
+	ret = rnpgbe_mbx_offsets_init(hw);
+	if (ret != 0)
+		return ret;
+
+	if (hw->bar2_len < (uint64_t)hw->mbx.cpu_pf_mbox_mask +
+			sizeof(uint32_t))
+		return -ENODEV;
+
+	rte_spinlock_init(&hw->mbx.lock);
+	hw->mbx.cookie_base = rte_get_timer_cycles();
+	hw->mbx.cookie = hw->mbx.cookie_base;
+	value = rnpgbe_bar2_read(hw, hw->mbx.cpu_pf_shm_base);
+	hw->mbx.cpu_req = value & UINT16_MAX;
+	hw->mbx.cpu_ack = value >> 16;
+	rnpgbe_bar2_write(hw, hw->mbx.pf2cpu_mbox_ctrl, 0);
+	rnpgbe_bar2_write(hw, hw->mbx.cpu_pf_mbox_mask, 0);
+	hw->mbx.initialized = true;
+
+	return 0;
+}
+
+static int
+rnpgbe_mbx_read_pf_locked(struct rnpgbe_hw *hw, uint32_t *msg, uint16_t words,
+		bool wait)
+{
+	uint32_t offset;
+	uint16_t i;
+	int ret;
+
+	ret = rnpgbe_mbx_hw_lock_pf(hw, wait);
+	if (ret != 0)
+		return ret;
+
+	offset = hw->mbx.cpu_pf_shm_base + RNPGBE_MBX_DATA_OFFSET;
+	for (i = 0; i < words; i++)
+		msg[i] = rnpgbe_bar2_read(hw, offset + (uint32_t)i * sizeof(*msg));
+
+	/* The hardware consumes the response after the mailbox data is cleared. */
+	rnpgbe_bar2_write(hw, offset, 0);
+	hw->mbx.cpu_req = rnpgbe_mbx_get_req(hw);
+	rnpgbe_mbx_inc_ack(hw);
+	rnpgbe_bar2_write(hw, hw->mbx.pf2cpu_mbox_ctrl, 0);
+
+	return 0;
+}
+
+int
+rnpgbe_mbx_read_pf(struct rnpgbe_hw *hw, uint32_t *msg, uint16_t words)
+{
+	int ret;
+
+	if (!rnpgbe_mbx_is_ready(hw) || msg == NULL ||
+		words > RNPGBE_MBX_MSG_DWORDS)
+		return -EINVAL;
+	rte_spinlock_lock(&hw->mbx.lock);
+	ret = rnpgbe_mbx_read_pf_locked(hw, msg, words, true);
+	rte_spinlock_unlock(&hw->mbx.lock);
+
+	return ret;
+}
+
+/* Request and reply headers carry the cookie in words 2 and 3. */
+static bool
+rnpgbe_mbx_completion(const struct rnpgbe_hw *hw, uint32_t header, uint64_t cookie)
+{
+	/* The PF owns this mailbox. A completion from before reinitialization
+	 * has a tag below the new base. The base itself is never issued.
+	 */
+	if (!(header & RNPGBE_MBX_DONE) || cookie == 0 ||
+			cookie == hw->mbx.cookie_base || cookie > hw->mbx.cookie)
+		return false;
+
+	switch (header >> 16) {
+	case RNPGBE_FW_CMD_GET_PHY_ABILITY:
+	case RNPGBE_FW_CMD_GET_MAC_ADDRESS:
+	case RNPGBE_FW_CMD_RESET_HW:
+	case RNPGBE_FW_CMD_GET_LANE_STATUS:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static int
+rnpgbe_mbx_write_pf_locked(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words)
+{
+	uint32_t offset;
+	uint16_t i;
+	int ret;
+
+	ret = rnpgbe_mbx_hw_lock_pf(hw, true);
+	if (ret != 0)
+		return ret;
+
+	offset = hw->mbx.cpu_pf_shm_base + RNPGBE_MBX_DATA_OFFSET;
+	/* Leave the link snapshot unchanged so firmware can notify again.
+	 * Preserve unrecognized messages for the event reader.
+	 */
+	if (rnpgbe_mbx_msg_available_pf(hw)) {
+		uint32_t header = rnpgbe_bar2_read(hw, offset);
+		uint64_t cookie = rnpgbe_bar2_read(hw, offset + 8) |
+			((uint64_t)rnpgbe_bar2_read(hw, offset + 12) << 32);
+
+		if ((header >> 16) != RNPGBE_FW_CMD_LINK_STATUS_EVENT &&
+				!rnpgbe_mbx_completion(hw, header, cookie)) {
+			rnpgbe_bar2_write(hw, hw->mbx.pf2cpu_mbox_ctrl, 0);
+			return -EBUSY;
+		}
+		rnpgbe_bar2_write(hw, offset, 0);
+		hw->mbx.cpu_req = rnpgbe_mbx_get_req(hw);
+		rnpgbe_mbx_inc_ack(hw);
+	}
+	for (i = 0; i < words; i++)
+		rnpgbe_bar2_write(hw, offset + (uint32_t)i * sizeof(*msg), msg[i]);
+
+	hw->mbx.cpu_ack = rnpgbe_mbx_get_ack(hw);
+	rnpgbe_mbx_inc_req(hw);
+	rte_io_wmb();
+	rnpgbe_bar2_write(hw, hw->mbx.pf2cpu_mbox_ctrl, RNPGBE_MBX_CTRL_REQUEST);
+
+	return 0;
+}
+
+int
+rnpgbe_mbx_write_pf(struct rnpgbe_hw *hw, const uint32_t *msg, uint16_t words)
+{
+	int ret;
+
+	if (!rnpgbe_mbx_is_ready(hw) || msg == NULL ||
+		words > RNPGBE_MBX_MSG_DWORDS)
+		return -EINVAL;
+	rte_spinlock_lock(&hw->mbx.lock);
+	ret = rnpgbe_mbx_write_pf_locked(hw, msg, words);
+	rte_spinlock_unlock(&hw->mbx.lock);
+
+	return ret;
+}
+
+static int
+rnpgbe_mbx_write_posted_pf_locked(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words, uint32_t timeout_us, uint64_t start, uint64_t cookie)
+{
+	uint64_t budget;
+	uint16_t ack;
+	int ret;
+
+	if (timeout_us < RNPGBE_MBX_RETRY_DELAY_US)
+		return -EINVAL;
+
+	ret = rnpgbe_mbx_write_pf_locked(hw, msg, words);
+	if (ret != 0)
+		return ret;
+
+	/* Once posted, the request may complete even after an ACK timeout. */
+	if (cookie != 0)
+		hw->mbx.cookie = cookie;
+
+	budget = rte_get_timer_hz() * timeout_us / US_PER_S;
+	while (rte_get_timer_cycles() - start < budget) {
+		ack = rnpgbe_mbx_get_ack(hw);
+		/* Firmware reset may transiently clear the ACK counter. */
+		if (ack != 0 && ack != hw->mbx.cpu_ack)
+			return 0;
+		rte_delay_us_block(RNPGBE_MBX_RETRY_DELAY_US);
+	}
+
+	return -ETIMEDOUT;
+}
+
+int
+rnpgbe_mbx_write_posted_pf(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words, uint32_t timeout_us)
+{
+	int ret;
+
+	if (!rnpgbe_mbx_is_ready(hw) || msg == NULL ||
+		words > RNPGBE_MBX_MSG_DWORDS)
+		return -EINVAL;
+	rte_spinlock_lock(&hw->mbx.lock);
+	ret = rnpgbe_mbx_write_posted_pf_locked(hw, msg, words, timeout_us,
+			rte_get_timer_cycles(), 0);
+	rte_spinlock_unlock(&hw->mbx.lock);
+
+	return ret;
+}
+
+static int
+rnpgbe_mbx_read_reply(struct rnpgbe_hw *hw, uint64_t start, uint32_t timeout_us,
+		uint32_t *reply, uint16_t words, uint32_t opcode)
+{
+	uint64_t budget = rte_get_timer_hz() * timeout_us / US_PER_S;
+	uint64_t cookie;
+	int ret;
+
+	/* Account for the request, ACK and intervening events in the same budget. */
+	while (rte_get_timer_cycles() - start < budget) {
+		if (rnpgbe_mbx_msg_available_pf(hw)) {
+			ret = rnpgbe_mbx_read_pf_locked(hw, reply, words, false);
+			if (ret == 0 && (reply[0] >> 16) != RNPGBE_FW_CMD_LINK_STATUS_EVENT) {
+				cookie = reply[2] | ((uint64_t)reply[3] << 32);
+				if (!rnpgbe_mbx_completion(hw, reply[0], cookie))
+					return -EIO;
+				if (cookie == hw->mbx.cookie)
+					return (reply[0] >> 16) == opcode ? 0 : -EIO;
+			}
+		}
+		rte_delay_us_block(RNPGBE_MBX_RETRY_DELAY_US);
+	}
+
+	return -ETIMEDOUT;
+}
+
+int
+rnpgbe_mbx_write_posted_read_pf(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words, uint32_t timeout_us, uint32_t *reply,
+		uint16_t reply_words)
+{
+	uint32_t request[RNPGBE_MBX_MSG_DWORDS];
+	uint64_t start;
+	uint64_t cookie;
+	int ret;
+
+	if (!rnpgbe_mbx_is_ready(hw) || msg == NULL || reply == NULL ||
+		words < 4 || words > RNPGBE_MBX_MSG_DWORDS ||
+		reply_words < 4 || reply_words > RNPGBE_MBX_MSG_DWORDS)
+		return -EINVAL;
+	rte_spinlock_lock(&hw->mbx.lock);
+	start = rte_get_timer_cycles();
+	cookie = hw->mbx.cookie + 1;
+	memcpy(request, msg, words * sizeof(*msg));
+	request[2] = (uint32_t)cookie;
+	request[3] = cookie >> 32;
+	ret = rnpgbe_mbx_write_posted_pf_locked(hw, request, words, timeout_us, start,
+			cookie);
+	/* The firmware ACK and reply message use independent counters. */
+	if (ret == 0)
+		ret = rnpgbe_mbx_read_reply(hw, start, timeout_us, reply, reply_words,
+			msg[0] >> 16);
+	rte_spinlock_unlock(&hw->mbx.lock);
+
+	return ret;
+}
+
+int
+rnpgbe_mbx_read_available_pf(struct rnpgbe_hw *hw, uint32_t *msg,
+		uint16_t words)
+{
+	int ret = 0;
+
+	if (!rnpgbe_mbx_is_ready(hw) || msg == NULL ||
+		words > RNPGBE_MBX_MSG_DWORDS)
+		return -EINVAL;
+	if (!rte_spinlock_trylock(&hw->mbx.lock))
+		return -EBUSY;
+	if (!rnpgbe_mbx_msg_available_pf(hw))
+		ret = -EAGAIN;
+	else
+		ret = rnpgbe_mbx_read_pf_locked(hw, msg, words, false);
+	rte_spinlock_unlock(&hw->mbx.lock);
+
+	return ret;
+}
diff --git a/drivers/net/rnpgbe/base/rnpgbe_mbx.h b/drivers/net/rnpgbe/base/rnpgbe_mbx.h
new file mode 100644
index 0000000000..2d328b5323
--- /dev/null
+++ b/drivers/net/rnpgbe/base/rnpgbe_mbx.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Mucse IC Design Ltd.
+ */
+
+#ifndef _RNPGBE_MBX_H_
+#define _RNPGBE_MBX_H_
+
+#include <stdbool.h>
+#include <stdint.h>
+
+#define RNPGBE_MBX_DONE 0x0001
+
+#define RNPGBE_FW_CMD_GET_PHY_ABILITY		0x0601
+#define RNPGBE_FW_CMD_GET_MAC_ADDRESS		0x0602
+#define RNPGBE_FW_CMD_RESET_HW		0x0603
+#define RNPGBE_FW_CMD_GET_LANE_STATUS		0x0610
+#define RNPGBE_FW_CMD_LINK_STATUS_EVENT 0x0608
+
+struct rnpgbe_hw;
+
+int rnpgbe_mbx_init_pf(struct rnpgbe_hw *hw);
+bool rnpgbe_mbx_msg_available_pf(const struct rnpgbe_hw *hw);
+int rnpgbe_mbx_read_pf(struct rnpgbe_hw *hw, uint32_t *msg, uint16_t words);
+int rnpgbe_mbx_write_pf(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words);
+int rnpgbe_mbx_write_posted_pf(struct rnpgbe_hw *hw, const uint32_t *msg,
+		uint16_t words, uint32_t timeout_us);
+int rnpgbe_mbx_write_posted_read_pf(struct rnpgbe_hw *hw,
+		const uint32_t *msg, uint16_t words, uint32_t timeout_us,
+		uint32_t *reply, uint16_t reply_words);
+int rnpgbe_mbx_read_available_pf(struct rnpgbe_hw *hw, uint32_t *msg,
+		uint16_t words);
+
+#endif /* _RNPGBE_MBX_H_ */
-- 
2.43.0


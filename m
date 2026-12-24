Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBFC606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:56:30 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4AF6A40420;
	Thu, 24 Dec 2026 03:55:14 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id E971340374
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:10 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080888ta86c510d
X-QQ-Originating-IP: Q6Df/qVLXn+d9f0YktEN5pfqNfk1myqAsKUwn6qc5WU=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2967470466033403585
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 03/29] net/nse: add admin queue support
Date: Thu, 24 Dec 2026 10:54:06 +0800
Message-Id: <20261224025432.17972-4-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M/XbA9SOeszPcK5Xzd6fFW1FRKiniLIhvHxf5JEOOlOhgnNifl3P5G1X
 ZiqZhfGPUofQvTruecFR2vJpJYEqzm/gL/c4x9jvwTAY+EJ6UXQmpRjVQ+ZT5yx12ENhEd2
 S3A88pqXWoXBrbxvy8di8dqHkpx50/Iu6dGK5X9e98vMt835kZHaq3uQrucN80FeiIO6qpg
 /fPZFEY6pU2hpwobwP8xrVZy6xXXwW+wJtxbXHLgwS3GmSJO0MUPuia5A42nDS/1EqbUvqs
 ZRWUT50MyBB30dOXUM6gFBR9gSMECv4iE/gV1pLqQ/ypX9HjOASLlnZ/AbxZFQ5lWFUuGWO
 AMF3CWnUgajmOxSgD4gK8agC1PiLR76yG5OIWFxVG2nJ79w1P1jZ1qt4Oz26AFp0+6onLen
 d6fGoXYELKfROmloqC+vINwMkAypVyvjFZiuRmDavaIdrGzJGNe9OeenNSkW/vMxhpE1/xG
 /wV0irIGNRGXLlLIxLjNyCydCxb4H/tRSwwFvY+ovOCd1CC35gBfom7FK2hTsBp0q2xSeHN
 8Dj70YDAXiZwLKqcOz4tbWIwnul17S6/DMIVDymmqpOdtZ/wfQL3ZcrzAAxrNUyAP/p/iLW
 4nys95HPnXgxkVaIIIpZ42XqO6kOvEAQ9awIA93cN56Xte4hn6BNo5ppepZq+NyOvtioVdy
 TMb1tmfOD7LVop1qiGAj60sw73PW4onnnozrpEpb1EWjxnjKlyyaeAu5VPlbK1jVQeiIYwc
 im/zEQHVHJQe33YlH6dxOFYGRX6VJY8Tc47930D2emxstvkFKbHs9e28skHdLjHqeqFHbql
 0l2PfPRwXaOI94xpDabiN7rvBLqvg7xLR3wuTOD/gE0gEA+YWaFiIPLaS6V4biQZMRFU1S1
 momLfRPZyxbVJc3cRYO7cUmBGlM+7YIMitfKk6lH8cwU5X04x129uKeyOydgyisCsCfgnyo
 Z0PQ2qtgH3kwUucmZhVdspG+DAmw7ZwgGr8Ly/p6AxCdzkA+B2DtoZMPVI/WSZowViT9263
 wsQeZe8VYszDCclk8MszOeraGDJuMnME64apTZdA==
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

Add the Admin Queue implementation and the hardware initialization path
built on top of it, so the PMD can exchange commands with the firmware.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst      |    4 +
 drivers/net/nse/meson.build  |    4 +
 drivers/net/nse/nse_adminq.h |  122 +++++
 drivers/net/nse/nse_aqm.c    | 1003 ++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_aqm.h    |   52 ++
 drivers/net/nse/nse_common.c |   40 ++
 drivers/net/nse/nse_common.h |   15 +
 drivers/net/nse/nse_ethdev.c |   49 +-
 drivers/net/nse/nse_fwmng.c  |   34 ++
 drivers/net/nse/nse_fwmng.h  |   13 +
 drivers/net/nse/nse_hw_reg.h |   51 ++
 drivers/net/nse/nse_mem.c    |   50 ++
 drivers/net/nse/nse_mem.h    |   17 +
 drivers/net/nse/nse_osdep.h  |   67 +++
 drivers/net/nse/nse_type.h   |   21 +
 15 files changed, 1541 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/nse/nse_adminq.h
 create mode 100644 drivers/net/nse/nse_aqm.c
 create mode 100644 drivers/net/nse/nse_aqm.h
 create mode 100644 drivers/net/nse/nse_common.c
 create mode 100644 drivers/net/nse/nse_common.h
 create mode 100644 drivers/net/nse/nse_fwmng.c
 create mode 100644 drivers/net/nse/nse_fwmng.h
 create mode 100644 drivers/net/nse/nse_hw_reg.h
 create mode 100644 drivers/net/nse/nse_mem.c
 create mode 100644 drivers/net/nse/nse_mem.h

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 356777f8ba..5a48c5652b 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -41,3 +41,7 @@ be passed as part of EAL arguments. For example,
 
   Bitmask of debug message categories to print. Value ``0`` disables
   driver debug messages.
+
+- ``timeout_scale`` (default **1**)
+
+  Multiplier applied to AdminQ command and reset wait timeouts.
diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 3ad822f983..b82e9dead4 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -3,6 +3,10 @@
 
 sources = files(
         'nse_ethdev.c',
+        'nse_common.c',
+        'nse_mem.c',
+        'nse_aqm.c',
+        'nse_fwmng.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
new file mode 100644
index 0000000000..818a2fec2f
--- /dev/null
+++ b/drivers/net/nse/nse_adminq.h
@@ -0,0 +1,122 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015-2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_ADMINQ_H
+#define _NSE_ADMINQ_H
+
+#define NSE_ADMINQ_SQ_LEN	64
+#define NSE_ADMINQ_RQ_LEN	128
+#define NSE_AQ_MAX_BUF_LEN	4096
+#define NSE_AQ_LARGE_BUF	512
+
+#define NSE_AQ_DESC(R, i) \
+	(&(((struct nse_aq_desc *)((R)->desc.va))[i]))
+#define NSE_AQ_DESC_UNUSED(R) \
+	((u16)((((R)->next_to_clean > (R)->next_to_use) ? 0 : (R)->count) + \
+	       (R)->next_to_clean - (R)->next_to_use - 1))
+
+struct __rte_packed_begin nse_aq_desc {
+	__le16 flags;
+	union {
+		__le16 opcode;
+		struct {
+			u8 opc_subcode;
+			u8 opc_category;
+		};
+	};
+	__le16 datalen;
+	__le16 mailbox_id;
+	union {
+		__le32 addr_high;
+		__le32 param0;
+	};
+	union {
+		__le32 addr_low;
+		__le32 param1;
+	};
+} __rte_packed_end;
+
+/* nse_aq_desc.flags */
+#define NSE_AQ_FLAG_DD		BIT(0)
+#define NSE_AQ_FLAG_RC_M	NSE_M(0x7F, 1) /* return error code */
+#define NSE_AQ_FLAG_RC(v)	NSE_G((v), 0x7F, 1)
+#define NSE_AQ_FLAG_WB		BIT(8)
+#define NSE_AQ_FLAG_LB		BIT(9)
+#define NSE_AQ_FLAG_RD		BIT(10)
+#define NSE_AQ_FLAG_BUF		BIT(12)
+#define NSE_AQ_FLAG_SI		BIT(13)
+#define NSE_AQ_FLAG_EI		BIT(14)
+#define NSE_AQ_FLAG_FE		BIT(15)
+
+/* nse_aq_desc.mailbox_id */
+#define NSE_AQ_MBOX_ID_FW	0x1FF	/* special ID, indicates, PF to FW */
+
+/*
+ * Definitions for sw_type (but FW may not care):
+ */
+#define NSE_SW_DRV_TYPE_LINUX	0x0		/* nse-linux */
+#define NSE_SW_DRV_TYPE_DPDK	0x1		/* nse-dpdk */
+
+struct __rte_packed_begin nse_aqc_xchg_ver_sw_ver {
+	u8 major_ver;
+	u8 minor_ver;
+	u8 mini_ver;
+	u8 patch_ver;
+	__le32 build_ver;
+	__le32 sw_drv_type;
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_xchg_ver_fw_ver {
+	u8 major_ver;
+	u8 minor_ver;
+	u8 mini_ver;
+	u8 build_ver;
+	u8 private_major_ver;
+	u8 private_minor_ver;
+	u8 private_mini_ver;
+	u8 private_build_ver;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_XCHG_SW_FW_VER */
+struct __rte_packed_begin nse_aqc_xchg_sw_fw_ver {
+	union {
+		/* set by SW, read by FW */
+		struct nse_aqc_xchg_ver_sw_ver sw_ver;
+		/* writeback by FW, read by SW */
+		struct nse_aqc_xchg_ver_fw_ver fw_ver;
+	};
+
+	/* If FW think can not support this SW by version,
+	 * then set it to TRUE to tell SW.
+	 */
+	__le32 refused_by_fw;
+} __rte_packed_end;
+
+enum nse_adminq_opc_category {
+	NSE_AQ_OPC_CATEGORY_BASIC	= 0x0,
+	NSE_AQ_OPC_CATEGORY_MISC	= 0x1,
+	NSE_AQ_OPC_CATEGORY_SWITCH	= 0x2,
+	NSE_AQ_OPC_CATEGORY_QOS		= 0x3,
+	NSE_AQ_OPC_CATEGORY_LMAC_PHY	= 0x4,
+	NSE_AQ_OPC_CATEGORY_LAN		= 0x5,
+	NSE_AQ_OPC_CATEGORY_COMM	= 0x6,
+	NSE_AQ_OPC_CATEGORY_RCF		= 0x7,
+	NSE_AQ_OPC_CATEGORY_DBG		= 0x8,
+	NSE_AQ_OPC_CATEGORY_ACL		= 0x9,
+	NSE_AQ_OPC_CATEGORY_MAX,
+};
+
+enum nse_adminq_opc_category_basic_subcodes {
+	NSE_AQ_OPC_DUMMY			= 0x0,
+	NSE_AQ_OPC_XCHG_SW_FW_VER		= 0x1,
+	NSE_AQ_OPC_PING_FW			= 0x2,
+	NSE_AQ_OPC_Q_SHUTDOWN			= 0x3,
+	NSE_AQ_OPC_CATEGORY_BASIC_MAX,
+};
+
+enum nse_adminq_opc_category_switch_subcodes {
+	NSE_AQ_OPC_GET_COUNTER			= 0x24,
+	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
+};
+
+#endif /* _NSE_ADMINQ_H */
diff --git a/drivers/net/nse/nse_aqm.c b/drivers/net/nse/nse_aqm.c
new file mode 100644
index 0000000000..679d26523f
--- /dev/null
+++ b/drivers/net/nse/nse_aqm.c
@@ -0,0 +1,1003 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_osdep.h"
+#include "nse_logs.h"
+#include "nse_hw_reg.h"
+#include "nse_adminq.h"
+#include "nse_mem.h"
+#include "nse_aqm.h"
+#include "nse_type.h"
+#include "nse_common.h"
+
+static void nse_init_aqm_locks(struct nse_aqm *aqm)
+{
+	nse_init_lock(&aqm->sq_lock);
+	nse_init_lock(&aqm->rq_lock);
+}
+
+static void nse_aq_sq_lock(struct nse_aqm *aqm)
+{
+	nse_acquire_lock(&aqm->sq_lock);
+}
+
+static void nse_aq_sq_unlock(struct nse_aqm *aqm)
+{
+	nse_release_lock(&aqm->sq_lock);
+}
+
+static void nse_aq_rq_lock(struct nse_aqm *aqm)
+{
+	nse_acquire_lock(&aqm->rq_lock);
+}
+
+static void nse_aq_rq_unlock(struct nse_aqm *aqm)
+{
+	nse_release_lock(&aqm->rq_lock);
+}
+
+static bool nse_is_regval_reset_magic(u32 regval)
+{
+	return (regval == NSE_REG_VALUE_RESET_MAGIC_1) ||
+	       (regval == NSE_REG_VALUE_RESET_MAGIC_2) ||
+	       (regval == NSE_REG_VALUE_RESET_MAGIC_3);
+}
+
+static u32 nse_time_scale(struct nse_hw *hw, u32 base)
+{
+	return base * hw->devargs.timeout_scale;
+}
+
+static int
+nse_shutdown_q_fw(struct nse_hw *hw, struct nse_aqm_ring *ring)
+{
+	u32 timeout = nse_time_scale(hw, NSE_AQM_CMD_TIMEOUT_BASE);
+	u32 tick = NSE_AQM_CMD_USEC;
+	u32 len, i;
+
+	for (i = 0; i < timeout; i++) {
+		udelay(tick);
+
+		len = rd32(hw, ring->len);
+		if (nse_is_regval_reset_magic(len) || hw->high_reset_ongoing)
+			return NSE_ERR_AQ_ERROR;
+
+		if (!(len & (NSE_REG_AQM_QLEN_Q_PAUSE_N |
+			     NSE_REG_AQM_QLEN_Q_EN)))
+			return NSE_SUCCESS;
+	}
+
+	return NSE_ERR_AQ_TIMEOUT;
+}
+
+static int
+nse_shutdown_q_sw(struct nse_hw *hw, struct nse_aqm_ring *ring)
+{
+	u32 timeout = nse_time_scale(hw, NSE_AQM_CMD_TIMEOUT_BASE);
+	u32 tick = NSE_AQM_CMD_USEC;
+	u32 len, i;
+
+	len = rd32(hw, ring->len);
+	if (!(len & (NSE_REG_AQM_QLEN_Q_PAUSE_N | NSE_REG_AQM_QLEN_Q_EN)))
+		return NSE_SUCCESS; /* already shutdown by fw */
+
+	/* clear pause */
+	len = rd32(hw, ring->len);
+	if (len & NSE_REG_AQM_QLEN_Q_PAUSE_N) {
+		len &= ~(NSE_REG_AQM_QLEN_STAT_BIT_M |
+			 NSE_REG_AQM_QLEN_EXEC |
+			 NSE_REG_AQM_QLEN_OP_M);
+		len |= NSE_REG_AQM_QLEN_STAT_Q_PAUSE_N |
+			NSE_REG_AQM_QLEN_EXEC |
+			NSE_REG_AQM_QLEN_OP_CLEAR;
+		wr32(hw, ring->len, len);
+		nse_flush(hw);
+
+		for (i = 0; i < timeout; i++) {
+			udelay(tick);
+
+			len = rd32(hw, ring->len);
+			if (nse_is_regval_reset_magic(len) ||
+			    hw->high_reset_ongoing)
+				return NSE_ERR_AQ_ERROR;
+
+			if (!(len & NSE_REG_AQM_QLEN_Q_PAUSE_N))
+				break;
+		}
+	}
+
+	/* disable queue */
+	len = rd32(hw, ring->len);
+	if (len & NSE_REG_AQM_QLEN_Q_EN) {
+		len &= ~(NSE_REG_AQM_QLEN_STAT_BIT_M |
+			 NSE_REG_AQM_QLEN_EXEC |
+			 NSE_REG_AQM_QLEN_OP_M);
+		len |= NSE_REG_AQM_QLEN_STAT_Q_EN |
+			NSE_REG_AQM_QLEN_EXEC |
+			NSE_REG_AQM_QLEN_OP_CLEAR;
+		wr32(hw, ring->len, len);
+		nse_flush(hw);
+
+		for (i = 0; i < timeout; i++) {
+			udelay(tick);
+
+			len = rd32(hw, ring->len);
+			if (nse_is_regval_reset_magic(len) ||
+			    hw->high_reset_ongoing)
+				return NSE_ERR_AQ_ERROR;
+
+			if (!(len & NSE_REG_AQM_QLEN_Q_EN))
+				break;
+		}
+	}
+
+	len = rd32(hw, ring->len);
+	if (len & (NSE_REG_AQM_QLEN_Q_PAUSE_N | NSE_REG_AQM_QLEN_Q_EN)) {
+		nse_err(hw, "FAIL to shutdown sq by SW(pause=%x,en=%x)",
+			len & NSE_REG_AQM_QLEN_Q_PAUSE_N ? 1 : 0,
+			len & NSE_REG_AQM_QLEN_Q_EN ? 1 : 0);
+		return NSE_ERR_AQ_TIMEOUT;
+	}
+
+	return NSE_SUCCESS;
+}
+
+static int
+nse_init_aqm_regs(struct nse_hw *hw, struct nse_aqm_ring *ring,
+		  u16 num_entries, bool is_rq)
+{
+	const char *qtype = is_rq ? "rq" : "sq";
+	u32 tick = NSE_AQM_CMD_USEC;
+	int status = NSE_SUCCESS;
+	u32 wait_timeout, i;
+	u32 reg;
+
+	wait_timeout = nse_time_scale(hw, NSE_AQM_CMD_TIMEOUT_BASE);
+
+	wr32(hw, ring->head, 0);
+	wr32(hw, ring->tail, 0);
+	wr32(hw, ring->bal, LO_DWORD(ring->desc.pa));
+	wr32(hw, ring->bah, HI_DWORD(ring->desc.pa));
+	nse_flush(hw);
+
+	/* Enable queue */
+	rte_wmb();
+
+	reg = NSE_REG_AQM_QLEN_STAT_Q_EN |
+	      NSE_REG_AQM_QLEN_EXEC |
+	      NSE_REG_AQM_QLEN_OP_SET |
+	      (num_entries & NSE_REG_AQM_QLEN_LEN_M);
+	wr32(hw, ring->len, reg);
+	nse_flush(hw);
+
+	for (i = 0; i < wait_timeout; i++) {
+		udelay(tick);
+
+		reg = rd32(hw, ring->len);
+		if (nse_is_regval_reset_magic(reg) ||
+		    (reg & NSE_REG_AQM_QLEN_LEN_M) != num_entries) {
+			status = NSE_ERR_AQ_ERROR;
+			break;
+		}
+		if (reg & NSE_REG_AQM_QLEN_Q_EN)
+			break;
+	}
+
+	if (i == wait_timeout)
+		status = NSE_ERR_AQ_TIMEOUT;
+
+	if (status) {
+		nse_err(hw, "FAIL to set q_en, readback value: 0x%X", reg);
+		goto out;
+	}
+
+	/* Clear pause bit */
+	rte_wmb();
+
+	reg = NSE_REG_AQM_QLEN_STAT_Q_PAUSE_N |
+	      NSE_REG_AQM_QLEN_EXEC |
+	      NSE_REG_AQM_QLEN_OP_SET |
+	      (num_entries & NSE_REG_AQM_QLEN_LEN_M);
+	wr32(hw, ring->len, reg);
+	nse_flush(hw);
+
+	for (i = 0; i < wait_timeout; i++) {
+		udelay(tick);
+
+		reg = rd32(hw, ring->len);
+		if (nse_is_regval_reset_magic(reg) ||
+		    (reg & NSE_REG_AQM_QLEN_LEN_M) != num_entries) {
+			status = NSE_ERR_AQ_ERROR;
+			break;
+		}
+		if (reg & NSE_REG_AQM_QLEN_Q_PAUSE_N)
+			break;
+	}
+
+	if (i == wait_timeout)
+		status = NSE_ERR_AQ_TIMEOUT;
+
+	if (status) {
+		nse_err(hw, "FAIL to set q_pause_n, readback value: 0x%X", reg);
+		goto out;
+	}
+
+	/* Check one register to verify that config was applied */
+	reg = rd32(hw, ring->bal);
+	if (reg != LO_DWORD(ring->desc.pa)) {
+		nse_err(hw, "FAIL to set BAL value 0x%X, readback value: 0x%X",
+			LO_DWORD(ring->desc.pa), reg);
+		status = NSE_ERR_AQ_ERROR;
+		goto out;
+	}
+
+	/* Update tail in the HW to post pre-allocated buffers */
+	if (is_rq)
+		wr32(hw, ring->tail, ring->count - 1);
+
+out:
+	nse_debug(hw, NSE_DBG_AQM_MSG,
+		  "%s head [BAR0 reg: %X, value: %X], expect: 0",
+		  qtype, ring->head, rd32(hw, ring->head));
+	nse_debug(hw, NSE_DBG_AQM_MSG,
+		  "%s tail [BAR0 reg: %X, value: %X], expect: %X",
+		  qtype, ring->tail, rd32(hw, ring->tail),
+		  is_rq ? ring->count - 1 : 0);
+	nse_debug(hw, NSE_DBG_AQM_MSG,
+		  "%s len [BAR0 reg: %X, value: %X], expect: %lX",
+		  qtype, ring->len, rd32(hw, ring->len),
+		  num_entries |
+		  NSE_REG_AQM_QLEN_Q_PAUSE_N | NSE_REG_AQM_QLEN_Q_EN);
+	nse_debug(hw, NSE_DBG_AQM_MSG,
+		  "%s bal [BAR0 reg: %X, value: %X], expect: %X",
+		  qtype, ring->bal, rd32(hw, ring->bal),
+		  LO_DWORD(ring->desc.pa));
+	nse_debug(hw, NSE_DBG_AQM_MSG,
+		  "%s bah [BAR0 reg: %X, value: %X], expect: %X",
+		  qtype, ring->bah, rd32(hw, ring->bah),
+		  HI_DWORD(ring->desc.pa));
+
+	return status;
+}
+
+static void nse_free_aqm_bufs(struct nse_aqm_ring *ring)
+{
+	int i;
+
+	if (ring->bi) {
+		for (i = 0; i < ring->count; i++) {
+			if (ring->bi[i].pa)
+				nse_free_dma_mem(&ring->bi[i]);
+		}
+	}
+	rte_free(ring->dma_head);
+	ring->dma_head = NULL;
+	ring->bi = NULL;
+	ring->count = 0;
+	ring->buf_size = 0;
+}
+
+static int
+nse_alloc_ring_bufs(struct nse_aqm_ring *ring, bool is_rq)
+{
+	int status = 0;
+	void *head;
+	int i;
+
+	head = nse_calloc(ring->count, sizeof(ring->desc));
+	if (!head)
+		return NSE_ERR_NOMEM;
+
+	ring->dma_head = head;
+	ring->bi = (struct nse_dma_mem *)head;
+
+	/* allocate the mapped buffers */
+	for (i = 0; i < ring->count; i++) {
+		struct nse_dma_mem *bi;
+
+		bi = &ring->bi[i];
+		status = nse_alloc_dma_mem(bi, ring->buf_size);
+		if (status)
+			goto free_bufs;
+
+		/* Configure the descriptors for use */
+		if (is_rq) {
+			struct nse_aq_desc *desc = NSE_AQ_DESC(ring, i);
+
+			desc->flags = cpu_to_le16(NSE_AQ_FLAG_BUF);
+			if (ring->buf_size > NSE_AQ_LARGE_BUF)
+				desc->flags |= cpu_to_le16(NSE_AQ_FLAG_LB);
+			desc->opcode = 0;
+			desc->datalen = cpu_to_le16(bi->size);
+			desc->addr_high = cpu_to_le32(HI_DWORD(bi->pa));
+			desc->addr_low = cpu_to_le32(LO_DWORD(bi->pa));
+		}
+	}
+
+	return NSE_SUCCESS;
+
+free_bufs:
+	i--;
+	for (; i >= 0; i--)
+		nse_free_dma_mem(&ring->bi[i]);
+	rte_free(head);
+	ring->bi = NULL;
+	ring->dma_head = NULL;
+
+	return status;
+}
+
+static int
+nse_init_aqm_ring(struct nse_hw *hw, struct nse_aqm_ring *ring, bool is_rq)
+{
+	size_t size;
+	int status;
+
+	/* allocate the ring memory */
+	size = ring->count * sizeof(struct nse_aq_desc);
+	status = nse_alloc_dma_mem(&ring->desc, size);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to alloc ring mem");
+		ring->count = 0;
+		return status;
+	}
+
+	/* allocate buffers in the rings */
+	status = nse_alloc_ring_bufs(ring, is_rq);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to alloc ring bufs");
+		goto free_rings;
+	}
+
+	/* initialize base registers */
+	status = nse_init_aqm_regs(hw, ring, ring->count, is_rq);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init regs");
+		goto shutdown_q;
+	}
+
+	return NSE_SUCCESS;
+
+shutdown_q:
+	nse_shutdown_q_sw(hw, ring);
+free_rings:
+	nse_free_aqm_bufs(ring);
+	nse_free_dma_mem(&ring->desc);
+	return status;
+}
+
+/**
+ * nse_init_sq - main initialization routine for AQM send queue
+ * @hw: pointer to the hardware structure
+ * @aqm: pointer to the AQM structure
+ *
+ * This is the main initialization routine for AdminQ/UtilQ send queue.
+ */
+static int nse_init_sq(struct nse_hw *hw, struct nse_aqm *aqm)
+{
+	int status;
+
+	nse_aq_sq_lock(aqm);
+
+	if (aqm->sq.count > 0) {
+		/* queue already initialized */
+		status = NSE_ERR_NOT_READY;
+		goto unlock;
+	}
+
+	/* verify input for valid configuration */
+	if (!aqm->num_sq_entries || !aqm->sq_buf_size) {
+		status = NSE_ERR_CFG;
+		goto unlock;
+	}
+
+	aqm->sq.next_to_use = 0;
+	aqm->sq.next_to_clean = 0;
+	aqm->sq.count = aqm->num_sq_entries;
+	aqm->sq.buf_size = aqm->sq_buf_size;
+
+	status = nse_init_aqm_ring(hw, &aqm->sq, false);
+unlock:
+	nse_aq_sq_unlock(aqm);
+	return status;
+}
+
+/**
+ * nse_init_rq - main initialization routine for AQM receive queue
+ * @hw: pointer to the hardware structure
+ * @aqm: pointer to the AQM structure
+ *
+ * This is the main initialization routine for AdminQ receive queue.
+ * Only AdminQ use this queue to receive the firmware message.
+ */
+static int nse_init_rq(struct nse_hw *hw, struct nse_aqm *aqm)
+{
+	int status;
+
+	nse_aq_rq_lock(aqm);
+
+	if (aqm->rq.count > 0) {
+		/* queue already initialized */
+		status = NSE_ERR_NOT_READY;
+		goto unlock;
+	}
+
+	/* verify input for valid configuration */
+	if (!aqm->num_rq_entries || !aqm->rq_buf_size) {
+		status = NSE_ERR_CFG;
+		goto unlock;
+	}
+
+	aqm->rq.next_to_use = 0;
+	aqm->rq.next_to_clean = 0;
+	aqm->rq.count = aqm->num_rq_entries;
+	aqm->rq.buf_size = aqm->rq_buf_size;
+
+	status = nse_init_aqm_ring(hw, &aqm->rq, true);
+unlock:
+	nse_aq_rq_unlock(aqm);
+	return status;
+}
+
+/**
+ * nse_shutdown_aqm_ring - shutdown the AQM send queue or receive queue
+ * @hw: pointer to the hardware structure
+ * @aqm: pointer to the AQM structure
+ * @is_rq: whether the queue is receive queue
+ * @wait_fw_shutdown: whether to wait for firmware to shut down the queue
+ *
+ * For AdminQ, optionally wait for firmware to shut down the queue. If the wait
+ * times out, fall back to software shutdown. For the utility queue, or when
+ * wait_fw_shutdown is false, proceed directly with software shutdown.
+ */
+static void
+nse_shutdown_aqm_ring(struct nse_hw *hw, struct nse_aqm *aqm,
+		      struct nse_aqm_ring *ring, bool wait_fw_shutdown)
+{
+	int status = NSE_SUCCESS;
+
+	/* adminq wait FW shutdown */
+	if (aqm->type == NSE_AQM_ADMIN && wait_fw_shutdown) {
+		status = nse_shutdown_q_fw(hw, ring);
+		if (!status)
+			goto shutdown_end;
+		if (status == NSE_ERR_AQ_ERROR)
+			goto free_bufs;
+	}
+
+	/* SW shutdown */
+	status = nse_shutdown_q_sw(hw, ring);
+	if (status == NSE_ERR_AQ_ERROR)
+		goto free_bufs;
+
+shutdown_end: /* necessary actions at the end of shutdown */
+	wr32(hw, ring->len, 0);
+	nse_flush(hw);
+
+	wr32(hw, ring->head, 0);
+	wr32(hw, ring->tail, 0);
+
+free_bufs: /* broken shutdown */
+	mdelay(100);
+	nse_free_aqm_bufs(ring);
+	nse_free_dma_mem(&ring->desc);
+}
+
+static void
+nse_shutdown_sq(struct nse_hw *hw, struct nse_aqm *aqm, bool wait_fw_shutdown)
+{
+	struct nse_aqm_ring *sq = &aqm->sq;
+
+	nse_aq_sq_lock(aqm);
+
+	if (sq->count)
+		nse_shutdown_aqm_ring(hw, aqm, sq, wait_fw_shutdown);
+
+	wr32(hw, sq->bal, NSE_REG_AQM_BA_MAGIC_DEINIT);
+	wr32(hw, sq->bah, NSE_REG_AQM_BA_MAGIC_DEINIT);
+
+	nse_aq_sq_unlock(aqm);
+}
+
+static void
+nse_shutdown_rq(struct nse_hw *hw, struct nse_aqm *aqm, bool wait_fw_shutdown)
+{
+	struct nse_aqm_ring *rq = &aqm->rq;
+
+	nse_aq_rq_lock(aqm);
+
+	if (rq->count)
+		nse_shutdown_aqm_ring(hw, aqm, rq, wait_fw_shutdown);
+
+	wr32(hw, rq->bal, NSE_REG_AQM_BA_MAGIC_DEINIT);
+	wr32(hw, rq->bah, NSE_REG_AQM_BA_MAGIC_DEINIT);
+
+	nse_aq_rq_unlock(aqm);
+}
+
+static void
+nse_aq_cmd_shutdown(struct nse_hw *hw, bool drv_unloading)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_Q_SHUTDOWN);
+	if (drv_unloading)
+		desc.param0 = cpu_to_le32(1);
+
+	nse_aq_send_cmd(hw, &desc, NULL, 0);
+}
+
+void nse_shutdown_adminq(struct nse_hw *hw, bool drv_unloading)
+{
+	struct nse_aqm *aq = &hw->adminq;
+	bool sq_alive;
+
+	if (hw->high_reset_ongoing)
+		sq_alive = false;
+	else
+		sq_alive = nse_check_sq_alive(hw, &aq->sq);
+
+	if (sq_alive)
+		nse_aq_cmd_shutdown(hw, drv_unloading);
+
+	nse_shutdown_sq(hw, aq, sq_alive);
+	nse_shutdown_rq(hw, aq, sq_alive);
+}
+
+void nse_fill_dflt_aq_desc(struct nse_aq_desc *desc,
+			   u8 opc_category, u8 opc_subcode)
+{
+	/* zero out the desc */
+	memset(desc, 0, sizeof(*desc));
+	desc->opc_category = opc_category;
+	desc->opc_subcode = opc_subcode;
+	/* Do not generate IRQ on complete */
+	desc->flags = cpu_to_le16(NSE_AQ_FLAG_SI);
+
+	/* We send to FW mailbox by default.
+	 * If send to VF mailbox, need to set it outside.
+	 */
+	desc->mailbox_id = cpu_to_le16(NSE_AQ_MBOX_ID_FW);
+}
+
+static bool
+nse_sq_cmd_is_no_wait(u8 opc_category, u8 opc_subcode)
+{
+	if (opc_category == NSE_AQ_OPC_CATEGORY_BASIC &&
+	    opc_subcode == NSE_AQ_OPC_Q_SHUTDOWN)
+		return true;
+
+	return false;
+}
+
+static bool nse_sq_done(struct nse_aq_desc *desc)
+{
+	return (le16_to_cpu(desc->flags) & NSE_AQ_FLAG_DD);
+}
+
+static u16 nse_clean_sq_by_dd(struct nse_aqm_ring *sq)
+{
+	u16 ntc = sq->next_to_clean;
+	struct nse_aq_desc *desc;
+
+	desc = NSE_AQ_DESC(sq, ntc);
+
+	while (1) {
+		if (nse_sq_done(desc)) {
+			memset(desc, 0, sizeof(*desc));
+			ntc++;
+			if (ntc == sq->count)
+				ntc = 0;
+			desc = NSE_AQ_DESC(sq, ntc);
+		} else {	/* !DD */
+			break;
+		}
+	}
+
+	sq->next_to_clean = ntc;
+
+	return NSE_AQ_DESC_UNUSED(sq);
+}
+
+bool nse_check_sq_alive(struct nse_hw *hw, struct nse_aqm_ring *sq)
+{
+	u32 stat_mask = NSE_REG_AQM_QLEN_Q_PAUSE_N | NSE_REG_AQM_QLEN_Q_EN;
+	u32 len_mask = NSE_REG_AQM_QLEN_LEN_M;
+	u32 sq_len;
+
+	/* check both queue-length and queue-enable fields */
+	if (sq->len) {
+		sq_len = rd32(hw, sq->len);
+		if (nse_is_regval_reset_magic(sq_len))
+			return false;
+
+		return (sq_len & (len_mask | stat_mask)) == (sq->count | stat_mask);
+	}
+
+	return false;
+}
+
+static void nse_debug_aqm(struct nse_hw *hw, struct nse_aq_desc *desc,
+			  void *buf, u16 buf_len)
+{
+	u16 datalen, flags;
+
+	if (!((NSE_DBG_AQM_DESC | NSE_DBG_AQM_BUF) & hw->debug_mask))
+		return;
+
+	if (!desc)
+		return;
+
+	datalen = le16_to_cpu(desc->datalen);
+	flags = le16_to_cpu(desc->flags);
+
+	nse_debug(hw, NSE_DBG_AQM_DESC,
+		  "CQ CMD: opcode 0x%04X, flags 0x%04X, datalen 0x%04X, retval 0x%04X",
+		  le16_to_cpu(desc->opcode), flags & ~NSE_AQ_FLAG_RC_M, datalen,
+		  NSE_AQ_FLAG_RC(flags));
+	nse_debug(hw, NSE_DBG_AQM_DESC, "\tparam (0,1)  0x%08X 0x%08X",
+		  le32_to_cpu(desc->param0),
+		  le32_to_cpu(desc->param1));
+	nse_debug(hw, NSE_DBG_AQM_DESC, "\taddr (h,l)   0x%08X 0x%08X",
+		  le32_to_cpu(desc->addr_high),
+		  le32_to_cpu(desc->addr_low));
+
+	if (buf && desc->datalen != 0 &&
+	    (flags & NSE_AQ_FLAG_DD || flags & NSE_AQ_FLAG_RD)) {
+		nse_debug(hw, NSE_DBG_AQM_BUF, "Buffer:");
+		nse_debug_array(hw, NSE_DBG_AQM_BUF, buf,
+				MIN_T(u16, buf_len, datalen));
+	}
+}
+
+static int
+nse_sq_send_cmd_nolock(struct nse_hw *hw, struct nse_aqm *aqm,
+		       struct nse_aq_desc *desc, void *buf, u16 buf_size)
+{
+	u32 timeout = nse_time_scale(hw, NSE_AQM_CMD_TIMEOUT_BASE);
+	struct nse_aqm_ring *sq = &aqm->sq;
+	struct nse_dma_mem *dma_buf = NULL;
+	struct nse_aq_desc *desc_on_ring;
+	u32 tick = NSE_AQM_CMD_USEC;
+	bool cmd_completed = false;
+	int status = NSE_SUCCESS;
+	bool no_wait = false;
+	u16 free_slot;
+	u8 retval = 0;
+	u32 val = 0;
+
+	if (nse_sq_cmd_is_no_wait(desc->opc_category, desc->opc_subcode))
+		no_wait = true;
+
+	if (hw->high_reset_ongoing)
+		return NSE_ERR_HIGH_RST_ON;
+
+	aqm->sq_last_status = NSE_AQ_RC_OK;
+
+	if (!sq->count) {
+		nse_err(hw, "Send queue not initialized");
+		status = NSE_ERR_AQ_EMPTY;
+		return status;
+	}
+
+	if ((buf && !buf_size) || (!buf && buf_size))
+		return NSE_ERR_PARAM;
+
+	if (buf) {
+		if (buf_size > sq->buf_size) {
+			nse_err(hw, "Invalid buffer size for send queue: %d",
+				buf_size);
+			status = NSE_ERR_INVAL_SIZE;
+			return status;
+		}
+
+		desc->flags |= cpu_to_le16(NSE_AQ_FLAG_RD);
+		desc->flags |= cpu_to_le16(NSE_AQ_FLAG_BUF);
+		if (buf_size > NSE_AQ_LARGE_BUF)
+			desc->flags |= cpu_to_le16(NSE_AQ_FLAG_LB);
+	}
+
+	val = rd32(hw, sq->head);
+	if (nse_is_regval_reset_magic(val)) {
+		nse_debug(hw, NSE_DBG_SYS,
+			  "[%s, %d]sq.head is reset magic: 0x%X, maybe in reset, return early",
+			  __func__, __LINE__, val);
+		return NSE_ERR_AQ_EMPTY;
+	}
+
+	if (val >= sq->count) {
+		nse_err(hw, "Send queue head overrun at %d", val);
+		status = NSE_ERR_AQ_EMPTY;
+		return status;
+	}
+
+	free_slot = nse_clean_sq_by_dd(sq);
+	if (free_slot == 0) {
+		nse_err(hw, "Error: Send queue is full");
+		status = NSE_ERR_AQ_FULL;
+		return status;
+	}
+
+	/* initialize the temp desc pointer with the right desc */
+	desc_on_ring = NSE_AQ_DESC(sq, sq->next_to_use);
+
+	/* if the desc is available copy the temp desc to the right place */
+	memcpy(desc_on_ring, desc, sizeof(*desc_on_ring));
+
+	/* if buf is not NULL assume indirect command */
+	if (buf) {
+		dma_buf = &sq->bi[sq->next_to_use];
+		/* copy the user buf into the respective DMA buf */
+		memcpy(dma_buf->va, buf, buf_size);
+		desc_on_ring->datalen = cpu_to_le16(buf_size);
+
+		/* Update the address values in the desc with the pa value
+		 * for respective buffer
+		 */
+		desc_on_ring->addr_high = cpu_to_le32(HI_DWORD(dma_buf->pa));
+		desc_on_ring->addr_low = cpu_to_le32(LO_DWORD(dma_buf->pa));
+	}
+
+	/* Debug desc and buffer */
+	if (le16_to_cpu(desc_on_ring->opcode) !=
+	    (NSE_AQ_OPC_CATEGORY_SWITCH << 8 | NSE_AQ_OPC_GET_COUNTER))
+		nse_debug(hw, NSE_DBG_AQM_MSG,
+			  "send aq-cmd: opcode(%X, category=%X, subcode=%X)",
+			  le16_to_cpu(desc_on_ring->opcode),
+			  desc_on_ring->opc_category, desc_on_ring->opc_subcode);
+
+	nse_debug(hw, NSE_DBG_AQM_DESC, "AQM Send queue desc and buffer");
+	nse_debug_aqm(hw, desc_on_ring, buf, buf_size);
+
+	/* check again before actually write SQ TAIL */
+	if (hw->high_reset_ongoing)
+		return NSE_ERR_HIGH_RST_ON;
+
+	sq->next_to_use++;
+	if (sq->next_to_use == sq->count)
+		sq->next_to_use = 0;
+	wr32(hw, sq->tail, sq->next_to_use);
+
+	if (!no_wait) {
+		u32 times = 1;
+
+		do {
+			udelay(tick);
+			if (nse_sq_done(desc_on_ring))
+				break;
+
+			/* detect every 16 times */
+			if (!(times & 0xF)) {
+				if (hw->high_reset_ongoing)
+					return NSE_ERR_HIGH_RST_ON;
+				if (!nse_check_sq_alive(hw, sq))
+					return NSE_ERR_AQ_EMPTY;
+			}
+			times++;
+		} while (times < timeout);
+	}
+
+	/* if ready, copy the desc back to temp */
+	if (nse_sq_done(desc_on_ring)) {
+		rte_atomic_thread_fence(rte_memory_order_acquire);
+
+		memcpy(desc, desc_on_ring, sizeof(*desc));
+		if (buf) {
+			/* get returned length to copy */
+			u16 copy_size = le16_to_cpu(desc->datalen);
+
+			if (copy_size > buf_size) {
+				nse_debug(hw, NSE_DBG_AQM_ERR,
+					  "[%s, %d]opcode=0x%04X, return len %d > than buf len %d",
+					  __func__, __LINE__,
+					  le16_to_cpu(desc->opcode),
+					  copy_size, buf_size);
+				status = NSE_ERR_AQ_ERROR;
+			} else {
+				memcpy(buf, dma_buf->va, copy_size);
+			}
+		}
+		retval = NSE_AQ_FLAG_RC(le16_to_cpu(desc->flags));
+		if (retval != NSE_AQ_RC_OK)
+			nse_debug(hw, NSE_DBG_AQM_ERR,
+				  "[%s, %d]opcode=0x%04X, completed write-back with RETVAL=0x%X",
+				  __func__, __LINE__,
+				  le16_to_cpu(desc->opcode), retval);
+		cmd_completed = true;
+
+		if (!status && retval != NSE_AQ_RC_OK)
+			status = nse_aq_err_to_status(retval);
+
+		aqm->sq_last_status = (int)retval;
+	}
+
+	nse_debug(hw, NSE_DBG_AQM_DESC, "ATQ: desc and buffer writeback:");
+	nse_debug_aqm(hw, desc, buf, buf_size);
+
+	/* update the error if time out occurred */
+	if (!cmd_completed && !no_wait) {
+		if (rd32(hw, aqm->rq.len) & NSE_REG_AQM_QLEN_CRIT ||
+		    rd32(hw, aqm->sq.len) & NSE_REG_AQM_QLEN_CRIT) {
+			nse_err(hw, "Critical FW error");
+			status = NSE_ERR_AQ_FW_CRITICAL;
+		} else {
+			nse_err(hw,
+				"Send queue write-back timeout: HEAD=%X, TAIL=%X",
+				rd32(hw, sq->head), rd32(hw, sq->tail));
+			status = NSE_ERR_AQ_TIMEOUT;
+		}
+	}
+
+	return status;
+}
+
+/**
+ * nse_aq_send_cmd - send Admin Queue command
+ * @hw: pointer to the HW struct
+ * @desc: descriptor describing the command
+ * @buf: buffer to use for indirect commands (NULL for direct commands)
+ * @buf_size: size of buffer for indirect commands (0 for direct commands)
+ *
+ * Helper function to send Admin Queue commands.
+ */
+int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
+		    void *buf, u16 buf_size)
+{
+	struct nse_aqm *aq = &hw->adminq;
+	int status;
+
+	nse_aq_sq_lock(aq);
+	status = nse_sq_send_cmd_nolock(hw, aq, desc, buf, buf_size);
+	nse_aq_sq_unlock(aq);
+
+	return status;
+}
+
+/**
+ * nse_aq_xchg_sw_fw_ver
+ * @hw: pointer to the HW struct
+ *
+ * Send cmd: nse_aqc_opc_xchg_sw_fw_ver to FW.
+ * and save FW version in response into hw->fw_ver.
+ */
+static int nse_aq_xchg_sw_fw_ver(struct nse_hw *hw)
+{
+	struct nse_aqc_xchg_sw_fw_ver sw_fw_ver;
+	struct nse_aq_desc desc;
+	int status;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_XCHG_SW_FW_VER);
+
+	memset(&sw_fw_ver, 0, sizeof(sw_fw_ver));
+	sw_fw_ver.sw_ver.major_ver	= DRV_VERSION_MAJOR;
+	sw_fw_ver.sw_ver.minor_ver	= DRV_VERSION_MINOR;
+	sw_fw_ver.sw_ver.mini_ver	= DRV_VERSION_MINI;
+	sw_fw_ver.sw_ver.patch_ver	= DRV_VERSION_PATCH;
+	sw_fw_ver.sw_ver.build_ver	= DRV_VERSION_BUILD;
+	sw_fw_ver.sw_ver.sw_drv_type = cpu_to_le32(NSE_SW_DRV_TYPE_DPDK);
+
+	status = nse_aq_send_cmd(hw, &desc, &sw_fw_ver, sizeof(sw_fw_ver));
+
+	if (!status) {
+		hw->refused_by_fw = !!sw_fw_ver.refused_by_fw;
+		if (hw->refused_by_fw) {
+			status = NSE_ERR_FW_API_VER;
+			nse_err(hw, "FW refuse");
+		} else {
+			memcpy(&hw->fw_ver, &sw_fw_ver.fw_ver, sizeof(hw->fw_ver));
+		}
+	}
+
+	return status;
+}
+
+static int nse_setup_adminq_ring(struct nse_hw *hw)
+{
+	struct nse_aqm *aq = &hw->adminq;
+	int status;
+
+	/* allocate the send queue */
+	status = nse_init_sq(hw, aq);
+	if (status) {
+		nse_err(hw, "FAIL to init send queue");
+		return status;
+	}
+
+	/* allocate the receive queue */
+	status = nse_init_rq(hw, aq);
+	if (status) {
+		nse_err(hw, "FAIL to init receive queue");
+		goto free_sq;
+	}
+
+	return NSE_SUCCESS;
+
+free_sq:
+	nse_shutdown_sq(hw, aq, 0);
+	return status;
+}
+
+static void
+nse_init_adminq_param(struct nse_aqm *aq)
+{
+	/* fields for adminq */
+	aq->num_rq_entries = NSE_ADMINQ_RQ_LEN;
+	aq->num_sq_entries = NSE_ADMINQ_SQ_LEN;
+	aq->rq_buf_size = NSE_AQ_MAX_BUF_LEN;
+	aq->sq_buf_size = NSE_AQ_MAX_BUF_LEN;
+}
+
+static void nse_init_adminq_regs(struct nse_aqm *aq)
+{
+	aq->sq.head = NSE_REG_PMBX_ATQH;
+	aq->sq.tail = NSE_REG_PMBX_ATQT;
+	aq->sq.len = NSE_REG_PMBX_ATQLEN;
+	aq->sq.bah = NSE_REG_PMBX_ATQBAH;
+	aq->sq.bal = NSE_REG_PMBX_ATQBAL;
+	aq->rq.head = NSE_REG_PMBX_ARQH;
+	aq->rq.tail = NSE_REG_PMBX_ARQT;
+	aq->rq.len = NSE_REG_PMBX_ARQLEN;
+	aq->rq.bah = NSE_REG_PMBX_ARQBAH;
+	aq->rq.bal = NSE_REG_PMBX_ARQBAL;
+}
+
+/**
+ * nse_adminq_write_context() - Write Adminq context.
+ * @hw: pointer to the hardware structure
+ * @msix_idx: irq vector which adminq is bound to.
+ * @cause_en: enable adminq as irq cause to irq vector.
+ */
+static void
+nse_adminq_write_context(struct nse_hw *hw, u32 msix_idx, bool cause_en)
+{
+	u32 reg = 0;
+
+	reg = NSE_REG_PMBX_CTL_MSIX_IDX(msix_idx);
+	if (cause_en)
+		reg |= NSE_REG_PMBX_CTL_CAUSE_EN;
+	/*
+	 * We keep all other fields in PMBX_CTL as 0.
+	 */
+	wr32(hw, NSE_REG_PMBX_CTL, reg);
+}
+
+static int nse_setup_adminq(struct nse_hw *hw)
+{
+	u32 delay = nse_time_scale(hw, NSE_AQM_ADMIN_INIT_MSEC_BASE);
+	u32 retry = 0;
+	int status;
+
+	nse_adminq_write_context(hw, 0, false);
+
+	do {
+		status = nse_setup_adminq_ring(hw);
+		if (status) {
+			nse_err(hw, "FAIL to init adminq ring");
+			return status;
+		}
+
+		status = nse_aq_xchg_sw_fw_ver(hw);
+		if (status != NSE_ERR_AQ_FW_CRITICAL)
+			break;
+
+		nse_shutdown_adminq(hw, false);
+		mdelay(delay);
+	} while (retry++ < NSE_AQM_ADMIN_INIT_TIMEOUT);
+
+	return status;
+}
+
+int nse_init_adminq(struct nse_hw *hw)
+{
+	struct nse_aqm *aq = &hw->adminq;
+
+	aq->type = NSE_AQM_ADMIN;
+
+	nse_init_aqm_locks(aq);
+	nse_init_adminq_param(aq);
+	nse_init_adminq_regs(aq);
+
+	return nse_setup_adminq(hw);
+}
diff --git a/drivers/net/nse/nse_aqm.h b/drivers/net/nse/nse_aqm.h
new file mode 100644
index 0000000000..bc901998f1
--- /dev/null
+++ b/drivers/net/nse/nse_aqm.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_AQM_H_
+#define _NSE_AQM_H_
+
+#include "nse_mem.h"
+
+#define NSE_AQM_CMD_TIMEOUT_BASE		200000  /* Count 200000 times */
+#define NSE_AQM_CMD_USEC			10      /* Check every 10 usec */
+#define NSE_AQM_ADMIN_INIT_TIMEOUT		10      /* Count 10 times */
+#define NSE_AQM_ADMIN_INIT_MSEC_BASE		100     /* Check every 100msec */
+
+enum nse_aqm_type {
+	NSE_AQM_UNKNOWN = 0,
+	NSE_AQM_ADMIN,
+	NSE_AQM_UTIL,
+};
+
+struct nse_aqm_ring {
+	void *dma_head;			/* Virtual address to DMA head */
+	struct nse_dma_mem desc;	/* descriptor ring memory */
+	struct nse_dma_mem *bi;		/* buffer info memory */
+	u16 count;
+	u16 buf_size;
+	u16 next_to_use;
+	u16 next_to_clean;
+	u32 head;
+	u32 tail;
+	u32 len;
+	u32 bah;
+	u32 bal;
+};
+
+/* AQM structure */
+struct nse_aqm {
+	enum nse_aqm_type type;
+	struct nse_aqm_ring rq;		/* receive queue */
+	struct nse_aqm_ring sq;		/* send queue */
+	u16 num_rq_entries;		/* receive queue depth */
+	u16 num_sq_entries;		/* send queue depth */
+	u16 rq_buf_size;		/* receive queue buffer size */
+	u16 sq_buf_size;		/* send queue buffer size */
+	int sq_last_status;	/* last status on send queue */
+	struct nse_lock sq_lock;	/* send queue lock */
+	struct nse_lock rq_lock;	/* receive queue lock */
+};
+
+void nse_fill_dflt_aq_desc(struct nse_aq_desc *desc,
+			   u8 opc_category, u8 opc_subcode);
+
+#endif /* _NSE_AQM_H_ */
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
new file mode 100644
index 0000000000..541cf7edc3
--- /dev/null
+++ b/drivers/net/nse/nse_common.c
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_osdep.h"
+#include "nse_status.h"
+#include "nse_type.h"
+#include "nse_logs.h"
+#include "nse_fwmng.h"
+#include "nse_common.h"
+
+/**
+ * nse_init_hw - main hardware initialization routine
+ * @hw: pointer to the hardware structure
+ */
+int nse_init_hw(struct nse_hw *hw)
+{
+	int status;
+
+	PMD_INIT_FUNC_TRACE();
+
+	nse_init_lock(&hw->fwmng_lock);
+	nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
+
+	status = nse_init_adminq(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init Adminq");
+		goto err_shutdown_adminq;
+	}
+
+	return NSE_SUCCESS;
+
+err_shutdown_adminq:
+	nse_shutdown_adminq(hw, true);
+	return status;
+}
+
+void nse_deinit_hw(struct nse_hw *hw)
+{
+	nse_shutdown_adminq(hw, true);
+}
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
new file mode 100644
index 0000000000..0681c7a08e
--- /dev/null
+++ b/drivers/net/nse/nse_common.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_COMMON_H_
+#define _NSE_COMMON_H_
+
+bool nse_check_sq_alive(struct nse_hw *hw, struct nse_aqm_ring *sq);
+int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
+		    void *buf, u16 buf_size);
+int nse_init_adminq(struct nse_hw *hw);
+void nse_shutdown_adminq(struct nse_hw *hw, bool drv_unloading);
+int nse_init_hw(struct nse_hw *hw);
+void nse_deinit_hw(struct nse_hw *hw);
+
+#endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 2544304873..4592d50356 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -7,15 +7,19 @@
 #include <rte_kvargs.h>
 #include <rte_log.h>
 
+#include "nse_osdep.h"
 #include "nse_devids.h"
 #include "nse_type.h"
 #include "nse_logs.h"
+#include "nse_common.h"
 #include "nse_ethdev.h"
 
 #define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
+#define NSE_TIMEOUT_SCALE_ARG		"timeout_scale"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
+	NSE_TIMEOUT_SCALE_ARG,
 	NULL
 };
 
@@ -33,6 +37,29 @@ static const struct rte_pci_id pci_id_nse_map[] = {
 	{ .vendor_id = 0, /* sentinel */ },
 };
 
+static int
+parse_u32_base10(__rte_unused const char *key, const char *value, void *args)
+{
+	uint32_t *num = args;
+	unsigned long tmp;
+	char *tailp;
+
+	if (value == NULL || args == NULL)
+		return -EINVAL;
+
+	errno = 0;
+	tmp = strtoul(value, &tailp, 10);
+	if (*value == '\0' || *tailp != '\0')
+		return -EINVAL;
+
+	if (errno == ERANGE || tmp > UINT32_MAX)
+		return -ERANGE;
+
+	*num = (uint32_t)tmp;
+
+	return 0;
+}
+
 static int
 parse_u64_base16(__rte_unused const char *key, const char *value, void *args)
 {
@@ -71,11 +98,13 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 		void *data;
 	} tbl[] = {
 		{ NSE_HW_DEBUG_MASK_ARG, parse_u64_base16, &hw->debug_mask },
+		{ NSE_TIMEOUT_SCALE_ARG, parse_u32_base10, &hw->devargs.timeout_scale },
 		{ NULL, NULL, NULL }
 	};
 
 	/* give some default values */
 	hw->debug_mask = 0;
+	hw->devargs.timeout_scale = 1;
 
 	if (devargs == NULL)
 		return 0;
@@ -130,6 +159,18 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	if (ret)
 		return ret;
 
+	ret = nse_init_hw(hw);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_hw(), ret=%d", ret);
+		return -EINVAL;
+	}
+
+	PMD_INIT_LOG(INFO, "FW %x.%x.%x.%x",
+		     hw->fw_ver.major_ver,
+		     hw->fw_ver.minor_ver,
+		     hw->fw_ver.mini_ver,
+		     hw->fw_ver.build_ver);
+
 	hw->probe_remove_state = 0;
 
 	return 0;
@@ -151,8 +192,13 @@ nse_pci_probe_first(struct rte_pci_device *pci_dev)
 }
 
 static int
-__nse_dev_close(struct rte_eth_dev *dev __rte_unused)
+__nse_dev_close(struct rte_eth_dev *dev)
 {
+	struct nse_adapter *ad = dev->data->dev_private;
+	struct nse_hw *hw = &ad->hw;
+
+	nse_deinit_hw(hw);
+
 	return 0;
 }
 
@@ -221,6 +267,7 @@ RTE_PMD_REGISTER_PCI_TABLE(net_nse, pci_id_nse_map);
 RTE_PMD_REGISTER_KMOD_DEP(net_nse, "* igb_uio | uio_pci_generic | vfio-pci");
 RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_HW_DEBUG_MASK_ARG "=0xXXXX"
+			      NSE_TIMEOUT_SCALE_ARG "=<N>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_fwmng.c b/drivers/net/nse/nse_fwmng.c
new file mode 100644
index 0000000000..2b942ccd5c
--- /dev/null
+++ b/drivers/net/nse/nse_fwmng.c
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_osdep.h"
+#include "nse_type.h"
+#include "nse_fwmng.h"
+#include "nse_hw_reg.h"
+
+void nse_fwmng_clear_rsp(struct nse_hw *hw, bool fwmng_locked, unsigned int clear_rsp_op)
+{
+	u32 rsp;
+
+	if (!fwmng_locked)
+		nse_acquire_lock(&hw->fwmng_lock);
+
+	if (clear_rsp_op == NSE_FWMNG_CLEAR_RSP_VALID_ONLY) {
+		/* clear NSE_REG_RSP_VLD_M, but keep reset of data */
+		rsp = rd32(hw, NSE_REG_RSP);
+		rsp &= ~(NSE_REG_RSP_VLD_M);
+		wr32(hw, NSE_REG_RSP, rsp);
+	} else if (clear_rsp_op == NSE_FWMNG_CLEAR_RSP_ONLY) {
+		/* clear register: RSP, but keep reset of RSP_BUF[0 - 3] */
+		wr32(hw, NSE_REG_RSP, 0);
+	} else if (clear_rsp_op == NSE_FWMNG_CLEAR_RSP_ALL) {
+		wr32(hw, NSE_REG_RSP, 0);
+		wr32(hw, NSE_REG_RSP_BUF(0), 0);
+		wr32(hw, NSE_REG_RSP_BUF(1), 0);
+		wr32(hw, NSE_REG_RSP_BUF(2), 0);
+		wr32(hw, NSE_REG_RSP_BUF(3), 0);
+	}
+
+	if (!fwmng_locked)
+		nse_release_lock(&hw->fwmng_lock);
+}
diff --git a/drivers/net/nse/nse_fwmng.h b/drivers/net/nse/nse_fwmng.h
new file mode 100644
index 0000000000..2cff1b1e3a
--- /dev/null
+++ b/drivers/net/nse/nse_fwmng.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_FWMNG_H
+#define _NSE_FWMNG_H
+
+#define NSE_FWMNG_CLEAR_RSP_VALID_ONLY		BIT(0)
+#define NSE_FWMNG_CLEAR_RSP_ONLY		BIT(1)
+#define NSE_FWMNG_CLEAR_RSP_ALL			BIT(2)
+
+void nse_fwmng_clear_rsp(struct nse_hw *hw, bool fwmng_locked, u32 clear_rsp_op);
+
+#endif /* _NSE_FWMNG_H */
diff --git a/drivers/net/nse/nse_hw_reg.h b/drivers/net/nse/nse_hw_reg.h
new file mode 100644
index 0000000000..d86074ebf6
--- /dev/null
+++ b/drivers/net/nse/nse_hw_reg.h
@@ -0,0 +1,51 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_HW_REG_H_
+#define _NSE_HW_REG_H_
+
+#define NSE_REG_VALUE_RESET_MAGIC_1		0xDEADBEEF
+#define NSE_REG_VALUE_RESET_MAGIC_2		0xDEADBEAF
+#define NSE_REG_VALUE_RESET_MAGIC_3		0xFFFFFFFF
+
+#define NSE_REG_AQM_BA_MAGIC_DEINIT		0xFEDCBA00
+
+#define NSE_REG_RSP			0x4
+#define NSE_REG_RSP_VLD_M		BIT(31)
+
+#define NSE_REG_ST			0x8
+
+#define NSE_REG_RSP_BUF(_i)		(0x30 + ((_i) * 4))
+
+/***************** PF BAR0 Registers *****************/
+#define NSE_REG_PMBX_ATQBAH		0x700
+#define NSE_REG_PMBX_ATQBAL		0x704
+#define NSE_REG_PMBX_ATQLEN		0x708
+#define NSE_REG_PMBX_ATQH		0x70c
+#define NSE_REG_PMBX_ATQT		0x710
+
+#define NSE_REG_PMBX_ARQBAH		0x714
+#define NSE_REG_PMBX_ARQBAL		0x718
+#define NSE_REG_PMBX_ARQLEN		0x71c
+#define NSE_REG_PMBX_ARQH		0x720
+#define NSE_REG_PMBX_ARQT		0x724
+
+#define NSE_REG_PMBX_CTL		0x728
+#define  NSE_REG_PMBX_CTL_MSIX_IDX(v)	NSE_S((v), 0x3FF, 13)
+#define  NSE_REG_PMBX_CTL_CAUSE_EN	BIT(12)
+
+/* AQM common fields */
+#define NSE_REG_AQM_QLEN_STAT_Q_EN		NSE_S(0, 0x1, 17)
+#define NSE_REG_AQM_QLEN_STAT_Q_PAUSE_N		NSE_S(1, 0x1, 17)
+#define NSE_REG_AQM_QLEN_STAT_BIT_M		NSE_M(0x1, 17)
+#define NSE_REG_AQM_QLEN_EXEC			BIT(16)
+#define NSE_REG_AQM_QLEN_OP_SET			NSE_S(0, 0x1, 15)
+#define NSE_REG_AQM_QLEN_OP_CLEAR		NSE_S(1, 0x1, 15)
+#define NSE_REG_AQM_QLEN_OP_M			NSE_M(0x1, 15)
+#define NSE_REG_AQM_QLEN_Q_PAUSE_N		BIT(14)
+#define NSE_REG_AQM_QLEN_Q_EN			BIT(13)
+#define NSE_REG_AQM_QLEN_CRIT			BIT(12)
+#define NSE_REG_AQM_QLEN_LEN_M			NSE_M(0x3FF, 0)
+#define NSE_REG_AQM_QHEAD_M			NSE_M(0x3FF, 0)
+
+#endif	/* _NSE_HW_REG_H_ */
diff --git a/drivers/net/nse/nse_mem.c b/drivers/net/nse/nse_mem.c
new file mode 100644
index 0000000000..e97ee6b8ee
--- /dev/null
+++ b/drivers/net/nse/nse_mem.c
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <inttypes.h>
+#include <rte_common.h>
+#include <rte_malloc.h>
+#include <rte_memzone.h>
+
+#include "nse_status.h"
+#include "nse_osdep.h"
+#include "nse_logs.h"
+#include "nse_mem.h"
+
+int
+nse_alloc_dma_mem(struct nse_dma_mem *mem, u64 size)
+{
+	static RTE_ATOMIC(uint64_t)nse_dma_memzone_id;
+	const struct rte_memzone *mz = NULL;
+	char z_name[RTE_MEMZONE_NAMESIZE];
+
+	if (!mem)
+		return NSE_ERR_NOMEM;
+
+	snprintf(z_name, sizeof(z_name), "nse_dma_%" PRIu64,
+		rte_atomic_fetch_add_explicit(&nse_dma_memzone_id, 1,
+					      rte_memory_order_relaxed));
+	mz = rte_memzone_reserve_bounded(z_name, size, SOCKET_ID_ANY, 0,
+					 RTE_CACHE_LINE_SIZE, RTE_PGSIZE_2M);
+	if (!mz) {
+		PMD_INIT_LOG(ERR, "FAIL: memzone_reserve_bounded(name=%s, size=%d)",
+			     z_name, (unsigned int)size);
+		return NSE_ERR_NOMEM;
+	}
+
+	mem->size = size;
+	mem->va = mz->addr;
+	mem->pa = mz->iova;
+	mem->zone = (const void *)mz;
+
+	return NSE_SUCCESS;
+}
+
+void
+nse_free_dma_mem(struct nse_dma_mem *mem)
+{
+	rte_memzone_free((const struct rte_memzone *)mem->zone);
+	mem->va = NULL;
+	mem->pa = 0;
+	mem->zone = NULL;
+}
diff --git a/drivers/net/nse/nse_mem.h b/drivers/net/nse/nse_mem.h
new file mode 100644
index 0000000000..2e1b6afd1d
--- /dev/null
+++ b/drivers/net/nse/nse_mem.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_MEM_H_
+#define _NSE_MEM_H_
+
+struct __rte_packed_begin nse_dma_mem {
+	void *va;
+	u64 pa;
+	u32 size;
+	const void *zone;
+} __rte_packed_end;
+
+int nse_alloc_dma_mem(struct nse_dma_mem *mem, u64 size);
+void nse_free_dma_mem(struct nse_dma_mem *mem);
+
+#endif /* _NSE_MEM_H_ */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index b82cd01745..2aa45f34e1 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -8,6 +8,11 @@
 #include <stdint.h>
 #include <stdio.h>
 
+#include <rte_spinlock.h>
+#include <rte_byteorder.h>
+#include <rte_malloc.h>
+#include <rte_io.h>
+
 typedef uint8_t         u8;
 typedef int8_t          s8;
 typedef uint16_t        u16;
@@ -26,4 +31,66 @@ typedef int64_t         s64;
 #define __be32  u32
 #endif
 
+#define cpu_to_le16(o) rte_cpu_to_le_16(o)
+#define cpu_to_le32(s) rte_cpu_to_le_32(s)
+#define cpu_to_be64(h) rte_cpu_to_be_64(h)
+#define le16_to_cpu(a) rte_le_to_cpu_16(a)
+#define le32_to_cpu(c) rte_le_to_cpu_32(c)
+#define le64_to_cpu(k) rte_le_to_cpu_64(k)
+
+static inline uint32_t
+readl(volatile void *addr)
+{
+	return rte_le_to_cpu_32(rte_read32(addr));
+}
+
+static inline void
+writel(uint32_t value, volatile void *addr)
+{
+	rte_write32(rte_cpu_to_le_32(value), addr);
+}
+
+static inline uint64_t
+readq(volatile void *addr)
+{
+	return rte_le_to_cpu_64(rte_read64(addr));
+}
+
+static inline void
+writeq(uint64_t value, volatile void *addr)
+{
+	rte_write64(rte_cpu_to_le_64(value), addr);
+}
+
+#define wr32(a, reg, value)     writel((value), (a)->hw_addr + (reg))
+#define rd32(a, reg)            readl((a)->hw_addr + (reg))
+#define wr64(a, reg, value)     writeq((value), (a)->hw_addr + (reg))
+#define rd64(a, reg)            readq((a)->hw_addr + (reg))
+
+#define nse_flush(a)            rd32((a), NSE_REG_ST)
+
+#define BIT(a)                  (1UL << (a))
+#define BIT_ULL(a)              (1ULL << (a))
+#define HI_DWORD(x)             ((u32)((((x) >> 16) >> 16) & 0xFFFFFFFF))
+#define LO_DWORD(x)             ((u32)((x) & 0xFFFFFFFF))
+#define NSE_M(m, s)             ((m) << (s))
+#define NSE_S(v, m, s)          (((v) & (m)) << (s)) /* value set in the field */
+#define NSE_G(v, m, s)          (((v) >> (s)) & (m)) /* value get from the field */
+
+#define MIN_T(_t, _a, _b)       RTE_MIN_T(_a, _b, _t)
+
+/* SW spinlock */
+struct nse_lock {
+	rte_spinlock_t spinlock;
+};
+
+#define nse_init_lock(sp)       rte_spinlock_init(&(sp)->spinlock)
+#define nse_acquire_lock(sp)    rte_spinlock_lock(&(sp)->spinlock)
+#define nse_release_lock(sp)    rte_spinlock_unlock(&(sp)->spinlock)
+
+#define udelay(x)               rte_delay_us(x)
+#define mdelay(x)               rte_delay_ms(x)
+
+#define nse_calloc(a, b)        rte_calloc(NULL, a, b, 0)
+
 #endif /* _NSE_OSDEP_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 0ea1441a01..6f0abe53c4 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -5,12 +5,24 @@
 #define _NSE_TYPE_H_
 
 #include "nse_osdep.h"
+#include "nse_adminq.h"
+#include "nse_aqm.h"
+
+#define DRV_VERSION_MAJOR	0
+#define DRV_VERSION_MINOR	1
+#define DRV_VERSION_MINI	0
+#define DRV_VERSION_PATCH	0
+#define DRV_VERSION_BUILD	0
 
 enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
 };
 
+struct nse_devargs {
+	u32 timeout_scale;
+};
+
 /* Bus parameters */
 struct nse_bus_info {
 	u16 device;
@@ -23,6 +35,7 @@ struct nse_hw {
 	u8 *hw_addr;
 
 	u64 debug_mask; /* NSE_DBG_XXX */
+	struct nse_devargs devargs;
 
 	/* pci info */
 	u16 device_id;
@@ -32,6 +45,14 @@ struct nse_hw {
 	struct nse_bus_info bus;
 
 	unsigned int probe_remove_state;
+
+	struct nse_lock fwmng_lock; /* for serializing fwmng */
+	struct nse_aqc_xchg_ver_fw_ver fw_ver;
+	bool refused_by_fw;
+
+	bool high_reset_ongoing;
+
+	struct nse_aqm adminq; /* Also use it to acchieve PF mailboxq */
 };
 
 #endif /* _NSE_TYPE_H_ */
-- 
2.51.0


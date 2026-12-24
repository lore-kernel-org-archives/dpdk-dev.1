Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4E7606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:18 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CD95402C4;
	Thu, 24 Dec 2026 03:55:03 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id 8AA584028E
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:00 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080890t26979a07
X-QQ-Originating-IP: Evu8sRbUKp9xEU2FwUJ2XGyaQWUNdll0krn+fRDocl0=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15126091607943428466
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 04/29] net/nse: reset PF and clear PF configuration
Date: Thu, 24 Dec 2026 10:54:07 +0800
Message-Id: <20261224025432.17972-5-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M9+Ll+DaYCIB6YmlyxDomEWhJYLOtVzmU8YUMRNSdImYG+GGNBwqNQYE
 26SVVEcLjf71gvLnYCOO5JYZV8+v2GwxwMbSe2ZfazUMoASvSogIyrSEpfrIWjQTUWZU4L5
 Lrj4mB5ntwfp9RQhooaFVK0BTBiCZxJjyIO1nB2zjdURSXzEj92gZGtmE9aVNsiu+qSNTVh
 qluhjnBvU2O6wWegSbBp42D5CJAEUFG4MLDDwV0mg6d8VrD0jUqkhnzyIhBboQdu6ju9d+a
 JSoV1XUSc1fhpgGx7oR2W9zTt76acN0rql9/wi5VKKdGz4JbMO4BgVYRmivI30sv7YVwQdU
 evpb5BOCL/olyr2bk+ZzyPWy9c+Nk3HdwLChT/91Q5estZbqGnd10l/Wdw4h3F6hJskUyFf
 +iWGVhIvcW4FSgWsnc5AMZr6W8T4YysmSPFEAC5K678XLX1rXJfCPBom3coZsyIFtu3FBXi
 av3xV3mR4JsIhK5RgObjJxtcXZCazpD/nnkC5HwKVy6tKs10iimnE6ZoR5Fta2UrVM05B+k
 9Pkor1WDgZSfBF58FygPIgltAtjUTCwkqxlKi+sKm0Itggm7/cbBVacK3HA+9/yXkOCZjSF
 ZJ63VrDWPsUzhZbkOmqI37pBZZpB9HlrAap9skNr3e2SrYCNnfCjbB5Zj2b3q7AInZWI+XD
 jLYcqisORMm9Oz17oWLau0leEYROF9lzC/T+199fmak+Y+J+aAYGdrN4cSX0iSIq+swjVyX
 QJYfIXWCXpPkgVTWeG05KhL42wggSM6+tjVduxmjsBcn3HpQQ1CX5h0DQMD88EyIQoV43UK
 8SOb67qPG3Cv3GeLWXgxjzIZetDFA4gVPrRbi8CU1U4icPbSXlQDO1Qvqfe/wKmAtdDWmfe
 FNMlpb7Ad9Ugesd/KhQwLs9Vu2nkb4hukiM3FIWmr9GAjZN4Rfpd/9MnGLHL+wm+PAXZYpw
 okmjuuEwXyVTExs/XeJtXb3M/ja24DOE8Bbhs9U54TBIHdsnERlD1Lzx4PJiocZgskOaIaU
 TXFbDqkJ3lfEaYZWzQYo4JcfVa5eY=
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

Add the PF reset flow, and clear the existing configuration of PF to do
the next initialization.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/nse_adminq.h |   1 +
 drivers/net/nse/nse_common.c | 138 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_common.h |  10 +++
 drivers/net/nse/nse_fwmng.c  |  26 +++++++
 drivers/net/nse/nse_fwmng.h  |  28 +++++++
 drivers/net/nse/nse_hw_reg.h |   6 ++
 drivers/net/nse/nse_type.h   |   5 ++
 7 files changed, 214 insertions(+)

diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 818a2fec2f..3bec5c06a4 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -115,6 +115,7 @@ enum nse_adminq_opc_category_basic_subcodes {
 };
 
 enum nse_adminq_opc_category_switch_subcodes {
+	NSE_AQ_OPC_CLEAR_PF_CFG			= 0x5,
 	NSE_AQ_OPC_GET_COUNTER			= 0x24,
 	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
 };
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 541cf7edc3..7408ffacef 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -2,12 +2,138 @@
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
 #include "nse_osdep.h"
+#include "nse_hw_reg.h"
 #include "nse_status.h"
 #include "nse_type.h"
 #include "nse_logs.h"
 #include "nse_fwmng.h"
 #include "nse_common.h"
 
+static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
+{
+	u16 high_reset_wait_timeout, pf_reset_wait_timeout;
+	struct nse_fwmng_cmd_rsp_generic fwmng_rsp;
+	u16 tick = NSE_RESET_WAIT_TICK;
+	int status = NSE_SUCCESS;
+	u32 cnt, reg = 0;
+	u32 rsp_id;
+
+	high_reset_wait_timeout = NSE_HIGH_RESET_WAIT_TIMEOUT_BASE;
+	pf_reset_wait_timeout = NSE_PF_RESET_WAIT_TIMEOUT_BASE;
+
+	wait_flags &= ~(hw->reset_wait_flags_mask);
+
+	if (wait_flags & NSE_RESET_WAIT_FLAG_WAIT_FWMNG)
+		nse_acquire_lock(&hw->fwmng_lock);
+
+	if (wait_flags & NSE_RESET_WAIT_FLAG_WAIT_FWMNG) {
+		memset(&fwmng_rsp, 0, sizeof(fwmng_rsp));
+
+		for (cnt = 0; cnt < high_reset_wait_timeout; cnt++) {
+			mdelay(tick);
+
+			nse_fwmng_read_clear_rsp(hw, &fwmng_rsp, true, 0);
+			rsp_id = NSE_FWMNG_CMD_REQ_RSP_GET_ID(fwmng_rsp.rsp);
+			if (rsp_id == NSE_FWMNG_CMD_HIGH_RESET &&
+			    fwmng_rsp.rsp_buf[2] == 0) {
+				nse_fwmng_clear_rsp(hw, true, NSE_FWMNG_CLEAR_RSP_VALID_ONLY);
+				nse_info(hw,
+					 "fwmng_rsp high_reset DONE, reset_type=%d, wait_times=%d",
+					 fwmng_rsp.rsp_buf[0], cnt);
+				break;
+			}
+		}
+
+		if (cnt == high_reset_wait_timeout) {
+			status = NSE_ERR_RST_FAILED;
+			nse_err(hw, "wait for fwmng_rsp high_reset DONE timeout");
+			goto out;
+		}
+	}
+
+	if (wait_flags & NSE_RESET_WAIT_FLAG_WAIT_FRTRIG) {
+		for (cnt = 0; cnt < pf_reset_wait_timeout; cnt++) {
+			/* underlying-FW/HW-cleanup done, FW clear this bit */
+			reg = rd32(hw, NSE_REG_CTL);
+			if (!(reg & NSE_REG_CTL_FRTRIG_STATUS)) {
+				nse_info(hw,
+					 "PF FRTRIG cleared by underlying-cleanup, wait_times=%d",
+					 cnt);
+				break;
+			}
+
+			mdelay(tick);
+		}
+
+		if (cnt == pf_reset_wait_timeout) {
+			status = NSE_ERR_RST_FAILED;
+			nse_err(hw, "wait for PF FRTRIG cleared timeout");
+			goto out;
+		}
+	}
+
+	if (wait_flags & NSE_RESET_WAIT_FLAG_WAIT_ST_MNG) {
+		for (cnt = 0; cnt < high_reset_wait_timeout; cnt++) {
+			reg = rd32(hw, NSE_REG_ST);
+			if ((reg & NSE_REG_ST_MNG_INIT_DN) &&
+			    !(reg & NSE_REG_ST_MNG_INIT_FAIL)) {
+				nse_info(hw,
+					 "ST->mng_init status OK, wait_times=%d",
+					 cnt);
+				break;
+			}
+
+			mdelay(tick);
+		}
+
+		if (cnt == high_reset_wait_timeout) {
+			status = NSE_ERR_RST_FAILED;
+			nse_info(hw,
+				 "wait for ST->mng_init status OK timeout, reg_ST=0x%X",
+				 reg);
+			goto out;
+		}
+	}
+
+out:
+	if (wait_flags & NSE_RESET_WAIT_FLAG_WAIT_FWMNG)
+		nse_release_lock(&hw->fwmng_lock);
+
+	hw->reset_wait_flags_mask = 0;
+
+	return status;
+}
+
+static int nse_pf_reset(struct nse_hw *hw)
+{
+	u16 reset_wait_flags;
+	u32 reg;
+
+	PMD_INIT_FUNC_TRACE();
+
+	reg = rd32(hw, NSE_REG_CTL);
+	if (reg & NSE_REG_CTL_FRTRIG_STATUS) {
+		nse_info(hw, "FRTRIG already set (high_reset?), wait for clear");
+	} else {
+		nse_info(hw, "write FRTRIG to trigger");
+		wr32(hw, NSE_REG_CTL, NSE_REG_CTL_SET_FRTRIG);
+	}
+
+	reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FRTRIG | NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+
+	return nse_reset_wait_complete(hw, reset_wait_flags);
+}
+
+static int
+nse_clear_pf_cfg(struct nse_hw *hw)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_CLEAR_PF_CFG);
+
+	return nse_aq_send_cmd(hw, &desc, NULL, 0);
+}
+
 /**
  * nse_init_hw - main hardware initialization routine
  * @hw: pointer to the hardware structure
@@ -21,12 +147,24 @@ int nse_init_hw(struct nse_hw *hw)
 	nse_init_lock(&hw->fwmng_lock);
 	nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
 
+	status = nse_pf_reset(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to reset PF");
+		return status;
+	}
+
 	status = nse_init_adminq(hw);
 	if (status) {
 		nse_err_s(hw, status, "FAIL to init Adminq");
 		goto err_shutdown_adminq;
 	}
 
+	status = nse_clear_pf_cfg(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to clear pf cfg");
+		goto err_shutdown_adminq;
+	}
+
 	return NSE_SUCCESS;
 
 err_shutdown_adminq:
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 0681c7a08e..0afde2ce45 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -4,6 +4,16 @@
 #ifndef _NSE_COMMON_H_
 #define _NSE_COMMON_H_
 
+#define NSE_RESET_WAIT_FLAG_WAIT_FRTRIG		BIT(0)
+/*
+ * WAIT_FWMNG is meaningful for high reset only. Waiting for it after any
+ * other reset type may hang the software, so set this flag only when the
+ * reset is known to be a high reset.
+ */
+#define NSE_RESET_WAIT_FLAG_WAIT_FWMNG		BIT(1)
+#define NSE_RESET_WAIT_FLAG_WAIT_ST_MNG		BIT(2)
+#define NSE_RESET_WAIT_FLAG_WAIT_ST_PEC		BIT(3)
+
 bool nse_check_sq_alive(struct nse_hw *hw, struct nse_aqm_ring *sq);
 int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
 		    void *buf, u16 buf_size);
diff --git a/drivers/net/nse/nse_fwmng.c b/drivers/net/nse/nse_fwmng.c
index 2b942ccd5c..490d0946c9 100644
--- a/drivers/net/nse/nse_fwmng.c
+++ b/drivers/net/nse/nse_fwmng.c
@@ -32,3 +32,29 @@ void nse_fwmng_clear_rsp(struct nse_hw *hw, bool fwmng_locked, unsigned int clea
 	if (!fwmng_locked)
 		nse_release_lock(&hw->fwmng_lock);
 }
+
+void nse_fwmng_read_clear_rsp(struct nse_hw *hw,
+			      nse_fwmng_cmd_rsq_generic_t *cmd_rsp,
+			      bool fwmng_locked,
+			      unsigned int clear_rsp_op)
+{
+	if (!fwmng_locked)
+		nse_acquire_lock(&hw->fwmng_lock);
+
+	cmd_rsp->rsp = rd32(hw, NSE_REG_RSP);
+	cmd_rsp->rsp_buf[0] = rd32(hw, NSE_REG_RSP_BUF(0));
+	cmd_rsp->rsp_buf[1] = rd32(hw, NSE_REG_RSP_BUF(1));
+	cmd_rsp->rsp_buf[2] = rd32(hw, NSE_REG_RSP_BUF(2));
+	cmd_rsp->rsp_buf[3] = rd32(hw, NSE_REG_RSP_BUF(3));
+
+	rte_mb();
+
+	/* if at this moment, a rsp is coming, then there is nothing we can do */
+	if (clear_rsp_op)
+		nse_fwmng_clear_rsp(hw, true, clear_rsp_op);
+
+	nse_flush(hw);
+
+	if (!fwmng_locked)
+		nse_release_lock(&hw->fwmng_lock);
+}
diff --git a/drivers/net/nse/nse_fwmng.h b/drivers/net/nse/nse_fwmng.h
index 2cff1b1e3a..77b0b05379 100644
--- a/drivers/net/nse/nse_fwmng.h
+++ b/drivers/net/nse/nse_fwmng.h
@@ -4,10 +4,38 @@
 #ifndef _NSE_FWMNG_H
 #define _NSE_FWMNG_H
 
+#define NSE_FWMNG_CMD_CODE(category, subcode) (((category) << 4) | (subcode))
+#define NSE_FWMNG_CMD_REQ_RSP_GET_ID(reg)	((reg) & 0x7F) /* 7 bits [0:6] */
+
+enum nse_fwmng_cmd_category {
+	NSE_FWMNG_CMD_CATEGORY_RESET			= 0x4,
+	NSE_FWMNG_CMD_CATEGORY_MAX			= 0x7,
+};
+
+enum nse_fwmng_cmd_category_high_reset_subcodes {
+	NSE_FWMNG_CMD_HIGH_RESET			= 0x0,
+	NSE_FWMNG_CMD_AQM_ERROR				= 0x2,
+};
+
+#define NSE_FWMNG_CMD_HIGH_RESET \
+	NSE_FWMNG_CMD_CODE(NSE_FWMNG_CMD_CATEGORY_RESET, NSE_FWMNG_CMD_HIGH_RESET)
+
+struct nse_fwmng_cmd_rsp_generic {
+	u32 rsp;
+	u32 rsp_buf[4];
+};
+
+typedef struct nse_fwmng_cmd_req_generic nse_fwmng_cmd_req_generic_t;
+typedef struct nse_fwmng_cmd_rsp_generic nse_fwmng_cmd_rsq_generic_t;
+
 #define NSE_FWMNG_CLEAR_RSP_VALID_ONLY		BIT(0)
 #define NSE_FWMNG_CLEAR_RSP_ONLY		BIT(1)
 #define NSE_FWMNG_CLEAR_RSP_ALL			BIT(2)
 
 void nse_fwmng_clear_rsp(struct nse_hw *hw, bool fwmng_locked, u32 clear_rsp_op);
+void nse_fwmng_read_clear_rsp(struct nse_hw *hw,
+			      nse_fwmng_cmd_rsq_generic_t *cmd_rsp,
+			      bool fwmng_locked,
+			      unsigned int clear_rsp_op);
 
 #endif /* _NSE_FWMNG_H */
diff --git a/drivers/net/nse/nse_hw_reg.h b/drivers/net/nse/nse_hw_reg.h
index d86074ebf6..48ef04a18d 100644
--- a/drivers/net/nse/nse_hw_reg.h
+++ b/drivers/net/nse/nse_hw_reg.h
@@ -14,6 +14,12 @@
 #define NSE_REG_RSP_VLD_M		BIT(31)
 
 #define NSE_REG_ST			0x8
+#define NSE_REG_ST_MNG_INIT_DN		BIT(29)
+#define NSE_REG_ST_MNG_INIT_FAIL	BIT(25)
+
+#define NSE_REG_CTL			0xc
+#define NSE_REG_CTL_SET_FRTRIG		BIT(8)
+#define NSE_REG_CTL_FRTRIG_STATUS	BIT(0)
 
 #define NSE_REG_RSP_BUF(_i)		(0x30 + ((_i) * 4))
 
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 6f0abe53c4..eea0c67444 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -14,6 +14,10 @@
 #define DRV_VERSION_PATCH	0
 #define DRV_VERSION_BUILD	0
 
+#define NSE_HIGH_RESET_WAIT_TIMEOUT_BASE	2000	/* 2000 x 10 ms = 20 s */
+#define NSE_PF_RESET_WAIT_TIMEOUT_BASE		1000	/* 1000 x 10 ms = 10 s */
+#define NSE_RESET_WAIT_TICK			10	/* ms */
+
 enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
@@ -51,6 +55,7 @@ struct nse_hw {
 	bool refused_by_fw;
 
 	bool high_reset_ongoing;
+	u16 reset_wait_flags_mask;
 
 	struct nse_aqm adminq; /* Also use it to acchieve PF mailboxq */
 };
-- 
2.51.0


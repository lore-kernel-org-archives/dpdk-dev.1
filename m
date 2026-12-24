Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F1E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:35 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CD8FA402CC;
	Thu, 24 Dec 2026 03:55:06 +0100 (CET)
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
 by mails.dpdk.org (Postfix) with ESMTPS id 42216402C3
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:02 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080895t704b6343
X-QQ-Originating-IP: fzVIrl5B3CqxzuMpQsITj6X6Z/gi7XBEpdvTFzQy/Ng=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6972768715365204125
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 06/29] net/nse: add LMAC/PHY initialization
Date: Thu, 24 Dec 2026 10:54:09 +0800
Message-Id: <20261224025432.17972-7-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OKpEC/bXOl3KfpSCXUhM2t8Z+ATLE3C6fhpQDvUm7t1253Dqha54l6Fq
 Sk0vwsyHbJAtyOMOPIJd4UnpkCvFg2Gnyxtjs0XfryteuUXKivEOt9+eKGVdo0yd9BmQDxn
 kLm4eV9uOmC6bSyjjlu2DBFaGUZPc3y0EBwo0ldrM8sVlrQAluDFXIVQPLp6Hv2L0N8LlPf
 kf0DITn3awJVt8YoAyL0MnsE0IdR06ji1LgUk7D1d3X8598LquGbICHQLYm9I1G3McSZgbP
 6vYAqabXN5d6KM7HRt/N/Qq/ewI22NhX2LAHLP1aEyO3axrozvtkMQxA9PhM47VxA1ZeJT7
 Rdbeou4qqmtDnwWtXzHvRlCpPrd+JSKwa3IRWIy/Lfqo02yFrkBSSavZTvFLNU8H0kv5kuc
 EKVykGvZvHuAbEvOitbgKolkGU1zUL9G2ZOo690sD/70BqK/bAjOLVngVY6Y8kNoxAO2dCL
 rxq6IqGTrnCligCJ31ocz3YFLprrJ7TvSb0+cWMo4V7MunNp4OylshSqN4erUpSD/Ni6alD
 rxX/NU5jTL989DfHgLAHMLkZ+Ii6OP/wXaubtGwjvSO1dy7VLCYCoD9TeX/aMK7LYFRyjIh
 bNYQvxCfL2hL+fYwCxznNzNgutZND6fzbNKWRphtjZoa1DlldbDYEMgBCocXxI99Pc8Jvdf
 HSYDKPlr17269xlzJIMRDLoe1Ta1PqTyo/y+0PEtR53VIO8b8lcxQMAZJiLPUHte9LAQkGC
 BZbNGXJyi+8abH/sCxUKLsi57Fnj9bGhVB50ccpkac6Dh/ayRcs9gV/+HVMhdnnUIddWJww
 6yqeukrUtNIbfBCv9yr26qtYdZLOJMW1wr18gI7nxEwo7MD+biU2IvMyPtmlWef2FfUnVf+
 xzZea969itISDpIeQ4TM5Exsl28aTlPesF0QTcKKK8Fo8VCcXEMXjbT1sggOJBuOZc8stNj
 TK3+nv1mpks38HzNJbTM/jlVMCs0Z9uC4bVVeukoONsqvkgCaPl1jWlSdfdvM6fdnPwATsR
 6zQrBL81eRY0r09OqdWkk/wtjz7eB+9kOor9oiaQvw1F0Me5fQVgjZ9P1PzZ8NlEWaLF0fe
 g==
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the link layer and physical layer to the driver and bring them
into a known state during probe.

The LMAC basic configuration is carried by a new AdminQ command, it can
be can be answered with a busy or try-again status, so nse_aq_send_cmd()
retries them.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst        |  16 ++
 drivers/net/nse/meson.build    |   1 +
 drivers/net/nse/nse_adminq.h   |  96 +++++++
 drivers/net/nse/nse_aqm.c      | 110 +++++++-
 drivers/net/nse/nse_aqm.h      |   4 +
 drivers/net/nse/nse_common.c   |  26 ++
 drivers/net/nse/nse_common.h   |   5 +
 drivers/net/nse/nse_ethdev.c   |  18 ++
 drivers/net/nse/nse_lmac_phy.c | 449 +++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lmac_phy.h | 444 ++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_logs.h     |   7 +
 drivers/net/nse/nse_type.h     |  17 ++
 12 files changed, 1192 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/nse/nse_lmac_phy.c
 create mode 100644 drivers/net/nse/nse_lmac_phy.h

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 5a48c5652b..5bdd6375df 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -45,3 +45,19 @@ be passed as part of EAL arguments. For example,
 - ``timeout_scale`` (default **1**)
 
   Multiplier applied to AdminQ command and reset wait timeouts.
+
+- ``loopback_mode`` (default **0**)
+
+  Select loopback mode for link testing: ``0`` disables loopback,
+  ``1`` selects switch loopback, ``2`` selects LMAC loopback and
+  ``3`` is reserved for PHY loopback.
+
+- ``req_fec`` (default **1**)
+
+  Requested Forward Error Correction mode: ``0`` disables FEC,
+  ``1`` selects automatic FEC, ``2`` selects RS-FEC and ``3`` selects
+  BASE-R FEC.
+
+- ``force_ephy_ftype`` (default **0**)
+
+  Force the EPHY FTYPE mode.
diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 5ab2eb5286..477eff6eab 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -9,6 +9,7 @@ sources = files(
         'nse_fwmng.c',
         'nse_hw_conf.c',
         'nse_fw_conf.c',
+        'nse_lmac_phy.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index ae20ebe665..6118046bf1 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -51,6 +51,23 @@ struct __rte_packed_begin nse_aq_desc {
 /* nse_aq_desc.mailbox_id */
 #define NSE_AQ_MBOX_ID_FW	0x1FF	/* special ID, indicates, PF to FW */
 
+struct __rte_packed_begin nse_aqc_generic_common_hdr {
+	u8 magic;
+	u8 pad_0[3];
+	u8 pcore_id;
+	u8 pcore_pf_id;
+	u8 dma_id;
+	u8 dma_pf_id;
+	u8 chan_id;
+	u8 chan_pf_id;
+	u8 lan_id;
+	u8 pad_1[1];
+	__le16 vsi_abs_id;
+	__le16 vsp_abs_id;
+} __rte_packed_end;
+
+typedef struct nse_aqc_generic_common_hdr nse_aqc_generic_common_hdr_t;
+
 /*
  * Definitions for sw_type (but FW may not care):
  */
@@ -139,6 +156,73 @@ struct __rte_packed_begin nse_aqc_discover_func_caps {
 	((NSE_AQ_MAX_BUF_LEN - sizeof(__le32)) / \
 	 sizeof(struct nse_aqc_discover_cap_elem))
 
+struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg_type1 {
+	nse_aqc_generic_common_hdr_t hdr;
+	u8 rw;
+	u8 pad[3];
+	__le32 flags;
+	__le32 lmac_tx_cfg;
+	__le32 lmac_rx_cfg;
+	__le32 lmac_pkt_filter;
+	__le32 lmac_wd_timeout;
+} __rte_packed_end;
+
+#define LMAC_TYPE1_BASIC_CFG_FLAG_TX_CFG	BIT(0)
+#define LMAC_TYPE1_BASIC_CFG_FLAG_RX_CFG	BIT(1)
+#define LMAC_TYPE1_BASIC_CFG_FLAG_PKT_FILTER	BIT(2)
+#define LMAC_TYPE1_BASIC_CFG_FLAG_WD_TIMEOUT	BIT(3)
+#define LMAC_TYPE1_BASIC_CFG_FLAGS_ALL		(LMAC_TYPE1_BASIC_CFG_FLAG_TX_CFG | \
+						 LMAC_TYPE1_BASIC_CFG_FLAG_RX_CFG | \
+						 LMAC_TYPE1_BASIC_CFG_FLAG_PKT_FILTER | \
+						 LMAC_TYPE1_BASIC_CFG_FLAG_WD_TIMEOUT)
+
+#define LMAC_TYPE1_TX_CFG_CS			BIT(31)
+/* here SS[30:28] = SS_2[30] + SS[29:28] in databook */
+#define LMAC_TYPE1_TX_CFG_SS_M			NSE_M(0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS(v)			NSE_G((v), 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_40G		NSE_S(0x0, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_25G		NSE_S(0x1, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_50G		NSE_S(0x2, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_100G		NSE_S(0x3, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_10G		NSE_S(0x4, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_5G			NSE_S(0x5, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_2_5_G		NSE_S(0x6, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_1_G		NSE_S(0x7, 0x7, 28)
+#define LMAC_TYPE1_TX_CFG_SS_3_M		BIT(27)
+#define LMAC_TYPE1_TX_CFG_SARC_M		NSE_M(0x7, 20)
+#define LMAC_TYPE1_TX_CFG_JD			BIT(16)
+#define LMAC_TYPE1_TX_CFG_IFP			BIT(11)
+#define LMAC_TYPE1_TX_CFG_TE			BIT(0)
+
+#define LMAC_TYPE1_RX_CFG_LM			BIT(10)
+#define LMAC_TYPE1_RX_CFG_JE			BIT(8)
+#define LMAC_TYPE1_RX_CFG_WD			BIT(7)
+#define LMAC_TYPE1_RX_CFG_GPSLCE		BIT(6)
+#define LMAC_TYPE1_RX_CFG_DCRCC			BIT(3)
+#define LMAC_TYPE1_RX_CFG_CST			BIT(2)
+#define LMAC_TYPE1_RX_CFG_ACS			BIT(1)
+#define LMAC_TYPE1_RX_CFG_RE			BIT(0)
+
+#define LMAC_TYPE1_PKT_FLT_PCF_FWD_NONE		NSE_S(0, 0x3, 6)
+#define LMAC_TYPE1_PKT_FLT_PCF_FWD_ALL_BUT_FC	NSE_S(1, 0x3, 6)
+#define LMAC_TYPE1_PKT_FLT_PCF_FWD_ALL		NSE_S(2, 0x3, 6)
+#define LMAC_TYPE1_PKT_FLT_PCF_FWD_PASS_AF	NSE_S(3, 0x3, 6)
+#define LMAC_TYPE1_PKT_FLT_PM			BIT(4)
+#define LMAC_TYPE1_PKT_FLT_PR			BIT(0)
+
+/* struct for cmd: NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG */
+struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
+	union {
+		struct __rte_packed_begin {
+			nse_aqc_generic_common_hdr_t hdr;
+			u8 rw;
+			u8 pad[3];
+		} __rte_packed_end;
+
+		struct nse_aqc_lmac_get_set_basic_cfg_type1 cfg_type1;
+	};
+} __rte_packed_end;
+
 enum nse_adminq_opc_category {
 	NSE_AQ_OPC_CATEGORY_BASIC	= 0x0,
 	NSE_AQ_OPC_CATEGORY_MISC	= 0x1,
@@ -168,4 +252,16 @@ enum nse_adminq_opc_category_switch_subcodes {
 	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
 };
 
+enum nse_adminq_opc_category_lmac_phy_subcodes {
+	NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG		= 0x0,
+	NSE_AQ_OPC_CATEGORY_LMAC_PHY_MAX,
+};
+
+#define NSE_SQ_CMD_RETRY_INTERVAL_US_MAX	100000	/* 100 ms */
+#define NSE_SQ_CMD_RETRY_INTERVAL_US_DFLT	10000	/* 10 ms */
+#define NSE_SQ_CMD_RETRY_INTERVAL_US_MIN	1000	/* 1ms */
+#define NSE_SQ_CMD_RETRY_TIMES_MAX		12
+#define NSE_SQ_CMD_RETRY_TIMES_DFLT		5
+#define NSE_SQ_CMD_RETRY_TIMES_MIN		3
+
 #endif /* _NSE_ADMINQ_H */
diff --git a/drivers/net/nse/nse_aqm.c b/drivers/net/nse/nse_aqm.c
index 679d26523f..7fa213423e 100644
--- a/drivers/net/nse/nse_aqm.c
+++ b/drivers/net/nse/nse_aqm.c
@@ -396,8 +396,18 @@ static int nse_init_sq(struct nse_hw *hw, struct nse_aqm *aqm)
 	aqm->sq.count = aqm->num_sq_entries;
 	aqm->sq.buf_size = aqm->sq_buf_size;
 
+	aqm->sq_retry_buf_cpy = rte_zmalloc(NULL, aqm->sq_buf_size, 0);
+	if (!aqm->sq_retry_buf_cpy) {
+		status = NSE_ERR_NOMEM;
+		goto unlock;
+	}
+
 	status = nse_init_aqm_ring(hw, &aqm->sq, false);
 unlock:
+	if (status && aqm->sq_retry_buf_cpy) {
+		rte_free(aqm->sq_retry_buf_cpy);
+		aqm->sq_retry_buf_cpy = NULL;
+	}
 	nse_aq_sq_unlock(aqm);
 	return status;
 }
@@ -496,6 +506,10 @@ nse_shutdown_sq(struct nse_hw *hw, struct nse_aqm *aqm, bool wait_fw_shutdown)
 	wr32(hw, sq->bal, NSE_REG_AQM_BA_MAGIC_DEINIT);
 	wr32(hw, sq->bah, NSE_REG_AQM_BA_MAGIC_DEINIT);
 
+	if (aqm->sq_retry_buf_cpy) {
+		rte_free(aqm->sq_retry_buf_cpy);
+		aqm->sq_retry_buf_cpy = NULL;
+	}
 	nse_aq_sq_unlock(aqm);
 }
 
@@ -561,6 +575,23 @@ void nse_fill_dflt_aq_desc(struct nse_aq_desc *desc,
 	desc->mailbox_id = cpu_to_le16(NSE_AQ_MBOX_ID_FW);
 }
 
+void nse_fill_dflt_aq_common_hdr(struct nse_hw *hw,
+				 struct nse_aqc_generic_common_hdr *hdr,
+				 u16 vsi_abs_id)
+{
+	memset(hdr, 0, sizeof(*hdr));
+
+	hdr->magic = 0x88;
+	hdr->pcore_id = hw->pcore_id;
+	hdr->pcore_pf_id = hw->pcore_pf_id;
+	hdr->dma_id = hw->dma_id;
+	hdr->dma_pf_id = hw->dma_pf_id;
+	hdr->chan_id = hw->chan_id;
+	hdr->chan_pf_id = hw->chan_pf_id;
+	hdr->lan_id = hw->lan_id;
+	hdr->vsi_abs_id = cpu_to_le16(vsi_abs_id);
+}
+
 static bool
 nse_sq_cmd_is_no_wait(u8 opc_category, u8 opc_subcode)
 {
@@ -651,6 +682,29 @@ static void nse_debug_aqm(struct nse_hw *hw, struct nse_aq_desc *desc,
 	}
 }
 
+static bool
+nse_sq_cmd_is_need_retry(u8 opc_category, u8 opc_subcode,
+			 u32 *retry_times, u32 *retry_interval_us)
+{
+	bool ret = false;
+
+	*retry_times = NSE_SQ_CMD_RETRY_TIMES_DFLT;
+	*retry_interval_us = NSE_SQ_CMD_RETRY_INTERVAL_US_DFLT;
+
+	if (opc_category == NSE_AQ_OPC_CATEGORY_LMAC_PHY) {
+		switch (opc_subcode) {
+		case NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG:
+			ret = true;
+			*retry_times = NSE_SQ_CMD_RETRY_TIMES_MAX;
+			break;
+		default:
+			break;
+		}
+	}
+
+	return ret;
+}
+
 static int
 nse_sq_send_cmd_nolock(struct nse_hw *hw, struct nse_aqm *aqm,
 		       struct nse_aq_desc *desc, void *buf, u16 buf_size)
@@ -844,13 +898,67 @@ nse_sq_send_cmd_nolock(struct nse_hw *hw, struct nse_aqm *aqm,
 int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
 		    void *buf, u16 buf_size)
 {
+	u32 retry_times = 0, retry_interval_us = 0;
 	struct nse_aqm *aq = &hw->adminq;
+	bool need_retry = false;
+	u32 idx = 0;
 	int status;
 
+	need_retry = nse_sq_cmd_is_need_retry(desc->opc_category,
+					      desc->opc_subcode,
+					      &retry_times,
+					      &retry_interval_us);
+
+	retry_times *= hw->devargs.timeout_scale;
+	if (retry_times < NSE_SQ_CMD_RETRY_TIMES_MIN)
+		retry_times = NSE_SQ_CMD_RETRY_TIMES_MIN;
+
+	retry_interval_us *= hw->devargs.timeout_scale;
+	if (retry_interval_us < NSE_SQ_CMD_RETRY_INTERVAL_US_MIN)
+		retry_interval_us = NSE_SQ_CMD_RETRY_INTERVAL_US_MIN;
+
 	nse_aq_sq_lock(aq);
-	status = nse_sq_send_cmd_nolock(hw, aq, desc, buf, buf_size);
+
+	if (need_retry) {
+		if (buf && (!aq->sq_retry_buf_cpy ||
+			    buf_size > aq->sq_buf_size)) {
+			/* cannot snapshot the buffer faithfully */
+			need_retry = false;
+		} else {
+			memcpy(&aq->sq_retry_desc_cpy, desc, sizeof(*desc));
+			if (buf)
+				memcpy(aq->sq_retry_buf_cpy, buf, buf_size);
+		}
+	}
+
+	do {
+		status = nse_sq_send_cmd_nolock(hw, aq, desc, buf, buf_size);
+
+		if (!(need_retry &&
+		      !(status == NSE_SUCCESS ||
+			status == NSE_ERR_HIGH_RST_ON) &&
+		      (aq->sq_last_status == NSE_AQ_RC_EAGAIN ||
+		       aq->sq_last_status == NSE_AQ_RC_EBUSY)))
+			break;
+
+		memcpy(desc, &aq->sq_retry_desc_cpy, sizeof(*desc));
+		if (buf)
+			memcpy(buf, aq->sq_retry_buf_cpy, buf_size);
+
+		nse_debug(hw, NSE_DBG_AQM_MSG,
+			  "Retry %d time to send adminq cmd(0x%x, 0x%x)",
+			  idx + 1, desc->opc_category, desc->opc_subcode);
+
+		udelay(retry_interval_us);
+	} while (++idx < retry_times);
+
 	nse_aq_sq_unlock(aq);
 
+	if (status)
+		nse_debug(hw, NSE_DBG_AQM_ERR,
+			  "[%s]FAIL: opcode=0x%04X, status=%d, sq_last_status=%d",
+			  __func__, le16_to_cpu(desc->opcode), status,
+			  aq->sq_last_status);
 	return status;
 }
 
diff --git a/drivers/net/nse/nse_aqm.h b/drivers/net/nse/nse_aqm.h
index bc901998f1..aac24d72ec 100644
--- a/drivers/net/nse/nse_aqm.h
+++ b/drivers/net/nse/nse_aqm.h
@@ -4,6 +4,8 @@
 #ifndef _NSE_AQM_H_
 #define _NSE_AQM_H_
 
+#include "nse_osdep.h"
+#include "nse_adminq.h"
 #include "nse_mem.h"
 
 #define NSE_AQM_CMD_TIMEOUT_BASE		200000  /* Count 200000 times */
@@ -42,6 +44,8 @@ struct nse_aqm {
 	u16 rq_buf_size;		/* receive queue buffer size */
 	u16 sq_buf_size;		/* send queue buffer size */
 	int sq_last_status;	/* last status on send queue */
+	struct nse_aq_desc sq_retry_desc_cpy;
+	u8 *sq_retry_buf_cpy;
 	struct nse_lock sq_lock;	/* send queue lock */
 	struct nse_lock rq_lock;	/* receive queue lock */
 };
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index e16ac639be..cb9c4b2b6a 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -465,8 +465,29 @@ int nse_init_hw(struct nse_hw *hw)
 		goto err_shutdown_adminq;
 	}
 
+	hw->port_info = (struct nse_port_info *)
+			rte_zmalloc(NULL, sizeof(*hw->port_info), 0);
+	if (!hw->port_info) {
+		status = NSE_ERR_NOMEM;
+		nse_err_s(hw, status, "FAIL to alloc hw->port_info");
+		goto err_shutdown_adminq;
+	}
+
+	/* set the back pointer to HW */
+	hw->port_info->hw = hw;
+
+	status = nse_lmac_phy_init_early(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init lmac phy");
+		goto err_free_port_info;
+	}
+
 	return NSE_SUCCESS;
 
+err_free_port_info:
+	if (hw->port_info)
+		rte_free(hw->port_info);
+	hw->port_info = NULL;
 err_shutdown_adminq:
 	nse_shutdown_adminq(hw, true);
 	return status;
@@ -474,5 +495,10 @@ int nse_init_hw(struct nse_hw *hw)
 
 void nse_deinit_hw(struct nse_hw *hw)
 {
+	if (hw->port_info) {
+		rte_free(hw->port_info);
+		hw->port_info = NULL;
+	}
+
 	nse_shutdown_adminq(hw, true);
 }
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 536825a6d4..f71650fef0 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -14,6 +14,9 @@
 #define NSE_RESET_WAIT_FLAG_WAIT_ST_MNG		BIT(2)
 #define NSE_RESET_WAIT_FLAG_WAIT_ST_PEC		BIT(3)
 
+void nse_fill_dflt_aq_common_hdr(struct nse_hw *hw,
+				 struct nse_aqc_generic_common_hdr *hdr,
+				 u16 vsi_abs_id);
 bool nse_check_sq_alive(struct nse_hw *hw, struct nse_aqm_ring *sq);
 int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
 		    void *buf, u16 buf_size);
@@ -27,4 +30,6 @@ int nse_init_hw_conf(struct nse_hw *hw);
 bool nse_is_fw_fea_set(struct nse_hw *hw, unsigned int f);
 int nse_init_fw_conf(struct nse_hw *hw);
 
+int nse_lmac_phy_init_early(struct nse_hw *hw);
+
 #endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 4592d50356..3d7651bde8 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -16,10 +16,16 @@
 
 #define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
 #define NSE_TIMEOUT_SCALE_ARG		"timeout_scale"
+#define NSE_LOOPBACK_MODE_ARG		"loopback_mode"
+#define NSE_LMAC_PHY_REQ_FEC_ARG	"req_fec"
+#define NSE_LMAC_PHY_FORCE_EPHY_FTYPE	"force_ephy_ftype"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
 	NSE_TIMEOUT_SCALE_ARG,
+	NSE_LOOPBACK_MODE_ARG,
+	NSE_LMAC_PHY_REQ_FEC_ARG,
+	NSE_LMAC_PHY_FORCE_EPHY_FTYPE,
 	NULL
 };
 
@@ -99,12 +105,18 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	} tbl[] = {
 		{ NSE_HW_DEBUG_MASK_ARG, parse_u64_base16, &hw->debug_mask },
 		{ NSE_TIMEOUT_SCALE_ARG, parse_u32_base10, &hw->devargs.timeout_scale },
+		{ NSE_LOOPBACK_MODE_ARG, parse_u32_base10, &hw->devargs.loopback_mode },
+		{ NSE_LMAC_PHY_REQ_FEC_ARG, parse_u32_base10, &hw->devargs.req_fec_from_user },
+		{ NSE_LMAC_PHY_FORCE_EPHY_FTYPE, parse_u32_base10, &hw->devargs.force_ephy_ftype },
 		{ NULL, NULL, NULL }
 	};
 
 	/* give some default values */
 	hw->debug_mask = 0;
 	hw->devargs.timeout_scale = 1;
+	hw->devargs.loopback_mode = 0;
+	hw->devargs.req_fec_from_user = 1;
+	hw->devargs.force_ephy_ftype = 0;
 
 	if (devargs == NULL)
 		return 0;
@@ -159,6 +171,9 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	if (ret)
 		return ret;
 
+	if (dev->data->dev_conf.lpbk_mode)
+		hw->devargs.loopback_mode = NSE_LOOPBACK_MODE_SWITCH;
+
 	ret = nse_init_hw(hw);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_hw(), ret=%d", ret);
@@ -268,6 +283,9 @@ RTE_PMD_REGISTER_KMOD_DEP(net_nse, "* igb_uio | uio_pci_generic | vfio-pci");
 RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_HW_DEBUG_MASK_ARG "=0xXXXX"
 			      NSE_TIMEOUT_SCALE_ARG "=<N>"
+			      NSE_LOOPBACK_MODE_ARG "=<0|1|2|3>"
+			      NSE_LMAC_PHY_REQ_FEC_ARG "=<0|1|2|3>"
+			      NSE_LMAC_PHY_FORCE_EPHY_FTYPE "=<0|1>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_lmac_phy.c b/drivers/net/nse/nse_lmac_phy.c
new file mode 100644
index 0000000000..56ff41a3f6
--- /dev/null
+++ b/drivers/net/nse/nse_lmac_phy.c
@@ -0,0 +1,449 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_devids.h"
+#include "nse_type.h"
+#include "nse_logs.h"
+#include "nse_common.h"
+
+static int
+nse_aq_lmac_get_basic_cfg(struct nse_hw *hw,
+			  struct nse_aqc_lmac_get_set_basic_cfg *basic_cfg)
+{
+	struct nse_aq_desc desc;
+
+	memset(basic_cfg, 0, sizeof(*basic_cfg)); /* basic_cfg->rw = 0 for read */
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+			      NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG);
+	nse_fill_dflt_aq_common_hdr(hw, &basic_cfg->hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, basic_cfg, sizeof(*basic_cfg));
+}
+
+static int
+nse_aq_lmac_set_basic_cfg(struct nse_hw *hw,
+			  struct nse_aqc_lmac_get_set_basic_cfg *basic_cfg)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+			      NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG);
+	nse_fill_dflt_aq_common_hdr(hw, &basic_cfg->hdr, NSE_VSI_INVAL_ID);
+
+	basic_cfg->rw = 1; /* for write */
+	return nse_aq_send_cmd(hw, &desc, basic_cfg, sizeof(*basic_cfg));
+}
+
+static int nse_lmac_type1_set_basic_cfg(struct nse_hw *hw)
+{
+	struct nse_aqc_lmac_get_set_basic_cfg_type1 *cfg_type1;
+	struct nse_aqc_lmac_get_set_basic_cfg basic_cfg;
+	int status = NSE_SUCCESS;
+	u32 val;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	status = nse_aq_lmac_get_basic_cfg(hw, &basic_cfg);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: aq_lmac_get_basic_cfg()");
+		return status;
+	}
+
+	cfg_type1 = &basic_cfg.cfg_type1;
+
+	/* adjust register setting below */
+
+	/**************
+	 * lmac_tx_cfg
+	 **************/
+	val = le32_to_cpu(cfg_type1->lmac_tx_cfg);
+	val &= ~LMAC_TYPE1_TX_CFG_CS;	/* databook suggest not set 1 in 100G mode */
+
+	if (hw->hw_conf.hw_platform == NSE_HW_PLATFORM_ASIC) {
+		/* let firmware set SS field */
+		nse_debug(hw, NSE_DBG_LMAC_PHY,
+			  "init SS=0x%X on ASIC", LMAC_TYPE1_TX_CFG_SS(val));
+	} else {
+		val &= ~LMAC_TYPE1_TX_CFG_SS_M;
+		val |= LMAC_TYPE1_TX_CFG_SS_1_G;
+		nse_debug(hw, NSE_DBG_LMAC_PHY, "use LMAC_TYPE1_TX_CFG_SS_1_G for FPGA");
+	}
+
+	val &= ~LMAC_TYPE1_TX_CFG_SARC_M;
+	/* we set JD, even we don't transmit 16383 that large packet */
+	val |= LMAC_TYPE1_TX_CFG_JD;
+
+	/* IFP, IPG, ISR, ISM, DDIC - keep them reset default 0 */
+
+	val |= LMAC_TYPE1_TX_CFG_TE;
+
+	cfg_type1->lmac_tx_cfg = cpu_to_le32(val);
+
+	/**************
+	 * lmac_rx_cfg
+	 **************/
+	val = le32_to_cpu(cfg_type1->lmac_rx_cfg);
+
+	/* GPSL as reset 0, because we set JE=1 */
+	/* HDSMS as reset 0, because we don't use this feature */
+	/* S2KP as reset 0, because we set JE=1 */
+	if (hw->devargs.loopback_mode == NSE_LOOPBACK_MODE_LMAC)
+		val |= LMAC_TYPE1_RX_CFG_LM;
+	else
+		val &= ~LMAC_TYPE1_RX_CFG_LM;
+
+	/* IPC as reset 0, because we don't use this feature */
+
+	/* JE=1, WD=0, GPSLICE=0 --- allow 10240 */
+	val |= LMAC_TYPE1_RX_CFG_JE;
+	val &= ~(LMAC_TYPE1_RX_CFG_WD | LMAC_TYPE1_RX_CFG_GPSLCE);
+
+	/* USP, SPEN - keep them reset default 0 */
+
+	val &= ~LMAC_TYPE1_RX_CFG_DCRCC;
+	val |= LMAC_TYPE1_RX_CFG_CST | LMAC_TYPE1_RX_CFG_ACS;
+	val |= LMAC_TYPE1_RX_CFG_RE;
+
+	cfg_type1->lmac_rx_cfg = cpu_to_le32(val);
+
+	/**************
+	 * lmac_pkt_filter
+	 **************/
+	val = LMAC_TYPE1_PKT_FLT_PCF_FWD_ALL_BUT_FC;
+	val |= LMAC_TYPE1_PKT_FLT_PM;
+	val |= LMAC_TYPE1_PKT_FLT_PR;
+
+	cfg_type1->lmac_pkt_filter = cpu_to_le32(val);
+
+	/**************
+	 * lmac_wd_timeout
+	 **************/
+
+	cfg_type1->lmac_wd_timeout = 0;
+
+	/**************
+	 * push all the register setting again.
+	 **************/
+	cfg_type1->flags = cpu_to_le32(LMAC_TYPE1_BASIC_CFG_FLAGS_ALL);
+
+	status = nse_aq_lmac_set_basic_cfg(hw, &basic_cfg);
+	if (status)
+		nse_err_s(hw, status, "FAIL: nse_aq_lmac_set_basic_cfg()");
+
+	return status;
+}
+
+static int
+nse_lmac_set_basic_cfg(struct nse_hw *hw)
+{
+	int status = NSE_SUCCESS;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY,
+			  "\tMoonstone doesn't need lmac_set_basic_cfg, do later aq_eth_set_link_ms");
+		return status;
+	}
+
+	if (hw->hw_conf.hw_lmac_type == NSE_HW_LMAC_TYPE_1)
+		status = nse_lmac_type1_set_basic_cfg(hw);
+	else
+		nse_info(hw, "[%s]SW leave all up to FW", __func__);
+
+	return status;
+}
+
+static void
+nse_ephy_reset_info(struct nse_hw *hw, bool reset_raw_bytes_info)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct nse_ephy_info *ephy_info = &lpinfo->ephy_info;
+
+	ephy_info->is_supported_mod = false;
+	ephy_info->mod_supported_link_speeds = 0;
+	ephy_info->mod_supported_link_types = 0;
+	ephy_info->mod_media_type = 0;
+	ephy_info->mod_supported_fec = FEC_OFF;
+	ephy_info->mod_an_supported = false;
+
+	if (reset_raw_bytes_info) {
+		ephy_info->raw_bytes_info.valid = false;
+		ephy_info->raw_bytes_info.ethtool_modinfo_type = 0;
+		ephy_info->raw_bytes_info.ethtool_modinfo_eeprom_len = 0;
+	}
+
+	if (lpinfo->static_flags & LMAC_PHY_STATIC_FLAG_EPHY_FTYPE)
+		memset(&ephy_info->ftype_info, 0, sizeof(ephy_info->ftype_info));
+	else if (ephy_info->ephy_type == NSE_EPHY_TYPE_SFP)
+		memset(&ephy_info->sfp_info, 0, sizeof(ephy_info->sfp_info));
+	else if (ephy_info->ephy_type == NSE_EPHY_TYPE_QSFP)
+		memset(&ephy_info->qsfp_info, 0, sizeof(ephy_info->qsfp_info));
+}
+
+static char *fec_str(u32 fec)
+{
+	static char str_buf[256] = {0};
+	int cur_loc = 0;
+
+	cur_loc += sprintf(str_buf + cur_loc, "fec encoding:");
+
+	if (fec == FEC_NONE) {
+		cur_loc += sprintf(str_buf + cur_loc, "NONE");
+	} else {
+		if (fec & FEC_AUTO)
+			cur_loc += sprintf(str_buf + cur_loc, "AUTO,");
+		if (fec & FEC_RS)
+			cur_loc += sprintf(str_buf + cur_loc, "RS,");
+		if (fec & FEC_BASER)
+			cur_loc += sprintf(str_buf + cur_loc, "BASER,");
+		if (fec & FEC_OFF)
+			cur_loc += sprintf(str_buf + cur_loc, "OFF");
+	}
+
+	return str_buf;
+}
+
+static void nse_lp_req_fec_from_user(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	u32 req_fec_from_user;
+
+	if (lpinfo->nic_type != NSE_NIC_TYPE_SFP && lpinfo->nic_type != NSE_NIC_TYPE_QSFP)
+		return;
+
+	if (hw->devargs.req_fec_from_user == 0)
+		req_fec_from_user = FEC_OFF;
+	else if (hw->devargs.req_fec_from_user == 2)
+		req_fec_from_user = FEC_RS;
+	else if (hw->devargs.req_fec_from_user == 3)
+		req_fec_from_user = FEC_BASER;
+	else
+		req_fec_from_user = FEC_AUTO | FEC_RS | FEC_BASER | FEC_OFF;
+
+	lpinfo->req_fec_from_user &= req_fec_from_user;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY,
+		  "lpinfo: req_fec_from_user=0x%X(%s), devargs.req_fec_from_user=0x%X(%s)",
+		  lpinfo->req_fec_from_user, fec_str(lpinfo->req_fec_from_user),
+		  req_fec_from_user, fec_str(req_fec_from_user));
+}
+
+static int
+nse_lmac_phy_init_early_am(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+
+	if (hw->hw_conf.hw_platform == NSE_HW_PLATFORM_ASIC) {
+		if (hw->device_id == NSE_DEV_ID_AMBER_FDBTACXX ||
+		    hw->device_id == NSE_DEV_ID_AMBER_FDBTACRX) {
+			lpinfo->nic_type = NSE_NIC_TYPE_QSFP;
+		} else if (hw->device_id == NSE_DEV_ID_AMBER_DDATACRX ||
+			   hw->device_id == NSE_DEV_ID_AMBER_DDATAIRX ||
+			   hw->device_id == NSE_DEV_ID_AMBER_FQATACRX ||
+			   hw->device_id == NSE_DEV_ID_AMBER_DQATACXX) {
+			lpinfo->nic_type = NSE_NIC_TYPE_SFP;
+		} else {
+			nse_err(hw, "[%s]BAD: unknown device_id=%X",
+				__func__, hw->device_id);
+			return NSE_ERR_NOT_SUP;
+		}
+	} else { /* FPGA */
+		lpinfo->nic_type = NSE_NIC_TYPE_1000BASE_T;
+		lpinfo->static_flags = LMAC_PHY_STATIC_FLAG_USE_TEST_PHY |
+				       LMAC_PHY_STATIC_FLAG_EPHY_FTYPE;
+	}
+
+	lpinfo->an_info.an_supported = true;
+	lpinfo->an_info.an_enabled = true;
+
+	if (hw->devargs.force_ephy_ftype)
+		lpinfo->static_flags |= LMAC_PHY_STATIC_FLAG_EPHY_FTYPE;
+	if (hw->devargs.loopback_mode)
+		lpinfo->static_flags |= LMAC_PHY_STATIC_FLAG_EPHY_FTYPE |
+					LMAC_PHY_STATIC_FLAG_CONSIDER_ALWAYS_LINK_UP;
+
+	if (lpinfo->nic_type == NSE_NIC_TYPE_SFP) {
+		if (hw->device_id == NSE_DEV_ID_AMBER_DQATACXX) {
+			/* 10GbaseR */
+			lpinfo->supported_link_types = NSE_ETH_LINK_TYPE_10GBASER;
+			lpinfo->supported_link_speeds = NSE_ETH_LINK_SPEED_10GB;
+			lpinfo->supported_fec = FEC_BASER | FEC_OFF; /* 10G */
+			lpinfo->req_link_types = NSE_ETH_LINK_TYPE_10GBASER;
+			lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_10GB;
+		} else {
+			/* 25GbaseR */
+			lpinfo->supported_link_types = NSE_ETH_LINK_TYPE_25GBASER |
+						       NSE_ETH_LINK_TYPE_10GBASER;
+			lpinfo->supported_link_speeds = NSE_ETH_LINK_SPEED_25GB |
+							NSE_ETH_LINK_SPEED_10GB;
+			lpinfo->supported_fec = FEC_RS | FEC_BASER | FEC_OFF; /* 25G */
+			lpinfo->req_link_types = NSE_ETH_LINK_TYPE_25GBASER;
+			lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_25GB;
+		}
+
+		lpinfo->supported_media_types = MEDIA_FIBER | MEDIA_DAC;
+		lpinfo->req_fec_from_user = FEC_AUTO | lpinfo->supported_fec;
+		lpinfo->req_fec_cur = FEC_NONE;
+		lpinfo->ephy_info.ephy_type = NSE_EPHY_TYPE_SFP;
+	} else if (lpinfo->nic_type == NSE_NIC_TYPE_QSFP) {
+		lpinfo->supported_link_types = NSE_ETH_LINK_TYPE_100GBASER4 |
+					       NSE_ETH_LINK_TYPE_40GBASER4 |
+					       NSE_ETH_LINK_TYPE_25GBASER |
+					       NSE_ETH_LINK_TYPE_10GBASER;
+		lpinfo->supported_link_speeds = NSE_ETH_LINK_SPEED_100GB |
+						NSE_ETH_LINK_SPEED_40GB |
+						NSE_ETH_LINK_SPEED_25GB |
+						NSE_ETH_LINK_SPEED_10GB;
+		lpinfo->supported_fec = FEC_RS | FEC_BASER | FEC_OFF; /* 100G */
+		lpinfo->supported_media_types = MEDIA_FIBER | MEDIA_DAC;
+		lpinfo->req_link_types = NSE_ETH_LINK_TYPE_100GBASER4; /* initial */
+		lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_100GB; /* initial */
+		lpinfo->req_fec_from_user = FEC_AUTO | lpinfo->supported_fec;
+		lpinfo->req_fec_cur = FEC_NONE;
+		lpinfo->ephy_info.ephy_type = NSE_EPHY_TYPE_QSFP;
+	} else if (lpinfo->nic_type == NSE_NIC_TYPE_1000BASE_T) {
+		lpinfo->an_info.an_supported = false;
+		lpinfo->an_info.an_enabled = false;
+		lpinfo->supported_link_types = NSE_ETH_LINK_TYPE_1GBASET;
+		/* lmac does not support 10MB,100MB */
+		lpinfo->supported_link_speeds = NSE_ETH_LINK_SPEED_1000MB;
+		lpinfo->supported_fec = FEC_OFF;
+		lpinfo->supported_media_types = MEDIA_BASET;
+		lpinfo->req_link_types = NSE_ETH_LINK_TYPE_1GBASET;
+		lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_1000MB;
+		lpinfo->req_fec_from_user = FEC_OFF;
+		lpinfo->req_fec_cur = FEC_OFF;
+		lpinfo->ephy_info.ephy_type = NSE_EPHY_TYPE_GEN_1G;
+	} else {
+		nse_err(hw,
+			"[%s]BAD: nic_type=%d not impl yet, or device_id=%X not identified",
+			__func__, lpinfo->nic_type, hw->device_id);
+
+		return NSE_ERR_NOT_IMPL;
+	}
+
+	nse_lp_req_fec_from_user(hw);
+
+	nse_ephy_reset_info(hw, true);
+
+	return NSE_SUCCESS;
+};
+
+static int
+nse_lmac_phy_init_early_ms(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+
+	lpinfo->nic_type = NSE_NIC_TYPE_QSFP;
+
+	if (hw->func_caps.supported_link_types_speeds_from_fw) {
+		lpinfo->supported_link_speeds = hw->func_caps.supported_link_speeds;
+		lpinfo->supported_link_types = hw->func_caps.supported_link_types;
+	} else {
+		nse_err(hw,
+			"Moonstone rely link_types_speeds told by FW, but FW does not tell");
+		return NSE_ERR_FW_API_VER;
+	}
+
+	if (lpinfo->supported_link_speeds != NSE_ETH_LINK_SPEED_200GB &&
+	    lpinfo->supported_link_speeds != NSE_ETH_LINK_SPEED_400GB) {
+		nse_err(hw,
+			"Moonstone link_speeds(0x%X) is NOT 200GB or 400GB",
+			lpinfo->supported_link_speeds);
+		return NSE_ERR_FW_API_VER;
+	}
+
+	if (lpinfo->supported_link_types != NSE_ETH_LINK_TYPE_200GBASER4 &&
+	    lpinfo->supported_link_types != NSE_ETH_LINK_TYPE_400GBASER4) {
+		nse_err(hw,
+			"Moonstone link_types(0x%lX) is NOT 200GB(0x10000) or 400GB(0x400000)",
+			lpinfo->supported_link_types);
+		return NSE_ERR_FW_API_VER;
+	}
+
+	lpinfo->static_flags = LMAC_PHY_STATIC_FLAG_EPHY_FTYPE;
+
+	lpinfo->an_info.an_supported = false;
+	lpinfo->an_info.an_enabled = false;
+
+	if (lpinfo->supported_link_speeds == NSE_ETH_LINK_SPEED_200GB) {
+		lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_200GB;
+		lpinfo->req_link_types = NSE_ETH_LINK_TYPE_200GBASER4;
+	} else {
+		lpinfo->req_link_speeds = NSE_ETH_LINK_SPEED_400GB;
+		lpinfo->req_link_types = NSE_ETH_LINK_TYPE_400GBASER4;
+	}
+
+	lpinfo->supported_fec = FEC_RS; /* 200G/400G not support _OFF */
+	lpinfo->supported_media_types = (MEDIA_FIBER | MEDIA_DAC);
+	lpinfo->req_fec_from_user = FEC_RS; /* ms: not add _AUTO */
+	lpinfo->req_fec_cur = FEC_RS;
+
+	lpinfo->ephy_info.ephy_type = NSE_EPHY_TYPE_QSFP;
+
+	nse_ephy_reset_info(hw, true);
+
+	return NSE_SUCCESS;
+}
+
+int nse_lmac_phy_init_early(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	int status;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	nse_init_lock(&lpinfo->mtx);
+
+	lpinfo->req_link_speed_from_user = NSE_ETH_LINK_SPEED_UNKNOWN;
+	lpinfo->req_link_types_from_user = NSE_ETH_LINK_TYPE_UNKNOWN;
+
+	/* init lmac_phy_info RO fields */
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER) {
+		status = nse_lmac_phy_init_early_am(hw);
+	} else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE) {
+		status = nse_lmac_phy_init_early_ms(hw);
+	} else {
+		status = NSE_ERR_NOT_SUP;
+		nse_err(hw, "[%s]BAD: unsupported mac_type=%d",
+			__func__, hw->mac_type);
+	}
+
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init lmac_phy_info");
+		return status;
+	}
+
+	lpinfo->poll_link_info_prev = rte_get_timer_cycles();
+	lpinfo->poll_link_info_period = LMAC_PHY_POLL_LINK_INFO_PERIOD;
+	lpinfo->link_down_retry_whole_subtask_prev = rte_get_timer_cycles();
+
+	if (lpinfo->an_info.an_enabled)
+		lpinfo->link_down_retry_whole_subtask_period =
+			LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD;
+	else
+		lpinfo->link_down_retry_whole_subtask_period =
+			LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD_SHORT;
+
+	/* also set in nse_init_pf_dcb() */
+	lpinfo->fc_info.current_mode = NSE_FC_LFC_FULL;
+	lpinfo->fc_info.req_mode = NSE_FC_LFC_FULL;
+	lpinfo->fc_info.autoneg_lfc = true;
+
+	/* enable jumbo frame support at MAC level */
+	status = nse_lmac_set_basic_cfg(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: lmac_set_basic_cfg()");
+		return status;
+	}
+
+	/* let serv_tmr and serv_task started in probe() to run subtask and handle this flags */
+	lpinfo->dyn_flags = LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS |
+			/* if ephy not ready, then would not start_link_or_an */
+			    LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN |
+			    LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+
+	return NSE_SUCCESS;
+}
diff --git a/drivers/net/nse/nse_lmac_phy.h b/drivers/net/nse/nse_lmac_phy.h
new file mode 100644
index 0000000000..6bd5bad208
--- /dev/null
+++ b/drivers/net/nse/nse_lmac_phy.h
@@ -0,0 +1,444 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_LMAC_PHY_H_
+#define _NSE_LMAC_PHY_H_
+
+enum nse_nic_type {
+	NSE_NIC_TYPE_UNKNOWN = 0,
+	NSE_NIC_TYPE_1000BASE_T, /* only for fpga test */
+	NSE_NIC_TYPE_SFP,
+	NSE_NIC_TYPE_QSFP,
+	NSE_NIC_TYPE_BACKPLANE,
+	NSE_NIC_TYPE_MAX,
+};
+
+enum nse_ephy_type {
+	NSE_EPHY_TYPE_NONE, /* backplane is none */
+	NSE_EPHY_TYPE_SFP,
+	NSE_EPHY_TYPE_QSFP,
+	NSE_EPHY_TYPE_MII,
+	NSE_EPHY_TYPE_GEN_1G, /* used by Amber FPGA or any future FPGA */
+};
+
+struct sfp_pin_status {
+	bool valid;
+	/* current status pins's value - reported by aq-event or aq-cmd get status */
+	u32 mod_abs;
+	u32 tx_fault;
+	u32 rx_los;
+};
+
+enum xsfp_mng_if_type {
+	XSFP_MNG_IF_TYPE_UNKNOWN,
+	XSFP_MNG_IF_TYPE_SFF8472, /* for SFP */
+	XSFP_MNG_IF_TYPE_SFF8636, /* for QSFP */
+	XSFP_MNG_IF_TYPE_CMIS,
+};
+
+struct sfp_sff8472_info {
+	/* the following fields are parsing result of mem_a0,
+	 * according to <<SFF-8472>>/4 Memory Organization
+	 */
+	bool impl_rate_select; /* byte 65 */
+	bool impl_tx_disable;
+	bool impl_tx_fault;
+	bool impl_rx_los;
+
+	bool impl_mem_a2;
+	bool need_addr_change; /* <<SFF-8472>> / 8.9 Addressing Modes */
+
+	u32 cable_tech; /* byte 8 */
+	u32 cable_len;
+	/* byte: 36 - SFF-8024 - Table 4-4 Extended Specification Compliance Codes */
+	u8 compliance_ext_code;
+	/* byte: 3 - bits: 7 - 4 */
+	u8 compliance_10g_eth_codes;
+};
+
+struct cmis_int_status {
+	bool valid;
+	u8 global_status; /* 8.2.2 Global Status Information */
+	u8 flags_summary[4]; /* 8.2.3 Flags Summary */
+	u8 mod_level_flags[6]; /* 8.2.4 Module-Level Flags */
+	u8 mod_fault_info; /* 8.2.10 Module Fault Information */
+	u8 lane_specific_flags[20]; /* 8.9.3 Lane-Specific Flags */
+	/* we only read Bank 0, Page 11h
+	 * it is unlikely we have a CMIS module whose lane cnt > 8
+	 */
+};
+
+struct xsfp_cmis_info {
+	struct cmis_int_status int_status;
+	struct cmis_int_status int_status_old;
+
+	/* byte 2 - bit 7:
+	 * 0b: Paged memory (Pages 00h-02h, 10h-11h supported),
+	 * 1b: Flat memory (Page 00h supported only)
+	 */
+	/* Flat memory modules support only Lower Memory and Page 00h which is
+	 * fixed mapped to Upper Memory.
+	 */
+	/* Paged memory modules must additionally support Pages 01h, 02h and
+	 * Bank 0 of Pages 10h and 11h
+	 */
+	u8 mem_model;
+	/* 8.2.11 Applications Advertising */
+	u8 media_type;
+	u8 host_if_id; /* App1 */
+	u8 media_if_id;
+	u8 host_lane_cnt;
+	u8 media_lane_cnt;
+	u8 media_lane_info; /* 8.3.7 Media Lane Information */
+	u8 media_if_tech; /* 8.3.9 Media Interface Technology */
+	u8 supported_pages_adv; /* 8.4.4 Supported Pages Advertising */
+
+	/* 8.4.8 Supported Flags Advertisement */
+	bool impl_tx_los;
+	bool impl_tx_fault;
+	bool impl_rx_los;
+};
+
+struct nse_ephy_sfp_info {
+	struct sfp_pin_status pin_status;
+	struct sfp_pin_status pin_status_old;
+	/* mem byte 0 --- <<SFF-8024>> / 4.2 Transceiver References and determine mng_if */
+	u8 dev_id;
+
+	enum xsfp_mng_if_type mng_if_type; /* SFP SFF8472 or CMIS */
+	/* sff8472_info - used if mng_if_type == SFF8472 */
+	struct sfp_sff8472_info sff8472_info;
+	/* cmis_info - used if mng_if_type == CMIS */
+	struct xsfp_cmis_info cmis_info;
+};
+
+struct qsfp_pin_status {
+	bool valid;
+	u32 modprsl;
+	u32 intl;
+};
+
+struct qsfp_sff8636_int_status {
+	bool valid;
+	u8 status_indicators;
+	u8 interrupt_flags[19];
+};
+
+struct qsfp_sff8636_info {
+	struct qsfp_sff8636_int_status int_status;
+	struct qsfp_sff8636_int_status int_status_old;
+
+	/* the following fields are parsing result of lp_up_0,
+	 * according to <<SFF-8636>>/6 Memory Map
+	 */
+	u8 mem_model; /* Bit 2 = 1b: Flat memory, 0b: Paging */
+	/* 6.3.4 Specification Compliance (00h 131-138) */
+	u8 compliance_10g_40g_100g_eth_codes;
+	/* 6.3.23 Extended Specification Compliance Codes (00h 192) */
+	u8 compliance_ext_code;
+	/* 6.3.3 Connector Type (00h 130) */
+	u8 connector_type;
+	/* 6.3.12 Length: Cable Assembly or Optical Fiber (OM4) (00h 146) */
+	u8 length_ca_or_of;
+	/* 6.3.13 Device Technology (00h 147) */
+	u8 dev_tech;
+	/* 6.3.24 Options (00h 193-195) */
+	bool impl_rate_select;
+	/* 6.3.7 Extended Rate Select Compliance (00h 141) */
+	u8 rate_select_version;
+
+	bool impl_tx_disable;
+	bool impl_tx_fault;
+	bool impl_tx_los;
+};
+
+struct nse_ephy_qsfp_info {
+	/* current status pins's value */
+	struct qsfp_pin_status pin_status;
+	struct qsfp_pin_status pin_status_old;
+	/* mem byte 0 --- <<SFF-8024>> / 4.2 Transceiver References and determine mng_if */
+	u8 dev_id;
+	enum xsfp_mng_if_type mng_if_type; /* QSFP SFF8636 or CMIS */
+	/* sff8636_info - used if mng_if_type == SFF8636 */
+	struct qsfp_sff8636_info sff8636_info;
+	/* cmis_info - used if mng_if_type == CMIS */
+	struct xsfp_cmis_info cmis_info;
+};
+
+struct ephy_ftype_status {
+	bool valid;
+	u32 present;
+	u32 signal_ok;
+};
+
+struct nse_ephy_ftype_info {
+	struct ephy_ftype_status status;
+	struct ephy_ftype_status status_old;
+};
+
+struct sfp_sff8472_raw_bytes {
+	/* <<SFF-8472>> / 4. Memory Organization / 2 wire address 1010000x (A0h) */
+	u8 mem_a0[128];
+	/* <<SFF-8472>> / 4. Memory Organization / 2 wire address 1010001x (A2h) */
+	u8 mem_a2[128];
+
+	bool need_addr_change;
+	bool impl_mem_a2;
+};
+
+struct qsfp_sff8636_raw_bytes {
+	/* <<SFF-8636>> /6.2 Lower Page 00h, /6.3 Upper Page 00h */
+	u8 mem_lp_up0[256];
+	u8 mem_model;
+};
+
+struct xsfp_cmis_raw_bytes {
+	/* CMIS memory
+	 *
+	 * 8.1.2 Map of Supported Pages and Banks
+	 *
+	 *   Table 8-1 List of CMIS Pages
+	 *
+	 * 8.2 Lower Memory (Control and Status Essentials)
+	 * 8.3 Page 00h (Administrative Information)
+	 *
+	 * 8.4 Page 01h (Advertising)
+	 *
+	 * 8.8 Banked Page 10h (Lane Control and Data Path Control)
+	 * 8.9 Banked Page 11h (Lane Status and Data Path Status)
+	 *
+	 * 8 lanes group, 4 of 256
+	 */
+	u8 mem_lp_up0[256];
+	u8 mem_up1[128];
+	u8 mem_up10[4][128];
+	u8 mem_up11[4][128];
+	u8 mem_model;
+};
+
+struct xsfp_raw_bytes_info {
+	bool valid;	/* at least basic part are valid */
+	enum xsfp_mng_if_type mng_if_type;
+
+	union {
+		struct sfp_sff8472_raw_bytes sff8472_bytes;
+		struct qsfp_sff8636_raw_bytes sff8636_bytes;
+		struct xsfp_cmis_raw_bytes cmis_bytes;
+	};
+
+	u32 ethtool_modinfo_type;
+	u32 ethtool_modinfo_eeprom_len;
+};
+
+struct nse_ephy_info {
+	bool is_supported_mod;
+	u32 ephy_type;	/* NSE_AQC_EPHY_TYPE_XXX */
+	u32 mod_supported_link_speeds; /* bitmap of NSE_AQ_LINK_SPEED_XXX, supported by module */
+	u64 mod_supported_link_types; /* bitmap of NSE_ETH_LINK_TYPE_XXX, supported by module */
+	u32 mod_media_type; /* 1 << (enum nse_media_type) */
+	/* like lpinfo->supported_fec --- RS | BASER | OFF -- MUST NOT include AUTO */
+	u32 mod_supported_fec;
+	bool mod_an_supported;
+	union {
+		struct nse_ephy_sfp_info sfp_info;
+		struct nse_ephy_qsfp_info qsfp_info;
+		struct nse_ephy_ftype_info ftype_info;
+	};
+	struct xsfp_raw_bytes_info raw_bytes_info;
+};
+
+enum nse_fc_mode {
+	NSE_FC_LFC_NONE = 0,
+	NSE_FC_LFC_RX_PAUSE,
+	NSE_FC_LFC_TX_PAUSE,
+	NSE_FC_LFC_FULL,
+	NSE_FC_PFC,
+};
+
+/* Flow control (FC) parameters (including LFC or PFC) */
+struct nse_fc_info {
+	enum nse_fc_mode current_mode;	/* FC mode in effect */
+	enum nse_fc_mode req_mode;	/* FC mode requested by caller */
+	bool autoneg_lfc;
+};
+
+struct nse_an_info {
+	bool an_supported;
+	bool an_enabled;
+};
+
+struct nse_link_info {
+	u32 link_status; /* 1 (NSE_AQ_LINK_UP) for UP, 0 for down */
+	u32 link_speed; /* a NSE_AQ_LINK_SPEED_* value */
+};
+
+struct nse_lmac_phy_info {
+	struct nse_lock mtx; /* a big one */
+
+	u64 supported_link_types;  /* bitmap of nse_eth_link_types */
+	u32 supported_link_speeds; /* bitmap of NSE_ETH_LINK_SPEED_XXX */
+	u32 supported_media_types; /* (1 << enum nse_media_type_bits) bitmap */
+	u32 supported_fec; /* RS | BASER | OFF -- MUST NOT include AUTO */
+
+	u32 static_flags;
+	u32 dyn_flags; /* dynamic flags */
+
+	bool prev_notify_link_down; /* avoid repeated notify link down */
+
+	unsigned long poll_link_info_prev;
+	unsigned long poll_link_info_period;
+
+	/* link down too long time, retry deep */
+	unsigned long link_down_retry_whole_subtask_prev;
+	unsigned long link_down_retry_whole_subtask_period;
+
+	u32 link_down_reason;
+	/* use to pass to aq-cmd: set_link and start_an */
+	u32 set_link_or_start_an_extra_flags;
+
+	enum nse_nic_type nic_type;
+	struct nse_ephy_info ephy_info;
+	struct nse_fc_info fc_info;
+	struct nse_an_info an_info;
+	struct nse_link_info link_info;
+	struct nse_link_info link_info_old;
+
+	u64 req_link_types;
+	u32 req_link_speeds;
+	u32 req_link_speed_from_user;
+	u64 req_link_types_from_user;
+	u32 req_fec_from_user;
+	u32 req_fec_cur;
+};
+
+/********** static_flags **********/
+#define LMAC_PHY_STATIC_FLAG_USE_TEST_PHY		BIT(0)
+#define LMAC_PHY_STATIC_FLAG_EPHY_FTYPE			BIT(1)
+#define LMAC_PHY_STATIC_FLAG_CONSIDER_ALWAYS_LINK_UP	BIT(2)
+
+/********** dyn_flags **********/
+/* to prevent egress traffic first and do configuration */
+#define LMAC_PHY_DYN_FLAG_NEED_FIRST_FORCE_NOTIFY_LINK_DOWN	BIT(0)
+#define LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS		BIT(1)
+/* set fixed link or start AN */
+#define LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN			BIT(2)
+#define LMAC_PHY_DYN_FLAG_NEED_CHECK_AN_RESULT_OR_TIMEOUT	BIT(3)
+#define LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO			BIT(4)
+#define LMAC_PHY_DYN_FLAG_NOT_RUN_SUBTASK			BIT(31)
+
+#define LMAC_PHY_POLL_LINK_INFO_PERIOD	(5 * rte_get_timer_hz())
+
+/* used when AN enabled */
+#define LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD		(30 * rte_get_timer_hz())
+/* used when AN disabled... */
+#define LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD_SHORT	(10 * rte_get_timer_hz())
+/* random delta */
+#define LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD_RANDOM_DELTA	(3 * rte_get_timer_hz())
+
+/********** FEC **********/
+#define FEC_NONE	0 /* consider as FEC_OFF most case */
+#define FEC_RS		BIT(0)
+#define FEC_BASER	BIT(1)
+#define FEC_OFF		BIT(2)
+#define FEC_AUTO	BIT(16) /* FEC auto switch logic for both set_link and start_an */
+
+/*********** _media_types **********/
+enum nse_media_type_bits {
+	MEDIA_BASET_BIT = 0,
+	MEDIA_FIBER_BIT,
+	MEDIA_DAC_BIT,
+	MEDIA_BACKPLANE_BIT,
+	MEDIA_AUI_BIT,
+};
+
+#define MEDIA_UNKNOWN		0
+#define MEDIA_BASET		BIT(MEDIA_BASET_BIT)
+#define MEDIA_FIBER		BIT(MEDIA_FIBER_BIT)
+#define MEDIA_DAC		BIT(MEDIA_DAC_BIT)
+#define MEDIA_BACKPLANE		BIT(MEDIA_BACKPLANE_BIT)
+#define MEDIA_AUI		BIT(MEDIA_AUI_BIT)
+
+/*********** _link_ **********/
+#define NSE_ETH_LINK_UP			BIT(0)	/* Link Status */
+#define NSE_ETH_LINK_SPEED_UNKNOWN	0
+#define NSE_ETH_LINK_SPEED_10MB		BIT(0)
+#define NSE_ETH_LINK_SPEED_100MB	BIT(1)
+#define NSE_ETH_LINK_SPEED_1000MB	BIT(2)
+#define NSE_ETH_LINK_SPEED_2500MB	BIT(3)
+#define NSE_ETH_LINK_SPEED_5GB		BIT(4)
+#define NSE_ETH_LINK_SPEED_10GB		BIT(5)
+#define NSE_ETH_LINK_SPEED_20GB		BIT(6)
+#define NSE_ETH_LINK_SPEED_25GB		BIT(7)
+#define NSE_ETH_LINK_SPEED_40GB		BIT(8)
+#define NSE_ETH_LINK_SPEED_50GB		BIT(9)
+#define NSE_ETH_LINK_SPEED_100GB	BIT(10)
+#define NSE_ETH_LINK_SPEED_200GB	BIT(11)
+#define NSE_ETH_LINK_SPEED_400GB	BIT(12)
+#define NSE_ETH_LINK_SPEED_800GB	BIT(13)
+
+enum nse_eth_link_types {
+	NSE_ETH_LINK_TYPE_1GBASET_BIT = 0,	/* for pldm and fpga test */
+	NSE_ETH_LINK_TYPE_10GBASER_BIT,		/* including -LR, -SR, -ER, -LRM */
+	NSE_EHT_LINK_TYPE_10GBASEX_BIT,		/* 10GBASE-X, 10GbaseKX4, XAUI */
+	NSE_ETH_LINK_TYPE_25GBASER_BIT,		/* SR, CR, KR */
+	/*
+	 * Also 25GbaseR, but defined separately because the AN73 / 73.6.4
+	 * Technology Ability Field uses a separate bit A9 to represent it.
+	 *
+	 * A9: 25GBASE-KR-S or 25GBASE-CR-S
+	 * A10: 25GBASE-KR or 25GBASE-CR
+	 */
+	NSE_ETH_LINK_TYPE_25GBASERS_BIT,
+	NSE_ETH_LINK_TYPE_40GBASER4_BIT,
+	NSE_ETH_LINK_TYPE_50GBASER2_BIT,
+	NSE_ETH_LINK_TYPE_50GBASER1_BIT,
+	NSE_ETH_LINK_TYPE_50GAUI2_BIT,
+	NSE_ETH_LINK_TYPE_50GAUI1_BIT,
+	NSE_ETH_LINK_TYPE_100GBASER4_BIT,	/* SR4, CR4, KR4 */
+	NSE_ETH_LINK_TYPE_100GBASER2_BIT,	/* SR2, CR2, KR2 */
+	NSE_ETH_LINK_TYPE_100GBASER1_BIT,	/* SR1, CR1, KR1 */
+	NSE_ETH_LINK_TYPE_100GAUI4_BIT,
+	NSE_ETH_LINK_TYPE_100GAUI2_BIT,
+	NSE_ETH_LINK_TYPE_100GAUI1_BIT,
+	NSE_ETH_LINK_TYPE_200GBASER4_BIT,
+	NSE_ETH_LINK_TYPE_200GBASER2_BIT,
+	NSE_ETH_LINK_TYPE_200GBASER1_BIT,
+	NSE_ETH_LINK_TYPE_200GAUI2_BIT,
+	NSE_ETH_LINK_TYPE_200GAUI4_BIT,
+	NSE_ETH_LINK_TYPE_200GAUI8_BIT,
+	NSE_ETH_LINK_TYPE_400GBASER4_BIT,
+	NSE_ETH_LINK_TYPE_400GBASER8_BIT,
+	NSE_ETH_LINK_TYPE_400GAUI4_BIT,
+	NSE_ETH_LINK_TYPE_400GAUI8_BIT,
+	NSE_ETH_LINK_TYPE_MAX,			/* should <= 64 */
+};
+
+#define NSE_ETH_LINK_TYPE_UNKNOWN	0
+#define NSE_ETH_LINK_TYPE_1GBASET	BIT(NSE_ETH_LINK_TYPE_1GBASET_BIT)
+#define NSE_ETH_LINK_TYPE_10GBASER	BIT(NSE_ETH_LINK_TYPE_10GBASER_BIT)
+#define NSE_ETH_LINK_TYPE_10GBASEX	BIT(NSE_EHT_LINK_TYPE_10GBASEX_BIT)
+#define NSE_ETH_LINK_TYPE_25GBASER	BIT(NSE_ETH_LINK_TYPE_25GBASER_BIT)
+#define NSE_ETH_LINK_TYPE_25GBASERS	BIT(NSE_ETH_LINK_TYPE_25GBASERS_BIT)
+#define NSE_ETH_LINK_TYPE_40GBASER4	BIT(NSE_ETH_LINK_TYPE_40GBASER4_BIT)
+#define NSE_ETH_LINK_TYPE_50GBASER2	BIT(NSE_ETH_LINK_TYPE_50GBASER2_BIT)
+#define NSE_ETH_LINK_TYPE_50GBASER1	BIT(NSE_ETH_LINK_TYPE_50GBASER1_BIT)
+#define NSE_ETH_LINK_TYPE_50GAUI2	BIT(NSE_ETH_LINK_TYPE_50GAUI2_BIT)
+#define NSE_ETH_LINK_TYPE_50GAUI1	BIT(NSE_ETH_LINK_TYPE_50GAUI1_BIT)
+#define NSE_ETH_LINK_TYPE_100GBASER4	BIT(NSE_ETH_LINK_TYPE_100GBASER4_BIT)
+#define NSE_ETH_LINK_TYPE_100GBASER2	BIT(NSE_ETH_LINK_TYPE_100GBASER2_BIT)
+#define NSE_ETH_LINK_TYPE_100GBASER1	BIT(NSE_ETH_LINK_TYPE_100GBASER1_BIT)
+#define NSE_ETH_LINK_TYPE_100GAUI4	BIT(NSE_ETH_LINK_TYPE_100GAUI4_BIT)
+#define NSE_ETH_LINK_TYPE_100GAUI2	BIT(NSE_ETH_LINK_TYPE_100GAUI2_BIT)
+#define NSE_ETH_LINK_TYPE_100GAUI1	BIT(NSE_ETH_LINK_TYPE_100GAUI1_BIT)
+#define NSE_ETH_LINK_TYPE_200GBASER4	BIT(NSE_ETH_LINK_TYPE_200GBASER4_BIT)
+#define NSE_ETH_LINK_TYPE_200GBASER2	BIT(NSE_ETH_LINK_TYPE_200GBASER2_BIT)
+#define NSE_ETH_LINK_TYPE_200GBASER1	BIT(NSE_ETH_LINK_TYPE_200GBASER1_BIT)
+#define NSE_ETH_LINK_TYPE_200GAUI2	BIT(NSE_ETH_LINK_TYPE_200GAUI2_BIT)
+#define NSE_ETH_LINK_TYPE_200GAUI4	BIT(NSE_ETH_LINK_TYPE_200GAUI4_BIT)
+#define NSE_ETH_LINK_TYPE_200GAUI8	BIT(NSE_ETH_LINK_TYPE_200GAUI8_BIT)
+#define NSE_ETH_LINK_TYPE_400GBASER4	BIT(NSE_ETH_LINK_TYPE_400GBASER4_BIT)
+#define NSE_ETH_LINK_TYPE_400GBASER8	BIT(NSE_ETH_LINK_TYPE_400GBASER8_BIT)
+#define NSE_ETH_LINK_TYPE_400GAUI4	BIT(NSE_ETH_LINK_TYPE_400GAUI4_BIT)
+#define NSE_ETH_LINK_TYPE_400GAUI8	BIT(NSE_ETH_LINK_TYPE_400GAUI8_BIT)
+
+#endif /* _NSE_LMAC_PHY_H_ */
diff --git a/drivers/net/nse/nse_logs.h b/drivers/net/nse/nse_logs.h
index c461c6b9b6..b47e8c0f0e 100644
--- a/drivers/net/nse/nse_logs.h
+++ b/drivers/net/nse/nse_logs.h
@@ -73,6 +73,13 @@ do { \
 	} \
 } while (0)
 
+/*
+ * Function entry trace.  Printed only when the caller's mask bit is
+ * enabled in the hw_debug_mask devarg.
+ */
+#define nse_ftrace(h, m) \
+	nse_debug((h), (m), "[%s]", __func__)
+
 #define nse_debug_array(hw, type, buf, len) \
 do { \
 	struct nse_hw *hw_l = hw;                      \
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 03f5184b6c..a055bd6b5a 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -10,6 +10,7 @@
 #include "nse_bitops.h"
 #include "nse_hw_conf.h"
 #include "nse_fw_conf.h"
+#include "nse_lmac_phy.h"
 
 #define DRV_VERSION_MAJOR	0
 #define DRV_VERSION_MINOR	1
@@ -21,13 +22,22 @@
 #define NSE_PF_RESET_WAIT_TIMEOUT_BASE		1000	/* 1000 x 10 ms = 10 s */
 #define NSE_RESET_WAIT_TICK			10	/* ms */
 
+#define NSE_VSI_INVAL_ID	0xFFFF
+
 enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
 };
 
+#define NSE_LOOPBACK_MODE_SWITCH	1
+#define NSE_LOOPBACK_MODE_LMAC		2
+#define NSE_LOOPBACK_MODE_PHY		3
+
 struct nse_devargs {
 	u32 timeout_scale;
+	u32 loopback_mode;
+	u32 req_fec_from_user;
+	u32 force_ephy_ftype;
 };
 
 /* Bus parameters */
@@ -112,6 +122,11 @@ struct nse_hw_func_caps {
 	u64 supported_link_types;
 };
 
+struct nse_port_info {
+	struct nse_hw *hw;		/* back pointer to HW instance */
+	struct nse_lmac_phy_info lmac_phy_info;
+};
+
 /* Port hardware description */
 struct nse_hw {
 	u8 *hw_addr;
@@ -151,6 +166,8 @@ struct nse_hw {
 	struct nse_hw_conf hw_conf;
 	struct nse_fw_conf fw_conf;
 
+	struct nse_port_info *port_info;
+
 	unsigned int probe_remove_state;
 
 	struct nse_lock fwmng_lock; /* for serializing fwmng */
-- 
2.51.0


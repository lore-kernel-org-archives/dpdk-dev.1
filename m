Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4578606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:59:22 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 09ED440A82;
	Thu, 24 Dec 2026 03:55:52 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id 20A9D406B8
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:47 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080943t0c63e9d6
X-QQ-Originating-IP: lczLibN/eF97tfBPYccmakhUruD3AE96daBZDNd7b00=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4907432570317161254
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 29/29] net/nse: add reset support
Date: Thu, 24 Dec 2026 10:54:32 +0800
Message-Id: <20261224025432.17972-30-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NH2c3QqomeNi87uL4MOsfzgI5n76WIXT8DYXeECd7f6QeUjjkeiy6k/x
 yLycX2uTxTsKLWr1S8n73Zld7zKRoE0ACm3iXgjnpziqXPtdevbABLZkeJvl8xls7sUxE1z
 TVrgn9FZ2akkkdEBrt83Amha4R5RJKBClhVn1jZ/PnS0Fwdov0N0FnevVQY151IwOefHfSc
 ek1mTpU5b25TIwawZNUyOP2LXGVrYD4TzxZma6dgOvEGXrJGwfIIxI6jnRwUHU10+vddlWD
 aRIcpiSjn43J+JzMg1JopDkx0g8Owt1I/Zic5MaZ5dq+819LbqAlykjDPg15r9f3kebFyiS
 gguAnOmF6V/JcZl9Szs/zP7sr0V93evDkIKhTCDiSXP/RsvI9Sn57ILBcxpS5dsN63o6moZ
 KsFCrDIZ08cbigBHcKVIKevs9ejOw/KxNZQz7PmI2S3JL92sOY/nYF8HEy8HihPq13k3M7+
 quDqrEwxZbHq6IGYg6Gu6SyR1sKtmQhADBD/Bmp62z2ATJUuLNQ834zQ09hUciSZZtW4bdk
 rqWj5ukfwBbDwakRg4tGzGPtSCN50DbtD9YDstd0W4+cqgfJi5J93J+6yLlS/ZLqG+4NfWU
 XguBGOEWHuVWNhCgAX9kgKqu8ub6HvKDbBNtNssWsDQkMS4Z6NpAJiufax+C9p0GHBFWEoy
 nVy8vqSKIRtuIXB50945mXVms2lVTBz8Gsv87VJgFNLF+5akeutC1cWeRV4eMCn8LML0gx5
 h+/4r2Q3JZ9lFg4rWTdNxYCfTIaM0OrDZqFVvOyGqlykFUaQAoXvgudTdX4G/xBwvHsU+Ma
 e3TJzzh9diTtNSSAfsg+n3KFEkduTeylMJYjR6F8Cq4D/kSHpPna2lPdWJbczLIwbzDSMSw
 +RWjw3ZhCGwVYf3GKd3imR7MbhNznY583OXd68cBnUlMhy0oql4B9S4/8fACM12xUu1Wupa
 KVdsnZ4n14YZsdrhmyYFgQ0uOdgdYVkGGuzMJCz0m1kAPEm3BxK5jB+ldYRyg8scyAHLe/e
 gPtb4BaqAZbl7vo98zqQPUdthZ/AvousB/waJEVFEmTS5KGfqytFUoyZi5q7ucB9SmRLPpU
 Q==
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

Implement the dev_reset ethdev callback and add reset detection to the
service task. Detect PF reset and high reset through AdminQ, OICR and
fwmng responses, wait for firmware cleanup, and maintain reset state.

Add the auto_reset devarg. When enabled, perform reset recovery in the
event handler thread; otherwise notify the application with the reset
event. Add prepare-for-reset and rebuild flows to stop VSI queues, clear
scheduler configuration, reinitialize AdminQ, restore LMAC PHY settings,
TSO head buffer, UDP tunnel ports, statistics and VSI configuration, and
replay flex/legacy switch filters.

Prepare for reset and trigger a PFR when closing the device, and expose
the helpers needed by the reset path.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst             |   7 +
 drivers/net/nse/nse_common.c        | 633 +++++++++++++++++++++++++++-
 drivers/net/nse/nse_common.h        |  20 +
 drivers/net/nse/nse_ethdev.c        | 198 ++++++++-
 drivers/net/nse/nse_ethdev.h        |  11 +
 drivers/net/nse/nse_fwmng.h         |  13 +
 drivers/net/nse/nse_lib.c           | 163 +++++++
 drivers/net/nse/nse_lib.h           |   7 +
 drivers/net/nse/nse_lmac_phy.c      |  83 ++++
 drivers/net/nse/nse_rxtx.c          | 116 +++++
 drivers/net/nse/nse_rxtx.h          |   4 +
 drivers/net/nse/nse_sched.c         |   2 +-
 drivers/net/nse/nse_sched.h         |   1 +
 drivers/net/nse/nse_switch.c        | 136 ++++++
 drivers/net/nse/nse_switch.h        |   4 +
 drivers/net/nse/nse_switch_legacy.c |  25 ++
 drivers/net/nse/nse_switch_legacy.h |   2 +
 drivers/net/nse/nse_type.h          |  20 +
 18 files changed, 1425 insertions(+), 20 deletions(-)

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 4c76ac55f8..9d46b5b2fc 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -29,6 +29,7 @@ Features
 - VLAN/QinQ stripping and inserting
 - Receiver Side Scaling (RSS)
 - UDP tunnel port offload
+- Device reset support
 
 Configuration
 -------------
@@ -112,3 +113,9 @@ be passed as part of EAL arguments. For example,
 
   Enable Tx report status optimization. When disabled, the RS bit is set
   on the last descriptor of every packet.
+
+- ``auto_reset`` (default **0**)
+
+  Perform reset recovery automatically when a PF reset or high reset is
+  detected. When disabled, the driver notifies the application with
+  ``RTE_ETH_EVENT_INTR_RESET``.
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 25c3d84bc5..2978634a81 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -21,7 +21,9 @@
 #include "nse_common.h"
 #include "nse_ethdev.h"
 #include "nse_switch.h"
+#include "nse_switch_legacy.h"
 #include "nse_sched.h"
+#include "nse_lib.h"
 
 #define NSE_MAX_EVENT_PENDING	16
 
@@ -48,6 +50,8 @@ static struct nse_event_handler event_handler = {
 
 static RTE_ATOMIC(uint32_t) nse_event_thread_run;
 
+static void nse_reset_notify_to_uapp(struct rte_eth_dev *dev);
+
 static uint32_t
 nse_dev_event_handle(void *param __rte_unused)
 {
@@ -70,6 +74,17 @@ nse_dev_event_handle(void *param __rte_unused)
 
 		RTE_TAILQ_FOREACH_SAFE(pos, &pending, next, tmp) {
 			TAILQ_REMOVE(&pending, pos, next);
+
+			if (pos->event == RTE_ETH_EVENT_INTR_RESET) {
+				if (nse_dev_adapter(pos->dev)->hw.devargs.auto_reset)
+					nse_reset_handle_auto_reset(pos->dev);
+				else
+					nse_reset_notify_to_uapp(pos->dev);
+
+				rte_free(pos);
+				continue;
+			}
+
 			rte_eth_dev_callback_process(pos->dev, pos->event,
 						     pos->param);
 			rte_free(pos);
@@ -207,17 +222,62 @@ static int nse_set_mac_type(struct nse_hw *hw)
 	return NSE_SUCCESS;
 }
 
-static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
+static void
+nse_print_aqm_error(struct nse_hw *hw,
+		    struct nse_fwmng_cmd_rsp_generic *cmd_rsp)
+{
+	nse_err(hw,
+		"receive AQM error event reported by FW, error_type=%d, expect core-reset happen soon",
+		cmd_rsp->rsp_buf[0]);
+}
+
+static void
+nse_print_mng_fw_evt_hex(struct nse_hw *hw,
+			 struct nse_fwmng_cmd_rsp_generic *cmd_rsp)
+{
+	nse_err(hw, "receive fw_evt_hex: %08X %08X %08X %08X",
+		cmd_rsp->rsp_buf[0], cmd_rsp->rsp_buf[1],
+		cmd_rsp->rsp_buf[2], cmd_rsp->rsp_buf[3]);
+}
+
+static void
+nse_high_reset_detect_on_fwmng(struct nse_hw *hw,
+			       struct nse_fwmng_cmd_rsp_generic *cmd_rsp)
 {
-	u16 high_reset_wait_timeout, pf_reset_wait_timeout;
+	nse_err(hw,
+		"[%s] detect high_reset (type=0x%X, who=0x%X, reset_status=0x%X, reset_reason=0x%X)",
+		__func__, cmd_rsp->rsp_buf[0], cmd_rsp->rsp_buf[1],
+		cmd_rsp->rsp_buf[2], cmd_rsp->rsp_buf[3]);
+
+	hw->high_reset_oicr_swint_count++;
+
+	if (cmd_rsp->rsp_buf[0] != 0x0)
+		nse_err(hw,
+			"\t (type=0x%X --- just handle it as CORER, anyway)",
+			cmd_rsp->rsp_buf[0]);
+
+	if (!nse_test_and_set_bit(NSE_RESET_STATE_OICR_RECV,
+				  hw->reset_state)) {
+		nse_set_bit(NSE_RESET_STATE_HIGH_RESET_CORER_RECV,
+			     hw->reset_state);
+		hw->high_reset_ongoing = true;
+		nse_set_no_poll(hw, false);
+	}
+}
+
+int nse_reset_wait_complete(struct nse_hw *hw, unsigned int wait_flags)
+{
+	unsigned int high_reset_wait_timeout, pf_reset_wait_timeout;
 	struct nse_fwmng_cmd_rsp_generic fwmng_rsp;
 	u16 tick = NSE_RESET_WAIT_TICK;
 	int status = NSE_SUCCESS;
 	u32 cnt, reg = 0;
 	u32 rsp_id;
 
-	high_reset_wait_timeout = NSE_HIGH_RESET_WAIT_TIMEOUT_BASE;
-	pf_reset_wait_timeout = NSE_PF_RESET_WAIT_TIMEOUT_BASE;
+	high_reset_wait_timeout = NSE_HIGH_RESET_WAIT_TIMEOUT_BASE *
+				   hw->devargs.timeout_scale;
+	pf_reset_wait_timeout = NSE_PF_RESET_WAIT_TIMEOUT_BASE *
+				hw->devargs.timeout_scale;
 
 	wait_flags &= ~(hw->reset_wait_flags_mask);
 
@@ -234,7 +294,8 @@ static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
 			rsp_id = NSE_FWMNG_CMD_REQ_RSP_GET_ID(fwmng_rsp.rsp);
 			if (rsp_id == NSE_FWMNG_CMD_HIGH_RESET &&
 			    fwmng_rsp.rsp_buf[2] == 0) {
-				nse_fwmng_clear_rsp(hw, true, NSE_FWMNG_CLEAR_RSP_VALID_ONLY);
+				nse_fwmng_clear_rsp(hw, true,
+						    NSE_FWMNG_CLEAR_RSP_VALID_ONLY);
 				nse_info(hw,
 					 "fwmng_rsp high_reset DONE, reset_type=%d, wait_times=%d",
 					 fwmng_rsp.rsp_buf[0], cnt);
@@ -244,7 +305,8 @@ static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
 
 		if (cnt == high_reset_wait_timeout) {
 			status = NSE_ERR_RST_FAILED;
-			nse_err(hw, "wait for fwmng_rsp high_reset DONE timeout");
+			nse_err(hw,
+				"wait for fwmng_rsp high_reset DONE timeout");
 			goto out;
 		}
 	}
@@ -305,21 +367,61 @@ static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
 static int nse_pf_reset(struct nse_hw *hw)
 {
 	u16 reset_wait_flags;
+	int status;
 	u32 reg;
 
-	PMD_INIT_FUNC_TRACE();
+	nse_ftrace(hw, NSE_DBG_SYS);
+
+	nse_set_bit(NSE_RESET_STATE_PFR_IN_PROGRESS, hw->reset_state);
+
+	nse_set_no_poll(hw, false);
+
+	hw->pfr_count++;
 
 	reg = rd32(hw, NSE_REG_CTL);
 	if (reg & NSE_REG_CTL_FRTRIG_STATUS) {
-		nse_info(hw, "FRTRIG already set (high_reset?), wait for clear");
+		nse_info(hw,
+			 "FRTRIG already set (high_reset?), wait for clear");
 	} else {
 		nse_info(hw, "write FRTRIG to trigger");
 		wr32(hw, NSE_REG_CTL, NSE_REG_CTL_SET_FRTRIG);
 	}
 
-	reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FRTRIG | NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+	reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FRTRIG |
+			   NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+
+	status = nse_reset_wait_complete(hw, reset_wait_flags);
+
+	nse_clear_reset_all_state(hw);
 
-	return nse_reset_wait_complete(hw, reset_wait_flags);
+	if (status)
+		nse_set_bit(NSE_RESET_STATE_FAILED, hw->reset_state);
+
+	return status;
+}
+
+int nse_reset(struct nse_hw *hw, enum nse_reset_req req)
+{
+	int status;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] reset_type=%d", __func__, req);
+
+	switch (req) {
+	case NSE_RESET_REQ_PFR:
+		status = nse_pf_reset(hw);
+		break;
+	default:
+		nse_err(hw, "unsupported reset_req=%d", req);
+		status = NSE_ERR_PARAM;
+		break;
+	}
+
+	return status;
+}
+
+bool nse_is_reset_any_state_set(struct nse_hw *hw)
+{
+	return nse_is_any_bit_set(hw->reset_state, NSE_RESET_STATE_NBITS);
 }
 
 bool nse_is_reset_in_progress(struct nse_hw *hw)
@@ -331,6 +433,27 @@ bool nse_is_reset_in_progress(struct nse_hw *hw)
 	       nse_is_bit_set(NSE_RESET_STATE_HIGH_RESET_CORER_RECV, hw->reset_state);
 }
 
+bool nse_is_high_reset_in_progress(struct nse_hw *hw)
+{
+	return nse_is_bit_set(NSE_RESET_STATE_OICR_RECV, hw->reset_state) ||
+	       nse_is_bit_set(NSE_RESET_STATE_HIGH_RESET_CORER_RECV,
+			      hw->reset_state);
+}
+
+void nse_clear_reset_all_state(struct nse_hw *hw)
+{
+	nse_zero_bitmap(hw->reset_state, NSE_RESET_STATE_NBITS);
+}
+
+void nse_clear_reset_in_progress_state(struct nse_hw *hw)
+{
+	nse_clear_bit(NSE_RESET_STATE_PFR_IN_PROGRESS, hw->reset_state);
+	nse_clear_bit(NSE_RESET_STATE_PFLR_IN_PROGRESS, hw->reset_state);
+	nse_clear_bit(NSE_RESET_STATE_OICR_RECV, hw->reset_state);
+	nse_clear_bit(NSE_RESET_STATE_HIGH_RESET_CORER_REQ, hw->reset_state);
+	nse_clear_bit(NSE_RESET_STATE_HIGH_RESET_CORER_RECV, hw->reset_state);
+}
+
 void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw)
 {
 	nse_info(hw, "[%s] detect high_reset", __func__);
@@ -346,6 +469,30 @@ void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw)
 	}
 }
 
+void nse_high_reset_detect_fwmng_rsp(struct nse_hw *hw)
+{
+	struct nse_fwmng_cmd_rsp_generic cmd_rsp;
+	u32 rsp_id;
+
+	memset(&cmd_rsp, 0, sizeof(cmd_rsp));
+	nse_fwmng_read_clear_rsp(hw, &cmd_rsp, false, 0);
+
+	rsp_id = NSE_FWMNG_CMD_REQ_RSP_GET_ID(cmd_rsp.rsp);
+	if (rsp_id == NSE_FWMNG_CMD_HIGH_RESET) {
+		nse_high_reset_detect_on_fwmng(hw, &cmd_rsp);
+	} else if (cmd_rsp.rsp & NSE_FWMNG_CMD_RESPONSE_FLAG) {
+		nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
+
+		if (rsp_id == NSE_FWMNG_EVT_ID_AQM_ERROR)
+			nse_print_aqm_error(hw, &cmd_rsp);
+		else if (rsp_id == NSE_FWMNG_EVT_ID_FW_EVT_HEX)
+			nse_print_mng_fw_evt_hex(hw, &cmd_rsp);
+		else
+			nse_info(hw, "[%s] unknown rsp_id = 0x%X",
+				  __func__, rsp_id);
+	}
+}
+
 /**
  * nse_aq_discover_func_caps
  * @hw: pointer to the HW struct
@@ -1404,4 +1551,468 @@ nse_get_vsi_stats(struct nse_vsi *vsi)
 	nse_per_vsi_hw_stats_raw_2_normalized(vsi);
 
 	return 0;
-}
\ No newline at end of file
+}
+
+static void
+nse_lan_reinstall_tso_hsb(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	pf->tso_hsb_usable = false;
+
+	if (!pf->tso_hsb.va)
+		return;
+
+	if (nse_aq_lan_set_tso_hsb(hw, pf->tso_hsb.pa)) {
+		nse_err(hw,
+			"[%s] FAIL: re-install tso_hsb set to HW, should not use TSO for all VSI of this PF",
+			__func__);
+	} else {
+		nse_debug(hw, NSE_DBG_LAN,
+			  "[%s] re-install tso_hsb daddr=0x%lX to HW",
+			  __func__, (unsigned long)pf->tso_hsb.pa);
+		pf->tso_hsb_usable = true;
+	}
+}
+
+static void
+nse_rebuild_pf_fw_opt_features(struct nse_pf *pf,
+			       enum nse_reset_req reset_type)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	if (!nse_is_high_reset_type(reset_type))
+		return;
+
+	if (nse_is_fw_fea_set(hw, NSE_FW_FEA_SUPPORT_LLDP)) {
+		nse_debug(hw, NSE_DBG_SYS, "[%s] handle fw-lldp", __func__);
+
+		if (nse_is_bit_set(NSE_PF_FW_LLDP_AGENT_DFLT_ENA, pf->flags))
+			(void)nse_aq_fw_lldp_agent_start_stop(hw, false);
+	}
+}
+
+void
+nse_replay_pre_init(struct nse_hw *hw, enum nse_reset_req reset_type)
+{
+	nse_debug(hw, NSE_DBG_SYS, "[%s] reset_type=%d",
+		  __func__, reset_type);
+
+	if (!nse_is_high_reset_type(reset_type))
+		return;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX)) {
+		nse_drain_sw_replay_list_flex(hw);
+		nse_replace_sw_replay_list_flex(hw);
+	}
+}
+
+void
+nse_replay_post(struct nse_hw *hw, enum nse_reset_req reset_type)
+{
+	nse_debug(hw, NSE_DBG_SYS, "[%s] reset_type=%d", __func__, reset_type);
+
+	if (!nse_is_high_reset_type(reset_type))
+		return;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		nse_drain_sw_replay_list_flex(hw);
+}
+
+static int
+nse_replay_vsi(struct nse_hw *hw, u16 vsi_handle,
+	       enum nse_reset_req reset_type)
+{
+	int status = NSE_SUCCESS;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] vsi_handle=%d, reset_type=%d",
+		  __func__, vsi_handle, reset_type);
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	if (nse_is_high_reset_type(reset_type)) {
+		if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+			status = nse_replay_vsi_all_fltr_flex(hw, vsi_handle);
+		else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+			status = nse_replay_vsi_all_fltr_legacy(hw, vsi_handle);
+	}
+
+	return status;
+}
+
+void
+nse_prepare_for_reset(struct nse_pf *pf, enum nse_reset_req reset_type,
+		      bool initiate_by_me, bool shutdown_aq)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	unsigned int reset_wait_flags;
+	struct nse_vsi *vsi;
+	int status;
+	int i;
+
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s]: reset_type=%d, high_reset_ongoing=%d, initiate_by_me=%d",
+		  __func__, reset_type, hw->high_reset_ongoing, initiate_by_me);
+
+	/* already prepared for reset */
+	if (nse_test_and_set_bit(NSE_RESET_STATE_PREPARED_FOR_RESET,
+				 hw->reset_state)) {
+		nse_debug(hw, NSE_DBG_SYS,
+			  "[%s]: previously already prepared_for_reset, return",
+			  __func__);
+		return;
+	}
+
+	hw->link_up = false;
+	nse_set_no_poll(hw, true);
+
+	nse_lmac_phy_prepare_for_reset(hw, reset_type);
+
+	if (nse_is_high_reset_type(reset_type) && !initiate_by_me) {
+		reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FWMNG |
+				   NSE_RESET_WAIT_FLAG_WAIT_FRTRIG |
+				   NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+
+		status = nse_reset_wait_complete(hw, reset_wait_flags);
+		if (status)
+			nse_debug(hw, NSE_DBG_SYS,
+				  "[%s] timeout wait_for_high_reset_fw_cleanup, continue anyway",
+				  __func__);
+	}
+
+	nse_for_each_vsi(pf, i) {
+		vsi = pf->vsi[i];
+		if (!vsi)
+			continue;
+
+		nse_vsi_clear_q_irqll_status(vsi);
+	}
+
+	nse_for_each_vsi(pf, i) {
+		vsi = pf->vsi[i];
+		if (!vsi)
+			continue;
+
+		nse_dis_vsi_under_pf_drv(hw, vsi);
+	}
+
+	if (hw->port_info)
+		nse_sched_clear_port(hw);
+
+	if (shutdown_aq)
+		nse_shutdown_adminq(hw, false);
+}
+
+static int
+nse_rebuild_reopen_main_vsi(struct nse_vsi *vsi)
+{
+	struct nse_adapter *ad = vsi->adapter;
+	struct rte_eth_dev *dev = ad->eth_dev;
+	struct nse_hw *hw = vsi->hw;
+	bool need_restart = false;
+	bool need_reconf = false;
+	int ret = 0;
+
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s] dev_configured=%d, dev_started=%d",
+		  __func__, dev->data->dev_configured, dev->data->dev_started);
+
+	if (dev->data->dev_configured)
+		need_reconf = true;
+
+	if (dev->data->dev_started)
+		need_restart = true;
+
+	if (!need_reconf && !need_restart)
+		goto out;
+
+	ret = nse_dev_stop(dev);
+	if (ret)
+		nse_warn(hw, "[%s] first stop ignore error=%d", __func__, ret);
+
+	ret = nse_dev_configure(dev);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: re-configure, ret=%d", __func__, ret);
+		goto out;
+	}
+
+	if (!need_restart)
+		goto out;
+
+	ret = nse_dev_start(dev);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: re-start, ret=%d", __func__, ret);
+		goto out;
+	}
+
+	dev->data->dev_started = 1;
+
+out:
+	nse_debug(hw, NSE_DBG_SYS, "[%s] exit %s",
+		  __func__, ret ? "FAIL" : "OK");
+
+	return ret;
+}
+
+static int
+nse_rebuild_vsi_under_pf_drv_by_type(struct nse_pf *pf,
+				     enum nse_vsi_type vsi_type,
+				     enum nse_reset_req reset_type)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_vsi *vsi;
+	int status;
+	int i, err;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] reset_type=%d, vsi_type=%d",
+		  __func__, reset_type, vsi_type);
+
+	if (vsi_type != NSE_VSI_PF && vsi_type != NSE_VSI_SWITCHDEV_CTRL) {
+		nse_err(hw, "[%s] wrong VSI type (%d) for this function",
+			__func__, vsi_type);
+		return -EINVAL;
+	}
+
+	nse_for_each_vsi(pf, i) {
+		vsi = pf->vsi[i];
+
+		if (!vsi || vsi->type != vsi_type)
+			continue;
+
+		err = nse_vsi_rebuild(hw, vsi, false);
+		if (err) {
+			nse_err(hw,
+				"[%s] FAIL: vsi_rebuild(), err=%d, VSI index %d, type %s",
+				__func__, err, vsi->idx,
+				nse_vsi_type_str(vsi_type));
+			return err;
+		}
+
+		status = nse_replay_vsi(hw, vsi->idx, reset_type);
+		if (status) {
+			nse_err(hw,
+				"[%s] FAIL: replay_vsi(), status=%s, VSI index %d, type %s",
+				__func__, nse_stat_str(status), vsi->idx,
+				nse_vsi_type_str(vsi_type));
+			return -EIO;
+		}
+
+		if (vsi->type == NSE_VSI_PF) {
+			err = nse_rebuild_reopen_main_vsi(vsi);
+			if (err) {
+				nse_err(hw,
+					"[%s] FAIL: rebuild_reopen_main_vsi(), err=%d",
+					__func__, err);
+				return err;
+			}
+		}
+
+		nse_debug(hw, NSE_DBG_SYS,
+			  "[%s] SUCCESS: VSI rebuilt. VSI index %d, type %s",
+			  __func__, vsi->idx, nse_vsi_type_str(vsi_type));
+	}
+
+	return 0;
+}
+
+int
+nse_rebuild(struct nse_pf *pf, enum nse_reset_req reset_type)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int ret = -EIO;
+	int status;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] reset_type=%d, Enter",
+		  __func__, reset_type);
+
+	status = nse_init_adminq(hw);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: init control queues", __func__);
+		return ret;
+	}
+
+	if (nse_is_high_reset_type(reset_type))
+		nse_rebuild_pf_fw_opt_features(pf, reset_type);
+
+	status = nse_clear_pf_cfg(hw);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: clear PF configuration", __func__);
+		goto err_init_ctrlq;
+	}
+
+	status = nse_sched_init(hw);
+	if (status) {
+		nse_err_s(hw, status, "[%s] FAIL: sched_init()", __func__);
+		goto err_sched_init;
+	}
+
+	status = nse_lmac_phy_rebuild(hw, reset_type);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: lmac_phy_rebuild()", __func__);
+		goto err_sched_init;
+	}
+
+	if (nse_is_high_reset_type(reset_type)) {
+		nse_lan_set_tdm_legacy_wb_mode(pf);
+		nse_lan_reinstall_tso_hsb(pf);
+		nse_udp_tunnels_init(pf);
+	}
+
+	nse_replay_pre_init(hw, reset_type);
+
+	if (nse_is_high_reset_type(reset_type)) {
+		nse_pf_reset_stats(pf);
+		nse_update_pf_stats(pf);
+	}
+
+	/* rebuild PF-main-VSI */
+	ret = nse_rebuild_vsi_under_pf_drv_by_type(pf, NSE_VSI_PF,
+						   reset_type);
+	if (ret) {
+		nse_err(hw,
+			"[%s] FAIL: rebuild_vsi_under_pf_drv_by_type(PF-main-VSI): ret=%d",
+			__func__, ret);
+		goto err_vsi_rebuild;
+	}
+
+	/* rebuild switchdev-ctrl-VSI */
+	ret = nse_rebuild_vsi_under_pf_drv_by_type(pf, NSE_VSI_SWITCHDEV_CTRL,
+						   reset_type);
+	if (ret) {
+		nse_err(hw,
+			"[%s] FAIL: rebuild_vsi_under_pf_drv_by_type(SWITCHDEV-CTRL-VSI): ret=%d",
+			__func__, ret);
+		goto err_vsi_rebuild;
+	}
+
+	status = nse_switch_rpp_set_bypass(hw, false, 0, 0);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: switch_rpp_set_bypass(false)", __func__);
+		ret = -EIO;
+		goto err_vsi_rebuild;
+	}
+
+	nse_replay_post(hw, reset_type);
+
+	nse_clear_bit(NSE_RESET_STATE_FAILED, hw->reset_state);
+
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s] reset_type=%d, DONE success", __func__, reset_type);
+
+	return 0;
+
+err_vsi_rebuild:
+err_sched_init:
+	nse_sched_cleanup_all(hw);
+
+err_init_ctrlq:
+	nse_shutdown_adminq(hw, true);
+
+	nse_set_bit(NSE_RESET_STATE_FAILED, hw->reset_state);
+
+	return -EIO;
+}
+
+static void
+nse_reset_notify_to_uapp(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+
+	nse_log(hw, NOTICE, "[%s]", __func__);
+
+	rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET, NULL);
+}
+
+void
+nse_reset_handle_auto_reset(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = dev->data->dev_private;
+	enum nse_reset_req reset_type;
+	unsigned int reset_wait_flags;
+	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
+	int status;
+	int ret;
+
+	nse_log(hw, NOTICE, "[%s]", __func__);
+
+	if (!nse_is_reset_in_progress(hw)) {
+		nse_log(hw, NOTICE, "[%s] not reset_in_progress", __func__);
+		return;
+	}
+
+	hw->link_up = false; /* in reset, consider link DOWN */
+	nse_set_no_poll(hw, true);
+
+	if (nse_is_high_reset_in_progress(hw)) {
+		nse_debug(hw, NSE_DBG_SYS,
+			  "[%s] about to reset_wait_complete(high reset)",
+			  __func__);
+		reset_type = NSE_RESET_REQ_HIGH_RESET;
+		reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FWMNG |
+				   NSE_RESET_WAIT_FLAG_WAIT_FRTRIG |
+				   NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+	} else {
+		reset_type = NSE_RESET_REQ_PFR;
+		nse_debug(hw, NSE_DBG_SYS,
+			  "[%s] about to reset_wait_complete(PF reset)",
+			  __func__);
+		reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FRTRIG |
+				   NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+	}
+
+	status = nse_reset_wait_complete(hw, reset_wait_flags);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: reset_wait_complete()", __func__);
+		goto exit_fail;
+	}
+
+	nse_prepare_for_reset(pf, reset_type, false, true);
+
+	mdelay(500); /* wait a while */
+
+	nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
+
+	nse_clear_reset_all_state(hw);
+
+	nse_set_bit(NSE_RESET_STATE_IN_AUTO_RESET_REBUILD, hw->reset_state);
+
+	hw->high_reset_ongoing = false;
+
+	nse_set_no_poll(hw, false);
+
+	ret = nse_rebuild(pf, reset_type);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rebuild(), ret=%d", __func__, ret);
+		goto exit_fail;
+	}
+
+	nse_clear_reset_all_state(hw);
+	nse_set_no_poll(hw, false);
+
+	nse_pf_enable_irq0(pf);
+	nse_service_task_restart(pf);
+
+	nse_log(hw, NOTICE, "[%s] OK", __func__);
+
+	nse_clear_reset_all_state(hw);
+	nse_set_no_poll(hw, false);
+
+	return;
+
+exit_fail:
+	nse_err(hw,
+		"[%s] FAIL, throw exception up to uapp for rte_eth_dev_reset()",
+		__func__);
+
+	nse_clear_reset_all_state(hw);
+	nse_set_bit(NSE_RESET_STATE_FAILED, hw->reset_state);
+
+	nse_reset_notify_to_uapp(dev);
+}
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 650695438c..14edbf572a 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -4,6 +4,8 @@
 #ifndef _NSE_COMMON_H_
 #define _NSE_COMMON_H_
 
+struct rte_eth_dev;
+
 #define NSE_RESET_WAIT_FLAG_WAIT_FRTRIG		BIT(0)
 /*
  * WAIT_FWMNG is meaningful for high reset only. Waiting for it after any
@@ -37,12 +39,30 @@ bool nse_is_fw_fea_set(struct nse_hw *hw, unsigned int f);
 int nse_init_fw_conf(struct nse_hw *hw);
 
 int nse_lmac_phy_init_early(struct nse_hw *hw);
+void nse_lmac_phy_prepare_for_reset(struct nse_hw *hw,
+				    enum nse_reset_req reset_type);
+int nse_lmac_phy_rebuild(struct nse_hw *hw, enum nse_reset_req reset_type);
 
 int nse_init_pf(struct nse_pf *pf);
 void nse_deinit_pf(struct nse_pf *pf);
 
+int nse_reset(struct nse_hw *hw, enum nse_reset_req req);
+int nse_reset_wait_complete(struct nse_hw *hw, unsigned int wait_flags);
+bool nse_is_reset_any_state_set(struct nse_hw *hw);
 bool nse_is_reset_in_progress(struct nse_hw *hw);
+bool nse_is_high_reset_in_progress(struct nse_hw *hw);
+void nse_clear_reset_all_state(struct nse_hw *hw);
+void nse_clear_reset_in_progress_state(struct nse_hw *hw);
 void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw);
+void nse_high_reset_detect_fwmng_rsp(struct nse_hw *hw);
+
+void nse_replay_pre_init(struct nse_hw *hw, enum nse_reset_req reset_type);
+void nse_replay_post(struct nse_hw *hw, enum nse_reset_req reset_type);
+
+void nse_prepare_for_reset(struct nse_pf *pf, enum nse_reset_req reset_type,
+			   bool initiate_by_me, bool shutdown_aq);
+int nse_rebuild(struct nse_pf *pf, enum nse_reset_req reset_type);
+void nse_reset_handle_auto_reset(struct rte_eth_dev *dev);
 
 int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
 			      u16 vsi_abs_num, u8 ll_tc_map);
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 9ff49ecb1c..11c2b1d637 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -16,6 +16,7 @@
 #include "nse_type.h"
 #include "nse_hw_reg.h"
 #include "nse_logs.h"
+#include "nse_fwmng.h"
 #include "nse_common.h"
 #include "nse_ethdev.h"
 #include "nse_switch.h"
@@ -35,6 +36,7 @@
 #define NSE_SCH_TREE_SCHEME_ARG		"sch_tree_scheme"
 #define NSE_LAN_DESC_CACHE_ARG		"lan_desc_cache"
 #define NSE_LAN_TX_RS_ARG		"lan_tx_rs"
+#define NSE_ENABLE_AUTO_RESET_ARG	"auto_reset"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
@@ -48,6 +50,7 @@ static const char * const nse_valid_devargs[] = {
 	NSE_SCH_TREE_SCHEME_ARG,
 	NSE_LAN_DESC_CACHE_ARG,
 	NSE_LAN_TX_RS_ARG,
+	NSE_ENABLE_AUTO_RESET_ARG,
 	NULL
 };
 
@@ -232,6 +235,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 		{ NSE_SCH_TREE_SCHEME_ARG, parse_u32_base10, &hw->devargs.sch_tree_scheme},
 		{ NSE_LAN_DESC_CACHE_ARG, parse_u32_base10, &hw->devargs.lan_desc_cache},
 		{ NSE_LAN_TX_RS_ARG, parse_bool, &hw->devargs.lan_tx_rs},
+		{ NSE_ENABLE_AUTO_RESET_ARG, parse_bool, &hw->devargs.auto_reset },
 		{ NULL, NULL, NULL }
 	};
 
@@ -247,6 +251,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	hw->devargs.sch_tree_scheme = NSE_SCH_TREE_SCHEME_10_LAYERS;
 	hw->devargs.lan_desc_cache = NSE_LAN_DESC_CACHE_RX;
 	hw->devargs.lan_tx_rs = 1;
+	hw->devargs.auto_reset = 0;
 
 	if (devargs == NULL)
 		return 0;
@@ -509,7 +514,7 @@ nse_pf_stats_update_ms(struct nse_pf *pf)
  * nse_update_pf_stats - Update PF port stats counters
  * @pf: PF whose stats needs to be updated
  */
-static void
+void
 nse_update_pf_stats(struct nse_pf *pf)
 {
 	struct nse_hw *hw = nse_pf_hw(pf);
@@ -1626,7 +1631,7 @@ nse_set_no_poll(struct nse_hw *hw, bool link_change)
 				 hw->reset_state));
 }
 
-static void
+void
 nse_pf_enable_irq0(struct nse_pf *pf)
 {
 	struct nse_hw *hw = &pf->adapter->hw;
@@ -1671,7 +1676,7 @@ nse_pf_enable_irq0(struct nse_pf *pf)
 	nse_flush(hw);
 }
 
-static void
+void
 nse_pf_disable_irq0(struct nse_pf *pf)
 {
 	struct nse_hw *hw = &pf->adapter->hw;
@@ -1865,10 +1870,100 @@ nse_service_task_complete(struct nse_pf *pf)
 	nse_clear_bit(NSE_SERVICE_SCHED, pf->state);
 }
 
+static bool
+nse_reset_detect_subtask(struct nse_pf *pf)
+{
+	unsigned int detect_high_reset_timeout;
+	struct nse_hw *hw = nse_pf_hw(pf);
+	u32 regval = 0;
+	unsigned int i;
+
+	detect_high_reset_timeout = hw->devargs.timeout_scale * 500;
+
+	if (nse_is_high_reset_in_progress(hw)) {
+		nse_info(hw,
+			 "[%s] already detect high reset, maybe by OICR->CORER",
+			 __func__);
+		return true;
+	}
+
+	if (nse_is_reset_in_progress(hw))
+		return false;
+
+	nse_high_reset_detect_fwmng_rsp(hw);
+	if (nse_is_high_reset_in_progress(hw)) {
+		nse_info(hw,
+			 "[%s] high_reset_detect_fwmng_rsp() detect high reset",
+			 __func__);
+		return true;
+	}
+
+	/* Adminq suddenly disabled, might be PFLR: FW cleanup disables it. */
+	if (!nse_check_sq_alive(hw, &hw->adminq.sq)) {
+		regval = rd32(hw, hw->adminq.sq.len);
+
+		nse_info(hw,
+			 "[%s] adminq suddenly disabled or broken (sq_len=0x%X), likely PFLR",
+			 __func__, regval);
+		nse_info(hw,
+			 "[%s] further detect if caused by high_reset", __func__);
+
+		/* detect again, in case we happen to miss in first detect */
+		for (i = 0; i < detect_high_reset_timeout; i++) {
+			nse_debug(hw, NSE_DBG_SYS,
+				  "[%s] detect possible high_reset for %d/%d times",
+				  __func__, i, detect_high_reset_timeout);
+
+			mdelay(NSE_RESET_WAIT_TICK);
+
+			nse_high_reset_detect_fwmng_rsp(hw);
+
+			if (nse_is_high_reset_in_progress(hw)) {
+				nse_info(hw,
+					 "[%s] further detect it is actually a high_reset",
+					 __func__);
+				break;
+			}
+		}
+
+		/* no high reset detected, then it is really PFLR */
+		if (!nse_is_high_reset_in_progress(hw)) {
+			nse_info(hw,
+				 "[%s] high_reset not detected, should be a PFLR",
+				 __func__);
+			nse_set_bit(NSE_RESET_STATE_PFLR_IN_PROGRESS,
+				    hw->reset_state);
+		}
+
+		return true;
+	}
+
+	return false;
+}
+
 static void
 nse_service_task(void *cb_arg)
 {
 	struct nse_pf *pf = (struct nse_pf *)cb_arg;
+	struct nse_adapter *ad = pf->adapter;
+	struct nse_hw *hw = &ad->hw;
+	bool in_reset;
+
+	in_reset = nse_reset_detect_subtask(pf);
+	if (in_reset) {
+		nse_info(hw,
+			 "[%s] reset_detect_subtask() detects something",
+			 __func__);
+
+		hw->link_up = false; /* in reset, force link down */
+		nse_set_no_poll(hw, true);
+
+		nse_service_task_stop(pf);
+
+		nse_dev_event_post(ad->eth_dev, RTE_ETH_EVENT_INTR_RESET,
+				   NULL, 0);
+		return;
+	}
 
 	nse_clean_adminq_subtask(pf);
 
@@ -1914,7 +2009,7 @@ nse_service_timer(void *cb_arg)
 			  &nse_service_timer, (void *)pf);
 }
 
-static int
+int
 nse_service_task_restart(struct nse_pf *pf)
 {
 	struct nse_hw *hw = nse_pf_hw(pf);
@@ -1940,7 +2035,7 @@ nse_service_task_restart(struct nse_pf *pf)
 	return ret;
 }
 
-static void
+void
 nse_service_task_stop(struct nse_pf *pf)
 {
 	struct nse_hw *hw = nse_pf_hw(pf);
@@ -2373,7 +2468,7 @@ nse_pci_probe_first(struct rte_pci_device *pci_dev)
 	return ret;
 }
 
-static int
+int
 nse_dev_configure(struct rte_eth_dev *dev)
 {
 	struct nse_adapter *ad = nse_dev_adapter(dev);
@@ -2577,7 +2672,7 @@ nse_dev_set_link_down(struct rte_eth_dev *dev)
 	return 0;
 }
 
-static int
+int
 nse_dev_stop(struct rte_eth_dev *dev)
 {
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
@@ -2611,7 +2706,7 @@ nse_dev_stop(struct rte_eth_dev *dev)
 	return 0;
 }
 
-static int
+int
 nse_dev_start(struct rte_eth_dev *dev)
 {
 	struct nse_adapter *ad = nse_dev_adapter(dev);
@@ -2664,8 +2759,10 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	struct nse_adapter *ad = dev->data->dev_private;
+	enum nse_reset_req reset_type;
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
+	bool initiate_by_me;
 	int ret;
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
@@ -2687,6 +2784,16 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	if (ret)
 		return ret;
 
+	if (nse_is_high_reset_in_progress(hw)) {
+		reset_type = NSE_RESET_REQ_HIGH_RESET;
+		initiate_by_me = false;
+	} else {
+		reset_type = NSE_RESET_REQ_PFR;
+		initiate_by_me = true;
+	}
+
+	nse_prepare_for_reset(pf, reset_type, initiate_by_me, false);
+
 	nse_free_queues(dev);
 	nse_vsi_release_all(pf);
 	nse_clear_interrupt_scheme(pf);
@@ -2700,6 +2807,9 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
 
+	/* a PFR, just for completeness; above cleanup is enough */
+	nse_reset(hw, NSE_RESET_REQ_PFR);
+
 	return 0;
 }
 
@@ -3042,6 +3152,76 @@ nse_dev_uninit(struct rte_eth_dev *dev)
 	return __nse_dev_close(dev);
 }
 
+static int
+nse_dev_reset(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	unsigned int reset_wait_flags;
+	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
+	int status;
+	int ret;
+
+	nse_ftrace(hw, NSE_DBG_SYS);
+
+	hw->link_up = false; /* in reset, consider link DOWN */
+	nse_set_no_poll(hw, true);
+
+	reset_wait_flags = NSE_RESET_WAIT_FLAG_WAIT_FRTRIG |
+			   NSE_RESET_WAIT_FLAG_WAIT_ST_MNG;
+
+	if (nse_is_high_reset_in_progress(hw))
+		reset_wait_flags |= NSE_RESET_WAIT_FLAG_WAIT_FWMNG;
+
+	status = nse_reset_wait_complete(hw, reset_wait_flags);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: reset_wait_complete()", __func__);
+		goto fail;
+	}
+
+	nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
+
+	hw->reset_wait_flags_mask = NSE_RESET_WAIT_FLAG_WAIT_FWMNG;
+
+	nse_pf_disable_irq0(pf);
+
+	nse_service_task_stop(pf);
+
+	mdelay(100);
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] begin: dev_uninit()", __func__);
+
+	ret = nse_dev_uninit(dev);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: dev_uninit(), ret=%d", __func__, ret);
+		goto fail;
+	}
+
+	/* MUST clear state AGAIN before init() */
+	nse_clear_reset_all_state(hw);
+
+	hw->high_reset_ongoing = false;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] begin: dev_init()", __func__);
+
+	ret = nse_dev_init(dev, NULL);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: dev_init(), ret=%d", __func__, ret);
+		goto fail;
+	}
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] done.", __func__);
+
+	return 0;
+
+fail:
+	nse_clear_reset_all_state(hw);
+	nse_set_bit(NSE_RESET_STATE_FAILED, hw->reset_state);
+
+	return -ENXIO;
+}
+
 static int
 nse_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 	      struct rte_pci_device *pci_dev)
@@ -3101,6 +3281,7 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.dev_configure = nse_dev_configure,
 	.dev_start = nse_dev_start,
 	.dev_stop = nse_dev_stop,
+	.dev_reset = nse_dev_reset,
 	.dev_close = nse_dev_close,
 	.dev_set_link_up = nse_dev_set_link_up,
 	.dev_set_link_down = nse_dev_set_link_down,
@@ -3163,6 +3344,7 @@ RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_SCH_TREE_SCHEME_ARG "=<8|10>"
 			      NSE_LAN_DESC_CACHE_ARG "=<1|2|3>"
 			      NSE_LAN_TX_RS_ARG "=<0|1>"
+			      NSE_ENABLE_AUTO_RESET_ARG "=<0|1>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index eaf991ee65..f4dfaa3093 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -127,6 +127,17 @@ int nse_atomic_write_link_status(struct rte_eth_dev *dev,
 #define NSE_SERVICE_TASK_PERIOD		10	/* 10 usec, very soon */
 
 int nse_service_task_schedule(struct nse_pf *pf);
+int nse_service_task_restart(struct nse_pf *pf);
+void nse_service_task_stop(struct nse_pf *pf);
+
+void nse_pf_enable_irq0(struct nse_pf *pf);
+void nse_pf_disable_irq0(struct nse_pf *pf);
+
+void nse_update_pf_stats(struct nse_pf *pf);
+
+int nse_dev_configure(struct rte_eth_dev *dev);
+int nse_dev_start(struct rte_eth_dev *dev);
+int nse_dev_stop(struct rte_eth_dev *dev);
 
 int nse_dev_event_handler_init(void);
 void nse_dev_event_handler_fini(void);
diff --git a/drivers/net/nse/nse_fwmng.h b/drivers/net/nse/nse_fwmng.h
index 77b0b05379..c9e1326ca1 100644
--- a/drivers/net/nse/nse_fwmng.h
+++ b/drivers/net/nse/nse_fwmng.h
@@ -9,6 +9,7 @@
 
 enum nse_fwmng_cmd_category {
 	NSE_FWMNG_CMD_CATEGORY_RESET			= 0x4,
+	NSE_FWMNG_CMD_CATEGORY_MISC			= 0x6,
 	NSE_FWMNG_CMD_CATEGORY_MAX			= 0x7,
 };
 
@@ -17,8 +18,20 @@ enum nse_fwmng_cmd_category_high_reset_subcodes {
 	NSE_FWMNG_CMD_AQM_ERROR				= 0x2,
 };
 
+enum nse_fwmng_cmd_category_misc_subcodes {
+	NSE_FWMNG_CMD_EXT				= 0x0,
+	NSE_FWMNG_CMD_TX_TS_EVT				= 0x1,
+	NSE_FWMNG_CMD_FW_EVT_HEX			= 0x2,
+};
+
+#define NSE_FWMNG_CMD_RESPONSE_FLAG			0x80
+
 #define NSE_FWMNG_CMD_HIGH_RESET \
 	NSE_FWMNG_CMD_CODE(NSE_FWMNG_CMD_CATEGORY_RESET, NSE_FWMNG_CMD_HIGH_RESET)
+#define NSE_FWMNG_EVT_ID_AQM_ERROR \
+	NSE_FWMNG_CMD_CODE(NSE_FWMNG_CMD_CATEGORY_RESET, NSE_FWMNG_CMD_AQM_ERROR)
+#define NSE_FWMNG_EVT_ID_FW_EVT_HEX \
+	NSE_FWMNG_CMD_CODE(NSE_FWMNG_CMD_CATEGORY_MISC, NSE_FWMNG_CMD_FW_EVT_HEX)
 
 struct nse_fwmng_cmd_rsp_generic {
 	u32 rsp;
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index b56a1c4e8f..de4513ab8d 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -13,6 +13,7 @@
 #include "nse_lib.h"
 #include "nse_common.h"
 #include "nse_hw_reg.h"
+#include "nse_rxtx.h"
 #include "nse_vsi_vlan.h"
 
 const char *nse_vsi_type_str(enum nse_vsi_type vsi_type)
@@ -2426,6 +2427,168 @@ int nse_setup_pf_sw(struct nse_pf *pf)
 	return -EIO;
 }
 
+void
+nse_vsi_reset_stats(struct nse_vsi *vsi)
+{
+	memset(&vsi->hw_stats_prev, 0, sizeof(vsi->hw_stats_prev));
+	memset(&vsi->hw_stats_new, 0, sizeof(vsi->hw_stats_new));
+	memset(&vsi->hw_stats_raw, 0, sizeof(vsi->hw_stats_raw));
+	vsi->hw_stats_prev_loaded = false;
+}
+
+void
+nse_pf_reset_stats(struct nse_pf *pf)
+{
+	/* Clear all stats counters */
+	memset(&pf->stats_prev, 0, sizeof(pf->stats_prev));
+	memset(&pf->stats_new, 0, sizeof(pf->stats_new));
+	pf->stat_prev_loaded = false;
+}
+
+int
+nse_vsi_rebuild(struct nse_hw *hw, struct nse_vsi *vsi, bool init_vsi)
+{
+	int ret;
+
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s] vsi (rel_id=%d, abs_id=%d), type=%s, init_vsi=%d",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+		  nse_vsi_type_str(vsi->type), init_vsi);
+
+	nse_vsi_init_vlan_ops(vsi);
+
+	nse_rm_vsi_lan_cfg(vsi, vsi->idx);
+
+	nse_vsi_set_tc_cfg(vsi);
+
+	/* Initialize VSI struct elements and update VSI in FW */
+	ret = nse_vsi_init(vsi, init_vsi);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: vsi_init(idx=%d, type=%s), ret=%d",
+			__func__, vsi->idx, nse_vsi_type_str(vsi->type), ret);
+		return ret;
+	}
+
+	ret = nse_vsi_rss_cfg_dflt(vsi, false);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_cfg_dflt(), ret=%d", __func__, ret);
+		return ret;
+	}
+
+	ret = nse_cfg_vsi_lan(vsi);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: cfg_vsi_lan(), ret=%d", __func__, ret);
+		return -EIO;
+	}
+
+	nse_vsi_reset_stats(vsi);
+
+	return 0;
+}
+
+void
+nse_vsi_clear_q_irqll_status(struct nse_vsi *vsi)
+{
+	struct nse_ring *q;
+	int i;
+
+	if (vsi->rx_rings) {
+		for (i = 0; i < vsi->alloc_rxq; i++) {
+			q = vsi->rx_rings[i];
+			if (q)
+				q->already_in_irqll = false;
+		}
+	}
+
+	if (vsi->tx_rings) {
+		for (i = 0; i < vsi->alloc_txq; i++) {
+			q = vsi->tx_rings[i];
+			if (q)
+				q->already_in_irqll = false;
+		}
+	}
+}
+
+int
+nse_down(struct nse_hw *hw, struct nse_vsi *vsi)
+{
+	int vlan_err, tx_err = 0, txcq_err = 0, rx_err = 0;
+	bool tdm_rdm_stopped = false;
+
+	nse_debug(hw, NSE_DBG_LAN, "[%s] vsi=(rel_id:%d, abs_id=%d)",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num);
+
+	if (vsi->type == NSE_VSI_PF) {
+		hw->link_up = false;
+		nse_set_no_poll(hw, true);
+
+		vlan_err = nse_vsi_del_vlan_zero(vsi);
+		if (vlan_err)
+			nse_warn(hw,
+				 "[%s]: vsi_del_vlan_zero(), VSI(abs_id=%d, rel_id=%d) error %d",
+				 __func__, vsi->vsi_abs_num, vsi->vsi_rel_num,
+				 vlan_err);
+	}
+
+	nse_vsi_dis_irq(vsi);
+
+	/* If in PFLR, then FW should have stopped all Q */
+	if (nse_is_bit_set(NSE_RESET_STATE_PFLR_IN_PROGRESS, hw->reset_state))
+		tdm_rdm_stopped = true;
+
+	if (hw->high_reset_ongoing)
+		tdm_rdm_stopped = true;
+
+	tx_err = nse_vsi_stop_tx_rings(vsi, tdm_rdm_stopped);
+	if (tx_err)
+		nse_warn(hw,
+			 "[%s]: Failed stop Tx rings, VSI(abs_id=%d, rel_id=%d) error %d",
+			 __func__, vsi->vsi_abs_num, vsi->vsi_rel_num, tx_err);
+
+	txcq_err = nse_vsi_stop_txcq_rings(vsi, tdm_rdm_stopped);
+	if (txcq_err)
+		nse_warn(hw,
+			 "[%s]: Failed stop TxCQ rings, VSI(abs_id=%d, rel_id=%d) error %d",
+			 __func__, vsi->vsi_abs_num, vsi->vsi_rel_num, txcq_err);
+
+	rx_err = nse_vsi_stop_rx_rings(vsi, tdm_rdm_stopped);
+	if (rx_err)
+		nse_warn(hw,
+			 "[%s]: Failed stop Rx rings, VSI(abs_id=%d, rel_id=%d) error %d",
+			 __func__, vsi->vsi_abs_num, vsi->vsi_rel_num, rx_err);
+
+	if (tx_err || txcq_err || rx_err)
+		return -EIO;
+
+	nse_vsi_reset_stats(vsi);
+
+	return 0;
+}
+
+void
+nse_vsi_close(struct nse_hw *hw, struct nse_vsi *vsi)
+{
+	nse_debug(hw, NSE_DBG_LAN, "[%s] vsi=(rel_id:%d, abs_id=%d)",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num);
+
+	nse_down(hw, vsi);
+}
+
+void
+nse_dis_vsi_under_pf_drv(struct nse_hw *hw, struct nse_vsi *vsi)
+{
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s] vsi (rel_id=%d, abs_id=%d), vsi_type=%s",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+		  nse_vsi_type_str(vsi->type));
+
+	if (vsi->type != NSE_VSI_PF &&
+	    vsi->type != NSE_VSI_SWITCHDEV_CTRL)
+		return;
+
+	nse_vsi_close(hw, vsi);
+}
+
 int nse_vsi_update_switch(struct nse_vsi *vsi,
 			  void (*fill)(struct nse_vsi_ctx *))
 {
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index 8fa76a3d3f..9ee432b952 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -93,6 +93,13 @@ int nse_update_vsi(struct nse_hw *hw, u16 vsi_handle,
 void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi);
 void nse_vsi_release_all(struct nse_pf *pf);
 void nse_vsi_dis_irq(struct nse_vsi *vsi);
+void nse_vsi_reset_stats(struct nse_vsi *vsi);
+void nse_pf_reset_stats(struct nse_pf *pf);
+int nse_vsi_rebuild(struct nse_hw *hw, struct nse_vsi *vsi, bool init_vsi);
+void nse_vsi_clear_q_irqll_status(struct nse_vsi *vsi);
+int nse_down(struct nse_hw *hw, struct nse_vsi *vsi);
+void nse_vsi_close(struct nse_hw *hw, struct nse_vsi *vsi);
+void nse_dis_vsi_under_pf_drv(struct nse_hw *hw, struct nse_vsi *vsi);
 int nse_get_res(struct nse_res_tracker *res, u16 needed, u16 id, u16 *index);
 void nse_free_res(struct nse_res_tracker *res, u16 index, u16 id);
 int nse_setup_pf_sw(struct nse_pf *pf);
diff --git a/drivers/net/nse/nse_lmac_phy.c b/drivers/net/nse/nse_lmac_phy.c
index f43add9095..4f25440437 100644
--- a/drivers/net/nse/nse_lmac_phy.c
+++ b/drivers/net/nse/nse_lmac_phy.c
@@ -3993,3 +3993,86 @@ void nse_lmac_phy_subtask(struct nse_pf *pf)
 out:
 	nse_lmac_phy_unlock(hw);
 }
+
+void
+nse_lmac_phy_prepare_for_reset(struct nse_hw *hw,
+				 enum nse_reset_req reset_type)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] enter, reset_type=%d",
+		  __func__, reset_type);
+
+	nse_lmac_phy_lock(hw);
+
+	nse_ephy_reset_info(hw, true);
+
+	lpinfo->dyn_flags = LMAC_PHY_DYN_FLAG_NOT_RUN_SUBTASK;
+	lpinfo->prev_notify_link_down = false;
+
+	nse_lmac_phy_unlock(hw);
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] exit", __func__);
+}
+
+int
+nse_lmac_phy_rebuild(struct nse_hw *hw, enum nse_reset_req reset_type)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	int status = NSE_SUCCESS;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] enter, reset_type=%d",
+		  __func__, reset_type);
+
+	nse_lmac_phy_lock(hw);
+
+	if (nse_is_high_reset_type(reset_type)) {
+		status = nse_aq_eth_stop_an_and_set_link(hw);
+		if (status) {
+			nse_err_s(hw, status,
+				  "[%s] FAIL: aq_eth_stop_an_and_set_link()",
+				  __func__);
+			goto out;
+		}
+
+		status = nse_lmac_set_basic_cfg(hw);
+		if (status) {
+			nse_err_s(hw, status,
+				  "[%s] FAIL: lmac_set_basic_cfg()", __func__);
+			goto out;
+		}
+
+		/* set LAN/WoL address to HW */
+		if (!hw->is_mh_dpu_secondary_pf) {
+			u16 wflags;
+
+			wflags = NSE_AQC_MAN_MAC_WFLAG_UPDATE_LMAC_ADDR;
+			if (nse_is_hw_static_fea_set(hw,
+						     NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL))
+				wflags |= NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_ADDR;
+
+			(void)nse_aq_manage_mac_write(hw,
+						     hw->port_info->mac.lan_addr,
+						     wflags, 0);
+		}
+	}
+
+	if (lpinfo->an_info.an_supported)
+		lpinfo->an_info.an_enabled_changed = true;
+
+	lpinfo->prev_notify_link_down = false;
+
+	lpinfo->link_down_retry_whole_subtask_prev = rte_get_timer_cycles();
+
+	lpinfo->dyn_flags = (LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS |
+			     LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN |
+			     LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+
+out:
+	nse_lmac_phy_unlock(hw);
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] exit, status=%d",
+		  __func__, status);
+
+	return status;
+}
diff --git a/drivers/net/nse/nse_rxtx.c b/drivers/net/nse/nse_rxtx.c
index f67ad3a481..cb69915e6a 100644
--- a/drivers/net/nse/nse_rxtx.c
+++ b/drivers/net/nse/nse_rxtx.c
@@ -17,6 +17,12 @@
 #include "nse_hw_reg.h"
 #include "nse_ptype.h"
 
+static int nse_vsi_stop_tx_ring(struct nse_ring *ring,
+				struct nse_tx_ring_meta *txr_meta,
+				bool tdm_stopped);
+static void nse_fill_tx_ring_meta(struct nse_vsi *vsi, struct nse_ring *ring,
+				  struct nse_tx_ring_meta *txr_meta);
+
 static int
 nse_vsi_cfg_rx_ring(struct nse_ring *ring)
 {
@@ -192,6 +198,116 @@ nse_vsi_stop_txcq_ring_by_idx(struct nse_vsi *vsi, u16 q_idx, bool tdm_stopped)
 	return nse_vsi_stop_txcq_ring(vsi, ring, tdm_stopped);
 }
 
+int
+nse_vsi_stop_txcq_rings(struct nse_vsi *vsi, bool tdm_stopped)
+{
+	struct nse_ring **rings = vsi->txcq_rings;
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0;
+	int q_idx;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return ret;
+
+	nse_debug(hw, NSE_DBG_LAN,
+		  "[%s] vsi=(rel_id:%d, abs_id=%d), num_txcq=%d, tdm_stopped=%d",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num, vsi->num_txcq,
+		  tdm_stopped);
+
+	if (!vsi->num_txcq)
+		return ret;
+
+	if (!rings) {
+		nse_err(hw, "[%s] BAD: rings = NULL ?", __func__);
+		return -EINVAL;
+	}
+
+	for (q_idx = 0; q_idx < vsi->num_txcq; q_idx++) {
+		if (!rings[q_idx])
+			continue;
+
+		ret = nse_vsi_stop_txcq_ring(vsi, rings[q_idx], tdm_stopped);
+		if (ret)
+			nse_warn(hw, "[%s] FAIL: vsi_stop_txcq_ring(q_idx=%d)",
+				 __func__, q_idx);
+	}
+
+	return ret;
+}
+
+int
+nse_vsi_stop_tx_rings(struct nse_vsi *vsi, bool tdm_stopped)
+{
+	struct nse_ring **rings = vsi->tx_rings;
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0;
+	int q_idx;
+
+	nse_debug(hw, NSE_DBG_LAN,
+		  "[%s] vsi=(rel_id=%d, abs_id=%d), num_txq=%d, tdm_stopped=%d",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num, vsi->num_txq,
+		  tdm_stopped);
+
+	if (!vsi->num_txq)
+		return ret;
+
+	if (!rings) {
+		nse_err(hw, "[%s] BAD: rings = NULL ?", __func__);
+		return -EINVAL;
+	}
+
+	for (q_idx = (vsi->num_txq - 1); q_idx >= 0; q_idx--) {
+		struct nse_tx_ring_meta txr_meta = { };
+
+		if (!rings[q_idx]) {
+			nse_err(hw, "[%s] BAD: rings[q_idx=%d] = NULL ?",
+				__func__, q_idx);
+			return -EINVAL;
+		}
+
+		nse_fill_tx_ring_meta(vsi, rings[q_idx], &txr_meta);
+
+		ret = nse_vsi_stop_tx_ring(rings[q_idx], &txr_meta, tdm_stopped);
+		if (ret) {
+			nse_err(hw,
+				"[%s] FAIL: vsi_stop_tx_ring(rings[q_idx=%d]), ret=%d",
+				__func__, q_idx, ret);
+			return ret;
+		}
+	}
+
+	return ret;
+}
+
+int
+nse_vsi_stop_rx_rings(struct nse_vsi *vsi, bool rdm_stopped)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_ring *ring;
+	int ret = 0;
+	u16 i;
+
+	nse_debug(hw, NSE_DBG_LAN,
+		  "[%s] vsi=(rel_id=%d, abs_id=%d), rdm_stopped=%d",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num, rdm_stopped);
+
+	for (i = 0; i < vsi->num_rxq; i++) {
+		ring = vsi->rx_rings[i];
+		if (!ring)
+			continue;
+
+		ret = nse_vsi_stop_rx_ring(ring, rdm_stopped);
+		if (ret) {
+			nse_err(hw,
+				"[%s] FAIL: vsi_stop_rx_ring(ena=FALSE, i=%d), ret=%d",
+				__func__, i, ret);
+			break;
+		}
+	}
+
+	return ret;
+}
+
 static int
 nse_vsi_start_txcq_ring(struct nse_vsi *vsi, struct nse_ring *ring)
 {
diff --git a/drivers/net/nse/nse_rxtx.h b/drivers/net/nse/nse_rxtx.h
index e8efd18939..ae4f36fe9e 100644
--- a/drivers/net/nse/nse_rxtx.h
+++ b/drivers/net/nse/nse_rxtx.h
@@ -199,6 +199,10 @@ int nse_rx_queue_stop(struct rte_eth_dev *dev, u16 queue_id);
 int nse_tx_queue_start(struct rte_eth_dev *dev, u16 queue_id);
 int nse_tx_queue_stop(struct rte_eth_dev *dev, u16 queue_id);
 
+int nse_vsi_stop_tx_rings(struct nse_vsi *vsi, bool tdm_stopped);
+int nse_vsi_stop_txcq_rings(struct nse_vsi *vsi, bool tdm_stopped);
+int nse_vsi_stop_rx_rings(struct nse_vsi *vsi, bool rdm_stopped);
+
 void nse_dev_rx_queue_release(struct rte_eth_dev *dev, u16 qid);
 void nse_dev_tx_queue_release(struct rte_eth_dev *dev, u16 qid);
 int nse_dev_rx_queue_setup(struct rte_eth_dev *dev, u16 queue_idx, u16 nb_desc,
diff --git a/drivers/net/nse/nse_sched.c b/drivers/net/nse/nse_sched.c
index a216f87f8a..530be05d74 100644
--- a/drivers/net/nse/nse_sched.c
+++ b/drivers/net/nse/nse_sched.c
@@ -1974,7 +1974,7 @@ static void nse_sched_clear_tx_topo(struct nse_hw *hw)
 	}
 }
 
-static void nse_sched_clear_port(struct nse_hw *hw)
+void nse_sched_clear_port(struct nse_hw *hw)
 {
 	struct nse_sched_info *si;
 
diff --git a/drivers/net/nse/nse_sched.h b/drivers/net/nse/nse_sched.h
index 388f0a37d6..218f8cccf2 100644
--- a/drivers/net/nse/nse_sched.h
+++ b/drivers/net/nse/nse_sched.h
@@ -59,6 +59,7 @@ static inline bool is_forward_twin(u32 prev_tnid, u32 next_tnid)
 }
 
 int nse_sched_init(struct nse_hw *hw);
+void nse_sched_clear_port(struct nse_hw *hw);
 void nse_sched_cleanup_all(struct nse_hw *hw);
 
 struct nse_sched_node *nse_sched_get_tc_node(struct nse_sched_info *si, u8 tc);
diff --git a/drivers/net/nse/nse_switch.c b/drivers/net/nse/nse_switch.c
index ca2ee5cf03..0700b61fa8 100644
--- a/drivers/net/nse/nse_switch.c
+++ b/drivers/net/nse/nse_switch.c
@@ -1553,6 +1553,142 @@ nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle)
 				 NSE_SW_LKUP_PROMISC_VLAN);
 }
 
+/**
+ * nse_replay_vsi_fltr - Replay filters for requested VSI
+ * @hw: pointer to the hardware structure
+ * @sw: pointer to switch info struct for which function replays filters
+ * @vsi_handle: driver VSI handle
+ * @lut_id: lut ID for which rules need to be replayed
+ * @list_head: list for which filters need to be replayed
+ */
+static int
+nse_replay_vsi_fltr(struct nse_hw *hw, struct nse_switch_info *sw,
+		    u16 vsi_handle, u16 lut_id, struct list_head *list_head)
+{
+	struct nse_fltr_mgmt_list_entry *itr;
+	struct nse_lut_info *lut;
+	int status = 0;
+
+	if (list_empty(list_head))
+		return status;
+
+	lut = &sw->lut_list[lut_id];
+
+	list_for_each_entry(itr, list_head, list_entry) {
+		struct nse_fltr_list_entry f_entry;
+
+		f_entry.fltr_info = itr->fltr_info;
+		if (itr->vsi_count < 2 &&
+		    itr->fltr_info.vsi_handle == vsi_handle) {
+			status = nse_add_rule_internal(hw, lut, &f_entry);
+			if (status)
+				goto end;
+
+			continue;
+		}
+
+		if (!itr->vsi_list_info ||
+		    !nse_is_bit_set(vsi_handle, itr->vsi_list_info->vsi_map))
+			continue;
+
+		/* Clearing it so that the logic can add it back */
+		nse_clear_bit(vsi_handle, itr->vsi_list_info->vsi_map);
+		f_entry.fltr_info.vsi_handle = vsi_handle;
+		f_entry.fltr_info.fltr_act = NSE_FWD_TO_VSI;
+		status = nse_add_rule_internal(hw, lut, &f_entry);
+		if (status)
+			goto end;
+	}
+end:
+	return status;
+}
+
+/**
+ * nse_replay_vsi_all_fltr_flex - replay all filters stored in bookkeeping lists
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: driver VSI handle
+ */
+int
+nse_replay_vsi_all_fltr_flex(struct nse_hw *hw, u16 vsi_handle)
+{
+	struct nse_switch_info *sw = hw->switch_info;
+	int status;
+	u16 i;
+
+	for (i = 0; i < NSE_SW_LKUP_LAST; i++) {
+		struct list_head *head;
+
+		if (i == NSE_SW_LKUP_BMC_MAC)
+			continue;
+
+		head = &sw->lut_list[i].filt_replay_rules;
+		status = nse_replay_vsi_fltr(hw, sw, vsi_handle, i, head);
+		if (status)
+			return status;
+	}
+
+	return NSE_SUCCESS;
+}
+
+static void
+nse_rem_sw_replay_rule_info(struct nse_switch_info *sw)
+{
+	struct nse_fltr_mgmt_list_entry *entry, *tmp;
+	u8 i;
+
+	if (!sw)
+		return;
+
+	for (i = 0; i < NSE_SW_LKUP_LAST; i++) {
+		struct list_head *head = &sw->lut_list[i].filt_replay_rules;
+
+		list_for_each_entry_safe(entry, tmp, head, list_entry) {
+			list_del(&entry->list_entry);
+			rte_free(entry);
+		}
+	}
+}
+
+/**
+ * nse_drain_sw_replay_list_flex - deletes filter replay rules
+ * @hw: pointer to the hardware structure
+ */
+void
+nse_drain_sw_replay_list_flex(struct nse_hw *hw)
+{
+	nse_rem_sw_replay_rule_info(hw->switch_info);
+}
+
+static void
+nse_list_replace_init(struct list_head *old, struct list_head *new)
+{
+	if (list_empty(old)) {
+		init_list_head(new);
+		return;
+	}
+
+	new->next = old->next;
+	new->next->prev = new;
+	new->prev = old->prev;
+	new->prev->next = new;
+	init_list_head(old);
+}
+
+/**
+ * nse_replace_sw_replay_list_flex - move operational rules to replay list
+ * @hw: pointer to the hardware structure
+ */
+void
+nse_replace_sw_replay_list_flex(struct nse_hw *hw)
+{
+	struct nse_switch_info *sw = hw->switch_info;
+	u8 i;
+
+	for (i = 0; i < NSE_SW_LKUP_LAST; i++)
+		nse_list_replace_init(&sw->lut_list[i].filt_rules,
+				      &sw->lut_list[i].filt_replay_rules);
+}
+
 /**
  * nse_determine_promisc_mask - determine promiscuous mask from filter info
  * @fi: filter info to parse
diff --git a/drivers/net/nse/nse_switch.h b/drivers/net/nse/nse_switch.h
index 76ec859c86..4e28c5cbb5 100644
--- a/drivers/net/nse/nse_switch.h
+++ b/drivers/net/nse/nse_switch.h
@@ -171,6 +171,10 @@ int nse_remove_rule_list(struct nse_hw *hw, struct list_head *list,
 			 u32 allowed_types);
 void nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle);
 
+int nse_replay_vsi_all_fltr_flex(struct nse_hw *hw, u16 vsi_handle);
+void nse_drain_sw_replay_list_flex(struct nse_hw *hw);
+void nse_replace_sw_replay_list_flex(struct nse_hw *hw);
+
 int nse_set_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
 			u16 vid);
 int nse_clear_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
diff --git a/drivers/net/nse/nse_switch_legacy.c b/drivers/net/nse/nse_switch_legacy.c
index 4cd25daea8..1380872a25 100644
--- a/drivers/net/nse/nse_switch_legacy.c
+++ b/drivers/net/nse/nse_switch_legacy.c
@@ -1038,3 +1038,28 @@ nse_legacy_sw_remove_vsi_fltr(struct nse_hw *hw, u16 vsi_handle)
 	nse_legacy_sw_replay_rm_vsi_vlan_fltr(hw, vsi_handle, false);
 	nse_legacy_sw_replay_rm_vsi_ethtype_fltr(hw, vsi_handle, false);
 }
+
+int
+nse_replay_vsi_all_fltr_legacy(struct nse_hw *hw, u16 vsi_handle)
+{
+	int status;
+
+	if (!hw || !hw->legacy_switch)
+		return NSE_ERR_BAD_PTR;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle)) {
+		nse_err(hw, "[%s] invalid vsi handle", __func__);
+		return NSE_ERR_PARAM;
+	}
+
+	status = nse_legacy_sw_replay_rm_vsi_mac_fltr(hw, vsi_handle, true);
+	if (status)
+		return status;
+
+	status = nse_legacy_sw_replay_rm_vsi_vlan_fltr(hw, vsi_handle, true);
+	if (status)
+		return status;
+
+	status = nse_legacy_sw_replay_rm_vsi_ethtype_fltr(hw, vsi_handle, true);
+	return status;
+}
diff --git a/drivers/net/nse/nse_switch_legacy.h b/drivers/net/nse/nse_switch_legacy.h
index fe07f0921d..66a7de1a49 100644
--- a/drivers/net/nse/nse_switch_legacy.h
+++ b/drivers/net/nse/nse_switch_legacy.h
@@ -40,5 +40,7 @@ int
 nse_legacy_sw_remove_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle);
 void
 nse_legacy_sw_remove_vsi_fltr(struct nse_hw *hw, u16 vsi_handle);
+int
+nse_replay_vsi_all_fltr_legacy(struct nse_hw *hw, u16 vsi_handle);
 
 #endif /* _NSE_SWITCH_LEGACY_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index f955ad0e3d..744a2a51a6 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -492,6 +492,7 @@ struct nse_devargs {
 	u32 sch_tree_scheme;
 	u32 lan_desc_cache;
 	bool lan_tx_rs;
+	bool auto_reset;
 };
 
 /* Bus parameters */
@@ -743,6 +744,23 @@ struct nse_legacy_switch {
 	struct nse_legacy_ethtype_fltr ethtype_table[NSE_LEGACY_ETHTYPE_TALBE_ENTRY_NUM];
 };
 
+enum nse_reset_req {
+	NSE_RESET_REQ_POR			= 0,
+	NSE_RESET_REQ_INVAL			= 0,
+	NSE_RESET_REQ_NO_RESET			= 0,
+
+	NSE_RESET_REQ_PFR			= 1,
+
+	/* DPDK driver itself never initiates core-reset -- but other Linux driver or FW might */
+	NSE_RESET_REQ_HIGH_RESET		= 2,
+	NSE_RESET_REQ_HIGH_RESET_CORER		= 2,
+};
+
+static inline bool nse_is_high_reset_type(enum nse_reset_req r)
+{
+	return r > NSE_RESET_REQ_PFR;
+}
+
 enum nse_reset_state {
 	NSE_RESET_STATE_PREPARED_FOR_RESET,
 	NSE_RESET_STATE_PFR_IN_PROGRESS,	/* PFR */
@@ -808,6 +826,8 @@ struct nse_hw {
 
 	nse_declare_bitmap(reset_state, NSE_RESET_STATE_NBITS);
 	bool high_reset_ongoing;
+	u16 pfr_count;
+	u16 high_reset_oicr_swint_count;
 	u16 high_reset_oicr_corer_count;
 	u16 reset_wait_flags_mask;
 
-- 
2.51.0


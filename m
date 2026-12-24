Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B0E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:56:10 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2DB0440393;
	Thu, 24 Dec 2026 03:55:12 +0100 (CET)
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
 by mails.dpdk.org (Postfix) with ESMTPS id 2CC9F402EB
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:07 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080899ta651813e
X-QQ-Originating-IP: IKi9avagYfCjw+CwDIWTPklc3DbFz3vcTcf0fC4xfPk=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15416646647743081513
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 08/29] net/nse: add PF initialization
Date: Thu, 24 Dec 2026 10:54:11 +0800
Message-Id: <20261224025432.17972-9-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MzMRvi13BjTi7zuVyg+4yxiFqynyTjAiwgLD6IXUxhqRwcMASqOdmoXl
 Bnga8I7Qk36H5cSnaBKME9NWxSzcKeja5SzmVZF88IvqitFSSCDuq0lYfNS65igwF48TDJs
 Q/cLhfdrckwv+jCvXnGxiJc7iHVXx2B+KFPPgF+uET5+jjsMLGP22Ko7qpO6PNiOe4/mAQE
 2I0RBdbQt3A/HZ66NIWPUj4DcNZ3guFXTo//2wjYPceH0xKl8Fpg+7VN1evH4brD8cy83BC
 6gjtIrRe0IgbBbgjm5BlI3UlwDSSWzSWNr2aQLiV0UItYyAXmSRXubNyFZIsjWTOrMfonno
 t9KEjGj2MKizGJUOl1TGfIVbl+1ZCJaI1A6bcU+15eVt9EbYZTiIWNGLMEMdLemuQlgM2tT
 wxD6Ae5FuQKsVABIQRi9SNgwZWib66JovqTNrGj6/Wa9r+K29zP2v7WHxjOfU+IndMpkuXK
 rOFltaJTnY6MM25ZIAcmUg/8507wvoY/5FAR9smhYRMvFmQHoiGRe+m6GmFcsag/a8iu+z7
 bqwX27FgNtIRQaAm3FyJ/FnkZxjbShzWL7N4f4vWakVTzm8110OEPlisJcSZUueBeBh5QlH
 IEci1OLYMgYf9FPKBnl7bB/ZgZXO1W75F4kZG62gb196+2fe/cIWaWclHQbz6g0M+wkYNPy
 0A69+PO5xPh2uwLHtvPeDbX5ez9uY9olHIIrK+fC/Mbab5DuR7i6oU7hgD81VB8B951SUMT
 lWkdMxokOJyECWTbo/Ppz7s96cuqdrHuDaki4XV5i2wAEZAT05MR7gUnNlFbgE5InjOa61D
 ij73Hbd9bjraBw4j2cv5BK1itOQ73Wg47AYm+n6iN+bSZrdAepaI9o4Ss/UPO0xiaHjPQQ0
 070xcMPwbUU8zfSVZ1Q1Z8tAjKUP7tbyDSBFtj0K9oiNLl97tXlDw/2CBH3o3ZVMtcSJxpt
 u37Hcmbkg/HjOSWkWx5mCp6akgoYSheQDiC49gwdjET8FRcQ1Xn0a0lK8oJTgkErjBrwFU8
 J/9Kb+bBDbtGKfxVI/w24bdTH5ME9GD6lsvSHCPT96Y52fM2RSFqokY9ojv6Y=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

Add the per-PF object and the parts of probe that configure it.

struct nse_pf records what belongs to a PF rather than to the hardware
as a whole: the resource space it was granted, the VLAN tag type, the
ports the UDP tunnels listen on, and the TSO header shadow buffer.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst      |   9 +
 drivers/net/nse/nse_adminq.h |  68 ++++++++
 drivers/net/nse/nse_common.c | 326 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_common.h |   3 +
 drivers/net/nse/nse_ethdev.c |  49 +++++-
 drivers/net/nse/nse_ethdev.h |  10 ++
 drivers/net/nse/nse_osdep.h  |   8 +
 drivers/net/nse/nse_type.h   |  48 ++++++
 8 files changed, 519 insertions(+), 2 deletions(-)

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 5bdd6375df..9a7fe60f15 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -61,3 +61,12 @@ be passed as part of EAL arguments. For example,
 - ``force_ephy_ftype`` (default **0**)
 
   Force the EPHY FTYPE mode.
+
+- ``lan_tx_use_cq`` (default **1**)
+
+  Use LAN Tx completion queues for Tx descriptor writeback.
+
+- ``lan_tx_use_cq_for_vf`` (default **0**)
+
+  Use LAN Tx completion queues for VF traffic. Requires
+  ``lan_tx_use_cq=1``.
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 9da2a35aa9..aabc26f060 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -156,6 +156,20 @@ struct __rte_packed_begin nse_aqc_discover_func_caps {
 	((NSE_AQ_MAX_BUF_LEN - sizeof(__le32)) / \
 	 sizeof(struct nse_aqc_discover_cap_elem))
 
+/* struct for cmd: NSE_AQ_OPC_FW_LLDP_AGENT_GET_STATUS */
+struct __rte_packed_begin nse_aqc_fw_lldp_agent_get_status {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 status;
+} __rte_packed_end;
+
+#define FW_LLDP_AGENT_NVM_DEFAULT_RUN	0x100
+
+/* struct for cmd: NSE_AQ_OPC_FW_LLDP_AGENT_START_STOP */
+struct __rte_packed_begin nse_aqc_fw_lldp_agent_start_stop {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 start_or_stop;	/* 1 for start, 0 for stop. */
+} __rte_packed_end;
+
 enum nse_aqc_man_mac_addr_type {
 	NSE_AQC_MAN_MAC_ADDR_TYPE_FACTORY	= 0,
 	NSE_AQC_MAN_MAC_ADDR_TYPE_LMAC,
@@ -180,6 +194,33 @@ struct __rte_packed_begin nse_aqc_manage_mac {
 #define NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_ADDR		BIT(1)
 #define NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_MPE		BIT(2)
 
+/* struct for cmd: NSE_AQ_OPC_PSR_SET_CTRL */
+struct __rte_packed_begin nse_aqc_psr_set_ctrl {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 flags;
+	u8 ctrl_type;
+	u8 dis_or_en;
+	__le16 port_or_etype;
+} __rte_packed_end;
+
+#define NSE_AQC_PSR_SET_CTRL_FLAG_RPSR	BIT(0)
+#define NSE_AQC_PSR_SET_CTRL_FLAG_TPSR	BIT(1)
+
+enum nse_aqc_psr_ctrl_type {
+	NSE_AQC_PSR_CTRL_TYPE_TS_ET,		/* ts_et_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_MPLS_ALT,		/* mpls_alt */
+	NSE_AQC_PSR_CTRL_TYPE_GRE,		/* gre_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_VXLAN_UDP,	/* vxlan_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_ALIVXLAN_UDP,	/* alivxlan_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_VXLAN_GPE_UDP,	/* gpe_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_GENEVE_UDP,	/* geneve_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_MPLS_UDP,		/* mpls_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_TS_UDP,		/* ts_udp_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_NSH,		/* nsh_ctrl */
+	NSE_AQC_PSR_CTRL_TYPE_RFC1071,		/* rfc1071_ctrl, only in RPSR */
+	NSE_AQC_PSR_CTRL_TYPE_MAX,
+};
+
 struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg_type1 {
 	nse_aqc_generic_common_hdr_t hdr;
 	u8 rw;
@@ -247,6 +288,22 @@ struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
 	};
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_SET_TSO_HSB */
+struct __rte_packed_begin nse_aqc_set_tso_hsb {
+	nse_aqc_generic_common_hdr_t hdr;
+	u8 reg_id;
+	u8 pad[3];
+	__le32 hsb_lsb;
+	__le32 hsb_msb;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_CONF_TDM_LEGACY_WB_MODE */
+struct __rte_packed_begin nse_aqc_conf_tdm_legacy_wb_mode {
+	nse_aqc_generic_common_hdr_t hdr;
+	u32 rw; /* 1 for read, 0 for write */
+	u32 val;
+} __rte_packed_end;
+
 enum nse_adminq_opc_category {
 	NSE_AQ_OPC_CATEGORY_BASIC	= 0x0,
 	NSE_AQ_OPC_CATEGORY_MISC	= 0x1,
@@ -267,12 +324,17 @@ enum nse_adminq_opc_category_basic_subcodes {
 	NSE_AQ_OPC_PING_FW			= 0x2,
 	NSE_AQ_OPC_Q_SHUTDOWN			= 0x3,
 	NSE_AQ_OPC_DISCOVER_FUNC_CAPS		= 0x4,
+	NSE_AQ_OPC_QUERY_STAG_TYPE		= 0x7,
+	NSE_AQ_OPC_FW_LLDP_AGENT_GET_STATUS	= 0x10,
+	NSE_AQ_OPC_FW_LLDP_AGENT_START_STOP	= 0x11,
 	NSE_AQ_OPC_CATEGORY_BASIC_MAX,
 };
 
 enum nse_adminq_opc_category_misc_subcodes {
 	NSE_AQ_OPC_MANAGE_MAC_READ		= 0x2,
 	NSE_AQ_OPC_MANAGE_MAC_WRITE		= 0x3,
+
+	NSE_AQ_OPC_PSR_SET_CTRL			= 0x20,
 	NSE_AQ_OPC_CATEGORY_MISC_MAX,
 };
 
@@ -287,6 +349,12 @@ enum nse_adminq_opc_category_lmac_phy_subcodes {
 	NSE_AQ_OPC_CATEGORY_LMAC_PHY_MAX,
 };
 
+enum nse_adminq_opc_category_lan_subcodes {
+	NSE_AQ_OPC_SET_TSO_HSB				= 0xB,
+	NSE_AQ_OPC_CONF_TDM_LEGACY_WB_MODE		= 0x16,
+	NSE_AQ_OPC_CATEGORY_LAN_MAX,
+};
+
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_MAX	100000	/* 100 ms */
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_DFLT	10000	/* 10 ms */
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_MIN	1000	/* 1ms */
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 6881f4bee5..648aab6e5b 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -1,6 +1,8 @@
 /* SPDX-License-Identifier: BSD-3-Clause */
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
+#include "ethdev_driver.h"
+
 #include "nse_osdep.h"
 #include "nse_devids.h"
 #include "nse_hw_reg.h"
@@ -9,6 +11,7 @@
 #include "nse_logs.h"
 #include "nse_fwmng.h"
 #include "nse_common.h"
+#include "nse_ethdev.h"
 
 static int nse_set_mac_type(struct nse_hw *hw)
 {
@@ -616,3 +619,326 @@ void nse_deinit_hw(struct nse_hw *hw)
 
 	nse_shutdown_adminq(hw, true);
 }
+
+static void nse_init_pf_resource_space_info(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	/* we already did the check in nse_sanity_check_caps() */
+	pf->vsi_space_start = hw->func_caps.first_vsi;
+	pf->vsi_space_size = hw->func_caps.last_vsi -
+			     hw->func_caps.first_vsi + 1;
+
+	pf->lan_rxq_space_start = hw->func_caps.first_lanrxq;
+	pf->lan_rxq_space_size = hw->func_caps.last_lanrxq -
+				 hw->func_caps.first_lanrxq + 1;
+
+	pf->lan_txq_space_start = hw->func_caps.first_lantxq;
+	pf->lan_txq_space_size = hw->func_caps.last_lantxq -
+				 hw->func_caps.first_lantxq + 1;
+
+	if (hw->func_caps.lan_txcq_space_valid) {
+		pf->lan_txcq_space_valid = 1;
+		pf->lan_txcq_space_start = hw->func_caps.first_lan_txcq;
+		pf->lan_txcq_space_size = hw->func_caps.last_lan_txcq -
+					  hw->func_caps.first_lan_txcq + 1;
+	}
+
+	/* 4096 / 1024 = 4 */
+	pf->rss_lut_start = pf->lan_rxq_space_start * NSE_RXQ_RSS_LUT_SCALE;
+	pf->rss_lut_size = pf->lan_rxq_space_size * NSE_RXQ_RSS_LUT_SCALE;
+
+	pf->irq_space_start = hw->func_caps.first_irq;
+	pf->irq_space_size = hw->func_caps.last_irq -
+			     hw->func_caps.first_irq + 1;
+}
+
+static int nse_init_pf_sw_conf(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_pf_sw_conf *conf;
+
+	conf = &pf->sw_conf;
+	memset(conf, 0, sizeof(*conf));
+
+	conf->lan_tx_use_cq = hw->devargs.lan_tx_use_cq;
+	conf->lan_tx_use_cq_for_vf = hw->devargs.lan_tx_use_cq_for_vf;
+	if (conf->lan_tx_use_cq_for_vf && !conf->lan_tx_use_cq)
+		conf->lan_tx_use_cq_for_vf = 0;
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_ONLY_CQ_WB)) {
+		conf->lan_tx_use_cq = 1;
+		conf->lan_tx_use_cq_for_vf = 1;
+	}
+
+	/* sanity check */
+	if (conf->lan_tx_use_cq &&
+	    (!pf->lan_txcq_space_valid || !pf->lan_txcq_space_size)) {
+		nse_err(hw, "[%s]LAN-CQ is used, but LAN-CQ space not available", __func__);
+		return NSE_ERR_NOT_SUP;
+	}
+
+	return 0;
+}
+
+static int nse_aq_query_stag_type(struct nse_hw *hw, u16 *stag_ethertype)
+{
+	struct nse_aq_desc desc;
+	int status;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_QUERY_STAG_TYPE);
+
+	status = nse_aq_send_cmd(hw, &desc, NULL, 0);
+	if (!status)
+		*stag_ethertype = le32_to_cpu(desc.param0);
+
+	return status;
+}
+
+static int nse_determine_stag_type(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int status;
+
+	status = nse_aq_query_stag_type(hw, &pf->stag_ethertype);
+	if (!status) {
+		if (pf->stag_ethertype != ETH_P_8021Q &&
+		    pf->stag_ethertype != ETH_P_8021AD)
+			status = NSE_ERR_NOT_SUP;
+	}
+
+	if (status)
+		nse_err_s(hw, status, "FAIL: determine_stag_type()");
+
+	return status;
+}
+
+static int nse_aq_lan_set_tso_hsb(struct nse_hw *hw, u64 dma_addr)
+{
+	struct nse_aqc_set_tso_hsb cmd_buf = {};
+	struct nse_aq_desc desc;
+	u32 val32;
+
+	dma_addr >>= 12; /* 4KB boundary */
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN, NSE_AQ_OPC_SET_TSO_HSB);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_buf.hdr, NSE_VSI_INVAL_ID);
+
+	cmd_buf.reg_id = hw->pcore_pf_id;
+
+	val32 = (dma_addr & UINT32_MAX);
+	cmd_buf.hsb_lsb = cpu_to_le32(val32);
+
+	val32 = (dma_addr >> 32);
+	cmd_buf.hsb_msb = cpu_to_le32(val32);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_buf, sizeof(cmd_buf));
+}
+
+static void nse_lan_deinit_tso_hsb(struct nse_pf *pf)
+{
+	pf->tso_hsb_usable = false;
+	if (pf->tso_hsb.va)
+		nse_free_dma_mem(&pf->tso_hsb);
+
+	memset(&pf->tso_hsb, 0, sizeof(pf->tso_hsb));
+}
+
+static void nse_lan_init_tso_hsb(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	u64 tso_hsb_size = 512 * 1024;
+
+	memset(&pf->tso_hsb, 0, sizeof(pf->tso_hsb));
+
+	if (nse_alloc_dma_mem(&pf->tso_hsb, tso_hsb_size)) {
+		nse_info(hw, "FAIL to alloc tso_hsb, disable TSO for all VSI of this PF");
+		goto fail;
+	}
+
+	if (nse_aq_lan_set_tso_hsb(hw, pf->tso_hsb.pa)) {
+		nse_info(hw, "FAIL to set tso_hsb to HW, disable TSO for all VSI of this PF");
+		goto fail;
+	}
+
+	pf->tso_hsb_usable = true;
+	return;
+
+fail:
+	nse_lan_deinit_tso_hsb(pf);
+}
+
+static int
+nse_aq_psr_set_ctrl(struct nse_hw *hw, struct nse_aqc_psr_set_ctrl *cmd_buf)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_MISC, NSE_AQ_OPC_PSR_SET_CTRL);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_buf->hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_buf, sizeof(*cmd_buf));
+}
+
+static void nse_udp_tunnels_init(struct nse_pf *pf)
+{
+	struct nse_aqc_psr_set_ctrl psr_cmd_buf;
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_PSR_SUPPORT_TNL) ||
+				      hw->is_mh_dpu_secondary_pf)
+		return;
+
+	memset(&psr_cmd_buf, 0, sizeof(psr_cmd_buf));
+	psr_cmd_buf.flags = cpu_to_le32(NSE_AQC_PSR_SET_CTRL_FLAG_RPSR |
+					NSE_AQC_PSR_SET_CTRL_FLAG_TPSR);
+	psr_cmd_buf.dis_or_en = 0; /* dis = 0 */
+	psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_VXLAN_UDP;
+	if (pf->vxlan_port)
+		psr_cmd_buf.port_or_etype = cpu_to_le16(pf->vxlan_port);
+	else
+		psr_cmd_buf.port_or_etype = cpu_to_le16(4789); /*default*/
+	nse_aq_psr_set_ctrl(hw, &psr_cmd_buf);
+
+	psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_VXLAN_GPE_UDP;
+	if (pf->vxlan_gpe_port)
+		psr_cmd_buf.port_or_etype = cpu_to_le16(pf->vxlan_gpe_port);
+	else
+		psr_cmd_buf.port_or_etype = cpu_to_le16(4790); /*default*/
+	nse_aq_psr_set_ctrl(hw, &psr_cmd_buf);
+
+	psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_GENEVE_UDP;
+	if (pf->geneve_port)
+		psr_cmd_buf.port_or_etype = cpu_to_le16(pf->geneve_port);
+	else
+		psr_cmd_buf.port_or_etype = cpu_to_le16(6081); /*default*/
+	nse_aq_psr_set_ctrl(hw, &psr_cmd_buf);
+}
+
+static void nse_lan_set_tdm_legacy_wb_mode(struct nse_pf *pf)
+{
+	struct nse_aqc_conf_tdm_legacy_wb_mode cmd = {};
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_aq_desc desc;
+	int status;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN,
+			      NSE_AQ_OPC_CONF_TDM_LEGACY_WB_MODE);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd.hdr, NSE_VSI_INVAL_ID);
+
+	cmd.rw = 0; /* for write */
+	cmd.val = cpu_to_le32(1); /* enable */
+
+	status = nse_aq_send_cmd(hw, &desc, &cmd, sizeof(cmd));
+	if (status)
+		nse_warn(hw, "%s fail, status=%d, tdm wb perf may be lower a little bit",
+			 __func__, status);
+}
+
+static int nse_aq_fw_lldp_agent_get_status(struct nse_hw *hw, u32 *st)
+{
+	struct nse_aqc_fw_lldp_agent_get_status cmd_data = {};
+	struct nse_aq_desc desc;
+	int ret;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_FW_LLDP_AGENT_GET_STATUS);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data.hdr, NSE_VSI_INVAL_ID);
+
+	ret = nse_aq_send_cmd(hw, &desc, &cmd_data, sizeof(cmd_data));
+	if (!ret)
+		*st = le32_to_cpu(cmd_data.status);
+
+	return ret;
+}
+
+static int nse_aq_fw_lldp_agent_start_stop(struct nse_hw *hw, bool start)
+{
+	struct nse_aqc_fw_lldp_agent_start_stop cmd_data = {};
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_FW_LLDP_AGENT_START_STOP);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data.hdr, NSE_VSI_INVAL_ID);
+
+	if (start)
+		cmd_data.start_or_stop = cpu_to_le32(1);
+	else
+		cmd_data.start_or_stop = cpu_to_le32(0);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_data, sizeof(cmd_data));
+}
+
+static void nse_init_pf_fw_opt_features(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	u32 st = 0;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s]probe_remove_state=0x%X",
+		  __func__, hw->probe_remove_state);
+
+	if (hw->probe_remove_state != NSE_PROBE_REMOVE_STATE_IN_PROBE)
+		return;
+
+	if (!nse_is_fw_fea_set(hw, NSE_FW_FEA_SUPPORT_LLDP))
+		return;
+
+	nse_debug(hw, NSE_DBG_SYS, "handle fw-lldp");
+
+	if (!(nse_aq_fw_lldp_agent_get_status(hw, &st))) {
+		nse_debug(hw, NSE_DBG_SYS, "fw-lldp-agent status=0x%X", st);
+		if (st & FW_LLDP_AGENT_NVM_DEFAULT_RUN)
+			nse_set_bit(NSE_PF_FW_LLDP_AGENT_DFLT_ENA, pf->flags);
+	}
+
+	nse_aq_fw_lldp_agent_start_stop(hw, false); /* stop */
+}
+
+static void nse_deinit_pf_fw_opt_features(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s]probe_remove_state=0x%X",
+		  __func__, hw->probe_remove_state);
+
+	if (hw->probe_remove_state != NSE_PROBE_REMOVE_STATE_IN_REMOVE)
+		return;
+
+	if (!nse_is_fw_fea_set(hw, NSE_FW_FEA_SUPPORT_LLDP))
+		return;
+
+	/* resume fw-lldp-agent after DPDK unloaded */
+	if (nse_is_bit_set(NSE_PF_FW_LLDP_AGENT_DFLT_ENA, pf->flags))
+		nse_aq_fw_lldp_agent_start_stop(hw, true);
+}
+
+int nse_init_pf(struct nse_pf *pf)
+{
+	int status = NSE_SUCCESS;
+
+	nse_zero_bitmap(pf->flags, NSE_PF_FLAGS_NBITS);
+
+	nse_init_pf_resource_space_info(pf);
+
+	status = nse_init_pf_sw_conf(pf);
+	if (status)
+		return status;
+
+	status = nse_determine_stag_type(pf);
+	if (status)
+		return status;
+
+	nse_lan_init_tso_hsb(pf);
+	nse_udp_tunnels_init(pf);
+
+	nse_lan_set_tdm_legacy_wb_mode(pf);
+
+	nse_init_pf_fw_opt_features(pf);
+
+	return NSE_SUCCESS;
+}
+
+void nse_deinit_pf(struct nse_pf *pf)
+{
+	nse_lan_deinit_tso_hsb(pf);
+	nse_deinit_pf_fw_opt_features(pf);
+}
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index f71650fef0..249116e679 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -32,4 +32,7 @@ int nse_init_fw_conf(struct nse_hw *hw);
 
 int nse_lmac_phy_init_early(struct nse_hw *hw);
 
+int nse_init_pf(struct nse_pf *pf);
+void nse_deinit_pf(struct nse_pf *pf);
+
 #endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index d6a44b50d2..4925688975 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -19,6 +19,8 @@
 #define NSE_LOOPBACK_MODE_ARG		"loopback_mode"
 #define NSE_LMAC_PHY_REQ_FEC_ARG	"req_fec"
 #define NSE_LMAC_PHY_FORCE_EPHY_FTYPE	"force_ephy_ftype"
+#define NSE_LAN_TX_USE_CQ_ARG		"lan_tx_use_cq"
+#define NSE_LAN_TX_USE_CQ_FOR_VF_ARG	"lan_tx_use_cq_for_vf"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
@@ -26,6 +28,8 @@ static const char * const nse_valid_devargs[] = {
 	NSE_LOOPBACK_MODE_ARG,
 	NSE_LMAC_PHY_REQ_FEC_ARG,
 	NSE_LMAC_PHY_FORCE_EPHY_FTYPE,
+	NSE_LAN_TX_USE_CQ_ARG,
+	NSE_LAN_TX_USE_CQ_FOR_VF_ARG,
 	NULL
 };
 
@@ -89,6 +93,29 @@ parse_u64_base16(__rte_unused const char *key, const char *value, void *args)
 	return 0;
 }
 
+static int
+parse_bool(__rte_unused const char *key, const char *value, void *args)
+{
+	bool *enabled = args;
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
+	if (errno == ERANGE || (tmp != 0 && tmp != 1))
+		return -EINVAL;
+
+	*enabled = tmp != 0;
+
+	return 0;
+}
+
 static int
 nse_parse_devargs(struct rte_eth_dev *dev)
 {
@@ -108,6 +135,8 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 		{ NSE_LOOPBACK_MODE_ARG, parse_u32_base10, &hw->devargs.loopback_mode },
 		{ NSE_LMAC_PHY_REQ_FEC_ARG, parse_u32_base10, &hw->devargs.req_fec_from_user },
 		{ NSE_LMAC_PHY_FORCE_EPHY_FTYPE, parse_u32_base10, &hw->devargs.force_ephy_ftype },
+		{ NSE_LAN_TX_USE_CQ_ARG, parse_bool, &hw->devargs.lan_tx_use_cq},
+		{ NSE_LAN_TX_USE_CQ_FOR_VF_ARG, parse_bool, &hw->devargs.lan_tx_use_cq_for_vf},
 		{ NULL, NULL, NULL }
 	};
 
@@ -117,6 +146,8 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	hw->devargs.loopback_mode = 0;
 	hw->devargs.req_fec_from_user = 1;
 	hw->devargs.force_ephy_ftype = 0;
+	hw->devargs.lan_tx_use_cq = 1;
+	hw->devargs.lan_tx_use_cq_for_vf = 0;
 
 	if (devargs == NULL)
 		return 0;
@@ -175,6 +206,7 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
+	struct nse_pf *pf = &ad->pf;
 	int ret = 0;
 
 	dev->dev_ops = &nse_eth_dev_ops;
@@ -213,17 +245,26 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		     hw->fw_ver.mini_ver,
 		     hw->fw_ver.build_ver);
 
+	pf->adapter = ad;
+	ret = nse_init_pf(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_pf(), ret=%d", ret);
+		ret = -EIO;
+		goto err_deinit_pf;
+	}
+
 	ret = nse_init_mac_address(dev);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_mac_address(), ret=%d", ret);
-		goto err_deinit_hw;
+		goto err_deinit_pf;
 	}
 
 	hw->probe_remove_state = 0;
 
 	return 0;
 
-err_deinit_hw:
+err_deinit_pf:
+	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
 
 	return ret;
@@ -249,7 +290,9 @@ __nse_dev_close(struct rte_eth_dev *dev)
 {
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
+	struct nse_pf *pf = &ad->pf;
 
+	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
 
 	return 0;
@@ -324,6 +367,8 @@ RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_LOOPBACK_MODE_ARG "=<0|1|2|3>"
 			      NSE_LMAC_PHY_REQ_FEC_ARG "=<0|1|2|3>"
 			      NSE_LMAC_PHY_FORCE_EPHY_FTYPE "=<0|1>"
+			      NSE_LAN_TX_USE_CQ_ARG "=<0|1>"
+			      NSE_LAN_TX_USE_CQ_FOR_VF_ARG "=<0|1>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index e98022f8ee..71e509ad29 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -14,6 +14,7 @@ struct nse_adapter_init_param {
 struct nse_adapter {
 	/* Common for both PF and VF */
 	struct nse_hw hw;
+	struct nse_pf pf;
 };
 
 static inline struct nse_adapter *
@@ -33,6 +34,15 @@ nse_dev_hw(struct rte_eth_dev *dev)
 	return hw;
 }
 
+static inline struct nse_hw *
+nse_pf_hw(struct nse_pf *pf)
+{
+	struct nse_adapter *ad = pf->adapter;
+	struct nse_hw *hw = &ad->hw;
+
+	return hw;
+}
+
 #define NSE_MAIN_VSI_NUM_MACADDR_MAX		64
 
 #endif /* _NSE_ETHDEV_H_ */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 57ef7fdeb3..400dd81fed 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -83,6 +83,14 @@ writeq(uint64_t value, volatile void *addr)
 
 #define MIN_T(_t, _a, _b)       RTE_MIN_T(_a, _b, _t)
 
+#ifndef ETH_P_8021Q
+#define ETH_P_8021Q      0x8100
+#endif
+
+#ifndef ETH_P_8021AD
+#define ETH_P_8021AD     0x88A8
+#endif
+
 /* SW spinlock */
 struct nse_lock {
 	rte_spinlock_t spinlock;
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index a4c03f6a7c..af676e2e14 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -7,6 +7,7 @@
 #include "nse_osdep.h"
 #include "nse_adminq.h"
 #include "nse_aqm.h"
+#include "nse_mem.h"
 #include "nse_bitops.h"
 #include "nse_hw_conf.h"
 #include "nse_fw_conf.h"
@@ -24,6 +25,51 @@
 
 #define NSE_VSI_INVAL_ID	0xFFFF
 
+enum nse_pf_flags {
+	NSE_PF_FW_LLDP_AGENT_DFLT_ENA,	/* FW-LLDP-agent default running from NVM setting */
+	NSE_PF_FLAGS_NBITS		/* must be last */
+};
+
+struct nse_pf_sw_conf {
+	/* fixed, only set at init time, not changed after */
+	bool lan_tx_use_cq;
+	bool lan_tx_use_cq_for_vf;
+};
+
+struct nse_pf {
+	struct nse_adapter *adapter;
+	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
+
+	struct nse_pf_sw_conf sw_conf;
+
+	u16 stag_ethertype;
+	u16 vxlan_port;
+	u16 vxlan_gpe_port;
+	u16 geneve_port;
+
+	u16 vsi_space_start;
+	u16 vsi_space_size;
+
+	u16 lan_rxq_space_start;
+	u16 lan_rxq_space_size;
+	u16 lan_txq_space_start;
+	u16 lan_txq_space_size;
+	u16 lan_txcq_space_start;
+	u16 lan_txcq_space_size;
+	u16 lan_txcq_space_valid;
+
+	u16 rss_lut_start;
+	u16 rss_lut_size;
+
+	u16 irq_space_start;
+	u16 irq_space_size;
+
+	struct nse_dma_mem tso_hsb;
+	bool tso_hsb_usable;
+};
+
+#define NSE_RXQ_RSS_LUT_SCALE	4
+
 enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
@@ -38,6 +84,8 @@ struct nse_devargs {
 	u32 loopback_mode;
 	u32 req_fec_from_user;
 	u32 force_ephy_ftype;
+	bool lan_tx_use_cq;
+	bool lan_tx_use_cq_for_vf;
 };
 
 /* Bus parameters */
-- 
2.51.0


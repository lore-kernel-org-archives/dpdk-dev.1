Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D03606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:56:50 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 36E14402E2;
	Thu, 24 Dec 2026 03:55:21 +0100 (CET)
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by mails.dpdk.org (Postfix) with ESMTPS id A938B402D0
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:18 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080908ta9edc83c
X-QQ-Originating-IP: 929uupLpC20m0+JvBgM3j7haowCkR3vM1NGkuVnD61s=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 927055336216822002
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 12/29] net/nse: add VSI initialization
Date: Thu, 24 Dec 2026 10:54:15 +0800
Message-Id: <20261224025432.17972-13-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NUAR720uS3BXQvg+E7n/me4abylt9VwBqy8QRdVDrdjtNffJJ5zOiH7b
 Lbjj1RfRDW5fZedE2Rc4mpEdpcXsCz5iF/Ws5M2SBOiZJzO8B9LwxmAB1BiqYw+B/Rsm4Gt
 fZrxhoWtA002M6oDgFWKa26epuVr6Xfmxx7Zgv2EGDklZwYz9yYYe/KkGRI74FH9gQGVKnz
 MFQRPtNJWh4sv9dzxoFZp7BZSfQ1kWXXNZkXoT+IM8nUEeGyG22epbIV/vsuK7/KTkOWXtX
 Ixs2fyr4FBYKsTgFJKLu/ZnYSDy5ZMb9tmD/3yzAEHMjh8WeZ2WVya6U3WH26zKLvLo8tgD
 bzpLbmgKXAjmLE2A/egDA+f4/sA6vDSf4eoweLs4Yit3Zq+IFzCW7nqL+vCS/9IRv8wRrwr
 JWfObLLk8RAoWPOE0iLx+wLByo02iMM+eh08T6uPSLZgxGeu5NRP3I9DYLOnOF/KIlW0/oD
 /n0Rpe032rUow8UdyvQBDkwUBvF2m8NpYRy0pZ9CFSksqH5t4/BWl/6BoiQy1TdMmv/DfEk
 NLNkMgmfDY5alCCTc/R47hfAlirg8FD6SLRvsxk5fZq4Kvph4sdQaPSuJQujYkyAVt0Goxl
 RzUo0j3/NcEuCzL1B9FSypjwRNn1k91wteZ7kjp2mP/lJvPC4w8VbGl+gBgKR+fIzH0c1XN
 +V1JX7nSpK5WHOqZV/hI8LU/eKPL67XIqNRgC7jtoIySlbaCU3AIdw0NsB0akllnp+FKjfB
 lde0y1J3tA2VTstWg1cyApRsCHHFk+4D6VQ1teBxlCvvhOygwhtPC4mre41vYrl9ki847w1
 wFFMas9jj/f/HkaTuZ2K+QUzJ3bh+WYvjQJu6+9XMYC+72qswGDCNtcNUXBLCMmEmwzvCnY
 CA31q5hBZo+g/kErVlbM/mDshOaav7eAKL+3ZDgnp0WLYWThq7UN/ENY3y5SEC9ftTKBL0h
 uE7t3Z3tHDaV57/8Za0/47kAPN5dgwYCe/VSyWDIf7a7XUkQ1ugNHeDjLVC2zeAO8zj6eGh
 b736yTAGbG2aixxQM3+ezL0R7V7mYFrc16fb1C9EtgIpqM8DZfOwHXeZVY9ouY6SeTTpMAM
 A==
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

Allocate VSI contexts, queue rings and interrupt mappings. Configure
VSI properties and RSS through AdminQ and add VSI support nodes to
the Tx scheduler.

Provide the PF switch setup path for creating the main VSI.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/nse_adminq.h |  230 ++++
 drivers/net/nse/nse_common.c |   31 +
 drivers/net/nse/nse_common.h |    3 +
 drivers/net/nse/nse_ethdev.c |    1 +
 drivers/net/nse/nse_lib.c    | 1962 ++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lib.h    |   75 ++
 drivers/net/nse/nse_list.h   |    6 +
 drivers/net/nse/nse_osdep.h  |   15 +
 drivers/net/nse/nse_sched.c  | 1074 +++++++++++++++++++
 drivers/net/nse/nse_sched.h  |    7 +
 drivers/net/nse/nse_type.h   |  217 ++++
 11 files changed, 3621 insertions(+)

diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 617f69ad11..6e2bd5ae2b 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -252,6 +252,160 @@ struct __rte_packed_begin nse_aqc_get_sw_cfg {
 	struct nse_aqc_get_sw_cfg_resp_elem elems[0];
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_SET_PORT_PARAMS */
+struct __rte_packed_begin nse_aqc_set_port_params {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 cmd_flags;
+	__le16 bad_frame_vsi;
+	__le16 swid;
+	u8 pad[2];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_vsi_props {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 vsi_abs_num; /* absolute ID in LAN VSI space [0, 256) */
+	__le16 valid_sections;
+
+	/*
+	 * section: Switching
+	 */
+	union __rte_packed_begin {
+		struct __rte_packed_begin { /* for amber */
+			__le32 rpp_per_vsi_ctxt;
+			__le32 tpp_per_vsi_ctxt;
+		} __rte_packed_end;
+		struct __rte_packed_begin { /* for moonstone */
+			__le32 rsw_per_vsi_l2ctxt;
+		} __rte_packed_end;
+		__le32 sw_section_dummy;
+	} __rte_packed_end;
+
+	/*
+	 * section: PE (RDMA)
+	 */
+	u8 pe_flags;
+	u8 pad_2[3];
+
+	/*
+	 * section: "RXMAX"
+	 */
+	__le32	rxmax;
+
+	/*
+	 * section: "CTag Handling"
+	 */
+	__le16 ctag_port_based_tci;
+	__le16 ctag_host_insertion_mode;
+	__le16 ctag_port_based; /* TRUE or FALSE */
+	__le16 ctag_host_expose_mode;
+
+	/*
+	 * section: "STag Handling"
+	 */
+	__le16 stag_port_based_tci;
+	__le16 stag_host_insertion_mode;
+	__le16 stag_port_based; /* TRUE or FALSE */
+	__le16 stag_host_expose_mode;
+	__le16 stag_etype; /* 0x88A8, 0x8100, 0x9100(maybe not use) */
+	u8 pad_3[2];
+
+	/*
+	 * section: "PASID"
+	 */
+	union __rte_packed_begin {
+		struct __rte_packed_begin { /* for amber */
+			__le32 pasid_flags;
+			__le32 pasid_id;
+		} __rte_packed_end;
+		__le32 pasid_section_dummy;
+	} __rte_packed_end;
+} __rte_packed_end;
+
+/* @nse_aqc_vsi_props.valid_sections */
+#define NSE_AQ_VSI_PROP_SECTION_SW_VALID	BIT(0)
+#define NSE_AQ_VSI_PROP_SECTION_RXMAX_VALID	BIT(2)
+#define NSE_AQ_VSI_PROP_SECTION_CTAG_VALID	BIT(3)
+#define NSE_AQ_VSI_PROP_SECTION_STAG_VALID	BIT(4)
+#define NSE_AQ_VSI_PROP_SECTION_PASID_VALID	BIT(5)
+#define NSE_AQ_VSI_PROP_SECTION_PE_VALID	BIT(6)
+#define NSE_AQ_VSI_PROP_SECTION_VALID_ALL (NSE_AQ_VSI_PROP_SECTION_SW_VALID | \
+					   NSE_AQ_VSI_PROP_SECTION_RXMAX_VALID | \
+					   NSE_AQ_VSI_PROP_SECTION_CTAG_VALID | \
+					   NSE_AQ_VSI_PROP_SECTION_STAG_VALID | \
+					   NSE_AQ_VSI_PROP_SECTION_PASID_VALID | \
+					   NSE_AQ_VSI_PROP_SECTION_PE_VALID)
+/* @nse_aqc_vsi_props.rpp_per_vsi_ctxt */
+#define NSE_AQ_VSI_SW_FLAG_RPP_RX_PRUNE		BIT(1) /* vlan rx filter en bit */
+#define NSE_AQ_VSI_SW_FLAG_RPP_SRC_PRUNE	BIT(3)
+#define NSE_AQ_VSI_SW_FLAG_RPP_VSI_EN		BIT(4)
+#define NSE_AQ_VSI_SW_FLAG_RPP_OVS_MISS		BIT(8)
+#define NSE_AQ_VSI_SW_FLAG_RPP_DFLT_VSI		BIT(9)
+#define NSE_AQ_VSI_SW_FLAG_RPP_MAC_SRC_PRUNE	BIT(10) /* rpp mac src prune used by VEPA Bridge */
+#define NSE_AQ_VSI_SW_FLAG_RPP_MIRR_EN		BIT(15)
+#define NSE_AQ_VSI_SW_FLAG_RPP_MIRR_VSI_S(v)	NSE_S((v), 0xFF, 16)
+#define NSE_AQ_VSI_SW_FLAG_RPP_MIRR_VSI_G(v)	NSE_G((v), 0xFF, 16)
+#define NSE_AQ_VSI_SW_FLAG_RPP_SW_ID_S(v)	NSE_S((v), 0xFF, 24)
+#define NSE_AQ_VSI_SW_FLAG_RPP_SW_ID_G(v)	NSE_G((v), 0xFF, 24)
+
+/* @nse_aqc_vsi_props.tpp_per_vsi_ctxt */
+/* NSE_AQ_VSI_SW_FLAG_TPP_TX_PRUNE is hard-code to 0 in driver,
+ *  tx prune always do, tx prune en flag influence lan_dis only
+ */
+#define NSE_AQ_VSI_SW_FLAG_TPP_TX_PRUNE		BIT(0)
+#define NSE_AQ_VSI_SW_FLAG_TPP_RX_PRUNE		BIT(1) /* vlan rx filter en bit */
+#define NSE_AQ_VSI_SW_FLAG_TPP_ALLOW_DEST_OVRD	BIT(2)
+#define NSE_AQ_VSI_SW_FLAG_TPP_SRC_PRUNE	BIT(3)
+#define NSE_AQ_VSI_SW_FLAG_TPP_VSI_EN		BIT(4)
+#define NSE_AQ_VSI_SW_FLAG_TPP_LAN_ENA		BIT(5)
+#define NSE_AQ_VSI_SW_FLAG_TPP_TX_ALLOW_LB	BIT(6)
+#define NSE_AQ_VSI_SW_FLAG_TPP_RX_ALLOW_LB	BIT(7)
+#define NSE_AQ_VSI_SW_FLAG_TPP_OVS_MISS		BIT(8)
+#define NSE_AQ_VSI_SW_FLAG_TPP_MAC_ANTI_SPOOF	BIT(10)
+#define NSE_AQ_VSI_SW_FLAG_TPP_VLAN_ANTI_SPOOF	BIT(11)
+#define NSE_AQ_VSI_SW_FLAG_TPP_MIRR_EN		BIT(15)
+#define NSE_AQ_VSI_SW_FLAG_TPP_MIRR_VSI_S(v)	NSE_S((v), 0xFF, 16)
+#define NSE_AQ_VSI_SW_FLAG_TPP_MIRR_VSI_G(v)	NSE_G((v), 0xFF, 16)
+#define NSE_AQ_VSI_SW_FLAG_TPP_SW_ID_S(v)	NSE_S((v), 0xFF, 24)
+#define NSE_AQ_VSI_SW_FLAG_TPP_SW_ID_G(v)	NSE_G((v), 0xFF, 24)
+
+/* @nse_aqc_vsi_props.rsw_per_vsi_l2ctxt */
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_UPE		BIT(0) /* Unicast promiscuous enable */
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MPE		BIT(1) /* Multicast promiscuous enable */
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_BAM		BIT(2) /* Broadcast accept mode enable */
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VPE		BIT(3) /* VLAN promiscuous enable */
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VACCEPT		BIT(4)
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_AUPE		BIT(5)
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_RX_DEF		BIT(6)
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MAC_SRC_PRUNE	BIT(7)
+#define NSE_AQ_VSI_L2_CTRL_FLAG_RSW_EG_MIRROR		BIT(8)
+
+#define NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_RSVD		0x00
+#define NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_UNTAGGED	0x01
+#define NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_TAGGED	0x02
+#define NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_ALL		0x03
+#define NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_SHOW_ALL_IN_DESC	0x00
+#define NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_SHOW_UP_IN_DESC	0x01
+#define NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_SHOW_NONE		0x02
+#define NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_DO_NOTHING		0x03
+
+#define NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_RSVD		0x00
+#define NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_UNTAGGED	0x01
+#define NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_TAGGED	0x02
+#define NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_ALL		0x03
+#define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_ALL_IN_DESC	0x00
+#define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_UP_IN_DESC	0x01
+#define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_NONE		0x02
+#define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_DO_NOTHING		0x03
+
+/* struct for cmd: NSE_AQ_OPC_SWITCH_RPP_SET_BYPASS */
+struct __rte_packed_begin nse_aqc_switch_rpp_set_bypass {
+	nse_aqc_generic_common_hdr_t hdr;
+
+	/* boolean: bypass RPP or not, TRUE for bypass, FALSE for not bypass */
+	__le32 rpp_bypass;
+	__le32 ll_ctrl_val;
+} __rte_packed_end;
+
 struct __rte_packed_begin nse_aqc_sw_feature_elem {
 	__le16 feature; /* feature type */
 	__le16 param;  /* feature parameter, per feature type */
@@ -338,6 +492,28 @@ struct __rte_packed_begin nse_sch_node_param {
 #define NODE_SECTION_CIR_VALID			16
 #define NODE_SECTION_TC_VAL_VALID		32
 #define NODE_SECTION_PORT_ID_VALID		64
+#define NODE_ARB_MODE_WFQ			0
+#define NODE_ARB_MODE_SP			1
+#define NODE_ARB_MODE_WSP			2
+#define NODE_TYPE_LEAF				0
+#define NODE_TYPE_PARENT			1
+#define NODE_TYPE_LEAF_TC			2
+#define NODE_TYPE_ROOT				3
+
+/* struct for cmd: NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE */
+struct __rte_packed_begin nse_aqc_qos_sch_add_node_one {
+	nse_aqc_generic_common_hdr_t hdr;
+
+	__le32 parent_tnid;
+	__le32 parent_suid;
+	__le32 parent_logic_idx_in_su;
+	__le32 flags;
+	__le32 new_child_tnid; /* FW write back allocate node TNID to here */
+	__le32 prev_sibling_tnid;
+	__le32 next_sibling_tnid;
+	__le32 leaf_node_qid;
+	struct nse_sch_node_param sch_param;
+} __rte_packed_end;
 
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_DEL_NODE_ONE */
 struct __rte_packed_begin nse_aqc_qos_sch_del_node_one {
@@ -369,6 +545,7 @@ struct __rte_packed_begin nse_aqc_qos_sch_del_node_one {
 #define QID_TYPE_LAN_TXQ		0x1
 #define QID_TYPE_RDMA_QSET		0x2
 
+#define NODE_ONE_FLAG_SUG_CHILD_TNID			BIT(0)
 /* the whole child SE is gonna deleted, child_seid = (child_tnid >> 1) */
 #define NODE_ONE_FLAG_DEL_CHILD_SE			BIT(0)
 #define NODE_ONE_FLAG_SUG_PREV_SIBLING_TNID		BIT(1)
@@ -387,6 +564,17 @@ struct __rte_packed_begin nse_aqc_qos_sch_del_node_one {
 #define NODE_ONE_EXIST_SIB_TAIL_CHILD_SE_CNT_MAX	14
 #define NODE_ONE_EXIST_LEAF_SIB_QID2LNID_CNT_MAX	14
 
+/* struct for cmd: NSE_AQ_OPC_QOS_SCH_SUSPEND_RESUME_NODE_ONE */
+struct __rte_packed_begin nse_aqc_qos_sch_suspend_resume_node_one {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 suspend; /* 1 for suspend, 0 for resume */
+	__le16 resume_state;
+	__le32 tnid;
+} __rte_packed_end;
+
+#define RESUME_STATE_EIR	0x2
+#define RESUME_STATE_CIR	0x3
+
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_GET_SET_NODE_PARAM_ONE */
 struct __rte_packed_begin nse_aqc_qos_sch_get_set_node_param_one {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -496,6 +684,32 @@ struct __rte_packed_begin nse_aqc_conf_tdm_legacy_wb_mode {
 	u32 val;
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_RSS_GET_CTL */
+/* struct for cmd: NSE_AQ_OPC_RSS_SET_CTL */
+struct __rte_packed_begin nse_aqc_rss_get_set_ctl {
+	nse_aqc_generic_common_hdr_t hdr;
+
+	__le32 ctl;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_RSS_GET_KEY */
+/* struct for cmd: NSE_AQ_OPC_RSS_SET_KEY */
+struct __rte_packed_begin nse_aqc_rss_get_set_key {
+	nse_aqc_generic_common_hdr_t hdr;
+
+	__le32 key[10];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_RSS_GET_LUT */
+/* struct for cmd: NSE_AQ_OPC_RSS_SET_LUT */
+struct __rte_packed_begin nse_aqc_rss_get_set_lut {
+	nse_aqc_generic_common_hdr_t hdr;
+
+	__le16 lut_start;
+	__le16 lut_size;
+	__le16 lut_data[0]; /* actual size is determined by lut_size */
+} __rte_packed_end;
+
 enum nse_adminq_opc_category {
 	NSE_AQ_OPC_CATEGORY_BASIC	= 0x0,
 	NSE_AQ_OPC_CATEGORY_MISC	= 0x1,
@@ -532,8 +746,12 @@ enum nse_adminq_opc_category_misc_subcodes {
 
 enum nse_adminq_opc_category_switch_subcodes {
 	NSE_AQ_OPC_GET_SW_CFG			= 0x0,
+	NSE_AQ_OPC_SET_PORT_PARAMS		= 0x1,
+	NSE_AQ_OPC_CFG_VSI			= 0x2,
+	NSE_AQ_OPC_FREE_VSI			= 0x4,
 	NSE_AQ_OPC_CLEAR_PF_CFG			= 0x5,
 	NSE_AQ_OPC_GET_COUNTER			= 0x24,
+	NSE_AQ_OPC_SWITCH_RPP_SET_BYPASS	= 0x30,
 	NSE_AQ_OPC_SET_FEATURE			= 0x31,
 	NSE_AQ_OPC_GET_FEATURE			= 0x32,
 	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
@@ -542,7 +760,9 @@ enum nse_adminq_opc_category_switch_subcodes {
 enum nse_adminq_opc_category_qos_subcodes {
 	NSE_AQ_OPC_QOS_SCH_RW_CTL			= 0x10,
 	NSE_AQ_OPC_QOS_SCH_PER_PF_INIT			= 0x11,
+	NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE			= 0x12,
 	NSE_AQ_OPC_QOS_SCH_DEL_NODE_ONE			= 0x13,
+	NSE_AQ_OPC_QOS_SCH_SUSPEND_RESUME_NODE_ONE	= 0x14,
 	NSE_AQ_OPC_QOS_SCH_GET_SET_NODE_PARAM_ONE	= 0x18,
 	NSE_AQ_OPC_QOS_SCH_CONF_PIR			= 0x1C,
 	NSE_AQ_OPC_CATEGORY_QOS_MAX,
@@ -559,6 +779,16 @@ enum nse_adminq_opc_category_lan_subcodes {
 	NSE_AQ_OPC_CATEGORY_LAN_MAX,
 };
 
+enum nse_adminq_opc_category_rcf_subcodes {
+	NSE_AQ_OPC_RSS_GET_CTL			= 0x0,
+	NSE_AQ_OPC_RSS_SET_CTL			= 0x1,
+	NSE_AQ_OPC_RSS_GET_KEY			= 0x2,
+	NSE_AQ_OPC_RSS_SET_KEY			= 0x3,
+	NSE_AQ_OPC_RSS_GET_LUT			= 0x4,
+	NSE_AQ_OPC_RSS_SET_LUT			= 0x5,
+	NSE_AQ_OPC_CATEGORY_RCF_MAX,
+};
+
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_MAX	100000	/* 100 ms */
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_DFLT	10000	/* 10 ms */
 #define NSE_SQ_CMD_RETRY_INTERVAL_US_MIN	1000	/* 1ms */
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 8fc0751d9d..bae4cf9416 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -986,3 +986,34 @@ void nse_deinit_pf(struct nse_pf *pf)
 	nse_lan_deinit_tso_hsb(pf);
 	nse_deinit_pf_fw_opt_features(pf);
 }
+
+int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
+			      u16 vsi_abs_num, u8 ll_tc_map)
+{
+	struct nse_aqc_switch_rpp_set_bypass buf;
+	struct nse_aq_desc desc;
+	u32 ll_ctrl;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return NSE_SUCCESS;
+
+	memset(&buf, 0, sizeof(buf));
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH,
+			      NSE_AQ_OPC_SWITCH_RPP_SET_BYPASS);
+	nse_fill_dflt_aq_common_hdr(hw, &buf.hdr, vsi_abs_num);
+
+	if (en) {
+		buf.rpp_bypass = cpu_to_le32(1);
+		ll_ctrl = BIT(27) | /* vsi_en = TRUE */
+			  NSE_S(vsi_abs_num, 0xFF, 19) | /* vsi */
+			  ll_tc_map;
+	} else {
+		buf.rpp_bypass = cpu_to_le32(0);
+		ll_ctrl = 0;
+	}
+
+	buf.ll_ctrl_val = cpu_to_le32(ll_ctrl);
+
+	return nse_aq_send_cmd(hw, &desc, &buf, sizeof(buf));
+}
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 249116e679..08ad6c37ba 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -35,4 +35,7 @@ int nse_lmac_phy_init_early(struct nse_hw *hw);
 int nse_init_pf(struct nse_pf *pf);
 void nse_deinit_pf(struct nse_pf *pf);
 
+int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
+			      u16 vsi_abs_num, u8 ll_tc_map);
+
 #endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 664de4a21c..7c407394e8 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -350,6 +350,7 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
 
+	nse_vsi_release_all(pf);
 	nse_clear_interrupt_scheme(pf);
 	nse_clear_rss_scheme(pf);
 	nse_clear_lanq_scheme(pf);
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 2884b7eeb5..2e2231c7f8 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -2,11 +2,41 @@
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
 #include <ethdev_driver.h>
+#include <rte_tailq.h>
 
 #include "nse_type.h"
 #include "nse_ethdev.h"
+#include "nse_switch.h"
+#include "nse_sched.h"
 #include "nse_logs.h"
 #include "nse_lib.h"
+#include "nse_common.h"
+
+const char *nse_vsi_type_str(enum nse_vsi_type vsi_type)
+{
+	switch (vsi_type) {
+	case NSE_VSI_PF:
+		return "NSE_VSI_PF";
+	case NSE_VSI_VF:
+		return "NSE_VSI_VF";
+	case NSE_VSI_SWITCHDEV_CTRL:
+		return "NSE_VSI_SWITCHDEV_CTRL";
+	default:
+		return "unknown";
+	}
+}
+
+static int nse_nonvf_vsi_owner_id(enum nse_vsi_type type, u16 *res_owner_id)
+{
+	if (type == NSE_VSI_PF) /* only 1 PF VSI */
+		*res_owner_id = NSE_RES_VSI_ID_PF;
+	else if (type == NSE_VSI_SWITCHDEV_CTRL)
+		*res_owner_id = NSE_RES_VSI_ID_SWITCHDEV_CTRL;
+	else
+		return -ENOTSUP;
+
+	return 0;
+}
 
 int nse_init_vsi_scheme(struct nse_pf *pf)
 {
@@ -177,3 +207,1935 @@ void nse_clear_interrupt_scheme(struct nse_pf *pf)
 		pf->irq_tracker_self_region = NULL;
 	}
 }
+
+/**
+ * nse_search_res - Search the tracker for a block of resources
+ * @res: pointer to the resource
+ * @needed: size of the block needed
+ * @id: identifier to track owner
+ *
+ * Returns the base item index of the block, or -ENOMEM for error
+ */
+static int nse_search_res(struct nse_res_tracker *res, u16 needed, u16 id)
+{
+	u16 start = 0, end = 0;
+
+	if (needed > res->end)
+		return -ENOMEM;
+
+	id |= NSE_RES_VALID_BIT;
+
+	do {
+		/* skip already allocated entries */
+		if (res->list[end++] & NSE_RES_VALID_BIT) {
+			start = end;
+			if ((start + needed) > res->end)
+				break;
+		}
+
+		if (end == (start + needed)) {
+			int i = start;
+
+			/* there was enough, so assign it to the requestor */
+			while (i != end)
+				res->list[i++] = id;
+
+			return start;
+		}
+	} while (end < res->end);
+
+	return -ENOMEM;
+}
+
+/**
+ * nse_get_res - get a block of resources
+ * @res: pointer to the resource
+ * @needed: size of the block needed
+ * @id: identifier to track owner
+ * @index: output base item index of the block, updated only on success
+ *
+ * Returns 0 on success, or a negative error code on failure
+ */
+static int
+nse_get_res(struct nse_res_tracker *res, u16 needed, u16 id, u16 *index)
+{
+	int ret;
+
+	if (!res || !index)
+		return -EINVAL;
+
+	if (!needed || needed > res->num_entries || id >= NSE_RES_VALID_BIT) {
+		PMD_INIT_LOG(ERR,
+			     "param err: needed=%d, num_entries = %d id=0x%04x",
+			     needed, res->num_entries, id);
+		return -EINVAL;
+	}
+
+	ret = nse_search_res(res, needed, id);
+	if (ret < 0)
+		return ret;
+
+	*index = ret;
+	return 0;
+}
+
+/**
+ * nse_free_res - free a block of resources
+ * @res: pointer to the resource
+ * @index: starting index previously provided by nse_get_res
+ * @id: identifier to track owner
+ */
+static void
+nse_free_res(struct nse_res_tracker *res, u16 index, u16 id)
+{
+	int i;
+
+	if (!res || index >= res->end)
+		return;
+
+	id |= NSE_RES_VALID_BIT;
+	for (i = index; i < res->end && res->list[i] == id; i++)
+		res->list[i] = 0;
+}
+
+static u16 nse_get_free_res_count(struct nse_res_tracker *res)
+{
+	u16 i, count = 0;
+
+	for (i = 0; i < res->end; i++)
+		if (!(res->list[i] & NSE_RES_VALID_BIT))
+			count++;
+
+	return count;
+}
+
+static u16 nse_get_free_res_count_max_contig(struct nse_res_tracker *res)
+{
+	u16 i, cur_count = 0, max_count = 0;
+
+	for (i = 0; i < res->end; i++) {
+		if (!(res->list[i] & NSE_RES_VALID_BIT)) {
+			cur_count++;
+		} else {
+			if (cur_count > max_count)
+				max_count = cur_count;
+
+			cur_count = 0;
+		}
+	}
+
+	/* for all valid case */
+	if (cur_count > max_count)
+		max_count = cur_count;
+
+	return max_count;
+}
+
+static u16 nse_get_avail_rxq_count(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->lan_rxq_tracker_mutex);
+	ret = nse_get_free_res_count(pf->lan_rxq_tracker);
+	nse_release_lock(&pf->lan_rxq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_rxq_count_max_contig(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->lan_rxq_tracker_mutex);
+	ret = nse_get_free_res_count_max_contig(pf->lan_rxq_tracker);
+	nse_release_lock(&pf->lan_rxq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_txq_count(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->lan_txq_tracker_mutex);
+	ret = nse_get_free_res_count(pf->lan_txq_tracker);
+	nse_release_lock(&pf->lan_txq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_txq_count_max_contig(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->lan_txq_tracker_mutex);
+	ret = nse_get_free_res_count_max_contig(pf->lan_txq_tracker);
+	nse_release_lock(&pf->lan_txq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_txcq_count(struct nse_pf *pf)
+{
+	u16 ret;
+
+	if (!pf->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	nse_acquire_lock(&pf->lan_txcq_tracker_mutex);
+	ret = nse_get_free_res_count(pf->lan_txcq_tracker);
+	nse_release_lock(&pf->lan_txcq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_txcq_count_max_contig(struct nse_pf *pf)
+{
+	u16 ret;
+
+	if (!pf->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	nse_acquire_lock(&pf->lan_txcq_tracker_mutex);
+	ret = nse_get_free_res_count_max_contig(pf->lan_txcq_tracker);
+	nse_release_lock(&pf->lan_txcq_tracker_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_irq_self_region_count(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->irq_tracker_self_region_mutex);
+	ret = nse_get_free_res_count(pf->irq_tracker_self_region);
+	nse_release_lock(&pf->irq_tracker_self_region_mutex);
+
+	return ret;
+}
+
+static u16 nse_get_avail_irq_self_region_max_contig(struct nse_pf *pf)
+{
+	u16 ret;
+
+	nse_acquire_lock(&pf->irq_tracker_self_region_mutex);
+	ret = nse_get_free_res_count_max_contig(pf->irq_tracker_self_region);
+	nse_release_lock(&pf->irq_tracker_self_region_mutex);
+
+	return ret;
+}
+
+static int nse_vsi_determine_lanq_irq_space_pf(struct nse_vsi *vsi)
+{
+	u16 val16, avail, need_reserve = 0;
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+
+	val16 = nse_get_avail_irq_self_region_count(pf);
+	if (val16 <= need_reserve) {
+		nse_err(hw,
+			"Cannot determine PF-main-VSI IRQ space, avail=%d <= %d",
+			val16, need_reserve);
+		return -ENOSPC;
+	}
+	val16 -= need_reserve;
+
+	avail = nse_get_avail_irq_self_region_max_contig(pf);
+	if (val16 > avail)
+		val16 = avail;
+	vsi->num_q_vectors = val16;
+
+	val16 = nse_get_avail_rxq_count(pf);
+	if (val16 <= need_reserve) {
+		nse_err(hw,
+			"Cannot determine PF-main-VSI RXQ space, avail=%d <= %d",
+			val16, need_reserve);
+		return -ENOSPC;
+	}
+	val16 -= need_reserve;
+
+	avail = nse_get_avail_rxq_count_max_contig(pf);
+	if (val16 > avail)
+		val16 = avail;
+	vsi->alloc_rxq = val16;
+
+	val16 = nse_get_avail_txq_count(pf);
+	if (val16 <= need_reserve) {
+		nse_err(hw,
+			"Cannot determine PF-main-VSI TXQ space, avail=%d <= %d",
+			val16, need_reserve);
+		return -ENOSPC;
+	}
+	val16 -= need_reserve;
+
+	avail = nse_get_avail_txq_count_max_contig(pf);
+	if (val16 > avail)
+		val16 = avail;
+	vsi->alloc_txq = val16;
+
+	/* get the least out of 3 ... */
+	vsi->alloc_txq = min(vsi->alloc_txq, NSE_MAIN_VSI_MAX_QPS);
+	vsi->alloc_txq = min(vsi->alloc_txq, vsi->num_q_vectors);
+	vsi->alloc_txq = min(vsi->alloc_txq, vsi->alloc_rxq);
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		val16 = nse_get_avail_txcq_count(pf);
+		if (val16 <= need_reserve) {
+			nse_err(hw,
+				"Cannot determine PF-main-VSI TXCQ space, avail=%d <= %d",
+				val16, need_reserve);
+			return -ENOSPC;
+		}
+		val16 -= need_reserve;
+
+		avail = nse_get_avail_txcq_count_max_contig(pf);
+		if (val16 > avail)
+			val16 = avail;
+		vsi->alloc_txcq = val16;
+
+		/* get the least --- also consider TXCQ */
+		vsi->alloc_txq = min(vsi->alloc_txq, vsi->alloc_txcq);
+		vsi->alloc_txcq = vsi->alloc_txq;
+	}
+
+	vsi->alloc_rxq = vsi->alloc_txq;
+	vsi->num_q_vectors = vsi->alloc_txq;
+
+	nse_debug(hw, NSE_DBG_LAN,
+		  "[%s]PF-main-VSI, num_q_vectors=%d, alloc_rxq=%d, alloc_txq=%d, alloc_txcq=%d",
+		  __func__, vsi->num_q_vectors, vsi->alloc_rxq, vsi->alloc_txq, vsi->alloc_txcq);
+
+	if (!vsi->num_q_vectors || !vsi->alloc_rxq || !vsi->alloc_txq) {
+		nse_err(hw,
+			"[%s]BAD: one zero in PF-main-VSI, num_q_vectors=%d, alloc rxq=%d, txq=%d",
+			__func__, vsi->num_q_vectors, vsi->alloc_rxq, vsi->alloc_txq);
+		return -ENOSPC;
+	}
+
+	return 0;
+}
+
+static int nse_vsi_determine_lanq_irq_space(struct nse_vsi *vsi)
+{
+	enum nse_vsi_type vsi_type = vsi->type;
+	struct nse_hw *hw = vsi->hw;
+
+	if (vsi_type == NSE_VSI_PF)
+		return nse_vsi_determine_lanq_irq_space_pf(vsi);
+
+	if (vsi_type == NSE_VSI_SWITCHDEV_CTRL) {
+		vsi->alloc_rxq = 1;
+		vsi->alloc_txq = 1;
+		vsi->alloc_txcq = 1;
+		vsi->num_q_vectors = 1;
+	} else {
+		nse_err(hw, "[%s]BAD: Unknown VSI type %d", __func__, vsi_type);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int nse_vsi_accquire_lanq_irq_space(struct nse_vsi *vsi)
+{
+	u16 rxq_owner_id = 0, txq_owner_id = 0, txcq_owner_id = 0, irq_owner_id = 0;
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0;
+
+	/* for nonVF VSI */
+	nse_acquire_lock(&pf->lan_rxq_tracker_mutex);
+	nse_acquire_lock(&pf->lan_txq_tracker_mutex);
+	nse_acquire_lock(&pf->lan_txcq_tracker_mutex);
+	nse_acquire_lock(&pf->irq_tracker_self_region_mutex);
+
+	if (vsi->type == NSE_VSI_PF) {
+		rxq_owner_id = NSE_RES_LAN_RXQ_ID_PF;
+		txq_owner_id = NSE_RES_LAN_TXQ_ID_PF;
+		txcq_owner_id = NSE_RES_LAN_TXCQ_ID_NONVF_VSI_BASE + vsi->idx;
+	} else if (vsi->type == NSE_VSI_SWITCHDEV_CTRL) {
+		rxq_owner_id = NSE_RES_LAN_RXQ_ID_SWITCHDEV_CTRL;
+		txq_owner_id = NSE_RES_LAN_TXQ_ID_SWITCHDEV_CTRL;
+		txcq_owner_id = NSE_RES_LAN_TXCQ_ID_NONVF_VSI_BASE + vsi->idx;
+	} else {
+		nse_err(hw, "[%s] FAIL to get res: unsupported vsi->type = %d",
+			__func__, vsi->type);
+		ret = -ENOTSUP;
+		goto unlock;
+	}
+
+	ret = nse_get_res(pf->lan_rxq_tracker, vsi->alloc_rxq, rxq_owner_id,
+			  &vsi->vsi_rxq_space_start);
+	if (ret) {
+		nse_err(hw,
+			"[%s] FAIL: acquire VSI-RXQ-space, alloc_rxq=%d, avail=%d",
+			__func__, vsi->alloc_rxq,
+			nse_get_free_res_count_max_contig(pf->lan_rxq_tracker));
+		goto fail;
+	}
+
+	ret = nse_get_res(pf->lan_txq_tracker, vsi->alloc_txq, txq_owner_id,
+			  &vsi->vsi_txq_space_start);
+	if (ret) {
+		nse_err(hw,
+			"[%s] FAIL: acquire VSI-TXQ-space, alloc_txq=%d, avail=%d",
+			__func__, vsi->alloc_txq,
+			nse_get_free_res_count_max_contig(pf->lan_txq_tracker));
+		goto fail;
+	}
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		ret = nse_get_res(pf->lan_txcq_tracker, vsi->alloc_txcq, txcq_owner_id,
+				  &vsi->vsi_txcq_space_start);
+		if (ret) {
+			nse_err(hw,
+				"[%s] FAIL: acquire VSI-TXCQ-space, alloc_txq=%d, avail=%d",
+				__func__, vsi->alloc_txcq,
+				nse_get_free_res_count_max_contig(pf->lan_txcq_tracker));
+			goto fail;
+		}
+	}
+
+	irq_owner_id = NSE_RES_IRQ_ID_NONVF_VSI_BASE + vsi->idx;
+	ret = nse_get_res(pf->irq_tracker_self_region, vsi->num_q_vectors, irq_owner_id,
+			  &vsi->base_vector);
+	if (ret) {
+		nse_err(hw,
+			"[%s] FAIL: acquire VSI-IRQ-space, num_q_vectors=%d, avail=%d",
+			__func__, vsi->num_q_vectors,
+			nse_get_free_res_count_max_contig(pf->irq_tracker_self_region));
+		goto fail;
+	}
+
+	goto unlock;
+
+fail:
+	if (vsi->vsi_rxq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_rxq_tracker, vsi->vsi_rxq_space_start, rxq_owner_id);
+
+	if (vsi->vsi_txq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_txq_tracker, vsi->vsi_txq_space_start, txq_owner_id);
+
+	if (vsi->sw_conf.lan_tx_use_cq && vsi->vsi_txcq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_txcq_tracker, vsi->vsi_txcq_space_start, txcq_owner_id);
+
+	if (vsi->base_vector != NSE_INVAL_IRQ_ID)
+		nse_free_res(pf->irq_tracker_self_region, vsi->base_vector, irq_owner_id);
+
+	vsi->vsi_rxq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txcq_space_start = NSE_INVAL_Q_ID;
+	vsi->base_vector = NSE_INVAL_IRQ_ID;
+
+unlock:
+	nse_release_lock(&pf->irq_tracker_self_region_mutex);
+	nse_release_lock(&pf->lan_txcq_tracker_mutex);
+	nse_release_lock(&pf->lan_txq_tracker_mutex);
+	nse_release_lock(&pf->lan_rxq_tracker_mutex);
+
+	return ret;
+}
+
+static void nse_vsi_release_lanq_irq_space(struct nse_vsi *vsi)
+{
+	u16 rxq_owner_id = 0, txq_owner_id = 0, txcq_owner_id = 0, irq_owner_id = 0;
+	struct nse_pf *pf = vsi->pf;
+
+	/* the whole VF-rxq/txq region would be put as a whole, not per-VF */
+	if (vsi->type == NSE_VSI_VF)
+		return;
+
+	/* the following logic only handle nonVF VSI */
+	if (vsi->type == NSE_VSI_PF) {
+		rxq_owner_id = NSE_RES_LAN_RXQ_ID_PF;
+		txq_owner_id = NSE_RES_LAN_TXQ_ID_PF;
+		txcq_owner_id = NSE_RES_LAN_TXCQ_ID_NONVF_VSI_BASE + vsi->idx;
+	} else if (vsi->type == NSE_VSI_SWITCHDEV_CTRL) {
+		rxq_owner_id = NSE_RES_LAN_RXQ_ID_SWITCHDEV_CTRL;
+		txq_owner_id = NSE_RES_LAN_TXQ_ID_SWITCHDEV_CTRL;
+		txcq_owner_id = NSE_RES_LAN_TXCQ_ID_NONVF_VSI_BASE + vsi->idx;
+	} else {
+		return;
+	}
+
+	irq_owner_id = NSE_RES_IRQ_ID_NONVF_VSI_BASE + vsi->idx;
+
+	nse_acquire_lock(&pf->lan_rxq_tracker_mutex);
+	nse_acquire_lock(&pf->lan_txq_tracker_mutex);
+	nse_acquire_lock(&pf->lan_txcq_tracker_mutex);
+	nse_acquire_lock(&pf->irq_tracker_self_region_mutex);
+
+	if (vsi->vsi_rxq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_rxq_tracker, vsi->vsi_rxq_space_start, rxq_owner_id);
+
+	if (vsi->vsi_txq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_txq_tracker, vsi->vsi_txq_space_start, txq_owner_id);
+
+	if (vsi->sw_conf.lan_tx_use_cq && vsi->vsi_txcq_space_start != NSE_INVAL_Q_ID)
+		nse_free_res(pf->lan_txcq_tracker, vsi->vsi_txcq_space_start, txcq_owner_id);
+
+	if (vsi->base_vector != NSE_INVAL_IRQ_ID)
+		nse_free_res(pf->irq_tracker_self_region, vsi->base_vector, irq_owner_id);
+
+	vsi->vsi_rxq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txcq_space_start = NSE_INVAL_Q_ID;
+	vsi->base_vector = NSE_INVAL_IRQ_ID;
+
+	nse_release_lock(&pf->irq_tracker_self_region_mutex);
+	nse_release_lock(&pf->lan_txcq_tracker_mutex);
+	nse_release_lock(&pf->lan_txq_tracker_mutex);
+	nse_release_lock(&pf->lan_rxq_tracker_mutex);
+}
+
+static void nse_vsi_free_arrays(struct nse_vsi *vsi)
+{
+	if (vsi->rxq_vec_map)
+		rte_free(vsi->rxq_vec_map);
+	if (vsi->txq_vec_map)
+		rte_free(vsi->txq_vec_map);
+	if (vsi->txcq_vec_map)
+		rte_free(vsi->txcq_vec_map);
+	if (vsi->rx_rings)
+		rte_free(vsi->rx_rings);
+	if (vsi->tx_rings)
+		rte_free(vsi->tx_rings);
+	if (vsi->txcq_rings)
+		rte_free(vsi->txcq_rings);
+
+	vsi->rxq_vec_map = NULL;
+	vsi->txq_vec_map = NULL;
+	vsi->txcq_vec_map = NULL;
+
+	vsi->rx_rings = NULL;
+	vsi->tx_rings = NULL;
+	vsi->txcq_rings = NULL;
+}
+
+static int nse_vsi_alloc_arrays(struct nse_vsi *vsi)
+{
+	vsi->rxq_vec_map = rte_calloc(NULL, vsi->alloc_rxq, sizeof(u16), 0);
+	vsi->txq_vec_map = rte_calloc(NULL, vsi->alloc_txq, sizeof(u16), 0);
+	if (!vsi->rxq_vec_map || !vsi->txq_vec_map)
+		goto mem_fail;
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		vsi->txcq_vec_map = rte_calloc(NULL, vsi->alloc_txcq,
+					       sizeof(u16), 0);
+		if (!vsi->txcq_vec_map)
+			goto mem_fail;
+	}
+
+	/* allocate memory for both Tx and Rx ring pointers */
+	vsi->tx_rings = rte_calloc(NULL, vsi->alloc_txq,
+				   sizeof(*vsi->tx_rings), 0);
+	if (!vsi->tx_rings)
+		goto mem_fail;
+
+	vsi->rx_rings = rte_calloc(NULL, vsi->alloc_rxq,
+				   sizeof(*vsi->rx_rings), 0);
+	if (!vsi->rx_rings)
+		goto mem_fail;
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		vsi->txcq_rings = rte_calloc(NULL, vsi->alloc_txcq,
+					     sizeof(*vsi->txcq_rings), 0);
+		if (!vsi->txcq_rings)
+			goto mem_fail;
+	}
+
+	return 0;
+
+mem_fail:
+	nse_vsi_free_arrays(vsi);
+	return -ENOMEM;
+}
+
+static int nse_get_free_slot(void *array, int size)
+{
+	int **tmp_array = (int **)array;
+	int i = 0, next;
+
+	while ((i < size) && (tmp_array[i]))
+		i++;
+	if (i == size)
+		next = NSE_NO_VSI;
+	else
+		next = i;
+
+	return next;
+}
+
+static void
+nse_init_main_vsi_filter_list(struct nse_vsi *vsi)
+{
+	TAILQ_INIT(&vsi->main_vsi_mac_list);
+	TAILQ_INIT(&vsi->main_vsi_vlan_list);
+	vsi->main_vsi_mac_num = 0;
+	vsi->main_vsi_vlan_num = 0;
+}
+
+static void
+nse_remove_main_vsi_filter_list(struct nse_vsi *vsi)
+{
+	struct nse_vlan_filter *v_f;
+	struct nse_mac_filter *m_f;
+	void *temp;
+
+	if (vsi->type != NSE_VSI_PF)
+		return;
+
+	RTE_TAILQ_FOREACH_SAFE(m_f, &vsi->main_vsi_mac_list, next, temp) {
+		/* Remove the mac addr from mac list */
+		TAILQ_REMOVE(&vsi->main_vsi_mac_list, m_f, next);
+		rte_free(m_f);
+	}
+
+	vsi->main_vsi_mac_num = 0;
+
+	RTE_TAILQ_FOREACH_SAFE(v_f, &vsi->main_vsi_vlan_list, next, temp) {
+		/* Remove the vlan id from vlan list */
+		TAILQ_REMOVE(&vsi->main_vsi_vlan_list, v_f, next);
+		rte_free(v_f);
+	}
+
+	vsi->main_vsi_vlan_num = 0;
+}
+
+static int nse_vsi_clear(struct nse_vsi *vsi)
+{
+	struct nse_pf *pf;
+	struct nse_hw *hw;
+
+	if (!vsi)
+		return 0;
+
+	if (!vsi->pf || !vsi->hw)
+		return -EINVAL;
+
+	pf = vsi->pf;
+	hw = vsi->hw;
+
+	if (!pf->vsi[vsi->idx] || pf->vsi[vsi->idx] != vsi) {
+		nse_debug(hw, NSE_DBG_SW,
+			  "[%s] vsi does not exist at pf->vsi[%d]",
+			  __func__, vsi->idx);
+		return -EINVAL;
+	}
+
+	nse_acquire_lock(&pf->vsi_tracker_mutex);
+
+	/* updates the PF for this cleared VSI */
+
+	pf->vsi[vsi->idx] = NULL;
+	if (pf->main_vsi == vsi)
+		pf->main_vsi = NULL;
+	if (vsi->type != NSE_VSI_VF) {
+		pf->next_nonvf_vsi = vsi->idx;
+		if (vsi->vsi_rel_num != NSE_VSI_INVAL_ID)
+			nse_free_res(pf->vsi_tracker, vsi->vsi_rel_num,
+				     vsi->nonvf_vsi_res_owner_id);
+	}
+
+	nse_release_lock(&pf->vsi_tracker_mutex);
+
+	nse_vsi_free_arrays(vsi);
+	rte_free(vsi);
+
+	return 0;
+}
+
+static struct nse_vsi *
+nse_vsi_alloc(struct nse_pf *pf, enum nse_vsi_type vsi_type)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_vsi *vsi = NULL;
+	int ret;
+
+	nse_acquire_lock(&pf->vsi_tracker_mutex);
+
+	/* Not implemented yet */
+	if (vsi_type == NSE_VSI_VF)
+		goto unlock;
+
+	if (pf->next_nonvf_vsi == NSE_NO_VSI) {
+		nse_err(hw, "[%s] BAD: out of VSI slots!", __func__);
+		goto unlock;
+	}
+
+	vsi = rte_zmalloc(NULL, sizeof(struct nse_vsi), 0);
+	if (!vsi) {
+		nse_err(hw, "[%s] FAIL to alloc mem!", __func__);
+		goto unlock;
+	}
+
+	vsi->type = vsi_type;
+	vsi->adapter = pf->adapter;
+	vsi->pf = pf;
+	vsi->hw = hw;
+
+	/* set fixed right after vsi allocated */
+	vsi->sw_conf.lan_tx_use_cq = pf->sw_conf.lan_tx_use_cq;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_ONLY_HANDLE_L2TAG1))
+		vsi->vlan_tx_flag = NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG1;
+	else
+		vsi->vlan_tx_flag = NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG2;
+
+	nse_init_main_vsi_filter_list(vsi);
+
+	/* SW allocate VSI from vsi_tracker. */
+	vsi->vsi_rel_num = NSE_VSI_INVAL_ID;
+	vsi->vsi_abs_num = NSE_VSI_INVAL_ID;
+
+	/* here we peek pf->next_nonvf_vsi, cauz we are sure gonna use it */
+	if (nse_nonvf_vsi_owner_id(vsi_type, &vsi->nonvf_vsi_res_owner_id)) {
+		nse_err(hw, "[%s] FAIL: nonvf_vsi_owner_id()", __func__);
+		goto err;
+	}
+
+	ret = nse_get_res(pf->vsi_tracker, 1, vsi->nonvf_vsi_res_owner_id,
+			  &vsi->vsi_rel_num);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: get_res(vsi_tracker)", __func__);
+		goto err;
+	}
+
+	vsi->vsi_abs_num = pf->vsi_space_start + vsi->vsi_rel_num;
+
+	if (vsi->type == NSE_VSI_SWITCHDEV_CTRL)
+		vsi->rxdid = NSE_RXDID_FLEX_SWITCHDEV;
+	else
+		vsi->rxdid = NSE_RXDID_FLEX_NIC;
+
+	/* later we will set in nse_vsi_accquire_lanq_irq_space() */
+	vsi->vsi_rxq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txq_space_start = NSE_INVAL_Q_ID;
+	vsi->vsi_txcq_space_start = NSE_INVAL_Q_ID;
+	vsi->base_vector = NSE_INVAL_IRQ_ID;
+
+	ret = nse_vsi_determine_lanq_irq_space(vsi);
+	if (ret)
+		goto err;
+
+	ret = nse_vsi_alloc_arrays(vsi);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: vsi_alloc_arrays()", __func__);
+		goto err;
+	}
+
+	/* fill slot and make note of the index */
+	vsi->idx = pf->next_nonvf_vsi;
+	pf->vsi[vsi->idx] = vsi;
+
+	/* prepare pf->next_vsi for next use */
+	pf->next_nonvf_vsi = nse_get_free_slot(pf->vsi,
+					       pf->nonvf_vsi_region_size);
+
+	goto unlock;
+
+err:
+	if (vsi && vsi->vsi_rel_num != NSE_VSI_INVAL_ID)
+		nse_free_res(pf->vsi_tracker, vsi->vsi_rel_num,
+			     vsi->nonvf_vsi_res_owner_id);
+
+	if (vsi) {
+		rte_free(vsi);
+		vsi = NULL;
+	}
+
+unlock:
+	nse_release_lock(&pf->vsi_tracker_mutex);
+	return vsi;
+}
+
+/**
+ * nse_simple_log2 - floor(log2(v))
+ * @v: input value
+ *
+ * Locate the highest set bit by narrowing the search to 8, 4, 2
+ * and finally 1 bit, accumulating the corresponding shifts.
+ *
+ * Return floor(log2(v)), or 0 if v is 0.
+ */
+static u16 nse_simple_log2(u16 v)
+{
+	u16 shift, r;
+
+	r = (v > 0xFF) << 3;
+	v >>= r;
+
+	shift = (v > 0xF) << 2;
+	v >>= shift;
+	r |= shift;
+
+	shift = (v > 0x3) << 1;
+	v >>= shift;
+	r |= shift;
+
+	r |= (v >> 1);
+
+	return r;
+}
+
+static int nse_vsi_rss_init(struct nse_vsi *vsi)
+{
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0;
+
+	if (!vsi->alloc_rxq)
+		return -EINVAL;
+
+	vsi->rss_key_size = NSE_RSS_KEY_SIZE;
+	vsi->rss_lut_size = vsi->alloc_rxq * NSE_RXQ_RSS_LUT_SCALE;
+	vsi->rss_lut_size_log2 = nse_simple_log2(vsi->rss_lut_size);
+	vsi->rss_lut_size_aligned = 1 << vsi->rss_lut_size_log2;
+
+	vsi->rss_ctl_user_req_alg = NSE_VSI_RSS_CTL_ALG_IPV4_TCP |
+				    NSE_VSI_RSS_CTL_ALG_IPV4 |
+				    NSE_VSI_RSS_CTL_ALG_IPV6 |
+				    NSE_VSI_RSS_CTL_ALG_IPV6_TCP;
+
+	nse_acquire_lock(&pf->rss_lut_tracker_mutex);
+
+	vsi->rss_key = rte_zmalloc(NULL, NSE_RSS_KEY_SIZE, 0);
+	vsi->rss_lut = rte_zmalloc(NULL, sizeof(u16) * vsi->rss_lut_size_aligned, 0);
+
+	if (!vsi->rss_key || !vsi->rss_lut) {
+		nse_err(hw, "[%s] FAIL: alloc rss_key or rss_lut", __func__);
+		ret = -ENOMEM;
+		goto fail;
+	}
+
+	/* here use vsi->idx as ID, since it is unique inside [0, 255]*/
+	ret = nse_get_res(pf->rss_lut_tracker, vsi->rss_lut_size,
+			  vsi->idx, &vsi->rss_lut_start);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: get_res(rss_lut_size=%d)",
+			__func__, vsi->rss_lut_size);
+		goto fail;
+	}
+
+	goto unlock;
+
+fail:
+	if (vsi->rss_key)
+		rte_free(vsi->rss_key);
+	if (vsi->rss_lut)
+		rte_free(vsi->rss_lut);
+
+	vsi->rss_key = NULL;
+	vsi->rss_lut = NULL;
+	vsi->rss_lut_size = 0;
+
+unlock:
+	nse_release_lock(&pf->rss_lut_tracker_mutex);
+	return ret;
+}
+
+static void nse_vsi_rss_deinit(struct nse_vsi *vsi)
+{
+	struct nse_pf *pf = vsi->pf;
+
+	/* not init yet */
+	if (!vsi->rss_lut_size)
+		return;
+
+	nse_acquire_lock(&pf->rss_lut_tracker_mutex);
+	nse_free_res(pf->rss_lut_tracker, vsi->rss_lut_start, vsi->idx);
+	nse_release_lock(&pf->rss_lut_tracker_mutex);
+
+	if (vsi->rss_key)
+		rte_free(vsi->rss_key);
+	if (vsi->rss_lut)
+		rte_free(vsi->rss_lut);
+
+	vsi->rss_key = NULL;
+	vsi->rss_lut = NULL;
+	vsi->rss_lut_size = 0;
+}
+
+static int nse_aq_rss_set_ctl(struct nse_vsi *vsi, u32 rssctl)
+{
+	struct nse_aqc_rss_get_set_ctl cmd_buf = { 0 };
+	struct nse_hw *hw = vsi->hw;
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_RCF,
+			      NSE_AQ_OPC_RSS_SET_CTL);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_buf.hdr, vsi->vsi_abs_num);
+
+	cmd_buf.ctl = cpu_to_le32(rssctl);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_buf, sizeof(cmd_buf));
+}
+
+static int nse_aq_rss_set_key(struct nse_vsi *vsi, u8 *key)
+{
+	struct nse_aqc_rss_get_set_key cmd_buf = { 0 };
+	struct nse_hw *hw = vsi->hw;
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_RCF,
+			      NSE_AQ_OPC_RSS_SET_KEY);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_buf.hdr, vsi->vsi_abs_num);
+
+	memcpy(cmd_buf.key, key, NSE_RSS_KEY_SIZE);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_buf, sizeof(cmd_buf));
+}
+
+static int nse_aq_rss_set_lut(struct nse_vsi *vsi, u16 lut_start,
+			      u16 lut_size, u16 *lut_data)
+{
+	struct nse_aqc_rss_get_set_lut *buf;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_aq_desc desc;
+	size_t buf_size;
+	int status;
+	u16 i = 0;
+
+	buf_size = sizeof(*buf) + (lut_size * sizeof(u16));
+	buf = (struct nse_aqc_rss_get_set_lut *)rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_RCF,
+			      NSE_AQ_OPC_RSS_SET_LUT);
+	nse_fill_dflt_aq_common_hdr(hw, &buf->hdr, vsi->vsi_abs_num);
+
+	buf->lut_start = cpu_to_le16(lut_start);
+	buf->lut_size = cpu_to_le16(lut_size);
+
+	/* need to convert to LE order */
+	for (i = 0; i < lut_size; i++)
+		buf->lut_data[i] = cpu_to_le16(lut_data[i]);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, buf_size);
+
+	rte_free(buf);
+	return status;
+}
+
+static int nse_rss_set_ctl(struct nse_vsi *vsi)
+{
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	u32 rss_ctl;
+	int status;
+
+	/* not init yet */
+	if (!vsi->rss_lut_size)
+		return -EIO;
+
+	/* construct rss_ctl */
+	vsi->rss_ctl = NSE_VSI_RSS_CTL_EN;
+	vsi->rss_ctl |= NSE_VSI_RSS_CTL_RSSBIT(vsi->rss_lut_size_log2);
+	vsi->rss_ctl |= NSE_VSI_RSS_CTL_FIRST_LUT(vsi->rss_lut_start +
+						  pf->rss_lut_start);
+	rss_ctl = vsi->rss_ctl | vsi->rss_ctl_user_req_alg;
+	status = nse_aq_rss_set_ctl(vsi, rss_ctl);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: aq_rss_set_ctl()");
+		return -EIO;
+	}
+
+	/* save alg in rss_ctl only after success */
+	vsi->rss_ctl = rss_ctl;
+
+	return 0;
+}
+
+static int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	if (!seed)
+		return -EINVAL;
+
+	status = nse_aq_rss_set_key(vsi, seed);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: aq_rss_set_key()");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int nse_rss_set_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size)
+{
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	u16 *abs_lut = NULL;
+	int status;
+	u16 i = 0;
+
+	if (!lut || !lut_size)
+		return -EINVAL;
+
+	/* not allow to set beyond my part */
+	if (lut_size > vsi->rss_lut_size_aligned)
+		return -EINVAL;
+
+	abs_lut = rte_zmalloc(NULL, sizeof(u16) * lut_size, 0);
+	if (!abs_lut)
+		return -ENOMEM;
+
+	for (i = 0; i < lut_size; i++) {
+		if (lut[i] >= vsi->alloc_rxq) {
+			nse_warn(hw,
+				 "[%s]detect RSS LUT out of range, lut[%d]=%d, adjust it to 0",
+				 __func__, i, lut[i]);
+
+			/* Don't actually change lut[i] to 0 here,
+			 * beause I don't want change INPUT arguments.
+			 */
+			abs_lut[i] = pf->lan_rxq_space_start +
+				     vsi->vsi_rxq_space_start;
+		} else {
+			abs_lut[i] = pf->lan_rxq_space_start +
+				     vsi->vsi_rxq_space_start + lut[i];
+		}
+	}
+
+	status = nse_aq_rss_set_lut(vsi, vsi->rss_lut_start + pf->rss_lut_start,
+				    lut_size, abs_lut);
+	rte_free(abs_lut);
+	if (status) {
+		nse_err_s(hw, status, "[%s] FAIL: aq_rss_set_lut()", __func__);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int nse_vsi_rss_cfg_dflt(struct nse_vsi *vsi, bool init)
+{
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0;
+
+	ret = nse_rss_set_ctl(vsi);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_set_ctl()", __func__);
+		return ret;
+	}
+
+	if (init) {
+		/* key and LUT are all 0 by default */
+		memset(vsi->rss_key, 0, NSE_RSS_KEY_SIZE);
+		memset(vsi->rss_lut, 0, sizeof(u16) * vsi->rss_lut_size_aligned);
+	}
+
+	ret = nse_rss_set_key(vsi, vsi->rss_key);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_set_key()", __func__);
+		return ret;
+	}
+
+	ret = nse_rss_set_lut(vsi, vsi->rss_lut, vsi->rss_lut_size_aligned);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_set_lut()", __func__);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void nse_vsi_set_tc_cfg(struct nse_vsi *vsi)
+{
+	vsi->tc_cfg.ena_tc = NSE_DFLT_TRAFFIC_CLASS;
+	vsi->tc_cfg.numtc = 1;
+}
+
+/**
+ * nse_set_dflt_vsi_ctx - Set default VSI context before adding a VSI
+ * @hw: HW structure used to determine the VLAN mode of the device
+ * @ctxt: the VSI context being set
+ *
+ * This initializes a default VSI context for all sections except the Queues.
+ */
+static void nse_set_dflt_vsi_ctx(struct nse_hw *hw, struct nse_vsi *vsi,
+				 struct nse_vsi_ctx *ctxt)
+{
+	struct nse_aqc_vsi_props *props = &ctxt->info;
+	u16 valid_sections = 0;
+
+	memset(&ctxt->info, 0, sizeof(ctxt->info));
+
+	nse_fill_dflt_aq_common_hdr(hw, &ctxt->info.hdr, vsi->vsi_abs_num);
+
+	ctxt->vsi_abs_num = vsi->vsi_abs_num;
+	ctxt->info.vsi_abs_num = cpu_to_le16(vsi->vsi_abs_num);
+
+	/*
+	 * section: Switching
+	 */
+	valid_sections |= NSE_AQ_VSI_PROP_SECTION_SW_VALID;
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX)) {
+		props->sw_section_dummy = 0;
+	} else {
+		/* Src pruning enabled by default
+		 * Traffic from VSI can be sent to LAN
+		 */
+		props->rpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_RPP_VSI_EN);
+		props->rpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_RPP_SRC_PRUNE);
+
+		props->tpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_VSI_EN);
+		props->tpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_SRC_PRUNE |
+						       NSE_AQ_VSI_SW_FLAG_TPP_LAN_ENA);
+		/* if the switch is in VEB mode, allow VSI loopback */
+		if (vsi->vsw->bridge_mode == BRIDGE_MODE_VEB)
+			props->tpp_per_vsi_ctxt |=
+				cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_TX_ALLOW_LB |
+					    NSE_AQ_VSI_SW_FLAG_TPP_RX_ALLOW_LB);
+		props->tpp_per_vsi_ctxt |=
+			cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_SW_ID_S(vsi->port_info->sw_id));
+		props->rpp_per_vsi_ctxt |=
+			cpu_to_le32(NSE_AQ_VSI_SW_FLAG_RPP_SW_ID_S(vsi->port_info->sw_id));
+		/* Allow control frames out of main VSI */
+		if (vsi->type == NSE_VSI_PF)
+			props->tpp_per_vsi_ctxt |=
+				cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_ALLOW_DEST_OVRD);
+	}
+
+	/*
+	 * section: RXMAX
+	 */
+	valid_sections |= NSE_AQ_VSI_PROP_SECTION_RXMAX_VALID;
+	props->rxmax = cpu_to_le32(NSE_FRAME_SIZE_MAX);
+
+	/* section: "STag Handling"
+	 * section: "CTag Handling"
+	 */
+	valid_sections |= NSE_AQ_VSI_PROP_SECTION_STAG_VALID;
+	valid_sections |= NSE_AQ_VSI_PROP_SECTION_CTAG_VALID;
+
+	props->stag_port_based = 0;
+	props->stag_port_based_tci = 0;
+	props->stag_host_insertion_mode = NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_ALL;
+	props->stag_host_expose_mode = NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_DO_NOTHING;
+
+	props->ctag_port_based = 0;
+	props->ctag_port_based_tci = 0;
+	props->ctag_host_insertion_mode = NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_ALL;
+	props->ctag_host_expose_mode = NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_DO_NOTHING;
+
+	/*
+	 * section: "PASID" - all-0 by default.
+	 */
+	props->valid_sections = cpu_to_le16(valid_sections);
+}
+
+static void nse_vsi_setup_q_map(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	/* at least TC0 should be enabled by default */
+	vsi->tc_cfg.ena_tc = NSE_DFLT_TRAFFIC_CLASS;
+	vsi->tc_cfg.numtc = 1;
+
+	vsi->num_rxq = vsi->alloc_rxq;
+	vsi->num_txq = vsi->alloc_txq;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] VSI: type=%s, num_rxq=%u, num_txq=%u",
+		  __func__, nse_vsi_type_str(vsi->type), vsi->num_rxq, vsi->num_txq);
+}
+
+static void
+nse_dump_vsi_props(struct nse_hw *hw, struct nse_aqc_vsi_props *props)
+{
+	u32 val32;
+
+	nse_info(hw, "====== VSI props (nse_aqc_vsi_props)");
+
+	nse_info(hw, "lan_id: %d", props->hdr.lan_id);
+	nse_info(hw, "chan_id: %d", props->hdr.chan_id);
+	nse_info(hw, "dma_id: %d", props->hdr.dma_id);
+	nse_info(hw, "vsi_abs_num: %d", le16_to_cpu(props->vsi_abs_num));
+	nse_info(hw, "valid_sections: %X", le16_to_cpu(props->valid_sections));
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_SW_VALID) {
+		nse_info(hw, "--- section: SW");
+
+		if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX)) {
+			val32 = le32_to_cpu(props->rpp_per_vsi_ctxt);
+			nse_info(hw, "rpp_per_vsi_ctxt: %X", val32);
+
+			nse_info(hw, "\t prune_rx_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_RX_PRUNE));
+			nse_info(hw, "\t src_prune_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_SRC_PRUNE));
+			nse_info(hw, "\t en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_VSI_EN));
+			nse_info(hw, "\t ovs_miss_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_OVS_MISS));
+			nse_info(hw, "\t dflt_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_DFLT_VSI));
+			nse_info(hw, "\t mac_sp_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_MAC_SRC_PRUNE));
+			nse_info(hw, "\t mirr_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_RPP_MIRR_EN));
+			nse_info(hw, "\t mirr_vsi: %d",
+				 NSE_AQ_VSI_SW_FLAG_RPP_MIRR_VSI_G(val32));
+			nse_info(hw, "\t swid: %d",
+				 NSE_AQ_VSI_SW_FLAG_RPP_SW_ID_G(val32));
+
+			val32 = le32_to_cpu(props->tpp_per_vsi_ctxt);
+			nse_info(hw, "tpp_per_vsi_ctxt: %X", val32);
+			nse_info(hw, "\t prune_tx_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_TX_PRUNE));
+			nse_info(hw, "\t prune_rx_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_RX_PRUNE));
+			nse_info(hw, "\t dest_ovrd_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_ALLOW_DEST_OVRD));
+			nse_info(hw, "\t src_prune_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_SRC_PRUNE));
+			nse_info(hw, "\t en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_VSI_EN));
+			nse_info(hw, "\t lan_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_LAN_ENA));
+			nse_info(hw, "\t lb_tx_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_TX_ALLOW_LB));
+			nse_info(hw, "\t lb_rx_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_RX_ALLOW_LB));
+			nse_info(hw, "\t ovs_miss_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_OVS_MISS));
+			nse_info(hw, "\t mac_as_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_MAC_ANTI_SPOOF));
+			nse_info(hw, "\t vlan_as_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_VLAN_ANTI_SPOOF));
+			nse_info(hw, "\t mirr_en: %d",
+				 !!(val32 & NSE_AQ_VSI_SW_FLAG_TPP_MIRR_EN));
+			nse_info(hw, "\t mirr_vsi: %d",
+				 NSE_AQ_VSI_SW_FLAG_TPP_MIRR_VSI_G(val32));
+			nse_info(hw, "\t swid: %d",
+				 NSE_AQ_VSI_SW_FLAG_TPP_SW_ID_G(val32));
+		} else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY)) {
+			val32 = le32_to_cpu(props->rsw_per_vsi_l2ctxt);
+			nse_info(hw, "rsw_per_vsi_l2ctxt: %X", val32);
+
+			nse_info(hw, "\t UPE: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_UPE));
+			nse_info(hw, "\t MPE: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MPE));
+			nse_info(hw, "\t BAM: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_BAM));
+			nse_info(hw, "\t VPE: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VPE));
+			nse_info(hw, "\t VACCEPT: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VACCEPT));
+			nse_info(hw, "\t AUPE: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_AUPE));
+			nse_info(hw, "\t RX_DEF: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_RX_DEF));
+			nse_info(hw, "\t MAC_SRC_PRUNE: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MAC_SRC_PRUNE));
+			nse_info(hw, "\t EG_MIRROR: %d",
+				 !!(val32 & NSE_AQ_VSI_L2_CTRL_FLAG_RSW_EG_MIRROR));
+		} else {
+			nse_info(hw, "sw_section_dummy: %X", props->sw_section_dummy);
+		}
+	}
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_RXMAX_VALID) {
+		nse_info(hw, "--- section: RXMAX");
+		nse_info(hw, "rxmax: %d", le32_to_cpu(props->rxmax));
+	}
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_CTAG_VALID) {
+		nse_info(hw, "--- section: CTAG");
+		nse_info(hw, "ctag_port_based_tci: %X",
+			 le16_to_cpu(props->ctag_port_based_tci));
+		nse_info(hw, "ctag_host_insertion_mode: %X",
+			 le16_to_cpu(props->ctag_host_insertion_mode));
+		nse_info(hw, "ctag_port_based: %X",
+			 le16_to_cpu(props->ctag_port_based));
+		nse_info(hw, "ctag_host_expose_mode: %X",
+			 le16_to_cpu(props->ctag_host_expose_mode));
+	}
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_STAG_VALID) {
+		nse_info(hw, "--- section: STAG");
+		nse_info(hw, "stag_port_based_tci: %X",
+			 le16_to_cpu(props->stag_port_based_tci));
+		nse_info(hw, "stag_host_insertion_mode: %X",
+			 le16_to_cpu(props->stag_host_insertion_mode));
+		nse_info(hw, "stag_port_based: %X",
+			 le16_to_cpu(props->stag_port_based));
+		nse_info(hw, "stag_host_expose_mode: %X",
+			 le16_to_cpu(props->stag_host_expose_mode));
+	}
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_PE_VALID) {
+		nse_info(hw, "--- section: PE");
+		nse_info(hw, "pe_flags: %X", props->pe_flags);
+	}
+
+	if (le16_to_cpu(props->valid_sections) & NSE_AQ_VSI_PROP_SECTION_PASID_VALID) {
+		nse_info(hw, "--- section: PASID");
+		if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_MISC_SUPPORT_SIOV))  {
+			nse_info(hw, "pasid_flags: %X", le32_to_cpu(props->pasid_flags));
+			nse_info(hw, "pasid_id: %X", le32_to_cpu(props->pasid_id));
+		} else {
+			nse_info(hw, "pasid_section_dummy: %X",
+				 le32_to_cpu(props->pasid_section_dummy));
+		}
+	}
+}
+
+static int nse_aq_add_vsi(struct nse_hw *hw, struct nse_vsi_ctx *vsi_ctx)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_CFG_VSI);
+	nse_fill_dflt_aq_common_hdr(hw, &vsi_ctx->info.hdr, vsi_ctx->vsi_abs_num);
+
+	vsi_ctx->info.valid_sections = cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_VALID_ALL);
+
+	if (hw->debug_mask & NSE_DBG_SW)
+		nse_dump_vsi_props(hw, &vsi_ctx->info);
+
+	return nse_aq_send_cmd(hw, &desc, &vsi_ctx->info, sizeof(vsi_ctx->info));
+}
+
+static int nse_aq_free_vsi(struct nse_hw *hw, struct nse_vsi_ctx *vsi_ctx)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_FREE_VSI);
+	nse_fill_dflt_aq_common_hdr(hw, &vsi_ctx->info.hdr, vsi_ctx->vsi_abs_num);
+
+	if (hw->debug_mask & NSE_DBG_SW)
+		nse_dump_vsi_props(hw, &vsi_ctx->info);
+
+	return nse_aq_send_cmd(hw, &desc, &vsi_ctx->info, sizeof(vsi_ctx->info));
+}
+
+static int nse_aq_update_vsi(struct nse_hw *hw, struct nse_vsi_ctx *vsi_ctx)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_CFG_VSI);
+	nse_fill_dflt_aq_common_hdr(hw, &vsi_ctx->info.hdr, vsi_ctx->vsi_abs_num);
+
+	if (hw->debug_mask & NSE_DBG_SW)
+		nse_dump_vsi_props(hw, &vsi_ctx->info);
+
+	return nse_aq_send_cmd(hw, &desc, &vsi_ctx->info, sizeof(vsi_ctx->info));
+}
+
+/**
+ * nse_is_vsi_valid - check whether the VSI is valid or not
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ *
+ * check whether the VSI is valid or not
+ */
+bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle)
+{
+	return vsi_handle < NSE_MAX_VSI && hw->vsi_ctx[vsi_handle];
+}
+
+/**
+ * nse_get_hw_vsi_num - return the HW VSI number
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ *
+ * return the HW VSI number
+ * Caution: call this function only if VSI is valid (nse_is_vsi_valid)
+ */
+u16 nse_get_hw_vsi_num(struct nse_hw *hw, u16 vsi_handle)
+{
+	return hw->vsi_ctx[vsi_handle]->vsi_abs_num;
+}
+
+/**
+ * nse_get_vsi_ctx - return the VSI context entry for a given VSI handle
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ *
+ * return the VSI context entry for a given VSI handle
+ */
+struct nse_vsi_ctx *nse_get_vsi_ctx(struct nse_hw *hw, u16 vsi_handle)
+{
+	return (vsi_handle >= NSE_MAX_VSI) ? NULL : hw->vsi_ctx[vsi_handle];
+}
+
+/**
+ * nse_save_vsi_ctx - save the VSI context for a given VSI handle
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ * @vsi: VSI context pointer
+ *
+ * save the VSI context entry for a given VSI handle
+ */
+static void
+nse_save_vsi_ctx(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi)
+{
+	hw->vsi_ctx[vsi_handle] = vsi;
+}
+
+/**
+ * nse_clear_vsi_q_ctx - clear VSI queue contexts for all TCs
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ */
+static void nse_clear_vsi_q_ctx(struct nse_hw *hw, u16 vsi_handle)
+{
+	struct nse_vsi_ctx *vsi;
+	u8 i;
+
+	vsi = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi)
+		return;
+
+	for (i = 0; i < NSE_MAX_TRAFFIC_CLASS; i++) {
+		if (vsi->lan_q_ctx[i]) {
+			rte_free(vsi->lan_q_ctx[i]);
+			vsi->lan_q_ctx[i] = NULL;
+		}
+	}
+}
+
+/**
+ * nse_clear_vsi_ctx - clear the VSI context entry
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ *
+ * clear the VSI context entry
+ */
+static void nse_clear_vsi_ctx(struct nse_hw *hw, u16 vsi_handle)
+{
+	struct nse_vsi_ctx *vsi;
+
+	vsi = nse_get_vsi_ctx(hw, vsi_handle);
+	if (vsi) {
+		nse_clear_vsi_q_ctx(hw, vsi_handle);
+		rte_free(vsi);
+		hw->vsi_ctx[vsi_handle] = NULL;
+	}
+}
+
+/**
+ * nse_add_vsi - add VSI context to the hardware and VSI handle list
+ * @hw: pointer to the HW struct
+ * @vsi_handle: unique VSI handle provided by drivers
+ * @vsi_ctx: pointer to a VSI context struct
+ *
+ * Add a VSI context to the hardware also add it into the VSI handle list.
+ * If this function gets called after reset for existing VSIs then update
+ * with the new HW VSI number in the corresponding VSI handle list entry.
+ */
+static int
+nse_add_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
+{
+	struct nse_vsi_ctx *tmp_vsi_ctx;
+	int status;
+
+	if (vsi_handle >= NSE_MAX_VSI)
+		return NSE_ERR_PARAM;
+
+	status = nse_aq_add_vsi(hw, vsi_ctx);
+	if (status)
+		return status;
+
+	tmp_vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!tmp_vsi_ctx) {
+		/* Create a new VSI context */
+		tmp_vsi_ctx = rte_zmalloc(NULL, sizeof(*tmp_vsi_ctx), 0);
+		if (!tmp_vsi_ctx) {
+			nse_aq_free_vsi(hw, vsi_ctx);
+			return NSE_ERR_NOMEM;
+		}
+
+		*tmp_vsi_ctx = *vsi_ctx;
+		nse_save_vsi_ctx(hw, vsi_handle, tmp_vsi_ctx);
+	} else {
+		/* update with new HW VSI num */
+		tmp_vsi_ctx->vsi_abs_num = vsi_ctx->vsi_abs_num;
+	}
+
+	return 0;
+}
+
+static int
+nse_free_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
+{
+	int status;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	status = nse_aq_free_vsi(hw, vsi_ctx);
+	if (!status)
+		nse_clear_vsi_ctx(hw, vsi_handle);
+
+	return status;
+}
+
+static int
+nse_update_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
+{
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	return nse_aq_update_vsi(hw, vsi_ctx);
+}
+
+static int nse_vsi_init(struct nse_vsi *vsi, bool init_vsi)
+{
+	struct nse_vsi_ctx ctxt = { 0 };
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] vsi(rel_id=%d, abs_id=%d), init_vsi=%d",
+		  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num, init_vsi);
+
+	nse_set_dflt_vsi_ctx(hw, vsi, &ctxt);
+
+	nse_vsi_setup_q_map(vsi);
+
+	if (init_vsi) {
+		status = nse_add_vsi(hw, vsi->idx, &ctxt);
+		if (status) {
+			nse_err_s(hw, status, "[%s] FAIL: add_vsi()", __func__);
+			return -EIO;
+		}
+	} else {
+		status = nse_update_vsi(hw, vsi->idx, &ctxt);
+		if (status) {
+			nse_err_s(hw, status, "[%s] FAIL: update_vsi()", __func__);
+			return -EIO;
+		}
+	}
+
+	/* keep context for update VSI operations */
+	vsi->info = ctxt.info;
+
+	return 0;
+}
+
+static void nse_vsi_delete(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int status;
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	status = nse_free_vsi(hw, vsi->idx, &ctxt);
+	if (status)
+		nse_err_s(hw, status, "[%s] FAIL: free_vsi(abs_id=%d, rel_id=%d)",
+			  __func__, vsi->vsi_abs_num, vsi->vsi_rel_num);
+}
+
+static void nse_vsi_clear_rings(struct nse_vsi *vsi)
+{
+	struct nse_ring *ring;
+	int i;
+
+	if (vsi->tx_rings) {
+		for (i = 0; i < vsi->alloc_txq; i++) {
+			ring = vsi->tx_rings[i];
+			vsi->tx_rings[i] = NULL;
+			if (ring)
+				rte_free(ring);
+		}
+	}
+
+	if (vsi->rx_rings) {
+		for (i = 0; i < vsi->alloc_rxq; i++) {
+			ring = vsi->rx_rings[i];
+			vsi->rx_rings[i] = NULL;
+			if (ring)
+				rte_free(ring);
+		}
+	}
+
+	if (vsi->sw_conf.lan_tx_use_cq && vsi->txcq_rings) {
+		for (i = 0; i < vsi->alloc_txcq; i++) {
+			ring = vsi->txcq_rings[i];
+			vsi->txcq_rings[i] = NULL;
+			if (ring)
+				rte_free(ring);
+		}
+	}
+}
+
+static int nse_vsi_alloc_rings(struct nse_vsi *vsi)
+{
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_ring *ring;
+	u16 i;
+
+	/* Allocate Tx rings */
+	for (i = 0; i < vsi->alloc_txq; i++) {
+		ring = rte_zmalloc(NULL, sizeof(*ring), 0);
+
+		if (!ring)
+			goto err_out;
+
+		ring->q_index = i;
+		ring->q_handle = i;
+		ring->reg_idx = vsi->vsi_txq_space_start + i;
+		ring->abs_id = ring->reg_idx + pf->lan_txq_space_start;
+		ring->vsi = vsi;
+		ring->pf = pf;
+		ring->hw = hw;
+		ring->txq_tnid = NSE_SCHED_INVAL_TNID;
+		ring->need_irqll = false;
+		ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+		vsi->tx_rings[i] = ring;
+	}
+
+	/* Allocate Rx rings */
+	for (i = 0; i < vsi->alloc_rxq; i++) {
+		ring = rte_zmalloc(NULL, sizeof(*ring), 0);
+		if (!ring)
+			goto err_out;
+
+		ring->q_index = i;
+		ring->q_handle = i;
+		ring->reg_idx = vsi->vsi_rxq_space_start + i;
+		ring->abs_id = ring->reg_idx + pf->lan_rxq_space_start;
+		ring->vsi = vsi;
+		ring->pf = vsi->pf;
+		ring->hw = hw;
+		ring->need_irqll = false;
+		ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+		vsi->rx_rings[i] = ring;
+	}
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		for (i = 0; i < vsi->alloc_txcq; i++) {
+			ring = rte_zmalloc(NULL, sizeof(*ring), 0);
+			if (!ring)
+				goto err_out;
+
+			ring->q_index = i;
+			ring->q_handle = i;
+			/* even TXCQ does not have register */
+			ring->reg_idx = vsi->vsi_txcq_space_start + i;
+			ring->abs_id = ring->reg_idx + pf->lan_txcq_space_start;
+			ring->vsi = vsi;
+			ring->pf = pf;
+			ring->hw = hw;
+			ring->need_irqll = false;
+			ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+			vsi->txcq_rings[i] = ring;
+		}
+	}
+
+	return 0;
+
+err_out:
+	nse_vsi_clear_rings(vsi);
+	return -ENOMEM;
+}
+
+static void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi)
+{
+	u16 i;
+
+	for (i = 0; i < vsi->alloc_rxq; i++)
+		vsi->rxq_vec_map[i] = vsi->base_vector + i;
+
+	for (i = 0; i < vsi->alloc_txq; i++)
+		vsi->txq_vec_map[i] =  vsi->base_vector + i;
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		for (i = 0; i < vsi->alloc_txcq; i++)
+			vsi->txcq_vec_map[i] =  vsi->base_vector + i;
+
+		vsi->num_txcq = vsi->alloc_txcq;
+	}
+}
+
+/**
+ * nse_cfg_vsi_qs - configure the new/existing VSI queues
+ * @vsi: VSI to configure
+ * @maxqs: max queues array per TC
+ * @owner: LAN or RDMA
+ *
+ * This function adds/updates the VSI queues per TC.
+ */
+static int nse_cfg_vsi_qs(struct nse_vsi *vsi, const u16 *maxqs, u8 owner)
+{
+	struct nse_sched_info *si = &vsi->port_info->sched_info;
+	u32 tc_bitmap = vsi->tc_cfg.ena_tc;
+	struct nse_sched_node *tc_node;
+	int status = 0;
+	u8 i;
+
+	if (si->sched_state != NSE_SCHED_STATE_READY)
+		return NSE_ERR_CFG;
+
+	if (!nse_is_vsi_valid(vsi->hw, vsi->idx))
+		return NSE_ERR_PARAM;
+
+	nse_acquire_lock(&si->sched_lock);
+
+	for (i = 0; i < NSE_MAX_TRAFFIC_CLASS; i++) {
+		/* configuration is possible only if TC node is present */
+		tc_node = nse_sched_get_tc_node(si, i);
+		if (!tc_node)
+			continue;
+
+		status = nse_sched_cfg_vsi(si, tc_node, vsi->idx, i, maxqs[i],
+					   owner, nse_is_bit_set(i, &tc_bitmap));
+		if (status)
+			break;
+	}
+
+	nse_release_lock(&si->sched_lock);
+	return status;
+}
+
+/**
+ * nse_cfg_vsi_lan - configure VSI LAN queues
+ * @vsi: VSI to configure
+ *
+ * This function adds/updates the VSI LAN queues per TC.
+ */
+static int nse_cfg_vsi_lan(struct nse_vsi *vsi)
+{
+	u16 max_lanqs[NSE_MAX_TRAFFIC_CLASS] = { 0 };
+
+	if (!vsi)
+		return NSE_ERR_PARAM;
+
+	/* Only TC0 is currently enabled by the VSI queue mapping. */
+	max_lanqs[0] = vsi->alloc_txq;
+
+	return nse_cfg_vsi_qs(vsi, max_lanqs, NSE_SCHED_NODE_OWNER_LAN);
+}
+
+/**
+ * nse_rm_vsi_lan_cfg - remove VSI and its LAN children nodes
+ * @vsi: VSI to configure
+ * @vsi_handle: software VSI handle
+ *
+ * This function clears the VSI and its LAN children nodes from scheduler tree
+ * for all TCs.
+ */
+static void nse_rm_vsi_lan_cfg(struct nse_vsi *vsi, u16 vsi_handle)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_sched_rm_vsi_cfg(hw, vsi_handle, NSE_SCHED_NODE_OWNER_LAN);
+}
+
+static struct nse_vsi *
+nse_vsi_setup(struct nse_pf *pf, enum nse_vsi_type type)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_vsi *vsi = NULL;
+	int status;
+	int ret;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] type = %s",
+		  __func__, nse_vsi_type_str(type));
+
+	vsi = nse_vsi_alloc(pf, type);
+	if (!vsi) {
+		nse_err(hw, "FAIL: vsi_alloc()");
+		return NULL;
+	}
+
+	vsi->port_info = hw->port_info;
+	vsi->vsw = &pf->first_sw;
+
+	ret = nse_vsi_accquire_lanq_irq_space(vsi);
+	if (ret) {
+		nse_err(hw, "FAIL: vsi_accquire_lanq_irq_space()");
+		goto clear_vsi;
+	}
+
+	ret = nse_vsi_rss_init(vsi);
+	if (ret) {
+		nse_err(hw, "FAIL: vsi_rss_init()");
+		goto release_lanq_irq_space;
+	}
+
+	ret = nse_vsi_rss_cfg_dflt(vsi, true);
+	if (ret) {
+		nse_err(hw, "FAIL: rss_cfg_dflt()");
+		goto deinit_rss;
+	}
+
+	/* set TC configuration */
+	nse_vsi_set_tc_cfg(vsi);
+
+	ret = nse_vsi_init(vsi, true);
+	if (ret) {
+		nse_err(hw, "FAIL: vsi_init()");
+		goto deinit_rss;
+	}
+
+	ret = nse_vsi_alloc_rings(vsi);
+	if (ret) {
+		nse_err(hw, "FAIL: vsi_alloc_rings()");
+		goto delete_vsi;
+	}
+
+	nse_vsi_map_rings_to_vectors_default(vsi);
+
+	status = nse_cfg_vsi_lan(vsi);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: cfg_vsi_lan()");
+		goto clear_lan_cfg;
+	}
+
+	return vsi;
+
+clear_lan_cfg:
+	nse_rm_vsi_lan_cfg(vsi, vsi->idx);
+	nse_vsi_clear_rings(vsi);
+delete_vsi:
+	nse_vsi_delete(vsi);
+deinit_rss:
+	nse_vsi_rss_deinit(vsi);
+release_lanq_irq_space:
+	nse_vsi_release_lanq_irq_space(vsi);
+clear_vsi:
+	nse_vsi_clear(vsi);
+
+	return NULL;
+}
+
+static void nse_vsi_release(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_debug(hw, NSE_DBG_SYS, "[%s] VSI (idx=%d, rel_id=%d, abs_id=%d)",
+		  __func__, vsi->idx, vsi->vsi_rel_num, vsi->vsi_abs_num);
+
+	if (vsi->type != NSE_VSI_VF)
+		nse_vsi_release_lanq_irq_space(vsi);
+
+	nse_remove_main_vsi_filter_list(vsi);
+
+	nse_rm_vsi_lan_cfg(vsi, vsi->idx);
+
+	nse_vsi_clear_rings(vsi);
+	nse_vsi_delete(vsi);
+	nse_vsi_rss_deinit(vsi);
+	nse_vsi_clear(vsi);
+}
+
+void nse_vsi_release_all(struct nse_pf *pf)
+{
+	u16 i;
+
+	if (!pf->vsi)
+		return;
+
+	nse_for_each_vsi(pf, i) {
+		if (pf->vsi[i])
+			nse_vsi_release(pf->vsi[i]);
+	}
+}
+
+static int nse_aq_set_port_params(struct nse_hw *hw)
+{
+	struct nse_aqc_set_port_params buf = { 0 };
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH,
+			      NSE_AQ_OPC_SET_PORT_PARAMS);
+	nse_fill_dflt_aq_common_hdr(hw, &buf.hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, &buf, sizeof(buf));
+}
+
+int nse_setup_pf_sw(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_vsi *vsi;
+	int status;
+
+	nse_ftrace(hw, NSE_DBG_SYS);
+
+	status = nse_aq_set_port_params(hw);
+	if (status)
+		nse_info(hw,
+			 "[%s]aq_set_port_params() fails but not a fatal configuration error",
+			 __func__);
+
+	if (hw->evb_veb)
+		pf->first_sw.bridge_mode = BRIDGE_MODE_VEB;
+	else
+		pf->first_sw.bridge_mode = BRIDGE_MODE_VEPA;
+
+	pf->first_sw.sw_id = hw->port_info->sw_id;
+
+	vsi = nse_vsi_setup(pf, NSE_VSI_PF);
+	if (!vsi) {
+		nse_err(hw, "[%s] FAIL: vsi_setup()", __func__);
+		return -EIO;
+	}
+
+	pf->main_vsi = vsi;
+
+	status = nse_switch_rpp_set_bypass(hw, false, 0, 0);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s]FAIL: switch_rpp_set_bypass(false)", __func__);
+		goto vsi_release;
+	}
+
+
+
+	return 0;
+
+vsi_release:
+	nse_vsi_release(vsi);
+	return -EIO;
+}
+
+int nse_vsi_update_switch(struct nse_vsi *vsi,
+			  void (*fill)(struct nse_vsi_ctx *))
+{
+	struct nse_vsi_ctx ctx = { 0 };
+	int status;
+
+	ctx.vsi_abs_num = vsi->vsi_abs_num;
+
+	ctx.info = vsi->info;
+	ctx.info.valid_sections = cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_SW_VALID);
+	fill(&ctx);
+
+	status = nse_update_vsi(vsi->hw, vsi->idx, &ctx);
+	if (status)
+		return status;
+
+	vsi->info.rpp_per_vsi_ctxt = ctx.info.rpp_per_vsi_ctxt;
+	vsi->info.tpp_per_vsi_ctxt = ctx.info.tpp_per_vsi_ctxt;
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_vsi_l2_ctrl_set_rx_bam - turn on BAM in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_set_rx_bam(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt |= cpu_to_le32(NSE_AQ_VSI_L2_CTRL_FLAG_RSW_BAM);
+}
+
+/**
+ * nse_vsi_l2_ctrl_clear_rx_bam - turn off BAM in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_clear_rx_bam(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_BAM);
+}
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index 3ab73b54be..611c403c17 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -4,6 +4,71 @@
 #ifndef _NSE_LIB_H_
 #define _NSE_LIB_H_
 
+#define NSE_INVAL_IRQ_ID	0xFFFF
+
+#define NSE_RES_VALID_BIT	0x8000
+
+#define NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG1		BIT(0)
+#define NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG2		BIT(1)
+
+#define NSE_VSI_RSS_CTL_EN			BIT(0)
+#define NSE_VSI_RSS_CTL_RSSBIT(v)		NSE_S((v), 0xF, 4)
+#define NSE_VSI_RSS_CTL_FIRST_LUT(v)		NSE_S((v), 0xFFF, 8)
+
+#define NSE_VSI_RSS_CTL_ALG_S			24
+#define NSE_VSI_RSS_CTL_ALG_M			NSE_M(0xFF, 24)
+
+#define NSE_VSI_RSS_CTL_ALG_IPV4_TCP		BIT(24)
+#define NSE_VSI_RSS_CTL_ALG_IPV4		BIT(25)
+#define NSE_VSI_RSS_CTL_ALG_IPV4_SCTP		BIT(26)
+#define NSE_VSI_RSS_CTL_ALG_IPV6_SCTP		BIT(27)
+#define NSE_VSI_RSS_CTL_ALG_IPV6		BIT(28)
+#define NSE_VSI_RSS_CTL_ALG_IPV6_TCP		BIT(29)
+#define NSE_VSI_RSS_CTL_ALG_IPV4_UDP		BIT(30)
+#define NSE_VSI_RSS_CTL_ALG_IPV6_UDP		BIT(31)
+
+enum nse_res_irq_id {
+	NSE_RES_IRQ_ID_MISC			= 0x0,
+	NSE_RES_IRQ_ID_RDMA			= 0x1,
+	NSE_RES_IRQ_ID_NONVF_VSI_BASE		= 0x100,
+};
+
+enum nse_res_vsi_id {
+	NSE_RES_VSI_ID_PF			= 0x0,
+	NSE_RES_VSI_ID_OFFLOAD_MACVLAN_BASE	= 0x100,
+	NSE_RES_VSI_ID_SWITCHDEV_CTRL		= 0x200,
+	NSE_RES_VSI_ID_LB			= 0x201,
+	NSE_RES_VSI_ID_VF_BASE			= 0x400, /* max 256 per-PF */
+};
+
+enum nse_res_lan_rxq_id {
+	NSE_RES_LAN_RXQ_ID_PF			= 0x0,
+	NSE_RES_LAN_RXQ_ID_OFFLOAD_MACVLAN_BASE	= 0x100,
+	NSE_RES_LAN_RXQ_ID_SWITCHDEV_CTRL	= 0x200,
+	NSE_RES_LAN_RXQ_ID_LB			= 0x201,
+	NSE_RES_LAN_RXQ_ID_FDIR_DROP_Q		= 0x202,
+	NSE_RES_LAN_RXQ_ID_VF_BASE		= 0x400, /* max 256 per-PF */
+};
+
+enum nse_res_lan_txq_id {
+	NSE_RES_LAN_TXQ_ID_PF			= 0x0, /* ID used for PF VSI's regular-txq */
+	NSE_RES_LAN_TXQ_ID_PF_XDP		= 0x1, /* ID used for PF VSI's xdp-txq */
+	NSE_RES_LAN_TXQ_ID_OFFLOAD_MACVLAN_BASE	= 0x100,
+	NSE_RES_LAN_TXQ_ID_SWITCHDEV_CTRL	= 0x200,
+	NSE_RES_LAN_TXQ_ID_LB			= 0x201,
+	NSE_RES_LAN_TXQ_ID_FDIR_DROP_Q		= 0x202,
+	NSE_RES_LAN_TXQ_ID_VF_BASE		= 0x400, /* max 256 per-PF */
+};
+
+enum nse_res_lan_txcq_id {
+	NSE_RES_LAN_TXCQ_ID_NONVF_VSI_BASE	= 0x100,
+	NSE_RES_LAN_TXCQ_ID_VF_BASE		= 0x200,
+};
+
+#define nse_for_each_vsi(pf, i) \
+	for ((i) = 0; (i) < (pf)->vsi_space_size; (i)++)
+
+const char *nse_vsi_type_str(enum nse_vsi_type vsi_type);
 int nse_init_vsi_scheme(struct nse_pf *pf);
 void nse_clear_vsi_scheme(struct nse_pf *pf);
 int nse_init_lanq_scheme(struct nse_pf *pf);
@@ -12,5 +77,15 @@ int nse_init_rss_scheme(struct nse_pf *pf);
 void nse_clear_rss_scheme(struct nse_pf *pf);
 int nse_init_interrupt_scheme(struct nse_pf *pf);
 void nse_clear_interrupt_scheme(struct nse_pf *pf);
+bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle);
+u16 nse_get_hw_vsi_num(struct nse_hw *hw, u16 vsi_handle);
+struct nse_vsi_ctx *nse_get_vsi_ctx(struct nse_hw *hw, u16 vsi_handle);
+void nse_vsi_release_all(struct nse_pf *pf);
+int nse_setup_pf_sw(struct nse_pf *pf);
+
+int nse_vsi_update_switch(struct nse_vsi *vsi,
+			  void (*fill)(struct nse_vsi_ctx *));
+void nse_vsi_l2_ctrl_set_rx_bam(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_clear_rx_bam(struct nse_vsi_ctx *ctx);
 
 #endif /* !_NSE_LIB_H_ */
diff --git a/drivers/net/nse/nse_list.h b/drivers/net/nse/nse_list.h
index cd1836ec16..341f1d98b1 100644
--- a/drivers/net/nse/nse_list.h
+++ b/drivers/net/nse/nse_list.h
@@ -89,6 +89,12 @@ static inline int list_empty(const struct list_head *head)
 #define list_last_entry(ptr, type, member) \
 	list_entry((ptr)->prev, type, member)
 
+#define list_first_entry_or_null(ptr, type, member) ({ \
+	struct list_head *head__ = (ptr); \
+	struct list_head *pos__ = head__->next; \
+	pos__ != head__ ? list_entry(pos__, type, member) : NULL; \
+})
+
 #define list_next_entry(pos, member) \
 	list_entry((pos)->member.next, typeof(*(pos)), member)
 
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 2faf0316fb..2acf87ffa1 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -40,7 +40,16 @@ typedef int64_t         s64;
 #define le64_to_cpu(k) rte_le_to_cpu_64(k)
 
 #define ETH_ALEN	RTE_ETHER_ADDR_LEN
+#define ETHER_ADDR_PRT_FMT	RTE_ETHER_ADDR_PRT_FMT
+#define ETHER_ADDR_BYTES(addr) \
+	RTE_ETHER_ADDR_BYTES((const struct rte_ether_addr *)(addr))
 
+#define ether_addr_copy(x, y) memcpy(x, y, RTE_ETHER_ADDR_LEN)
+#define ether_addr_equal(x, y) rte_is_same_ether_addr((const struct rte_ether_addr *)x, \
+						      (const struct rte_ether_addr *)y)
+#define is_zero_ether_addr(x) rte_is_zero_ether_addr((const struct rte_ether_addr *)x)
+#define is_broadcast_ether_addr(x) rte_is_broadcast_ether_addr((const struct rte_ether_addr *)x)
+#define is_unicast_ether_addr(x) rte_is_unicast_ether_addr((const struct rte_ether_addr *)x)
 
 static inline uint32_t
 readl(volatile void *addr)
@@ -81,7 +90,9 @@ writeq(uint64_t value, volatile void *addr)
 #define NSE_S(v, m, s)          (((v) & (m)) << (s)) /* value set in the field */
 #define NSE_G(v, m, s)          (((v) >> (s)) & (m)) /* value get from the field */
 
+#define min(a, b)               RTE_MIN(a, b)
 #define MIN_T(_t, _a, _b)       RTE_MIN_T(_a, _b, _t)
+#define DIV_ROUND_UP(n, d)      (((n) + (d) - 1) / (d))
 
 #ifndef ETH_P_8021Q
 #define ETH_P_8021Q      0x8100
@@ -91,6 +102,10 @@ writeq(uint64_t value, volatile void *addr)
 #define ETH_P_8021AD     0x88A8
 #endif
 
+#ifndef ETH_P_LLDP
+#define ETH_P_LLDP       0x88CC
+#endif
+
 /* SW spinlock */
 struct nse_lock {
 	rte_spinlock_t spinlock;
diff --git a/drivers/net/nse/nse_sched.c b/drivers/net/nse/nse_sched.c
index 2bd8bc58d6..35a6d014d3 100644
--- a/drivers/net/nse/nse_sched.c
+++ b/drivers/net/nse/nse_sched.c
@@ -8,6 +8,7 @@
 #include "nse_hw_conf_am_asic.h"
 #include "nse_hw_conf_am_fpga.h"
 #include "nse_hw_conf_ms.h"
+#include "nse_lib.h"
 
 static int
 nse_sched_aqc_rw_ctl(struct nse_hw *hw, u32 rw_flag, u32 *sch_ctl_val)
@@ -1151,6 +1152,63 @@ static int nse_sched_set_port_node_pir(struct nse_hw *hw)
 	return status;
 }
 
+static void nse_link_parent_child(struct nse_sched_node *parent,
+				  struct nse_sched_node *child,
+				  struct nse_sched_node *prev_sibling)
+{
+	struct nse_sched_node *n;
+	u32 suid = 0;
+
+	child->parent = parent;
+	parent->num_children++;
+
+	if (!prev_sibling) /* new_child is new big_brother */
+		list_add(&child->direct_sibling, &parent->direct_children_list);
+	else /* add after prev_sibling */
+		list_add(&child->direct_sibling, &prev_sibling->direct_sibling);
+
+	/* Current big-brother, might be newly added child
+	 * Get its SU.
+	 */
+	n = list_first_entry(&parent->direct_children_list,
+			     struct nse_sched_node, direct_sibling);
+	suid = n->tnid >> 1;
+
+	list_for_each_entry(n, &parent->direct_children_list, direct_sibling) {
+		n->old_suid = n->suid;
+		n->old_logic_idx_in_su = n->logic_idx_in_su;
+		n->suid = suid;
+
+		if (n->direct_sibling.prev != &parent->direct_children_list)
+			prev_sibling = list_prev_entry(n, direct_sibling);
+		else
+			prev_sibling = NULL;
+
+		if (!prev_sibling) { /* n is big_brother */
+			n->logic_idx_in_su = n->tnid & 0x1;
+		} else if (is_forward_twin(prev_sibling->tnid, n->tnid)) {
+			n->logic_idx_in_su = prev_sibling->logic_idx_in_su + 1;
+		} else if (!(prev_sibling->tnid & 0x1)) {
+			/* prev_sibling is node-0 in prev_SE */
+			n->logic_idx_in_su = prev_sibling->logic_idx_in_su +
+						((n->tnid & 0x1) ? 3 : 2);
+		} else {
+			/* prev_sibling is node-1 in prev_SE */
+			n->logic_idx_in_su = prev_sibling->logic_idx_in_su +
+						((n->tnid & 0x1) ? 2 : 1);
+		}
+
+		/* newly add child have its old = new,
+		 * because it does not have any children for now,
+		 * then no need to update last children SE's NXT_PTR
+		 */
+		if (n == child) {
+			n->old_suid = n->suid;
+			n->old_logic_idx_in_su = n->logic_idx_in_su;
+		}
+	}
+}
+
 static void nse_unlink_parent_child(struct nse_sched_node *parent,
 				    struct nse_sched_node *child)
 {
@@ -1787,3 +1845,1019 @@ void nse_sched_cleanup_all(struct nse_hw *hw)
 	nse_sched_clear_port(hw);
 	nse_sched_clear_layers_info(hw);
 }
+
+struct nse_sched_node *nse_sched_get_tc_node(struct nse_sched_info *si, u8 tc)
+{
+	if (!si->root)
+		return NULL;
+
+	return si->tc_nodes[tc];
+}
+
+static struct nse_sched_node *
+nse_sched_get_vsi_node(struct nse_sched_info *si, struct nse_sched_node *tc_node,
+		       u16 vsi_handle)
+{
+	u8 vsi_layer = si->layer_id_vsi;
+	struct nse_sched_node *node;
+
+	node = nse_sched_get_first_node(si, tc_node, vsi_layer);
+
+	/* Check whether it already exists */
+	while (node) {
+		if (node->vsi_handle == vsi_handle)
+			return node;
+		node = node->layer_sibling;
+	}
+
+	return node;
+}
+
+static void
+nse_dump_aqc_suspend_resume_node_one(struct nse_hw *hw,
+				     struct nse_aqc_qos_sch_suspend_resume_node_one *cmd_data)
+{
+	nse_info(hw, "issue aq-cmd: NSE_AQ_OPC_QOS_SCH_SUSPEND_RESUME_NODE_ONE, cmd_data:");
+	nse_info(hw, "\t suspend=%d", le16_to_cpu(cmd_data->suspend));
+	nse_info(hw, "\t resume_state=%d", le16_to_cpu(cmd_data->resume_state));
+	nse_info(hw, "\t tnid=%d", le32_to_cpu(cmd_data->tnid));
+}
+
+static int
+nse_sched_aqc_suspend_resume_node_one(struct nse_hw *hw,
+				      struct nse_aqc_qos_sch_suspend_resume_node_one *cmd_data)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_QOS,
+			      NSE_AQ_OPC_QOS_SCH_SUSPEND_RESUME_NODE_ONE);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+
+	if (hw->debug_mask & NSE_DBG_SCHED_AQC)
+		nse_dump_aqc_suspend_resume_node_one(hw, cmd_data);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+}
+
+static int nse_sched_suspend_node_one(struct nse_hw *hw, u32 tnid)
+{
+	struct nse_aqc_qos_sch_suspend_resume_node_one cmd_data;
+
+	memset(&cmd_data, 0, sizeof(cmd_data));
+
+	cmd_data.suspend = cpu_to_le16(1);
+	cmd_data.tnid = cpu_to_le32(tnid);
+
+	return nse_sched_aqc_suspend_resume_node_one(hw, &cmd_data);
+}
+
+static int nse_sched_resume_node_one(struct nse_hw *hw, u32 tnid)
+{
+	struct nse_aqc_qos_sch_suspend_resume_node_one cmd_data;
+
+	memset(&cmd_data, 0, sizeof(cmd_data));
+
+	cmd_data.suspend = 0;
+	cmd_data.tnid = cpu_to_le32(tnid);
+	cmd_data.resume_state = cpu_to_le16(RESUME_STATE_EIR);
+
+	return nse_sched_aqc_suspend_resume_node_one(hw, &cmd_data);
+}
+
+/**
+ * nse_sched_calc_vsi_support_nodes - calculate number of VSI support nodes
+ * @si: Tx sched information structure
+ * @tc_node: pointer to TC node
+ * @num_nodes: pointer to num nodes array
+ *
+ * This function calculates the number of supported nodes needed to add this
+ * VSI into Tx tree including the VSI, parent and intermediate nodes in below
+ * layers
+ */
+static void
+nse_sched_calc_vsi_support_nodes(struct nse_sched_info *si,
+				 struct nse_sched_node *tc_node, u16 *num_nodes)
+{
+	struct nse_hw *hw = tc_node->hw;
+	struct nse_sched_node *node;
+	u16 vsil, i;
+
+	vsil = si->layer_id_vsi;
+	for (i = vsil; i >= si->layer_id_sw_entry_point; i--) {
+		/* Add intermediate nodes if TC has no children and
+		 * need at least one node for VSI
+		 */
+		if (!tc_node->num_children || i == vsil) {
+			num_nodes[i]++;
+		} else {
+			/* If intermediate nodes are reached max children
+			 * then add a new one.
+			 */
+			node = nse_sched_get_first_node(si, tc_node, (u8)i);
+			/* scan all the siblings */
+			while (node) {
+				if (node->num_children <
+				    si->max_children[i])
+					break;
+				node = node->layer_sibling;
+			}
+
+			/* tree has one intermediate node to add this new VSI.
+			 * So no need to calculate supported nodes for below
+			 * layers.
+			 */
+			if (node)
+				break;
+			/* all the nodes are full, allocate a new one */
+			num_nodes[i]++;
+		}
+	}
+
+	nse_debug(hw, NSE_DBG_SCHED, "[%s] computes num_nodes[] =", __func__);
+	for (i = si->layer_id_sw_entry_point; i <= vsil; i++)
+		nse_debug(hw, NSE_DBG_SCHED,
+			  "\t num_nodes[layer_id = %d (%s)] = %d",
+			  i, si->layers_info[i].layer_name, num_nodes[i]);
+}
+
+static void
+nse_sched_fill_cmd_data_add_node_one(struct nse_aqc_qos_sch_add_node_one *cmd_data,
+				     struct nse_sched_node *parent,
+				     struct nse_sched_node **prev_sibling_pptr,
+				     bool is_leaf, u16 qid)
+{
+	struct nse_sched_node *prev_sibling = NULL, *next_sibling = NULL, *cur = NULL;
+	bool exist_free_twin = false;
+	u32 new_child_tnid = 0;
+	u32 leaf_node_qid;
+
+	/* determine if can allocate a free twin-node of an existing node */
+
+	if (!parent->num_children) {
+		exist_free_twin = false;
+		prev_sibling = NULL;
+		next_sibling = NULL;
+
+		goto fill_cmd;
+	}
+
+	list_for_each_entry(cur, &parent->direct_children_list, direct_sibling) {
+		prev_sibling = NULL;
+		next_sibling = NULL;
+
+		if (!(cur->tnid & 0x1)) {
+			if (list_is_last(&cur->direct_sibling,
+					 &parent->direct_children_list)) {
+				exist_free_twin = true;
+				/* my twin-node-1 */
+				new_child_tnid = cur->tnid + 1;
+				/* new_child have prev_sibling, that is me as twin-node-0 */
+				prev_sibling = cur;
+				/* new_child have no next_silbing */
+				next_sibling = NULL;
+				break;
+			}
+
+			next_sibling = list_next_entry(cur, direct_sibling);
+
+			if (next_sibling->tnid != (cur->tnid + 1)) {
+				exist_free_twin = true;
+				/* my twin-node-1 */
+				new_child_tnid = cur->tnid + 1;
+				/* new_child would have prev_sibling, that is me as twin-node-0 */
+				prev_sibling = cur;
+				/* new_child would grab my next_sibling */
+				break;
+			}
+
+			exist_free_twin = false;
+		} else {
+			if (list_is_first(&cur->direct_sibling,
+					  &parent->direct_children_list)) {
+				exist_free_twin = true;
+				/* my twin-node-0 */
+				new_child_tnid = cur->tnid - 1;
+				/* new_child have no prev_sibling */
+				prev_sibling = NULL;
+				/* new_child have next_silbing, that is me as twin-node-1 */
+				next_sibling = cur;
+				break;
+			}
+
+			prev_sibling = list_prev_entry(cur, direct_sibling);
+			if (prev_sibling->tnid != (cur->tnid - 1)) {
+				exist_free_twin = true;
+				/* my twin-node-0 */
+				new_child_tnid = cur->tnid - 1;
+				/* new_child would grabe my prev_sibling */
+				next_sibling = cur;
+			} else {
+				exist_free_twin = false;
+			}
+		}
+	}
+
+fill_cmd:
+	/* fill in aq-cmd buff */
+	cmd_data->parent_tnid = cpu_to_le32(parent->tnid);
+	cmd_data->parent_suid = cpu_to_le32(parent->suid);
+	cmd_data->parent_logic_idx_in_su = cpu_to_le32(parent->logic_idx_in_su);
+
+	if (exist_free_twin) {
+		cmd_data->flags |= cpu_to_le32(NODE_ONE_FLAG_SUG_CHILD_TNID);
+		cmd_data->new_child_tnid = cpu_to_le32(new_child_tnid);
+
+		if (prev_sibling) {
+			cmd_data->flags |= cpu_to_le32(NODE_ONE_FLAG_SUG_PREV_SIBLING_TNID);
+			cmd_data->prev_sibling_tnid = cpu_to_le32(prev_sibling->tnid);
+		}
+		if (next_sibling) {
+			cmd_data->flags |= cpu_to_le32(NODE_ONE_FLAG_SUG_NEXT_SIBLING_TNID);
+			cmd_data->next_sibling_tnid = cpu_to_le32(next_sibling->tnid);
+		}
+	} else {
+		if (parent->num_children) {
+			prev_sibling = list_last_entry(&parent->direct_children_list,
+						       struct nse_sched_node, direct_sibling);
+			cmd_data->flags |= cpu_to_le32(NODE_ONE_FLAG_SUG_PREV_SIBLING_TNID);
+			cmd_data->prev_sibling_tnid = cpu_to_le32(prev_sibling->tnid);
+			next_sibling = NULL;
+		} else {
+			prev_sibling = NULL;
+			next_sibling = NULL;
+		}
+	}
+
+	if (is_leaf) {
+		cmd_data->flags |= cpu_to_le32(NODE_ONE_FLAG_LEAF);
+		leaf_node_qid = qid;
+		cmd_data->leaf_node_qid = cpu_to_le32(leaf_node_qid);
+	}
+
+	*prev_sibling_pptr = prev_sibling;
+}
+
+static void
+nse_sched_aqc_fill_node_default_sch_param(struct nse_sch_node_param *param,
+					  bool is_leaf, u8 tc, u8 lan_id)
+{
+	param->valid_section = cpu_to_le16(NODE_SECTION_ARB_MODE_VALID |
+					   NODE_SECTION_NODE_TYPE_VALID);
+	param->arb_mode = cpu_to_le16(NODE_ARB_MODE_WFQ);
+
+	if (is_leaf) {
+		param->node_type = cpu_to_le16(NODE_TYPE_LEAF_TC);
+		param->valid_section |= cpu_to_le16(NODE_SECTION_TC_VAL_VALID);
+		param->tc_val = cpu_to_le16(tc);
+		param->valid_section |= cpu_to_le16(NODE_SECTION_PORT_ID_VALID);
+		param->port_id = cpu_to_le16(lan_id);
+	} else {
+		param->node_type = cpu_to_le16(NODE_TYPE_PARENT);
+	}
+}
+
+static void
+nse_dump_aqc_add_node_one(struct nse_hw *hw,
+			  struct nse_aqc_qos_sch_add_node_one *cmd_data)
+{
+	nse_info(hw, "issue aq-cmd: NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE, cmd_data:");
+
+	nse_info(hw, "\t parent_tnid=%d", le32_to_cpu(cmd_data->parent_tnid));
+	nse_info(hw, "\t parent_suid=%d", le32_to_cpu(cmd_data->parent_suid));
+	nse_info(hw, "\t parent_logic_idx_in_su=%d",
+		 le32_to_cpu(cmd_data->parent_logic_idx_in_su));
+	nse_info(hw, "\t flags=%X", le32_to_cpu(cmd_data->flags));
+	nse_info(hw, "\t\t ADD_NODE_ONE_FLAG_SUGGEST_CHILD_TNID=%d",
+		 !!(le32_to_cpu(cmd_data->flags) & NODE_ONE_FLAG_SUG_CHILD_TNID));
+	nse_info(hw, "\t\t ADD_NODE_ONE_FLAG_SUGGEST_PREV_SIBLING_TNID=%d",
+		 !!(le32_to_cpu(cmd_data->flags) & NODE_ONE_FLAG_SUG_PREV_SIBLING_TNID));
+	nse_info(hw, "\t\t ADD_NODE_ONE_FLAG_SUGGEST_NEXT_SIBLING_TNID=%d",
+		 !!(le32_to_cpu(cmd_data->flags) & NODE_ONE_FLAG_SUG_NEXT_SIBLING_TNID));
+	nse_info(hw, "\t\t ADD_NODE_ONE_FLAG_LEAF=%d",
+		 !!(le32_to_cpu(cmd_data->flags) & NODE_ONE_FLAG_LEAF));
+	nse_info(hw, "\t new_child_tnid=%d", le32_to_cpu(cmd_data->new_child_tnid));
+	nse_info(hw, "\t prev_sibling_tnid=%d", le32_to_cpu(cmd_data->prev_sibling_tnid));
+	nse_info(hw, "\t next_sibling_tnid=%d", le32_to_cpu(cmd_data->next_sibling_tnid));
+	nse_info(hw, "\t leaf_node_qid=%d", le32_to_cpu(cmd_data->leaf_node_qid));
+
+	nse_dump_aqc_node_param(hw, &cmd_data->sch_param);
+}
+
+static int
+nse_sched_aqc_add_node_one(struct nse_hw *hw,
+			   struct nse_aqc_qos_sch_add_node_one *cmd_data)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_QOS,
+			      NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+
+	if (hw->debug_mask & NSE_DBG_SCHED_AQC)
+		nse_dump_aqc_add_node_one(hw, cmd_data);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+}
+
+static bool sanity_check_se_cnt_in_su(struct nse_sched_node *parent)
+{
+	struct nse_sched_node *n = NULL, *prev_sibling = NULL;
+	u32 se_cnt = 0;
+
+	list_for_each_entry(n, &parent->direct_children_list, direct_sibling) {
+		if (n->direct_sibling.prev != &parent->direct_children_list)
+			prev_sibling = list_prev_entry(n, direct_sibling);
+		else
+			prev_sibling = NULL;
+
+		if (!prev_sibling)
+			se_cnt++; /* = 1 */
+		else if (!is_forward_twin(prev_sibling->tnid, n->tnid))
+			se_cnt++;
+	}
+
+	/* NSE_SCH_LAYER_MAX_CHILD_NUM_16 / 2 */
+	return (se_cnt <= 8);
+}
+
+static int
+nse_sched_add_one_sw_node(struct nse_sched_info *si,
+			  struct nse_sched_node *tc_node,
+			  struct nse_sched_node *parent, u8 layer,
+			  struct nse_sched_node *prev_sibling,
+			  u32 new_node_tnid,
+			  struct nse_aqc_qos_sch_add_node_one *cmd_data,
+			  struct nse_sched_node **new_node_pptr)
+{
+	struct nse_sched_node *new_node, *layer_prev_sibling;
+	struct nse_hw *hw = tc_node->hw;
+
+	new_node = rte_zmalloc(NULL, sizeof(*new_node), 0);
+	if (!new_node)
+		return NSE_ERR_NOMEM;
+
+	new_node->hw = hw;
+
+	init_list_head(&new_node->direct_children_list);
+	init_list_head(&new_node->direct_sibling);
+
+	new_node->layer_id = layer;
+	new_node->tnid = new_node_tnid;
+	new_node->in_use = true;
+
+	nse_sched_save_node_sch_param(hw, &new_node->sch_param, &cmd_data->sch_param);
+
+	nse_link_parent_child(parent, new_node, prev_sibling);
+
+	if (!sanity_check_se_cnt_in_su(parent)) {
+		nse_err(hw, "FAIL: sanity_check_se_cnt_in_su()");
+
+		/* like unlink_parent_child(), but don't use unlink_parent_child() */
+		list_del_init(&new_node->direct_sibling);
+		parent->num_children--;
+
+		rte_free(new_node);
+		return NSE_ERR_NOT_SUP;
+	}
+
+	new_node->layer_sibling = NULL;
+	new_node->tc_num = tc_node->tc_num;
+
+	if (layer != si->layer_id_leaf) {
+		layer_prev_sibling = nse_sched_get_first_node(si, tc_node, layer);
+		/* definitely we have this != */
+		if (layer_prev_sibling && layer_prev_sibling != new_node) {
+			while (layer_prev_sibling->layer_sibling)
+				layer_prev_sibling = layer_prev_sibling->layer_sibling;
+
+			layer_prev_sibling->layer_sibling = new_node;
+		}
+
+		if (!si->layer_sibling_head[tc_node->tc_num][layer])
+			si->layer_sibling_head[tc_node->tc_num][layer] = new_node;
+	}
+
+	if (new_node_pptr)
+		*new_node_pptr = new_node;
+
+	return NSE_SUCCESS;
+}
+
+static int nse_sched_add_one_inter_node(struct nse_sched_info *si,
+					struct nse_sched_node *tc_node,
+					struct nse_sched_node *parent,
+					u16 layer, u32 *new_node_tnid,
+					struct nse_aqc_qos_sch_add_node_one *cmd_data)
+{
+	struct nse_sched_node *prev_sibling = NULL;
+	struct nse_hw *hw = tc_node->hw;
+	int status = NSE_SUCCESS;
+
+	/* fill in cmd data for adding a inter_node */
+	memset(cmd_data, 0, sizeof(*cmd_data));
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+	nse_sched_fill_cmd_data_add_node_one(cmd_data, parent,
+					     &prev_sibling, false, 0);
+	nse_sched_aqc_fill_node_default_sch_param(&cmd_data->sch_param, false,
+						  tc_node->tc_num, hw->lan_id);
+
+	status = nse_sched_aqc_add_node_one(hw, cmd_data);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: sched_aqc_add_node_one()");
+		return status;
+	}
+
+	*new_node_tnid = le32_to_cpu(cmd_data->new_child_tnid);
+
+	/* HW-node created, then create SW-node in SW-tree */
+	status = nse_sched_add_one_sw_node(si, tc_node, parent, layer,
+					   prev_sibling, *new_node_tnid,
+					   cmd_data, NULL);
+
+	if (status)
+		nse_err_s(hw, status,
+			  "FAIL: sched_add_one_sw_node(), HW-node (tnid=%d) may leak",
+			  *new_node_tnid);
+
+	return status;
+}
+
+/**
+ * nse_sched_add_elems - add nodes to HW and SW DB
+ * @si: Tx sched information structure
+ * @tc_node: pointer to the branch node
+ * @parent: pointer to the parent node
+ * @layer: layer number to add nodes
+ * @num_nodes: number of nodes
+ * @num_nodes_added: pointer to num nodes added
+ * @first_node_tnid: if new nodes are added then return the TNID of first node
+ *
+ * This function add nodes to HW as well as to SW DB for a given layer
+ */
+static int
+nse_sched_add_elems(struct nse_sched_info *si, struct nse_sched_node *tc_node,
+		    struct nse_sched_node *parent, u16  layer, u16 num_nodes,
+		    u16 *num_nodes_added, u32 *first_node_tnid)
+{
+	struct nse_aqc_qos_sch_add_node_one *cmd_data = NULL;
+	struct nse_hw *hw = tc_node->hw;
+	u32 new_node_tnid;
+	int status = 0;
+	u16 i = 0;
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data) {
+		nse_err(hw, "[%s] FAIL: memory allocation", __func__);
+		return NSE_ERR_NOMEM;
+	}
+
+	for (i = 0; i < num_nodes; i++) {
+		status = nse_sched_add_one_inter_node(si, tc_node, parent,
+						      layer, &new_node_tnid,
+						      cmd_data);
+		if (status) {
+			nse_err(hw,
+				"FAIL: nse_sched_add_one_inter_node(%d-th times)",
+				i);
+			goto out;
+		}
+
+		if (i == 0)
+			*first_node_tnid = new_node_tnid;
+	}
+
+	*num_nodes_added = num_nodes;
+
+out:
+	rte_free(cmd_data);
+	return status;
+}
+
+static int
+nse_sched_add_nodes_to_hw_layer(struct nse_sched_info *si,
+				struct nse_sched_node *tc_node,
+				struct nse_sched_node *parent, u16 layer,
+				u16 num_nodes, u32 *first_node_tnid,
+				u16 *num_nodes_added)
+{
+	u16 max_child_nodes;
+
+	*num_nodes_added = 0;
+
+	if (!num_nodes)
+		return 0;
+
+	if (!parent || layer < si->layer_id_sw_entry_point)
+		return NSE_ERR_PARAM;
+
+	/* max children per node per layer */
+	max_child_nodes = si->max_children[parent->layer_id];
+
+	/* current number of children + required nodes exceed max children */
+	if ((parent->num_children + num_nodes) > max_child_nodes) {
+		/* Fail if the parent is a TC node */
+		if (parent == tc_node)
+			return NSE_ERR_CFG;
+		return NSE_ERR_MAX_LIMIT;
+	}
+
+	return nse_sched_add_elems(si, tc_node, parent, layer, num_nodes,
+				   num_nodes_added, first_node_tnid);
+}
+
+/**
+ * nse_sched_add_nodes_to_layer - Add nodes to a given layer
+ * @si: Tx sched information structure
+ * @tc_node: pointer to TC node
+ * @parent: pointer to parent node
+ * @layer: layer number to add nodes
+ * @num_nodes: number of nodes to be added
+ * @first_node_tnid: pointer to the first node TNID
+ * @num_nodes_added: pointer to number of nodes added
+ *
+ * This function add nodes to a given layer.
+ */
+static int nse_sched_add_nodes_to_layer(struct nse_sched_info *si,
+					struct nse_sched_node *tc_node,
+					struct nse_sched_node *parent,
+					u16 layer, u16 num_nodes,
+					u32 *first_node_tnid,
+					u16 *num_nodes_added)
+{
+	u32 *first_tnid_ptr = first_node_tnid;
+	u16 new_num_nodes = num_nodes;
+	int status = NSE_SUCCESS;
+
+	*num_nodes_added = 0;
+	while (*num_nodes_added < num_nodes) {
+		u16 max_child_nodes, num_added = 0;
+		u32 temp;
+
+		status = nse_sched_add_nodes_to_hw_layer(si, tc_node, parent,
+							 layer, new_num_nodes,
+							 first_tnid_ptr,
+							 &num_added);
+		if (!status)
+			*num_nodes_added += num_added;
+		/* added more nodes than requested ? */
+		if (*num_nodes_added > num_nodes) {
+			nse_debug(tc_node->hw, NSE_DBG_SCHED,
+				  "added extra nodes %d %d",
+				  num_nodes, *num_nodes_added);
+			status = NSE_ERR_CFG;
+			break;
+		}
+		/* break if all the nodes are added successfully */
+		if (!status && (*num_nodes_added == num_nodes))
+			break;
+		/* break if the error is not max limit */
+		if (status && status != NSE_ERR_MAX_LIMIT)
+			break;
+		/* Exceeded the max children */
+		max_child_nodes = si->max_children[parent->layer_id];
+		/* utilize all the spaces if the parent is not full */
+		if (parent->num_children < max_child_nodes) {
+			new_num_nodes = max_child_nodes - parent->num_children;
+		} else {
+			/* This parent is full, try the next sibling */
+			parent = parent->layer_sibling;
+			/* Don't modify the first node TNID memory if the
+			 * first node was added already in the above call.
+			 * Instead send some temp memory for all other
+			 * recursive calls.
+			 */
+			if (num_added)
+				first_tnid_ptr = &temp;
+
+			new_num_nodes = num_nodes - *num_nodes_added;
+		}
+	}
+	return status;
+}
+
+/**
+ * nse_sched_add_vsi_support_nodes - add VSI supported nodes into Tx tree
+ * @si: Tx sched information structure
+ * @vsi_handle: software VSI handle
+ * @tc_node: pointer to TC node
+ * @num_nodes: pointer to num nodes array
+ *
+ * This function adds the VSI supported nodes into Tx tree including the
+ * VSI, its parent and intermediate nodes in below layers
+ */
+static int
+nse_sched_add_vsi_support_nodes(struct nse_sched_info *si, u16 vsi_handle,
+				struct nse_sched_node *tc_node, u16 *num_nodes)
+{
+	struct nse_sched_node *parent = tc_node;
+	u32 first_node_tnid;
+	u16 num_added = 0;
+	u16 i, vsil;
+
+	vsil = si->layer_id_vsi;
+	for (i = si->layer_id_sw_entry_point; i <= vsil; i++) {
+		int status;
+
+		status = nse_sched_add_nodes_to_layer(si, tc_node, parent,
+						      i, num_nodes[i],
+						      &first_node_tnid,
+						      &num_added);
+		if (status || num_nodes[i] != num_added)
+			return NSE_ERR_CFG;
+
+		/* The newly added node can be a new parent for the next
+		 * layer nodes
+		 */
+		if (num_added)
+			parent = nse_sched_find_node_by_tnid(tc_node,
+							     first_node_tnid);
+		else
+			parent = list_first_entry_or_null(&parent->direct_children_list,
+							  struct nse_sched_node,
+							  direct_sibling);
+
+		if (!parent)
+			return NSE_ERR_CFG;
+
+		if (i == vsil)
+			parent->vsi_handle = vsi_handle;
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_sched_add_vsi_to_topo - add a new VSI into tree
+ * @si: Tx sched information structure
+ * @tc_node: TC node pointer
+ * @vsi_handle: software VSI handle
+ *
+ * This function adds a new VSI into scheduler tree
+ */
+static int nse_sched_add_vsi_to_topo(struct nse_sched_info *si,
+				     struct nse_sched_node *tc_node,
+				     u16 vsi_handle)
+{
+	u16 num_nodes[NSE_SCH_TREE_MAX_LAYERS_NUM] = { 0 };
+
+	/* calculate number of supported nodes needed for this VSI */
+	nse_sched_calc_vsi_support_nodes(si, tc_node, num_nodes);
+
+	/* add VSI supported nodes to TC subtree */
+	return nse_sched_add_vsi_support_nodes(si, vsi_handle, tc_node, num_nodes);
+}
+
+/**
+ * nse_alloc_lan_q_ctx - allocate LAN queue contexts for the given VSI and TC
+ * @hw: pointer to the HW struct
+ * @vsi_handle: VSI handle
+ * @tc: TC number
+ * @new_numqs: number of queues
+ */
+static int
+nse_alloc_lan_q_ctx(struct nse_hw *hw, u16 vsi_handle, u8 tc, u16 new_numqs)
+{
+	struct nse_vsi_ctx *vsi_ctx;
+	struct nse_q_ctx *q_ctx;
+
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		return NSE_ERR_PARAM;
+
+	/* allocate LAN queue contexts */
+	if (!vsi_ctx->lan_q_ctx[tc]) {
+		vsi_ctx->lan_q_ctx[tc] = rte_calloc(NULL, new_numqs,
+						    sizeof(*q_ctx), 0);
+		if (!vsi_ctx->lan_q_ctx[tc])
+			return NSE_ERR_NOMEM;
+
+		vsi_ctx->lan_q_ctx[tc]->q_handle = NSE_INVAL_Q_HANDLE;
+		vsi_ctx->lan_q_ctx[tc]->q_tnid = NSE_SCHED_INVAL_TNID;
+		vsi_ctx->num_lan_q_entries[tc] = new_numqs;
+
+		return 0;
+	}
+
+	/* num queues are increased, update the queue contexts */
+	if (new_numqs > vsi_ctx->num_lan_q_entries[tc]) {
+		u16 prev_num = vsi_ctx->num_lan_q_entries[tc];
+
+		q_ctx = rte_calloc(NULL, new_numqs,
+				   sizeof(*q_ctx), 0);
+		if (!q_ctx)
+			return NSE_ERR_NOMEM;
+
+		memcpy(q_ctx, vsi_ctx->lan_q_ctx[tc],
+		       prev_num * sizeof(*q_ctx));
+		rte_free(vsi_ctx->lan_q_ctx[tc]);
+		vsi_ctx->lan_q_ctx[tc] = q_ctx;
+		vsi_ctx->num_lan_q_entries[tc] = new_numqs;
+	}
+
+	return 0;
+}
+
+/**
+ * nse_sched_calc_vsi_child_nodes - calculate number of VSI child nodes
+ * @hw: pointer to the HW struct
+ * @num_qs: number of queues
+ * @num_nodes: num nodes array
+ *
+ * This function calculates the number of VSI child nodes based on the
+ * number of queues.
+ */
+static void
+nse_sched_calc_vsi_child_nodes(struct nse_hw *hw, u16 num_qs, u16 *num_nodes)
+{
+	struct nse_sched_info *si = &hw->port_info->sched_info;
+	u16 qgl = si->layer_id_qgrp;
+	u16 vsil = si->layer_id_vsi;
+	u16 num = num_qs, i;
+
+	/* calculate num nodes from queue group to VSI layer */
+	for (i = qgl; i > vsil; i--) {
+		/* round to the next integer if there is a remainder */
+		num = DIV_ROUND_UP(num, si->max_children[i]);
+
+		/* need at least one node */
+		num_nodes[i] = num ? num : 1;
+	}
+
+	nse_debug(hw, NSE_DBG_SCHED, "[%s] computes num_nodes[] =", __func__);
+	for (i = vsil + 1; i <= qgl; i++)
+		nse_debug(hw, NSE_DBG_SCHED,
+			  "\t num_nodes[layer_id = %d (%s)] = %d",
+			  i, si->layers_info[i].layer_name, num_nodes[i]);
+}
+
+static int
+nse_sched_add_vsi_child_nodes(struct nse_sched_info *si, u16 vsi_handle,
+			      struct nse_sched_node *tc_node, u16 *num_nodes,
+			      u8 owner)
+{
+	struct nse_sched_node *parent, *node;
+	u16 qgl = si->layer_id_qgrp;
+	u16 vsil = si->layer_id_vsi;
+	u16 num_added = 0, i;
+	u32 first_node_tnid;
+
+	parent = nse_sched_get_vsi_node(si, tc_node, vsi_handle);
+
+	for (i = vsil + 1; i <= qgl; i++) {
+		int status;
+
+		if (!parent)
+			return NSE_ERR_CFG;
+
+		status = nse_sched_add_nodes_to_layer(si, tc_node, parent, i,
+						      num_nodes[i],
+						      &first_node_tnid,
+						      &num_added);
+		if (status || num_nodes[i] != num_added)
+			return NSE_ERR_CFG;
+
+		/* The newly added node can be a new parent for the next
+		 * layer nodes
+		 */
+		if (num_added) {
+			parent = nse_sched_find_node_by_tnid(tc_node,
+							     first_node_tnid);
+			node = parent;
+			while (node) {
+				node->owner = owner;
+				node = node->layer_sibling;
+			}
+		} else {
+			parent = list_first_entry_or_null(&parent->direct_children_list,
+							  struct nse_sched_node,
+							  direct_sibling);
+		}
+	}
+
+	return 0;
+}
+
+static int
+nse_sched_update_vsi_child_nodes(struct nse_hw *hw, u16 vsi_handle,
+				 u8 tc, u16 new_numqs, u8 owner)
+{
+	u16 new_num_nodes[NSE_SCH_TREE_MAX_LAYERS_NUM] = { 0 };
+	struct nse_sched_info *si = &hw->port_info->sched_info;
+	struct nse_sched_node *vsi_node;
+	struct nse_sched_node *tc_node;
+	struct nse_vsi_ctx *vsi_ctx;
+	int status = NSE_SUCCESS;
+	u16 prev_numqs;
+
+	tc_node = nse_sched_get_tc_node(si, tc);
+	if (!tc_node)
+		return NSE_ERR_CFG;
+
+	vsi_node = nse_sched_get_vsi_node(si, tc_node, vsi_handle);
+	if (!vsi_node)
+		return NSE_ERR_CFG;
+
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		return NSE_ERR_PARAM;
+
+	prev_numqs = vsi_ctx->sched.max_lanq[tc];
+
+	/* num queues are not changed or less than the previous number */
+	if (new_numqs <= prev_numqs)
+		return status;
+
+	status = nse_alloc_lan_q_ctx(hw, vsi_handle, tc, new_numqs);
+	if (status)
+		return status;
+
+	if (new_numqs)
+		nse_sched_calc_vsi_child_nodes(hw, new_numqs, new_num_nodes);
+
+	/* Keep the max number of queue configuration all the time. Update the
+	 * tree only if number of queues > previous number of queues. This may
+	 * leave some extra nodes in the tree if number of queues < previous
+	 * number but that wouldn't harm anything. Removing those extra nodes
+	 * may complicate the code if those nodes are part of SRL or
+	 * individually rate limited.
+	 */
+	status = nse_sched_add_vsi_child_nodes(si, vsi_handle, tc_node,
+					       new_num_nodes, owner);
+	if (status)
+		return status;
+
+	vsi_ctx->sched.max_lanq[tc] = new_numqs;
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_sched_cfg_vsi - configure the new/existing VSI
+ * @si: Tx sched information structure
+ * @tc_node: TC node pointer
+ * @vsi_handle: software VSI handle
+ * @tc: TC number
+ * @maxqs: max number of queues
+ * @owner: LAN or RDMA
+ * @enable: TC enabled or disabled
+ *
+ * This function adds/updates VSI nodes based on the number of queues. If TC is
+ * enabled and VSI is in suspended state then resume the VSI back. If TC is
+ * disabled then suspend the VSI if it is not already.
+ */
+int
+nse_sched_cfg_vsi(struct nse_sched_info *si, struct nse_sched_node *tc_node,
+		  u16 vsi_handle, u8 tc, u16 maxqs, u8 owner, bool enable)
+{
+	struct nse_hw *hw = tc_node->hw;
+	struct nse_sched_node *vsi_node;
+	struct nse_vsi_ctx *vsi_ctx;
+	int status = NSE_SUCCESS;
+
+	nse_debug(hw, NSE_DBG_SCHED,
+		  "sched_cfg_vsi(vsi_handle=%d, tc=%d, maxqs=%d, owner=%d, enable=%d)",
+		  vsi_handle, tc, maxqs, owner, enable);
+
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		return NSE_ERR_PARAM;
+
+	vsi_node = nse_sched_get_vsi_node(si, tc_node, vsi_handle);
+
+	/* suspend the VSI if TC is not enabled */
+	if (!enable) {
+		if (vsi_node && vsi_node->in_use) {
+			status = nse_sched_suspend_node_one(hw, vsi_node->tnid);
+			if (!status)
+				vsi_node->in_use = false;
+		}
+		return status;
+	}
+
+	/* TC is enabled, if it is a new VSI then add it to the tree */
+	if (!vsi_node) {
+		status = nse_sched_add_vsi_to_topo(si, tc_node, vsi_handle);
+		if (status)
+			return status;
+
+		vsi_node = nse_sched_get_vsi_node(si, tc_node, vsi_handle);
+		if (!vsi_node)
+			return NSE_ERR_CFG;
+
+		vsi_ctx->sched.vsi_node[tc] = vsi_node;
+		vsi_node->in_use = true;
+		/* invalidate the max queues whenever VSI gets added first time
+		 * into the scheduler tree (boot or after reset). We need to
+		 * recreate the child nodes all the time in these cases.
+		 */
+		vsi_ctx->sched.max_lanq[tc] = 0;
+	}
+
+	/* update the VSI child nodes */
+	status = nse_sched_update_vsi_child_nodes(hw, vsi_handle, tc, maxqs,
+						  owner);
+	if (status)
+		return status;
+
+	/* TC is enabled, resume the VSI if it is in the suspend state */
+	if (!vsi_node->in_use) {
+		status = nse_sched_resume_node_one(hw, vsi_node->tnid);
+		if (!status)
+			vsi_node->in_use = true;
+	}
+
+	return status;
+}
+
+/**
+ * nse_sched_is_leaf_node_present - check for a leaf node in the sub-tree
+ * @node: pointer to the sub-tree node
+ *
+ * This function checks for a leaf node presence in a given sub-tree node.
+ */
+static bool nse_sched_is_leaf_node_present(struct nse_sched_node *node)
+{
+	struct nse_hw *hw = node->hw;
+	struct nse_sched_node *child;
+	struct nse_sched_info *si;
+
+	si = &hw->port_info->sched_info;
+	list_for_each_entry(child, &node->direct_children_list,
+			    direct_sibling) {
+		if (nse_sched_is_leaf_node_present(child))
+			return true;
+	}
+
+	/* check for a leaf node */
+	return (node->layer_id == si->layer_id_leaf);
+}
+
+/**
+ * nse_sched_rm_vsi_cfg - remove the VSI and its children nodes
+ * @hw: pointer to the HW struct
+ * @vsi_handle: software VSI handle
+ * @owner: LAN or RDMA
+ *
+ * This function removes the VSI and its LAN or RDMA children nodes from the
+ * scheduler tree.
+ */
+int
+nse_sched_rm_vsi_cfg(struct nse_hw *hw, u16 vsi_handle, u8 owner)
+{
+	struct nse_sched_info *si = &hw->port_info->sched_info;
+	struct nse_vsi_ctx *vsi_ctx;
+	int status = NSE_ERR_PARAM;
+	u8 i;
+
+	nse_debug(hw, NSE_DBG_SCHED, "[%s]: (vsi_handle=%d, owner=%d)",
+		  __func__, vsi_handle, owner);
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return status;
+
+	nse_acquire_lock(&si->sched_lock);
+
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		goto unlock;
+
+	for (i = 0; i < NSE_MAX_TRAFFIC_CLASS; i++) {
+		struct nse_sched_node *vsi_node, *tc_node, *child;
+		struct list_head *child_ptr, *tmp_ptr;
+
+		tc_node = nse_sched_get_tc_node(si, i);
+		if (!tc_node)
+			continue;
+
+		vsi_node = nse_sched_get_vsi_node(si, tc_node, vsi_handle);
+		if (!vsi_node)
+			continue;
+
+		if (nse_sched_is_leaf_node_present(vsi_node)) {
+			nse_err(hw, "VSI has leaf nodes in TC %d", i);
+			status = NSE_ERR_IN_USE;
+			goto unlock;
+		}
+
+		list_for_each_prev_safe(child_ptr, tmp_ptr,
+					&vsi_node->direct_children_list) {
+			child = list_entry(child_ptr, struct nse_sched_node,
+					   direct_sibling);
+			if (child->owner == owner)
+				nse_free_sched_node(hw, child, NULL);
+		}
+
+		/* remove the VSI if it has no children */
+		if (!vsi_node->num_children) {
+			nse_free_sched_node(hw, vsi_node, NULL);
+			vsi_ctx->sched.vsi_node[i] = NULL;
+		}
+
+		vsi_ctx->sched.max_lanq[i] = 0;
+	}
+	status = NSE_SUCCESS;
+
+unlock:
+	nse_release_lock(&si->sched_lock);
+	return status;
+}
diff --git a/drivers/net/nse/nse_sched.h b/drivers/net/nse/nse_sched.h
index bee6e4477b..c198b638fa 100644
--- a/drivers/net/nse/nse_sched.h
+++ b/drivers/net/nse/nse_sched.h
@@ -61,4 +61,11 @@ static inline bool is_forward_twin(u32 prev_tnid, u32 next_tnid)
 int nse_sched_init(struct nse_hw *hw);
 void nse_sched_cleanup_all(struct nse_hw *hw);
 
+struct nse_sched_node *nse_sched_get_tc_node(struct nse_sched_info *si, u8 tc);
+int
+nse_sched_cfg_vsi(struct nse_sched_info *si, struct nse_sched_node *tc_node,
+		  u16 vsi_handle, u8 tc, u16 maxqs, u8 owner, bool enable);
+int
+nse_sched_rm_vsi_cfg(struct nse_hw *hw, u16 vsi_handle, u8 owner);
+
 #endif /* _NSE_SCHED_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 189c7260cd..2b3c9b9910 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -25,10 +25,22 @@
 #define NSE_RESET_WAIT_TICK			10	/* ms */
 
 #define NSE_MAX_TRAFFIC_CLASS	8
+#define NSE_DFLT_TRAFFIC_CLASS	BIT(0)
 
 #define NSE_VSI_INVAL_ID	0xFFFF
 /* this is static max-max value, sometimes should use nse_hw_conf->max_vsi_space */
 #define NSE_MAX_VSI		256
+#define NSE_NO_VSI		0xFFFF
+#define NSE_MAIN_VSI_MAX_QPS	256
+
+#define NSE_INVAL_Q_ID		0xFFFF
+#define NSE_INVAL_Q_HANDLE	0xFFFF
+#define NSE_IRQLL_INVALD_MSIX	0xFFFF
+#define NSE_SCHED_INVAL_TNID	0xFFFFFFFF
+
+#define NSE_RSS_KEY_SIZE	40 /* size of RSS Hash Key in bytes */
+
+#define NSE_FRAME_SIZE_MAX	9500
 
 enum nse_pf_flags {
 	NSE_PF_FW_LLDP_AGENT_DFLT_ENA,	/* FW-LLDP-agent default running from NVM setting */
@@ -47,6 +59,14 @@ struct nse_res_tracker {
 	u16 list[];
 };
 
+struct nse_sw {
+	u16 sw_id; /* switch ID for this switch */
+	u16 bridge_mode; /* VEB/VEPA/Port Virtualizer */
+};
+
+#define BRIDGE_MODE_VEB		0 /* Default loopback mode */
+#define BRIDGE_MODE_VEPA	1 /* 802.1Qbg defined VEPA mode */
+
 struct nse_pf {
 	struct nse_adapter *adapter;
 	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
@@ -58,6 +78,7 @@ struct nse_pf {
 	u16 vxlan_gpe_port;
 	u16 geneve_port;
 
+	struct nse_vsi *main_vsi;
 	u16 vsi_space_start;
 	u16 vsi_space_size;
 	struct nse_res_tracker *vsi_tracker;
@@ -94,10 +115,198 @@ struct nse_pf {
 
 	struct nse_dma_mem tso_hsb;
 	bool tso_hsb_usable;
+
+	struct nse_sw first_sw; /* first switch created by firmware */
 };
 
 #define NSE_RXQ_RSS_LUT_SCALE	4
 
+enum nse_rxdid {
+	NSE_RXDID_FLEX_BLANK		= 0,
+	NSE_RXDID_FLEX_NIC		= 1,
+	NSE_RXDID_FLEX_SWITCHDEV	= 2,
+	NSE_RXDID_MAX			= 16,
+};
+
+/* Software VSI types. */
+enum nse_vsi_type {
+	NSE_VSI_PF = 0,
+	NSE_VSI_VF = 1,
+	NSE_VSI_SWITCHDEV_CTRL = 2,
+};
+
+enum nse_bw_type {
+	NSE_BW_TYPE_PIR,
+	NSE_BW_TYPE_CIR,
+	NSE_BW_TYPE_CNT /* This must be last */
+};
+
+struct nse_bw_type_info {
+	nse_declare_bitmap(bw_t_bitmap, NSE_BW_TYPE_CNT);
+	u32 pir_user_bw; /* in kbps */
+	u32 cir_user_bw; /* in kbps */
+};
+
+/* VSI queue context structure for given TC */
+struct nse_q_ctx {
+	u16  q_handle;
+	u32  q_tnid;
+	/* bw_t_info saves queue BW information */
+	struct nse_bw_type_info bw_t_info;
+};
+
+struct nse_sched_vsi_info {
+	struct nse_sched_node *vsi_node[NSE_MAX_TRAFFIC_CLASS];
+	struct nse_sched_node *ag_node[NSE_MAX_TRAFFIC_CLASS];
+	u16 max_lanq[NSE_MAX_TRAFFIC_CLASS];
+	/* bw_t_info saves VSI BW information */
+	struct nse_bw_type_info bw_t_info[NSE_MAX_TRAFFIC_CLASS];
+};
+
+/* VSI context structure for add/get/update/free operations */
+struct nse_vsi_ctx {
+	u16 vsi_abs_num; /* VSI abs ID, always set to be nse_vsi->vsi_abs_num */
+	struct nse_aqc_vsi_props info;
+	struct nse_sched_vsi_info sched;
+	u16 num_lan_q_entries[NSE_MAX_TRAFFIC_CLASS];
+	struct nse_q_ctx *lan_q_ctx[NSE_MAX_TRAFFIC_CLASS];
+};
+
+struct nse_vsi_sw_conf {
+	bool lan_tx_use_cq; /* fixed, set from pf_sw_conf */
+};
+
+/* MAC filter structure */
+struct nse_mac_filter_info {
+	struct rte_ether_addr mac_addr;
+};
+
+/* MAC filter list structure */
+struct nse_mac_filter {
+	TAILQ_ENTRY(nse_mac_filter) next;
+	struct nse_mac_filter_info mac_info;
+};
+
+TAILQ_HEAD(nse_mac_filter_list, nse_mac_filter);
+
+struct nse_vlan {
+	u16 tpid;
+	u16 vid;
+	u8 prio;
+};
+
+/* VLAN filter structure */
+struct nse_vlan_filter_info {
+	struct nse_vlan vlan;
+};
+
+/* VLAN filter list structure */
+struct nse_vlan_filter {
+	TAILQ_ENTRY(nse_vlan_filter) next;
+	struct nse_vlan_filter_info vlan_info;
+};
+
+TAILQ_HEAD(nse_vlan_filter_list, nse_vlan_filter);
+
+struct nse_tc_cfg {
+	u8 numtc; /* Total number of enabled TCs */
+	u16 ena_tc; /* Tx map */
+};
+
+struct nse_vsi {
+	struct nse_adapter *adapter;
+	struct nse_pf *pf;
+	struct nse_hw *hw;
+	struct nse_sw *vsw; /* switch this VSI is on */
+	struct nse_port_info *port_info;
+
+	struct nse_aqc_vsi_props info; /* VSI properties */
+	enum nse_vsi_type type; /* VSI types */
+	struct nse_vsi_sw_conf sw_conf;
+	u32 rxdid;
+
+	struct nse_mac_filter_list main_vsi_mac_list; /* mac filter list */
+	u16 main_vsi_mac_num; /* Total mac number */
+	struct nse_vlan_filter_list main_vsi_vlan_list; /* vlan filter list */
+	u16 main_vsi_vlan_num; /* Total VLAN number */
+
+	struct nse_ring **rx_rings;
+	struct nse_ring **tx_rings;
+	struct nse_ring **txcq_rings;
+
+	/* queue information */
+	u16 vsi_rxq_space_start; /* relative ID in PF rxq/txq space */
+	u16 vsi_txq_space_start;
+	u16 vsi_txcq_space_start; /* rel ID in PF space */
+	u16 alloc_rxq; /* Allocated Rx queues */
+	u16 alloc_txq; /* Allocated Tx queues */
+	u16 alloc_txcq;
+	u16 num_rxq; /* Used Rx queues */
+	u16 num_txq; /* Used Tx queues */
+	u16 num_txcq;
+	u16 *rxq_vec_map;
+	u16 *txq_vec_map;
+	u16 *txcq_vec_map;
+
+	u16 base_vector;
+	u16 num_q_vectors;
+
+	u16 vsi_abs_num; /* HW (absolute) index of this VSI */
+	u16 vsi_rel_num; /* relative index of this VSI, inside PF VSI space */
+	u16 idx; /* vsi_handle: SW index in hw->vsi_ctx, relative index in pf */
+	u16 nonvf_vsi_res_owner_id; /* from nse_nonvf_vsi_owner_id(), only for nonVF VSI */
+
+	u8 vlan_tx_flag;
+
+	struct nse_tc_cfg tc_cfg;
+
+	/* rss information */
+	u16 rss_key_size;
+	u16 rss_lut_start;
+	u16 rss_lut_size;
+	u16 rss_lut_size_log2;
+	u16 rss_lut_size_aligned; /* 1 << log2 */
+	u32 rss_ctl;
+	u32 rss_ctl_user_req_alg;
+	u16 *rss_lut;
+	u8 *rss_key;
+};
+
+struct nse_ring {
+	struct nse_vsi *vsi; /* Backreference to associated VSI */
+	struct nse_pf *pf; /* Backreference to associated VSI's owner PF */
+	struct nse_hw *hw;
+
+	/* only used for non-VF VSI */
+	union {
+		void *rxq; /* struct nse_rx_queue */
+		void *txq; /* struct nse_tx_queue */
+		void *txcq; /* struct nse_txcq_queue */
+	};
+
+	/* Note, below fields are not common to rxq/txq/txcq */
+
+	volatile u8 *tail; /* register address of tail */
+	u64 dma;
+	u32 count; /* Number of descriptors, CQ count should be u32 to accommodate */
+	u16 q_index; /* Queue number of ring */
+	u16 q_handle; /* Queue handle per TC */
+	u16 reg_idx; /* HW register index of the ring */
+	u16 abs_id; /* lan-channel absolute ID */
+	u32 txq_tnid; /* Added Tx queue TNID */
+
+	bool need_irqll;
+	u16 irqll_msix;
+	bool already_in_irqll;
+
+	/* from nse_rx_queue */
+	u16 rx_buf_len; /* The packet buffer size */
+	u16 rx_hdr_len; /* The header buffer size */
+	u16 max_pkt_len; /* Maximum packet length */
+	u32 rxseg_split_proto_hdr;
+	bool enabled; /* is Q enabled, from HW prospective */
+};
+
 enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_PROBE  = 1,  /* in probe_first, not probe_again */
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
@@ -216,6 +425,10 @@ struct nse_mac_info {
 #define NSE_SCH_TREE_SCHEME_8_LAYERS	8
 #define NSE_SCH_TREE_SCHEME_10_LAYERS	10
 
+#define NSE_SCHED_NODE_OWNER_LAN	0
+#define NSE_SCHED_NODE_OWNER_AE		1
+#define NSE_SCHED_NODE_OWNER_RDMA	2
+
 struct nse_sched_node {
 	void *hw;
 	struct nse_sched_node *parent;
@@ -235,6 +448,9 @@ struct nse_sched_node {
 	u32 flags;
 	u8 in_use; /* suspended or in use */
 
+	u16 vsi_handle;
+	u16 vsi_abs_id;
+
 	/* only make sense to LEAF-node */
 	u16 qid;
 	u16 qid_type;
@@ -402,6 +618,7 @@ struct nse_hw {
 	struct nse_port_info *port_info;
 	struct nse_switch_info *switch_info; /* switch filter lists */
 	struct nse_legacy_switch *legacy_switch; /*legacy switch filters*/
+	struct nse_vsi_ctx *vsi_ctx[NSE_MAX_VSI];
 	u8 evb_veb; /* true for VEB, false for VEPA */
 
 	unsigned int probe_remove_state;
-- 
2.51.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E8A606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:01 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C2454041B;
	Thu, 24 Dec 2026 03:55:24 +0100 (CET)
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
 by mails.dpdk.org (Postfix) with ESMTPS id E8C35402D0
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:20 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080911t968f8630
X-QQ-Originating-IP: 2AKxQbPFOMztmjKDlCSvnzzgcCxnkEUvvk8LNV/KIFk=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:10 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17834828219121026825
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 13/29] net/nse: add VSI filter rules
Date: Thu, 24 Dec 2026 10:54:16 +0800
Message-Id: <20261224025432.17972-14-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Np5KA/LEweiunu2oFOLLCWMZMqV9vogaGPn3CZTkva+U/AEmzUF/yUED
 T/UXgBh/7aBNQFAldsFCH3TdvgNLcsKncwVh12+JU5PPHJ5nHJo+gvONCauaG0Zvyjx+Xi0
 uLwq94i9yClm8cYhHg4RohUxCRLrQSUfiT7b7K9mp0akQR3KjGdIT6e8VhJMqNKX0pUbNcy
 qWwDDmma0QENyvXVgUqS8ar3p6yzyKxjY5G9rNUqfn2X/2LoRhDft8DTFkPt4btH6AJpIB5
 nuvFDkzh3L1+3dHVWtAQddOPGFkNfKLdOAwU0O341Sb+RdfXdoh9EPUjliQv0m7XJdTga2X
 OhE6ImgyJK2/0LgwpL1V491CHXSUlNNGp+iaMdrMdQNTK5CwyKCtDKFisa0I4qLgwFoYvea
 vpYJn1siq5p/eV9m/drHVvSxo7uBzjmC/FB9sMVNJStzDY+WEdiO3CfLAIP0S5Z8e3tTvYV
 jmqed82COiVywIW1BzxA+XalgN0ckhxQb7sFQ4Uj9cAQNeGdFb48Lc6dkjM+ISjyHVCWLGp
 WX9GZukrp2Nh9jlm6+B9d+ESprRS+fOj75WTFh+PztTgr1V/TZrDrMzbdPoQ7Ul+k3+uCEf
 eiwoZrfN2xhITyvQB0v9uMx7AhTn3aWfZP0Q3DMLG3cYwdvc44gHJIexfh91FJFp9LvLx9X
 wzPEWpHPCspu72RHyzdccoZ3jRs+3RuzWFthgk61BvvpCUutrdbyclgwfUKlqY6REOWxcT+
 giiYkCBWVNwsEpullB2JA8jlVY+uN6CRzVGNGyOXQdR3+5TXaQPZiPmzEYmjM8ZyhjA7p97
 fObK/FW6Yqd3qnjjX2PNvvuD4vobqysTcUfIWoqyZnkVGuRZpTkW6YKYpAxg6rBFK5BmvTd
 ZO6U8ESzEHRshO8nTmU3Zz1b04m1/nexZOeg3owfyrXnbdZp0wsdo9vCD7NovCOEnYWUQP0
 4RoMCumbh5NbGS99yVsb1YuVLPKzAf7BfvKGeMPPKqd/0B6cwe/RZ8eaofzEeqHJle9l5uA
 f8GMT8df96QlZssyT1Cn/B1+wBGRM3106Z8n996Hotrn5FRZyBh9v/md3DQH143bv82nj9v
 z3USRGRL9og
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

Add flex switch rules and VSI list management, together with legacy
MAC, VLAN and ethertype filters and their replay and removal paths.

Install default MAC and broadcast rules on the main VSI, provide LLDP
filter handling, and connect PF switch setup to device initialization.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/meson.build         |    2 +
 drivers/net/nse/nse_adminq.h        |  123 +++
 drivers/net/nse/nse_aqm.c           |   13 +
 drivers/net/nse/nse_ethdev.c        |    9 +
 drivers/net/nse/nse_fltr.c          |  514 ++++++++++++
 drivers/net/nse/nse_fltr.h          |   15 +
 drivers/net/nse/nse_lib.c           |   19 +
 drivers/net/nse/nse_switch.c        | 1183 +++++++++++++++++++++++++++
 drivers/net/nse/nse_switch.h        |   22 +
 drivers/net/nse/nse_switch_legacy.c |  963 ++++++++++++++++++++++
 drivers/net/nse/nse_switch_legacy.h |   40 +
 11 files changed, 2903 insertions(+)
 create mode 100644 drivers/net/nse/nse_fltr.c
 create mode 100644 drivers/net/nse/nse_fltr.h
 create mode 100644 drivers/net/nse/nse_switch_legacy.c
 create mode 100644 drivers/net/nse/nse_switch_legacy.h

diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 31f0be24d6..9bf52a342b 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -11,8 +11,10 @@ sources = files(
         'nse_fw_conf.c',
         'nse_lmac_phy.c',
         'nse_switch.c',
+        'nse_switch_legacy.c',
         'nse_sched.c',
         'nse_lib.c',
+        'nse_fltr.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 6e2bd5ae2b..68f84384b2 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -397,6 +397,86 @@ struct __rte_packed_begin nse_aqc_vsi_props {
 #define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_NONE		0x02
 #define NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_DO_NOTHING		0x03
 
+/* struct for cmd: NSE_AQ_OPC_ALLOC_RESOURCE */
+/* struct for cmd: NSE_AQ_OPC_FREE_RESOURCE */
+struct __rte_packed_begin nse_aqc_alloc_free_res_elem {
+	__le16 res_type;
+	__le16 num_elems;
+	__le16 res_id[]; /* resource id or CBUF addr */
+} __rte_packed_end;
+
+enum nse_aqc_alloc_free_res_type {
+	NSE_AQC_RES_TYPE_VSI_LIST_ID	= 0x0,
+	NSE_AQC_RES_TYPE_LUT_ID,
+	NSE_AQC_RES_TYPE_NODE_STATE_ID,
+	NSE_AQC_RES_TYPE_TASK_LIST_ID,
+	NSE_AQC_RES_TYPE_DU_DATA_ID,
+	NSE_AQC_RES_TYPE_COUNTER_ID,
+	NSE_AQC_RES_TYPE_METER_ID,
+	NSE_AQC_RES_TYPE_LITE_NODE_STATE,
+	NSE_AQC_RES_TYPE_MAX,
+};
+
+struct __rte_packed_begin nse_aqc_lut_node_elem {
+	__le16 lut_id;
+	/* when add, firmware return node id if successfully */
+	/* when update/remove/get, software fill node id */
+	__le16 node_id;
+	/* below is the content of hw node element */
+	__le16 action;
+	__le16 left_ptr;
+	__le16 right_ptr;
+	/* if key is used for packet content, its type should be __be16 */
+	__le16 key[5];
+} __rte_packed_end;
+
+/* definition for fwd action */
+#define NSE_SINGLE_ACT_TYPE_FWD		NSE_S(0x0, 0x3, 14) /* Bit 15:14 */
+#define NSE_SINGLE_FWD_TYPE(v)		NSE_S((v), 0x7, 11) /* Bit 13:11 */
+#define   FWD_VSI_DIS_LB		0x0 /* 0b000 */
+#define   FWD_VSI_LIST_DIS_LB		0x1 /* 0b001 */
+#define   FWD_QUEUE_DIS_LB		0x2 /* 0b010 */
+#define   FWD_BMC			0x3 /* 0b011 */
+#define   FWD_VSI_EN_LB			0x4 /* 0b100 */
+#define   FWD_VSI_LIST_EN_LB		0x5 /* 0b101 */
+#define   FWD_QUEUE_EN_LB		0x6 /* 0b110 */
+#define   FWD_DROP			0x7 /* 0b111 */
+#define NSE_SINGLE_FWD_VSI_LIST_ID(v)	NSE_S((v), 0x3FF, 0)
+#define NSE_SINGLE_FWD_LAN_DISABLE	BIT(10)
+#define NSE_SINGLE_FWD_VSI_ID(v)	NSE_S((v), 0xFF, 0)
+
+/* definition for prune action */
+#define NSE_SINGLE_ACT_TYPE_PRUNE	NSE_S(0x2, 0x7, 13) /* Bit 15:13 */
+#define NSE_SINGLE_PRUNE_AND_NOT	BIT(12)
+#define NSE_SINGLE_PRUNE_VSI_LIST	BIT(11)
+
+#define NSE_LUT_KEY_ROCE_FLAG_VLD_BIT	BIT(8)
+
+/* struct for cmd: NSE_AQ_OPC_ADD_LUT_NODE
+ * struct for cmd: NSE_AQ_OPC_UPDATE_LUT_NODE
+ * struct for cmd: NSE_AQ_OPC_REMOVE_LUT_NODE
+ * struct for cmd: NSE_AQ_OPC_GET_LUT_NODE
+ */
+struct __rte_packed_begin nse_aqc_lut_nodes {
+	__le16 count; /* element number in one buf */
+	__le16 rsvd;
+	struct nse_aqc_lut_node_elem elem[];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_ADD_VSI_LIST */
+/* struct for cmd: NSE_AQ_OPC_UPDATE_VSI_LIST */
+struct __rte_packed_begin nse_aqc_vsi_lists_elem {
+	__le16 vsi_list_id; /* it is alloced first by ALLOC RESOURCE cmd */
+	u8   op_type; /* set or clear */
+	u8   rsvd;
+	__le16 num_vsi;
+	__le16 rsvd1;
+	__le16 vsi[0];
+} __rte_packed_end;
+
+#define NSE_AQC_SW_RULES_T_VSI_LIST_CLEAR 0
+#define NSE_AQC_SW_RULES_T_VSI_LIST_SET   1
+
 /* struct for cmd: NSE_AQ_OPC_SWITCH_RPP_SET_BYPASS */
 struct __rte_packed_begin nse_aqc_switch_rpp_set_bypass {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -426,6 +506,37 @@ struct __rte_packed_begin nse_aqc_sw_feature {
 	struct nse_aqc_sw_feature_elem elem[0];
 } __rte_packed_end;
 
+struct __rte_packed_begin nse_aqc_legacy_fltr_elem {
+	__le16 fltr_type;
+	__le16 index;
+	__le32 content0;
+	__le32 content1;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_SET_LEGACY_FILTER */
+/* struct for cmd: NSE_AQ_OPC_GET_LEGACY_FILTER */
+struct __rte_packed_begin nse_aqc_legacy_fltrs {
+	__le16 count; /* element number in one buf */
+	__le16 rsvd;
+	struct nse_aqc_legacy_fltr_elem elem[0];
+} __rte_packed_end;
+
+#define NSE_AQC_LEGACY_MAC_FLTR		0
+#define NSE_AQC_LEGACY_VLAN_FLTR	1
+#define NSE_AQC_LEGACY_ETHTYPE_FLTR	2
+/* definition for mac fltr */
+#define NSE_LEGACY_MAC_FLTR_EN			BIT(31)
+#define NSE_LEGACY_MAC_FLTR_VSI_LIST(v)		NSE_S((v), 0xFF, 16) /* Bit 23:16 */
+#define NSE_LEGACY_MAC_FLTR_ADDR_HIGH_16(v)	NSE_S((v), 0xFFFF, 0) /* Bit 15:0 */
+/* definition for vlan fltr */
+#define NSE_LEGACY_VLAN_FLTR_EN			BIT(31)
+#define NSE_LEGACY_VLAN_FLTR_VSI_LIST(v)	NSE_S((v), 0xFF, 16) /* Bit 23:16 */
+#define NSE_LEGACY_VLAN_FLTR_VID(v)		NSE_S((v), 0xFFF, 0) /* Bit 11:0 */
+/* definition for ethertype fltr */
+#define NSE_LEGACY_ETYPE_FLTR_EN		BIT(16)
+#define NSE_LEGACY_ETYPE_FLTR_ETYPE(v)		NSE_S((v), 0xFFFF, 0) /* content0 Bit 15:0 */
+#define NSE_LEGACY_ETYPE_FLTR_VSI_LIST(v)	NSE_S((v), 0xFF, 0) /* content1 Bit 7:0 */
+
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_RW_CTL */
 struct __rte_packed_begin nse_aqc_qos_sch_rw_ctl {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -750,10 +861,22 @@ enum nse_adminq_opc_category_switch_subcodes {
 	NSE_AQ_OPC_CFG_VSI			= 0x2,
 	NSE_AQ_OPC_FREE_VSI			= 0x4,
 	NSE_AQ_OPC_CLEAR_PF_CFG			= 0x5,
+
+	/* switch rules population commands */
+	NSE_AQ_OPC_ALLOC_RESOURCE		= 0x6,
+	NSE_AQ_OPC_FREE_RESOURCE		= 0x7,
+	NSE_AQ_OPC_ADD_LUT_NODE			= 0xa,
+	NSE_AQ_OPC_UPDATE_LUT_NODE		= 0xb,
+	NSE_AQ_OPC_REMOVE_LUT_NODE		= 0xc,
+	NSE_AQ_OPC_GET_LUT_NODE			= 0xd,
+	NSE_AQ_OPC_ADD_VSI_LIST			= 0xe,
+	NSE_AQ_OPC_UPDATE_VSI_LIST		= 0xf,
 	NSE_AQ_OPC_GET_COUNTER			= 0x24,
 	NSE_AQ_OPC_SWITCH_RPP_SET_BYPASS	= 0x30,
 	NSE_AQ_OPC_SET_FEATURE			= 0x31,
 	NSE_AQ_OPC_GET_FEATURE			= 0x32,
+	NSE_AQ_OPC_SET_LEGACY_FILTER		= 0x3b,
+	NSE_AQ_OPC_GET_LEGACY_FILTER		= 0x3c,
 	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
 };
 
diff --git a/drivers/net/nse/nse_aqm.c b/drivers/net/nse/nse_aqm.c
index 0a0aee54b7..973a8053be 100644
--- a/drivers/net/nse/nse_aqm.c
+++ b/drivers/net/nse/nse_aqm.c
@@ -701,6 +701,19 @@ nse_sq_cmd_is_need_retry(u8 opc_category, u8 opc_subcode,
 		default:
 			break;
 		}
+	} else if (opc_category == NSE_AQ_OPC_CATEGORY_SWITCH) {
+		switch (opc_subcode) {
+		case NSE_AQ_OPC_ADD_LUT_NODE:
+		case NSE_AQ_OPC_UPDATE_LUT_NODE:
+		case NSE_AQ_OPC_REMOVE_LUT_NODE:
+		case NSE_AQ_OPC_GET_LUT_NODE:
+			ret = true;
+			*retry_times = NSE_SQ_CMD_RETRY_TIMES_MAX;
+			*retry_interval_us = NSE_SQ_CMD_RETRY_INTERVAL_US_MIN;
+			break;
+		default:
+			break;
+		}
 	} else if (opc_category == NSE_AQ_OPC_CATEGORY_LMAC_PHY) {
 		switch (opc_subcode) {
 		case NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG:
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 7c407394e8..f5837e7cb7 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -309,10 +309,19 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_clear_interrupt;
 	}
 
+	ret = nse_setup_pf_sw(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: setup_pf_sw(), ret=%d", ret);
+		goto err_free_mac_addr;
+	}
+
 	hw->probe_remove_state = 0;
 
 	return 0;
 
+err_free_mac_addr:
+	rte_free(dev->data->mac_addrs);
+	dev->data->mac_addrs = NULL;
 err_clear_interrupt:
 	nse_clear_interrupt_scheme(pf);
 err_clear_rss:
diff --git a/drivers/net/nse/nse_fltr.c b/drivers/net/nse/nse_fltr.c
new file mode 100644
index 0000000000..272013aa95
--- /dev/null
+++ b/drivers/net/nse/nse_fltr.c
@@ -0,0 +1,514 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_type.h"
+#include "nse_list.h"
+#include "nse_logs.h"
+#include "nse_switch.h"
+#include "nse_switch_legacy.h"
+#include "nse_common.h"
+#include "nse_lib.h"
+#include "nse_fltr.h"
+
+/**
+ * nse_fltr_free_list - free filter lists helper
+ * @h: pointer to the list head to be freed
+ *
+ * Helper function to free filter lists
+ */
+static void
+nse_fltr_free_list(struct list_head *h)
+{
+	struct nse_fltr_list_entry *e, *tmp;
+
+	list_for_each_entry_safe(e, tmp, h, list_entry) {
+		list_del(&e->list_entry);
+		rte_free(e);
+	}
+}
+
+/**
+ * nse_fltr_add_entry_to_list - allocate and add filter entry to list
+ * @info: filter info struct that gets added to the passed in list
+ * @list: pointer to the list which contains MAC filters entry
+ */
+static int
+nse_fltr_add_entry_to_list(struct nse_fltr_info *info, struct list_head *list)
+{
+	struct nse_fltr_list_entry *entry;
+
+	entry = rte_zmalloc(NULL, sizeof(*entry), 0);
+	if (!entry)
+		return NSE_ERR_NOMEM;
+
+	entry->fltr_info = *info;
+
+	init_list_head(&entry->list_entry);
+	list_add_tail(&entry->list_entry, list);
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_fltr_add_mac_to_list - add MAC filter info to exsisting list
+ * @vsi: pointer to VSI struct
+ * @list: list to add filter info to
+ * @mac: MAC address to add
+ * @act_type: filter act_type
+ */
+static int
+nse_fltr_add_mac_to_list(struct nse_vsi *vsi, struct list_head *list,
+			 const u8 *mac, enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_fltr_info info = { 0 };
+
+	info.sw_id = vsi->port_info->sw_id;
+	info.lkup_type = NSE_SW_LKUP_MAC;
+	info.fltr_act = act_type;
+	info.vsi_handle = vsi->idx;
+	ether_addr_copy(info.l_data.mac.mac_addr, mac);
+
+	return nse_fltr_add_entry_to_list(&info, list);
+}
+
+/**
+ * nse_fltr_prepare_mac_and_broadcast - add or remove MAC and broadcast filter
+ * @vsi: pointer to VSI struct
+ * @mac: MAC address to add
+ * @act_type: act_type to be performed on filter match
+ * @mac_action: pointer to add or remove MAC function
+ */
+static int
+nse_fltr_prepare_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
+				   enum nse_sw_fwd_act_type act_type,
+				   int (*mac_action)
+				   (struct nse_vsi *, struct list_head *))
+{
+	u8 broadcast[ETH_ALEN] = {0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF};
+	struct list_head tmp_list;
+	int status;
+
+	init_list_head(&tmp_list);
+
+	status = nse_fltr_add_mac_to_list(vsi, &tmp_list, mac, act_type);
+	if (status)
+		goto out;
+
+	status = nse_fltr_add_mac_to_list(vsi, &tmp_list, broadcast, act_type);
+	if (status)
+		goto out;
+
+	status = mac_action(vsi, &tmp_list);
+out:
+	nse_fltr_free_list(&tmp_list);
+	return status;
+}
+
+static int
+nse_fltr_add_mac_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	if (!list || !vsi->hw)
+		return NSE_ERR_PARAM;
+
+	return nse_add_mac_rule(vsi->hw, list);
+}
+
+static int
+nse_fltr_add_mac_flex(struct nse_vsi *vsi, const u8 *mac,
+		      enum nse_sw_fwd_act_type act_type)
+{
+	return nse_fltr_prepare_mac_and_broadcast(vsi, mac, act_type,
+						  nse_fltr_add_mac_list);
+}
+
+static int
+nse_fltr_add_mac_legacy(struct nse_vsi *vsi, const u8 *mac,
+			enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	if (act_type != NSE_FWD_TO_VSI) {
+		nse_err(hw,
+			"[%s] only fwd_to_vsi action type is supported",
+			__func__);
+		return NSE_ERR_PARAM;
+	}
+
+	if (is_broadcast_ether_addr(mac)) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_set_rx_bam);
+		if (status) {
+			nse_err_s(hw, status, "[%s] Failed to set BAM", __func__);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	} else {
+		if (is_zero_ether_addr(mac)) {
+			nse_err(hw, "[%s] invalid mac zero address", __func__);
+			return NSE_ERR_PARAM;
+		}
+
+		/*add to legacy mac table here.*/
+		status = nse_legacy_sw_add_mac(hw, mac, vsi->idx);
+		if (!status)
+			return status;
+
+		if (status == NSE_ERR_ALREADY_EXISTS) {
+			nse_warn(hw,
+				 "[%s] mac_addr " ETHER_ADDR_PRT_FMT " is already added to vsi(%d)",
+				 __func__, ETHER_ADDR_BYTES(mac), vsi->vsi_abs_num);
+			return NSE_SUCCESS;
+		}
+
+		nse_err_s(hw, status, "[%s] Failed to add mac filter", __func__);
+	}
+
+	return status;
+}
+
+static int
+nse_fltr_remove_mac_legacy(struct nse_vsi *vsi, const u8 *mac,
+			   enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	if (is_zero_ether_addr(mac)) {
+		nse_err(hw, "[%s] invalid mac zero address", __func__);
+		return NSE_ERR_PARAM;
+	}
+
+	if (act_type != NSE_FWD_TO_VSI) {
+		nse_err(hw,
+			"[%s] only fwd_to_vsi action type is supported",
+			__func__);
+		return NSE_ERR_PARAM;
+	}
+
+	if (is_broadcast_ether_addr(mac)) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_clear_rx_bam);
+		if (status) {
+			nse_err_s(hw, status,
+				  "[%s] Failed to clear BAM",
+				  __func__);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	} else {
+		status = nse_legacy_sw_remove_mac(hw, mac, vsi->idx);
+		if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+			nse_err_s(hw, status,
+				  "[%s] Failed to remove mac filter",
+				  __func__);
+			return status;
+		} else if (status == NSE_ERR_DOES_NOT_EXIST) {
+			nse_warn(hw,
+				"[%s] mac_addr " ETHER_ADDR_PRT_FMT " is not existed in vsi(%d)",
+				__func__, ETHER_ADDR_BYTES(mac), vsi->vsi_abs_num);
+		}
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_fltr_add_mac_and_broadcast - add single MAC and broadcast
+ * @vsi: pointer to VSI struct
+ * @mac: MAC to add
+ * @act_type: act_type to be performed on filter match
+ */
+int
+nse_fltr_add_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
+			       enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_add_mac_flex(vsi, mac, act_type);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY)) {
+		u8 broadcast[ETH_ALEN] = {0xff, 0xff, 0xff, 0xff, 0xff, 0xff};
+
+		status = nse_fltr_add_mac_legacy(vsi, broadcast, act_type);
+		if (status && status != NSE_ERR_ALREADY_EXISTS) {
+			nse_err_s(hw, status,
+				  "[%s] Failed to add broadcast mac address",
+				  __func__);
+			return status;
+		}
+
+		status = nse_fltr_add_mac_legacy(vsi, mac, act_type);
+		if (status && status != NSE_ERR_ALREADY_EXISTS) {
+			/*remove the successful broadcast mac above  */
+			nse_fltr_remove_mac_legacy(vsi, broadcast, act_type);
+			nse_err_s(hw, status,
+				  "[%s] Failed to add unicast mac address",
+				  __func__);
+			return status;
+		}
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_fltr_add_eth_to_list - add ethertype filter info to exsisting list
+ * @vsi: pointer to VSI struct
+ * @list: list to add filter info to
+ * @ethertype: ethertype of packet that matches filter
+ * @flag: filter direction, Tx or Rx
+ * @act_type: filter act_type
+ */
+static int
+nse_fltr_add_eth_to_list(struct nse_vsi *vsi, struct list_head *list,
+			 u16 ethertype, u16 flag,
+			 enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_fltr_info info = { 0 };
+
+	info.sw_id = vsi->port_info->sw_id;
+	info.lkup_type = NSE_SW_LKUP_ETHERTYPE;
+	info.fltr_act = act_type;
+	info.vsi_handle = vsi->idx;
+	info.l_data.ethertype_mac.ethertype = ethertype;
+
+	if (flag == NSE_FLTR_TX)
+		info.dir = NSE_FILTER_DIR_TX;
+	else
+		info.dir = NSE_FILTER_DIR_RX;
+
+	return nse_fltr_add_entry_to_list(&info, list);
+}
+
+/**
+ * nse_fltr_prepare_eth - add or remove ethertype filter
+ * @vsi: pointer to VSI struct
+ * @ethertype: ethertype of packet to be filtered
+ * @flag: direction of packet, Tx or Rx
+ * @act_type: act_type to be performed on filter match
+ * @eth_action: pointer to add or remove ethertype function
+ */
+static int
+nse_fltr_prepare_eth(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+		     enum nse_sw_fwd_act_type act_type,
+		     int (*eth_action)
+		     (struct nse_vsi *, struct list_head *))
+{
+	struct list_head tmp_list;
+	int status;
+
+	init_list_head(&tmp_list);
+
+	if (nse_fltr_add_eth_to_list(vsi, &tmp_list, ethertype, flag, act_type))
+		return NSE_ERR_NOMEM;
+
+	status = eth_action(vsi, &tmp_list);
+	nse_fltr_free_list(&tmp_list);
+
+	return status;
+}
+
+/**
+ * nse_fltr_add_eth_list - add list of ethertype filters
+ * @vsi: pointer to VSI struct
+ * @list: list of filters
+ */
+static int
+nse_fltr_add_eth_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	if (!list || !vsi->hw)
+		return NSE_ERR_PARAM;
+
+	return nse_add_eth_mac_rule(vsi->hw, list);
+}
+
+static int
+nse_fltr_add_eth_flex(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+		      enum nse_sw_fwd_act_type act_type)
+{
+	return nse_fltr_prepare_eth(vsi, ethertype, flag, act_type,
+				    nse_fltr_add_eth_list);
+}
+
+static int
+nse_fltr_add_eth_legacy(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+			enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	/* there is no tsw in moonstone, we return success always here */
+	if (flag == NSE_FLTR_TX)
+		return NSE_SUCCESS;
+
+	if (act_type != NSE_FWD_TO_VSI) {
+		nse_err(hw, "[%s] only fwd_to_vsi action type is supported",
+			__func__);
+		return NSE_ERR_PARAM;
+	}
+
+	/*add to legacy ethtype table here.*/
+	status = nse_legacy_sw_add_ethtype(hw, ethertype, vsi->idx);
+	if (status == NSE_ERR_ALREADY_EXISTS) {
+		nse_warn(hw, "[%s] ethtype(0x%x) is already added to vsi(%d)",
+			__func__, ethertype, vsi->vsi_abs_num);
+		status = NSE_SUCCESS;
+	} else if (status) {
+		nse_err_s(hw, status,
+			  "[%s] Failed to add ethtype filter, status = %d",
+			  __func__, status);
+	}
+
+	return status;
+}
+
+/**
+ * nse_fltr_add_eth - add specyfic ethertype filter
+ * @vsi: pointer to VSI struct
+ * @ethertype: ethertype of filter
+ * @flag: direction of packet to be filtered, Tx or Rx
+ * @act_type: act_type to be performed on filter match
+ */
+static int
+nse_fltr_add_eth(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+		 enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_add_eth_flex(vsi, ethertype, flag, act_type);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_add_eth_legacy(vsi, ethertype, flag, act_type);
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_fltr_remove_eth_list - remove list of ethertype filters
+ * @vsi: pointer to VSI struct
+ * @list: list of filters
+ */
+static int
+nse_fltr_remove_eth_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	if (!list || !vsi->hw)
+		return NSE_ERR_PARAM;
+
+	return nse_remove_rule_list(vsi->hw, list,
+				    RTE_BIT32(NSE_SW_LKUP_ETHERTYPE) |
+				    RTE_BIT32(NSE_SW_LKUP_ETHERTYPE_MAC));
+}
+
+/**
+ * nse_fltr_remove_eth - remove ethertype filter
+ * @vsi: pointer to VSI struct
+ * @ethertype: ethertype of filter
+ * @flag: direction of filter
+ * @act_type: act_type to remove
+ */
+static int
+nse_fltr_remove_eth_flex(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+			 enum nse_sw_fwd_act_type act_type)
+{
+	return nse_fltr_prepare_eth(vsi, ethertype, flag, act_type,
+				    nse_fltr_remove_eth_list);
+}
+
+static int
+nse_fltr_remove_eth_legacy(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+		    enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	/*there is no tsw in moonstone, we return success always here*/
+	if (flag == NSE_FLTR_TX)
+		return NSE_SUCCESS;
+
+	if (act_type != NSE_FWD_TO_VSI) {
+		nse_err(hw, "[%s] only fwd_to_vsi action type is supported",
+			__func__);
+		return NSE_ERR_PARAM;
+	}
+
+	status = nse_legacy_sw_remove_ethtype(hw, ethertype, vsi->idx);
+	if (status == NSE_ERR_DOES_NOT_EXIST) {
+		nse_warn(hw, "[%s] ethtype(0x%x) is not existed in vsi(%d)",
+			 __func__, ethertype, vsi->vsi_abs_num);
+		status = NSE_SUCCESS;
+	} else if (status) {
+		nse_err_s(hw, status,
+			  "[%s] Failed to remove ethtype filter, err = %d",
+			  __func__, status);
+	}
+
+	return status;
+}
+
+static int
+nse_fltr_remove_eth(struct nse_vsi *vsi, u16 ethertype, u16 flag,
+		    enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_remove_eth_flex(vsi, ethertype, flag, act_type);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_remove_eth_legacy(vsi, ethertype, flag, act_type);
+
+	return NSE_SUCCESS;
+}
+
+/*
+ * nse_fltr_cfg_sw_lldp
+ * @vsi: pointer to VSI struct
+ * @tx: true for TX, false for RX
+ * @create: true to create filter, false to remove
+ *
+ * Forward LLDP packets to default VSI by set switch rules.
+ */
+void
+nse_fltr_cfg_sw_lldp(struct nse_vsi *vsi, bool tx, bool create)
+{
+	enum nse_sw_fwd_act_type act;
+	struct nse_hw *hw = vsi->hw;
+	int status;
+	u16 flag;
+
+	flag = tx ? NSE_FLTR_TX : NSE_FLTR_RX;
+	act = tx ? NSE_DROP_PACKET : NSE_FWD_TO_VSI;
+
+	if (create)
+		status = nse_fltr_add_eth(vsi, ETH_P_LLDP, flag, act);
+	else
+		status = nse_fltr_remove_eth(vsi, ETH_P_LLDP, flag, act);
+
+	if (status)
+		nse_info(hw, "[%s] Fail %s %s LLDP rule on VSI %i error: %s",
+			 __func__, create ? "adding" : "removing", tx ? "TX" : "RX",
+			 vsi->vsi_abs_num, nse_stat_str(status));
+}
+
+static void
+nse_fltr_remove_all_flex(struct nse_vsi *vsi)
+{
+	nse_remove_vsi_fltr_rule(vsi->hw, vsi->idx);
+}
+
+static void
+nse_fltr_remove_all_legacy(struct nse_vsi *vsi)
+{
+	nse_legacy_sw_remove_vsi_fltr(vsi->hw, vsi->idx);
+}
+
+void
+nse_fltr_remove_all(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_ftrace(hw, NSE_DBG_SW);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		nse_fltr_remove_all_flex(vsi);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		nse_fltr_remove_all_legacy(vsi);
+}
diff --git a/drivers/net/nse/nse_fltr.h b/drivers/net/nse/nse_fltr.h
new file mode 100644
index 0000000000..d72c0de981
--- /dev/null
+++ b/drivers/net/nse/nse_fltr.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_FLTR_H_
+#define _NSE_FLTR_H_
+
+int
+nse_fltr_add_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
+			       enum nse_sw_fwd_act_type act_type);
+void
+nse_fltr_cfg_sw_lldp(struct nse_vsi *vsi, bool tx, bool create);
+void
+nse_fltr_remove_all(struct nse_vsi *vsi);
+
+#endif /* _NSE_FLTR_H_ */
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 2e2231c7f8..4c09473b13 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -8,6 +8,7 @@
 #include "nse_ethdev.h"
 #include "nse_switch.h"
 #include "nse_sched.h"
+#include "nse_fltr.h"
 #include "nse_logs.h"
 #include "nse_lib.h"
 #include "nse_common.h"
@@ -2020,6 +2021,11 @@ static void nse_vsi_release(struct nse_vsi *vsi)
 	if (vsi->type != NSE_VSI_VF)
 		nse_vsi_release_lanq_irq_space(vsi);
 
+	if (vsi->type == NSE_VSI_PF)
+		nse_fltr_cfg_sw_lldp(vsi, false, false);
+
+	nse_fltr_remove_all(vsi);
+	/* after nse_fltr_remove_all(), which deleted HW-filters */
 	nse_remove_main_vsi_filter_list(vsi);
 
 	nse_rm_vsi_lan_cfg(vsi, vsi->idx);
@@ -2043,6 +2049,13 @@ void nse_vsi_release_all(struct nse_pf *pf)
 	}
 }
 
+static int nse_setup_main_vsi_default_rules(struct nse_vsi *vsi)
+{
+	u8 *lan_addr = vsi->port_info->mac.perm_addr;
+
+	return nse_fltr_add_mac_and_broadcast(vsi, lan_addr, NSE_FWD_TO_VSI);
+}
+
 static int nse_aq_set_port_params(struct nse_hw *hw)
 {
 	struct nse_aqc_set_port_params buf = { 0 };
@@ -2092,6 +2105,12 @@ int nse_setup_pf_sw(struct nse_pf *pf)
 	}
 
 
+	status = nse_setup_main_vsi_default_rules(vsi);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s]FAIL: setup_main_vsi_default_rules()", __func__);
+		goto vsi_release;
+	}
 
 	return 0;
 
diff --git a/drivers/net/nse/nse_switch.c b/drivers/net/nse/nse_switch.c
index b1cda82935..7c31f05336 100644
--- a/drivers/net/nse/nse_switch.c
+++ b/drivers/net/nse/nse_switch.c
@@ -5,6 +5,7 @@
 #include "nse_logs.h"
 #include "nse_switch.h"
 #include "nse_common.h"
+#include "nse_lib.h"
 
 static int nse_aq_get_sw_cfg(struct nse_hw *hw, void *buf, u16 buf_size)
 {
@@ -313,3 +314,1185 @@ void nse_cleanup_sw_fltr_mgmt(struct nse_hw *hw)
 	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
 		nse_cleanup_sw_fltr_mgmt_legacy(hw);
 }
+
+/**
+ * nse_fill_sw_info - Helper function to populate lb_en and lan_en
+ * @hw: pointer to the hardware structure
+ * @fi: filter info structure to fill/update
+ *
+ * This helper function populates the lb_en and lan_en elements of the provided
+ * nse_fltr_info struct using the switch's type and characteristics of the
+ * switch rule being configured.
+ */
+static void nse_fill_sw_info(struct nse_hw *hw, struct nse_fltr_info *fi)
+{
+	fi->lb_en = false;
+	fi->lan_en = false;
+
+	if (fi->fltr_act != NSE_FWD_TO_VSI &&
+	    fi->fltr_act != NSE_FWD_TO_VSI_LIST &&
+	    fi->fltr_act != NSE_FWD_BMC)
+		return;
+
+	/* Setting LB for prune actions will result in replicated
+	 * packets to the internal switch that will be dropped.
+	 */
+	if (fi->lkup_type != NSE_SW_LKUP_VLAN)
+		fi->lb_en = true;
+
+	if (hw->evb_veb) {
+		if (fi->lkup_type == NSE_SW_LKUP_ETHERTYPE ||
+		    fi->lkup_type == NSE_SW_LKUP_PROMISC ||
+		    fi->lkup_type == NSE_SW_LKUP_ETHERTYPE_MAC ||
+		    fi->lkup_type == NSE_SW_LKUP_PROMISC_VLAN ||
+		    fi->lkup_type == NSE_SW_LKUP_VLAN ||
+		    (fi->lkup_type == NSE_SW_LKUP_BMC_MAC &&
+		     !is_unicast_ether_addr(fi->l_data.mac.mac_addr)) ||
+		    (fi->lkup_type == NSE_SW_LKUP_MAC &&
+		     !is_unicast_ether_addr(fi->l_data.mac.mac_addr)) ||
+		    (fi->lkup_type == NSE_SW_LKUP_MAC_VLAN &&
+		     !is_unicast_ether_addr(fi->l_data.mac.mac_addr)))
+			fi->lan_en = true;
+	} else {
+		fi->lan_en = true;
+	}
+}
+
+/**
+ * nse_fill_lut_node - Helper function to fill one lut node structure
+ * @hw: pointer to the hardware structure
+ * @f_info: entry containing packet forwarding information
+ * @lut_node: lut node structure to be filled in based on f_info
+ * @opc: lut nodes population command type - pass in the command opcode
+ */
+static void
+nse_fill_lut_node(struct nse_hw *hw, struct nse_fltr_info *f_info,
+		  struct nse_aqc_lut_node_elem *lut_node,
+		  enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	u16 act = NSE_SINGLE_FWD_LAN_DISABLE;
+	const u8 *mac = NULL;
+	u8 i;
+
+	if (opc == NSE_AQ_OPC_REMOVE_LUT_NODE ||
+	    opc == NSE_AQ_OPC_GET_LUT_NODE) {
+		lut_node->action = 0;
+		lut_node->lut_id = cpu_to_le16(f_info->lkup_type);
+		lut_node->node_id = cpu_to_le16(f_info->fltr_node_id);
+		return;
+	}
+
+	nse_fill_sw_info(hw, f_info);
+
+	switch (f_info->fltr_act) {
+	case NSE_FWD_TO_VSI:
+		act |= NSE_SINGLE_FWD_VSI_ID(f_info->fwd_id.hw_vsi_id);
+
+		if (f_info->lkup_type != NSE_SW_LKUP_VLAN) {
+			/* set action type to fwd */
+			act |= NSE_SINGLE_ACT_TYPE_FWD;
+			if (f_info->lb_en)
+				act |= NSE_SINGLE_FWD_TYPE(FWD_VSI_EN_LB);
+			else
+				act |= NSE_SINGLE_FWD_TYPE(FWD_VSI_DIS_LB);
+		} else {
+			/* set action type to prune */
+			act |= NSE_SINGLE_ACT_TYPE_PRUNE;
+		}
+
+		if (f_info->lan_en)
+			act &= ~NSE_SINGLE_FWD_LAN_DISABLE;
+		break;
+	case NSE_FWD_TO_VSI_LIST:
+		act |= NSE_SINGLE_FWD_VSI_LIST_ID(f_info->fwd_id.vsi_list_id);
+
+		if (f_info->lkup_type != NSE_SW_LKUP_VLAN) {
+			/* set action type to fwd */
+			act |= NSE_SINGLE_ACT_TYPE_FWD;
+
+			if (f_info->lb_en)
+				act |= NSE_SINGLE_FWD_TYPE(FWD_VSI_LIST_EN_LB);
+			else
+				act |= NSE_SINGLE_FWD_TYPE(FWD_VSI_LIST_DIS_LB);
+		} else {
+			/* set action type to prune */
+			act |= NSE_SINGLE_ACT_TYPE_PRUNE;
+
+			act |= NSE_SINGLE_PRUNE_VSI_LIST;
+		}
+
+		if (f_info->lan_en)
+			act &= ~NSE_SINGLE_FWD_LAN_DISABLE;
+		break;
+	case NSE_DROP_PACKET:
+		/* set action type to fwd */
+		act |= NSE_SINGLE_ACT_TYPE_FWD;
+		/* set fwd type to Drop */
+		act |= NSE_SINGLE_FWD_TYPE(FWD_DROP);
+		break;
+	case NSE_FWD_BMC:
+		/* set action type to fwd */
+		act |= NSE_SINGLE_ACT_TYPE_FWD;
+		/* set fwd type to FWD BMC */
+		act |= NSE_SINGLE_FWD_TYPE(FWD_BMC);
+
+		if (f_info->lan_en)
+			act &= ~NSE_SINGLE_FWD_LAN_DISABLE;
+		break;
+
+	default:
+		return;
+	}
+
+	switch (f_info->lkup_type) {
+	case NSE_SW_LKUP_ROCE_MAC:
+		lut_node->key[4] = cpu_to_le16(NSE_LUT_KEY_ROCE_FLAG_VLD_BIT);
+		/* fall through */
+	case NSE_SW_LKUP_MAC:
+	case NSE_SW_LKUP_BMC_MAC:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		mac = f_info->l_data.mac.mac_addr;
+		break;
+	case NSE_SW_LKUP_VLAN:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		lut_node->key[1] = cpu_to_le16(f_info->l_data.vlan.vlan_id);
+		break;
+	case NSE_SW_LKUP_ETHERTYPE:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		lut_node->key[1] = cpu_to_le16(f_info->l_data.ethertype_mac.ethertype);
+		lut_node->key[2] = cpu_to_le16(f_info->dir);
+		break;
+	case NSE_SW_LKUP_ETHERTYPE_MAC:
+		lut_node->key[0] = cpu_to_le16(f_info->dir);
+		lut_node->key[4] = cpu_to_le16(f_info->l_data.ethertype_mac.ethertype);
+		mac = f_info->l_data.ethertype_mac.mac_addr;
+		break;
+	case NSE_SW_LKUP_MAC_VLAN:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		lut_node->key[4] = cpu_to_le16(f_info->l_data.mac_vlan.vlan_id);
+		mac = f_info->l_data.mac_vlan.mac_addr;
+		break;
+	case NSE_SW_LKUP_PROMISC_VLAN:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		lut_node->key[1] = cpu_to_le16(f_info->l_data.promisc.mactype);
+		lut_node->key[2] = cpu_to_le16(f_info->l_data.promisc.vlan_id);
+		lut_node->key[3] = cpu_to_le16(f_info->dir);
+		break;
+	case NSE_SW_LKUP_PROMISC:
+		lut_node->key[0] = cpu_to_le16(f_info->sw_id);
+		lut_node->key[1] = cpu_to_le16(f_info->l_data.promisc.mactype);
+		lut_node->key[2] = cpu_to_le16(f_info->dir);
+		break;
+	default:
+		break;
+	}
+
+	if (mac) {
+		for (i = 0; i < ETH_ALEN / 2; i++)
+			lut_node->key[i + 1] = cpu_to_le16((u16)(mac[2 * i] << 8 |
+								 mac[2 * i + 1]));
+	}
+
+	lut_node->lut_id = cpu_to_le16(f_info->lkup_type);
+	lut_node->action = cpu_to_le16(act);
+	nse_debug(hw, NSE_DBG_SW, "[%s] lut id is 0x%x",
+		  __func__, le16_to_cpu(lut_node->lut_id));
+	nse_debug(hw, NSE_DBG_SW, "[%s] original node_id is 0x%x",
+		  __func__, le16_to_cpu(lut_node->node_id));
+	nse_debug(hw, NSE_DBG_SW, "[%s] key0 is 0x%x",
+		  __func__, le16_to_cpu(lut_node->key[0]));
+	nse_debug(hw, NSE_DBG_SW, "[%s] key1 is 0x%x",
+		  __func__, le16_to_cpu(lut_node->key[1]));
+	nse_debug(hw, NSE_DBG_SW, "[%s] key2 is 0x%x",
+		  __func__, le16_to_cpu(lut_node->key[2]));
+	nse_debug(hw, NSE_DBG_SW, "[%s] key3 is 0x%x",
+		  __func__, le16_to_cpu(lut_node->key[3]));
+	nse_debug(hw, NSE_DBG_SW, "[%s] key4 is 0x%x",
+		  __func__, le16_to_cpu(lut_node->key[4]));
+	nse_debug(hw, NSE_DBG_SW, "[%s] action is 0x%x",
+		  __func__, le16_to_cpu(lut_node->action));
+}
+
+/**
+ * nse_aq_lut_nodes - add/update/remove lut nodes
+ * @hw: pointer to the HW struct
+ * @buf: pointer to the result buffer
+ * @buf_size: length of the buffer available for response
+ * @opc: lut nodes population command type - pass in the command opcode
+ */
+static int
+nse_aq_lut_nodes(struct nse_hw *hw, void *buf, u16 buf_size,
+		 enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aq_desc desc;
+	int status;
+
+	if (opc != NSE_AQ_OPC_ADD_LUT_NODE &&
+	    opc != NSE_AQ_OPC_UPDATE_LUT_NODE &&
+	    opc != NSE_AQ_OPC_REMOVE_LUT_NODE &&
+	    opc != NSE_AQ_OPC_GET_LUT_NODE)
+		return NSE_ERR_PARAM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, opc);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, buf_size);
+	if (opc != NSE_AQ_OPC_ADD_LUT_NODE &&
+	    hw->adminq.sq_last_status == NSE_AQ_RC_ENOENT)
+		status = NSE_ERR_DOES_NOT_EXIST;
+
+	return status;
+}
+
+static int
+nse_aq_alloc_free_res(struct nse_hw *hw, u16 num_entries,
+		      struct nse_aqc_alloc_free_res_elem *buf, u16 buf_size,
+		      enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aq_desc desc;
+
+	if (!buf)
+		return NSE_ERR_PARAM;
+
+	if (buf_size < num_entries * sizeof(buf->res_id[0]))
+		return NSE_ERR_PARAM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, opc);
+
+	return nse_aq_send_cmd(hw, &desc, buf, buf_size);
+}
+
+static int
+nse_aq_alloc_free_vsi_list(struct nse_hw *hw, u16 *vsi_list_id,
+			   enum nse_sw_lkup_type lkup_type,
+			   enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aqc_alloc_free_res_elem *buf;
+	u16 buf_size;
+	int status;
+
+	if (opc != NSE_AQ_OPC_ALLOC_RESOURCE &&
+	    opc != NSE_AQ_OPC_FREE_RESOURCE)
+		return NSE_ERR_PARAM;
+
+	buf_size = nse_struct_size(buf, res_id, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+	buf->num_elems = cpu_to_le16(1);
+
+	if (lkup_type == NSE_SW_LKUP_MAC ||
+	    lkup_type == NSE_SW_LKUP_MAC_VLAN ||
+	    lkup_type == NSE_SW_LKUP_ETHERTYPE ||
+	    lkup_type == NSE_SW_LKUP_ETHERTYPE_MAC ||
+	    lkup_type == NSE_SW_LKUP_VLAN ||
+	    lkup_type == NSE_SW_LKUP_PROMISC ||
+	    lkup_type == NSE_SW_LKUP_PROMISC_VLAN ||
+	    lkup_type == NSE_SW_LKUP_LAST) {
+		buf->res_type = cpu_to_le16(NSE_AQC_RES_TYPE_VSI_LIST_ID);
+	} else {
+		status = NSE_ERR_PARAM;
+		goto out;
+	}
+
+	if (opc == NSE_AQ_OPC_FREE_RESOURCE)
+		buf->res_id[0] = cpu_to_le16(*vsi_list_id);
+
+	status = nse_aq_alloc_free_res(hw, 1, buf, buf_size, opc);
+	if (status)
+		goto out;
+
+	if (opc == NSE_AQ_OPC_ALLOC_RESOURCE) {
+		*vsi_list_id = le16_to_cpu(buf->res_id[0]);
+		nse_debug(hw, NSE_DBG_SW, "[%s] alloced vsi list id = %d",
+			  __func__, *vsi_list_id);
+	} else if (opc == NSE_AQ_OPC_FREE_RESOURCE) {
+		nse_debug(hw, NSE_DBG_SW, "[%s] Success to free vsi list id = %d",
+			  __func__, *vsi_list_id);
+	}
+
+out:
+	rte_free(buf);
+	return status;
+}
+
+static int
+nse_aq_vsi_list_rules(struct nse_hw *hw, void *buf, u16 buf_size,
+		      enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aq_desc desc;
+	int status;
+
+	if (opc != NSE_AQ_OPC_ADD_VSI_LIST &&
+	    opc != NSE_AQ_OPC_UPDATE_VSI_LIST)
+		return NSE_ERR_PARAM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, opc);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, buf_size);
+	if (opc != NSE_AQ_OPC_ADD_VSI_LIST &&
+	    hw->adminq.sq_last_status == NSE_AQ_RC_ENOENT)
+		status = NSE_ERR_DOES_NOT_EXIST;
+
+	return status;
+}
+
+static int
+nse_operate_vsi_list_rule(struct nse_hw *hw, u16 *vsi_handle_arr, u16 num_vsi,
+			  u16 vsi_list_id, bool clear,
+			  enum nse_adminq_opc_category_switch_subcodes opc,
+			  enum nse_sw_lkup_type lkup_type)
+{
+	struct nse_aqc_vsi_lists_elem *buf;
+	u16 opc_type = 0;
+	u16 buf_size, i;
+	int status;
+
+	if (!num_vsi)
+		return NSE_ERR_PARAM;
+
+	/* check if not, opc_type value will not be determined */
+	if (lkup_type == NSE_SW_LKUP_MAC ||
+	    lkup_type == NSE_SW_LKUP_MAC_VLAN ||
+	    lkup_type == NSE_SW_LKUP_ETHERTYPE ||
+	    lkup_type == NSE_SW_LKUP_ETHERTYPE_MAC ||
+	    lkup_type == NSE_SW_LKUP_VLAN ||
+	    lkup_type == NSE_SW_LKUP_PROMISC ||
+	    lkup_type == NSE_SW_LKUP_PROMISC_VLAN ||
+	    lkup_type == NSE_SW_LKUP_LAST)
+		opc_type = clear ? NSE_AQC_SW_RULES_T_VSI_LIST_CLEAR :
+				   NSE_AQC_SW_RULES_T_VSI_LIST_SET;
+
+	buf_size = nse_struct_size(buf, vsi, num_vsi);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	for (i = 0; i < num_vsi; i++) {
+		if (!nse_is_vsi_valid(hw, vsi_handle_arr[i])) {
+			status = NSE_ERR_PARAM;
+			goto out;
+		}
+
+		buf->vsi[i] = cpu_to_le16(nse_get_hw_vsi_num(hw, vsi_handle_arr[i]));
+	}
+	buf->op_type = opc_type;
+	buf->num_vsi = cpu_to_le16(num_vsi);
+	buf->vsi_list_id = cpu_to_le16(vsi_list_id);
+
+	status = nse_aq_vsi_list_rules(hw, buf, buf_size, opc);
+out:
+	rte_free(buf);
+	return status;
+}
+
+/**
+ * nse_create_vsi_list_rule - Creates and populates a VSI list rule
+ * @hw: pointer to the HW struct
+ * @vsi_handle_arr: array of VSI handles to form a VSI list
+ * @num_vsi: number of VSI handles in the array
+ * @vsi_list_id: stores the ID of the VSI list to be created
+ * @lkup_type: switch rule filter's lookup type
+ */
+static int
+nse_create_vsi_list_rule(struct nse_hw *hw, u16 *vsi_handle_arr, u16 num_vsi,
+			 u16 *vsi_list_id, enum nse_sw_lkup_type lkup_type)
+{
+	int status, ret;
+
+	/* first, alloc a vsi list id */
+	status = nse_aq_alloc_free_vsi_list(hw, vsi_list_id, lkup_type,
+					    NSE_AQ_OPC_ALLOC_RESOURCE);
+	if (status)
+		return status;
+
+	/* second, add the vsi list content */
+	status = nse_operate_vsi_list_rule(hw, vsi_handle_arr, num_vsi,
+					   *vsi_list_id, false,
+					   NSE_AQ_OPC_ADD_VSI_LIST, lkup_type);
+	if (status) {
+		nse_err_s(hw, status, "Failed to add VSI list, free the ID %u",
+			  *vsi_list_id);
+		ret = nse_aq_alloc_free_vsi_list(hw, vsi_list_id, lkup_type,
+						 NSE_AQ_OPC_FREE_RESOURCE);
+		if (ret)
+			nse_err_s(hw, ret, "Failed to release VSI list %u",
+				  *vsi_list_id);
+	}
+
+	return status;
+}
+
+/**
+ * nse_update_pkt_fwd_rule
+ * @hw: pointer to the hardware structure
+ * @f_info: filter information for switch rule
+ *
+ * Call AQ command to update a previously created lut node with a
+ * VSI list ID
+ */
+static int
+nse_update_pkt_fwd_rule(struct nse_hw *hw, struct nse_fltr_info *f_info)
+{
+	struct nse_aqc_lut_node_elem *lut_node;
+	struct nse_aqc_lut_nodes *buf;
+	u16 buf_size;
+	int status;
+
+	buf_size = nse_struct_size(buf, elem, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(1);
+	lut_node = buf->elem;
+
+	nse_fill_lut_node(hw, f_info, lut_node, NSE_AQ_OPC_ADD_LUT_NODE);
+
+	lut_node->node_id = cpu_to_le16(f_info->fltr_node_id);
+
+	nse_debug(hw, NSE_DBG_SW, "[%s] start to update node", __func__);
+	nse_debug(hw, NSE_DBG_SW, "[%s] lut id is 0x%x",
+		  __func__, cpu_to_le16(lut_node->lut_id));
+	nse_debug(hw, NSE_DBG_SW, "[%s] node_id is 0x%x",
+		  __func__, cpu_to_le16(lut_node->node_id));
+
+	/* Update lut node with new rule to forward VSI list */
+	status = nse_aq_lut_nodes(hw, buf, buf_size,
+				  NSE_AQ_OPC_UPDATE_LUT_NODE);
+
+	rte_free(buf);
+	return status;
+}
+
+/**
+ * nse_create_pkt_fwd_rule
+ * @hw: pointer to the hardware structure
+ * @lut: corresponding filter management lut
+ * @f_entry: entry containing packet forwarding information
+ *
+ * Create lut node with given filter information and add an entry
+ * to the corresponding filter management list to track this lut node
+ * and VSI mapping
+ */
+static int
+nse_create_pkt_fwd_rule(struct nse_hw *hw, struct nse_lut_info *lut,
+			struct nse_fltr_list_entry *f_entry)
+{
+	struct nse_fltr_mgmt_list_entry *fm_entry;
+	struct nse_aqc_lut_node_elem *lut_node;
+	struct nse_aqc_lut_nodes *buf;
+	u16 buf_size;
+	int status;
+
+	buf_size = nse_struct_size(buf, elem, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(1);
+	lut_node = buf->elem;
+
+	fm_entry = rte_zmalloc(NULL, sizeof(*fm_entry), 0);
+	if (!fm_entry) {
+		status = NSE_ERR_NOMEM;
+		goto out;
+	}
+
+	fm_entry->fltr_info = f_entry->fltr_info;
+	fm_entry->vsi_count = 1;
+	fm_entry->node_state_id = NSE_NODE_STATE_ID_INVALD;
+
+	nse_fill_lut_node(hw, &fm_entry->fltr_info, lut_node,
+			  NSE_AQ_OPC_ADD_LUT_NODE);
+
+	status = nse_aq_lut_nodes(hw, buf, buf_size, NSE_AQ_OPC_ADD_LUT_NODE);
+	if (status) {
+		rte_free(fm_entry);
+		goto out;
+	}
+
+	f_entry->fltr_info.fltr_node_id = le16_to_cpu(lut_node->node_id);
+	fm_entry->fltr_info.fltr_node_id = le16_to_cpu(lut_node->node_id);
+
+	/*add entry to software filter DB after populating to HW*/
+	list_add_tail(&fm_entry->list_entry, &lut->filt_rules);
+	nse_debug(hw, NSE_DBG_SW, "[%s] returned node_id is %d",
+		  __func__, f_entry->fltr_info.fltr_node_id);
+
+out:
+	rte_free(buf);
+	return status;
+}
+
+/**
+ * nse_create_vsi_list_map
+ * @vsi_handle_arr: array of VSI handles to set in the VSI mapping
+ * @num_vsi: number of VSI handles in the array
+ * @vsi_list_id: VSI list ID generated as part of allocate resource
+ *
+ * Helper function to create a new entry of VSI list ID to VSI mapping
+ * using the given VSI list ID
+ */
+static struct nse_vsi_list_map_info *
+nse_create_vsi_list_map(u16 *vsi_handle_arr, u16 num_vsi,
+			u16 vsi_list_id, enum nse_vsi_list_type vlist_type)
+{
+	struct nse_vsi_list_map_info *v_map;
+	int i;
+
+	v_map = rte_zmalloc(NULL, sizeof(*v_map), 0);
+	if (!v_map)
+		return NULL;
+
+	v_map->vsi_list_id = vsi_list_id;
+	rte_atomic_store_explicit(&v_map->ref_cnt, 1, rte_memory_order_relaxed);
+	v_map->type = vlist_type;
+	v_map->vsi_cnt = num_vsi;
+	for (i = 0; i < num_vsi; i++)
+		nse_set_bit(vsi_handle_arr[i], v_map->vsi_map);
+
+	return v_map;
+}
+
+static int
+nse_add_update_vsi_list(struct nse_hw *hw,
+			struct nse_fltr_mgmt_list_entry *m_entry,
+			struct nse_fltr_info *cur_fltr,
+			struct nse_fltr_info *new_fltr)
+{
+	struct nse_switch_info *sw = hw->switch_info;
+	int status = NSE_SUCCESS;
+	u16 vsi_list_id = 0;
+
+	if ((cur_fltr->fltr_act == NSE_FWD_TO_Q ||
+	     cur_fltr->fltr_act == NSE_FWD_TO_QGRP))
+		return NSE_ERR_NOT_SUP;
+
+	if ((new_fltr->fltr_act == NSE_FWD_TO_Q ||
+	     new_fltr->fltr_act == NSE_FWD_TO_QGRP) &&
+	    (cur_fltr->fltr_act == NSE_FWD_TO_VSI ||
+	     cur_fltr->fltr_act == NSE_FWD_TO_VSI_LIST))
+		return NSE_ERR_NOT_SUP;
+
+	if (m_entry->vsi_count < 2 && !m_entry->vsi_list_info) {
+		/* creat a vsi list when first time */
+		struct nse_vsi_list_map_info *v_map;
+		struct nse_fltr_info tmp_fltr;
+		u16 vsi_handle_arr[2];
+		int ret;
+
+		if (cur_fltr->fwd_id.hw_vsi_id == new_fltr->fwd_id.hw_vsi_id)
+			return NSE_ERR_ALREADY_EXISTS;
+
+		vsi_handle_arr[0] = cur_fltr->vsi_handle;
+		vsi_handle_arr[1] = new_fltr->vsi_handle;
+		v_map = nse_create_vsi_list_map(vsi_handle_arr, 2, 0,
+						NSE_VSI_LIST_TYPE_LEGACY);
+		if (!v_map)
+			return NSE_ERR_NOMEM;
+
+		status = nse_create_vsi_list_rule(hw, &vsi_handle_arr[0], 2,
+						  &vsi_list_id,
+						  new_fltr->lkup_type);
+		if (status) {
+			rte_free(v_map);
+			return status;
+		}
+		v_map->vsi_list_id = vsi_list_id;
+
+		tmp_fltr = *new_fltr;
+		tmp_fltr.fltr_node_id = cur_fltr->fltr_node_id;
+		tmp_fltr.fltr_act = NSE_FWD_TO_VSI_LIST;
+		tmp_fltr.fwd_id.vsi_list_id = vsi_list_id;
+
+		/* Update the existed lut node from "forward to VSI" to "fwd to VSI list" */
+		status = nse_update_pkt_fwd_rule(hw, &tmp_fltr);
+		if (status) {
+			ret = nse_operate_vsi_list_rule(hw, vsi_handle_arr, 2,
+							vsi_list_id, true,
+							NSE_AQ_OPC_UPDATE_VSI_LIST,
+							new_fltr->lkup_type);
+			if (!ret)
+				ret = nse_aq_alloc_free_vsi_list(hw, &vsi_list_id,
+								 new_fltr->lkup_type,
+								 NSE_AQ_OPC_FREE_RESOURCE);
+			if (ret)
+				nse_err_s(hw, ret, "Failed to release VSI list %u",
+					  vsi_list_id);
+			rte_free(v_map);
+			return status;
+		}
+
+		/* Update software filter DB */
+		cur_fltr->fwd_id.vsi_list_id = vsi_list_id;
+		cur_fltr->fltr_act = NSE_FWD_TO_VSI_LIST;
+
+		m_entry->vsi_list_info = v_map;
+
+		nse_acquire_lock(&sw->vsi_list_lock);
+		list_add_tail(&m_entry->vsi_list_info->list_entry,
+			      &sw->vsi_list_map_head);
+		nse_release_lock(&sw->vsi_list_lock);
+	} else {
+		/*vsi list is existed, add new vsi to it*/
+		u16 vsi_handle = new_fltr->vsi_handle;
+
+		if (!m_entry->vsi_list_info)
+			return NSE_ERR_BAD_PTR;
+
+		/* A rule already exists with the new VSI being added */
+		if (nse_is_bit_set(vsi_handle, m_entry->vsi_list_info->vsi_map))
+			return NSE_SUCCESS;
+
+		/* Update the exsited VSI list with new VSI */
+		vsi_list_id = cur_fltr->fwd_id.vsi_list_id;
+		status = nse_operate_vsi_list_rule(hw, &vsi_handle, 1,
+						   vsi_list_id, false,
+						   NSE_AQ_OPC_UPDATE_VSI_LIST,
+						   new_fltr->lkup_type);
+
+		/* Update software VSI list mapping DB */
+		if (!status)
+			nse_set_bit(vsi_handle, m_entry->vsi_list_info->vsi_map);
+	}
+	if (!status)
+		m_entry->vsi_count++;
+	return status;
+}
+
+/**
+ * nse_release_vsi_list
+ * @hw: pointer to the hardware structure
+ * @vsi_list_id: VSI list ID generated as part of allocate resource
+ * @lkup_type: switch rule filter lookup type
+ */
+static int
+nse_release_vsi_list(struct nse_hw *hw, u16 vsi_list_id,
+		     enum nse_sw_lkup_type lkup_type)
+{
+	/* Free the vsi_list resource that we allocated. It is assumed that the
+	 * list is empty at this point.
+	 */
+	return nse_aq_alloc_free_vsi_list(hw, &vsi_list_id, lkup_type,
+					  NSE_AQ_OPC_FREE_RESOURCE);
+}
+
+/**
+ * nse_find_rule_entry - Search a rule entry
+ * @list_head: head of rule list
+ * @f_info: rule information
+ *
+ * Helper function to search for a given rule entry
+ * Returns pointer to entry storing the rule if found
+ */
+static struct nse_fltr_mgmt_list_entry *
+nse_find_rule_entry(struct list_head *list_head,
+		    struct nse_fltr_info *f_info)
+{
+	struct nse_fltr_mgmt_list_entry *list_itr, *ret = NULL;
+
+	list_for_each_entry(list_itr, list_head, list_entry) {
+		if (!memcmp(&f_info->l_data, &list_itr->fltr_info.l_data,
+			    sizeof(f_info->l_data)) &&
+		    f_info->dir == list_itr->fltr_info.dir &&
+		    f_info->sw_id == list_itr->fltr_info.sw_id) {
+			ret = list_itr;
+			break;
+		}
+	}
+	return ret;
+}
+
+/**
+ * nse_add_rule_internal - add rule for a given lookup type
+ * @hw: pointer to the hardware structure
+ * @lut: lut table for which rule has to be added
+ * @f_entry: structure containing MAC forwarding information
+ *
+ * Adds or updates the rule lists for a given recipe
+ */
+static int
+nse_add_rule_internal(struct nse_hw *hw, struct nse_lut_info *lut,
+		      struct nse_fltr_list_entry *f_entry)
+{
+	struct nse_fltr_info *new_fltr, *cur_fltr;
+	struct nse_fltr_mgmt_list_entry *m_entry;
+	struct nse_lock *rule_lock;
+	int status = NSE_SUCCESS;
+
+	if (!nse_is_vsi_valid(hw, f_entry->fltr_info.vsi_handle))
+		return NSE_ERR_PARAM;
+
+	if (f_entry->fltr_info.fltr_act == NSE_FWD_TO_VSI)
+		f_entry->fltr_info.fwd_id.hw_vsi_id =
+			nse_get_hw_vsi_num(hw, f_entry->fltr_info.vsi_handle);
+
+	rule_lock = &lut->filt_rule_lock;
+
+	nse_acquire_lock(rule_lock);
+	new_fltr = &f_entry->fltr_info;
+	m_entry = nse_find_rule_entry(&lut->filt_rules, new_fltr);
+	if (!m_entry) {
+		status = nse_create_pkt_fwd_rule(hw, lut, f_entry);
+		goto unlock;
+	}
+
+	cur_fltr = &m_entry->fltr_info;
+	status = nse_add_update_vsi_list(hw, m_entry, cur_fltr, new_fltr);
+
+unlock:
+	nse_release_lock(rule_lock);
+	return status;
+}
+
+/**
+ * nse_add_mac_rule - Add a MAC address based filter rule
+ * @hw: pointer to the hardware structure
+ * @m_list: list of MAC addresses and forwarding information
+ */
+int nse_add_mac_rule(struct nse_hw *hw, struct list_head *m_list)
+{
+	struct nse_lut_info *lut = &hw->switch_info->lut_list[NSE_SW_LKUP_MAC];
+	struct nse_fltr_list_entry *m_list_itr;
+
+	list_for_each_entry(m_list_itr, m_list, list_entry) {
+		u8 *addr = &m_list_itr->fltr_info.l_data.mac.mac_addr[0];
+
+		if (m_list_itr->fltr_info.lkup_type != NSE_SW_LKUP_MAC ||
+		    is_zero_ether_addr(addr))
+			return NSE_ERR_PARAM;
+
+		/*add the rule one by one */
+		m_list_itr->status = nse_add_rule_internal(hw, lut, m_list_itr);
+		if (m_list_itr->status)
+			return m_list_itr->status;
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_add_eth_mac_rule - Add ethertype and MAC based filter rule
+ * @hw: pointer to the hardware structure
+ * @em_list: list of ether type MAC filter, MAC is optional
+ */
+int nse_add_eth_mac_rule(struct nse_hw *hw, struct list_head *em_list)
+{
+	struct nse_fltr_list_entry *em_list_itr;
+
+	list_for_each_entry(em_list_itr, em_list, list_entry) {
+		enum nse_sw_lkup_type l_type;
+		struct nse_lut_info *lut;
+
+		l_type = em_list_itr->fltr_info.lkup_type;
+		lut = &hw->switch_info->lut_list[l_type];
+
+		if (l_type != NSE_SW_LKUP_ETHERTYPE_MAC &&
+		    l_type != NSE_SW_LKUP_ETHERTYPE)
+			return NSE_ERR_PARAM;
+
+		em_list_itr->status = nse_add_rule_internal(hw, lut,
+							    em_list_itr);
+		if (em_list_itr->status)
+			return em_list_itr->status;
+	}
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_rem_update_vsi_list
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle of the VSI to remove
+ * @fm_entry: filter management entry for which the VSI list management needs to
+ *            be done
+ */
+static int
+nse_rem_update_vsi_list(struct nse_hw *hw, u16 vsi_handle,
+			struct nse_fltr_mgmt_list_entry *fm_entry)
+{
+	struct nse_vsi_list_map_info *vsi_list_info = fm_entry->vsi_list_info;
+	struct nse_fltr_info tmp_fltr_info = fm_entry->fltr_info;
+	u16 vsi_handle_arr[2], num_vsi = 1;
+	u16 vsi_list_id, rem_vsi_handle;
+	enum nse_sw_lkup_type lkup_type;
+	int status, ret;
+
+	if (fm_entry->fltr_info.fltr_act != NSE_FWD_TO_VSI_LIST ||
+	    fm_entry->vsi_count == 0)
+		return NSE_ERR_PARAM;
+
+	/* A rule with the VSI being removed does not exist */
+	if (!nse_is_bit_set(vsi_handle, vsi_list_info->vsi_map))
+		return NSE_ERR_DOES_NOT_EXIST;
+
+	lkup_type = fm_entry->fltr_info.lkup_type;
+	vsi_list_id = fm_entry->fltr_info.fwd_id.vsi_list_id;
+
+	if (fm_entry->vsi_count > 2) {
+		status = nse_operate_vsi_list_rule(hw, &vsi_handle, 1,
+						   vsi_list_id, true,
+						   NSE_AQ_OPC_UPDATE_VSI_LIST,
+						   lkup_type);
+		if (status)
+			return status;
+
+		fm_entry->vsi_count--;
+		nse_clear_bit(vsi_handle, vsi_list_info->vsi_map);
+		return NSE_SUCCESS;
+	}
+
+	vsi_handle_arr[0] = vsi_handle;
+	rem_vsi_handle = vsi_handle;
+	if (fm_entry->vsi_count == 2) {
+		nse_for_each_set_bit(rem_vsi_handle, vsi_list_info->vsi_map, NSE_MAX_VSI) {
+			if (rem_vsi_handle != vsi_handle)
+				break;
+		}
+		vsi_handle_arr[num_vsi++] = rem_vsi_handle;
+	}
+	if (!nse_is_vsi_valid(hw, rem_vsi_handle))
+		return NSE_ERR_CFG;
+
+	/* Keep the remaining VSI reachable before emptying the list. */
+	tmp_fltr_info.fltr_act = NSE_FWD_TO_VSI;
+	tmp_fltr_info.fwd_id.hw_vsi_id = nse_get_hw_vsi_num(hw, rem_vsi_handle);
+	tmp_fltr_info.vsi_handle = rem_vsi_handle;
+	status = nse_update_pkt_fwd_rule(hw, &tmp_fltr_info);
+	if (status)
+		return status;
+
+	status = nse_operate_vsi_list_rule(hw, vsi_handle_arr, num_vsi,
+					   vsi_list_id, true,
+					   NSE_AQ_OPC_UPDATE_VSI_LIST,
+					   lkup_type);
+	if (status)
+		goto restore_rule;
+
+	status = nse_release_vsi_list(hw, vsi_list_id, lkup_type);
+	if (status) {
+		ret = nse_operate_vsi_list_rule(hw, vsi_handle_arr, num_vsi,
+						vsi_list_id, false,
+						NSE_AQ_OPC_UPDATE_VSI_LIST,
+						lkup_type);
+		if (ret) {
+			nse_err_s(hw, ret, "Failed to restore VSI list %u",
+				  vsi_list_id);
+			return status;
+		}
+		goto restore_rule;
+	}
+
+	fm_entry->fltr_info = tmp_fltr_info;
+	fm_entry->vsi_count = 1;
+	nse_acquire_lock(&hw->switch_info->vsi_list_lock);
+	list_del(&vsi_list_info->list_entry);
+	nse_release_lock(&hw->switch_info->vsi_list_lock);
+	rte_free(vsi_list_info);
+	fm_entry->vsi_list_info = NULL;
+	return NSE_SUCCESS;
+
+restore_rule:
+	ret = nse_update_pkt_fwd_rule(hw, &fm_entry->fltr_info);
+	if (ret)
+		nse_err_s(hw, ret, "Failed to restore forwarding rule %u",
+			  fm_entry->fltr_info.fltr_node_id);
+	return status;
+}
+
+/**
+ * nse_remove_rule_internal - Remove a filter rule of a given type
+ * @hw: pointer to the hardware structure
+ * @lut: lut info for which the rule needs to removed
+ * @f_entry: rule entry containing filter information
+ */
+static int
+nse_remove_rule_internal(struct nse_hw *hw, struct nse_lut_info *lut,
+		   struct nse_fltr_list_entry *f_entry)
+{
+	struct nse_fltr_mgmt_list_entry *fm_entry;
+	struct nse_lock *rule_lock;
+	bool remove_node = false;
+	int status = NSE_SUCCESS;
+	u16 vsi_handle;
+
+	if (!nse_is_vsi_valid(hw, f_entry->fltr_info.vsi_handle))
+		return NSE_ERR_PARAM;
+
+	f_entry->fltr_info.fwd_id.hw_vsi_id =
+		nse_get_hw_vsi_num(hw, f_entry->fltr_info.vsi_handle);
+
+	rule_lock = &lut->filt_rule_lock;
+	nse_acquire_lock(rule_lock);
+	fm_entry = nse_find_rule_entry(&lut->filt_rules, &f_entry->fltr_info);
+	if (!fm_entry) {
+		status = NSE_ERR_DOES_NOT_EXIST;
+		goto exit;
+	}
+
+	if (fm_entry->fltr_info.fltr_act != NSE_FWD_TO_VSI_LIST) {
+		if (fm_entry->fltr_info.fltr_act == NSE_FWD_TO_VSI &&
+		    fm_entry->fltr_info.vsi_handle != f_entry->fltr_info.vsi_handle) {
+			status = NSE_ERR_DOES_NOT_EXIST;
+			goto exit;
+		}
+		remove_node = true;
+	} else if (!fm_entry->vsi_list_info) {
+		status = NSE_ERR_DOES_NOT_EXIST;
+		goto exit;
+	} else if (rte_atomic_load_explicit(&fm_entry->vsi_list_info->ref_cnt,
+					    rte_memory_order_relaxed) > 1) {
+		/*not used now*/
+		rte_atomic_fetch_sub_explicit(&fm_entry->vsi_list_info->ref_cnt, 1,
+					      rte_memory_order_seq_cst);
+		remove_node = true;
+	} else {
+		/* a ref_cnt of 1 indicates the vsi_list is only used by one rule.
+		 * so clear the given vsi, remove rule when vsi list is empty
+		 */
+		vsi_handle = f_entry->fltr_info.vsi_handle;
+		status = nse_rem_update_vsi_list(hw, vsi_handle, fm_entry);
+		if (status)
+			goto exit;
+		/* A one-member list is converted before removing its rule. */
+		if (fm_entry->fltr_info.fltr_act == NSE_FWD_TO_VSI &&
+		    fm_entry->fltr_info.vsi_handle == vsi_handle)
+			remove_node = true;
+	}
+
+	if (remove_node) {
+		/* Remove the lut node */
+		struct nse_aqc_lut_node_elem *lut_node;
+		struct nse_aqc_lut_nodes *buf;
+		u16 buf_size;
+
+		buf_size = nse_struct_size(buf, elem, 1);
+		buf = rte_zmalloc(NULL, buf_size, 0);
+		if (!buf) {
+			status = NSE_ERR_NOMEM;
+			goto exit;
+		}
+
+		buf->count = cpu_to_le16(1);
+		lut_node = buf->elem;
+		nse_fill_lut_node(hw, &fm_entry->fltr_info, lut_node,
+				  NSE_AQ_OPC_REMOVE_LUT_NODE);
+
+		status = nse_aq_lut_nodes(hw, buf, buf_size,
+					  NSE_AQ_OPC_REMOVE_LUT_NODE);
+
+		rte_free(buf);
+		if (status)
+			goto exit;
+
+		/* Remove the software filter DB entry from the list */
+		list_del(&fm_entry->list_entry);
+		rte_free(fm_entry);
+	}
+exit:
+	nse_release_lock(rule_lock);
+	return status;
+}
+
+/**
+ * nse_remove_rule_list - Remove filter rules of the allowed lookup types
+ * @hw: pointer to the hardware structure
+ * @list: list of filter entries to remove
+ * @allowed_types: bitmap of lookup types accepted in the list
+ */
+int
+nse_remove_rule_list(struct nse_hw *hw, struct list_head *list,
+		     u32 allowed_types)
+{
+	struct nse_fltr_list_entry *entry;
+
+	if (!list)
+		return NSE_ERR_PARAM;
+
+	list_for_each_entry(entry, list, list_entry) {
+		enum nse_sw_lkup_type l_type = entry->fltr_info.lkup_type;
+		struct nse_lut_info *lut;
+
+		if ((u32)l_type >= NSE_SW_LKUP_LAST ||
+		    !(allowed_types & RTE_BIT32(l_type)))
+			return NSE_ERR_PARAM;
+
+		lut = &hw->switch_info->lut_list[l_type];
+		entry->status = nse_remove_rule_internal(hw, lut, entry);
+		if (entry->status)
+			return entry->status;
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_add_entry_to_vsi_fltr_list - Add copy of fltr_list_entry to remove list
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to remove filters from
+ * @vsi_list_head: pointer to the list to add entry to
+ * @fi: pointer to fltr_info of filter entry to copy & add
+ *
+ * Helper function, used when creating a list of filters to remove from
+ * a specific VSI. The entry added to vsi_list_head is a COPY of the
+ * original filter entry, with the exception of fltr_info.fltr_act and
+ * fltr_info.fwd_id fields. These are set such that later logic can
+ * extract which VSI to remove the fltr from, and pass on that information.
+ */
+static int
+nse_add_entry_to_vsi_fltr_list(struct nse_hw *hw, u16 vsi_handle,
+			       struct list_head *vsi_list_head,
+			       struct nse_fltr_info *fi)
+{
+	struct nse_fltr_list_entry *tmp;
+
+	/* this memory is freed up in the caller function
+	 * once filters for this VSI are removed
+	 */
+	tmp = rte_zmalloc(NULL, sizeof(*tmp), 0);
+	if (!tmp)
+		return NSE_ERR_NOMEM;
+
+	tmp->fltr_info = *fi;
+
+	/* Overwrite these fields to indicate which VSI to remove filter from,
+	 * so find and remove logic can extract the information from the
+	 * list entries. Note that original entries will still have proper values.
+	 */
+	tmp->fltr_info.fltr_act = NSE_FWD_TO_VSI;
+	tmp->fltr_info.vsi_handle = vsi_handle;
+	tmp->fltr_info.fwd_id.hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	list_add_tail(&tmp->list_entry, vsi_list_head);
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_vsi_uses_fltr - Determine if given VSI uses specified filter
+ * @fm_entry: filter entry to inspect
+ * @vsi_handle: VSI handle to compare with filter info
+ */
+static bool
+nse_vsi_uses_fltr(struct nse_fltr_mgmt_list_entry *fm_entry, u16 vsi_handle)
+{
+	return ((fm_entry->fltr_info.fltr_act == NSE_FWD_TO_VSI &&
+		fm_entry->fltr_info.vsi_handle == vsi_handle) ||
+		(fm_entry->fltr_info.fltr_act == NSE_FWD_TO_VSI_LIST &&
+		fm_entry->vsi_list_info &&
+		(nse_is_bit_set(vsi_handle, fm_entry->vsi_list_info->vsi_map))));
+}
+
+/**
+ * nse_add_to_vsi_fltr_list - Add VSI filters to the list
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to remove filters from
+ * @lkup_list_head: pointer to the list that has certain lookup type filters
+ * @vsi_list_head: pointer to the list pertaining to VSI with vsi_handle
+ *
+ * Locates all filters in lkup_list_head that are used by the given VSI,
+ * and adds COPIES of those entries to vsi_list_head (intended to be used
+ * to remove the listed filters).
+ * Note that this means all entries in vsi_list_head must be explicitly
+ * deallocated by the caller when done with list.
+ */
+static int
+nse_add_to_vsi_fltr_list(struct nse_hw *hw, u16 vsi_handle,
+			 struct list_head *lkup_list_head,
+			 struct list_head *vsi_list_head)
+{
+	struct nse_fltr_mgmt_list_entry *fm_entry;
+	int status = NSE_SUCCESS;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	list_for_each_entry(fm_entry, lkup_list_head, list_entry) {
+		if (!nse_vsi_uses_fltr(fm_entry, vsi_handle))
+			continue;
+
+		status = nse_add_entry_to_vsi_fltr_list(hw, vsi_handle,
+							vsi_list_head,
+							&fm_entry->fltr_info);
+		if (status)
+			return status;
+	}
+	return status;
+}
+
+/**
+ * nse_remove_vsi_lkup_fltr - Remove lookup type filters for a VSI
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to remove filters from
+ * @lkup_type: switch rule filter lookup type
+ */
+static void
+nse_remove_vsi_lkup_fltr(struct nse_hw *hw, u16 vsi_handle,
+			 enum nse_sw_lkup_type lkup_type)
+{
+	struct nse_lut_info *lut = &hw->switch_info->lut_list[lkup_type];
+	struct nse_fltr_list_entry *f_entry;
+	struct list_head remove_list_head;
+	struct nse_fltr_list_entry *tmp;
+	struct list_head *rule_head;
+	struct nse_lock *rule_lock;
+	int status;
+
+	init_list_head(&remove_list_head);
+	rule_lock = &lut->filt_rule_lock;
+	rule_head = &lut->filt_rules;
+	nse_acquire_lock(rule_lock);
+	/* copy filter enties of this vsi from software DB to tmp list head
+	 * [Note] struct in rule_head is nse_fltr_mgmt_list_entry,
+	 *        but struct in remove_list_head is nse_fltr_list_entry
+	 */
+	status = nse_add_to_vsi_fltr_list(hw, vsi_handle, rule_head,
+					  &remove_list_head);
+	nse_release_lock(rule_lock);
+	if (status)
+		goto free_fltr_list;
+
+	/*remove the list entries including firmware and software DBs*/
+	switch (lkup_type) {
+	case NSE_SW_LKUP_MAC:
+	case NSE_SW_LKUP_VLAN:
+	case NSE_SW_LKUP_MAC_VLAN:
+	case NSE_SW_LKUP_ETHERTYPE:
+	case NSE_SW_LKUP_ETHERTYPE_MAC:
+	case NSE_SW_LKUP_PROMISC:
+	case NSE_SW_LKUP_PROMISC_VLAN:
+		nse_remove_rule_list(hw, &remove_list_head, RTE_BIT32(lkup_type));
+		break;
+	case NSE_SW_LKUP_BMC_MAC:
+		nse_debug(hw, NSE_DBG_SW, "BMC MAC should be removed by fw event");
+		break;
+	case NSE_SW_LKUP_ROCE_MAC:
+	case NSE_SW_LKUP_LAST:
+		nse_debug(hw, NSE_DBG_SW, "Unsupported lookup type");
+		break;
+	}
+
+free_fltr_list:
+	list_for_each_entry_safe(f_entry, tmp, &remove_list_head, list_entry) {
+		list_del(&f_entry->list_entry);
+		rte_free(f_entry);
+	}
+}
+
+/**
+ * nse_remove_vsi_fltr_rule - Remove all filters for a VSI
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to remove filters from
+ */
+void
+nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle)
+{
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle, NSE_SW_LKUP_MAC);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle, NSE_SW_LKUP_MAC_VLAN);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle, NSE_SW_LKUP_VLAN);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle, NSE_SW_LKUP_ETHERTYPE);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle,
+				 NSE_SW_LKUP_ETHERTYPE_MAC);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle, NSE_SW_LKUP_PROMISC);
+	nse_remove_vsi_lkup_fltr(hw, vsi_handle,
+				 NSE_SW_LKUP_PROMISC_VLAN);
+}
diff --git a/drivers/net/nse/nse_switch.h b/drivers/net/nse/nse_switch.h
index ba79e23cb2..5859dc3749 100644
--- a/drivers/net/nse/nse_switch.h
+++ b/drivers/net/nse/nse_switch.h
@@ -6,6 +6,10 @@
 
 #define NSE_MAX_FLOW_ENCAP_CNT		2
 
+#define NSE_FLTR_RX		BIT(0)
+#define NSE_FLTR_TX		BIT(1)
+#define NSE_FLTR_TX_RX		(NSE_FLTR_RX | NSE_FLTR_TX)
+
 enum nse_sw_mode {
 	NSE_SW_MODE_LEGACY = 0,
 	NSE_SW_MODE_SWITCHDEV,
@@ -106,6 +110,16 @@ struct nse_fltr_info {
 	u8 lan_en;
 };
 
+#define NSE_FILTER_DIR_INVD 0xFFFF
+#define NSE_FILTER_DIR_RX   0
+#define NSE_FILTER_DIR_TX   1
+
+struct nse_fltr_list_entry {
+	struct list_head list_entry;
+	int status;
+	struct nse_fltr_info fltr_info;
+};
+
 struct nse_fltr_mgmt_list_entry {
 	/* back pointer to VSI list ID to VSI list mapping */
 	struct nse_vsi_list_map_info *vsi_list_info;
@@ -115,8 +129,16 @@ struct nse_fltr_mgmt_list_entry {
 	struct nse_fltr_info fltr_info;
 };
 
+#define NSE_NODE_STATE_ID_INVALD	0xffff
+
 int nse_get_initial_sw_cfg(struct nse_hw *hw);
 int nse_init_sw_fltr_mgmt(struct nse_hw *hw);
 void nse_cleanup_sw_fltr_mgmt(struct nse_hw *hw);
 
+int nse_add_mac_rule(struct nse_hw *hw, struct list_head *m_list);
+int nse_add_eth_mac_rule(struct nse_hw *hw, struct list_head *em_list);
+int nse_remove_rule_list(struct nse_hw *hw, struct list_head *list,
+			 u32 allowed_types);
+void nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle);
+
 #endif /* _NSE_SWITCH_H_ */
diff --git a/drivers/net/nse/nse_switch_legacy.c b/drivers/net/nse/nse_switch_legacy.c
new file mode 100644
index 0000000000..2cf6ebdb63
--- /dev/null
+++ b/drivers/net/nse/nse_switch_legacy.c
@@ -0,0 +1,963 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_type.h"
+#include "nse_common.h"
+#include "nse_logs.h"
+#include "nse_lib.h"
+#include "nse_switch_legacy.h"
+
+static int
+nse_aq_cfg_legacy_sw_fltr(struct nse_hw *hw, void *buf, u16 buf_size,
+			  enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aq_desc desc;
+	int status;
+
+	if (opc != NSE_AQ_OPC_SET_LEGACY_FILTER &&
+	    opc != NSE_AQ_OPC_GET_LEGACY_FILTER)
+		return NSE_ERR_PARAM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, opc);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, buf_size);
+	if (opc != NSE_AQ_OPC_SET_LEGACY_FILTER &&
+	    hw->adminq.sq_last_status == NSE_AQ_RC_ENOENT)
+		status = NSE_ERR_DOES_NOT_EXIST;
+
+	return status;
+}
+
+static int
+nse_legacy_sw_sync_mac_table(struct nse_hw *hw)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_aqc_legacy_fltrs *buf = NULL;
+	struct nse_aqc_legacy_fltr_elem *elem;
+	int status = NSE_SUCCESS;
+	u16 i, buf_size;
+
+	buf_size = nse_struct_size(buf, elem, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(1);
+	elem = buf->elem;
+	elem->fltr_type = cpu_to_le16(NSE_AQC_LEGACY_MAC_FLTR);
+
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (!(sw->mac_table[i].state & NSE_FLTR_STATE_MODIFIED))
+			continue;
+
+		u32 mac_fltr_reg0 = 0, mac_fltr_reg1 = 0;
+		u8 *addr = sw->mac_table[i].addr;
+		u16 addr_hi16;
+
+		elem->index = cpu_to_le16(i);
+		addr_hi16 = ((u32)addr[1] | ((u32)addr[0] << 8));
+		if (sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE) {
+			mac_fltr_reg1 |= NSE_LEGACY_MAC_FLTR_EN;
+			mac_fltr_reg1 |= NSE_LEGACY_MAC_FLTR_VSI_LIST(sw->mac_table[i].vsi_list);
+			mac_fltr_reg1 |= NSE_LEGACY_MAC_FLTR_ADDR_HIGH_16(addr_hi16);
+			mac_fltr_reg0 = ((u32)addr[5] | ((u32)addr[4] << 8) |
+					((u32)addr[3] << 16) | ((u32)addr[2] << 24));
+		} else { /* remove */
+			mac_fltr_reg1 &= ~NSE_LEGACY_MAC_FLTR_EN;
+		}
+
+		elem->content0 = cpu_to_le32(mac_fltr_reg0);
+		elem->content1 = cpu_to_le32(mac_fltr_reg1);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Real to config hw mac filter, idx = %d, reg0 = 0x%x, reg1 = 0x%x",
+			  i, mac_fltr_reg0, mac_fltr_reg1);
+		status = nse_aq_cfg_legacy_sw_fltr(hw, buf, buf_size,
+						   NSE_AQ_OPC_SET_LEGACY_FILTER);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Failed to set mac filter");
+			break;
+		}
+		sw->mac_table[i].state &= ~NSE_FLTR_STATE_MODIFIED;
+	}
+
+	rte_free(buf);
+	return status;
+}
+
+int
+nse_legacy_sw_add_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = NULL;
+	int status = NSE_ERR_MAX_LIMIT;
+	u16 hw_vsi_id;
+	u32 i;
+
+	if (!hw)
+		return NSE_ERR_BAD_PTR;
+
+	sw = hw->legacy_switch;
+	if (!sw) {
+		nse_err(hw, "[%s] legacy switch info is NULL", __func__);
+		return NSE_ERR_BAD_PTR;
+	}
+
+	if (is_zero_ether_addr(addr)) {
+		nse_err(hw, "[%s] mac address is zero", __func__);
+		return NSE_ERR_PARAM;
+	}
+
+	if (!nse_is_vsi_valid(hw, vsi_handle)) {
+		nse_err(hw, "[%s] invalid vsi handle", __func__);
+		return NSE_ERR_PARAM;
+	}
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->mac_tbl_lock);
+
+	/* if find existed, update vsi list */
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (!(sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+		if (!ether_addr_equal(addr, sw->mac_table[i].addr))
+			continue;
+
+		if (!(sw->mac_table[i].vsi_list & BIT(hw_vsi_id))) {
+			sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+			sw->mac_table[i].vsi_list |= BIT(hw_vsi_id);
+
+			nse_debug(hw, NSE_DBG_SW,
+				  "Start to update mac filter into legacy switch:");
+			nse_debug(hw, NSE_DBG_SW,
+				  "\t mac addr: " ETHER_ADDR_PRT_FMT "",
+				  ETHER_ADDR_BYTES(addr));
+			nse_debug(hw, NSE_DBG_SW,
+				  "\t mac entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+				  i, sw->mac_table[i].vsi_list, hw_vsi_id);
+			status = nse_legacy_sw_sync_mac_table(hw);
+		} else if (sw->mac_table[i].state & NSE_FLTR_STATE_MODIFIED) {
+			status = nse_legacy_sw_sync_mac_table(hw);
+		} else {
+			status = NSE_ERR_ALREADY_EXISTS;
+		}
+
+		goto unlock;
+	}
+
+	/* not existed, get a new one */
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					       NSE_FLTR_STATE_IN_USE;
+		memcpy(sw->mac_table[i].addr, addr, ETH_ALEN);
+		sw->mac_table[i].vsi_list |= BIT(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			"Start to add a new mac filter into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac addr: " ETHER_ADDR_PRT_FMT "",
+			  ETHER_ADDR_BYTES(addr));
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  i, sw->mac_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_mac_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->mac_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_replay_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	int status = NSE_ERR_MAX_LIMIT;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->mac_tbl_lock);
+
+	/* if find exsited, replay vsi list */
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (!(sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (!ether_addr_equal(addr, sw->mac_table[i].addr))
+			continue;
+
+		sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		sw->mac_table[i].vsi_list |= BIT(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to replay mac fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac addr: " ETHER_ADDR_PRT_FMT "",
+			  ETHER_ADDR_BYTES(addr));
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  i, sw->mac_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_mac_table(hw);
+		goto unlock;
+	}
+
+	/*not exsited, get a new one*/
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					  NSE_FLTR_STATE_IN_USE;
+		memcpy(sw->mac_table[i].addr, addr, ETH_ALEN);
+		sw->mac_table[i].vsi_list |= BIT(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			"Start to replay a new mac fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac addr: " ETHER_ADDR_PRT_FMT "",
+			  ETHER_ADDR_BYTES(addr));
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  i, sw->mac_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_mac_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->mac_tbl_lock);
+	return status;
+}
+
+int
+nse_legacy_sw_remove_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_legacy_mac_fltr old_entry;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->mac_tbl_lock);
+
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (!ether_addr_equal(addr, sw->mac_table[i].addr))
+			continue;
+
+		if (!(sw->mac_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+		/* Found with MAC address and HW VSI ID, sync it. */
+		old_entry = sw->mac_table[i];
+		sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		if (sw->mac_table[i].vsi_list == BIT(hw_vsi_id)) {
+			/* If the MAC address belongs only to this VSI, free it. */
+			sw->mac_table[i].state &= ~NSE_FLTR_STATE_IN_USE;
+			memset(sw->mac_table[i].addr, 0, ETH_ALEN);
+			sw->mac_table[i].vsi_list = 0;
+		} else {
+			sw->mac_table[i].vsi_list &= ~BIT(hw_vsi_id);
+		}
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to remove mac fltr from legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac addr: " ETHER_ADDR_PRT_FMT "",
+			  ETHER_ADDR_BYTES(addr));
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t mac entry idx: %d, vsi_list: 0x%x, removed vsi: %d",
+			  i, sw->mac_table[i].vsi_list, hw_vsi_id);
+
+		status = nse_legacy_sw_sync_mac_table(hw);
+		if (status) {
+			sw->mac_table[i] = old_entry;
+			sw->mac_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		}
+		goto unlock;
+	}
+
+	/* Not found. */
+	status = NSE_ERR_DOES_NOT_EXIST;
+
+unlock:
+	nse_release_lock(&sw->mac_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_sync_vlan_table(struct nse_hw *hw)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_aqc_legacy_fltrs *buf = NULL;
+	struct nse_aqc_legacy_fltr_elem *elem;
+	int status = NSE_SUCCESS;
+	u16 i, buf_size;
+
+	buf_size = nse_struct_size(buf, elem, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(1);
+	elem = buf->elem;
+	elem->fltr_type = cpu_to_le16(NSE_AQC_LEGACY_VLAN_FLTR);
+
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (!(sw->vlan_table[i].state & NSE_FLTR_STATE_MODIFIED))
+			continue;
+
+		u32 vlan_fltr_reg = 0;
+
+		elem->index = cpu_to_le16(i);
+		if (sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE) {
+			vlan_fltr_reg |= NSE_LEGACY_VLAN_FLTR_EN;
+			vlan_fltr_reg |= NSE_LEGACY_VLAN_FLTR_VSI_LIST(sw->vlan_table[i].vsi_list);
+			vlan_fltr_reg |= NSE_LEGACY_VLAN_FLTR_VID(sw->vlan_table[i].vid);
+		} else { /* remove */
+			vlan_fltr_reg &= ~NSE_LEGACY_VLAN_FLTR_EN;
+		}
+
+		elem->content0 = cpu_to_le32(vlan_fltr_reg);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Real to config hw vlan filter, idx = %d, reg = 0x%x",
+			  i, vlan_fltr_reg);
+		status = nse_aq_cfg_legacy_sw_fltr(hw, buf, buf_size,
+						   NSE_AQ_OPC_SET_LEGACY_FILTER);
+		if (status) {
+			nse_err_s(hw, status, "Failed to set vlan filter");
+			break;
+		}
+		sw->vlan_table[i].state &= ~NSE_FLTR_STATE_MODIFIED;
+	}
+
+	rte_free(buf);
+	return status;
+}
+
+static int
+nse_legacy_sw_replay_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	int status = NSE_ERR_MAX_LIMIT;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->vlan_tbl_lock);
+
+	/* If found, replay the VSI list. */
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (!(sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (vid != sw->vlan_table[i].vid)
+			continue;
+
+		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		sw->vlan_table[i].vsi_list |= BIT(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to replay vlan fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t vlan id: %d, vlan entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  vid, i, sw->vlan_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_vlan_table(hw);
+		goto unlock;
+	}
+
+	/* Not found, get a new entry. */
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					   NSE_FLTR_STATE_IN_USE;
+		sw->vlan_table[i].vid = vid;
+		sw->vlan_table[i].vsi_list |= BIT(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to replay a new vlan fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t vlan id: %d, vlan entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  vid, i, sw->vlan_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_vlan_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->vlan_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_remove_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_legacy_vlan_fltr old_entry;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->vlan_tbl_lock);
+
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (vid != sw->vlan_table[i].vid)
+			continue;
+
+		if (!(sw->vlan_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+		/* Found with VLAN ID and HW VSI ID, sync it. */
+		old_entry = sw->vlan_table[i];
+		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		if (sw->vlan_table[i].vsi_list == BIT_ULL(hw_vsi_id)) {
+			/* If the VLAN belongs only to this VSI, free it. */
+			sw->vlan_table[i].state &= ~NSE_FLTR_STATE_IN_USE;
+			sw->vlan_table[i].vid = 0;
+			sw->vlan_table[i].vsi_list = 0;
+		} else {
+			sw->vlan_table[i].vsi_list &= ~BIT_ULL(hw_vsi_id);
+		}
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to remove vlan fltr from legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t vlan id: %d, vlan entry idx: %d, vsi_list: 0x%x, removed vsi: %d",
+			  vid, i, sw->vlan_table[i].vsi_list, hw_vsi_id);
+
+		status = nse_legacy_sw_sync_vlan_table(hw);
+		if (status) {
+			sw->vlan_table[i] = old_entry;
+			sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		}
+		goto unlock;
+	}
+
+	/* Not found. */
+	status = NSE_ERR_DOES_NOT_EXIST;
+
+unlock:
+	nse_release_lock(&sw->vlan_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_sync_ethtype_table(struct nse_hw *hw)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_aqc_legacy_fltrs *buf = NULL;
+	struct nse_aqc_legacy_fltr_elem *elem;
+	int status = NSE_SUCCESS;
+	u16 i, buf_size;
+
+	buf_size = nse_struct_size(buf, elem, 1);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(1);
+	elem = buf->elem;
+	elem->fltr_type = cpu_to_le16(NSE_AQC_LEGACY_ETHTYPE_FLTR);
+
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		struct nse_legacy_ethtype_fltr *etype_fltr = &sw->ethtype_table[i];
+		u32 ethtype_reg0 = 0;
+		u32 ethtype_reg1 = 0;
+
+		if (!(etype_fltr->state & NSE_FLTR_STATE_MODIFIED))
+			continue;
+
+		elem->index = cpu_to_le16(i);
+		if (etype_fltr->state & NSE_FLTR_STATE_IN_USE) {
+			ethtype_reg0 |= NSE_LEGACY_ETYPE_FLTR_EN;
+			ethtype_reg0 |= NSE_LEGACY_ETYPE_FLTR_ETYPE(etype_fltr->ethtype);
+			ethtype_reg1 |= NSE_LEGACY_ETYPE_FLTR_VSI_LIST(etype_fltr->vsi_list);
+		} else { /* remove */
+			ethtype_reg0 &= ~NSE_LEGACY_ETYPE_FLTR_EN;
+		}
+
+		elem->content0 = cpu_to_le32(ethtype_reg0);
+		elem->content1 = cpu_to_le32(ethtype_reg1);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Real to config hw ethtype filter, idx = %d, reg0 = 0x%x, reg1 = 0x%x",
+			  i, ethtype_reg0, ethtype_reg1);
+		status = nse_aq_cfg_legacy_sw_fltr(hw, buf, buf_size,
+						   NSE_AQ_OPC_SET_LEGACY_FILTER);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Failed to set ethtype filter");
+			goto out;
+		}
+		etype_fltr->state &= ~NSE_FLTR_STATE_MODIFIED;
+	}
+
+out:
+	rte_free(buf);
+	return status;
+}
+
+int
+nse_legacy_sw_add_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = NULL;
+	int status = NSE_ERR_MAX_LIMIT;
+	u16 hw_vsi_id;
+	u32 i;
+
+	if (!hw || !hw->legacy_switch)
+		return NSE_ERR_BAD_PTR;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	sw = hw->legacy_switch;
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+	nse_acquire_lock(&sw->ethtype_tbl_lock);
+
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (!(sw->ethtype_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (ethtype != sw->ethtype_table[i].ethtype)
+			continue;
+
+		if (sw->ethtype_table[i].vsi_list & BIT(hw_vsi_id)) {
+			if (sw->ethtype_table[i].state & NSE_FLTR_STATE_MODIFIED)
+				status = nse_legacy_sw_sync_ethtype_table(hw);
+			else
+				status = NSE_ERR_ALREADY_EXISTS;
+			goto unlock;
+		}
+
+		sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		sw->ethtype_table[i].vsi_list |= BIT(hw_vsi_id);
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to update ethtype fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t etype: 0x%x, etype entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  ethtype, i, sw->ethtype_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_ethtype_table(hw);
+		goto unlock;
+	}
+
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (sw->ethtype_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					   NSE_FLTR_STATE_IN_USE;
+		sw->ethtype_table[i].ethtype = ethtype;
+		sw->ethtype_table[i].vsi_list |= BIT(hw_vsi_id);
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to add a new ethtype fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t etype: 0x%x, etype entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  ethtype, i, sw->ethtype_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_ethtype_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->ethtype_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_replay_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	int status = NSE_ERR_MAX_LIMIT;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->ethtype_tbl_lock);
+
+	/* If found, replay the VSI list. */
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (!(sw->ethtype_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (ethtype != sw->ethtype_table[i].ethtype)
+			continue;
+
+		sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		sw->ethtype_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to replay ethtype fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t etype: 0x%x, etype entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  ethtype, i, sw->ethtype_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_ethtype_table(hw);
+		goto unlock;
+	}
+
+	/* Not found, get a new entry. */
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (sw->ethtype_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					      NSE_FLTR_STATE_IN_USE;
+		sw->ethtype_table[i].ethtype = ethtype;
+		sw->ethtype_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to replay a new ethtype fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t etype: 0x%x, etype entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  ethtype, i, sw->ethtype_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_ethtype_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->ethtype_tbl_lock);
+	return status;
+}
+
+int
+nse_legacy_sw_remove_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle)
+{
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct nse_legacy_ethtype_fltr old_entry;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+	u32 i;
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->ethtype_tbl_lock);
+
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (ethtype != sw->ethtype_table[i].ethtype)
+			continue;
+
+		if (!(sw->ethtype_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+		/*found with ethtype and hw vsi id, should sync it*/
+		old_entry = sw->ethtype_table[i];
+		sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		if (sw->ethtype_table[i].vsi_list == BIT(hw_vsi_id)) {
+			/*if ethtype is only belong to current vsi, free it*/
+			sw->ethtype_table[i].state &= ~NSE_FLTR_STATE_IN_USE;
+			sw->ethtype_table[i].ethtype = 0;
+			sw->ethtype_table[i].vsi_list = 0;
+		} else {
+			sw->ethtype_table[i].vsi_list &= ~BIT(hw_vsi_id);
+		}
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to remove ethtype fltr from legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t etype: 0x%x, etype entry idx: %d, vsi_list: 0x%x, removed vsi: %d",
+			  ethtype, i, sw->ethtype_table[i].vsi_list, hw_vsi_id);
+		status = nse_legacy_sw_sync_ethtype_table(hw);
+		if (status) {
+			sw->ethtype_table[i] = old_entry;
+			sw->ethtype_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+		}
+		goto unlock;
+	}
+
+	/*not found*/
+	status = NSE_ERR_DOES_NOT_EXIST;
+
+unlock:
+	nse_release_lock(&sw->ethtype_tbl_lock);
+	return status;
+}
+
+static int
+nse_legacy_sw_get_mac_list_by_vsi(struct nse_legacy_switch *sw,
+				  u16 hw_vsi_id,
+				  struct list_head *remove_list)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	u32 i;
+
+	for (i = 0; i < sw->num_mac_entries; i++) {
+		if (!(sw->mac_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (!(sw->mac_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+		list_itr = rte_zmalloc(NULL, sizeof(*list_itr), 0);
+		if (!list_itr) {
+			list_for_each_entry_safe(list_itr, tmp, remove_list,
+						 list_entry) {
+				list_del(&list_itr->list_entry);
+				rte_free(list_itr);
+			}
+			return NSE_ERR_NOMEM;
+		}
+		memcpy(list_itr->fltr_info.mac_addr,
+			sw->mac_table[i].addr, ETH_ALEN);
+		list_add_tail(&list_itr->list_entry, remove_list);
+	}
+
+	return NSE_SUCCESS;
+}
+
+static int
+nse_legacy_sw_get_vlan_list_by_vsi(struct nse_legacy_switch *sw,
+				   u16 hw_vsi_id,
+				   struct list_head *remove_list)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	u32 i;
+
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (!(sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (!(sw->vlan_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+		list_itr = rte_zmalloc(NULL, sizeof(*list_itr), 0);
+		if (!list_itr) {
+			list_for_each_entry_safe(list_itr, tmp, remove_list,
+						 list_entry) {
+				list_del(&list_itr->list_entry);
+				rte_free(list_itr);
+			}
+			return NSE_ERR_NOMEM;
+		}
+		list_itr->fltr_info.vlan_id = sw->vlan_table[i].vid;
+		list_add_tail(&list_itr->list_entry, remove_list);
+	}
+
+	return NSE_SUCCESS;
+}
+
+static int
+nse_legacy_sw_get_ethtype_list_by_vsi(struct nse_legacy_switch *sw,
+				      u16 hw_vsi_id,
+				      struct list_head *remove_list)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	u32 i;
+
+	for (i = 0; i < sw->num_ethtype_entries; i++) {
+		if (!(sw->ethtype_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (!(sw->ethtype_table[i].vsi_list & BIT(hw_vsi_id)))
+			continue;
+
+
+		list_itr = rte_zmalloc(NULL, sizeof(*list_itr), 0);
+		if (!list_itr) {
+			list_for_each_entry_safe(list_itr, tmp, remove_list,
+						 list_entry) {
+				list_del(&list_itr->list_entry);
+				rte_free(list_itr);
+			}
+			return NSE_ERR_NOMEM;
+		}
+		list_itr->fltr_info.ethtype = sw->ethtype_table[i].ethtype;
+		list_add_tail(&list_itr->list_entry, remove_list);
+	}
+
+	return NSE_SUCCESS;
+}
+
+static int
+nse_legacy_sw_replay_rm_vsi_mac_fltr(struct nse_hw *hw,
+				     u16 vsi_handle, bool is_replay)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct list_head temp_list;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+
+	init_list_head(&temp_list);
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+	nse_acquire_lock(&sw->mac_tbl_lock);
+	status = nse_legacy_sw_get_mac_list_by_vsi(sw, hw_vsi_id, &temp_list);
+	nse_release_lock(&sw->mac_tbl_lock);
+	if (status) {
+		nse_err(hw, "[%s] Failed to get mac list by vsi(%d)",
+			__func__, hw_vsi_id);
+		return status;
+	}
+
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		u8 *addr = list_itr->fltr_info.mac_addr;
+
+		if (is_zero_ether_addr(addr)) {
+			nse_err(hw, "[%s] mac address is zero", __func__);
+			status = NSE_ERR_PARAM;
+			goto out;
+		}
+
+		if (is_replay) {
+			status = nse_legacy_sw_replay_mac(hw,
+							  list_itr->fltr_info.mac_addr,
+							  vsi_handle);
+			if (status) {
+				nse_err(hw,
+					"[%s] Failed to replay mac addr(%pM) by vsi(%d)",
+					__func__, list_itr->fltr_info.mac_addr, hw_vsi_id);
+				goto out;
+			}
+		} else {
+			status = nse_legacy_sw_remove_mac(hw,
+							  list_itr->fltr_info.mac_addr,
+							  vsi_handle);
+			if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+				nse_err(hw,
+					"[%s] Failed to remove mac addr(%pM) by vsi(%d)",
+					__func__, list_itr->fltr_info.mac_addr, hw_vsi_id);
+			}
+		}
+	}
+out:
+	/* memory of temp list need be freed always */
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		list_del(&list_itr->list_entry);
+		rte_free(list_itr);
+	}
+
+	return status;
+}
+
+static int
+nse_legacy_sw_replay_rm_vsi_vlan_fltr(struct nse_hw *hw,
+				      u16 vsi_handle, bool is_replay)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct list_head temp_list;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+
+	init_list_head(&temp_list);
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+	nse_acquire_lock(&sw->vlan_tbl_lock);
+	status = nse_legacy_sw_get_vlan_list_by_vsi(sw, hw_vsi_id, &temp_list);
+	nse_release_lock(&sw->vlan_tbl_lock);
+	if (status) {
+		nse_err(hw,
+			"[%s] Failed to get vlan list by vsi(%d)",
+			__func__, hw_vsi_id);
+		return status;
+	}
+
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		if (is_replay) {
+			status = nse_legacy_sw_replay_vlan(hw,
+							   list_itr->fltr_info.vlan_id,
+							   vsi_handle);
+			if (status) {
+				nse_err(hw,
+					"[%s] Failed to replay vlan(id=%d) by vsi(%d)",
+					__func__, list_itr->fltr_info.vlan_id, hw_vsi_id);
+				goto out;
+			}
+		} else {
+			status = nse_legacy_sw_remove_vlan(hw,
+							   list_itr->fltr_info.vlan_id,
+							   vsi_handle);
+			if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+				nse_err(hw,
+					"[%s] Failed to remove vlan(id=%d) by vsi(%d)",
+					__func__, list_itr->fltr_info.vlan_id, hw_vsi_id);
+			}
+		}
+	}
+out:
+	/* memory of temp list need be freed always */
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		list_del(&list_itr->list_entry);
+		rte_free(list_itr);
+	}
+	return status;
+}
+
+static int
+nse_legacy_sw_replay_rm_vsi_ethtype_fltr(struct nse_hw *hw,
+					 u16 vsi_handle, bool is_replay)
+{
+	struct nse_legacy_sw_fltr_list_entry *tmp, *list_itr;
+	struct nse_legacy_switch *sw = hw->legacy_switch;
+	struct list_head temp_list;
+	int status = NSE_SUCCESS;
+	u16 hw_vsi_id;
+
+	init_list_head(&temp_list);
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+	nse_acquire_lock(&sw->ethtype_tbl_lock);
+	status = nse_legacy_sw_get_ethtype_list_by_vsi(sw, hw_vsi_id, &temp_list);
+	nse_release_lock(&sw->ethtype_tbl_lock);
+	if (status) {
+		nse_err(hw, "[%s] Failed to get ethtype list by vsi(%d)",
+			__func__, hw_vsi_id);
+		return status;
+	}
+
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		if (is_replay) {
+			status = nse_legacy_sw_replay_ethtype(hw,
+							      list_itr->fltr_info.ethtype,
+							      vsi_handle);
+			if (status) {
+				nse_err(hw,
+					"[%s] Failed to replay ethtype(0x%x) by vsi(%d)",
+					__func__, list_itr->fltr_info.ethtype, hw_vsi_id);
+				goto out;
+			}
+		} else {
+			status = nse_legacy_sw_remove_ethtype(hw,
+							      list_itr->fltr_info.ethtype,
+							      vsi_handle);
+			if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+				nse_err(hw,
+					"[%s] Failed to remove ethtype(0x%x) by vsi(%d)",
+					__func__, list_itr->fltr_info.ethtype, hw_vsi_id);
+			}
+		}
+	}
+out:
+	/* Always free the temporary filter list. */
+	list_for_each_entry_safe(list_itr, tmp, &temp_list, list_entry) {
+		list_del(&list_itr->list_entry);
+		rte_free(list_itr);
+	}
+
+	return status;
+}
+
+void
+nse_legacy_sw_remove_vsi_fltr(struct nse_hw *hw, u16 vsi_handle)
+{
+	if (!hw || !hw->legacy_switch)
+		return;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle)) {
+		nse_err(hw, "[%s] invalid vsi handle", __func__);
+		return;
+	}
+
+	nse_legacy_sw_replay_rm_vsi_mac_fltr(hw, vsi_handle, false);
+	nse_legacy_sw_replay_rm_vsi_vlan_fltr(hw, vsi_handle, false);
+	nse_legacy_sw_replay_rm_vsi_ethtype_fltr(hw, vsi_handle, false);
+}
diff --git a/drivers/net/nse/nse_switch_legacy.h b/drivers/net/nse/nse_switch_legacy.h
new file mode 100644
index 0000000000..11b5b7ce8b
--- /dev/null
+++ b/drivers/net/nse/nse_switch_legacy.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_SWITCH_LEGACY_H_
+#define _NSE_SWITCH_LEGACY_H_
+
+#define NSE_FLTR_STATE_MODIFIED        0x1
+#define NSE_FLTR_STATE_IN_USE          0x2
+
+struct nse_legacy_sw_fltr_info {
+	union {
+		struct {
+			u8 mac_addr[ETH_ALEN];
+		};
+		struct {
+			u16 vlan_id;
+		};
+		struct {
+			u16 ethtype;
+		};
+	};
+};
+
+struct nse_legacy_sw_fltr_list_entry {
+	struct list_head list_entry;
+	struct nse_legacy_sw_fltr_info fltr_info;
+};
+
+int
+nse_legacy_sw_add_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle);
+int
+nse_legacy_sw_remove_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle);
+int
+nse_legacy_sw_add_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle);
+int
+nse_legacy_sw_remove_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle);
+void
+nse_legacy_sw_remove_vsi_fltr(struct nse_hw *hw, u16 vsi_handle);
+
+#endif /* _NSE_SWITCH_LEGACY_H_ */
-- 
2.51.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6652606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:58 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1F328402F0;
	Thu, 24 Dec 2026 03:55:11 +0100 (CET)
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
 by mails.dpdk.org (Postfix) with ESMTPS id 9C3DF40264
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:06 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080901t3b24990a
X-QQ-Originating-IP: iURFndMRaGXVB4BcC8Jfti+B9aCTJSNFY+wblVbnimc=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6321359206210042002
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 09/29] net/nse: add switch filter management
Date: Thu, 24 Dec 2026 10:54:12 +0800
Message-Id: <20261224025432.17972-10-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NPa98HB0c72NFQTqpAYGkimn8kwUHw23ACTKb0foe27y7nHlk2Jmlw86
 NZHXG8XeHdPwRk9SxjYNs59AnLw5WyMugj+B1aPOs/nIVs2cTv9TL3tFHtKQV8btbMmnziW
 BnXHvKOmJldObyY4KeoUaEO+yWr4Us9HpLJts3MILpsazqNtm42zXQN3i5V0HBF7Tf+x4se
 rRrQr+VtpbHygTwwqm9UtX6pnFFZg9NeGhLF9vfLIx3WTT9BRS0qjP8oL9HjP+35IvY/6kx
 3ymxSqSTF1/ktkeXcynbg8xtEbd/12hibeUtd8+bfUiibXgRMuuEXATJ+pCJU+ej+QIDMvg
 ieQimNJwWDXVo7sdgvuvPYK3FU6dHy8prHhC4yLapXW/whV8fO5VVa81Sn5N1JvV4q7YiRU
 ati+0JqYa7+PGojvQUZABag4W5cGSIJmJ3zBlCqeqmGHSueOE1TybZrs21c5J5jVcL1sMer
 Kn5QCIG4BrOj2zE/w+wTmddIfF+J0ICEj8IsRh2qjeHHGmnD3TqNnaiCv0E5zwNNoSpGR+V
 dKE48bGmxtjYU3n30yJgLVLXFuBqgGNKw/xMXKLvYQPZs0gZfLVJFHoFwecu5wRcoWryJ4L
 0qlDE/vVVJtrqDpgMrJfkwoCw5fpMVSSHE72+GM+nDr3SSYR6nf9iQcQQleVbcz7rCis31C
 oBqnyDvuvruFF92+EiPhoswxDKHljAgOoDjndmelWlFB0XJaOs+Ctv2Y1q6PzZ5owUgDHgX
 BEo8aSw+9qKopftasiopNbqPyKl1eYoBLmimb90zhlKo0LLa+3Mbi+uUuLkI1mHqHeSMhQp
 WyptF08MOYC5CPYjEKoBGocDqiijLlG9DM5Hhxihfrr799fSXDNbbiEOz9e7I0QaRcVhIUT
 p0BNNYDgaOs+34+G4nAI9Js9osf4w4A83ovXoX6Ib0LPblWkImhjzNyE1VFjqriaJaY/Y9d
 Lf0c4vapmeKHchGUvSfH0UQ45avwdQXQq69zWzYSKEMaFyBoE5+wiQ+o2KMhYdLJLsBYVlS
 Z3J85FZvMLWQtEjHO/HiGTcV9QuiN0DpdytjSiT8aAPj3FkS+CYr7mSBt3AsmQODuy65NkC
 A==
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

Add the switch layer that steers traffic between the PF, its VFs and the
LAN port.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/meson.build  |   1 +
 drivers/net/nse/nse_adminq.h |  54 ++++++
 drivers/net/nse/nse_common.c |  27 ++-
 drivers/net/nse/nse_list.h   |  59 +++++++
 drivers/net/nse/nse_osdep.h  |   3 +
 drivers/net/nse/nse_switch.c | 315 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_switch.h | 122 ++++++++++++++
 drivers/net/nse/nse_type.h   |  65 ++++++++
 8 files changed, 643 insertions(+), 3 deletions(-)
 create mode 100644 drivers/net/nse/nse_list.h
 create mode 100644 drivers/net/nse/nse_switch.c
 create mode 100644 drivers/net/nse/nse_switch.h

diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 477eff6eab..8ed33b73db 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -10,6 +10,7 @@ sources = files(
         'nse_hw_conf.c',
         'nse_fw_conf.c',
         'nse_lmac_phy.c',
+        'nse_switch.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index aabc26f060..8495c9582e 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -221,6 +221,57 @@ enum nse_aqc_psr_ctrl_type {
 	NSE_AQC_PSR_CTRL_TYPE_MAX,
 };
 
+struct __rte_packed_begin nse_aqc_get_sw_cfg_resp_elem {
+	/* VSI/Port Number */
+	__le16 vsi_port_num;
+	/* SWID VSI/Port belongs to */
+	__le16 swid;
+	/* Bit 14..0 : PF/VF number VSI belongs to
+	 * Bit 15 : VF indication bit
+	 */
+	__le16 pf_vf_num;
+} __rte_packed_end;
+
+#define NSE_AQC_GET_SW_CFG_VSI_PORT_NUM(v)	NSE_G((v), 0x3FF, 0)
+#define NSE_AQC_GET_SW_CFG_TYPE(v)		NSE_G((v), 0x3, 14)
+#define NSE_AQC_GET_SW_CFG_PHYS_PORT		0
+#define NSE_AQC_GET_SW_CFG_VIRT_PORT		1
+#define NSE_AQC_GET_SW_CFG_VSI			2
+#define NSE_AQC_GET_SW_CFG_FUNC_NUM(v)		NSE_G((v), 0x7FFF, 0)
+#define NSE_AQC_GET_SW_CFG_IS_VF		BIT(15)
+
+/* struct for cmd: NSE_AQ_OPC_GET_SW_CFG */
+struct __rte_packed_begin nse_aqc_get_sw_cfg {
+	/* element number in buf, 0 means get all */
+	__le16 count;
+	/* request: it is the start element id to get
+	 * response: if there are element left, it is the next element id
+	 * if there is no element left, it is set to zero by FW
+	 */
+	__le16 start_id;
+	struct nse_aqc_get_sw_cfg_resp_elem elems[0];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_sw_feature_elem {
+	__le16 feature; /* feature type */
+	__le16 param;  /* feature parameter, per feature type */
+} __rte_packed_end;
+
+#define NSE_AQC_FEATURE_TYPE_SW_MODE	0
+#define NSE_AQC_FEATURE_TYPE_GOTO	1
+#define NSE_AQC_FEATURE_TYPE_AU_DUP	2
+#define NSE_AQC_SW_MODE_LEGACY		0
+#define NSE_AQC_SW_MODE_SWITCHDEV	1
+#define NSE_AQC_GOTO_DISABLE		0
+#define NSE_AQC_GOTO_ENABLE		1
+
+/* struct for cmd: NSE_AQ_OPC_SET_FEATURE */
+struct __rte_packed_begin nse_aqc_sw_feature {
+	__le16 count; /* element number in one buf */
+	__le16 rsvd;
+	struct nse_aqc_sw_feature_elem elem[0];
+} __rte_packed_end;
+
 struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg_type1 {
 	nse_aqc_generic_common_hdr_t hdr;
 	u8 rw;
@@ -339,8 +390,11 @@ enum nse_adminq_opc_category_misc_subcodes {
 };
 
 enum nse_adminq_opc_category_switch_subcodes {
+	NSE_AQ_OPC_GET_SW_CFG			= 0x0,
 	NSE_AQ_OPC_CLEAR_PF_CFG			= 0x5,
 	NSE_AQ_OPC_GET_COUNTER			= 0x24,
+	NSE_AQ_OPC_SET_FEATURE			= 0x31,
+	NSE_AQ_OPC_GET_FEATURE			= 0x32,
 	NSE_AQ_OPC_CATEGORY_SWITCH_MAX,
 };
 
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 648aab6e5b..c612112e8e 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -12,6 +12,7 @@
 #include "nse_fwmng.h"
 #include "nse_common.h"
 #include "nse_ethdev.h"
+#include "nse_switch.h"
 
 static int nse_set_mac_type(struct nse_hw *hw)
 {
@@ -561,17 +562,33 @@ int nse_init_hw(struct nse_hw *hw)
 	/* set the back pointer to HW */
 	hw->port_info->hw = hw;
 
+	status = nse_get_initial_sw_cfg(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to get initial sw cfg");
+		goto err_free_port_info;
+	}
+
+	hw->evb_veb = true;
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_ONLY_VEPA))
+		hw->evb_veb = false;
+
+	status = nse_init_sw_fltr_mgmt(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init sw fltr mgmt");
+		goto err_free_port_info;
+	}
+
 	status = nse_lmac_phy_init_early(hw);
 	if (status) {
 		nse_err_s(hw, status, "FAIL to init lmac phy");
-		goto err_free_port_info;
+		goto err_clean_fltr_mgmt;
 	}
 
 	/* Get MAC information */
 	status = nse_manage_mac_read(hw, factory_addr);
 	if (status) {
 		nse_err_s(hw, status, "FAIL to read manage MAC");
-		goto err_free_port_info;
+		goto err_clean_fltr_mgmt;
 	}
 
 	if (rte_is_valid_assigned_ether_addr((struct rte_ether_addr *)factory_addr) &&
@@ -595,12 +612,14 @@ int nse_init_hw(struct nse_hw *hw)
 		if (status) {
 			nse_err_s(hw, status,
 				  "FAIL to write manage MAC to set LAN/WoL address");
-			goto err_free_port_info;
+			goto err_clean_fltr_mgmt;
 		}
 	}
 
 	return NSE_SUCCESS;
 
+err_clean_fltr_mgmt:
+	nse_cleanup_sw_fltr_mgmt(hw);
 err_free_port_info:
 	if (hw->port_info)
 		rte_free(hw->port_info);
@@ -612,6 +631,8 @@ int nse_init_hw(struct nse_hw *hw)
 
 void nse_deinit_hw(struct nse_hw *hw)
 {
+	nse_cleanup_sw_fltr_mgmt(hw);
+
 	if (hw->port_info) {
 		rte_free(hw->port_info);
 		hw->port_info = NULL;
diff --git a/drivers/net/nse/nse_list.h b/drivers/net/nse/nse_list.h
new file mode 100644
index 0000000000..9db27937a1
--- /dev/null
+++ b/drivers/net/nse/nse_list.h
@@ -0,0 +1,59 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_LIST_H
+#define _NSE_LIST_H
+
+#define LIST_POISON1  ((void *)0x100)
+#define LIST_POISON2  ((void *)0x122)
+
+struct list_head {
+	struct list_head *next, *prev;
+};
+
+static inline void init_list_head(struct list_head *list)
+{
+	list->next = list;
+	list->prev = list;
+}
+
+static inline void __list_del(struct list_head *prev, struct list_head *next)
+{
+	next->prev = prev;
+	prev->next = next;
+}
+
+static inline void __list_del_entry(struct list_head *entry)
+{
+	__list_del(entry->prev, entry->next);
+}
+
+static inline void list_del(struct list_head *entry)
+{
+	__list_del_entry(entry);
+	entry->next = LIST_POISON1;
+	entry->prev = LIST_POISON2;
+}
+
+#define list_entry(ptr, type, member) \
+	container_of(ptr, type, member)
+
+#define list_first_entry(ptr, type, member) \
+	list_entry((ptr)->next, type, member)
+
+#define list_last_entry(ptr, type, member) \
+	list_entry((ptr)->prev, type, member)
+
+#define list_next_entry(pos, member) \
+	list_entry((pos)->member.next, typeof(*(pos)), member)
+
+#define list_entry_is_head(pos, head, member)				\
+	(&pos->member == (head))
+
+#define list_for_each_entry_safe(pos, n, head, member)			\
+	for (pos = list_first_entry(head, typeof(*pos), member),	\
+		n = list_next_entry(pos, member);			\
+	     !list_entry_is_head(pos, head, member);			\
+	     pos = n, n = list_next_entry(n, member))
+
+#endif /* _NSE_LIST_H */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 400dd81fed..2faf0316fb 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -105,4 +105,7 @@ struct nse_lock {
 
 #define nse_calloc(a, b)        rte_calloc(NULL, a, b, 0)
 
+#define nse_struct_size(ptr, field, num) \
+	(sizeof(*(ptr)) + sizeof(*(ptr)->field) * (num))
+
 #endif /* _NSE_OSDEP_H_ */
diff --git a/drivers/net/nse/nse_switch.c b/drivers/net/nse/nse_switch.c
new file mode 100644
index 0000000000..b1cda82935
--- /dev/null
+++ b/drivers/net/nse/nse_switch.c
@@ -0,0 +1,315 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_type.h"
+#include "nse_logs.h"
+#include "nse_switch.h"
+#include "nse_common.h"
+
+static int nse_aq_get_sw_cfg(struct nse_hw *hw, void *buf, u16 buf_size)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_GET_SW_CFG);
+
+	return nse_aq_send_cmd(hw, &desc, buf, buf_size);
+}
+
+static void
+nse_init_port_info(struct nse_port_info *pi, u16 vsi_port_num, u8 type,
+		   u16 swid, u16 pf_vf_num, bool is_vf)
+{
+	u8 lport_mask = 0xFF;
+
+	if (type != NSE_AQC_GET_SW_CFG_PHYS_PORT) {
+		nse_err(pi->hw, "incorrect VSI/port type received");
+		return;
+	}
+
+	pi->lport = vsi_port_num & lport_mask;
+	pi->sw_id = swid;
+	pi->pf_vf_num = pf_vf_num;
+	pi->is_vf = is_vf;
+}
+
+static int nse_get_initial_sw_cfg_flex(struct nse_hw *hw)
+{
+	struct nse_aqc_get_sw_cfg_resp_elem *ele;
+	struct nse_aqc_get_sw_cfg *buf = NULL;
+	u16 num_elems, max_num_elems, i;
+	u8 num_total_ports = 1, j = 0;
+	int status;
+
+	buf = rte_zmalloc(NULL, NSE_AQ_MAX_BUF_LEN, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	/* set count&start_id to 0, means read all from element 0*/
+	buf->count = cpu_to_le16(0);
+	buf->start_id = cpu_to_le16(0);
+	status = nse_aq_get_sw_cfg(hw, buf, NSE_AQ_MAX_BUF_LEN);
+	if (status)
+		goto out;
+
+	num_elems = le16_to_cpu(buf->count);
+	max_num_elems = (NSE_AQ_MAX_BUF_LEN - sizeof(buf->count)) /
+			sizeof(struct nse_aqc_get_sw_cfg_resp_elem);
+	if (num_elems > max_num_elems) {
+		nse_err(hw, "invalid switch cfg elements, num_elems is 0x%x", num_elems);
+		status = NSE_ERR_INVAL_SIZE;
+		goto out;
+	}
+
+	ele = buf->elems;
+	for (i = 0; i < num_elems; i++, ele++) {
+		u16 pf_vf_num, swid, vsi_port_num;
+		bool is_vf = false;
+		u8 res_type;
+
+		vsi_port_num = NSE_AQC_GET_SW_CFG_VSI_PORT_NUM(le16_to_cpu(ele->vsi_port_num));
+		pf_vf_num = NSE_AQC_GET_SW_CFG_FUNC_NUM(le16_to_cpu(ele->pf_vf_num));
+		swid = le16_to_cpu(ele->swid);
+
+		if (le16_to_cpu(ele->pf_vf_num) & NSE_AQC_GET_SW_CFG_IS_VF)
+			is_vf = true;
+
+		res_type = NSE_AQC_GET_SW_CFG_TYPE(le16_to_cpu(ele->vsi_port_num));
+		switch (res_type) {
+		case NSE_AQC_GET_SW_CFG_PHYS_PORT:
+		case NSE_AQC_GET_SW_CFG_VIRT_PORT:
+			if (j == num_total_ports) {
+				nse_err(hw, "more ports than expected");
+				status = NSE_ERR_INVAL_SIZE;
+				goto out;
+			}
+			nse_init_port_info(hw->port_info, vsi_port_num,
+					   res_type, swid, pf_vf_num,
+					   is_vf);
+			j++;
+			break;
+		default:
+			break;
+		}
+	}
+
+out:
+	rte_free(buf);
+	return status;
+}
+
+int nse_get_initial_sw_cfg(struct nse_hw *hw)
+{
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return NSE_SUCCESS;
+
+	return nse_get_initial_sw_cfg_flex(hw);
+}
+
+/**
+ * nse_aq_sw_feature - set/get switch feature
+ * @hw: pointer to the HW struct
+ * @buf: pointer to the result buffer
+ * @buf_size: length of the buffer available for response
+ * @opc: lut nodes population command type - pass in the command opcode
+ *
+ */
+static int nse_aq_sw_feature(struct nse_hw *hw, void *buf, u16 buf_size,
+			     enum nse_adminq_opc_category_switch_subcodes opc)
+{
+	struct nse_aq_desc desc;
+
+	if (opc != NSE_AQ_OPC_SET_FEATURE &&
+	    opc != NSE_AQ_OPC_GET_FEATURE)
+		return NSE_ERR_PARAM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, opc);
+
+	return nse_aq_send_cmd(hw, &desc, buf, buf_size);
+}
+
+/**
+ * nse_sw_set_mode - set switch mode.
+ * @hw: pointer to the hardware structure
+ * @mode: switch mode
+ */
+static int nse_sw_set_mode(struct nse_hw *hw, enum nse_sw_mode mode)
+{
+	struct nse_aqc_sw_feature_elem *elem = NULL;
+	struct nse_aqc_sw_feature *buf = NULL;
+	int status = NSE_SUCCESS;
+	u16 buf_size, count = 3;
+
+	nse_debug(hw, NSE_DBG_SW, "[%s]sw_mode=%d", __func__, mode);
+
+	buf_size = nse_struct_size(buf, elem, count);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	buf->count = cpu_to_le16(count);
+	elem = buf->elem;
+	elem[0].feature = cpu_to_le16(NSE_AQC_FEATURE_TYPE_SW_MODE);
+	elem[0].param = cpu_to_le16(mode);
+
+	if (mode == NSE_SW_MODE_SWITCHDEV) {
+		elem[1].feature = cpu_to_le16(NSE_AQC_FEATURE_TYPE_GOTO);
+		elem[1].param = cpu_to_le16(NSE_AQC_GOTO_ENABLE);
+		elem[2].feature = cpu_to_le16(NSE_AQC_FEATURE_TYPE_AU_DUP);
+		elem[2].param = cpu_to_le16(NSE_MAX_FLOW_ENCAP_CNT);
+	} else {
+		elem[1].feature = cpu_to_le16(NSE_AQC_FEATURE_TYPE_GOTO);
+		elem[1].param = cpu_to_le16(NSE_AQC_GOTO_DISABLE);
+		elem[2].feature = cpu_to_le16(NSE_AQC_FEATURE_TYPE_AU_DUP);
+		elem[2].param = cpu_to_le16(0);
+	}
+
+	status = nse_aq_sw_feature(hw, buf, buf_size, NSE_AQ_OPC_SET_FEATURE);
+	if (status)
+		nse_err_s(hw, status, "[%s, %d]Failed to aqc set sw mode",
+			  __func__, __LINE__);
+
+	if (buf)
+		rte_free(buf);
+
+	return status;
+}
+
+/**
+ * nse_init_def_lut - initialize the software book keeping tables
+ * @lut_list: pointer to sw recipe list
+ */
+static int nse_init_def_lut(struct nse_lut_info **lut_list)
+{
+	struct nse_lut_info *luts;
+	u16 i;
+
+	luts = rte_calloc(NULL, NSE_MAX_NUM_LUTS, sizeof(struct nse_lut_info), 0);
+
+	if (!luts)
+		return NSE_ERR_NOMEM;
+
+	for (i = 0; i < NSE_MAX_NUM_LUTS; i++) {
+		luts[i].lut_id = i;
+		init_list_head(&luts[i].filt_rules);
+		init_list_head(&luts[i].filt_replay_rules);
+		nse_init_lock(&luts[i].filt_rule_lock);
+	}
+
+	*lut_list = luts;
+
+	return NSE_SUCCESS;
+}
+
+static int nse_init_sw_fltr_mgmt_flex(struct nse_hw *hw)
+{
+	struct nse_switch_info *sw;
+	int status;
+
+	nse_sw_set_mode(hw, NSE_SW_MODE_LEGACY);
+
+	hw->switch_info = rte_zmalloc(NULL, sizeof(*hw->switch_info), 0);
+	sw = hw->switch_info;
+	if (!sw)
+		return NSE_ERR_NOMEM;
+
+	sw->hw = hw;
+
+	init_list_head(&sw->vsi_list_map_head);
+	nse_init_lock(&sw->vsi_list_lock);
+
+	status = nse_init_def_lut(&hw->switch_info->lut_list);
+	if (status) {
+		rte_free(hw->switch_info);
+		return status;
+	}
+
+	return NSE_SUCCESS;
+}
+
+static int nse_init_sw_fltr_mgmt_legacy(struct nse_hw *hw)
+{
+	struct nse_legacy_switch *legacy_sw;
+
+	hw->legacy_switch = rte_zmalloc(NULL, sizeof(*hw->legacy_switch), 0);
+	legacy_sw = hw->legacy_switch;
+	if (!legacy_sw)
+		return NSE_ERR_NOMEM;
+
+	legacy_sw->hw = hw;
+
+	nse_init_lock(&legacy_sw->mac_tbl_lock);
+	legacy_sw->num_mac_entries = NSE_LEGACY_MAC_TALBE_ENTRY_NUM;
+	nse_init_lock(&legacy_sw->vlan_tbl_lock);
+	legacy_sw->num_vlan_entries = NSE_LEGACY_VLAN_TALBE_ENTRY_NUM;
+	nse_init_lock(&legacy_sw->ethtype_tbl_lock);
+	legacy_sw->num_ethtype_entries = NSE_LEGACY_ETHTYPE_TALBE_ENTRY_NUM;
+
+	return NSE_SUCCESS;
+}
+
+int nse_init_sw_fltr_mgmt(struct nse_hw *hw)
+{
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_init_sw_fltr_mgmt_flex(hw);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_init_sw_fltr_mgmt_legacy(hw);
+
+	return NSE_SUCCESS;
+}
+
+static void nse_cleanup_sw_fltr_mgmt_flex(struct nse_hw *hw)
+{
+	struct nse_vsi_list_map_info *v_pos_map, *v_tmp_map;
+	struct nse_switch_info *sw;
+	struct nse_lut_info *luts;
+	u16 i;
+
+	sw = hw->switch_info;
+	if (!sw)
+		return;
+
+	/* release glabol vsi map memory */
+	list_for_each_entry_safe(v_pos_map, v_tmp_map, &sw->vsi_list_map_head,
+				 list_entry) {
+		list_del(&v_pos_map->list_entry);
+		rte_free(v_pos_map);
+	}
+
+	luts = sw->lut_list;
+	for (i = 0; i < NSE_MAX_NUM_LUTS; i++) {
+		struct nse_fltr_mgmt_list_entry *lst_itr, *tmp_entry;
+
+		luts[i].lut_id = i;
+
+		/* release legacy filter entries one by one*/
+		list_for_each_entry_safe(lst_itr, tmp_entry,
+					 &luts[i].filt_rules,
+					 list_entry) {
+			list_del(&lst_itr->list_entry);
+			rte_free(lst_itr);
+		}
+	}
+
+	rte_free(sw->lut_list);
+	rte_free(sw);
+}
+
+static void nse_cleanup_sw_fltr_mgmt_legacy(struct nse_hw *hw)
+{
+	struct nse_legacy_switch *legacy_sw;
+
+	legacy_sw = hw->legacy_switch;
+	if (!legacy_sw)
+		return;
+
+	rte_free(legacy_sw);
+}
+
+void nse_cleanup_sw_fltr_mgmt(struct nse_hw *hw)
+{
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		nse_cleanup_sw_fltr_mgmt_flex(hw);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		nse_cleanup_sw_fltr_mgmt_legacy(hw);
+}
diff --git a/drivers/net/nse/nse_switch.h b/drivers/net/nse/nse_switch.h
new file mode 100644
index 0000000000..ba79e23cb2
--- /dev/null
+++ b/drivers/net/nse/nse_switch.h
@@ -0,0 +1,122 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_SWITCH_H_
+#define _NSE_SWITCH_H_
+
+#define NSE_MAX_FLOW_ENCAP_CNT		2
+
+enum nse_sw_mode {
+	NSE_SW_MODE_LEGACY = 0,
+	NSE_SW_MODE_SWITCHDEV,
+	NSE_SW_MODE_MAX
+};
+
+enum nse_vsi_list_type {
+	NSE_VSI_LIST_TYPE_LEGACY = 0,
+	NSE_VSI_LIST_TYPE_ADVANCED,
+	NSE_VSI_LIST_TYPE_MAX
+};
+
+struct nse_vsi_list_map_info {
+	struct list_head list_entry;
+	nse_declare_bitmap(vsi_map, NSE_MAX_VSI);
+	u16 vsi_list_id;
+	/* counter to track how many rules are reusing this VSI list */
+	RTE_ATOMIC(uint32_t)ref_cnt;
+	u16 vsi_cnt; /* used by advanced filter */
+	enum nse_vsi_list_type type;
+};
+
+/* Switch lut ID enum values are specific to hardware */
+enum nse_sw_lkup_type {
+	NSE_SW_LKUP_ETHERTYPE = 0,
+	NSE_SW_LKUP_ROCE_MAC,
+	NSE_SW_LKUP_MAC,
+	NSE_SW_LKUP_MAC_VLAN,
+	NSE_SW_LKUP_ETHERTYPE_MAC,
+	NSE_SW_LKUP_VLAN,
+	NSE_SW_LKUP_PROMISC,
+	NSE_SW_LKUP_PROMISC_VLAN,
+	NSE_SW_LKUP_BMC_MAC,
+	NSE_SW_LKUP_LAST,
+};
+
+/* nse_sw_fwd_act_type is related to lut node only,
+ * that means signal action in lut node.
+ * If node state, NSE_LARGE_ACT is used.
+ */
+enum nse_sw_fwd_act_type {
+	NSE_FWD_TO_VSI = 0,
+	NSE_FWD_TO_VSI_LIST,
+	NSE_FWD_TO_Q,
+	NSE_FWD_TO_QGRP,
+	NSE_DROP_PACKET,
+	NSE_FWD_TO_LAN, /* to Lan only */
+	NSE_LARGE_ACT,
+	NSE_FAST_ACT,
+	NSE_FWD_BMC,
+	NSE_INVAL_ACT
+};
+
+struct nse_fltr_info {
+	/* Look up type means LUT id fixed by firmware */
+	enum nse_sw_lkup_type lkup_type;
+	enum nse_sw_fwd_act_type fltr_act;
+	/* rule ID returned by firmware once filter rule is created */
+	u16 fltr_node_id;
+	/* key0 in LUT */
+	u16 sw_id;
+	/* only valid in such LUT, which extract directioin MD as key */
+	u16 dir;
+	union {
+		struct {
+			u8 mac_addr[ETH_ALEN];
+			u16 mactype;
+		} mac;
+		struct {
+			u8 mac_addr[ETH_ALEN];
+			u16 vlan_id;
+		} mac_vlan;
+		struct {
+			u16 vlan_id;
+			u16 tpid;
+			u8 tpid_valid;
+		} vlan;
+		struct {
+			u16 ethertype;
+			u8 mac_addr[ETH_ALEN];
+		} ethertype_mac;
+		struct {
+			u16 mactype;
+			u16 vlan_id;
+		} promisc;
+	} l_data;
+	/* Depending on filter action type */
+	union {
+		u16 q_id:10;
+		u16 hw_vsi_id:10;
+		u16 vsi_list_id:10;
+	} fwd_id;
+
+	/* Software VSI handle*/
+	u16 vsi_handle;
+	/* valid only in Tx Direction */
+	u8 lb_en;
+	u8 lan_en;
+};
+
+struct nse_fltr_mgmt_list_entry {
+	/* back pointer to VSI list ID to VSI list mapping */
+	struct nse_vsi_list_map_info *vsi_list_info;
+	u16 vsi_count;
+	u16 node_state_id;
+	struct list_head list_entry;
+	struct nse_fltr_info fltr_info;
+};
+
+int nse_get_initial_sw_cfg(struct nse_hw *hw);
+int nse_init_sw_fltr_mgmt(struct nse_hw *hw);
+void nse_cleanup_sw_fltr_mgmt(struct nse_hw *hw);
+
+#endif /* _NSE_SWITCH_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index af676e2e14..8d3fb4ddf3 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -5,6 +5,7 @@
 #define _NSE_TYPE_H_
 
 #include "nse_osdep.h"
+#include "nse_list.h"
 #include "nse_adminq.h"
 #include "nse_aqm.h"
 #include "nse_mem.h"
@@ -24,6 +25,8 @@
 #define NSE_RESET_WAIT_TICK			10	/* ms */
 
 #define NSE_VSI_INVAL_ID	0xFFFF
+/* this is static max-max value, sometimes should use nse_hw_conf->max_vsi_space */
+#define NSE_MAX_VSI		256
 
 enum nse_pf_flags {
 	NSE_PF_FW_LLDP_AGENT_DFLT_ENA,	/* FW-LLDP-agent default running from NVM setting */
@@ -181,6 +184,65 @@ struct nse_port_info {
 	struct nse_hw *hw;		/* back pointer to HW instance */
 	struct nse_mac_info mac;
 	struct nse_lmac_phy_info lmac_phy_info;
+	u16 sw_id;
+	u16 pf_vf_num;
+	u8 lport;
+	u8 is_vf;
+};
+
+/* member of hw->switch_info->lut_list array, indexed by lut_id
+ * multi recipes in different profile will be mapping to one lut info
+ * so this lut_info struct represent for recipe template
+ */
+struct nse_lut_info {
+	u16 lut_id;
+	struct list_head filt_rules;
+	struct nse_lock filt_rule_lock;
+	struct list_head filt_replay_rules;
+};
+
+#define NSE_MAX_NUM_LUTS	256
+
+struct nse_switch_info {
+	struct nse_hw *hw; /*back to hw*/
+	struct list_head vsi_list_map_head;
+	struct nse_lock vsi_list_lock;
+	struct nse_lut_info *lut_list; /* it is array */
+};
+
+#define NSE_LEGACY_MAC_TALBE_ENTRY_NUM 16
+#define NSE_LEGACY_VLAN_TALBE_ENTRY_NUM 8
+#define NSE_LEGACY_ETHTYPE_TALBE_ENTRY_NUM 8
+
+struct nse_legacy_mac_fltr {
+	u8 addr[ETH_ALEN];
+	u16 state; /* bitmask */
+	u8 vsi_list;
+};
+
+struct nse_legacy_vlan_fltr {
+	u16 vid;
+	u16 state; /* bitmask */
+	u8 vsi_list;
+};
+
+struct nse_legacy_ethtype_fltr {
+	u16 ethtype;
+	u16 state; /* bitmask */
+	u8 vsi_list;
+};
+
+struct nse_legacy_switch {
+	struct nse_hw *hw; /*back to hw*/
+	struct nse_lock mac_tbl_lock;
+	u32 num_mac_entries;
+	struct nse_legacy_mac_fltr mac_table[NSE_LEGACY_MAC_TALBE_ENTRY_NUM];
+	struct nse_lock vlan_tbl_lock;
+	u32 num_vlan_entries;
+	struct nse_legacy_vlan_fltr vlan_table[NSE_LEGACY_VLAN_TALBE_ENTRY_NUM];
+	struct nse_lock ethtype_tbl_lock;
+	u32 num_ethtype_entries;
+	struct nse_legacy_ethtype_fltr ethtype_table[NSE_LEGACY_ETHTYPE_TALBE_ENTRY_NUM];
 };
 
 /* Port hardware description */
@@ -223,6 +285,9 @@ struct nse_hw {
 	struct nse_fw_conf fw_conf;
 
 	struct nse_port_info *port_info;
+	struct nse_switch_info *switch_info; /* switch filter lists */
+	struct nse_legacy_switch *legacy_switch; /*legacy switch filters*/
+	u8 evb_veb; /* true for VEB, false for VEPA */
 
 	unsigned int probe_remove_state;
 
-- 
2.51.0


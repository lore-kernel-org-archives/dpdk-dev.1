Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F61606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 48FD7402DC;
	Thu, 24 Dec 2026 03:55:10 +0100 (CET)
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
 by mails.dpdk.org (Postfix) with ESMTPS id C1D6B402B8
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:04 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080897t78ff2b74
X-QQ-Originating-IP: tRok2vPqYsea/AfzXNYZWVfanXfo6XKiU1Hfz1RLT2c=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 819953050404520296
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 07/29] net/nse: add MAC address initialization
Date: Thu, 24 Dec 2026 10:54:10 +0800
Message-Id: <20261224025432.17972-8-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Nkr7OfoxuXVuVh4CufIR2g0/IGfvGY2M7Xw2wX1UNpU75CjLhh8JYhfG
 2EO1BLCo4nu4gVcSkkyxk1jgrddjMTwll+v8g3WX33xctLH7HPFnxqBS980J5T28ixaJx8R
 0UmA6l1bRLePQyw6xjN7MXLCRxhSCvN1PVcpwl8yWpi8YZu3V6z4TufIQmT70RO/bAzPMbD
 9T4hcijpbXro+kMRcJcDDebInn09kOvbM5+Bo6YZjLcnFLyFS5F0NE3r9lqTKXNkVC1FbJT
 z6sQj324K0GKAX5/keMnfTdYeMeaeJhcsPljqHUhDIUA+ETjlGK5NXr3KNo9CHgmNCF0vLh
 5WivfUniRaHQBfVO1B5anteeuRigqDo/bDR+Rkfm/XTJHCNq1z14PMv5lWo8Ne2Oj62NKhC
 BQeScREMmctKLdkI8mJCeMc83lEbAcw1O6vA4gbJ9fHuWSFdRSCmVHSXEt3Lec9wJk7Q5ZY
 kRgN9aekyuwqasYjuQm6j0L9JHmq2VXwUp1ouJXROp5CWONuOSkAuZeaRog+TPONuu75t3J
 1F1kMhSISAreTDGMAUnZm1gNobJysjF5158qoUg8zOd5RALGrf9HQ+eppHlzUDckOpmo06B
 Ro6PgWe4nNv3pjNCkb6ZsqbPd69nETzGJDv6hjeRH68i3rkRXTDP5L/rt+kzANCAhBO7yQV
 +EH1elZyrh0UnxUkSWBQrxhgOY7PlSzjVcr0JcOPCC1q5MNI1LF3yarGHglv7FNeIxnE9HA
 eDJUWkgdPzH3lkYJ8YIuMA+Y5DYhdqHiWuGE9wJsQZdGB+QdZL/7Z7785wk4O+MT5nECeNM
 UFDvJ+J/Te56Pyn29GWdyKOpVquNRRXgxb0WQutr6Cs/RhUVr8P/2eFkMjHwWlxMvyq/BzX
 xGCPppq3WM48/iiCUeR0K010RIsNhPK3MxoTDvHwaX8XVw3kjbJ0TNR7gaGwYqmvUgeXfKE
 Q5u2z1ViigKi+yKt6KqJznLbTyrGt89X26BGaPIdQ+aVWfWXgybp6ipYrS2/pQOJmIhjL1Q
 e954mDh1/Z3nI2zPeAY6ywOZWIQT1RcHBKyGsRCixpl+ed5avnnog4V3SnqKw=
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

Read the factory MAC address from the firmware, program it on the port
and publish it through the ethdev data.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/nse_adminq.h |  30 +++++++++
 drivers/net/nse/nse_aqm.c    |  12 +++-
 drivers/net/nse/nse_common.c | 114 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_ethdev.c |  38 ++++++++++++
 drivers/net/nse/nse_ethdev.h |  19 ++++++
 drivers/net/nse/nse_osdep.h  |   4 ++
 drivers/net/nse/nse_type.h   |   8 +++
 7 files changed, 224 insertions(+), 1 deletion(-)

diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 6118046bf1..9da2a35aa9 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -156,6 +156,30 @@ struct __rte_packed_begin nse_aqc_discover_func_caps {
 	((NSE_AQ_MAX_BUF_LEN - sizeof(__le32)) / \
 	 sizeof(struct nse_aqc_discover_cap_elem))
 
+enum nse_aqc_man_mac_addr_type {
+	NSE_AQC_MAN_MAC_ADDR_TYPE_FACTORY	= 0,
+	NSE_AQC_MAN_MAC_ADDR_TYPE_LMAC,
+	NSE_AQC_MAN_MAC_ADDR_TYPE_WOL,
+	NSE_AQC_MAN_MAC_ADDR_TYPE_MAX,
+};
+
+struct __rte_packed_begin nse_aqc_manage_mac_item {
+	u8 mac_addr[ETH_ALEN];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_MANAGE_MAC_READ */
+/* struct for cmd: NSE_AQ_OPC_MANAGE_MAC_WRITE */
+struct __rte_packed_begin nse_aqc_manage_mac {
+	u8 lan_id;
+	u8 wol_mpe;
+	__le16 wflags;
+	struct nse_aqc_manage_mac_item addrs[NSE_AQC_MAN_MAC_ADDR_TYPE_MAX];
+} __rte_packed_end;
+
+#define NSE_AQC_MAN_MAC_WFLAG_UPDATE_LMAC_ADDR		BIT(0)
+#define NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_ADDR		BIT(1)
+#define NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_MPE		BIT(2)
+
 struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg_type1 {
 	nse_aqc_generic_common_hdr_t hdr;
 	u8 rw;
@@ -246,6 +270,12 @@ enum nse_adminq_opc_category_basic_subcodes {
 	NSE_AQ_OPC_CATEGORY_BASIC_MAX,
 };
 
+enum nse_adminq_opc_category_misc_subcodes {
+	NSE_AQ_OPC_MANAGE_MAC_READ		= 0x2,
+	NSE_AQ_OPC_MANAGE_MAC_WRITE		= 0x3,
+	NSE_AQ_OPC_CATEGORY_MISC_MAX,
+};
+
 enum nse_adminq_opc_category_switch_subcodes {
 	NSE_AQ_OPC_CLEAR_PF_CFG			= 0x5,
 	NSE_AQ_OPC_GET_COUNTER			= 0x24,
diff --git a/drivers/net/nse/nse_aqm.c b/drivers/net/nse/nse_aqm.c
index 7fa213423e..0a0aee54b7 100644
--- a/drivers/net/nse/nse_aqm.c
+++ b/drivers/net/nse/nse_aqm.c
@@ -691,7 +691,17 @@ nse_sq_cmd_is_need_retry(u8 opc_category, u8 opc_subcode,
 	*retry_times = NSE_SQ_CMD_RETRY_TIMES_DFLT;
 	*retry_interval_us = NSE_SQ_CMD_RETRY_INTERVAL_US_DFLT;
 
-	if (opc_category == NSE_AQ_OPC_CATEGORY_LMAC_PHY) {
+	if (opc_category == NSE_AQ_OPC_CATEGORY_MISC) {
+		switch (opc_subcode) {
+		case NSE_AQ_OPC_MANAGE_MAC_READ:
+		case NSE_AQ_OPC_MANAGE_MAC_WRITE:
+			ret = true;
+			*retry_times = NSE_SQ_CMD_RETRY_TIMES_MAX;
+			break;
+		default:
+			break;
+		}
+	} else if (opc_category == NSE_AQ_OPC_CATEGORY_LMAC_PHY) {
 		switch (opc_subcode) {
 		case NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG:
 			ret = true;
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index cb9c4b2b6a..6881f4bee5 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -404,12 +404,94 @@ nse_clear_pf_cfg(struct nse_hw *hw)
 	return nse_aq_send_cmd(hw, &desc, NULL, 0);
 }
 
+static int
+nse_aq_manage_mac_read(struct nse_hw *hw, struct nse_aqc_manage_mac *buf)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_MISC,
+			      NSE_AQ_OPC_MANAGE_MAC_READ);
+
+	buf->lan_id = hw->lan_id;
+
+	return nse_aq_send_cmd(hw, &desc, buf, sizeof(*buf));
+}
+
+static int
+nse_manage_mac_read(struct nse_hw *hw, u8 *factory_addr)
+{
+	struct nse_aqc_manage_mac *buf = NULL;
+	int status;
+
+	buf = rte_calloc(NULL, 1, sizeof(*buf), 0);
+	if (!buf) {
+		status = NSE_ERR_NOMEM;
+		goto out;
+	}
+
+	status = nse_aq_manage_mac_read(hw, buf);
+	if (status)
+		goto out;
+
+	/* return address value into OUTPUT arguments if not NULL */
+	if (factory_addr)
+		memcpy(factory_addr,
+		       buf->addrs[NSE_AQC_MAN_MAC_ADDR_TYPE_FACTORY].mac_addr,
+		       ETH_ALEN);
+
+out:
+	if (buf != NULL)
+		rte_free(buf);
+
+	return status;
+}
+
+static int
+nse_aq_manage_mac_write(struct nse_hw *hw, const u8 *addr, u16 wflags, u8 wol_mpe)
+{
+	struct nse_aqc_manage_mac *buf = NULL;
+	struct nse_aq_desc desc;
+	int status;
+
+	if (!addr) {
+		status = NSE_ERR_PARAM;
+		goto out;
+	}
+
+	buf = rte_calloc(NULL, 1, sizeof(*buf), 0);
+	if (!buf) {
+		status = NSE_ERR_NOMEM;
+		goto out;
+	}
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_MISC,
+			      NSE_AQ_OPC_MANAGE_MAC_WRITE);
+
+	buf->lan_id = hw->lan_id;
+	buf->wflags = cpu_to_le16(wflags);
+	buf->wol_mpe = wol_mpe;
+
+	memcpy(buf->addrs[NSE_AQC_MAN_MAC_ADDR_TYPE_LMAC].mac_addr,
+	       addr, ETH_ALEN);
+	memcpy(buf->addrs[NSE_AQC_MAN_MAC_ADDR_TYPE_WOL].mac_addr,
+	       addr, ETH_ALEN);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, sizeof(*buf));
+
+out:
+	if (buf != NULL)
+		rte_free(buf);
+
+	return status;
+}
+
 /**
  * nse_init_hw - main hardware initialization routine
  * @hw: pointer to the hardware structure
  */
 int nse_init_hw(struct nse_hw *hw)
 {
+	u8 factory_addr[ETH_ALEN];
 	int status;
 
 	PMD_INIT_FUNC_TRACE();
@@ -482,6 +564,38 @@ int nse_init_hw(struct nse_hw *hw)
 		goto err_free_port_info;
 	}
 
+	/* Get MAC information */
+	status = nse_manage_mac_read(hw, factory_addr);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to read manage MAC");
+		goto err_free_port_info;
+	}
+
+	if (rte_is_valid_assigned_ether_addr((struct rte_ether_addr *)factory_addr) &&
+	    !hw->is_mh_dpu_secondary_pf)
+		memcpy(hw->port_info->mac.perm_addr, factory_addr, ETH_ALEN);
+	else
+		rte_eth_random_addr(hw->port_info->mac.perm_addr);
+
+	memcpy(hw->port_info->mac.lan_addr, hw->port_info->mac.perm_addr, ETH_ALEN);
+
+	/* set LAN/WoL address to HW */
+	if (!hw->is_mh_dpu_secondary_pf) {
+		u16 wflags;
+
+		wflags = NSE_AQC_MAN_MAC_WFLAG_UPDATE_LMAC_ADDR;
+		if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL))
+			wflags |= NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_ADDR;
+
+		status = nse_aq_manage_mac_write(hw, hw->port_info->mac.lan_addr,
+						 wflags, 0);
+		if (status) {
+			nse_err_s(hw, status,
+				  "FAIL to write manage MAC to set LAN/WoL address");
+			goto err_free_port_info;
+		}
+	}
+
 	return NSE_SUCCESS;
 
 err_free_port_info:
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 3d7651bde8..d6a44b50d2 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -141,6 +141,33 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static int
+nse_init_mac_address(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+
+	if (!rte_is_unicast_ether_addr((struct rte_ether_addr *)hw->port_info->mac.lan_addr)) {
+		PMD_INIT_LOG(ERR, "Invalid MAC address");
+		return -EINVAL;
+	}
+
+	rte_ether_addr_copy((struct rte_ether_addr *)hw->port_info->mac.lan_addr,
+			    (struct rte_ether_addr *)hw->port_info->mac.perm_addr);
+
+	dev->data->mac_addrs = rte_zmalloc(NULL,
+					   sizeof(struct rte_ether_addr) *
+					   NSE_MAIN_VSI_NUM_MACADDR_MAX, 0);
+	if (!dev->data->mac_addrs) {
+		PMD_INIT_LOG(ERR,
+			     "Failed to allocate memory to store mac address");
+		return -ENOMEM;
+	}
+	/* store it to dev data */
+	rte_ether_addr_copy((struct rte_ether_addr *)hw->port_info->mac.lan_addr,
+			    &dev->data->mac_addrs[0]);
+	return 0;
+}
+
 static int
 nse_dev_init(struct rte_eth_dev *dev, void *param)
 {
@@ -186,9 +213,20 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		     hw->fw_ver.mini_ver,
 		     hw->fw_ver.build_ver);
 
+	ret = nse_init_mac_address(dev);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_mac_address(), ret=%d", ret);
+		goto err_deinit_hw;
+	}
+
 	hw->probe_remove_state = 0;
 
 	return 0;
+
+err_deinit_hw:
+	nse_deinit_hw(hw);
+
+	return ret;
 }
 
 static int
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 25d8b33166..e98022f8ee 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -16,4 +16,23 @@ struct nse_adapter {
 	struct nse_hw hw;
 };
 
+static inline struct nse_adapter *
+nse_dev_adapter(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = dev->data->dev_private;
+
+	return ad;
+}
+
+static inline struct nse_hw *
+nse_dev_hw(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_hw *hw = &ad->hw;
+
+	return hw;
+}
+
+#define NSE_MAIN_VSI_NUM_MACADDR_MAX		64
+
 #endif /* _NSE_ETHDEV_H_ */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 2aa45f34e1..57ef7fdeb3 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -11,6 +11,7 @@
 #include <rte_spinlock.h>
 #include <rte_byteorder.h>
 #include <rte_malloc.h>
+#include <rte_ether.h>
 #include <rte_io.h>
 
 typedef uint8_t         u8;
@@ -38,6 +39,9 @@ typedef int64_t         s64;
 #define le32_to_cpu(c) rte_le_to_cpu_32(c)
 #define le64_to_cpu(k) rte_le_to_cpu_64(k)
 
+#define ETH_ALEN	RTE_ETHER_ADDR_LEN
+
+
 static inline uint32_t
 readl(volatile void *addr)
 {
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index a055bd6b5a..a4c03f6a7c 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -122,8 +122,16 @@ struct nse_hw_func_caps {
 	u64 supported_link_types;
 };
 
+struct nse_mac_info {
+	u8 lan_addr[ETH_ALEN];
+	u8 perm_addr[ETH_ALEN];
+	u8 port_addr[ETH_ALEN];
+	u8 wol_addr[ETH_ALEN];
+};
+
 struct nse_port_info {
 	struct nse_hw *hw;		/* back pointer to HW instance */
+	struct nse_mac_info mac;
 	struct nse_lmac_phy_info lmac_phy_info;
 };
 
-- 
2.51.0


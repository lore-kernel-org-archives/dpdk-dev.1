Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193F8606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:09 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 295D940622;
	Thu, 24 Dec 2026 03:55:36 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id E13224064C
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:32 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080928t1632f244
X-QQ-Originating-IP: aD8f2Y0A0ZvaRcfBTPNqa4rDoy9EGlKE8pQxlwLornI=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 327567121780768710
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 21/29] net/nse: add link status change events
Date: Thu, 24 Dec 2026 10:54:24 +0800
Message-Id: <20261224025432.17972-22-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MfMKp/VE+ZXd3vcaHRe/nNkuX288LEqEEvJTW1xWgwxkfIL8fTv8LGpD
 tavGDJCqlIfJCPfqU9ZGuiDZCB9/UUK2OESFrSGbllC3fO82n/40byIeFxwJwiE3W9TX8As
 JNBZ8ho5ntIHRN7yAMkhoa+klL598hsoBycHdHDI6nR5feg1lWn7FanE2BZ/H+45HfhiKQA
 BDi/caM46B7Oq+khj6qGldoKhf//4ccWB+y4L8WUaRSDLV8GLQ1aDHSZpwK0pAsjfWwkukS
 6VIjAibWW6dHWvpb6WgkyR9s3roH2vKtkPj20y4fl3e3rZS8lW2s0hDAH8IAR26+hDqS4ut
 w/t0aFx8psmHxhBXzstgA8CL5Ox1AqJJVUV6s21pYmc8JYYsznyRbHGo6VQw0M5bQRsBtIr
 GT/vJudWjuvvBPCgr0RUf3LMeC0yHYyIXquSiaEjDIckn6olRI3mTxOVTmUqYKmiYWfSAfg
 HMU6964IQLtRboyEaNExR6HZiMDdYZ7/gGMd+MsvqBzfhp3NUWbf1k//+jCh5kM+/Dx+LvB
 XDXmOX1P3n6gkP9YT6uQru/0EoSR2LPW/FxGy35ytwd1scwRy7L8fHMRQVYjjEkWdjfHwQk
 jfONfnqBbOmwkMnMaXFKO0d6U4UiTGvIi2cUkBtZc2ZuZQbxjjNPx5c75+JhodyD0vYWdzZ
 X7qqbpUgVIQq3jh0H8TDbz/Nx3i6ocL46VKhW+rqeObOkjQ+NaxOh/waz69U6MScMYoMBab
 FMWdVfQqZEDjU3NSrDJYk0PqP8djrNytxUvykFmphVFsSrHf/mIrKMHHtHmST2sZU09zCJM
 D/7eoLOIRcLLTuSCa1O2liJM0eHfYafxtJQsHALaXQrQRc72+wwcQr8bJKYJTOt7YuTbXSe
 w24dSpFtgpYiMwTV+jXHIYZE2iZe/AtO66Gybqgfu72ERiy/hvCFFylxbueXr7XLo5KixFZ
 jmpsF1yL8IvEzk+UvSP7B0CuPdm6ljrLwH0SpKeCLxJj2kQhw/R2siEj0SVozorCwSto1xL
 DjnR/VKykUZuqBwC/Z0xbkbHX2IuGFN2pAsX6ZWJ83+2H5AhNoI7T8YwqI6ak=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

Handle AdminQ link status change and test PHY link events, setting pending
link info update flags. Add link info notification to update device link
status, raise LSC callbacks and update link polling state.

Extend the LMAC PHY service subtask to poll link info, notify link
changes, and retry link updates on failure.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   1 +
 doc/guides/nics/nse.rst          |   1 +
 drivers/net/nse/nse_adminq.h     |  68 +++++++
 drivers/net/nse/nse_common.h     |   6 +
 drivers/net/nse/nse_ethdev.c     |  40 ++--
 drivers/net/nse/nse_ethdev.h     |   3 +
 drivers/net/nse/nse_lmac_phy.c   | 336 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lmac_phy.h   |  16 ++
 8 files changed, 443 insertions(+), 28 deletions(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 6a8905bf3f..ffbc987197 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -5,6 +5,7 @@
 ;
 [Features]
 Speed capabilities   = Y
+Link status event    = Y
 Rx interrupt         = Y
 Fast mbuf free       = Y
 Free Tx mbuf on demand = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 973cf00119..f056e3734b 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -20,6 +20,7 @@ Features
 - TSO offload
 - Interrupt mode for RX
 - Link state information
+- Link status change events
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 728a02f310..6581dce90a 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -15,6 +15,8 @@
 	((u16)((((R)->next_to_clean > (R)->next_to_use) ? 0 : (R)->count) + \
 	       (R)->next_to_clean - (R)->next_to_use - 1))
 
+#define MAKE_AQC_OPCODE(category, subcode) (((category) << 8) | (subcode))
+
 struct __rte_packed_begin nse_aq_desc {
 	__le16 flags;
 	union {
@@ -813,6 +815,60 @@ struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
 	};
 } __rte_packed_end;
 
+struct __rte_packed_begin nse_aqc_lmac_phy_event_ephy_sfp {
+	__le32 mod_abs;
+	__le32 tx_fault;
+	__le32 rx_los;
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_lmac_phy_event_ephy_qsfp {
+	__le32 modprsl;
+	__le32 mng_if_type;	/* enum xsfp_mng_if_type */
+	union {
+		struct __rte_packed_begin {
+			u8 status_indicators;
+			u8 interrupt_flags[19];
+		} __rte_packed_end sff8636;
+		struct __rte_packed_begin {
+			__le32 dummy;
+		} __rte_packed_end cmis;
+	};
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_lmac_phy_event_ephy {
+	__le32 ephy_type;
+	union {
+		struct nse_aqc_lmac_phy_event_ephy_sfp sfp;
+		struct nse_aqc_lmac_phy_event_ephy_qsfp qsfp;
+	};
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_lmac_phy_event_eth {
+	__le32 evt_id;
+	union {
+		struct __rte_packed_begin {
+			__le32 link_status;
+			__le32 link_speed;	/* NSE_ETH_LINK_SPEED_XXX */
+		} __rte_packed_end lsc;
+	};
+} __rte_packed_end;
+
+#define NSE_AQC_LMAC_PHY_EVT_ETH_LSC	0x0 /* link status change */
+
+/* struct for cmd: NSE_AQ_OPC_LMAC_PHY_EVENT */
+struct __rte_packed_begin nse_aqc_lmac_phy_event {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 evt_src;
+	__le32 flags;
+	union {
+		struct nse_aqc_lmac_phy_event_ephy evt_ephy;
+		struct nse_aqc_lmac_phy_event_eth evt_eth;
+	};
+} __rte_packed_end;
+
+#define NSE_AQC_LMAC_PHY_EVT_SRC_EPHY		0x4
+#define NSE_AQC_LMAC_PHY_EVT_SRC_ETH		0x5 /* overall */
+
 /* struct for cmd: NSE_AQ_OPC_ETH_GET_LINK_STATUS */
 struct __rte_packed_begin nse_aqc_eth_get_link_status {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -822,6 +878,16 @@ struct __rte_packed_begin nse_aqc_eth_get_link_status {
 	__le32 fec;
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_FPGA_PHY_LSE */
+struct __rte_packed_begin nse_aqc_fpga_phy_lse {
+	u8 lan_id;
+	u8 pad[3];
+	__le32 link_status;	/* 0 for DOWN, 1 for UP */
+	__le32 link_speed;
+} __rte_packed_end;
+
+typedef struct nse_aqc_fpga_phy_lse nse_aqc_test_phy_lse_t;
+
 /* struct for cmd: NSE_AQ_OPC_WRITE_LAN_RXQ_CTX */
 /* struct for cmd: NSE_AQ_OPC_WRITE_LAN_TXQ_CTX */
 struct __rte_packed_begin nse_aqc_lan_rxq_txq_ctx {
@@ -980,8 +1046,10 @@ enum nse_adminq_opc_category_qos_subcodes {
 
 enum nse_adminq_opc_category_lmac_phy_subcodes {
 	NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG		= 0x0,
+	NSE_AQ_OPC_LMAC_PHY_EVENT			= 0x2,
 	NSE_AQ_OPC_ETH_GET_LINK_STATUS			= 0x5,
 	NSE_AQ_OPC_FPGA_PHY_GET_LINK_STATUS		= 0x11,
+	NSE_AQ_OPC_FPGA_PHY_LSE				= 0x13,
 	NSE_AQ_OPC_CATEGORY_LMAC_PHY_MAX,
 };
 
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 7875b1e3e8..0401a15d65 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -46,6 +46,12 @@ int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
 u32 nse_link_covert_to_rte_speed(struct nse_hw *hw, u32 aq_speed);
 int nse_lmac_phy_link_info_update(struct nse_hw *hw);
 
+void nse_lmac_phy_handle_event(struct nse_hw *hw,
+			       struct nse_rq_event_info *event);
+void nse_test_phy_handle_link_event(struct nse_hw *hw,
+				    struct nse_rq_event_info *event);
+void nse_lmac_phy_subtask(struct nse_pf *pf);
+
 static inline void nse_lmac_phy_lock(struct nse_hw *hw)
 {
 	nse_acquire_lock(&hw->port_info->lmac_phy_info.mtx);
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 32cb322e2e..a3024e7805 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -420,8 +420,17 @@ nse_handle_aq_msg(struct nse_pf *pf)
 		}
 
 		opcode = le16_to_cpu(event.desc.opcode);
-		PMD_DRV_LOG(INFO, "Receive Queue unknown event 0x%04x ignored",
-			    opcode);
+
+		if (opcode == MAKE_AQC_OPCODE(NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+					      NSE_AQ_OPC_LMAC_PHY_EVENT))
+			nse_lmac_phy_handle_event(hw, &event);
+		else if (opcode == MAKE_AQC_OPCODE(NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+						   NSE_AQ_OPC_FPGA_PHY_LSE))
+			nse_test_phy_handle_link_event(hw, &event);
+		else
+			PMD_DRV_LOG(INFO,
+				    "Receive Queue unknown event 0x%04x ignored",
+				    opcode);
 	}
 	rte_free(event.msg_buf);
 }
@@ -462,31 +471,6 @@ nse_clean_adminq_subtask(struct nse_pf *pf)
 		nse_handle_aq_msg(pf);
 }
 
-static void
-nse_lmac_phy_subtask(struct nse_pf *pf)
-{
-	struct nse_hw *hw = nse_pf_hw(pf);
-	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
-	int status;
-
-	if (pf->adapter_stopped || nse_is_reset_in_progress(hw))
-		return;
-
-	nse_lmac_phy_lock(hw);
-
-	if (lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO) {
-		status = nse_lmac_phy_link_info_update(hw);
-		if (status) {
-			lpinfo->link_info.link_status = 0;
-			lpinfo->link_info.link_speed = NSE_ETH_LINK_SPEED_UNKNOWN;
-		}
-
-		lpinfo->dyn_flags &= ~LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
-	}
-
-	nse_lmac_phy_unlock(hw);
-}
-
 static void
 nse_service_task_complete(struct nse_pf *pf)
 {
@@ -1085,7 +1069,7 @@ nse_atomic_read_link_status(struct rte_eth_dev *dev,
 	return 0;
 }
 
-static int
+int
 nse_atomic_write_link_status(struct rte_eth_dev *dev,
 			     struct rte_eth_link *link)
 {
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 843d0e9bbd..58ccb67a90 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -120,6 +120,9 @@ nse_pf_hw(struct nse_pf *pf)
 
 void nse_set_no_poll(struct nse_hw *hw, bool link_change);
 
+int nse_atomic_write_link_status(struct rte_eth_dev *dev,
+				 struct rte_eth_link *link);
+
 #define NSE_SERVICE_TIMER_PERIOD	2000000	/* usec, 2 sec */
 #define NSE_SERVICE_TASK_PERIOD		10	/* 10 usec, very soon */
 
diff --git a/drivers/net/nse/nse_lmac_phy.c b/drivers/net/nse/nse_lmac_phy.c
index 0e6de164fa..c331c8d6cd 100644
--- a/drivers/net/nse/nse_lmac_phy.c
+++ b/drivers/net/nse/nse_lmac_phy.c
@@ -2,9 +2,11 @@
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
 #include <ethdev_driver.h>
+#include <rte_random.h>
 
 #include "nse_devids.h"
 #include "nse_type.h"
+#include "nse_ethdev.h"
 #include "nse_logs.h"
 #include "nse_common.h"
 
@@ -616,3 +618,337 @@ nse_link_covert_to_rte_speed(struct nse_hw *hw, u32 aq_speed)
 
 	return ret;
 }
+
+static void
+nse_lmac_phy_link_info_overwrite(struct nse_hw *hw, bool link_up,
+				 u32 link_speed)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct nse_link_info *li = &lpinfo->link_info;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] link_up=%d, link_speed=0x%X",
+		  __func__, link_up, link_speed);
+
+	li->link_status = link_up ? NSE_ETH_LINK_UP : 0;
+	li->link_speed = link_speed;
+}
+
+static void
+nse_vsi_link_event(struct nse_hw *hw, struct nse_vsi *vsi, bool link_up)
+{
+	if (!vsi)
+		return;
+
+	if (vsi->type == NSE_VSI_PF) {
+		if (hw->link_up != link_up) {
+			nse_debug(hw, NSE_DBG_LMAC_PHY,
+				  "[%s] notify link_up=%d to stack",
+				  __func__, link_up);
+			hw->link_up = link_up;
+
+			nse_set_no_poll(hw, true);
+		}
+	}
+}
+
+static int
+nse_lmac_phy_link_info_notify(struct nse_hw *hw, bool force)
+{
+	struct nse_adapter *ad = container_of(hw, struct nse_adapter, hw);
+	struct nse_pf *pf = &ad->pf;
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct nse_vsi *vsi;
+	struct rte_eth_link rte_link;
+	bool old_link, new_link;
+	u32 old_link_speed, new_link_speed;
+	int ret = 0;
+
+	vsi = pf->main_vsi;
+	if (!vsi || !vsi->port_info)
+		return -EINVAL;
+
+	old_link = !!(lpinfo->link_info_old.link_status);
+	new_link = !!(lpinfo->link_info.link_status);
+
+	old_link_speed = lpinfo->link_info_old.link_speed;
+	new_link_speed = lpinfo->link_info.link_speed;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+		  "[%s] old_link=%d, old_speed=0x%X, new_link=%d, new_speed=0x%X, force=%d",
+		  __func__, old_link, old_link_speed, new_link, new_link_speed,
+		  force);
+
+	/* if the old link up/down and speed is the same as the new */
+	if (!force && (new_link == old_link) &&
+	    (old_link_speed == new_link_speed))
+		return ret;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY,
+		  "[%s] notify: old_link=%d, old_speed=0x%X, new_link=%d, new_speed=0x%X, force=%d",
+		  __func__, old_link, old_link_speed, new_link, new_link_speed,
+		  force);
+
+	memset(&rte_link, 0, sizeof(rte_link));
+	rte_link.link_status = new_link ? RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
+	rte_link.link_speed = nse_link_covert_to_rte_speed(hw,
+						lpinfo->link_info.link_speed);
+	if (new_link) {
+		rte_link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+		rte_link.link_autoneg = RTE_ETH_LINK_SPEED_FIXED;
+	}
+
+	nse_atomic_write_link_status(ad->eth_dev, &rte_link);
+
+	rte_eth_dev_callback_process(ad->eth_dev,
+				     RTE_ETH_EVENT_INTR_LSC, NULL);
+
+	lpinfo->prev_notify_link_down = !new_link;
+
+	nse_vsi_link_event(hw, vsi, new_link);
+
+	/* save current link_info as old */
+	lpinfo->link_info_old = lpinfo->link_info;
+
+	return ret;
+}
+
+void
+nse_lmac_phy_handle_event(struct nse_hw *hw, struct nse_rq_event_info *event)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct nse_aqc_lmac_phy_event *evt =
+		(struct nse_aqc_lmac_phy_event *)event->msg_buf;
+	struct nse_aqc_lmac_phy_event_eth *evt_eth = NULL;
+	u32 evt_src = le32_to_cpu(evt->evt_src);
+	u32 evt_id;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] enter: lan_id=%d, evt_src=%d",
+		  __func__, evt->hdr.lan_id, evt->evt_src);
+
+	nse_lmac_phy_lock(hw);
+
+	if (evt->hdr.lan_id != hw->lan_id) {
+		nse_info(hw, "[%s] BAD: evt lan_id=%d is not my lan_id=%d",
+			 __func__, evt->hdr.lan_id, hw->lan_id);
+		goto out;
+	}
+
+	if (evt_src == NSE_AQC_LMAC_PHY_EVT_SRC_ETH) {
+		evt_eth = &evt->evt_eth;
+
+		evt_id = le32_to_cpu(evt_eth->evt_id);
+
+		nse_debug(hw, NSE_DBG_LMAC_PHY,
+			  "[%s] evt_eth, evt_id=%d", __func__, evt_id);
+
+		if (evt_id == NSE_AQC_LMAC_PHY_EVT_ETH_LSC)
+			lpinfo->dyn_flags |= LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+		else
+			nse_info(hw, "[%s] unknown evt_eth evt_id=%d",
+				 __func__, evt_id);
+	} else if (evt_src == NSE_AQC_LMAC_PHY_EVT_SRC_EPHY) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] evt_ephy", __func__);
+
+		if (nse_is_nic_use_ephy(lpinfo->nic_type))
+			lpinfo->dyn_flags |=
+				(LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS |
+				 LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+		else
+			nse_info(hw,
+				 "[%s] bad, nic_type=0x%X does not have ephy but receive evt_ephy",
+				 __func__, lpinfo->nic_type);
+	} else {
+		nse_info(hw, "[%s] unimpl evt_src=%d", __func__, evt_src);
+	}
+
+out:
+	nse_lmac_phy_unlock(hw);
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY, "[%s] exit", __func__);
+}
+
+void
+nse_test_phy_handle_link_event(struct nse_hw *hw,
+			       struct nse_rq_event_info *event)
+{
+	nse_aqc_test_phy_lse_t *link_data =
+		(nse_aqc_test_phy_lse_t *)event->msg_buf;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	if (link_data->lan_id != hw->lan_id) {
+		nse_info(hw,
+			 "[%s] not my LSE, my lan_id is %d, but LSE lan_id is %d",
+			 __func__, hw->lan_id, link_data->lan_id);
+		return;
+	}
+
+	hw->port_info->lmac_phy_info.dyn_flags |=
+		LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+}
+
+void
+nse_lmac_phy_subtask(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	uint64_t sw_cur_time;
+	bool link_status = false;
+	bool notify_by_force = false;
+	unsigned long random_delta, expect_time;
+	int status, ret;
+
+	if (pf->adapter_stopped || nse_is_reset_in_progress(hw))
+		return;
+
+	nse_lmac_phy_lock(hw);
+
+	if (lpinfo->dyn_flags)
+		nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+			  "[%s] dyn_flags=0x%X", __func__, lpinfo->dyn_flags);
+
+	if (lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NOT_RUN_SUBTASK) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+			  "[%s] return early because NOT_RUN_SUBTASK flag",
+			  __func__);
+		goto out;
+	}
+
+	lpinfo->link_down_reason = LMAC_PHY_LINK_DOWN_REASON_UNKNOWN;
+
+	if (lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NEED_FIRST_FORCE_NOTIFY_LINK_DOWN) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY,
+			  "[%s, %d] NEED_FIRST_FORCE_NOTIFY_LINK_DOWN",
+			  __func__, __LINE__);
+
+		nse_lmac_phy_link_info_overwrite(hw, false,
+						 NSE_ETH_LINK_SPEED_UNKNOWN);
+
+		(void)nse_lmac_phy_link_info_notify(hw, true);
+	}
+
+	lpinfo->dyn_flags &= ~(LMAC_PHY_DYN_FLAG_NEED_FIRST_FORCE_NOTIFY_LINK_DOWN);
+
+	sw_cur_time = rte_get_timer_cycles();
+
+	if ((lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO) ||
+	    ((sw_cur_time - lpinfo->poll_link_info_prev) >=
+	     lpinfo->poll_link_info_period)) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+			  "[%s, %d] poll_link_info_prev=%ld, cur_time=%ld, dyn_flags=0x%X",
+			  __func__, __LINE__, lpinfo->poll_link_info_prev,
+			  sw_cur_time, lpinfo->dyn_flags);
+
+		lpinfo->poll_link_info_prev = sw_cur_time;
+
+		status = nse_lmac_phy_link_info_update(hw);
+		if (status) {
+			nse_err(hw,
+				"[%s] FAIL: update_link_status(), status=%d, gonna retry again",
+				__func__, status);
+
+			lpinfo->link_info.link_status = 0;
+			lpinfo->link_info.link_speed = NSE_ETH_LINK_SPEED_UNKNOWN;
+			lpinfo->link_down_reason =
+				LMAC_PHY_LINK_DOWN_REASON_UPDATE_LINK_INFO_FAIL;
+		} else {
+			nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+				  "[%s, %d] link_status=%d, link_speed=%X",
+				  __func__, __LINE__,
+				  lpinfo->link_info.link_status,
+				  lpinfo->link_info.link_speed);
+
+			if (lpinfo->link_info.link_status)
+				lpinfo->link_down_reason =
+					LMAC_PHY_LINK_DOWN_REASON_ALEADY_UP;
+			else
+				lpinfo->link_down_reason =
+					LMAC_PHY_LINK_DOWN_REASON_NOT_UP_YET;
+		}
+
+		link_status = !!(lpinfo->link_info.link_status);
+
+		if (!link_status)
+			notify_by_force = !lpinfo->prev_notify_link_down;
+		else
+			notify_by_force =
+				(lpinfo->dyn_flags &
+				 LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+
+		ret = nse_lmac_phy_link_info_notify(hw, notify_by_force);
+		if (ret) {
+			nse_err(hw,
+				"[%s] FAIL: lmac_phy_link_info_notify(), ret=%d, gonna retry again",
+				__func__, ret);
+
+			lpinfo->link_info.link_status = 0;
+			lpinfo->link_info.link_speed = NSE_ETH_LINK_SPEED_UNKNOWN;
+			link_status = false;
+			lpinfo->prev_notify_link_down = false;
+
+			if (lpinfo->link_down_reason ==
+			    LMAC_PHY_LINK_DOWN_REASON_UNKNOWN)
+				lpinfo->link_down_reason =
+					LMAC_PHY_LINK_DOWN_REASON_NOTIFY_LINK_INFO_FAIL;
+		}
+
+		lpinfo->dyn_flags &= ~(LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+
+		sw_cur_time = rte_get_timer_cycles();
+
+		if (!link_status) {
+			switch (lpinfo->link_down_reason) {
+			case LMAC_PHY_LINK_DOWN_REASON_EPHY_NOT_READY:
+				lpinfo->dyn_flags |=
+					LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS;
+				break;
+
+			case LMAC_PHY_LINK_DOWN_REASON_START_LINK_OR_AN_FAIL:
+			case LMAC_PHY_LINK_DOWN_REASON_AN_TIMEOUT:
+				lpinfo->dyn_flags |=
+					LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN;
+				break;
+
+			case LMAC_PHY_LINK_DOWN_REASON_UPDATE_LINK_INFO_FAIL:
+			case LMAC_PHY_LINK_DOWN_REASON_NOTIFY_LINK_INFO_FAIL:
+			case LMAC_PHY_LINK_DOWN_REASON_NOT_UP_YET:
+				lpinfo->dyn_flags |=
+					LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+				break;
+
+			default:
+				lpinfo->dyn_flags |=
+					LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+				break;
+			}
+
+			random_delta = (unsigned long)rte_rand() %
+				LMAC_PHY_RETRY_WHOLE_SUBTASK_PERIOD_RANDOM_DELTA;
+			expect_time =
+				lpinfo->link_down_retry_whole_subtask_prev +
+				lpinfo->link_down_retry_whole_subtask_period -
+				random_delta;
+
+			if (sw_cur_time >= expect_time) {
+				nse_debug(hw, NSE_DBG_LMAC_PHY,
+					  "[%s, %d] link down for long time, would retry the whole subtask",
+					  __func__, __LINE__);
+
+				lpinfo->link_down_retry_whole_subtask_prev =
+					sw_cur_time;
+
+				lpinfo->dyn_flags |=
+					(LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS |
+					 LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN |
+					 LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+			}
+		} else {
+			lpinfo->link_down_reason =
+				LMAC_PHY_LINK_DOWN_REASON_ALEADY_UP;
+			lpinfo->link_down_retry_whole_subtask_prev = sw_cur_time;
+		}
+	}
+
+out:
+	nse_lmac_phy_unlock(hw);
+}
diff --git a/drivers/net/nse/nse_lmac_phy.h b/drivers/net/nse/nse_lmac_phy.h
index 6bd5bad208..41663c5a84 100644
--- a/drivers/net/nse/nse_lmac_phy.h
+++ b/drivers/net/nse/nse_lmac_phy.h
@@ -13,6 +13,13 @@ enum nse_nic_type {
 	NSE_NIC_TYPE_MAX,
 };
 
+static inline bool nse_is_nic_use_ephy(enum nse_nic_type nic_type)
+{
+	return (nic_type == NSE_NIC_TYPE_1000BASE_T ||
+		nic_type == NSE_NIC_TYPE_SFP ||
+		nic_type == NSE_NIC_TYPE_QSFP);
+}
+
 enum nse_ephy_type {
 	NSE_EPHY_TYPE_NONE, /* backplane is none */
 	NSE_EPHY_TYPE_SFP,
@@ -326,6 +333,15 @@ struct nse_lmac_phy_info {
 #define LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO			BIT(4)
 #define LMAC_PHY_DYN_FLAG_NOT_RUN_SUBTASK			BIT(31)
 
+#define LMAC_PHY_LINK_DOWN_REASON_UNKNOWN		0x0
+#define LMAC_PHY_LINK_DOWN_REASON_EPHY_NOT_READY	0x1
+#define LMAC_PHY_LINK_DOWN_REASON_START_LINK_OR_AN_FAIL	0x2
+#define LMAC_PHY_LINK_DOWN_REASON_AN_TIMEOUT		0x3
+#define LMAC_PHY_LINK_DOWN_REASON_UPDATE_LINK_INFO_FAIL	0x4
+#define LMAC_PHY_LINK_DOWN_REASON_NOTIFY_LINK_INFO_FAIL	0x5
+#define LMAC_PHY_LINK_DOWN_REASON_NOT_UP_YET		0x6
+#define LMAC_PHY_LINK_DOWN_REASON_ALEADY_UP		0xFF
+
 #define LMAC_PHY_POLL_LINK_INFO_PERIOD	(5 * rte_get_timer_hz())
 
 /* used when AN enabled */
-- 
2.51.0


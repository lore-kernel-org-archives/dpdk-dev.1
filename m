Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A90606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:01 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 644D74068A;
	Thu, 24 Dec 2026 03:55:33 +0100 (CET)
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
 by mails.dpdk.org (Postfix) with ESMTPS id 72B684063C
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:31 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080926t4e98d90d
X-QQ-Originating-IP: H4yTiJzc/o8Dp6OJrWPyP/GpEscSeqgti3X9PbUbU0M=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7533383786967255950
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 20/29] net/nse: add link status query and control
Date: Thu, 24 Dec 2026 10:54:23 +0800
Message-Id: <20261224025432.17972-21-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M9hLKyYEi/OGZlq/g1qBZtaf7II9znNqZcogQaLjsC9t5OJxoGqN6sZC
 aKMSlr05eobgcnk1RGJM7pS8NJ7PDiqWgi/6fkjBYQCbQU/eNuYc4pKkz94gGasgLiaxZG+
 YXXgmqUAZg3MdAzVGtGR0PMCGf2A8KEobVDFM4OCmSfhjUaLgNrwwfsT8sW+RGtfFzD/thc
 sD7GZisW2Z0e1DgFqw3jFrCsW4ZR7G1hADdM7uNVOLHoa2loJ55CWuea1oPcRcf+ZkLghd4
 CkqQAlslqH8KLrwbnqTHV0rrjW7lm1eNpIQhyUO6ZRf8fww6PB+ycY52d+tXU0GEiIFGWbk
 rPS90IkvOCDUTL5Ff2fe5/ExgGCkP8Hu+CcgLB8wHJKBFJW3TSHsVcfFvDtZJQezwRCoPlu
 GDFEiBHSd25NfSWJ/Mn/NaxM3CDB8oGPXo13TvC5sxKRbyqqgCY1sRIb9NTdfaoYdnua1SR
 ookwVdMJWFPxVb/hZ9Cj8jNjmhLd0rzvwF2l562kSXg3TdrY5hTportU1V3F24gLJ8bYuXD
 mslHnVWVQHqJ74s2BY9aPgFTYJJMijSg7ltC1Mvt4FFpaT+ihxT0D5/f76dxZVaPJRexBuz
 NjiKcF4yv8PXiFMWbE0qdIQxqQGc/GcoPGAOzlaDLHUNLxhXHQ01AMMV0IEid6IMI5aTBsq
 TgCZtX1/OY0nehDnC+2mHnH7xNZLz/sB/WJoJAKEAcKpxT+2BlMvENOVnKd2U2GZJmrftqG
 wF7nO18Pm8DAGM2SvPgZdlTJJPMEhCh7N6Wq+CDGdoGWT1dTI2NP6tf1VjnyrM99ZK0NZBg
 F10NntQ1ZNMcYCXcWrYwfXFFXEaPlbVavWuFFj5NCpqIEvKVJ/lov0An3+x8Lzni98I1f/5
 ppS2oVzmKSJnhrWH6wD6Ec8Hg/nAHH6bcqWVcof0DOjisqyriIHmPA9LgFsGvIXh5QkQwAz
 wfead+KeZfANiubGvZyerckhM1+7+IxOdFurFhn+8rG8J7cDuFOQkz+1/Jgsg/UPWS4+myH
 ePod9bBQrBvtA/A24G
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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

Add link status query through AdminQ and link speed conversion, and
expose link update callbacks to report link state and speed.

Add device link up/down operations and handle initial link state during
device start and stop. Resolve pending link info updates in the service
task so synchronous link queries can complete.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst        |   1 +
 drivers/net/nse/nse_adminq.h   |  11 ++
 drivers/net/nse/nse_common.h   |  13 +++
 drivers/net/nse/nse_ethdev.c   | 200 +++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lmac_phy.c | 169 ++++++++++++++++++++++++++++
 drivers/net/nse/nse_type.h     |   1 +
 6 files changed, 395 insertions(+)

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 9986eadf45..973cf00119 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -19,6 +19,7 @@ Features
 - Checksum offload
 - TSO offload
 - Interrupt mode for RX
+- Link state information
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index ddd511949f..728a02f310 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -813,6 +813,15 @@ struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
 	};
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_ETH_GET_LINK_STATUS */
+struct __rte_packed_begin nse_aqc_eth_get_link_status {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 link_status;
+	__le32 link_speed; /* a NSE_ETH_LINK_SPEED_XXX */
+	/* if link UP, return current local FEC setting: FEC_NONE, FEC_BASR, FEC_RS */
+	__le32 fec;
+} __rte_packed_end;
+
 /* struct for cmd: NSE_AQ_OPC_WRITE_LAN_RXQ_CTX */
 /* struct for cmd: NSE_AQ_OPC_WRITE_LAN_TXQ_CTX */
 struct __rte_packed_begin nse_aqc_lan_rxq_txq_ctx {
@@ -971,6 +980,8 @@ enum nse_adminq_opc_category_qos_subcodes {
 
 enum nse_adminq_opc_category_lmac_phy_subcodes {
 	NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG		= 0x0,
+	NSE_AQ_OPC_ETH_GET_LINK_STATUS			= 0x5,
+	NSE_AQ_OPC_FPGA_PHY_GET_LINK_STATUS		= 0x11,
 	NSE_AQ_OPC_CATEGORY_LMAC_PHY_MAX,
 };
 
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 08901aa4dc..7875b1e3e8 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -43,4 +43,17 @@ void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw);
 int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
 			      u16 vsi_abs_num, u8 ll_tc_map);
 
+u32 nse_link_covert_to_rte_speed(struct nse_hw *hw, u32 aq_speed);
+int nse_lmac_phy_link_info_update(struct nse_hw *hw);
+
+static inline void nse_lmac_phy_lock(struct nse_hw *hw)
+{
+	nse_acquire_lock(&hw->port_info->lmac_phy_info.mtx);
+}
+
+static inline void nse_lmac_phy_unlock(struct nse_hw *hw)
+{
+	nse_release_lock(&hw->port_info->lmac_phy_info.mtx);
+}
+
 #endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index bcfc405fb7..32cb322e2e 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -462,6 +462,31 @@ nse_clean_adminq_subtask(struct nse_pf *pf)
 		nse_handle_aq_msg(pf);
 }
 
+static void
+nse_lmac_phy_subtask(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	int status;
+
+	if (pf->adapter_stopped || nse_is_reset_in_progress(hw))
+		return;
+
+	nse_lmac_phy_lock(hw);
+
+	if (lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO) {
+		status = nse_lmac_phy_link_info_update(hw);
+		if (status) {
+			lpinfo->link_info.link_status = 0;
+			lpinfo->link_info.link_speed = NSE_ETH_LINK_SPEED_UNKNOWN;
+		}
+
+		lpinfo->dyn_flags &= ~LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+	}
+
+	nse_lmac_phy_unlock(hw);
+}
+
 static void
 nse_service_task_complete(struct nse_pf *pf)
 {
@@ -480,6 +505,8 @@ nse_service_task(void *cb_arg)
 
 	nse_clean_adminq_subtask(pf);
 
+	nse_lmac_phy_subtask(pf);
+
 	/* Clear NSE_SERVICE_SCHED flag to allow scheduling next event */
 	nse_service_task_complete(pf);
 
@@ -1019,6 +1046,165 @@ nse_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static void
+nse_get_init_link_status(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+	int status;
+
+	nse_lmac_phy_lock(hw);
+
+	status = nse_lmac_phy_link_info_update(hw);
+
+	if (status) {
+		/* consider to be true */
+		hw->init_link_up = true;
+	} else {
+		if (hw->port_info->lmac_phy_info.link_info.link_status)
+			hw->init_link_up = true;
+		else
+			hw->init_link_up = false;
+	}
+
+	nse_lmac_phy_unlock(hw);
+}
+
+static inline int
+nse_atomic_read_link_status(struct rte_eth_dev *dev,
+			    struct rte_eth_link *link)
+{
+	struct rte_eth_link *src = &dev->data->dev_link;
+	struct rte_eth_link *dst = link;
+
+	/* NOTE: review for potential ordering optimization */
+	if (!__atomic_compare_exchange_n((uint64_t *)dst, (uint64_t *)dst,
+			*(uint64_t *)src, 0,
+			__ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST))
+		return -1;
+
+	return 0;
+}
+
+static int
+nse_atomic_write_link_status(struct rte_eth_dev *dev,
+			     struct rte_eth_link *link)
+{
+	struct rte_eth_link *dst = &dev->data->dev_link;
+	struct rte_eth_link *src = link;
+
+	/* NOTE: review for potential ordering optimization */
+	if (!__atomic_compare_exchange_n((uint64_t *)dst, (uint64_t *)dst,
+			*(uint64_t *)src, 0,
+			__ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST))
+		return -1;
+
+	return 0;
+}
+
+static int
+nse_link_update(struct rte_eth_dev *dev, int wait_to_complete)
+{
+#define CHECK_INTERVAL 100  /* 100ms */
+#define MAX_REPEAT_TIME 10  /* 1s (10 * 100ms) in total */
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct rte_eth_link link_new, link_old;
+	unsigned int rep_cnt = MAX_REPEAT_TIME;
+
+	nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+		  "[%s] wait_to_complete=%d", __func__, wait_to_complete);
+
+	memset(&link_new, 0, sizeof(link_new));
+	memset(&link_old, 0, sizeof(link_old));
+
+	nse_atomic_read_link_status(dev, &link_old);
+
+	if (wait_to_complete) {
+		nse_lmac_phy_lock(hw);
+
+		lpinfo->dyn_flags |= LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO;
+
+		(void)nse_service_task_schedule(pf);
+
+		nse_lmac_phy_unlock(hw);
+	} else {
+		link_new.link_status =
+			(lpinfo->link_info.link_status & NSE_ETH_LINK_UP) ?
+			RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
+
+		link_new.link_speed = nse_link_covert_to_rte_speed(hw,
+							lpinfo->link_info.link_speed);
+
+		goto out;
+	}
+
+	/* wait_to_complete */
+	do {
+		/* resolved by subtask */
+		if (!(lpinfo->dyn_flags & LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO)) {
+			link_new.link_status =
+				(lpinfo->link_info.link_status & NSE_ETH_LINK_UP) ?
+				RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
+
+			link_new.link_speed = nse_link_covert_to_rte_speed(hw,
+						lpinfo->link_info.link_speed);
+		} else {
+			link_new.link_status = RTE_ETH_LINK_DOWN;
+			link_new.link_speed = RTE_ETH_SPEED_NUM_NONE;
+		}
+
+		if (link_new.link_status == RTE_ETH_LINK_UP)
+			break;
+
+		rte_delay_ms(CHECK_INTERVAL);
+	} while (--rep_cnt);
+
+out:
+	if (link_new.link_status) {
+		link_new.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+		link_new.link_autoneg = RTE_ETH_LINK_SPEED_FIXED;
+	}
+
+	nse_atomic_write_link_status(dev, &link_new);
+
+	return 0;
+}
+
+static int
+nse_dev_set_link_up(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	nse_lmac_phy_lock(hw);
+
+	hw->port_info->lmac_phy_info.dyn_flags |=
+		(LMAC_PHY_DYN_FLAG_NEED_UPDATE_EPHY_STATUS |
+		 LMAC_PHY_DYN_FLAG_NEED_START_LINK_OR_AN |
+		 LMAC_PHY_DYN_FLAG_NEED_UPDATE_LINK_INFO);
+
+	nse_service_task_schedule(pf);
+
+	nse_lmac_phy_unlock(hw);
+
+	return 0;
+}
+
+static int
+nse_dev_set_link_down(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY);
+
+	return 0;
+}
+
 static int
 nse_dev_stop(struct rte_eth_dev *dev)
 {
@@ -1027,6 +1213,7 @@ nse_dev_stop(struct rte_eth_dev *dev)
 	struct nse_adapter *ad = nse_dev_adapter(dev);
 	struct rte_eth_dev_data *data = dev->data;
 	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
 	u16 i;
 
 	for (i = 0; i < data->nb_rx_queues; i++)
@@ -1038,6 +1225,11 @@ nse_dev_stop(struct rte_eth_dev *dev)
 	/* disable all queue interrupts */
 	nse_vsi_disable_queues_intr(pf->main_vsi, dev);
 
+	if (hw->init_link_up)
+		nse_dev_set_link_up(dev);
+	else
+		nse_dev_set_link_down(dev);
+
 	/* Clean datapath event and queue/vec mapping */
 	rte_intr_efd_disable(intr_handle);
 	rte_intr_vec_list_free(intr_handle);
@@ -1078,6 +1270,11 @@ nse_dev_start(struct rte_eth_dev *dev)
 		return ret;
 
 	pf->adapter_stopped = false;
+
+	nse_get_init_link_status(dev);
+
+	nse_dev_set_link_up(dev);
+
 	return 0;
 }
 
@@ -1442,7 +1639,10 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.dev_start = nse_dev_start,
 	.dev_stop = nse_dev_stop,
 	.dev_close = nse_dev_close,
+	.dev_set_link_up = nse_dev_set_link_up,
+	.dev_set_link_down = nse_dev_set_link_down,
 	.dev_infos_get = nse_dev_info_get,
+	.link_update = nse_link_update,
 	.dev_supported_ptypes_get = nse_dev_supported_ptypes_get,
 	.rx_queue_start = nse_rx_queue_start,
 	.rx_queue_stop = nse_rx_queue_stop,
diff --git a/drivers/net/nse/nse_lmac_phy.c b/drivers/net/nse/nse_lmac_phy.c
index 56ff41a3f6..0e6de164fa 100644
--- a/drivers/net/nse/nse_lmac_phy.c
+++ b/drivers/net/nse/nse_lmac_phy.c
@@ -1,11 +1,48 @@
 /* SPDX-License-Identifier: BSD-3-Clause */
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
+#include <ethdev_driver.h>
+
 #include "nse_devids.h"
 #include "nse_type.h"
 #include "nse_logs.h"
 #include "nse_common.h"
 
+static int
+nse_aq_test_phy_get_link_status(struct nse_hw *hw, u32 *ls, u32 *speed)
+{
+	struct nse_aq_desc desc;
+	int ret;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+			      NSE_AQ_OPC_FPGA_PHY_GET_LINK_STATUS);
+
+	desc.param0 = cpu_to_le32(hw->lan_id);
+
+	ret = nse_aq_send_cmd(hw, &desc, NULL, 0);
+	if (!ret) {
+		*ls = le32_to_cpu(desc.param0);
+		*speed = le32_to_cpu(desc.param1);
+	}
+
+	return ret;
+}
+
+static int
+nse_aq_eth_get_link_status(struct nse_hw *hw,
+			   struct nse_aqc_eth_get_link_status *lk_sts)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+			      NSE_AQ_OPC_ETH_GET_LINK_STATUS);
+
+	memset(lk_sts, 0, sizeof(*lk_sts));
+	nse_fill_dflt_aq_common_hdr(hw, &lk_sts->hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, lk_sts, sizeof(*lk_sts));
+}
+
 static int
 nse_aq_lmac_get_basic_cfg(struct nse_hw *hw,
 			  struct nse_aqc_lmac_get_set_basic_cfg *basic_cfg)
@@ -447,3 +484,135 @@ int nse_lmac_phy_init_early(struct nse_hw *hw)
 
 	return NSE_SUCCESS;
 }
+
+static int
+nse_test_phy_link_info_update(struct nse_hw *hw)
+{
+	struct nse_link_info *li;
+	u32 ls, speed;
+	int status;
+
+	li = &hw->port_info->lmac_phy_info.link_info;
+	li->link_status = 0;
+
+	status = nse_aq_test_phy_get_link_status(hw, &ls, &speed);
+	if (!status) {
+		/* update current link status information */
+		li->link_status = ls ? NSE_ETH_LINK_UP : 0;
+
+		switch (speed) {
+		case 1:
+			li->link_speed = NSE_ETH_LINK_SPEED_10MB;
+			break;
+		case 2:
+			li->link_speed = NSE_ETH_LINK_SPEED_100MB;
+			break;
+		case 3:
+			li->link_speed = NSE_ETH_LINK_SPEED_1000MB;
+			break;
+		default:
+			li->link_speed = NSE_ETH_LINK_SPEED_UNKNOWN;
+			break;
+		}
+
+		if (li->link_speed != NSE_ETH_LINK_SPEED_1000MB) {
+			nse_debug(hw, NSE_DBG_LMAC_PHY,
+				  "[%s] test_phy speed=0x%X, not 1000MB, consider link DOWN",
+				  __func__, li->link_speed);
+			li->link_status = 0;
+		}
+	}
+
+	return status;
+}
+
+int
+nse_lmac_phy_link_info_update(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	struct nse_link_info *li = &lpinfo->link_info;
+	struct nse_aqc_eth_get_link_status lk_sts;
+	int status;
+
+	nse_ftrace(hw, NSE_DBG_LMAC_PHY_DETAIL);
+
+	if (lpinfo->static_flags & LMAC_PHY_STATIC_FLAG_USE_TEST_PHY) {
+		status = nse_test_phy_link_info_update(hw);
+	} else if (lpinfo->static_flags & LMAC_PHY_STATIC_FLAG_CONSIDER_ALWAYS_LINK_UP) {
+		nse_debug(hw, NSE_DBG_LMAC_PHY_DETAIL,
+			  "[%s, %d] mac_type=%d, now consider always link UP and link speed=100G",
+			  __func__, __LINE__, hw->mac_type);
+
+		li->link_status = NSE_ETH_LINK_UP;
+		li->link_speed = NSE_ETH_LINK_SPEED_100GB;
+
+		status = NSE_SUCCESS;
+	} else {
+		status = nse_aq_eth_get_link_status(hw, &lk_sts);
+		if (!status) {
+			li->link_status = le32_to_cpu(lk_sts.link_status);
+			li->link_speed = le32_to_cpu(lk_sts.link_speed);
+		}
+	}
+
+	return status;
+}
+
+u32
+nse_link_covert_to_rte_speed(struct nse_hw *hw, u32 aq_speed)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	u32 ret = RTE_ETH_SPEED_NUM_NONE;
+
+	switch (aq_speed) {
+	case NSE_ETH_LINK_SPEED_10MB:
+		ret = RTE_ETH_SPEED_NUM_10M;
+		break;
+	case NSE_ETH_LINK_SPEED_100MB:
+		ret = RTE_ETH_SPEED_NUM_100M;
+		break;
+	case NSE_ETH_LINK_SPEED_1000MB:
+		ret = RTE_ETH_SPEED_NUM_1G;
+		break;
+	case NSE_ETH_LINK_SPEED_2500MB:
+		ret = RTE_ETH_SPEED_NUM_2_5G;
+		break;
+	case NSE_ETH_LINK_SPEED_5GB:
+		ret = RTE_ETH_SPEED_NUM_5G;
+		break;
+	case NSE_ETH_LINK_SPEED_10GB:
+		ret = RTE_ETH_SPEED_NUM_10G;
+		break;
+	case NSE_ETH_LINK_SPEED_20GB:
+		ret = RTE_ETH_SPEED_NUM_20G;
+		break;
+	case NSE_ETH_LINK_SPEED_25GB:
+		ret = RTE_ETH_SPEED_NUM_25G;
+		break;
+	case NSE_ETH_LINK_SPEED_40GB:
+		ret = RTE_ETH_SPEED_NUM_40G;
+		break;
+	case NSE_ETH_LINK_SPEED_50GB:
+		ret = RTE_ETH_SPEED_NUM_50G;
+		break;
+	case NSE_ETH_LINK_SPEED_100GB:
+		ret = RTE_ETH_SPEED_NUM_100G;
+		break;
+	case NSE_ETH_LINK_SPEED_200GB:
+		ret = RTE_ETH_SPEED_NUM_200G;
+		break;
+	case NSE_ETH_LINK_SPEED_400GB:
+	case NSE_ETH_LINK_SPEED_800GB:
+		ret = RTE_ETH_SPEED_NUM_400G;
+		break;
+	case NSE_ETH_LINK_SPEED_UNKNOWN:
+	default:
+		if (lpinfo->static_flags & LMAC_PHY_STATIC_FLAG_USE_TEST_PHY)
+			ret = RTE_ETH_SPEED_NUM_1G;
+		else
+			ret = RTE_ETH_SPEED_NUM_UNKNOWN;
+		break;
+	}
+
+	return ret;
+}
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index fe7ef32558..e91587af4c 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -678,6 +678,7 @@ struct nse_hw {
 
 	bool no_poll;
 	bool link_up;
+	bool init_link_up;
 
 	struct nse_aqm adminq; /* Also use it to acchieve PF mailboxq */
 };
-- 
2.51.0


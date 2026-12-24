Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636C6606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:42 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F29D440634;
	Thu, 24 Dec 2026 03:55:44 +0100 (CET)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by mails.dpdk.org (Postfix) with ESMTPS id 23CAD402CE
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:42 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080938tab034fe4
X-QQ-Originating-IP: 7cX5psoqXvCRZQ3GZk0PIfsYigmUnioI1E/UKdMGg1w=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2359198068547263219
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 26/29] net/nse: add VLAN filter and offload support
Date: Thu, 24 Dec 2026 10:54:29 +0800
Message-Id: <20261224025432.17972-27-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: ORoG649zOzA8RnlV5XEjuzxaYCo0A4stbVa5/xhI8byjZdFTeCOcBzf9
 JuMUKS9422KfD4OJsKTYrtF+kG2PbGVQI5hHLLJjF7yN9e/82lM8mtKsSMNmOD2rg0MyB2a
 gCnFAfPadyHQyntrPtDjf9PlxzOaj+FJV/C9O98ySgte9Y+EVFcCCuBqir5zvRbqKpP18Qw
 MFVCMHc8CBXMgxvq7ZPxhMs50ZIf2DyOuzVoGsyDjw2vHhNUXLopchieJZ5GoNCmKeyJgL8
 c7ERpNqc/m652RZmB1qOl0s417TE9sq/rj3xS77i4cjirtH138xlCRuZfupiK2CQ9sK2Q2p
 UyBFJNNR8DNYnXE8EAWK2jWhzBW4kX80KS1EF97mesDJDDo0DnQfoEbjh6YmvWzJ0rH93Lz
 59cE9JAjtTXcuCIwhCC/K/4xXhgXK9nbN+GpE/GXD/Pp2J47ZbFD0VdcsuuTkL2AKOpLU8/
 7pxnLAApB2pk3b2pZMZRU2BjJPtTlF61Orw3LEarl5pNShPu8N/0O6iE+GcsSwfD/i6YbVV
 bdwMERwG2ClMoGpNQN00G2nEzTqTOdnmBY3Wk+N3oMLFqdl1La6Up0QyVIt019hy2uzqNjw
 hdSxBDzGZtDRDySnwp2+dQom4VDU/Jge9Fr2AIRqHY6MOveNY37dE+np1hFaR1X5DcG4sig
 GgBnGZeE830hj14B8lKuDwJXuvwh8O9mhWH1Rc93rtoGNQjhEOdOU3+lKogZ8BGDzsWleMb
 vcNNhPOwel/VCTe1r+yhNpHnpusXaMTI3be8vb/05fULho1703U79cyJRjwfzp11rs8O6Z1
 RG8RBhDnTe0SJh1fNfr+DIkivexyCMRi8jJ4qyfLUl3j1t/olZOJ4yZvj9qxUR9kImicrxz
 snUa36GYdTCRp/W1DmYjdl1als8iPV98H8A1/kszSzXZTnhbSv+UtUZPqMcMt1dFfMgbt5n
 WbLxvMsFpCjQnzlClHq+3ct10GGLGj9QjPq/sE0qQ2NkRbMp+ssMnbT+crXjMkgJwAlQ6D1
 Be9zoQELVPWbrwr14jkFRe2xPRr1sXCsAcIPzuiqWIT1ZHWZTTtQaMl3aWUIU6GgSslSio+
 JhkzBbblysvFgln3yN/lfU=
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

Implement the vlan_filter_set, vlan_offload_set and vlan_pvid_set ethdev
callbacks for the main VSI.

Add a per-VSI VLAN operations table and VLAN library helpers to manage
VLAN filters, inner/outer VLAN stripping and insertion, VLAN pruning,
anti-spoofing and port VLAN configuration. Validate and store VLAN
filters in the main VSI VLAN list, and propagate them to the flex switch
or legacy switch tables.

Add VLAN rule handling to the switch and filter layers, including VLAN
and MAC-VLAN rules, and apply the configured VLAN offloads when the
device is started.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini    |   3 +
 doc/guides/nics/nse.rst             |   3 +-
 drivers/net/nse/meson.build         |   1 +
 drivers/net/nse/nse_ethdev.c        | 325 +++++++++++++-
 drivers/net/nse/nse_fltr.c          | 216 +++++++++
 drivers/net/nse/nse_fltr.h          |  10 +
 drivers/net/nse/nse_lib.c           | 168 ++++++-
 drivers/net/nse/nse_lib.h           |  12 +
 drivers/net/nse/nse_osdep.h         |   5 +
 drivers/net/nse/nse_switch.c        |  56 +++
 drivers/net/nse/nse_switch.h        |   2 +
 drivers/net/nse/nse_switch_legacy.c |  87 +++-
 drivers/net/nse/nse_switch_legacy.h |   4 +
 drivers/net/nse/nse_type.h          |  11 +
 drivers/net/nse/nse_vsi_vlan.c      | 652 ++++++++++++++++++++++++++++
 drivers/net/nse/nse_vsi_vlan.h      |  49 +++
 16 files changed, 1596 insertions(+), 8 deletions(-)
 create mode 100644 drivers/net/nse/nse_vsi_vlan.c
 create mode 100644 drivers/net/nse/nse_vsi_vlan.h

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index b5bdcc25ba..1ce96611fd 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -18,6 +18,9 @@ Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
 Multicast MAC filter = Y
+VLAN filter          = Y
+VLAN offload         = Y
+QinQ offload         = Y
 L3 checksum offload  = Y
 L4 checksum offload  = Y
 Inner L3 checksum    = P
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index a03e5d70f5..74a72eb6a5 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -21,11 +21,12 @@ Features
 - Interrupt mode for RX
 - Link state information
 - Link status change events
-- MAC filtering
+- MAC/VLAN filtering
 - Promiscuous mode
 - Multicast mode
 - Port hardware statistics
 - Extended statistics
+- VLAN/QinQ stripping and inserting
 
 Configuration
 -------------
diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 67c4ea9186..f201d13733 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -17,6 +17,7 @@ sources = files(
         'nse_fltr.c',
         'nse_rxtx.c',
         'nse_lan_tx_rx.c',
+        'nse_vsi_vlan.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 885d462efd..13791483b8 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -21,6 +21,7 @@
 #include "nse_switch.h"
 #include "nse_fltr.h"
 #include "nse_lib.h"
+#include "nse_vsi_vlan.h"
 #include "nse_rxtx.h"
 
 #define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
@@ -1034,6 +1035,317 @@ nse_set_mc_addr_list(struct rte_eth_dev *dev,
 	return ret;
 }
 
+/* Find out specific VLAN filter */
+static struct nse_vlan_filter *
+nse_find_vlan_filter(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_vlan_filter *f;
+
+	TAILQ_FOREACH(f, &vsi->main_vsi_vlan_list, next) {
+		if (vlan->tpid == f->vlan_info.vlan.tpid &&
+		    vlan->vid == f->vlan_info.vlan.vid)
+			return f;
+	}
+
+	return NULL;
+}
+
+static int
+nse_add_vlan_filter(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_vsi_vlan_ops *vlan_ops;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vlan_filter *f;
+	int ret = 0;
+
+	if (vsi->type != NSE_VSI_PF) {
+		nse_err(hw, "[%s] this func only for PF-main-VSI, not vsi_type=%d, idx=%d",
+			__func__, (int)vsi->type, vsi->idx);
+		return -EINVAL;
+	}
+
+	if (!nse_validate_vlan(vsi, vlan))
+		return -EINVAL;
+
+	if (vlan->vid > RTE_ETHER_MAX_VLAN_ID)
+		return -EINVAL;
+
+	/* If it's added and configured, return. */
+	f = nse_find_vlan_filter(vsi, vlan);
+	if (f) {
+		PMD_DRV_LOG(INFO, "This VLAN filter already exists.");
+		return 0;
+	}
+
+	if (!vsi->vlan_anti_spoof_on && !vsi->vlan_filter_on)
+		return 0;
+
+	f = rte_zmalloc(NULL, sizeof(*f), 0);
+	if (!f) {
+		PMD_DRV_LOG(ERR, "failed to allocate memory");
+		return -ENOMEM;
+	}
+
+	vlan_ops = nse_get_compat_vsi_vlan_ops(vsi);
+
+	/* Add the vlan */
+	ret = vlan_ops->add_vlan(vsi, vlan);
+	if (ret) {
+		PMD_DRV_LOG(ERR, "Failed to add VLAN filter, ret=%d", ret);
+		rte_free(f);
+		return ret;
+	}
+
+	f->vlan_info.vlan.tpid = vlan->tpid;
+	f->vlan_info.vlan.vid = vlan->vid;
+	TAILQ_INSERT_TAIL(&vsi->main_vsi_vlan_list, f, next);
+	vsi->main_vsi_vlan_num++;
+
+	return 0;
+}
+
+static int
+nse_remove_vlan_filter(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_vsi_vlan_ops *vlan_ops;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vlan_filter *f;
+	int ret;
+
+	if (vsi->type != NSE_VSI_PF) {
+		nse_err(hw, "[%s] this func only for PF-main-VSI, not vsi_type=%d, idx=%d",
+			__func__, (int)vsi->type, vsi->idx);
+		return -EINVAL;
+	}
+
+	if (!nse_validate_vlan(vsi, vlan))
+		return -EINVAL;
+
+	if (vlan->vid > RTE_ETHER_MAX_VLAN_ID)
+		return -EINVAL;
+
+	/* Can't find it, return an error */
+	f = nse_find_vlan_filter(vsi, vlan);
+	if (!f)
+		return -ENOENT;
+
+	vlan_ops = nse_get_compat_vsi_vlan_ops(vsi);
+
+	ret = vlan_ops->del_vlan(vsi, vlan);
+	if (ret) {
+		PMD_DRV_LOG(ERR, "Failed to remove VLAN filter, ret=%d", ret);
+		return -EINVAL;
+	}
+
+	/* Remove the vlan id from vlan list */
+	TAILQ_REMOVE(&vsi->main_vsi_vlan_list, f, next);
+	rte_free(f);
+	vsi->main_vsi_vlan_num--;
+
+	return 0;
+}
+
+static int
+nse_vlan_filter_set(struct rte_eth_dev *dev, uint16_t vlan_id, int on)
+{
+	struct nse_vlan vlan = NSE_VLAN(RTE_ETHER_TYPE_VLAN, vlan_id, 0);
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	int ret;
+
+	PMD_INIT_FUNC_TRACE();
+
+	/**
+	 * Vlan 0 is the generic filter for untagged packets
+	 * and can't be removed or added by user.
+	 */
+	if (vlan_id == 0)
+		return 0;
+
+	if (on) {
+		ret = nse_add_vlan_filter(vsi, &vlan);
+		if (ret)
+			PMD_DRV_LOG(ERR, "Failed to add vlan filter, ret=%d", ret);
+	} else {
+		ret = nse_remove_vlan_filter(vsi, &vlan);
+		if (ret)
+			PMD_DRV_LOG(ERR, "Failed to remove vlan filter, ret=%d", ret);
+	}
+
+	return ret;
+}
+
+/* Configure vlan filter on or off */
+static int
+nse_vsi_config_vlan_filter(struct nse_vsi *vsi, bool on)
+{
+	struct nse_vsi_vlan_ops *vlan_ops = nse_get_compat_vsi_vlan_ops(vsi);
+	struct nse_hw *hw = vsi->hw;
+	int ret;
+
+	if (on)
+		ret = vlan_ops->ena_rx_filtering(vsi);
+	else
+		ret = vlan_ops->dis_rx_filtering(vsi);
+
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: %s(vsi idx=%d)",
+			__func__, on ? "ena_rx_filtering" : "dis_rx_filtering",
+			vsi->idx);
+		return -EIO;
+	}
+
+	/* consist with other drivers, allow untagged packet when vlan filter on */
+	if (on)
+		ret = nse_vsi_add_vlan_zero(vsi);
+	else
+		ret = nse_vsi_del_vlan_zero(vsi);
+
+	return ret;
+}
+
+static int
+nse_vsi_config_vlan_outer_stripping(struct nse_vsi *vsi, bool ena)
+{
+	int ret;
+
+	if (ena)
+		ret = nse_vsi_ena_outer_stripping(vsi,
+						  vsi->pf->stag_ethertype);
+	else
+		ret = nse_vsi_dis_outer_stripping(vsi);
+
+	return ret;
+}
+
+static int
+nse_vsi_config_vlan_inner_stripping(struct nse_vsi *vsi, bool ena)
+{
+	int ret;
+
+	if (ena)
+		ret = nse_vsi_ena_inner_stripping(vsi, ETH_P_8021Q);
+	else
+		ret = nse_vsi_dis_inner_stripping(vsi);
+
+	return ret;
+}
+
+static int
+nse_vlan_offload_set(struct rte_eth_dev *dev, int mask)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	struct rte_eth_rxmode *rxmode;
+	int ret;
+
+	rxmode = &dev->data->dev_conf.rxmode;
+
+	if (mask & RTE_ETH_VLAN_FILTER_MASK) {
+		if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_VLAN_FILTER)
+			ret = nse_vsi_config_vlan_filter(vsi, true);
+		else
+			ret = nse_vsi_config_vlan_filter(vsi, false);
+		if (ret)
+			return ret;
+	}
+
+	if (mask & RTE_ETH_VLAN_STRIP_MASK) {
+		if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP)
+			ret = nse_vsi_config_vlan_outer_stripping(vsi, true);
+		else
+			ret = nse_vsi_config_vlan_outer_stripping(vsi, false);
+		if (ret)
+			return ret;
+	}
+
+	if (mask & RTE_ETH_QINQ_STRIP_MASK) {
+		if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_QINQ_STRIP)
+			ret = nse_vsi_config_vlan_inner_stripping(vsi, true);
+		else
+			ret = nse_vsi_config_vlan_inner_stripping(vsi, false);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int
+nse_vlan_pvid_set(struct rte_eth_dev *dev, uint16_t pvid, int on)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_vlan port_vlan = { 0 };
+	struct nse_hw *hw = nse_dev_hw(dev);
+	int ret = 0;
+
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID)) {
+		nse_err(hw, "[%s] BAD: this mac_type does not support port-based VLAN",
+			__func__);
+		return -ENOTSUP;
+	}
+
+	if (on) {
+		if (!pvid)
+			return -EINVAL;
+
+		port_vlan.tpid = vsi->pf->stag_ethertype;
+		port_vlan.vid = pvid;
+		port_vlan.prio = 0;
+
+		ret = nse_vsi_set_outer_port_vlan(vsi, &port_vlan);
+		if (ret) {
+			nse_err(hw, "[%s] FAIL: vsi_set_outer_port_vlan(), ret=%d",
+				__func__, ret);
+			return ret;
+		}
+
+		vsi->vlan_tx_flag = NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG1;
+
+		if (data->dev_conf.rxmode.offloads &
+		    (RTE_ETH_RX_OFFLOAD_VLAN_STRIP | RTE_ETH_RX_OFFLOAD_QINQ_STRIP))
+			nse_vsi_ena_inner_stripping(vsi, ETH_P_8021Q);
+		else
+			nse_vsi_dis_inner_stripping(vsi);
+
+		if (data->dev_conf.txmode.offloads &
+		    (RTE_ETH_TX_OFFLOAD_VLAN_INSERT | RTE_ETH_TX_OFFLOAD_QINQ_INSERT))
+			nse_vsi_ena_inner_insertion(vsi, ETH_P_8021Q);
+	} else {
+		/* this is a trick before calling the following functions .... */
+		vsi->info.stag_port_based = 0;
+		vsi->info.stag_port_based_tci = 0;
+
+		if (data->dev_conf.rxmode.offloads &
+		    (RTE_ETH_RX_OFFLOAD_VLAN_STRIP | RTE_ETH_RX_OFFLOAD_QINQ_STRIP)) {
+			nse_vsi_ena_outer_stripping(vsi, vsi->pf->stag_ethertype);
+
+			if (data->dev_conf.rxmode.offloads &
+			    RTE_ETH_RX_OFFLOAD_QINQ_STRIP)
+				nse_vsi_ena_inner_stripping(vsi, ETH_P_8021Q);
+		} else {
+			nse_vsi_dis_outer_stripping(vsi);
+			nse_vsi_dis_inner_stripping(vsi);
+		}
+
+		if (data->dev_conf.txmode.offloads &
+		    (RTE_ETH_TX_OFFLOAD_VLAN_INSERT | RTE_ETH_TX_OFFLOAD_QINQ_INSERT)) {
+			nse_vsi_ena_outer_insertion(vsi, vsi->pf->stag_ethertype);
+
+			vsi->vlan_tx_flag = NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG2;
+
+			if (data->dev_conf.txmode.offloads &
+			    RTE_ETH_TX_OFFLOAD_QINQ_INSERT)
+				nse_vsi_ena_inner_insertion(vsi, ETH_P_8021Q);
+		} else {
+			nse_vsi_dis_outer_insertion(vsi);
+			nse_vsi_dis_inner_insertion(vsi);
+		}
+	}
+
+	return ret;
+}
+
 void
 nse_set_no_poll(struct nse_hw *hw, bool link_change)
 {
@@ -2050,7 +2362,7 @@ nse_dev_start(struct rte_eth_dev *dev)
 	struct nse_vsi *vsi = ad->pf.main_vsi;
 	struct nse_pf *pf = &ad->pf;
 	u32 max_frame_size;
-	int ret;
+	int mask, ret;
 
 	if (!vsi)
 		return -ENODEV;
@@ -2072,6 +2384,14 @@ nse_dev_start(struct rte_eth_dev *dev)
 	if (ret)
 		return ret;
 
+	mask = RTE_ETH_VLAN_STRIP_MASK | RTE_ETH_VLAN_FILTER_MASK |
+		RTE_ETH_QINQ_STRIP_MASK;
+	ret = nse_vlan_offload_set(dev, mask);
+	if (ret) {
+		PMD_DRV_LOG(ERR, "Unable to set VLAN offload, ret=%d", ret);
+		return ret;
+	}
+
 	pf->adapter_stopped = false;
 
 	nse_get_init_link_status(dev);
@@ -2533,6 +2853,9 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.mac_addr_add = nse_macaddr_add,
 	.mac_addr_remove = nse_macaddr_remove,
 	.set_mc_addr_list = nse_set_mc_addr_list,
+	.vlan_filter_set = nse_vlan_filter_set,
+	.vlan_offload_set = nse_vlan_offload_set,
+	.vlan_pvid_set = nse_vlan_pvid_set,
 	.promiscuous_enable = nse_promisc_enable,
 	.promiscuous_disable = nse_promisc_disable,
 	.allmulticast_enable = nse_allmulti_enable,
diff --git a/drivers/net/nse/nse_fltr.c b/drivers/net/nse/nse_fltr.c
index 028c1fd2ce..a7b2f45f03 100644
--- a/drivers/net/nse/nse_fltr.c
+++ b/drivers/net/nse/nse_fltr.c
@@ -296,6 +296,222 @@ nse_fltr_remove_mac(struct nse_vsi *vsi, const u8 *mac,
 	return status;
 }
 
+static int
+nse_fltr_add_vlan_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	return nse_add_vlan_rule(vsi->hw, list);
+}
+
+static int
+nse_fltr_remove_vlan_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	return nse_remove_rule_list(vsi->hw, list,
+				     RTE_BIT32(NSE_SW_LKUP_VLAN));
+}
+
+static int
+nse_fltr_add_mac_vlan_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	return nse_add_mac_vlan_rule(vsi->hw, list);
+}
+
+static int
+nse_fltr_remove_mac_vlan_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	return nse_remove_rule_list(vsi->hw, list,
+				     RTE_BIT32(NSE_SW_LKUP_MAC_VLAN));
+}
+
+static int
+nse_fltr_add_vlan_to_list(struct nse_vsi *vsi, struct list_head *list,
+			  struct nse_vlan *vlan)
+{
+	struct nse_fltr_info info = { 0 };
+
+	info.sw_id = vsi->port_info->sw_id;
+	info.lkup_type = NSE_SW_LKUP_VLAN;
+	info.fltr_act = NSE_FWD_TO_VSI;
+	info.vsi_handle = vsi->idx;
+	info.l_data.vlan.vlan_id = vlan->vid;
+	info.l_data.vlan.tpid = vlan->tpid;
+	info.l_data.vlan.tpid_valid = true;
+
+	return nse_fltr_add_entry_to_list(&info, list);
+}
+
+static int
+nse_fltr_add_mac_vlan_to_list(struct nse_vsi *vsi, struct list_head *list,
+			      const u8 *mac, u16 vlan_id,
+			      enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_fltr_info info = { 0 };
+
+	if (!is_valid_ether_addr(mac) ||
+	    is_broadcast_ether_addr(mac) || !vlan_id)
+		return NSE_ERR_PARAM;
+
+	info.sw_id = vsi->port_info->sw_id;
+	info.lkup_type = NSE_SW_LKUP_MAC_VLAN;
+	info.fltr_act = act_type;
+	info.vsi_handle = vsi->idx;
+	info.l_data.mac_vlan.vlan_id = vlan_id;
+	ether_addr_copy(info.l_data.mac_vlan.mac_addr, mac);
+
+	return nse_fltr_add_entry_to_list(&info, list);
+}
+
+static int
+nse_fltr_prepare_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan,
+		      int (*vlan_action)(struct nse_vsi *, struct list_head *))
+{
+	struct list_head tmp_list;
+	int status;
+
+	init_list_head(&tmp_list);
+
+	status = nse_fltr_add_vlan_to_list(vsi, &tmp_list, vlan);
+	if (status) {
+		nse_fltr_free_list(&tmp_list);
+		return status;
+	}
+
+	status = vlan_action(vsi, &tmp_list);
+	nse_fltr_free_list(&tmp_list);
+
+	return status;
+}
+
+static int
+nse_fltr_prepare_mac_vlan(struct nse_vsi *vsi, const u8 *mac, u16 vlan_id,
+			  enum nse_sw_fwd_act_type act_type,
+			  int (*mac_vlan_action)(struct nse_vsi *,
+						 struct list_head *))
+{
+	struct list_head tmp_list;
+	int status;
+
+	init_list_head(&tmp_list);
+
+	status = nse_fltr_add_mac_vlan_to_list(vsi, &tmp_list, mac, vlan_id,
+					       act_type);
+	if (status) {
+		nse_fltr_free_list(&tmp_list);
+		return status;
+	}
+
+	status = mac_vlan_action(vsi, &tmp_list);
+	nse_fltr_free_list(&tmp_list);
+
+	return status;
+}
+
+static int
+nse_fltr_add_vlan_flex(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	return nse_fltr_prepare_vlan(vsi, vlan, nse_fltr_add_vlan_list);
+}
+
+static int
+nse_fltr_add_vlan_legacy(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	status = nse_legacy_sw_add_vlan(hw, vlan->vid, vsi->idx);
+	if (status && status != NSE_ERR_ALREADY_EXISTS) {
+		nse_err_s(hw, status,
+			  "[%s] Failed to add vlan filter", __func__);
+		return status;
+	} else if (status == NSE_ERR_ALREADY_EXISTS) {
+		nse_warn(hw,
+			 "[%s] vlan id(%d) is already added to vsi(%d)",
+			 __func__, vlan->vid, vsi->vsi_abs_num);
+	}
+
+	return NSE_SUCCESS;
+}
+
+/* Add a VLAN filter */
+int
+nse_fltr_add_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_add_vlan_flex(vsi, vlan);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_add_vlan_legacy(vsi, vlan);
+
+	return NSE_SUCCESS;
+}
+
+/* Add a MAC VLAN filter */
+int
+nse_fltr_add_mac_vlan(struct nse_vsi *vsi, const u8 *mac, u16 vlan_id,
+		      enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return NSE_SUCCESS;
+
+	return nse_fltr_prepare_mac_vlan(vsi, mac, vlan_id, act_type,
+					 nse_fltr_add_mac_vlan_list);
+}
+
+static int
+nse_fltr_remove_vlan_flex(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	return nse_fltr_prepare_vlan(vsi, vlan, nse_fltr_remove_vlan_list);
+}
+
+static int
+nse_fltr_remove_vlan_legacy(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	status = nse_legacy_sw_remove_vlan(hw, vlan->vid, vsi->idx);
+	if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+		nse_err_s(hw, status,
+			  "[%s] Failed to remove vlan filter", __func__);
+		return status;
+	} else if (status == NSE_ERR_DOES_NOT_EXIST) {
+		nse_warn(hw, "[%s] vlan id(%d) is not existed in vsi(%d)",
+			 __func__, vlan->vid, vsi->vsi_abs_num);
+	}
+
+	return NSE_SUCCESS;
+}
+
+/* Remove a VLAN filter */
+int
+nse_fltr_remove_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_remove_vlan_flex(vsi, vlan);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_remove_vlan_legacy(vsi, vlan);
+
+	return NSE_SUCCESS;
+}
+
+/* Remove a MAC VLAN filter */
+int
+nse_fltr_remove_mac_vlan(struct nse_vsi *vsi, const u8 *mac, u16 vlan_id,
+			 enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return NSE_SUCCESS;
+
+	return nse_fltr_prepare_mac_vlan(vsi, mac, vlan_id, act_type,
+					 nse_fltr_remove_mac_vlan_list);
+}
+
 static int
 nse_fltr_add_mac_and_broadcast_flex(struct nse_vsi *vsi, const u8 *mac,
 				    enum nse_sw_fwd_act_type act_type)
diff --git a/drivers/net/nse/nse_fltr.h b/drivers/net/nse/nse_fltr.h
index 1497b2760d..7daee5ed9e 100644
--- a/drivers/net/nse/nse_fltr.h
+++ b/drivers/net/nse/nse_fltr.h
@@ -11,8 +11,18 @@ int
 nse_fltr_add_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
 			       enum nse_sw_fwd_act_type act_type);
 int
+nse_fltr_add_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+int
+nse_fltr_add_mac_vlan(struct nse_vsi *vsi, const u8 *mac, u16 vlan_id,
+		      enum nse_sw_fwd_act_type act_type);
+int
 nse_fltr_remove_mac(struct nse_vsi *vsi, const u8 *mac,
 		    enum nse_sw_fwd_act_type act_type);
+int
+nse_fltr_remove_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+int
+nse_fltr_remove_mac_vlan(struct nse_vsi *vsi, const u8 *mac, u16 vlan_id,
+			 enum nse_sw_fwd_act_type act_type);
 void
 nse_fltr_cfg_sw_lldp(struct nse_vsi *vsi, bool tx, bool create);
 void
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 13a9bf6c68..f26e39e29a 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -13,6 +13,7 @@
 #include "nse_lib.h"
 #include "nse_common.h"
 #include "nse_hw_reg.h"
+#include "nse_vsi_vlan.h"
 
 const char *nse_vsi_type_str(enum nse_vsi_type vsi_type)
 {
@@ -879,6 +880,9 @@ nse_vsi_alloc(struct nse_pf *pf, enum nse_vsi_type vsi_type)
 	/* set fixed right after vsi allocated */
 	vsi->sw_conf.lan_tx_use_cq = pf->sw_conf.lan_tx_use_cq;
 
+	vsi->vlan_anti_spoof_on = 0;
+	vsi->vlan_filter_on = 1;
+
 	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_ONLY_HANDLE_L2TAG1))
 		vsi->vlan_tx_flag = NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG1;
 	else
@@ -1819,7 +1823,7 @@ nse_free_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
 	return status;
 }
 
-static int
+int
 nse_update_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
 {
 	if (!nse_is_vsi_valid(hw, vsi_handle))
@@ -2152,6 +2156,8 @@ nse_vsi_setup(struct nse_pf *pf, enum nse_vsi_type type)
 
 	nse_vsi_map_rings_to_vectors_default(vsi);
 
+	nse_vsi_init_vlan_ops(vsi);
+
 	status = nse_cfg_vsi_lan(vsi);
 	if (status) {
 		nse_err_s(hw, status, "FAIL: cfg_vsi_lan()");
@@ -2388,3 +2394,163 @@ void nse_vsi_l2_ctrl_clear_rx_bam(struct nse_vsi_ctx *ctx)
 {
 	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_BAM);
 }
+
+void
+nse_vsi_ctx_set_vlan_antispoof(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.tpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_VLAN_ANTI_SPOOF);
+}
+
+void
+nse_vsi_ctx_clear_vlan_antispoof(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.tpp_per_vsi_ctxt &= cpu_to_le32(~NSE_AQ_VSI_SW_FLAG_TPP_VLAN_ANTI_SPOOF);
+}
+
+void
+nse_vsi_ctx_set_vlan_rx_filter(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_RPP_RX_PRUNE);
+	ctx->info.tpp_per_vsi_ctxt |= cpu_to_le32(NSE_AQ_VSI_SW_FLAG_TPP_RX_PRUNE);
+}
+
+void
+nse_vsi_ctx_clear_vlan_rx_filter(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rpp_per_vsi_ctxt &= cpu_to_le32(~NSE_AQ_VSI_SW_FLAG_RPP_RX_PRUNE);
+	ctx->info.tpp_per_vsi_ctxt &= cpu_to_le32(~NSE_AQ_VSI_SW_FLAG_TPP_RX_PRUNE);
+}
+
+/**
+ * nse_vsi_l2_ctrl_set_rx_vaccept - turn on VACCEPT in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void
+nse_vsi_l2_ctrl_set_rx_vaccept(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt |= cpu_to_le32(NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VACCEPT);
+}
+
+/**
+ * nse_vsi_l2_ctrl_clear_rx_vaccept - turn off VACCEPT in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void
+nse_vsi_l2_ctrl_clear_rx_vaccept(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_VACCEPT);
+}
+
+/**
+ * nse_vsi_l2_ctrl_set_rx_aupe - turn on AUPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void
+nse_vsi_l2_ctrl_set_rx_aupe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt |= cpu_to_le32(NSE_AQ_VSI_L2_CTRL_FLAG_RSW_AUPE);
+}
+
+/**
+ * nse_vsi_l2_ctrl_clear_rx_aupe - turn off AUPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void
+nse_vsi_l2_ctrl_clear_rx_aupe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_AUPE);
+}
+
+static int
+nse_vsi_add_vlan_zero_flex(struct nse_vsi *vsi)
+{
+	struct nse_vsi_vlan_ops *vlan_ops = nse_get_compat_vsi_vlan_ops(vsi);
+	struct nse_vlan vlan;
+	int err;
+
+	vlan = NSE_VLAN(vsi->pf->stag_ethertype, 0, 0);
+	err = vlan_ops->add_vlan(vsi, &vlan);
+	if (err && err != -EEXIST)
+		return err;
+
+	return 0;
+}
+
+static int
+nse_vsi_add_vlan_zero_legacy(struct nse_vsi *vsi)
+{
+	return nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_set_rx_aupe);
+}
+
+int
+nse_vsi_add_vlan_zero(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_vsi_add_vlan_zero_flex(vsi);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		err = nse_vsi_add_vlan_zero_legacy(vsi);
+
+	return err;
+}
+
+static int
+nse_vsi_del_vlan_zero_flex(struct nse_vsi *vsi)
+{
+	struct nse_vsi_vlan_ops *vlan_ops = nse_get_compat_vsi_vlan_ops(vsi);
+	struct nse_vlan vlan;
+	int err;
+
+	vlan = NSE_VLAN(vsi->pf->stag_ethertype, 0, 0);
+	err = vlan_ops->del_vlan(vsi, &vlan);
+	if (err && err != -EEXIST)
+		return err;
+
+	/* when deleting the last VLAN filter, make sure to disable the VLAN
+	 * promisc mode so the filter isn't left by accident
+	 */
+	err = nse_clear_vsi_promisc(vsi->hw, vsi->idx,
+				    NSE_MCAST_VLAN_PROMISC_BITS, 0);
+	if (err)
+		return err;
+
+	return 0;
+}
+
+static int
+nse_vsi_del_vlan_zero_legacy(struct nse_vsi *vsi)
+{
+	int err;
+
+	err = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_clear_rx_aupe);
+	if (err)
+		return err;
+
+	return 0;
+}
+
+int
+nse_vsi_del_vlan_zero(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_vsi_del_vlan_zero_flex(vsi);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		err = nse_vsi_del_vlan_zero_legacy(vsi);
+
+	return err;
+}
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index 48c6e67c65..bd6e23b839 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -83,6 +83,8 @@ bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle);
 u16 nse_get_hw_vsi_num(struct nse_hw *hw, u16 vsi_handle);
 struct nse_vsi_ctx *nse_get_vsi_ctx(struct nse_hw *hw, u16 vsi_handle);
 int nse_vsi_cfg_rx_max(struct nse_vsi *vsi, u32 rxmax);
+int nse_update_vsi(struct nse_hw *hw, u16 vsi_handle,
+		   struct nse_vsi_ctx *vsi_ctx);
 void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi);
 void nse_vsi_release_all(struct nse_pf *pf);
 void nse_vsi_dis_irq(struct nse_vsi *vsi);
@@ -98,5 +100,15 @@ void nse_vsi_l2_ctrl_set_rx_mpe(struct nse_vsi_ctx *ctx);
 void nse_vsi_l2_ctrl_clear_rx_mpe(struct nse_vsi_ctx *ctx);
 void nse_vsi_l2_ctrl_set_rx_bam(struct nse_vsi_ctx *ctx);
 void nse_vsi_l2_ctrl_clear_rx_bam(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_set_rx_vaccept(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_clear_rx_vaccept(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_set_rx_aupe(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_clear_rx_aupe(struct nse_vsi_ctx *ctx);
+void nse_vsi_ctx_set_vlan_antispoof(struct nse_vsi_ctx *ctx);
+void nse_vsi_ctx_clear_vlan_antispoof(struct nse_vsi_ctx *ctx);
+void nse_vsi_ctx_set_vlan_rx_filter(struct nse_vsi_ctx *ctx);
+void nse_vsi_ctx_clear_vlan_rx_filter(struct nse_vsi_ctx *ctx);
+int nse_vsi_add_vlan_zero(struct nse_vsi *vsi);
+int nse_vsi_del_vlan_zero(struct nse_vsi *vsi);
 
 #endif /* !_NSE_LIB_H_ */
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 6c5ab64bdc..9cc4a94e31 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -106,6 +106,11 @@ writeq(uint64_t value, volatile void *addr)
 #define ETH_P_8021AD     0x88A8
 #endif
 
+#define VLAN_PRIO_MASK		0xe000 /* Priority Code Point */
+#define VLAN_PRIO_SHIFT		13
+#define VLAN_CFI_MASK		0x1000 /* Canonical Format Indicator */
+#define VLAN_VID_MASK		0x0fff /* VLAN Identifier */
+
 #ifndef ETH_P_LLDP
 #define ETH_P_LLDP       0x88CC
 #endif
diff --git a/drivers/net/nse/nse_switch.c b/drivers/net/nse/nse_switch.c
index 775da59627..ca2ee5cf03 100644
--- a/drivers/net/nse/nse_switch.c
+++ b/drivers/net/nse/nse_switch.c
@@ -1099,6 +1099,62 @@ int nse_add_eth_mac_rule(struct nse_hw *hw, struct list_head *em_list)
 	return NSE_SUCCESS;
 }
 
+/**
+ * nse_add_vlan_rule - Add VLAN based filter rule
+ * @hw: pointer to the hardware structure
+ * @v_list: list of VLAN entries and forwarding information
+ */
+int
+nse_add_vlan_rule(struct nse_hw *hw, struct list_head *v_list)
+{
+	struct nse_fltr_list_entry *v_list_itr;
+	struct nse_lut_info *lut;
+
+	if (!v_list || !hw)
+		return NSE_ERR_PARAM;
+
+	lut = &hw->switch_info->lut_list[NSE_SW_LKUP_VLAN];
+	list_for_each_entry(v_list_itr, v_list, list_entry) {
+		if (v_list_itr->fltr_info.lkup_type != NSE_SW_LKUP_VLAN)
+			return NSE_ERR_PARAM;
+
+		v_list_itr->status = nse_add_rule_internal(hw, lut,
+							   v_list_itr);
+		if (v_list_itr->status)
+			return v_list_itr->status;
+	}
+
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_add_mac_vlan_rule - Add MAC and VLAN pair based filter rule
+ * @hw: pointer to the hardware structure
+ * @mv_list: list of MAC and VLAN filters
+ */
+int
+nse_add_mac_vlan_rule(struct nse_hw *hw, struct list_head *mv_list)
+{
+	struct nse_fltr_list_entry *mv_list_itr;
+	struct nse_lut_info *lut;
+
+	if (!mv_list || !hw)
+		return NSE_ERR_PARAM;
+
+	lut = &hw->switch_info->lut_list[NSE_SW_LKUP_MAC_VLAN];
+	list_for_each_entry(mv_list_itr, mv_list, list_entry) {
+		if (mv_list_itr->fltr_info.lkup_type != NSE_SW_LKUP_MAC_VLAN)
+			return NSE_ERR_PARAM;
+
+		mv_list_itr->status = nse_add_rule_internal(hw, lut,
+							    mv_list_itr);
+		if (mv_list_itr->status)
+			return mv_list_itr->status;
+	}
+
+	return NSE_SUCCESS;
+}
+
 /**
  * nse_rem_update_vsi_list
  * @hw: pointer to the hardware structure
diff --git a/drivers/net/nse/nse_switch.h b/drivers/net/nse/nse_switch.h
index 3c42175c87..76ec859c86 100644
--- a/drivers/net/nse/nse_switch.h
+++ b/drivers/net/nse/nse_switch.h
@@ -165,6 +165,8 @@ void nse_cleanup_sw_fltr_mgmt(struct nse_hw *hw);
 
 int nse_add_mac_rule(struct nse_hw *hw, struct list_head *m_list);
 int nse_add_eth_mac_rule(struct nse_hw *hw, struct list_head *em_list);
+int nse_add_vlan_rule(struct nse_hw *hw, struct list_head *v_list);
+int nse_add_mac_vlan_rule(struct nse_hw *hw, struct list_head *mv_list);
 int nse_remove_rule_list(struct nse_hw *hw, struct list_head *list,
 			 u32 allowed_types);
 void nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle);
diff --git a/drivers/net/nse/nse_switch_legacy.c b/drivers/net/nse/nse_switch_legacy.c
index 2cf6ebdb63..4cd25daea8 100644
--- a/drivers/net/nse/nse_switch_legacy.c
+++ b/drivers/net/nse/nse_switch_legacy.c
@@ -343,6 +343,83 @@ nse_legacy_sw_sync_vlan_table(struct nse_hw *hw)
 	return status;
 }
 
+int
+nse_legacy_sw_add_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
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
+	if (!nse_is_vsi_valid(hw, vsi_handle)) {
+		nse_err(hw, "[%s] invalid vsi handle", __func__);
+		return NSE_ERR_PARAM;
+	}
+
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+
+	nse_acquire_lock(&sw->vlan_tbl_lock);
+
+	/* If found, update the VSI list. */
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (!(sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE))
+			continue;
+
+		if (vid != sw->vlan_table[i].vid)
+			continue;
+
+		if (!(sw->vlan_table[i].vsi_list & BIT_ULL(hw_vsi_id))) {
+			sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED;
+			sw->vlan_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
+
+			nse_debug(hw, NSE_DBG_SW,
+				  "Start to update vlan fltr into legacy switch:");
+			nse_debug(hw, NSE_DBG_SW,
+				  "\t vlan id: %d, vlan entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+				  vid, i, sw->vlan_table[i].vsi_list, hw_vsi_id);
+
+			status = nse_legacy_sw_sync_vlan_table(hw);
+		} else {
+			status = NSE_ERR_ALREADY_EXISTS;
+		}
+
+		goto unlock;
+	}
+
+	/* Not found, allocate a free entry. */
+	for (i = 0; i < sw->num_vlan_entries; i++) {
+		if (sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE)
+			continue;
+
+		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED |
+					   NSE_FLTR_STATE_IN_USE;
+		sw->vlan_table[i].vid = vid;
+		sw->vlan_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
+
+		nse_debug(hw, NSE_DBG_SW,
+			  "Start to add a new vlan fltr into legacy switch:");
+		nse_debug(hw, NSE_DBG_SW,
+			  "\t vlan id: %d, vlan entry idx: %d, vsi_list: 0x%x, new vsi: %d",
+			  vid, i, sw->vlan_table[i].vsi_list, hw_vsi_id);
+
+		status = nse_legacy_sw_sync_vlan_table(hw);
+		goto unlock;
+	}
+
+unlock:
+	nse_release_lock(&sw->vlan_tbl_lock);
+	return status;
+}
+
 static int
 nse_legacy_sw_replay_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 {
@@ -364,7 +441,7 @@ nse_legacy_sw_replay_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 			continue;
 
 		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED;
-		sw->vlan_table[i].vsi_list |= BIT(hw_vsi_id);
+		sw->vlan_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
 
 		nse_debug(hw, NSE_DBG_SW,
 			  "Start to replay vlan fltr into legacy switch:");
@@ -383,7 +460,7 @@ nse_legacy_sw_replay_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 		sw->vlan_table[i].state |= NSE_FLTR_STATE_MODIFIED |
 					   NSE_FLTR_STATE_IN_USE;
 		sw->vlan_table[i].vid = vid;
-		sw->vlan_table[i].vsi_list |= BIT(hw_vsi_id);
+		sw->vlan_table[i].vsi_list |= BIT_ULL(hw_vsi_id);
 
 		nse_debug(hw, NSE_DBG_SW,
 			  "Start to replay a new vlan fltr into legacy switch:");
@@ -399,7 +476,7 @@ nse_legacy_sw_replay_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 	return status;
 }
 
-static int
+int
 nse_legacy_sw_remove_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 {
 	struct nse_legacy_switch *sw = hw->legacy_switch;
@@ -416,7 +493,7 @@ nse_legacy_sw_remove_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle)
 		if (vid != sw->vlan_table[i].vid)
 			continue;
 
-		if (!(sw->vlan_table[i].vsi_list & BIT(hw_vsi_id)))
+		if (!(sw->vlan_table[i].vsi_list & BIT_ULL(hw_vsi_id)))
 			continue;
 
 		/* Found with VLAN ID and HW VSI ID, sync it. */
@@ -728,7 +805,7 @@ nse_legacy_sw_get_vlan_list_by_vsi(struct nse_legacy_switch *sw,
 		if (!(sw->vlan_table[i].state & NSE_FLTR_STATE_IN_USE))
 			continue;
 
-		if (!(sw->vlan_table[i].vsi_list & BIT(hw_vsi_id)))
+		if (!(sw->vlan_table[i].vsi_list & BIT_ULL(hw_vsi_id)))
 			continue;
 
 		list_itr = rte_zmalloc(NULL, sizeof(*list_itr), 0);
diff --git a/drivers/net/nse/nse_switch_legacy.h b/drivers/net/nse/nse_switch_legacy.h
index 11b5b7ce8b..fe07f0921d 100644
--- a/drivers/net/nse/nse_switch_legacy.h
+++ b/drivers/net/nse/nse_switch_legacy.h
@@ -31,6 +31,10 @@ nse_legacy_sw_add_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle);
 int
 nse_legacy_sw_remove_mac(struct nse_hw *hw, const u8 *addr, u16 vsi_handle);
 int
+nse_legacy_sw_add_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle);
+int
+nse_legacy_sw_remove_vlan(struct nse_hw *hw, u16 vid, u16 vsi_handle);
+int
 nse_legacy_sw_add_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle);
 int
 nse_legacy_sw_remove_ethtype(struct nse_hw *hw, u16 ethtype, u16 vsi_handle);
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index f0eb6fb24e..f955ad0e3d 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -14,6 +14,7 @@
 #include "nse_fw_conf.h"
 #include "nse_lmac_phy.h"
 #include "nse_lan_tx_rx.h"
+#include "nse_vsi_vlan.h"
 
 #define DRV_VERSION_MAJOR	0
 #define DRV_VERSION_MINOR	1
@@ -336,6 +337,9 @@ struct nse_vlan {
 	u8 prio;
 };
 
+#define NSE_VLAN(tpid, vid, prio)	\
+	((struct nse_vlan){ tpid, vid, prio })
+
 /* VLAN filter structure */
 struct nse_vlan_filter_info {
 	struct nse_vlan vlan;
@@ -366,6 +370,11 @@ struct nse_vsi {
 	struct nse_vsi_sw_conf sw_conf;
 	u32 rxdid;
 
+	struct nse_vlan port_vlan_info; /* Port VLAN ID, QoS, and TPID */
+	struct nse_vsi_vlan_ops inner_vlan_ops;
+	struct nse_vsi_vlan_ops outer_vlan_ops;
+	u16 num_vlan;
+
 	struct nse_mac_filter_list main_vsi_mac_list; /* mac filter list */
 	u16 main_vsi_mac_num; /* Total mac number */
 	struct nse_vlan_filter_list main_vsi_vlan_list; /* vlan filter list */
@@ -397,6 +406,8 @@ struct nse_vsi {
 	u16 idx; /* vsi_handle: SW index in hw->vsi_ctx, relative index in pf */
 	u16 nonvf_vsi_res_owner_id; /* from nse_nonvf_vsi_owner_id(), only for nonVF VSI */
 
+	u8 vlan_anti_spoof_on; /* The VLAN anti-spoofing enabled */
+	u8 vlan_filter_on; /* The VLAN filter enabled */
 	u8 vlan_tx_flag;
 
 	struct nse_tc_cfg tc_cfg;
diff --git a/drivers/net/nse/nse_vsi_vlan.c b/drivers/net/nse/nse_vsi_vlan.c
new file mode 100644
index 0000000000..cbfd4d0c82
--- /dev/null
+++ b/drivers/net/nse/nse_vsi_vlan.c
@@ -0,0 +1,652 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <stdio.h>
+#include <sys/types.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <string.h>
+
+#include "nse_type.h"
+#include "nse_osdep.h"
+#include "nse_common.h"
+#include "nse_logs.h"
+#include "nse_lib.h"
+#include "nse_switch.h"
+#include "nse_fltr.h"
+#include "nse_vsi_vlan.h"
+#include "nse_status.h"
+
+static void
+print_invalid_tpid(struct nse_vsi *vsi, u16 tpid)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_err(hw, "%s vsi_abs_id=%d specified invalid VLAN tpid 0x%04x",
+		nse_vsi_type_str(vsi->type), vsi->vsi_abs_num, tpid);
+}
+
+bool
+nse_validate_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	if (vlan->tpid != vsi->pf->stag_ethertype &&
+	    (vlan->tpid || vlan->vid)) {
+		print_invalid_tpid(vsi, vlan->tpid);
+		return false;
+	}
+
+	return true;
+}
+
+int
+nse_vsi_add_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+	int err = 0;
+	int status;
+
+	if (!nse_validate_vlan(vsi, vlan))
+		return -EINVAL;
+
+	status = nse_fltr_add_vlan(vsi, vlan);
+	if (status && status != NSE_ERR_ALREADY_EXISTS) {
+		err = -EIO;
+		nse_err(hw, "Failure Adding VLAN %d on VSI(abs_num=%d), status %s",
+			vlan->vid, vsi->vsi_abs_num, nse_stat_str(status));
+	} else {
+		vsi->num_vlan++;
+	}
+
+	return err;
+}
+
+int
+nse_vsi_del_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+	int err = 0;
+	int status;
+
+	if (!nse_validate_vlan(vsi, vlan))
+		return -EINVAL;
+
+	status = nse_fltr_remove_vlan(vsi, vlan);
+	if (!status) {
+		vsi->num_vlan--;
+	} else if (status != NSE_ERR_DOES_NOT_EXIST &&
+		   status != NSE_ERR_HIGH_RST_ON) {
+		nse_err(hw, "Error removing VLAN %d on VSI(abs_num=%d) error: %s",
+			vlan->vid, vsi->vsi_abs_num, nse_stat_str(status));
+		err = -EIO;
+	}
+
+	return err;
+}
+
+static int
+nse_vsi_manage_vlan_insertion(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int status;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	ctxt.info.ctag_port_based = 0;
+	ctxt.info.ctag_port_based_tci = 0;
+	ctxt.info.ctag_host_insertion_mode =
+		cpu_to_le16(NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_ALL);
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_CTAG_VALID);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "update VSI for VLAN insert failed");
+		return -EIO;
+	}
+
+	/* save temp ctxt.info changed content, into vsi->info */
+	vsi->info.ctag_port_based = ctxt.info.ctag_port_based;
+	vsi->info.ctag_port_based_tci = ctxt.info.ctag_port_based_tci;
+	vsi->info.ctag_host_insertion_mode = ctxt.info.ctag_host_insertion_mode;
+
+	return 0;
+}
+
+static int
+nse_vsi_manage_vlan_stripping(struct nse_vsi *vsi, bool ena)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int status;
+
+	/* do not allow modifying VLAN stripping when a port VLAN is configured
+	 * on this VSI
+	 */
+	if (vsi->info.ctag_port_based)
+		return 0;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	/* Here we are configuring what the VSI should do with the VLAN tag in
+	 * the Rx packet. We can either leave the tag in the packet or put it in
+	 * the Rx descriptor.
+	 */
+	if (ena)
+		/* Strip VLAN tag from Rx packet and put it in the desc */
+		ctxt.info.ctag_host_expose_mode =
+			cpu_to_le16(NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_SHOW_ALL_IN_DESC);
+	else
+		/* Disable stripping. Leave tag in packet */
+		ctxt.info.ctag_host_expose_mode =
+			cpu_to_le16(NSE_AQ_VSI_CTAG_HOST_EXPOSE_MODE_DO_NOTHING);
+
+	/* Allow all packets untagged/tagged */
+	ctxt.info.ctag_host_insertion_mode =
+		cpu_to_le16(NSE_AQ_VSI_CTAG_HOST_INSERTION_MODE_ACCEPT_ALL);
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_CTAG_VALID);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "update VSI for VLAN strip failed, ena = %d", ena);
+		return -EIO;
+	}
+
+	/* save temp ctxt->info changed content, into vsi->info */
+	vsi->info.ctag_host_expose_mode = ctxt.info.ctag_host_expose_mode;
+	vsi->info.ctag_host_insertion_mode = ctxt.info.ctag_host_insertion_mode;
+
+	return 0;
+}
+
+int
+nse_vsi_ena_inner_stripping(struct nse_vsi *vsi, u16 tpid)
+{
+	if (tpid != ETH_P_8021Q) {
+		print_invalid_tpid(vsi, tpid);
+		return -EINVAL;
+	}
+
+	return nse_vsi_manage_vlan_stripping(vsi, true);
+}
+
+int
+nse_vsi_dis_inner_stripping(struct nse_vsi *vsi)
+{
+	return nse_vsi_manage_vlan_stripping(vsi, false);
+}
+
+int
+nse_vsi_ena_inner_insertion(struct nse_vsi *vsi, u16 tpid)
+{
+	if (tpid != ETH_P_8021Q) {
+		print_invalid_tpid(vsi, tpid);
+		return -EINVAL;
+	}
+
+	return nse_vsi_manage_vlan_insertion(vsi);
+}
+
+int
+nse_vsi_dis_inner_insertion(struct nse_vsi *vsi)
+{
+	return nse_vsi_manage_vlan_insertion(vsi);
+}
+
+static int
+nse_cfg_vlan_pruning_flex(struct nse_vsi *vsi, bool enable)
+{
+	if (!vsi)
+		return -EINVAL;
+
+	if (enable)
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_ctx_set_vlan_rx_filter);
+	else
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_ctx_clear_vlan_rx_filter);
+}
+
+static int
+nse_cfg_vlan_pruning_legacy(struct nse_vsi *vsi, bool enable)
+{
+	if (!vsi)
+		return -EINVAL;
+
+	/* When enabling Rx VLAN filter, clear VACCEPT so that unmatched
+	 * VLAN packets are not received.
+	 */
+	if (enable)
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_l2_ctrl_clear_rx_vaccept);
+	else
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_l2_ctrl_set_rx_vaccept);
+}
+
+int
+nse_vsi_ena_rx_vlan_filtering(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_cfg_vlan_pruning_flex(vsi, true);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		err = nse_cfg_vlan_pruning_legacy(vsi, true);
+
+	return err;
+}
+
+int
+nse_vsi_dis_rx_vlan_filtering(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_cfg_vlan_pruning_flex(vsi, false);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		err = nse_cfg_vlan_pruning_legacy(vsi, false);
+
+	return err;
+}
+
+static int
+nse_cfg_vlan_antispoof_flex(struct nse_vsi *vsi, bool enable)
+{
+	if (!vsi)
+		return -EINVAL;
+
+	if (enable)
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_ctx_set_vlan_antispoof);
+	else
+		return nse_vsi_update_switch(vsi,
+					     nse_vsi_ctx_clear_vlan_antispoof);
+}
+
+int
+nse_vsi_ena_tx_vlan_filtering(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_cfg_vlan_antispoof_flex(vsi, true);
+
+	return err;
+}
+
+int
+nse_vsi_dis_tx_vlan_filtering(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw;
+	int err = 0;
+
+	if (!vsi)
+		return -EINVAL;
+
+	hw = vsi->hw;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		err = nse_cfg_vlan_antispoof_flex(vsi, false);
+
+	return err;
+}
+
+int
+nse_vsi_ena_outer_stripping(struct nse_vsi *vsi, u16 tpid)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int err = 0;
+	int status;
+
+	/* do not allow modifying VLAN stripping when a port VLAN is configured
+	 * on this VSI
+	 */
+	if (vsi->info.stag_port_based)
+		return 0;
+
+	if (tpid != vsi->pf->stag_ethertype)
+		return -EINVAL;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_STAG_VALID);
+
+	ctxt.info.stag_host_expose_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_ALL_IN_DESC);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "Update VSI failed to enable outer VLAN stripping");
+		err = -EIO;
+	} else {
+		vsi->info.stag_host_expose_mode = ctxt.info.stag_host_expose_mode;
+	}
+
+	return err;
+}
+
+int
+nse_vsi_dis_outer_stripping(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int err = 0;
+	int status;
+
+	if (vsi->info.stag_port_based)
+		return 0;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_STAG_VALID);
+
+	ctxt.info.stag_host_expose_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_DO_NOTHING);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "Update VSI failed to disable outer VLAN stripping");
+		err = -EIO;
+	} else {
+		vsi->info.stag_host_expose_mode = ctxt.info.stag_host_expose_mode;
+	}
+
+	return err;
+}
+
+int
+nse_vsi_ena_outer_insertion(struct nse_vsi *vsi, u16 tpid)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int err = 0;
+	int status;
+
+	if (vsi->info.stag_port_based)
+		return 0;
+
+	if (tpid != vsi->pf->stag_ethertype)
+		return -EINVAL;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_STAG_VALID);
+
+	ctxt.info.stag_port_based = 0;
+	ctxt.info.stag_port_based_tci = 0;
+	ctxt.info.stag_host_insertion_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_ALL);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "FAIL: update_vsi() for outer VLAN insertion");
+		err = -EIO;
+	} else {
+		/* save temp ctxt.info changed content, into vsi->info */
+		vsi->info.stag_port_based = ctxt.info.stag_port_based;
+		vsi->info.stag_port_based_tci = ctxt.info.stag_port_based_tci;
+		vsi->info.stag_host_insertion_mode =
+			ctxt.info.stag_host_insertion_mode;
+	}
+
+	return err;
+}
+
+int
+nse_vsi_dis_outer_insertion(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int err = 0;
+	int status;
+
+	if (vsi->info.stag_port_based)
+		return 0;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_STAG_VALID);
+	ctxt.info.stag_port_based = 0;
+	ctxt.info.stag_port_based_tci = 0;
+	ctxt.info.stag_host_insertion_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_ALL);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "FAIL: update_vsi() for outer VLAN insertion");
+		err = -EIO;
+	} else {
+		/* save temp ctxt.info changed content, into vsi->info */
+		vsi->info.stag_port_based = ctxt.info.stag_port_based;
+		vsi->info.stag_port_based_tci = ctxt.info.stag_port_based_tci;
+		vsi->info.stag_host_insertion_mode =
+			ctxt.info.stag_host_insertion_mode;
+	}
+
+	return err;
+}
+
+int
+__nse_vsi_set_outer_port_vlan(struct nse_vsi *vsi, u16 vlan_info, u16 tpid)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_vsi_ctx ctxt;
+	int err = 0;
+	int status;
+
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID)) {
+		nse_err(hw, "[%s] BAD: this mac_type does not support port-based VLAN",
+			__func__);
+		return -ENOTSUP;
+	}
+
+	if (tpid != vsi->pf->stag_ethertype)
+		return -EINVAL;
+
+	memset(&ctxt, 0, sizeof(ctxt));
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+
+	memcpy(&ctxt.info, &vsi->info, sizeof(ctxt.info));
+
+	nse_vsi_ctx_set_vlan_rx_filter(&ctxt);
+
+	ctxt.info.stag_port_based = cpu_to_le16(1);
+	ctxt.info.stag_port_based_tci = cpu_to_le16(vlan_info);
+	ctxt.info.stag_host_insertion_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_INSERTION_MODE_ACCEPT_UNTAGGED);
+	ctxt.info.stag_host_expose_mode =
+		cpu_to_le16(NSE_AQ_VSI_STAG_HOST_EXPOSE_MODE_SHOW_NONE);
+
+	ctxt.info.valid_sections =
+		cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_STAG_VALID);
+	ctxt.info.valid_sections |= cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_SW_VALID);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status,
+			  "update VSI for setting outer port based VLAN failed");
+		err = -EIO;
+	} else {
+		/* save temp ctxt->info changed content, into vsi->info */
+		vsi->info.stag_port_based = ctxt.info.stag_port_based;
+		vsi->info.stag_port_based_tci = ctxt.info.stag_port_based_tci;
+		vsi->info.stag_host_insertion_mode =
+			ctxt.info.stag_host_insertion_mode;
+		vsi->info.stag_host_expose_mode = ctxt.info.stag_host_expose_mode;
+		vsi->info.rpp_per_vsi_ctxt = ctxt.info.rpp_per_vsi_ctxt;
+		vsi->info.tpp_per_vsi_ctxt = ctxt.info.tpp_per_vsi_ctxt;
+	}
+
+	return err;
+}
+
+int
+nse_vsi_set_outer_port_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan)
+{
+	struct nse_hw *hw = vsi->hw;
+	u16 port_vlan_info;
+
+	if (!nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID)) {
+		nse_err(hw, "[%s] BAD: this mac_type does not support port-based VLAN",
+			__func__);
+		return -ENOTSUP;
+	}
+
+	if (vlan->prio > (VLAN_PRIO_MASK >> VLAN_PRIO_SHIFT)) {
+		nse_err(hw, "[%s] BAD vlan-prio=%d", __func__, vlan->prio);
+		return -EINVAL;
+	}
+
+	port_vlan_info = vlan->vid | (vlan->prio << VLAN_PRIO_SHIFT);
+
+	return __nse_vsi_set_outer_port_vlan(vsi, port_vlan_info, vlan->tpid);
+}
+
+static int
+op_unsupported_vlan_arg(__rte_unused struct nse_vsi *vsi,
+			__rte_unused struct nse_vlan *vlan)
+{
+	return -EOPNOTSUPP;
+}
+
+static int
+op_unsupported_tpid_arg(__rte_unused struct nse_vsi *vsi,
+			__rte_unused u16 tpid)
+{
+	return -EOPNOTSUPP;
+}
+
+static int
+op_unsupported(__rte_unused struct nse_vsi *vsi)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct nse_vsi_vlan_ops ops_unsupported = {
+	.add_vlan = op_unsupported_vlan_arg,
+	.del_vlan = op_unsupported_vlan_arg,
+	.ena_stripping = op_unsupported_tpid_arg,
+	.dis_stripping = op_unsupported,
+	.ena_insertion = op_unsupported_tpid_arg,
+	.dis_insertion = op_unsupported,
+	.ena_rx_filtering = op_unsupported,
+	.dis_rx_filtering = op_unsupported,
+	.ena_tx_filtering = op_unsupported,
+	.dis_tx_filtering = op_unsupported,
+	.set_port_vlan = op_unsupported_vlan_arg,
+};
+
+static void
+nse_vsi_init_unsupported_vlan_ops(struct nse_vsi *vsi)
+{
+	vsi->outer_vlan_ops = ops_unsupported;
+	vsi->inner_vlan_ops = ops_unsupported;
+}
+
+static void
+nse_pf_vsi_init_vlan_ops(struct nse_vsi *vsi)
+{
+	struct nse_vsi_vlan_ops *vlan_ops;
+
+	/* PF VSI always use outer_vlan_ops */
+	vlan_ops = &vsi->outer_vlan_ops;
+
+	vlan_ops->add_vlan = nse_vsi_add_vlan;
+	vlan_ops->del_vlan = nse_vsi_del_vlan;
+	vlan_ops->ena_stripping = nse_vsi_ena_outer_stripping;
+	vlan_ops->dis_stripping = nse_vsi_dis_outer_stripping;
+	vlan_ops->ena_insertion = nse_vsi_ena_outer_insertion;
+	vlan_ops->dis_insertion = nse_vsi_dis_outer_insertion;
+	vlan_ops->ena_rx_filtering = nse_vsi_ena_rx_vlan_filtering;
+	vlan_ops->dis_rx_filtering = nse_vsi_dis_rx_vlan_filtering;
+
+	/* setup inner VLAN ops */
+	vlan_ops = &vsi->inner_vlan_ops;
+
+	vlan_ops->ena_stripping = nse_vsi_ena_inner_stripping;
+	vlan_ops->dis_stripping = nse_vsi_dis_inner_stripping;
+	vlan_ops->ena_insertion = nse_vsi_ena_inner_insertion;
+	vlan_ops->dis_insertion = nse_vsi_dis_inner_insertion;
+}
+
+void
+nse_vsi_init_vlan_ops(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	/* Initialize all VSI types to have unsupported VSI VLAN ops */
+	nse_vsi_init_unsupported_vlan_ops(vsi);
+
+	switch (vsi->type) {
+	case NSE_VSI_PF:
+	case NSE_VSI_SWITCHDEV_CTRL:
+		nse_pf_vsi_init_vlan_ops(vsi);
+		break;
+	default:
+		nse_info(hw, "%s does not support VLAN operations",
+			 nse_vsi_type_str(vsi->type));
+		break;
+	}
+}
+
+struct nse_vsi_vlan_ops *
+nse_get_compat_vsi_vlan_ops(struct nse_vsi *vsi)
+{
+	return &vsi->outer_vlan_ops;
+}
diff --git a/drivers/net/nse/nse_vsi_vlan.h b/drivers/net/nse/nse_vsi_vlan.h
new file mode 100644
index 0000000000..168d1476b6
--- /dev/null
+++ b/drivers/net/nse/nse_vsi_vlan.h
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_VSI_VLAN_H_
+#define _NSE_VSI_VLAN_H_
+
+struct nse_vsi;
+struct nse_vlan;
+
+struct nse_vsi_vlan_ops {
+	int (*add_vlan)(struct nse_vsi *vsi, struct nse_vlan *vlan);
+	int (*del_vlan)(struct nse_vsi *vsi, struct nse_vlan *vlan);
+	int (*ena_stripping)(struct nse_vsi *vsi, const u16 tpid);
+	int (*dis_stripping)(struct nse_vsi *vsi);
+	int (*ena_insertion)(struct nse_vsi *vsi, const u16 tpid);
+	int (*dis_insertion)(struct nse_vsi *vsi);
+	int (*ena_rx_filtering)(struct nse_vsi *vsi);
+	int (*dis_rx_filtering)(struct nse_vsi *vsi);
+	int (*ena_tx_filtering)(struct nse_vsi *vsi);
+	int (*dis_tx_filtering)(struct nse_vsi *vsi);
+	int (*set_port_vlan)(struct nse_vsi *vsi, struct nse_vlan *vlan);
+};
+
+void nse_vsi_init_vlan_ops(struct nse_vsi *vsi);
+struct nse_vsi_vlan_ops *nse_get_compat_vsi_vlan_ops(struct nse_vsi *vsi);
+
+bool nse_validate_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+
+int nse_vsi_add_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+int nse_vsi_del_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+
+int nse_vsi_ena_inner_stripping(struct nse_vsi *vsi, u16 tpid);
+int nse_vsi_dis_inner_stripping(struct nse_vsi *vsi);
+int nse_vsi_ena_inner_insertion(struct nse_vsi *vsi, u16 tpid);
+int nse_vsi_dis_inner_insertion(struct nse_vsi *vsi);
+
+int nse_vsi_ena_rx_vlan_filtering(struct nse_vsi *vsi);
+int nse_vsi_dis_rx_vlan_filtering(struct nse_vsi *vsi);
+int nse_vsi_ena_tx_vlan_filtering(struct nse_vsi *vsi);
+int nse_vsi_dis_tx_vlan_filtering(struct nse_vsi *vsi);
+
+int nse_vsi_ena_outer_stripping(struct nse_vsi *vsi, u16 tpid);
+int nse_vsi_dis_outer_stripping(struct nse_vsi *vsi);
+int nse_vsi_ena_outer_insertion(struct nse_vsi *vsi, u16 tpid);
+int nse_vsi_dis_outer_insertion(struct nse_vsi *vsi);
+int nse_vsi_set_outer_port_vlan(struct nse_vsi *vsi, struct nse_vlan *vlan);
+int __nse_vsi_set_outer_port_vlan(struct nse_vsi *vsi, u16 vlan_info, u16 tpid);
+
+#endif /* _NSE_VSI_VLAN_H_ */
-- 
2.51.0


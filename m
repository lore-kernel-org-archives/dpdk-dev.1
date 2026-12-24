Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDEF606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:52 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 416D040644;
	Thu, 24 Dec 2026 03:55:47 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id C9E0D406A6
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:43 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080934t9d99bd63
X-QQ-Originating-IP: NZlMt1WlLC9a3542XIu6vanpA4KedzvJVub07SsFPLs=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9311534912029157619
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 24/29] net/nse: add promiscuous and all-multicast mode
 support
Date: Thu, 24 Dec 2026 10:54:27 +0800
Message-Id: <20261224025432.17972-25-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NGYPdFk40dp+UM5t7G4CQl/XRRUwdSRD7vQNorRYM3nyq54nRr4Vte5+
 jqtI2WutTO1WCuEzVGXOVsmeHqAiRvgS9MRPzFHXl4PNBVwZC/AuTHi/SRF/EbFV+1RmeHL
 PmDitqecNCUUY+1z2Su0p2uulFBFfNhABdNVTvGhyZU2bLDOIhG3+wmGXR+Dde/V9lhZYKj
 4HVhEbQxDCOyAe1TjDzslPvD2g1BMwrNgaOSmZMrZ76FMR+3NhuDplFoB3YRUVt6Rx9og8g
 puXnrw1J+L2tUDw16AeGAtvUrqlDYKfxFCDtL1eUHCibOeVWX7TtjzoDW5u7luGvSAnAG2+
 G63iFzEtI1Hjf/JwdvPHzYTpPrBrHy65y8azqVp+3Gdf93krtHBaX1v3ocoei7VwCmo8sqF
 b9Z9F7uulpB8vyyuwZBYm0yLu+yDfNFwT1uKvu8j+8RxrSVTSDzmSxvGDgudFhw5ewSbxJ5
 FiTOiOevWMa49CNTQA8DkxWveqWFNLAvpMi3JHc3WkRuhenAqpNU9hF9Y5QchDKQ1GcfbTX
 9CQuuZstOj4hqedERXjhJ+Sx08v72hrQwiuVxylPHAJ3ZyuNM4h27EpgUhfqrKZGLdQKxnx
 tUNeE/Po1mzRLmgim/tYiilfbDKwdwPQRbwWsnQsCgV3mxgPvCudR1K1B2qcxAkgq/MPZS9
 NpT9XYjGf/oU8fhnIu4awyBfqsQKxT8n4qdEtf20fXCxIl1qwUN6ZprLw2oMaGxu34AGdAl
 2zJ+rEoPnu+boGvdTfoXWFkhHN56vEKjHsoU+utRHyzD//rAN8UCV9QG+VJ65bELCMjLJ5M
 YnQlf+SuWs1/8xzPCZkuQCjT6PwJKPjLcvfwHLorkmuAY526f4uRh0req+cefRr73evThTA
 yZrRzpvvyk2FbHsxeJKpOLukslrREVnpDSYi6EihOQEfn+41Q6toN23BMNNp8JV5LhHNfrl
 lBTF69G7coUOdRLD/Kx+G8cERQ2MmHoqwmvpp8suXgvSxLYDsP1u3es4Uf7s/GQhb/vjyKO
 6m5kCzk0CieoOFHO1OKr2eLobwD3rBSCNGt5ZJitVnXK2URcJc078nrQ0TXBw=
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

Implement the promiscuous_enable, promiscuous_disable,
allmulticast_enable and allmulticast_disable ethdev callbacks.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   2 +
 doc/guides/nics/nse.rst          |   2 +
 drivers/net/nse/nse_ethdev.c     |  87 +++++++++++++
 drivers/net/nse/nse_fltr.c       | 146 ++++++++++++++++++++++
 drivers/net/nse/nse_fltr.h       |   4 +
 drivers/net/nse/nse_lib.c        |  37 ++++++
 drivers/net/nse/nse_lib.h        |   4 +
 drivers/net/nse/nse_switch.c     | 208 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_switch.h     |  33 +++++
 9 files changed, 523 insertions(+)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 0c46374960..ff06c75c87 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -14,6 +14,8 @@ Burst mode info      = Y
 Buffer split on Rx   = P
 Scattered Rx         = Y
 TSO                  = Y
+Promiscuous mode     = Y
+Allmulticast mode    = Y
 Unicast MAC filter   = Y
 Multicast MAC filter = Y
 L3 checksum offload  = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index f0dba45418..fc8502dae1 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -22,6 +22,8 @@ Features
 - Link state information
 - Link status change events
 - MAC filtering
+- Promiscuous mode
+- Multicast mode
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 06bb5890a0..42d3dd21d0 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -1816,6 +1816,89 @@ nse_fw_version_get(struct rte_eth_dev *dev, char *fw_version, size_t fw_size)
 	return 0;
 }
 
+static int
+nse_promisc_enable(struct rte_eth_dev *dev)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	int status;
+	u8 pmask;
+
+	pmask = NSE_PROMISC_UCAST_RX | NSE_PROMISC_UCAST_TX |
+		NSE_PROMISC_MCAST_RX | NSE_PROMISC_MCAST_TX;
+
+	status = nse_fltr_set_vsi_promisc(vsi, pmask, 0);
+	if (status) {
+		PMD_DRV_LOG(ERR, "FAIL: fltr_set_vsi_promisc(), status=%d", status);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_promisc_disable(struct rte_eth_dev *dev)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	int status;
+	u8 pmask;
+
+	if (dev->data->all_multicast == 1)
+		pmask = NSE_PROMISC_UCAST_RX | NSE_PROMISC_UCAST_TX;
+	else
+		pmask = NSE_PROMISC_UCAST_RX | NSE_PROMISC_UCAST_TX |
+			NSE_PROMISC_MCAST_RX | NSE_PROMISC_MCAST_TX;
+
+	status = nse_fltr_clear_vsi_promisc(vsi, pmask, 0);
+	if (status) {
+		PMD_DRV_LOG(ERR, "FAIL: fltr_clear_vsi_promisc(), status=%d",
+			    status);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_allmulti_enable(struct rte_eth_dev *dev)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	int status;
+	u8 pmask;
+
+	pmask = NSE_PROMISC_MCAST_RX | NSE_PROMISC_MCAST_TX;
+
+	status = nse_fltr_set_vsi_promisc(vsi, pmask, 0);
+	if (status) {
+		PMD_DRV_LOG(ERR, "Failed to enable allmulti, status=%d",
+			    status);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_allmulti_disable(struct rte_eth_dev *dev)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	int status;
+	u8 pmask;
+
+	if (dev->data->promiscuous == 1)
+		return 0; /* must remain in all_multicast mode */
+
+	pmask = NSE_PROMISC_MCAST_RX | NSE_PROMISC_MCAST_TX;
+
+	status = nse_fltr_clear_vsi_promisc(vsi, pmask, 0);
+	if (status) {
+		PMD_DRV_LOG(ERR, "Failed to clear allmulti, status=%d",
+			    status);
+		return -EIO;
+	}
+
+	return 0;
+}
+
 static int
 nse_dev_uninit(struct rte_eth_dev *dev)
 {
@@ -1893,6 +1976,10 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.mac_addr_add = nse_macaddr_add,
 	.mac_addr_remove = nse_macaddr_remove,
 	.set_mc_addr_list = nse_set_mc_addr_list,
+	.promiscuous_enable = nse_promisc_enable,
+	.promiscuous_disable = nse_promisc_disable,
+	.allmulticast_enable = nse_allmulti_enable,
+	.allmulticast_disable = nse_allmulti_disable,
 	.dev_supported_ptypes_get = nse_dev_supported_ptypes_get,
 	.rx_queue_start = nse_rx_queue_start,
 	.rx_queue_stop = nse_rx_queue_stop,
diff --git a/drivers/net/nse/nse_fltr.c b/drivers/net/nse/nse_fltr.c
index 1cd98fa02b..028c1fd2ce 100644
--- a/drivers/net/nse/nse_fltr.c
+++ b/drivers/net/nse/nse_fltr.c
@@ -607,3 +607,149 @@ nse_fltr_remove_all(struct nse_vsi *vsi)
 	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
 		nse_fltr_remove_all_legacy(vsi);
 }
+
+static int
+nse_fltr_set_vsi_promisc_flex(struct nse_hw *hw, u16 vsi_handle,
+			      u8 promisc_mask, u16 vid)
+{
+	int status;
+
+	nse_ftrace(hw, NSE_DBG_SW);
+
+	status = nse_set_vsi_promisc(hw, vsi_handle, promisc_mask, vid);
+	if (status && status != NSE_ERR_ALREADY_EXISTS)
+		nse_err_s(hw, status,
+			  "[%s]: Error setting promisc mode on VSI %i for VID %u",
+			  __func__, nse_get_hw_vsi_num(hw, vsi_handle), vid);
+
+	if (status == NSE_ERR_ALREADY_EXISTS) {
+		nse_debug(hw, NSE_DBG_SW, "[%s] already exist, consider OK", __func__);
+		status = NSE_SUCCESS;
+	}
+
+	return status;
+}
+
+static int
+nse_fltr_set_vsi_promisc_legacy(struct nse_vsi *vsi, u8 promisc_mask)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	/* Only rx ucast / rx mcast modes are supported, ignore unsupported flags */
+	if (promisc_mask & NSE_PROMISC_UCAST_RX) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_set_rx_upe);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Error setting ucast promisc mode on VSI %i",
+				  vsi->vsi_abs_num);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	}
+
+	if (promisc_mask & NSE_PROMISC_MCAST_RX) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_set_rx_mpe);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Error setting mcast promisc mode on VSI %i",
+				  vsi->vsi_abs_num);
+			if (promisc_mask & NSE_PROMISC_UCAST_RX)
+				nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_clear_rx_upe);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	}
+
+	return NSE_SUCCESS;
+}
+
+int
+nse_fltr_set_vsi_promisc(struct nse_vsi *vsi, u8 promisc_mask, u16 vid)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_debug(hw, NSE_DBG_SW, "[%s] vsi_handle=%d, promisc_mask=%X, vid=%d",
+		  __func__, vsi->idx, promisc_mask, vid);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_set_vsi_promisc_flex(hw, vsi->idx,
+						     promisc_mask, vid);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_set_vsi_promisc_legacy(vsi, promisc_mask);
+
+	return NSE_SUCCESS;
+}
+
+static int
+nse_fltr_clear_vsi_promisc_flex(struct nse_hw *hw, u16 vsi_handle,
+				u8 promisc_mask, u16 vid)
+{
+	int status;
+
+	nse_ftrace(hw, NSE_DBG_SW);
+
+	status = nse_clear_vsi_promisc(hw, vsi_handle, promisc_mask, vid);
+	if (status && status != NSE_ERR_DOES_NOT_EXIST)
+		nse_err_s(hw, status,
+			  "[%s]: Error clearing promisc mode on VSI %i for VID %u",
+			  __func__, nse_get_hw_vsi_num(hw, vsi_handle), vid);
+
+	if (status == NSE_ERR_DOES_NOT_EXIST) {
+		nse_debug(hw, NSE_DBG_SW,
+			  "[%s] does not exist, consider OK", __func__);
+		status = NSE_SUCCESS;
+	}
+
+	return status;
+}
+
+static int
+nse_fltr_clear_vsi_promisc_legacy(struct nse_vsi *vsi, u8 promisc_mask)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	/* Only rx ucast / rx mcast modes are supported, ignore unsupported flags */
+	if (promisc_mask & NSE_PROMISC_UCAST_RX) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_clear_rx_upe);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Error clearing ucast promisc mode on VSI %i",
+				  vsi->vsi_abs_num);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	}
+
+	if (promisc_mask & NSE_PROMISC_MCAST_RX) {
+		status = nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_clear_rx_mpe);
+		if (status) {
+			nse_err_s(hw, status,
+				  "Error clearing mcast promisc mode on VSI %i",
+				  vsi->vsi_abs_num);
+			if (promisc_mask & NSE_PROMISC_UCAST_RX)
+				nse_vsi_update_switch(vsi, nse_vsi_l2_ctrl_set_rx_upe);
+			return NSE_ERR_DEV_NOT_SUP;
+		}
+	}
+
+	return NSE_SUCCESS;
+}
+
+int
+nse_fltr_clear_vsi_promisc(struct nse_vsi *vsi, u8 promisc_mask, u16 vid)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	nse_debug(hw, NSE_DBG_SW,
+		  "[%s] vsi_handle=%d, promisc_mask=%X, vid=%d",
+		  __func__, vsi->idx, promisc_mask, vid);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		return nse_fltr_clear_vsi_promisc_flex(hw, vsi->idx,
+						       promisc_mask, vid);
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return nse_fltr_clear_vsi_promisc_legacy(vsi, promisc_mask);
+
+	return NSE_SUCCESS;
+}
diff --git a/drivers/net/nse/nse_fltr.h b/drivers/net/nse/nse_fltr.h
index dab6e59165..1497b2760d 100644
--- a/drivers/net/nse/nse_fltr.h
+++ b/drivers/net/nse/nse_fltr.h
@@ -17,5 +17,9 @@ void
 nse_fltr_cfg_sw_lldp(struct nse_vsi *vsi, bool tx, bool create);
 void
 nse_fltr_remove_all(struct nse_vsi *vsi);
+int
+nse_fltr_set_vsi_promisc(struct nse_vsi *vsi, u8 promisc_mask, u16 vid);
+int
+nse_fltr_clear_vsi_promisc(struct nse_vsi *vsi, u8 promisc_mask, u16 vid);
 
 #endif /* _NSE_FLTR_H_ */
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index baba52dbdc..13a9bf6c68 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -2330,10 +2330,47 @@ int nse_vsi_update_switch(struct nse_vsi *vsi,
 
 	vsi->info.rpp_per_vsi_ctxt = ctx.info.rpp_per_vsi_ctxt;
 	vsi->info.tpp_per_vsi_ctxt = ctx.info.tpp_per_vsi_ctxt;
+	vsi->info.rsw_per_vsi_l2ctxt = ctx.info.rsw_per_vsi_l2ctxt;
 
 	return NSE_SUCCESS;
 }
 
+/**
+ * nse_vsi_l2_ctrl_set_rx_upe - turn on UPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_set_rx_upe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt |= cpu_to_le32(NSE_AQ_VSI_L2_CTRL_FLAG_RSW_UPE);
+}
+
+/**
+ * nse_vsi_l2_ctrl_clear_rx_upe - turn off UPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_clear_rx_upe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_UPE);
+}
+
+/**
+ * nse_vsi_l2_ctrl_set_rx_mpe - turn on MPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_set_rx_mpe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt |= cpu_to_le32(NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MPE);
+}
+
+/**
+ * nse_vsi_l2_ctrl_clear_rx_mpe - turn off MPE in hardware legacy switcher mode
+ * @ctx: pointer to VSI ctx structure
+ */
+void nse_vsi_l2_ctrl_clear_rx_mpe(struct nse_vsi_ctx *ctx)
+{
+	ctx->info.rsw_per_vsi_l2ctxt &= cpu_to_le32(~NSE_AQ_VSI_L2_CTRL_FLAG_RSW_MPE);
+}
+
 /**
  * nse_vsi_l2_ctrl_set_rx_bam - turn on BAM in hardware legacy switcher mode
  * @ctx: pointer to VSI ctx structure
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index cd5d759e4e..48c6e67c65 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -92,6 +92,10 @@ int nse_setup_pf_sw(struct nse_pf *pf);
 
 int nse_vsi_update_switch(struct nse_vsi *vsi,
 			  void (*fill)(struct nse_vsi_ctx *));
+void nse_vsi_l2_ctrl_set_rx_upe(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_clear_rx_upe(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_set_rx_mpe(struct nse_vsi_ctx *ctx);
+void nse_vsi_l2_ctrl_clear_rx_mpe(struct nse_vsi_ctx *ctx);
 void nse_vsi_l2_ctrl_set_rx_bam(struct nse_vsi_ctx *ctx);
 void nse_vsi_l2_ctrl_clear_rx_bam(struct nse_vsi_ctx *ctx);
 
diff --git a/drivers/net/nse/nse_switch.c b/drivers/net/nse/nse_switch.c
index 7c31f05336..775da59627 100644
--- a/drivers/net/nse/nse_switch.c
+++ b/drivers/net/nse/nse_switch.c
@@ -1496,3 +1496,211 @@ nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle)
 	nse_remove_vsi_lkup_fltr(hw, vsi_handle,
 				 NSE_SW_LKUP_PROMISC_VLAN);
 }
+
+/**
+ * nse_determine_promisc_mask - determine promiscuous mask from filter info
+ * @fi: filter info to parse
+ */
+static u8
+nse_determine_promisc_mask(struct nse_fltr_info *fi)
+{
+	u16 mactype = fi->l_data.promisc.mactype;
+	u16 vid = fi->l_data.promisc.vlan_id;
+	bool is_tx_fltr = false;
+	u8 promisc_mask = 0;
+
+	/* replace dir with flag */
+	if (fi->dir == NSE_FILTER_DIR_TX)
+		is_tx_fltr = true;
+
+	if (mactype == NSE_PROMISC_MACTYPE_BCAST)
+		promisc_mask |= is_tx_fltr ?
+			NSE_PROMISC_BCAST_TX : NSE_PROMISC_BCAST_RX;
+	else if (mactype == NSE_PROMISC_MACTYPE_MCAST)
+		promisc_mask |= is_tx_fltr ?
+			NSE_PROMISC_MCAST_TX : NSE_PROMISC_MCAST_RX;
+	else if (mactype == NSE_PROMISC_MACTYPE_UCAST)
+		promisc_mask |= is_tx_fltr ?
+			NSE_PROMISC_UCAST_TX : NSE_PROMISC_UCAST_RX;
+	if (vid)
+		promisc_mask |= is_tx_fltr ?
+			NSE_PROMISC_VLAN_TX : NSE_PROMISC_VLAN_RX;
+
+	return promisc_mask;
+}
+
+/**
+ * _nse_clear_vsi_promisc - clear specified promiscuous mode(s)
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to clear mode
+ * @promisc_mask: mask of promiscuous config bits to clear
+ * @vid: VLAN ID to clear VLAN promiscuous
+ */
+int
+nse_clear_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
+		      u16 vid)
+{
+	struct nse_switch_info *sw = hw->switch_info;
+	struct nse_fltr_list_entry *fm_entry, *tmp;
+	struct nse_fltr_mgmt_list_entry *itr;
+	struct list_head remove_list_head;
+	struct list_head *rule_head;
+	struct nse_lock *rule_lock;
+	int status = NSE_SUCCESS;
+	u8 lut_id;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+
+	if (promisc_mask & (NSE_PROMISC_VLAN_RX | NSE_PROMISC_VLAN_TX))
+		lut_id = NSE_SW_LKUP_PROMISC_VLAN;
+	else
+		lut_id = NSE_SW_LKUP_PROMISC;
+
+	rule_head = &sw->lut_list[lut_id].filt_rules;
+	rule_lock = &sw->lut_list[lut_id].filt_rule_lock;
+
+	init_list_head(&remove_list_head);
+
+	nse_acquire_lock(rule_lock);
+	list_for_each_entry(itr, rule_head, list_entry) {
+		struct nse_fltr_info *fltr_info;
+		u8 fltr_promisc_mask = 0;
+
+		if (!nse_vsi_uses_fltr(itr, vsi_handle))
+			continue;
+		fltr_info = &itr->fltr_info;
+
+		if (lut_id == NSE_SW_LKUP_PROMISC_VLAN &&
+		    vid != fltr_info->l_data.promisc.vlan_id)
+			continue;
+
+		fltr_promisc_mask |= nse_determine_promisc_mask(fltr_info);
+
+		/* Skip if filter is not completely specified by given mask */
+		if (fltr_promisc_mask & ~promisc_mask)
+			continue;
+
+		status = nse_add_entry_to_vsi_fltr_list(hw, vsi_handle,
+							&remove_list_head,
+							fltr_info);
+		if (status) {
+			nse_release_lock(rule_lock);
+			goto free_fltr_list;
+		}
+	}
+	nse_release_lock(rule_lock);
+
+	status = nse_remove_rule_list(hw, &remove_list_head, RTE_BIT32(lut_id));
+
+free_fltr_list:
+	list_for_each_entry_safe(fm_entry, tmp, &remove_list_head, list_entry) {
+		list_del(&fm_entry->list_entry);
+		rte_free(fm_entry);
+	}
+
+	return status;
+}
+
+/**
+ * nse_set_vsi_promisc - set given VSI to given promiscuous mode(s)
+ * @hw: pointer to the hardware structure
+ * @vsi_handle: VSI handle to configure
+ * @promisc_mask: mask of promiscuous config bits
+ * @vid: VLAN ID to set VLAN promiscuous
+ */
+int
+nse_set_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
+		    u16 vid)
+{
+	enum { UCAST_FLTR = 1, MCAST_FLTR, BCAST_FLTR };
+	struct nse_fltr_list_entry f_list_entry = { 0 };
+	struct nse_switch_info *sw = hw->switch_info;
+	struct nse_fltr_info new_fltr = { 0 };
+	struct nse_vsi_ctx *vsi_ctx;
+	int status = NSE_SUCCESS;
+	bool is_tx_fltr;
+	u16 hw_vsi_id;
+	int pkt_type;
+	u8 lut_id;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle))
+		return NSE_ERR_PARAM;
+	hw_vsi_id = nse_get_hw_vsi_num(hw, vsi_handle);
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		return NSE_ERR_PARAM;
+
+	if (promisc_mask & (NSE_PROMISC_VLAN_RX | NSE_PROMISC_VLAN_TX)) {
+		new_fltr.lkup_type = NSE_SW_LKUP_PROMISC_VLAN;
+		new_fltr.l_data.promisc.vlan_id = vid;
+		lut_id = NSE_SW_LKUP_PROMISC_VLAN;
+	} else {
+		new_fltr.lkup_type = NSE_SW_LKUP_PROMISC;
+		lut_id = NSE_SW_LKUP_PROMISC;
+	}
+
+	while (promisc_mask) {
+		struct nse_lut_info *lut_list;
+
+		pkt_type = 0;
+		is_tx_fltr = false;
+
+		if (promisc_mask & NSE_PROMISC_UCAST_RX) {
+			promisc_mask &= ~NSE_PROMISC_UCAST_RX;
+			pkt_type = UCAST_FLTR;
+		} else if (promisc_mask & NSE_PROMISC_UCAST_TX) {
+			promisc_mask &= ~NSE_PROMISC_UCAST_TX;
+			pkt_type = UCAST_FLTR;
+			is_tx_fltr = true;
+		} else if (promisc_mask & NSE_PROMISC_MCAST_RX) {
+			promisc_mask &= ~NSE_PROMISC_MCAST_RX;
+			pkt_type = MCAST_FLTR;
+		} else if (promisc_mask & NSE_PROMISC_MCAST_TX) {
+			promisc_mask &= ~NSE_PROMISC_MCAST_TX;
+			pkt_type = MCAST_FLTR;
+			is_tx_fltr = true;
+		} else if (promisc_mask & NSE_PROMISC_BCAST_RX) {
+			promisc_mask &= ~NSE_PROMISC_BCAST_RX;
+			pkt_type = BCAST_FLTR;
+		} else if (promisc_mask & NSE_PROMISC_BCAST_TX) {
+			promisc_mask &= ~NSE_PROMISC_BCAST_TX;
+			pkt_type = BCAST_FLTR;
+			is_tx_fltr = true;
+		}
+
+		if (promisc_mask & NSE_PROMISC_VLAN_RX) {
+			promisc_mask &= ~NSE_PROMISC_VLAN_RX;
+		} else if (promisc_mask & NSE_PROMISC_VLAN_TX) {
+			promisc_mask &= ~NSE_PROMISC_VLAN_TX;
+			is_tx_fltr = true;
+		}
+
+		if (pkt_type == BCAST_FLTR)
+			new_fltr.l_data.promisc.mactype = NSE_PROMISC_MACTYPE_BCAST;
+		else if (pkt_type == MCAST_FLTR)
+			new_fltr.l_data.promisc.mactype = NSE_PROMISC_MACTYPE_MCAST;
+		else
+			new_fltr.l_data.promisc.mactype = NSE_PROMISC_MACTYPE_UCAST;
+
+		if (is_tx_fltr)
+			new_fltr.dir = NSE_FILTER_DIR_TX;
+		else
+			new_fltr.dir = NSE_FILTER_DIR_RX;
+
+		new_fltr.sw_id = NSE_AQ_VSI_SW_FLAG_TPP_SW_ID_G
+					(le32_to_cpu(vsi_ctx->info.tpp_per_vsi_ctxt));
+		new_fltr.fltr_act = NSE_FWD_TO_VSI;
+		new_fltr.vsi_handle = vsi_handle;
+		new_fltr.fwd_id.hw_vsi_id = hw_vsi_id;
+
+		f_list_entry.fltr_info = new_fltr;
+		lut_list = &sw->lut_list[lut_id];
+
+		status = nse_add_rule_internal(hw, lut_list, &f_list_entry);
+		if (status)
+			return status;
+	}
+
+	return status;
+}
diff --git a/drivers/net/nse/nse_switch.h b/drivers/net/nse/nse_switch.h
index 5859dc3749..3c42175c87 100644
--- a/drivers/net/nse/nse_switch.h
+++ b/drivers/net/nse/nse_switch.h
@@ -63,6 +63,34 @@ enum nse_sw_fwd_act_type {
 	NSE_INVAL_ACT
 };
 
+enum nse_promisc_flags {
+	NSE_PROMISC_UCAST_RX = 0x1,
+	NSE_PROMISC_UCAST_TX = 0x2,
+	NSE_PROMISC_MCAST_RX = 0x4,
+	NSE_PROMISC_MCAST_TX = 0x8,
+	NSE_PROMISC_BCAST_RX = 0x10,
+	NSE_PROMISC_BCAST_TX = 0x20,
+	NSE_PROMISC_VLAN_RX = 0x40,
+	NSE_PROMISC_VLAN_TX = 0x80,
+};
+
+#define NSE_UCAST_PROMISC_BITS (NSE_PROMISC_UCAST_TX | NSE_PROMISC_UCAST_RX)
+#define NSE_UCAST_VLAN_PROMISC_BITS (NSE_PROMISC_UCAST_TX | \
+				     NSE_PROMISC_UCAST_RX | \
+				     NSE_PROMISC_VLAN_TX  | \
+				     NSE_PROMISC_VLAN_RX)
+#define NSE_MCAST_PROMISC_BITS (NSE_PROMISC_MCAST_TX | NSE_PROMISC_MCAST_RX)
+#define NSE_MCAST_VLAN_PROMISC_BITS (NSE_PROMISC_MCAST_TX | \
+				     NSE_PROMISC_MCAST_RX | \
+				     NSE_PROMISC_VLAN_TX  | \
+				     NSE_PROMISC_VLAN_RX)
+
+enum nse_promisc_mactype {
+	NSE_PROMISC_MACTYPE_UCAST = 0,
+	NSE_PROMISC_MACTYPE_BCAST = 0x0010,
+	NSE_PROMISC_MACTYPE_MCAST = 0x0020,
+};
+
 struct nse_fltr_info {
 	/* Look up type means LUT id fixed by firmware */
 	enum nse_sw_lkup_type lkup_type;
@@ -141,4 +169,9 @@ int nse_remove_rule_list(struct nse_hw *hw, struct list_head *list,
 			 u32 allowed_types);
 void nse_remove_vsi_fltr_rule(struct nse_hw *hw, u16 vsi_handle);
 
+int nse_set_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
+			u16 vid);
+int nse_clear_vsi_promisc(struct nse_hw *hw, u16 vsi_handle, u8 promisc_mask,
+			  u16 vid);
+
 #endif /* _NSE_SWITCH_H_ */
-- 
2.51.0


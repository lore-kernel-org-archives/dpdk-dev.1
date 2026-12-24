Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8917606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:48 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 072E440640;
	Thu, 24 Dec 2026 03:55:32 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id 926044062C
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:28 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080922t6183c02a
X-QQ-Originating-IP: 8ohqPXk4o17hoAhvXr+dKiQ56//zWLQ7GhMeRPkPWag=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:21 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9977018285135156935
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 18/29] net/nse: add PF interrupt support
Date: Thu, 24 Dec 2026 10:54:21 +0800
Message-Id: <20261224025432.17972-19-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MAu4Ycv3Xufa7VjAg4uPdJSbMO+YkaBYUvyA1Cj1SgBqrm1a8CPwED5A
 hnS8SAhedRtTh3Ox1BUkmHKr6++8figEgXNGOn78Bktjaoac5FFxNihTjuNSdXcSpdXjFbR
 OoKtdWR4LAte6oEP+ed9qjDpF8OMGco3NB8iKFU7Lvsz18aXFFB0pUTwPWVZ1nH/kK+WKWy
 O+0b9puV5j1qlo3iDxLpRXx/glmIO0s4AOewETNxBqoDJvjrQaKuJlyKr6dEr6RT1MFeGgh
 yTSsEWASPaagzW2n41lioLwMGbAi69LCj3wmR2NMEM17saCi5qIdrJl7rihIuFtVdXYNtG0
 qy+y6cy5m1IzQnA2+IexDR1mpU5Qa4SuP7oV47UvHjnM6iwtWHsNaGEuTQdmar0UujR04gl
 WfSlgSrHmg9lsljF6GPjuU/BKEoj7yZbcZlDcdqHPqoR7urVrR614nmYTiO8Dyq5C/jZeBg
 EQFPDMO9ZbL+K3ZFn/N/fGMOP4NuA6IvHE4wFa7MBLH5uRAcfEAALISB8qUERX+AE3v+L75
 awVGu5i/Ve3qedEYVs4bBCu8QbjB1RZoWGA7Nc3l7GrxQPRpSfnOC9lv8V86X+/IZhGXLAJ
 TswZC6nfNAmNqHgYN0+iZQ+DmEbVFD5626VcFo8907F4tab7aLw9gRGfphiJyk/Xyqb4h90
 TCtzuLk2NHh+ZEHekBQBcoKWCqUytRuzyaokWrFS0p5S8uN6/K0YXnMU3W3QFvj0HEhXC3i
 VvxWCxmGWG7NfUpgrIyhKuLn4wGakkn5Lgg1LBj3F/r3VodgPJnWsh46pZ50ksAgyCvGQCT
 qTxMjjLIkpGDTK97thSHvEybPf84Wzh/J5HHAfTgegYRNA7VQMVXgkRNmOYL2f/oDRaQai/
 IIww4scu53mYLbHs8GVtkcHQUNFTLPXVIWrR0/o4ACK1GDw9tZT7K7T3y+eKSeZQzy+KLHK
 SoVVHXMtXi3g+xhnaqIW13/q2JFIbyIgWLO3Rfj5z+Jxblfvscmo55UfVznD7osiI65yFpk
 /1TXrWQT+MIDUHWXvZUmc4vXxO0tqEaLVWDQeELQX+QCsNXe9xvMYeuEqjcm8=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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

Add OICR interrupt handling, interrupt vector initialization and misc IRQ
resource setup. Register the EAL interrupt callback and enable the PF
interrupt during device initialization, and clean them up on close.

Add Rx queue interrupt setup and teardown, bind queues to MSI-X vectors,
and provide rx_queue_intr_enable/disable callbacks.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   1 +
 doc/guides/nics/nse.rst          |   1 +
 drivers/net/nse/nse_common.c     |  24 ++
 drivers/net/nse/nse_common.h     |   3 +
 drivers/net/nse/nse_ethdev.c     | 439 ++++++++++++++++++++++++++++++-
 drivers/net/nse/nse_ethdev.h     |  29 ++
 drivers/net/nse/nse_hw_reg.h     |  58 ++++
 drivers/net/nse/nse_lib.c        |  34 ++-
 drivers/net/nse/nse_lib.h        |   3 +
 drivers/net/nse/nse_type.h       |  32 +++
 10 files changed, 621 insertions(+), 3 deletions(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index a9242990a3..6a8905bf3f 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -5,6 +5,7 @@
 ;
 [Features]
 Speed capabilities   = Y
+Rx interrupt         = Y
 Fast mbuf free       = Y
 Free Tx mbuf on demand = Y
 Queue start/stop     = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 47f38903f9..9986eadf45 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -18,6 +18,7 @@ Features
 - Scattered and gather for TX and RX
 - Checksum offload
 - TSO offload
+- Interrupt mode for RX
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index bae4cf9416..6ab3e1b1bb 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -151,6 +151,30 @@ static int nse_pf_reset(struct nse_hw *hw)
 	return nse_reset_wait_complete(hw, reset_wait_flags);
 }
 
+bool nse_is_reset_in_progress(struct nse_hw *hw)
+{
+	return nse_is_bit_set(NSE_RESET_STATE_PFR_IN_PROGRESS, hw->reset_state) ||
+	       nse_is_bit_set(NSE_RESET_STATE_PFLR_IN_PROGRESS, hw->reset_state) ||
+	       nse_is_bit_set(NSE_RESET_STATE_OICR_RECV, hw->reset_state) ||
+	       nse_is_bit_set(NSE_RESET_STATE_HIGH_RESET_CORER_REQ, hw->reset_state) ||
+	       nse_is_bit_set(NSE_RESET_STATE_HIGH_RESET_CORER_RECV, hw->reset_state);
+}
+
+void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw)
+{
+	nse_info(hw, "[%s] detect high_reset", __func__);
+
+	hw->high_reset_oicr_corer_count++;
+
+	if (!nse_test_and_set_bit(NSE_RESET_STATE_OICR_RECV, hw->reset_state)) {
+		nse_set_bit(NSE_RESET_STATE_HIGH_RESET_CORER_RECV, hw->reset_state);
+
+		nse_set_no_poll(hw, false);
+
+		hw->high_reset_ongoing = true;
+	}
+}
+
 /**
  * nse_aq_discover_func_caps
  * @hw: pointer to the HW struct
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 08ad6c37ba..8e3876317d 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -35,6 +35,9 @@ int nse_lmac_phy_init_early(struct nse_hw *hw);
 int nse_init_pf(struct nse_pf *pf);
 void nse_deinit_pf(struct nse_pf *pf);
 
+bool nse_is_reset_in_progress(struct nse_hw *hw);
+void nse_high_reset_detect_on_oicr_core_reset(struct nse_hw *hw);
+
 int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
 			      u16 vsi_abs_num, u8 ll_tc_map);
 
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 6a364e33c3..730c3ecd69 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -11,6 +11,7 @@
 #include "nse_osdep.h"
 #include "nse_devids.h"
 #include "nse_type.h"
+#include "nse_hw_reg.h"
 #include "nse_logs.h"
 #include "nse_common.h"
 #include "nse_ethdev.h"
@@ -218,14 +219,370 @@ nse_init_mac_address(struct rte_eth_dev *dev)
 	return 0;
 }
 
+void
+nse_set_no_poll(struct nse_hw *hw, bool link_change)
+{
+	hw->no_poll = (link_change && !hw->link_up) ||
+		      hw->high_reset_ongoing ||
+		      nse_is_reset_in_progress(hw) ||
+		      nse_is_bit_set(NSE_RESET_STATE_PREPARED_FOR_RESET,
+				     hw->reset_state) ||
+		      nse_is_bit_set(NSE_RESET_STATE_IN_AUTO_RESET_REBUILD,
+				     hw->reset_state);
+
+	nse_debug(hw, NSE_DBG_SYS,
+		  "[%s] no_poll=%d, link_up=%d, reset_in_progress=%d, "
+		  "prepared_for_reset=%d, auto_reset_rebuild=%d",
+		  __func__,
+		  hw->no_poll, hw->link_up,
+		  nse_is_reset_in_progress(hw),
+		  nse_is_bit_set(NSE_RESET_STATE_PREPARED_FOR_RESET,
+				 hw->reset_state),
+		  nse_is_bit_set(NSE_RESET_STATE_IN_AUTO_RESET_REBUILD,
+				 hw->reset_state));
+}
+
+static void
+nse_pf_enable_irq0(struct nse_pf *pf)
+{
+	struct nse_hw *hw = &pf->adapter->hw;
+	u32 val;
+
+	/* reset the registers */
+	wr32(hw, NSE_REG_OICR_ENA, 0); /* disable all first */
+	wr32(hw, NSE_REG_OICR, 0xFFFFFFFF); /* write one to clear */
+	nse_flush(hw);
+
+	val = (NSE_REG_OICR_CORE_RESET |
+	       NSE_REG_OICR_OVERHEAT |
+	       NSE_REG_OICR_REG_TIMEOUT |
+	       NSE_REG_OICR_HI_INT |
+	       NSE_REG_OICR_ME_INT |
+	       NSE_REG_OICR_LO_INT |
+	       NSE_REG_OICR_PCORE_EVENT |
+	       NSE_REG_OICR_TSC_REKEY |
+	       NSE_REG_OICR_FDIR |
+	       NSE_REG_OICR_HMC_ERR |
+	       NSE_REG_OICR_PEC_WDT |
+	       NSE_REG_OICR_MAL_DETECT);
+
+	pf->oicr_ena = val;
+
+	wr32(hw, NSE_REG_OICR_ENA, val);
+	wr32(hw, NSE_REG_OICR_MASK, ~val); /* unmask all ENA, mask !ENA */
+	nse_flush(hw);
+
+	val = NSE_REG_OICR_CTL_MSIX_INDEX_S(pf->misc_irq_idx) |
+	      NSE_REG_OICR_CTL_CAUSE_ENA;
+	wr32(hw, NSE_REG_OICR_CTL, val);
+
+	val = NSE_REG_PMBX_CTL_MSIX_IDX(pf->misc_irq_idx) |
+	      NSE_REG_PMBX_CTL_CAUSE_EN |
+	      NSE_REG_PMBX_CTL_PF_IDX_S(hw->pcore_pf_id);
+	wr32(hw, NSE_REG_PMBX_CTL, val);
+	nse_flush(hw);
+
+	wr32(hw, NSE_REG_INT_DYN_CTLN(pf->misc_irq_idx),
+	     NSE_REG_INT_DYN_CTLN_CLEARPBA | NSE_REG_INT_DYN_CTLN_INTMSK_VLD);
+	nse_flush(hw);
+}
+
+static void
+nse_pf_disable_irq0(struct nse_pf *pf)
+{
+	struct nse_hw *hw = &pf->adapter->hw;
+
+	/* Disable all interrupt types */
+	wr32(hw, NSE_REG_INT_DYN_CTLN(pf->misc_irq_idx),
+	     NSE_REG_INT_DYN_CTLN_WB_ON_ITR |
+	     NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+	     NSE_REG_INT_DYN_CTLN_INTMSK);
+
+	nse_flush(hw);
+}
+
+static void
+nse_init_interrupt_irqvec(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	u32 i;
+	u32 regval;
+	u32 itr;
+
+	nse_ftrace(hw, NSE_DBG_SYS);
+
+	itr = nse_calc_itr_interval(NSE_ITR_INTERVAL_DEFAULT);
+
+	regval = (NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+		  NSE_REG_INT_DYN_CTLN_INTMSK |
+		  NSE_REG_INT_DYN_CTLN_CLEARPBA |
+		  NSE_REG_INT_DYN_CTLN_ITR_VALID |
+		  NSE_REG_INT_DYN_CTLN_ITR_INTERVAL_S(itr) |
+		  NSE_REG_INT_DYN_CTLN_WB_ON_ITR);
+
+	for (i = 0; i < pf->irq_space_size; i++)
+		wr32(hw, NSE_REG_INT_DYN_CTLN(i), regval);
+}
+
+static void
+nse_interrupt_handler(void *param)
+{
+	struct rte_eth_dev *dev = param;
+	u32 oicr, oicr_ena, oicr_remain;
+	struct nse_hw *hw;
+	struct nse_pf *pf;
+
+	hw = nse_dev_hw(dev);
+	pf = nse_dev_pf(dev);
+
+	/* Disable interrupt */
+	nse_pf_disable_irq0(pf);
+
+	/* read out interrupt causes */
+	oicr = rd32(hw, NSE_REG_OICR);
+	oicr_ena = rd32(hw, NSE_REG_OICR_ENA);
+
+	if (oicr_ena != pf->oicr_ena) {
+		nse_warn(hw, "configuration mismatch between OICR_ENA register and pf->oicr_ena");
+		nse_warn(hw, "\t OICR_ENA register: %X", oicr_ena);
+		nse_warn(hw, "\t pf->oicr_ena: %X", pf->oicr_ena);
+	}
+
+	if (oicr & (NSE_REG_OICR_HI_INT | NSE_REG_OICR_ME_INT |
+		    NSE_REG_OICR_LO_INT)) {
+		oicr_ena &= ~(NSE_REG_OICR_HI_INT | NSE_REG_OICR_ME_INT |
+			      NSE_REG_OICR_LO_INT);
+
+		if (oicr & NSE_REG_OICR_HI_INT)
+			nse_err(hw,
+				"[%s] receive HI_INT, expect FW should start high-reset flow soon",
+				__func__);
+		if (oicr & NSE_REG_OICR_ME_INT)
+			nse_info(hw, "[%s] receive ME_INT, can ignore",
+				 __func__);
+		if (oicr & NSE_REG_OICR_LO_INT)
+			nse_info(hw, "[%s] receive LO_INT, can ignore",
+				 __func__);
+	}
+
+	if (oicr & NSE_REG_OICR_CORE_RESET) {
+		/* we have a reset warning */
+		oicr_ena &= ~NSE_REG_OICR_CORE_RESET;
+		nse_high_reset_detect_on_oicr_core_reset(hw);
+	}
+
+	/* Report any remaining unexpected interrupts */
+	oicr_remain = oicr & oicr_ena;
+	if (oicr_remain)
+		nse_err(hw, "unhandled interrupt oicr=0x%08x", oicr_remain);
+
+	wr32(hw, NSE_REG_OICR, oicr); /* write one to clear */
+
+	nse_set_bit(NSE_ADMINQ_EVENT_PENDING, pf->state);
+
+	/* Enable interrupt */
+	nse_pf_enable_irq0(pf);
+	rte_intr_ack(dev->intr_handle);
+}
+
+static void
+nse_vsi_queues_bind_intr(struct nse_vsi *vsi, struct rte_eth_dev *dev)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	u16 nb_msix = RTE_MIN(vsi->num_q_vectors,
+			      rte_intr_nb_efd_get(intr_handle));
+	u16 msix_vect = vsi->base_vector;
+	u16 queue_idx = 0;
+	int record = 0;
+	int i;
+
+	/* PF bind interrupt */
+	if (rte_intr_dp_is_en(intr_handle)) {
+		queue_idx = 0;
+		record = 1;
+	}
+
+	/* bind RXQ to lan-irq-vector */
+	for (i = 0; i < vsi->num_rxq; i++) {
+		if (nb_msix <= 1) {
+			if (!rte_intr_allow_others(intr_handle))
+				msix_vect = NSE_MISC_VEC_ID;
+
+			/* uio mapping all queue to one msix_vect */
+			for (; i < vsi->num_rxq; i++) {
+				vsi->rxq_vec_map[i] = msix_vect;
+
+				if (!!record)
+					rte_intr_vec_list_index_set(intr_handle,
+								    queue_idx + i,
+								    msix_vect);
+			}
+
+			break;
+		}
+
+		vsi->rxq_vec_map[i] = msix_vect;
+
+		/* vfio 1:1 queue/msix_vect mapping */
+		if (!!record)
+			rte_intr_vec_list_index_set(intr_handle,
+						    queue_idx + i,
+						    msix_vect);
+
+		msix_vect++;
+		nb_msix--;
+	}
+}
+
+static void
+nse_vsi_disable_queues_intr(struct nse_vsi *vsi, struct rte_eth_dev *dev)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	struct nse_hw *hw = vsi->hw;
+
+	if (rte_intr_allow_others(intr_handle))
+		/* vfio-pci */
+		nse_vsi_dis_irq(vsi);
+	else
+		/* igb_uio */
+		wr32(hw, NSE_REG_INT_DYN_CTLN(0),
+		     NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+		     NSE_REG_INT_DYN_CTLN_INTMSK |
+		     NSE_REG_INT_DYN_CTLN_WB_ON_ITR);
+}
+
+static void
+nse_vsi_enable_queues_intr(struct nse_vsi *vsi, struct rte_eth_dev *dev)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	struct nse_hw *hw = vsi->hw;
+	u16 msix_intr, i;
+	u32 regval;
+
+	if (dev->data->dev_conf.intr_conf.rxq)
+		regval = NSE_REG_INT_DYN_CTLN_CLEARPBA |
+			 NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+			 NSE_REG_INT_DYN_CTLN_WB_ON_ITR;
+	else
+		regval = NSE_REG_INT_DYN_CTLN_CLEARPBA |
+			 NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+			 NSE_REG_INT_DYN_CTLN_INTMSK |
+			 NSE_REG_INT_DYN_CTLN_WB_ON_ITR;
+
+	if (rte_intr_allow_others(intr_handle)) {
+		for (i = 0; i < vsi->num_rxq; i++) {
+			msix_intr = vsi->base_vector + i;
+			wr32(hw, NSE_REG_INT_DYN_CTLN(msix_intr), regval);
+		}
+	} else {
+		wr32(hw, NSE_REG_INT_DYN_CTLN(0), regval);
+	}
+}
+
+static int
+nse_rxq_intr_setup(struct rte_eth_dev *dev)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	struct nse_vsi *vsi = nse_dev_adapter(dev)->pf.main_vsi;
+	u32 intr_vector = 0;
+
+	rte_intr_disable(intr_handle);
+
+	/* check and configure queue intr-vector mapping */
+	if ((rte_intr_cap_multiple(intr_handle) ||
+	     dev->data->dev_conf.intr_conf.rxq != 0)) {
+		intr_vector = dev->data->nb_rx_queues;
+		if (intr_vector > NSE_MAX_INTR_QUEUE_NUM ||
+		    intr_vector > vsi->num_q_vectors) {
+			PMD_DRV_LOG(ERR, "At most %d or %d intr queues supported",
+				    NSE_MAX_INTR_QUEUE_NUM, vsi->num_q_vectors);
+			return -ENOTSUP;
+		}
+		if (rte_intr_efd_enable(intr_handle, intr_vector))
+			return -1;
+	}
+
+	if (rte_intr_dp_is_en(intr_handle)) {
+		if (rte_intr_vec_list_alloc(intr_handle, NULL,
+					    dev->data->nb_rx_queues)) {
+			PMD_DRV_LOG(ERR,
+				    "Failed to allocate %d rx_queues intr_vec",
+				    dev->data->nb_rx_queues);
+			return -ENOMEM;
+		}
+	}
+
+	/* Map queues with MSIX interrupt */
+	nse_vsi_queues_bind_intr(vsi, dev);
+
+	/* Enable interrupts for all the queues */
+	nse_vsi_enable_queues_intr(vsi, dev);
+
+	rte_intr_enable(intr_handle);
+
+	return 0;
+}
+
+static int
+nse_rx_queue_intr_disable(struct rte_eth_dev *dev, u16 queue_id)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	struct nse_hw *hw = nse_dev_hw(dev);
+	u16 msix_intr;
+
+	msix_intr = rte_intr_vec_list_index_get(intr_handle, queue_id);
+
+	if (msix_intr == NSE_MISC_VEC_ID) {
+		/* don't disable misc-irq-vector */
+		return 0;
+	}
+
+	wr32(hw, NSE_REG_INT_DYN_CTLN(msix_intr),
+	     NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+	     NSE_REG_INT_DYN_CTLN_INTMSK |
+	     NSE_REG_INT_DYN_CTLN_WB_ON_ITR);
+
+	nse_flush(hw);
+
+	return 0;
+}
+
+static int
+nse_rx_queue_intr_enable(struct rte_eth_dev *dev, u16 queue_id)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
+	struct nse_hw *hw = nse_dev_hw(dev);
+	u16 msix_intr;
+
+	msix_intr = rte_intr_vec_list_index_get(intr_handle, queue_id);
+
+	wr32(hw, NSE_REG_INT_DYN_CTLN(msix_intr),
+	     NSE_REG_INT_DYN_CTLN_CLEARPBA |
+	     NSE_REG_INT_DYN_CTLN_INTMSK_VLD);
+
+	nse_flush(hw);
+
+	rte_intr_ack(pci_dev->intr_handle);
+
+	return 0;
+}
+
 static int
 nse_dev_init(struct rte_eth_dev *dev, void *param)
 {
 	struct nse_adapter_init_param *init_param = (struct nse_adapter_init_param *)param;
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
+	u16 misc_irq_idx;
 	int ret = 0;
 
 	dev->dev_ops = &nse_eth_dev_ops;
@@ -264,6 +621,9 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	if (dev->data->dev_conf.lpbk_mode)
 		hw->devargs.loopback_mode = NSE_LOOPBACK_MODE_SWITCH;
 
+	/* pre set here, actually request later in local var: misc_irq_idx */
+	pf->misc_irq_idx = 0;
+
 	ret = nse_init_hw(hw);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_hw(), ret=%d", ret);
@@ -327,10 +687,26 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_clear_interrupt;
 	}
 
+	nse_init_interrupt_irqvec(pf);
+
+	ret = nse_get_res(pf->irq_tracker_self_region, 1,
+			  NSE_RES_IRQ_ID_MISC, &misc_irq_idx);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: get_res() for misc irq, ret=%d", ret);
+		goto err_clear_interrupt;
+	}
+	if (misc_irq_idx != 0) {
+		PMD_INIT_LOG(ERR, "FAIL: misc irq idx %u is not 0", misc_irq_idx);
+		nse_free_res(pf->irq_tracker_self_region, misc_irq_idx,
+			     NSE_RES_IRQ_ID_MISC);
+		ret = -EIO;
+		goto err_clear_interrupt;
+	}
+
 	ret = nse_init_mac_address(dev);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_mac_address(), ret=%d", ret);
-		goto err_clear_interrupt;
+		goto err_free_misc_irq;
 	}
 
 	ret = nse_setup_pf_sw(pf);
@@ -339,13 +715,40 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_free_mac_addr;
 	}
 
+	/* register callback func to eal lib */
+	ret = rte_intr_callback_register(intr_handle,
+					 nse_interrupt_handler, dev);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: intr_callback_register(), ret=%d", ret);
+		goto err_release_vsi;
+	}
+
+	nse_pf_enable_irq0(pf);
+
+	/* enable uio intr after callback register */
+	ret = rte_intr_enable(intr_handle);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: intr_enable(), ret=%d", ret);
+		goto err_unregister_intr;
+	}
+
 	hw->probe_remove_state = 0;
 
 	return 0;
 
+err_unregister_intr:
+	rte_intr_disable(intr_handle);
+	nse_pf_disable_irq0(pf);
+	rte_intr_callback_unregister(intr_handle, nse_interrupt_handler, dev);
+err_release_vsi:
+	nse_vsi_release_all(pf);
+	pf->main_vsi = NULL;
 err_free_mac_addr:
 	rte_free(dev->data->mac_addrs);
 	dev->data->mac_addrs = NULL;
+err_free_misc_irq:
+	nse_free_res(pf->irq_tracker_self_region, misc_irq_idx,
+		     NSE_RES_IRQ_ID_MISC);
 err_clear_interrupt:
 	nse_clear_interrupt_scheme(pf);
 err_clear_rss:
@@ -410,12 +813,22 @@ nse_dev_configure(struct rte_eth_dev *dev)
 	vsi->num_txq = data->nb_tx_queues;
 
 	nse_vsi_map_rings_to_vectors_default(vsi);
+
+	/* enable Rx interrupt and mapping Rx queue to interrupt vector */
+	ret = nse_rxq_intr_setup(dev);
+	if (ret) {
+		PMD_DRV_LOG(ERR, "FAIL: rxq_intr_setup(), ret=%d", ret);
+		return ret;
+	}
+
 	return 0;
 }
 
 static int
 nse_dev_stop(struct rte_eth_dev *dev)
 {
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	struct nse_adapter *ad = nse_dev_adapter(dev);
 	struct rte_eth_dev_data *data = dev->data;
 	struct nse_pf *pf = &ad->pf;
@@ -427,6 +840,13 @@ nse_dev_stop(struct rte_eth_dev *dev)
 	for (i = data->nb_tx_queues; i > 0; i--)
 		nse_tx_queue_stop(dev, i - 1);
 
+	/* disable all queue interrupts */
+	nse_vsi_disable_queues_intr(pf->main_vsi, dev);
+
+	/* Clean datapath event and queue/vec mapping */
+	rte_intr_efd_disable(intr_handle);
+	rte_intr_vec_list_free(intr_handle);
+
 	pf->adapter_stopped = true;
 	data->dev_started = 0;
 	return 0;
@@ -469,6 +889,8 @@ nse_dev_start(struct rte_eth_dev *dev)
 static int
 __nse_dev_close(struct rte_eth_dev *dev)
 {
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct rte_intr_handle *intr_handle = pci_dev->intr_handle;
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
@@ -477,6 +899,16 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	/* Since stop will make link down, then the link event will be
+	 * triggered, disable the irq firstly to avoid the port_info etc
+	 * resources deallocation causing the interrupt service thread
+	 * crash.
+	 */
+	nse_pf_disable_irq0(pf);
+
+	rte_intr_callback_unregister_sync(intr_handle,
+					  nse_interrupt_handler, dev);
+
 	ret = nse_dev_stop(dev);
 	if (ret)
 		return ret;
@@ -488,6 +920,9 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	nse_clear_lanq_scheme(pf);
 	nse_clear_vsi_scheme(pf);
 
+	/* disable uio intr before deinit_hw */
+	rte_intr_disable(intr_handle);
+
 	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
 
@@ -811,6 +1246,8 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.tx_queue_stop = nse_tx_queue_stop,
 	.rx_queue_setup = nse_dev_rx_queue_setup,
 	.rx_queue_release = nse_dev_rx_queue_release,
+	.rx_queue_intr_enable = nse_rx_queue_intr_enable,
+	.rx_queue_intr_disable = nse_rx_queue_intr_disable,
 	.tx_queue_setup = nse_dev_tx_queue_setup,
 	.tx_queue_release = nse_dev_tx_queue_release,
 	.tx_done_cleanup = nse_tx_done_cleanup,
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index d97b2121c7..0e865fab38 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -6,6 +6,24 @@
 
 #define NSE_BUF_SIZE_MIN		1024
 
+#define NSE_MAX_INTR_QUEUE_NUM		256
+
+#define NSE_MISC_VEC_ID			RTE_INTR_VEC_ZERO_OFFSET
+
+#define NSE_ITR_INTERVAL_MAX_USEC	8190
+#define NSE_ITR_INTERVAL_20K		50
+#define NSE_ITR_INTERVAL_DEFAULT	NSE_ITR_INTERVAL_20K
+
+static inline uint16_t
+nse_calc_itr_interval(int16_t interval_in_us)
+{
+	if (interval_in_us > NSE_ITR_INTERVAL_MAX_USEC)
+		interval_in_us = NSE_ITR_INTERVAL_DEFAULT;
+
+	/* Convert to hardware count, as writing each 1 represents 2 us */
+	return interval_in_us / 2;
+}
+
 #define NSE_DEFAULT_RX_FREE_THRESH	32
 #define NSE_DEFAULT_RX_PTHRESH		8
 #define NSE_DEFAULT_RX_HTHRESH		8
@@ -71,6 +89,15 @@ nse_dev_adapter(struct rte_eth_dev *dev)
 	return ad;
 }
 
+static inline struct nse_pf *
+nse_dev_pf(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_pf *pf = &ad->pf;
+
+	return pf;
+}
+
 static inline struct nse_hw *
 nse_dev_hw(struct rte_eth_dev *dev)
 {
@@ -91,4 +118,6 @@ nse_pf_hw(struct nse_pf *pf)
 
 #define NSE_MAIN_VSI_NUM_MACADDR_MAX		64
 
+void nse_set_no_poll(struct nse_hw *hw, bool link_change);
+
 #endif /* _NSE_ETHDEV_H_ */
diff --git a/drivers/net/nse/nse_hw_reg.h b/drivers/net/nse/nse_hw_reg.h
index 92327fc5dd..3fb73c2f01 100644
--- a/drivers/net/nse/nse_hw_reg.h
+++ b/drivers/net/nse/nse_hw_reg.h
@@ -23,6 +23,49 @@
 
 #define NSE_REG_RSP_BUF(_i)		(0x30 + ((_i) * 4))
 
+#define NSE_REG_OICR_CTL		0x80
+#define NSE_REG_OICR_CTL_CAUSE_ENA		BIT(16)
+#define NSE_REG_OICR_CTL_MSIX_INDEX_S(v)	NSE_S((v), 0x3FF, 0)
+#define NSE_REG_OICR_CTL_MSIX_INDEX_G(v)	NSE_G((v), 0x3FF, 0)
+
+#define NSE_REG_OICR			0x84
+#define NSE_REG_OICR_CORE_RESET		BIT(31)
+#define NSE_REG_OICR_PERST		BIT(30)
+#define NSE_REG_OICR_OVERHEAT		BIT(29)
+#define NSE_REG_OICR_SPI		BIT(28)
+#define NSE_REG_OICR_REG_TIMEOUT	BIT(27)
+#define NSE_REG_OICR_HI_INT		BIT(26)
+#define NSE_REG_OICR_ME_INT		BIT(25)
+#define NSE_REG_OICR_LO_INT		BIT(24)
+#define NSE_REG_OICR_INT_FLUSH_DN	BIT(23)
+#define NSE_REG_OICR_PCORE_EVENT	BIT(22)
+#define NSE_REG_OICR_TCP_TIMER		BIT(21)
+#define NSE_REG_OICR_SWINT		BIT(20)
+#define NSE_REG_OICR_PAUSE_DN		BIT(19)
+#define NSE_REG_OICR_RPB_B_RX_MISS	BIT(18)
+#define NSE_REG_OICR_RPB_A_RX_MISS	BIT(17)
+#define NSE_REG_OICR_ETH_PCS_B		BIT(16)
+#define NSE_REG_OICR_ETH_PCS_A		BIT(15)
+#define NSE_REG_OICR_MNG_WDT		BIT(14)
+#define NSE_REG_OICR_PFC_DEADLOCK	BIT(13)
+#define NSE_REG_OICR_ETH_PHY_EVENT	BIT(12)
+#define NSE_REG_OICR_ETH_MAC_B_EVENT	BIT(11)
+#define NSE_REG_OICR_ETH_MAC_A_EVENT	BIT(10)
+#define NSE_REG_OICR_TSC_REKEY		BIT(9)
+#define NSE_REG_OICR_FDIR		BIT(8)
+#define NSE_REG_OICR_TC_MRK		BIT(7)
+#define NSE_REG_OICR_STORM_DETECT	BIT(6)
+#define NSE_REG_OICR_WAKE		BIT(5)
+#define NSE_REG_OICR_HMC_ERR		BIT(4)
+#define NSE_REG_OICR_PEC_WDT		BIT(3)
+#define NSE_REG_OICR_QUEUE_TIMEOUT	BIT(2)
+#define NSE_REG_OICR_MAL_DETECT		BIT(1)
+#define NSE_REG_OICR_QUEUE		BIT(0)
+
+#define NSE_REG_OICR_ENA		0x88
+#define NSE_REG_OICR_MASK		0x8c
+#define NSE_REG_OICR_SET		0x90
+
 /***************** PF BAR0 Registers *****************/
 #define NSE_REG_PMBX_ATQBAH		0x700
 #define NSE_REG_PMBX_ATQBAL		0x704
@@ -39,6 +82,21 @@
 #define NSE_REG_PMBX_CTL		0x728
 #define  NSE_REG_PMBX_CTL_MSIX_IDX(v)	NSE_S((v), 0x3FF, 13)
 #define  NSE_REG_PMBX_CTL_CAUSE_EN	BIT(12)
+#define  NSE_REG_PMBX_CTL_PF_IDX_S(v)	NSE_S((v), 0x3, 23)
+#define  NSE_REG_PMBX_CTL_PF_IDX_G(v)	NSE_G((v), 0x3, 23)
+
+#define NSE_REG_INT_DYN_CTLN(_i)	(0x5000 + ((_i) * 4))
+#define NSE_REG_INT_DYN_CTLN_WB_ON_ITR		BIT(30)
+#define NSE_REG_INT_DYN_CTLN_AUTO_MSK_DIS_VLD	BIT(25)
+#define NSE_REG_INT_DYN_CTLN_AUTO_MSK_DIS	BIT(24)
+#define NSE_REG_INT_DYN_CTLN_ITR_VALID		BIT(20)
+#define NSE_REG_INT_DYN_CTLN_ITR_INTERVAL_S(v)	NSE_S((v), 0xFFF, 8)
+#define NSE_REG_INT_DYN_CTLN_ITR_INTERVAL_G(v)	NSE_G((v), 0xFFF, 8)
+#define NSE_REG_INT_DYN_CTLN_SWINT_TYPE		BIT(5)
+#define NSE_REG_INT_DYN_CTLN_SWINT_TRIG		BIT(4)
+#define NSE_REG_INT_DYN_CTLN_CLEARPBA		BIT(2)
+#define NSE_REG_INT_DYN_CTLN_INTMSK_VLD		BIT(1)
+#define NSE_REG_INT_DYN_CTLN_INTMSK		BIT(0)
 
 #define NSE_REG_QTX_DBELL(_i)		(0x6000 + ((_i) * 8))
 #define NSE_REG_QRX_TAIL(_i)		(0x6004 + ((_i) * 8))
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 50b8d43780..baba52dbdc 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -12,6 +12,7 @@
 #include "nse_logs.h"
 #include "nse_lib.h"
 #include "nse_common.h"
+#include "nse_hw_reg.h"
 
 const char *nse_vsi_type_str(enum nse_vsi_type vsi_type)
 {
@@ -257,7 +258,7 @@ static int nse_search_res(struct nse_res_tracker *res, u16 needed, u16 id)
  *
  * Returns 0 on success, or a negative error code on failure
  */
-static int
+int
 nse_get_res(struct nse_res_tracker *res, u16 needed, u16 id, u16 *index)
 {
 	int ret;
@@ -286,7 +287,7 @@ nse_get_res(struct nse_res_tracker *res, u16 needed, u16 id, u16 *index)
  * @index: starting index previously provided by nse_get_res
  * @id: identifier to track owner
  */
-static void
+void
 nse_free_res(struct nse_res_tracker *res, u16 index, u16 id)
 {
 	int i;
@@ -2174,6 +2175,33 @@ nse_vsi_setup(struct nse_pf *pf, enum nse_vsi_type type)
 	return NULL;
 }
 
+static u16
+nse_calc_lan_irq_vector_reg_idx(struct nse_vsi *vsi, u16 v_idx)
+{
+	return v_idx + vsi->base_vector;
+}
+
+void nse_vsi_dis_irq(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	u16 reg_idx, i;
+
+	if (!vsi->base_vector || vsi->base_vector == NSE_INVAL_IRQ_ID)
+		return;
+
+	for (i = 0; i < vsi->num_q_vectors; i++) {
+		reg_idx = nse_calc_lan_irq_vector_reg_idx(vsi, i);
+
+		/* mask it: INTMSK_VLD=1, INTMSK=1 */
+		wr32(hw, NSE_REG_INT_DYN_CTLN(reg_idx),
+		     (NSE_REG_INT_DYN_CTLN_INTMSK_VLD |
+		      NSE_REG_INT_DYN_CTLN_INTMSK |
+		      NSE_REG_INT_DYN_CTLN_WB_ON_ITR));
+	}
+
+	nse_flush(hw);
+}
+
 static void nse_vsi_release(struct nse_vsi *vsi)
 {
 	struct nse_hw *hw = vsi->hw;
@@ -2181,6 +2209,8 @@ static void nse_vsi_release(struct nse_vsi *vsi)
 	nse_debug(hw, NSE_DBG_SYS, "[%s] VSI (idx=%d, rel_id=%d, abs_id=%d)",
 		  __func__, vsi->idx, vsi->vsi_rel_num, vsi->vsi_abs_num);
 
+	nse_vsi_dis_irq(vsi);
+
 	if (vsi->type != NSE_VSI_VF)
 		nse_vsi_release_lanq_irq_space(vsi);
 
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index 1d6d629f7e..cd5d759e4e 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -85,6 +85,9 @@ struct nse_vsi_ctx *nse_get_vsi_ctx(struct nse_hw *hw, u16 vsi_handle);
 int nse_vsi_cfg_rx_max(struct nse_vsi *vsi, u32 rxmax);
 void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi);
 void nse_vsi_release_all(struct nse_pf *pf);
+void nse_vsi_dis_irq(struct nse_vsi *vsi);
+int nse_get_res(struct nse_res_tracker *res, u16 needed, u16 id, u16 *index);
+void nse_free_res(struct nse_res_tracker *res, u16 index, u16 id);
 int nse_setup_pf_sw(struct nse_pf *pf);
 
 int nse_vsi_update_switch(struct nse_vsi *vsi,
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index b85cd444fc..fe7ef32558 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -53,6 +53,17 @@ enum nse_pf_flags {
 	NSE_PF_FLAGS_NBITS		/* must be last */
 };
 
+enum nse_pf_state {
+	NSE_NEEDS_RESTART,
+	NSE_ADMINQ_EVENT_PENDING,
+	NSE_VF_DIS,
+	NSE_SERVICE_SCHED,
+	NSE_SERVICE_DIS,
+	NSE_OICR_INTR_DIS,		/* Global OICR interrupt disabled */
+	NSE_VF_RESETS_DISABLED,		/* disable resets during remove */
+	NSE_STATE_NBITS			/* must be last */
+};
+
 struct nse_pf_sw_conf {
 	/* fixed, only set at init time, not changed after */
 	bool lan_tx_use_cq;
@@ -78,6 +89,7 @@ struct nse_pf {
 	struct rte_eth_dev_data *dev_data;
 	bool adapter_stopped;
 	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
+	nse_declare_bitmap(state, NSE_STATE_NBITS);
 
 	struct nse_pf_sw_conf sw_conf;
 
@@ -121,6 +133,9 @@ struct nse_pf {
 	u16 irq_tracker_self_region_size;
 	struct nse_lock irq_tracker_self_region_mutex;
 
+	u16 misc_irq_idx;
+	u32 oicr_ena;
+
 	struct nse_dma_mem tso_hsb;
 	bool tso_hsb_usable;
 
@@ -593,6 +608,18 @@ struct nse_legacy_switch {
 	struct nse_legacy_ethtype_fltr ethtype_table[NSE_LEGACY_ETHTYPE_TALBE_ENTRY_NUM];
 };
 
+enum nse_reset_state {
+	NSE_RESET_STATE_PREPARED_FOR_RESET,
+	NSE_RESET_STATE_PFR_IN_PROGRESS,	/* PFR */
+	NSE_RESET_STATE_PFLR_IN_PROGRESS,	/* PFLR */
+	NSE_RESET_STATE_OICR_RECV,
+	NSE_RESET_STATE_HIGH_RESET_CORER_REQ,	/* this driver instance is requesting core-reset */
+	NSE_RESET_STATE_HIGH_RESET_CORER_RECV,	/* set by OICR handler */
+	NSE_RESET_STATE_IN_AUTO_RESET_REBUILD,
+	NSE_RESET_STATE_FAILED,			/* set by reset/rebuild */
+	NSE_RESET_STATE_NBITS			/* must be last */
+};
+
 /* Port hardware description */
 struct nse_hw {
 	u8 *hw_addr;
@@ -644,9 +671,14 @@ struct nse_hw {
 	struct nse_aqc_xchg_ver_fw_ver fw_ver;
 	bool refused_by_fw;
 
+	nse_declare_bitmap(reset_state, NSE_RESET_STATE_NBITS);
 	bool high_reset_ongoing;
+	u16 high_reset_oicr_corer_count;
 	u16 reset_wait_flags_mask;
 
+	bool no_poll;
+	bool link_up;
+
 	struct nse_aqm adminq; /* Also use it to acchieve PF mailboxq */
 };
 
-- 
2.51.0


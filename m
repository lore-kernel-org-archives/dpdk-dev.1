Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D32606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 00:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MJKH50+F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D6C89402B3;
	Thu, 10 Dec 2026 01:13:50 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 1003C4027D;
 Thu, 10 Dec 2026 01:13:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796861630; x=1828397630;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kNHy5djsVFplh3kaUQctK/JO2GP8i1YYM1Bf1XN7DD4=;
 b=MJKH50+FrpIljLSSr5McKF39ZMKFnTAiSxY3bR9R66n/WN5pEos2WAR3
 zg/FVS3yIT3A028QmrwWZXqzJGMfcXHBQxjDe2WfwR0amfgJEFfNOjkEG
 5ahKCmJMFTLTlRFkVd1sTizv/qlfxXi6UCLr3SzNEp0Qv2ltxFF8fOfvX
 gDIXjtG12UMhu6Nr+HRjBXsRBYJneVSHu5icS6G0ws+nNTadp+NQcCSLD
 pOCVZkPq17QYrQG34jQPwmUnni6HH5cEyOC93sm1k2fEEi1a4SE3rFecS
 tVV9wsNBdz3WMR4UHGaPYZd9rj4de/Fyxdfqkv6IkzqAlJ4TVSiB4tQxZ A==;
X-CSE-ConnectionGUID: rzy7kDfXRWCJHcVJbqJDcg==
X-CSE-MsgGUID: gXEp/lMiQiiwtAARX83hDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5862618"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5862618"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 16:13:47 -0800
X-CSE-ConnectionGUID: ricg58TZRL+ScdorE+LYqg==
X-CSE-MsgGUID: hhR7wojgSxK/Xf8wcM51+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15222512"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 16:13:46 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v3] net/e1000: fix VF multicast hashes never removed from MTA
Date: Thu, 10 Dec 2026 00:08:14 +0000
Message-Id: <20261210000814.1853533-1-anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261116101306.814093-1-anurag.mandal@intel.com>
References: <20261116101306.814093-1-anurag.mandal@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The igb PF set each VF's multicast hash bits in the
shared MTA but never cleared them, and saved the list in
vfinfo[0] regardless of which VF sent it.
Hashes a VF dropped therefore stayed set, even after an
empty list or a VF reset.
Conversely, setting the PF multicast list rewrote the MTA
without the VF entries, so the VFs lost their multicast
groups.

Store the list per VF and rebuild the MTA from the PF
shadow list plus all VF lists on VF list update, VF
reset and PF list update, similar to the Linux igb
kernel driver.
Port start zeroes the MTA, so also replay the merged
table  there, before Rx is enabled; with VFs, the PF
multicast list now survives a port restart.

VF messages are handled in the interrupt thread and PF
list updates in the application thread, so serialize all
of these with a per-port lock, and write the MTA once on
PF list update so that unchanged VF entries are never
cleared.

Bugzilla ID: 2081
Fixes: be2d648a2dd3 ("igb: add PF support")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
V3: Addressed Bruce Richardson's feedbacks
 - replay the merged MTA under the lock at PF start, so PF groups
   no longer come back only on the next VF event
V2: Addressed Bruce Richardson's feedbacks
 - lock VF/PF multicast list changes and the MTA write against
   the mailbox handler
 - program the MTA once on PF list update instead of PF-only,
   then merged

 drivers/net/intel/e1000/e1000_ethdev.h |  6 ++
 drivers/net/intel/e1000/igb_ethdev.c   |  6 +-
 drivers/net/intel/e1000/igb_pf.c       | 86 +++++++++++++++++++++-----
 3 files changed, 83 insertions(+), 15 deletions(-)

diff --git a/drivers/net/intel/e1000/e1000_ethdev.h b/drivers/net/intel/e1000/e1000_ethdev.h
index 0907c7c259..2c979f2efd 100644
--- a/drivers/net/intel/e1000/e1000_ethdev.h
+++ b/drivers/net/intel/e1000/e1000_ethdev.h
@@ -11,6 +11,7 @@
 #include <rte_flow.h>
 #include <rte_time.h>
 #include <rte_pci.h>
+#include <rte_spinlock.h>
 
 #define E1000_INTEL_VENDOR_ID 0x8086
 
@@ -281,6 +282,8 @@ struct e1000_adapter {
 	struct e1000_interrupt  intr;
 	struct e1000_vfta       shadow_vfta;
 	struct e1000_vf_info    *vfdata;
+	/* protects the MTA, mta_shadow and VF multicast lists against the mailbox handler */
+	rte_spinlock_t          mta_lock;
 	struct e1000_filter_info filter;
 	bool stopped;
 	struct rte_timecounter  systime_tc;
@@ -463,6 +466,9 @@ void igb_pf_mbx_process(struct rte_eth_dev *eth_dev);
 
 int igb_pf_host_configure(struct rte_eth_dev *eth_dev);
 
+void igb_pf_set_mc_addr_list(struct rte_eth_dev *dev,
+	struct rte_ether_addr *mc_addr_set, uint32_t nb_mc_addr);
+
 void igb_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 	struct rte_eth_rxq_info *qinfo);
 
diff --git a/drivers/net/intel/e1000/igb_ethdev.c b/drivers/net/intel/e1000/igb_ethdev.c
index c65a468b26..92ef9f2f7e 100644
--- a/drivers/net/intel/e1000/igb_ethdev.c
+++ b/drivers/net/intel/e1000/igb_ethdev.c
@@ -4809,7 +4809,11 @@ eth_igb_set_mc_addr_list(struct rte_eth_dev *dev,
 		return -E_RTE_SECONDARY;
 
 	hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
-	e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
+	/* with VFs the MTA also holds their hashes, which the base code would drop */
+	if (RTE_ETH_DEV_SRIOV(dev).active)
+		igb_pf_set_mc_addr_list(dev, mc_addr_set, nb_mc_addr);
+	else
+		e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
 	return 0;
 }
 
diff --git a/drivers/net/intel/e1000/igb_pf.c b/drivers/net/intel/e1000/igb_pf.c
index e7f77e69da..d4bdb612c7 100644
--- a/drivers/net/intel/e1000/igb_pf.c
+++ b/drivers/net/intel/e1000/igb_pf.c
@@ -87,6 +87,8 @@ void igb_pf_host_init(struct rte_eth_dev *eth_dev)
 	if (*vfinfo == NULL)
 		rte_panic("Cannot allocate memory for private VF data\n");
 
+	rte_spinlock_init(&E1000_DEV_PRIVATE(eth_dev->data->dev_private)->mta_lock);
+
 	RTE_ETH_DEV_SRIOV(eth_dev).active = RTE_ETH_8_POOLS;
 	RTE_ETH_DEV_SRIOV(eth_dev).nb_q_per_pool = nb_queue;
 	RTE_ETH_DEV_SRIOV(eth_dev).def_vmdq_idx = vf_num;
@@ -122,6 +124,53 @@ void igb_pf_host_uninit(struct rte_eth_dev *dev)
 	*vfinfo = NULL;
 }
 
+static inline void
+igb_mta_set_hash(uint32_t *mta, uint32_t hash)
+{
+	mta[(hash >> 5) & (MAX_MTA_REG - 1)] |= 1U << (hash & 0x1F);
+}
+
+/* Rebuild the MTA shared by the PF and all VFs from their lists; call with mta_lock held */
+static void
+igb_pf_restore_mta(struct rte_eth_dev *dev)
+{
+	struct e1000_hw *hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
+	struct e1000_vf_info *vfinfo =
+		*(E1000_DEV_PRIVATE_TO_P_VFDATA(dev->data->dev_private));
+	uint32_t mta[MAX_MTA_REG];
+	uint16_t vf;
+	int i;
+
+	memcpy(mta, hw->mac.mta_shadow, sizeof(mta));
+
+	for (vf = 0; vf < dev_num_vf(dev); vf++) {
+		for (i = 0; i < vfinfo[vf].num_vf_mc_hashes; i++)
+			igb_mta_set_hash(mta, vfinfo[vf].vf_mc_hashes[i]);
+	}
+
+	for (i = hw->mac.mta_reg_count - 1; i >= 0; i--)
+		E1000_WRITE_REG_ARRAY(hw, E1000_MTA, i, mta[i]);
+	E1000_WRITE_FLUSH(hw);
+}
+
+void
+igb_pf_set_mc_addr_list(struct rte_eth_dev *dev,
+			struct rte_ether_addr *mc_addr_set, uint32_t nb_mc_addr)
+{
+	struct e1000_adapter *adapter = E1000_DEV_PRIVATE(dev->data->dev_private);
+	struct e1000_hw *hw = &adapter->hw;
+	uint32_t i;
+
+	rte_spinlock_lock(&adapter->mta_lock);
+	/* as e1000_update_mc_addr_list(), but in one MTA write that keeps the VF hashes */
+	memset(hw->mac.mta_shadow, 0, sizeof(hw->mac.mta_shadow));
+	for (i = 0; i < nb_mc_addr; i++)
+		igb_mta_set_hash(hw->mac.mta_shadow,
+			e1000_hash_mc_addr_generic(hw, mc_addr_set[i].addr_bytes));
+	igb_pf_restore_mta(dev);
+	rte_spinlock_unlock(&adapter->mta_lock);
+}
+
 #define E1000_RAH_POOLSEL_SHIFT    (18)
 int igb_pf_host_configure(struct rte_eth_dev *eth_dev)
 {
@@ -185,6 +234,15 @@ int igb_pf_host_configure(struct rte_eth_dev *eth_dev)
 	/* Enable/Disable MAC Anti-Spoofing */
 	e1000_vmdq_set_anti_spoofing_pf(hw, FALSE, vf_num);
 
+	/* init_hw zeroed the MTA: replay the PF and VF lists before Rx is enabled */
+	if (RTE_ETH_DEV_SRIOV(eth_dev).active) {
+		struct e1000_adapter *adapter = E1000_DEV_PRIVATE(eth_dev->data->dev_private);
+
+		rte_spinlock_lock(&adapter->mta_lock);
+		igb_pf_restore_mta(eth_dev);
+		rte_spinlock_unlock(&adapter->mta_lock);
+	}
+
 	return 0;
 }
 
@@ -232,6 +290,7 @@ set_rx_mode(struct rte_eth_dev *dev)
 static inline void
 igb_vf_reset_event(struct rte_eth_dev *dev, uint16_t vf)
 {
+	struct e1000_adapter *adapter = E1000_DEV_PRIVATE(dev->data->dev_private);
 	struct e1000_hw *hw =
 		E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	struct e1000_vf_info *vfinfo =
@@ -245,7 +304,10 @@ igb_vf_reset_event(struct rte_eth_dev *dev, uint16_t vf)
 	E1000_WRITE_REG(hw, E1000_VMVIR(vf), 0);
 
 	/* reset multicast table array for vf */
+	rte_spinlock_lock(&adapter->mta_lock);
 	vfinfo[vf].num_vf_mc_hashes = 0;
+	igb_pf_restore_mta(dev);
+	rte_spinlock_unlock(&adapter->mta_lock);
 
 	/* reset rx mode */
 	set_rx_mode(dev);
@@ -319,44 +381,40 @@ igb_vf_set_mac_addr(struct rte_eth_dev *dev, uint32_t vf, uint32_t *msgbuf)
 }
 
 static int
-igb_vf_set_multicast(struct rte_eth_dev *dev, __rte_unused uint32_t vf, uint32_t *msgbuf)
+igb_vf_set_multicast(struct rte_eth_dev *dev, uint32_t vf, uint32_t *msgbuf)
 {
+	struct e1000_adapter *adapter = E1000_DEV_PRIVATE(dev->data->dev_private);
 	int i;
-	uint32_t vector_bit;
-	uint32_t vector_reg;
-	uint32_t mta_reg;
 	int entries = (msgbuf[0] & E1000_VT_MSGINFO_MASK) >>
 		E1000_VT_MSGINFO_SHIFT;
 	uint16_t *hash_list = (uint16_t *)&msgbuf[1];
-	struct e1000_hw *hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	struct e1000_vf_info *vfinfo =
 		*(E1000_DEV_PRIVATE_TO_P_VFDATA(dev->data->dev_private));
 
 	/* only so many hash values supported */
 	entries = RTE_MIN(entries, E1000_MAX_VF_MC_ENTRIES);
 
+	rte_spinlock_lock(&adapter->mta_lock);
+
 	/*
 	 * salt away the number of multi cast addresses assigned
 	 * to this VF for later use to restore when the PF multi cast
 	 * list changes
 	 */
-	vfinfo->num_vf_mc_hashes = (uint16_t)entries;
+	vfinfo[vf].num_vf_mc_hashes = (uint16_t)entries;
 
 	/*
 	 * VFs are limited to using the MTA hash table for their multicast
 	 * addresses
 	 */
 	for (i = 0; i < entries; i++) {
-		vfinfo->vf_mc_hashes[i] = hash_list[i];
+		vfinfo[vf].vf_mc_hashes[i] = hash_list[i];
 	}
 
-	for (i = 0; i < vfinfo->num_vf_mc_hashes; i++) {
-		vector_reg = (vfinfo->vf_mc_hashes[i] >> 5) & 0x7F;
-		vector_bit = vfinfo->vf_mc_hashes[i] & 0x1F;
-		mta_reg = E1000_READ_REG_ARRAY(hw, E1000_MTA, vector_reg);
-		mta_reg |= (1 << vector_bit);
-		E1000_WRITE_REG_ARRAY(hw, E1000_MTA, vector_reg, mta_reg);
-	}
+	/* the message carries the full list: replace what this VF had */
+	igb_pf_restore_mta(dev);
+
+	rte_spinlock_unlock(&adapter->mta_lock);
 
 	return 0;
 }
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9F8606A329
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V1Gr0+6m
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3CE734027A;
	Tue,  1 Dec 2026 12:01:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 27296406BA;
 Tue,  1 Dec 2026 12:01:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122893; x=1827658893;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UsahIFJqqrcQSl9W2vBPwnwvRD+kD50WLLR8Z0+c6JM=;
 b=V1Gr0+6mTQHI8SHaPTe4WCGDM6AyAcTMo7xUwS5we4wBkGt/XE3KdgBW
 nQCi55H6wEUIh5zAB8MOrIkwsx0QEGqmBSg79wGbTiVI27Ah7QWmRifPJ
 kSPWeF9B7Ou63BdxZwmIX5fv9ViTps4z2GAdd/h8aS4jXLcDcuvlTc3s0
 s2ohPMrBA42o4b+AJOmf5TBShOCBD15YCIe0IgPF1ORfj988Lnm+7lCu9
 VjIvkCBbZuD7O0d5/VPuQJVV9XGlGcBITRJdV/n3GQBimO1OrpJq6678p
 UjllnAmeG6FIjHtZVukcClhSSJujPVpYDbr3j30Qy2Sp9z+6OVYs4RY/w A==;
X-CSE-ConnectionGUID: zIBvcqN+Q3CzE/vRej564w==
X-CSE-MsgGUID: IMZ/8X4yQAiVt5jkigowfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839281"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839281"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:33 -0800
X-CSE-ConnectionGUID: 3PiI37YyQwGNVdnceqS1hQ==
X-CSE-MsgGUID: WbkfCUgDQ/ytpFaDDPvgFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055254"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:31 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 8/9] net/ixgbe: fix VF use after free in interrupt handler
Date: Tue,  1 Dec 2026 10:55:19 +0000
Message-Id: <29aeb943f4cadde69d0a090170b623bfe0acc48a.1796122038.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796122038.git.anurag.mandal@intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VF interrupt handler reports a PF reset with
RTE_ETH_EVENT_INTR_RESET and then keeps using the
device: it clears the mailbox flag in the private
data and re-enables the interrupts.
An application may close or detach the port from
the event callback, which releases the port and
frees its private data, so the handler then
accesses freed memory.

Report the event only once the handler is done
with the device.
As a result, interrupts are re-enabled before
the callback runs instead of after it.

Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 4181bbcd17..003fe32891 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -7714,7 +7714,8 @@ ixgbevf_dev_allmulticast_disable(struct rte_eth_dev *dev)
 	return ret;
 }
 
-static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
+/* return true if the PF requested a VF reset */
+static bool ixgbevf_mbx_process(struct rte_eth_dev *dev)
 {
 	struct ixgbe_hw *hw = IXGBE_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	u32 in_msg = 0;
@@ -7726,10 +7727,11 @@ static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
 	if (in_msg == IXGBE_PF_CONTROL_MSG) {
 		/* dummy mbx read to ack pf */
 		if (ixgbe_read_mbx(hw, &in_msg, 1, 0))
-			return;
-		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
-					     NULL);
+			return false;
+		return true;
 	}
+
+	return false;
 }
 
 static int
@@ -7753,20 +7755,21 @@ ixgbevf_dev_interrupt_get_status(struct rte_eth_dev *dev)
 	return 0;
 }
 
-static int
+static bool
 ixgbevf_dev_interrupt_action(struct rte_eth_dev *dev)
 {
 	struct ixgbe_interrupt *intr =
 		IXGBE_DEV_PRIVATE_TO_INTR(dev->data->dev_private);
+	bool pf_reset = false;
 
 	if (intr->flags & IXGBE_FLAG_MAILBOX) {
-		ixgbevf_mbx_process(dev);
+		pf_reset = ixgbevf_mbx_process(dev);
 		intr->flags &= ~IXGBE_FLAG_MAILBOX;
 	}
 
 	ixgbevf_intr_enable(dev);
 
-	return 0;
+	return pf_reset;
 }
 
 static void
@@ -7775,7 +7778,10 @@ ixgbevf_dev_interrupt_handler(void *param)
 	struct rte_eth_dev *dev = (struct rte_eth_dev *)param;
 
 	ixgbevf_dev_interrupt_get_status(dev);
-	ixgbevf_dev_interrupt_action(dev);
+	/* the callback may close and free the port, so it must come last */
+	if (ixgbevf_dev_interrupt_action(dev))
+		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
+					     NULL);
 }
 
 /**
-- 
2.25.1


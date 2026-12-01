Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7B5606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZbcBFhdz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0E3E34067B;
	Tue,  1 Dec 2026 12:01:29 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 707EF4067B;
 Tue,  1 Dec 2026 12:01:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122888; x=1827658888;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=HUI/XC04vTHmvB88E8Wk0z5Vt7aOF9eUmNFUmlIpTfU=;
 b=ZbcBFhdz0wCzReibv7IICyRbNsmEi1JFTgk2nec/92MHZT4tD5VerDFv
 eksdCmNrTE+pmFd/pbGlL5nqSjAVEZl6JvhyICKRUhaFcJQiaqFNPwbcV
 1NMzWzL3Ck1nRQCcvOQaUYPxigamwGc9kH1LOjfQKs3oCq2xinIPHo+T9
 R4gtKp2O1Ei7qKX3P7lBIKlUd5TZrnl/X5XCibbiGpyMCiWEOXGeipdU0
 PhSilulQFHkOgldIgxcT0UbioiL+QYtL8SvKuNe+qD/GTkwyyUEVjXXn4
 Ejggw5fAWf6RgXSmIl4+xErMqmRFAU4CiXC0V3YmvvYkr8CqMscLyVdJu Q==;
X-CSE-ConnectionGUID: wKZ5lifwTIG5hi5NKCQruQ==
X-CSE-MsgGUID: g7RFV7abSICbyYx0ejKZAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839274"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839274"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:27 -0800
X-CSE-ConnectionGUID: tBD3Ahz7RG62qeAxfGn+Bg==
X-CSE-MsgGUID: T7AbKh+nSYG0bjOdm0M9nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055244"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:25 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 5/9] net/ixgbe: fix VF representor port leak
Date: Tue,  1 Dec 2026 10:55:16 +0000
Message-Id: <355c52420650b6003c9c7a82b53664d231f2c75c.1796122038.git.anurag.mandal@intel.com>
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

VF representor ports are never released.

They have no close callback, so rte_eth_dev_close()
returns -ENOTSUP before releasing the port.
On device removal, eth_ixgbe_pci_remove() looks up
the port by the PCI device name, which always finds
the PF, so the representor branch is dead code.
Each representor leaks its port and private data,
and its MAC address pointer is left pointing into the
per-VF data of the PF, which is freed when the PF is
closed.

Add a close callback for representors, and release
them before the PF on device removal, failing the
removal if one cannot be released so the PF is not
removed underneath it.
As close may also be called from a secondary process,
only clear the shared MAC address pointer in the primary.

Fixes: cf80ba6e2038 ("net/ixgbe: add support for representor ports")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c        | 24 ++++++++++++-------
 .../net/intel/ixgbe/ixgbe_vf_representor.c    |  5 +++-
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 475045c825..8b1ffb0739 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -1711,17 +1711,23 @@ eth_ixgbe_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 static int eth_ixgbe_pci_remove(struct rte_pci_device *pci_dev)
 {
 	struct rte_eth_dev *ethdev;
+	uint16_t port_id;
+	int ret;
 
-	ethdev = rte_eth_dev_allocated(pci_dev->device.name);
-	if (!ethdev)
-		return 0;
+	/* representors point into PF private data, so release them first */
+	RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
+		ethdev = &rte_eth_devices[port_id];
+		if (!rte_eth_dev_is_repr(ethdev))
+			continue;
+		ret = rte_eth_dev_destroy(ethdev, ixgbe_vf_representor_uninit);
+		if (ret != 0) {
+			PMD_DRV_LOG(ERR, "failed to release representor port %u: %d",
+				    port_id, ret);
+			return ret;
+		}
+	}
 
-	if (rte_eth_dev_is_repr(ethdev))
-		return rte_eth_dev_pci_generic_remove(pci_dev,
-					ixgbe_vf_representor_uninit);
-	else
-		return rte_eth_dev_pci_generic_remove(pci_dev,
-						eth_ixgbe_dev_uninit);
+	return rte_eth_dev_pci_generic_remove(pci_dev, eth_ixgbe_dev_uninit);
 }
 
 static struct rte_pci_driver rte_ixgbe_pmd = {
diff --git a/drivers/net/intel/ixgbe/ixgbe_vf_representor.c b/drivers/net/intel/ixgbe/ixgbe_vf_representor.c
index c11983e307..83f8f667a9 100644
--- a/drivers/net/intel/ixgbe/ixgbe_vf_representor.c
+++ b/drivers/net/intel/ixgbe/ixgbe_vf_representor.c
@@ -5,6 +5,7 @@
 #include <rte_ethdev.h>
 #include <rte_pci.h>
 #include <rte_malloc.h>
+#include <rte_eal.h>
 
 #include "ethdev_driver.h"
 #include "base/ixgbe_type.h"
@@ -173,6 +174,7 @@ static const struct eth_dev_ops ixgbe_vf_representor_dev_ops = {
 	.dev_start		= ixgbe_vf_representor_dev_start,
 	.dev_configure		= ixgbe_vf_representor_dev_configure,
 	.dev_stop		= ixgbe_vf_representor_dev_stop,
+	.dev_close		= ixgbe_vf_representor_uninit,
 
 	.rx_queue_setup		= ixgbe_vf_representor_rx_queue_setup,
 	.tx_queue_setup		= ixgbe_vf_representor_tx_queue_setup,
@@ -267,7 +269,8 @@ int
 ixgbe_vf_representor_uninit(struct rte_eth_dev *ethdev)
 {
 	/* mac_addrs must not be freed because part of ixgbe_vf_info */
-	ethdev->data->mac_addrs = NULL;
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+		ethdev->data->mac_addrs = NULL;
 
 	return 0;
 }
-- 
2.25.1


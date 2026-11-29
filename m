Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA7C606A323
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMRHKLxA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 21C8D40685;
	Sun, 29 Nov 2026 14:58:46 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 4469740664;
 Sun, 29 Nov 2026 14:58:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960725; x=1827496725;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DdbvK927rnK0stiXfMU6xqcV2UWOAmOTh16o2XWrB7Y=;
 b=lMRHKLxAf/28qyN3r4ck/+OfLHio1eFsljV53xdNlA26ZN4rCZPYC69r
 tqEaBc4pqGqMFbeFDh3ao4DKg2CF4HTpRrh3oRsciVGKICzbLtbQ7vt/e
 RlRF4mxpBkNFjRzJOkHIzWgcS/WNtQSG0TBtvL8SPBfGUypfYmbvp6NOf
 aKA5wHDiRxXJpubD0bc19XdizTaLN7fz5bs5bDVnvhTL6UzFZZ3SbkuV5
 oLUUNMUF5si+kfIwNwqU8RNXH2anZvhKOBAP/8n1AMVSpumPVRUilBB+i
 GWG3Iecgt6UMXxmUYHQLjmOubcTP1Ix5kQfi8eqfkeW6NZTrJosdwGBNX Q==;
X-CSE-ConnectionGUID: DKRcP1oPTaSqT3JIyJNiEg==
X-CSE-MsgGUID: Rll6/1glRviOKEL504ORrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707285"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707285"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:45 -0800
X-CSE-ConnectionGUID: sEKH510BRNemIO8QTrJZSg==
X-CSE-MsgGUID: XBel8mF/TDO1Kiw/yi2Wug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775287"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:43 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 4/8] net/ixgbe: fix MAC address leak on device reset
Date: Sun, 29 Nov 2026 13:53:09 +0000
Message-Id: <c03f722c929fdb5a6d1641592ea4b56e1e31ca1e.1795959867.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1795959867.git.anurag.mandal@intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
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

Since the MAC address arrays are freed by
rte_eth_dev_release_port(), the driver uninit
functions no longer free them.
A device reset runs uninit and init without
releasing the port, and init allocates new arrays
over the old ones.
Each PF reset leaks the MAC and hash MAC address
arrays, and each VF reset leaks the MAC address
array.

Free the previous array just before allocating
its replacement in init.
Freeing it in the reset callbacks instead would
leave it NULL when init fails earlier, e.g. when
a VF reset returns -EAGAIN while the PF is resetting,
and ixgbevf_dev_close() would then walk a NULL array.

Fixes: e16adf08e54d ("ethdev: free all common data when releasing port")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index a284dd485a..cbf8175c56 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -1186,6 +1186,9 @@ eth_ixgbe_dev_init(struct rte_eth_dev *eth_dev, void *init_params __rte_unused)
 	/* reset mappings for queue statistics hw counters*/
 	ixgbe_reset_qstat_mappings(hw);
 
+	/* dev_reset re-runs init with the previous arrays still allocated */
+	rte_free(eth_dev->data->mac_addrs);
+
 	/* Allocate memory for storing MAC addresses */
 	eth_dev->data->mac_addrs = rte_zmalloc("ixgbe", RTE_ETHER_ADDR_LEN *
 					       hw->mac.num_rar_entries, 0);
@@ -1202,6 +1205,7 @@ eth_ixgbe_dev_init(struct rte_eth_dev *eth_dev, void *init_params __rte_unused)
 			&eth_dev->data->mac_addrs[0]);
 
 	/* Allocate memory for storing hash filter MAC addresses */
+	rte_free(eth_dev->data->hash_mac_addrs);
 	eth_dev->data->hash_mac_addrs = rte_zmalloc(
 		"ixgbe", RTE_ETHER_ADDR_LEN * IXGBE_VMDQ_NUM_UC_MAC, 0);
 	if (eth_dev->data->hash_mac_addrs == NULL) {
@@ -1562,6 +1566,9 @@ eth_ixgbevf_dev_init(struct rte_eth_dev *eth_dev)
 	/* Get Rx/Tx queue count via mailbox, which is ready after reset_hw */
 	ixgbevf_get_queues(hw, &tcs, &tc);
 
+	/* dev_reset re-runs init with the previous array still allocated */
+	rte_free(eth_dev->data->mac_addrs);
+
 	/* Allocate memory for storing MAC addresses */
 	eth_dev->data->mac_addrs = rte_zmalloc("ixgbevf", RTE_ETHER_ADDR_LEN *
 					       hw->mac.num_rar_entries, 0);
-- 
2.25.1


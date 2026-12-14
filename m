Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7C9606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4aBwrCZ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0807B40080;
	Mon, 14 Dec 2026 11:57:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id CB7FA40074;
 Mon, 14 Dec 2026 11:57:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797245840; x=1828781840;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DOh3oRndjcj7plpmfS1zgKFIUSm5HhrD1M21dRcaz/A=;
 b=J4aBwrCZfEr1N57pq3EO1bSJJhEKNWP+VbH3b1nRLuknqpE+e/zY8Zn4
 mDtl2MYW0NcW2pJae4/WCCjrUY3RLYVEh9l4hrzFd9/3iSjZONrZLZL6x
 r2waPOoBCyrJDgXUREYxKJh8yjMZ9hUfpIyV6KvO/LRdTzL1rcT9eEwnX
 yLGlMWAKAR8hGMTG8EApJLfN3iedgYj5WVzwoADXWPAX9VuBzngBdXV13
 CVeNBWGoalNNQo79QMLBeF0sdTOv+Pq0SISIBjtQZ7RLlviaPGABTCgzY
 LdJ4tRJXg7hyyWu+jciAQygNuJHabKORjr05Ka7U6X9263uUACVe/V1T4 A==;
X-CSE-ConnectionGUID: aQSOHTx0ReS3QQjAtpua0Q==
X-CSE-MsgGUID: EklkCbkESdyx3VDph3SjXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6284190"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6284190"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:57:20 -0800
X-CSE-ConnectionGUID: 4zrEhRy6TJCT+l6V36CCEA==
X-CSE-MsgGUID: S3SQV1R7QwOAD0DV6a8RuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16814310"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 02:57:18 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v3 2/3] net/ixgbe: fix VF use after free in interrupt handler
Date: Mon, 14 Dec 2026 10:51:35 +0000
Message-Id: <7e2bb887819d5df9d1a31b6b9b46798a66669b49.1797245083.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797245083.git.anurag.mandal@intel.com>
References: <cover.1797245083.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VF interrupt handler reports a PF reset by calling
the RTE_ETH_EVENT_INTR_RESET callbacks, and then keeps
using the device: it clears the mailbox flag in the
private data and re-enables the interrupts.
An application may close or detach the port from its
callback, which releases the port and frees its
private data, so the handler then accesses freed memory.

Report the event from an alarm instead, as the PF does
for link status changes.
The callbacks then no longer run inside the interrupt
handler, so a reset or close done by the application
can unregister and register the interrupt callback
right away.
Cancel the alarm on close.

Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 4181bbcd17..1086ae45f0 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -339,6 +339,7 @@ static int ixgbe_timesync_read_time(struct rte_eth_dev *dev,
 static int ixgbe_timesync_write_time(struct rte_eth_dev *dev,
 				   const struct timespec *timestamp);
 static void ixgbevf_dev_interrupt_handler(void *param);
+static void ixgbevf_dev_reset_notify(void *param);
 
 static int ixgbe_dev_udp_tunnel_port_add(struct rte_eth_dev *dev,
 					 struct rte_eth_udp_tunnel *udp_tunnel);
@@ -5650,6 +5651,7 @@ ixgbevf_dev_close(struct rte_eth_dev *dev)
 	rte_intr_disable(intr_handle);
 	rte_intr_callback_unregister(intr_handle,
 				     ixgbevf_dev_interrupt_handler, dev);
+	rte_eal_alarm_cancel(ixgbevf_dev_reset_notify, dev);
 
 	return ret;
 }
@@ -7714,6 +7716,14 @@ ixgbevf_dev_allmulticast_disable(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static void
+ixgbevf_dev_reset_notify(void *param)
+{
+	struct rte_eth_dev *dev = param;
+
+	rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET, NULL);
+}
+
 static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
 {
 	struct ixgbe_hw *hw = IXGBE_DEV_PRIVATE_TO_HW(dev->data->dev_private);
@@ -7727,8 +7737,9 @@ static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
 		/* dummy mbx read to ack pf */
 		if (ixgbe_read_mbx(hw, &in_msg, 1, 0))
 			return;
-		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
-					     NULL);
+		/* the application may close the port, so notify from an alarm */
+		if (rte_eal_alarm_set(1, ixgbevf_dev_reset_notify, dev) < 0)
+			PMD_DRV_LOG(ERR, "Error setting alarm");
 	}
 }
 
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25071606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T5R+dElX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4237D40053;
	Mon, 14 Dec 2026 11:57:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 7595740034;
 Mon, 14 Dec 2026 11:57:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797245849; x=1828781849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6xS/iWtFSqd9kN6jEsHin2n6H7SxPd+6X5uHgYwGpfk=;
 b=T5R+dElXddUcDzHey9u9MsCFfCYracSjOUdAHnNCakfHY9V4ed326voe
 J8Spfh9xgM0vMAogwypvYmNFSvtAf8LBdZaZ01daNmApPMnjUtoOqDbHB
 87UMMv3Ixh0ZVn25GApPn06j+sgjyn/akiQWTyfqReHiZz8WltLXCFtYg
 gYns0FV6/p8r53jexsvLOyFRERzS3ukoSPwaxVdExwq7aLzTFbHM8REUX
 vNqglyom4jl5PD0mw+qPEXUYzhX0EDkPNX/fpiB7Fnbvw117e2amnda4P
 JMonL538fV4ZjkT2NVVZz5TrnX1mxLSp482rnBz+2MArkb7uJE8uxsANw A==;
X-CSE-ConnectionGUID: Xowick9hTfiK78gRxm/PvA==
X-CSE-MsgGUID: tK2wmImJQg2i+MAVsqSrcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6284198"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6284198"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:57:27 -0800
X-CSE-ConnectionGUID: DOmKfZrvRkeRz2atYu54BQ==
X-CSE-MsgGUID: oHH5ET0CT7+De6TVSQh/kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16814327"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 02:57:20 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v3 3/3] net/ixgbe: fix VF interrupt callback leak on close
Date: Mon, 14 Dec 2026 10:51:36 +0000
Message-Id: <9cbeed9360c888185aa2c4ad27332274028b2988.1797245083.git.anurag.mandal@intel.com>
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

ixgbevf_dev_close() unregisters its interrupt callback
only once.
If the callback is running at that time,
rte_intr_callback_unregister() returns -EAGAIN and the
callback stays registered: its allocation is leaked,
it keeps a pointer to the closed device, and a reset
registers a second one.
The PF close already retries in that case.

Wait for the running callback to complete before
unregistering it, and only then cancel the reset
notification alarm, which the callback may still set.
As the reset event is reported from an alarm, close is
never called from the interrupt callback itself, so
the wait cannot deadlock.

Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 1086ae45f0..f0a10cc90b 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -5649,8 +5649,9 @@ ixgbevf_dev_close(struct rte_eth_dev *dev)
 	ixgbevf_remove_mac_addr(dev, 0);
 
 	rte_intr_disable(intr_handle);
-	rte_intr_callback_unregister(intr_handle,
-				     ixgbevf_dev_interrupt_handler, dev);
+	/* a running handler may still use the device and set the alarm */
+	rte_intr_callback_unregister_sync(intr_handle,
+					  ixgbevf_dev_interrupt_handler, dev);
 	rte_eal_alarm_cancel(ixgbevf_dev_reset_notify, dev);
 
 	return ret;
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C65606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDyTJBRK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EEDAA40658;
	Sun, 29 Nov 2026 14:58:40 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id E8B0240615;
 Sun, 29 Nov 2026 14:58:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960720; x=1827496720;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=C8J5PhdWss8DQYESrvQQLifyMO4qoRcTWQ3OxS/hTqA=;
 b=PDyTJBRK72nMfumW1o2NzrVPA2/FO9gXz1t9tirGBrFcIpe7Sq8UP9s8
 sFHABKFCc1FYRqsGl18CpCMzLSTNOvb/bcbLHbIUW4+8ruRDakN7L+0DP
 X8T5Qb0KV25xgvQLHu/cDToQnQr4WB3J4Sw4wZ4fcynjzVI15yNhdE7/4
 MeI0E/TiDgGf0NzaWBBzMZibdyjCw4sJrHt0sxVBBAC1arXoGn7KTk1Sm
 33UtcF2xeJV+sN5cMzViYm5/0Z8LJIkZ0ODrwP2RJyBRjpyxReOpm+Q4r
 Yc1dCXMe3f9W2E8ok7C/q3CmW7EORxsUrAqW+ugPsEY+usHC8nxZ2mKRx Q==;
X-CSE-ConnectionGUID: tFFfuBIeSu2EQ6lbu5SJ8Q==
X-CSE-MsgGUID: lkruBKcBRrizQsXkZWal0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707269"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707269"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:39 -0800
X-CSE-ConnectionGUID: q6pEVo9uS8CW/7soQzAWOA==
X-CSE-MsgGUID: q6Ojx0txQUOSIrw6NWBJMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775261"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:37 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 2/8] net/ixgbe: fix Tx queue leak on ring allocation failure
Date: Sun, 29 Nov 2026 13:53:07 +0000
Message-Id: <642ed0c6fa255d67fbbaa5990f4d847017bbe72f.1795959867.git.anurag.mandal@intel.com>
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

When the descriptor ring memzone cannot be reserved in
ixgbe_dev_tx_queue_setup(), the queue is released with
ixgbe_tx_queue_release().
That function does nothing while txq->ops is NULL, and
ops is only set after the memzone reservation, so the
queue structure is leaked.

Free the queue structure directly on that error path.

Fixes: 429c6d86b371 ("ixgbe: prepare for vector pmd")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_rxtx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_rxtx.c b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
index 49295b5dc8..32db2410b0 100644
--- a/drivers/net/intel/ixgbe/ixgbe_rxtx.c
+++ b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
@@ -2855,7 +2855,7 @@ ixgbe_dev_tx_queue_setup(struct rte_eth_dev *dev,
 			sizeof(union ixgbe_adv_tx_desc) * IXGBE_MAX_RING_DESC,
 			IXGBE_ALIGN, socket_id);
 	if (tz == NULL) {
-		ixgbe_tx_queue_release(txq);
+		rte_free(txq);
 		return -ENOMEM;
 	}
 
-- 
2.25.1


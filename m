Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F240606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQdrREbO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5614740A72;
	Tue,  1 Dec 2026 12:01:36 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id EFE5240616;
 Tue,  1 Dec 2026 12:01:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122895; x=1827658895;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FIRrDTsS1CWTegP2Sl+Wcj/Op8N1bDnoL2upqDmhmU0=;
 b=JQdrREbOXklBYPRw8jGbBc2QgGachm1ilamgoWlHOs7k9eScW2UupxrD
 qpYnZ6noYTwtMtHKsCKuzDev1NAIv67WbuwvU1b+XJCbjbBOtWvjMCMuC
 XSd45lp420IGhQjtK/iECgKKHPdD5WOYRlPY6Jh3uKTGcrt8ZGS34ozR5
 EV8Lt9/zqMzlHeRuTJ1o/koMz3sDXi6qteh71gyErHwNiRiPqg40bszMd
 qz+EcZ1pzvOxOqKStmFHINsC3LBIXg5x0QUQmeg4+kbLqCyYVVv6q/DUY
 yN3IyRsXqQxUV3AhThbKIUkiK5BHs//8dTeBva3hfg3uRUrIhRh2qtti0 Q==;
X-CSE-ConnectionGUID: a61Ol60eQcKGtPVrNLsP4A==
X-CSE-MsgGUID: x+70zxLvRNW4cNQ1/rJSzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839288"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839288"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:35 -0800
X-CSE-ConnectionGUID: Qt42AKE1RHOWdwQKTtqiQQ==
X-CSE-MsgGUID: C6FKxwsUS5OFx4PId6/gNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055257"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:33 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 9/9] net/ixgbe: fix VF interrupt callback leak on close
Date: Tue,  1 Dec 2026 10:55:20 +0000
Message-Id: <c32d332d4b12182d0596c52ea7bba7987e4447b2.1796122038.git.anurag.mandal@intel.com>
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

ixgbevf_dev_close() unregisters its interrupt callback
only once.
If the callback is running at that time,
rte_intr_callback_unregister() returns -EAGAIN and the
callback stays registered: its allocation is leaked,
it keeps a pointer to the closed device, and a reset
registers a second one.
The PF close already retries in that case.

Wait for the running callback to complete before
unregistering.
When close is called from the callback itself,
e.g. by an application resetting or closing the
port on RTE_ETH_EVENT_INTR_RESET, waiting would
never end, so defer the removal until the
callback returns instead.

Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 003fe32891..231319d02f 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -5648,8 +5648,16 @@ ixgbevf_dev_close(struct rte_eth_dev *dev)
 	ixgbevf_remove_mac_addr(dev, 0);
 
 	rte_intr_disable(intr_handle);
-	rte_intr_callback_unregister(intr_handle,
-				     ixgbevf_dev_interrupt_handler, dev);
+	if (rte_intr_callback_unregister(intr_handle,
+			ixgbevf_dev_interrupt_handler, dev) == -EAGAIN) {
+		/* the handler may be our caller and cannot be waited for */
+		if (rte_thread_is_intr())
+			rte_intr_callback_unregister_pending(intr_handle,
+					ixgbevf_dev_interrupt_handler, dev, NULL);
+		else
+			rte_intr_callback_unregister_sync(intr_handle,
+					ixgbevf_dev_interrupt_handler, dev);
+	}
 
 	return ret;
 }
-- 
2.25.1


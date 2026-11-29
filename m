Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CCE606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FfMQkGCx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B6C8F40A72;
	Sun, 29 Nov 2026 14:58:56 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 1A09240A75;
 Sun, 29 Nov 2026 14:58:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960736; x=1827496736;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Renp3JX0qUtCJPKsOMk+W3X78hwPkcB6UJV56ktdHW8=;
 b=FfMQkGCxqTMyyh6ykyxcuaMc+8KoIZ91Xmf0MndX5DbrlbAyGN1LYal9
 YIUQaHQTRRE1yS5iG0UlUlnvWa2QzcM96zAutJZTeejNE7LEEuelryI9B
 Q+TnoBQQDl8L/06Jisqi2bzuj0owdnjzere6JcKttAm+BTanP0RJc9NwB
 TVoIvrfwlEYkjNc8LlSa9ElbK2DumlfMZJyiTohN1wNnB2Lyg2xkEfy2Z
 qGXNphIbT16heNt8P8YfDP6tu5PGQLtyYMWUeXC7x2cFhHnLcEyXAlcD0
 E3kNym7sFDNyudOc2T80vobH83jrO8rbURDJTeVMYTmKKiY3NkGZEEU0o w==;
X-CSE-ConnectionGUID: gTkffkrASGai52yZGxaDDA==
X-CSE-MsgGUID: d5yoRe3qQzeTrxBrOQ8IGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707297"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707297"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:55 -0800
X-CSE-ConnectionGUID: tHsq7x4TTYCozjNhYC6ljA==
X-CSE-MsgGUID: W32y65LDTMCyunTmB9rq8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775304"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:53 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 8/8] net/ixgbe: fix VF interrupt callback leak on close
Date: Sun, 29 Nov 2026 13:53:13 +0000
Message-Id: <835b4859952819ed3e4a4ab454aff5a40a2a6b1a.1795959868.git.anurag.mandal@intel.com>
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

ixgbevf_dev_close() unregisters its interrupt callback
only once. If the callback is running at that time,
rte_intr_callback_unregister() returns -EAGAIN and the
callback stays registered: its allocation is leaked,
it keeps a pointer to the closed device, and a reset
registers a second one.
The PF close already retries in that case.

Wait for the running callback to complete before
unregistering.
When close is called from the callback itself, like
by an application resetting the port on
RTE_ETH_EVENT_INTR_RESET, waiting would never end,
so defer the removal until the callback returns instead.

Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 798a14bedd..94564055d9 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -5641,8 +5641,16 @@ ixgbevf_dev_close(struct rte_eth_dev *dev)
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


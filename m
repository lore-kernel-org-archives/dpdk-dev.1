Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664C9606A323
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NM1e4wrC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3FDD7406B6;
	Sun, 29 Nov 2026 14:58:51 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id B239C4069D;
 Sun, 29 Nov 2026 14:58:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960731; x=1827496731;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Q3b96wJa9WXKt9vOoqnR6aUCRs4C9Z3OEEtJVhV8900=;
 b=NM1e4wrC2kwn1EF5BeCrkw2gZBwasbzpFmBEukWrhSiTON4EDfwkFjhY
 tJUxdljIcl+zy+faNy7wf36jIupGZzsGXtnXPAdCIgAICjI3yVxI25+pq
 FmeZ20tfyRXVbJ0dbjH5Q+oBpNCoH4BVeI9svfNaJDkgDKUCnnPXcldMW
 7kZAirt9WJv8WQ1J9EA0WmVi7wBvnAyr2YiiE0oGueOsIIxv1C+y/a6RG
 9LdKekSY9xjpWM2D2BU9SuB4ofNiqbK7Net3pVBwn9eHDkSRvzY+n79CM
 vANCkuirwtZVDSiC+i/cN9SKbO0IuUUxhiLVWW7vytINJi+vj/0nanFqj g==;
X-CSE-ConnectionGUID: K7GOHAQkSROfJuxN6bFMHA==
X-CSE-MsgGUID: VlVSZmt0SWm3aiTKPUOcWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707291"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707291"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:50 -0800
X-CSE-ConnectionGUID: TFWCef9MRQ6VXAOrQtdUEQ==
X-CSE-MsgGUID: zZRJdtcUQdm+nRDBVpsCcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775296"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:48 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 6/8] net/ixgbe: fix security context leak on init failure
Date: Sun, 29 Nov 2026 13:53:11 +0000
Message-Id: <9d39694ba9b1d66872f1152f789b5975616d5cab.1795959867.git.anurag.mandal@intel.com>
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

ixgbe_ipsec_ctx_create() stores the newly allocated
security context in the device before registering the
security dynamic mbuf field.
If that registration fails, eth_ixgbe_dev_init()
returns without freeing the context, and
rte_eth_dev_release_port() does not free it either.

Go through the existing error path, which frees the context.

Fixes: 614af7548968 ("security: switch metadata to dynamic mbuf field")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index dabdfd932b..65314ee80c 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -1114,8 +1114,10 @@ eth_ixgbe_dev_init(struct rte_eth_dev *eth_dev, void *init_params __rte_unused)
 	ixgbe_swfw_lock_reset(hw);
 
 	/* Initialize security_ctx only for primary process*/
-	if (ixgbe_ipsec_ctx_create(eth_dev))
-		return -ENOMEM;
+	if (ixgbe_ipsec_ctx_create(eth_dev)) {
+		ret = -ENOMEM;
+		goto err_exit;
+	}
 
 	/* Initialize DCB configuration*/
 	memset(dcb_config, 0, sizeof(struct ixgbe_dcb_config));
-- 
2.25.1


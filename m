Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14E2606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmvWL6k5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E9E3E40687;
	Tue,  1 Dec 2026 12:01:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 4E95D40687;
 Tue,  1 Dec 2026 12:01:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122890; x=1827658890;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MBK1ebvdXlUGyCWSLUAVn00R6DhrhpB8lLawrpJcg+8=;
 b=mmvWL6k53gRkYtNyBcAvPOwzmEhGuesbWLuLj36WFoDKO7ztp142qG23
 RI3mN0sZgrANL3uoe3Mq0myQmB3oKdcWSPp6ksu6QfMMZsiEptJK82s7M
 7wol8RzfrSanYTCXbUb/qztjVdfCdIry7IwYAoJt8X+4bckQ+Qkp4V6K9
 yzNZDseI0FRXHFqUswbS2yqF5esuHUy91rhXnNO52h8eAQqcSK1yTAgVj
 8E/4w0oFU4wbEK51lAZKo0OT6aTcm5vkwHyXHn4B6aCCTr/X90D0uJZt6
 ZUhhCQH4loKIArJ47Oqn3ghXakRThO131tkks+DxGFj0DKAbl3SZ8RV0Z A==;
X-CSE-ConnectionGUID: qSQQeMBdTkqJfAsyG/HlyQ==
X-CSE-MsgGUID: P6AFo6JcQE+zdVPbqXaC2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839276"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839276"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:29 -0800
X-CSE-ConnectionGUID: wisxbTKFRwqsBd9WebLKzQ==
X-CSE-MsgGUID: N8Wsudt6QKSV8fdA0wiJeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055248"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:27 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 6/9] net/ixgbe: fix security context leak on init failure
Date: Tue,  1 Dec 2026 10:55:17 +0000
Message-Id: <c5bcb2202ba952788e6ac92fa222db0bb8ed9e4f.1796122038.git.anurag.mandal@intel.com>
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
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 8b1ffb0739..6df98f2d09 100644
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


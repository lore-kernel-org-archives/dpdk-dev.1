Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E61606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndP9pEL2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 504B7402F1;
	Wed, 23 Dec 2026 18:52:38 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id BE1414003C;
 Wed, 23 Dec 2026 18:52:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048347; x=1829584347;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dK0x/1n9Zzf/uLY0YBPgSWdwI2sJyG08IrOQP+xy0y4=;
 b=ndP9pEL2Oz3yer0yE2aaNUQp+TirLQw+iK/DJYNA8p1uGWsXyb64gR86
 J2j6MzJAllGdF4kGH1ca/acpjoOkrW7fWJyiVKZrdTEZPn2dj4oUMeuM7
 5HbUIFVvV7K7e5S+qVimiJRtO7DwHdq9JuhnDCD7YYiAbsBlP5lG0cQw5
 MRXrx8sg2AMkLcULQzvyCMMKFoDZn5FRSsLbfiku6lkeCUgKM2dsdDS3y
 ra69LsyjSCILf05J61fehSM/INqRd7+ULj/41y11pvilOCbfA2wRBckgG
 gwLiuyIrmCNfpAxeJji94NYl7dlmOgZHZNpIteX9+8FKgOIDV3k85ZKjd A==;
X-CSE-ConnectionGUID: VtRSJ6fxTUKsMr4VldWEOQ==
X-CSE-MsgGUID: VSdqJM6QQIy14Hsf6H/h9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245081"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245081"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:27 -0800
X-CSE-ConnectionGUID: tQLC7xDpTI2gxKHc25kiJw==
X-CSE-MsgGUID: 6dRWpUaATd+f20DyMNIS2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293640"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:26 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 11/12] rib: fix use after free when freeing RIB
Date: Wed, 23 Dec 2026 17:52:15 +0000
Message-ID: <20261223175216.1588256-11-vladimir.medvedkin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223175216.1588256-1-vladimir.medvedkin@intel.com>
References: <20261223175216.1588256-1-vladimir.medvedkin@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`rte_rib_free()` walks the tree and removes each route.
`rte_rib_remove()` frees nodes, and the next `rte_rib_get_nxt()` call
starts from the node just freed.

The walk is not needed, since `rte_mempool_free()` releases all nodes.
Remove it.

Fixes: 5a5793a5ffa2 ("rib: add RIB library")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/rib/rte_rib.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/rib/rte_rib.c b/lib/rib/rte_rib.c
index 34cfbd1ed4..f5359f73d4 100644
--- a/lib/rib/rte_rib.c
+++ b/lib/rib/rte_rib.c
@@ -530,7 +530,6 @@ rte_rib_free(struct rte_rib *rib)
 {
 	struct rte_tailq_entry *te;
 	struct rte_rib_list *rib_list;
-	struct rte_rib_node *tmp = NULL;
 
 	if (rib == NULL)
 		return;
@@ -549,10 +548,6 @@ rte_rib_free(struct rte_rib *rib)
 
 	rte_mcfg_tailq_write_unlock();
 
-	while ((tmp = rte_rib_get_nxt(rib, 0, 0, tmp,
-			RTE_RIB_GET_NXT_ALL)) != NULL)
-		rte_rib_remove(rib, tmp->ip, tmp->depth);
-
 	rte_mempool_free(rib->node_pool);
 	rte_free(rib);
 	rte_free(te);
-- 
2.43.0


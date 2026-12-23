Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03A6606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJSnaM9s
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1C36D40374;
	Wed, 23 Dec 2026 18:52:39 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 5532240257
 for <dev@dpdk.org>; Wed, 23 Dec 2026 18:52:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048348; x=1829584348;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=2QPc5p6amElm8i8s/ulIi8K1lY01xc6fGZstmZiuiZ8=;
 b=RJSnaM9s/+LoynIhMZUIZ0K5+3HtHrioTrDE2NT6fjhOtHji0wZefAqw
 6W1lCih2bjk+01GZOCCI5mv6n9PRNdhQCs/0C7/Cu4/RQiuq/JiAEUsrv
 9cj40efbes4TqEJMTquwzqQ9ysAt2vNl8h0Do81aqDB3RmFHe0jTzYwIA
 ECywBH+60mNb+4Zi5i2oJv19nnxn1qifWcav5DubbYYL3qFAQgJgZNO7Q
 GTTG2aDhy+kbOr9aTHxMD3+fW7fucpKLAul8zimFS2U9mBuHAQ5exHOC9
 oNO5NhiglGy8jQJGQ/ykcVAsdzQGqHC0384DlFatrOKCGH+Qj477CyUG2 g==;
X-CSE-ConnectionGUID: uM/kW/gSQ5+TM8ncRb37pA==
X-CSE-MsgGUID: LzX5vhE+Shy6qVLMpeZqEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245082"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245082"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:27 -0800
X-CSE-ConnectionGUID: oFUCuyy1RPOIAX7r7vN6bA==
X-CSE-MsgGUID: SW8AyCFrS6yekZ9+A4C3tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293641"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:27 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Subject: [PATCH 12/12] rib: remove unused tree walk on RIB6 free
Date: Wed, 23 Dec 2026 17:52:16 +0000
Message-ID: <20261223175216.1588256-12-vladimir.medvedkin@intel.com>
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

`rte_rib6_free()` walks the tree with a NULL address, which
`rte_rib6_get_nxt()` rejects, so the loop never runs. The walk is not
needed anyway.

Remove it, as done for `rte_rib_free()`.

Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/rib/rte_rib6.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/rib/rte_rib6.c b/lib/rib/rte_rib6.c
index 808aac79ce..675f5999d2 100644
--- a/lib/rib/rte_rib6.c
+++ b/lib/rib/rte_rib6.c
@@ -599,7 +599,6 @@ rte_rib6_free(struct rte_rib6 *rib)
 {
 	struct rte_tailq_entry *te;
 	struct rte_rib6_list *rib6_list;
-	struct rte_rib6_node *tmp = NULL;
 
 	if (unlikely(rib == NULL)) {
 		rte_errno = EINVAL;
@@ -620,10 +619,6 @@ rte_rib6_free(struct rte_rib6 *rib)
 
 	rte_mcfg_tailq_write_unlock();
 
-	while ((tmp = rte_rib6_get_nxt(rib, 0, 0, tmp,
-			RTE_RIB6_GET_NXT_ALL)) != NULL)
-		rte_rib6_remove(rib, &tmp->ip, tmp->depth);
-
 	rte_mempool_free(rib->node_pool);
 
 	rte_free(rib);
-- 
2.43.0


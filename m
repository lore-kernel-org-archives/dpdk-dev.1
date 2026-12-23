Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B760E606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOcvx2UW
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7CEF440272;
	Wed, 23 Dec 2026 18:54:45 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 618E24024C
 for <dev@dpdk.org>; Wed, 23 Dec 2026 18:54:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048484; x=1829584484;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=EfBZszramOVvFZbqrVMXuNtExFDLNTD/HQJwrt2qjd4=;
 b=ZOcvx2UWdZ/8ivozTLPExhfXQgYPC/T70PgVqlQxYikdIXHAtpYIfig7
 3wZPG74ZvQHdxktIiG1PN+jFkAgS/QnGiSgjgrizh8z7EBy3AzTxvDXex
 96wmfFwbuvrceFSXOUMNtQZdNhjBGDdKGHFooQFivOe2pB4Xwc1DRNKQS
 3FTiuZLsHNEXcB/zlno/wkOcowjD4HuRWA0n4+jf0922sabMHCecgOzrO
 LCV5rC5nr76dAor+q/2TC9lib6UIgWtCRLP4QcqtMc8WlMqEKT66/dWuU
 XsBUgs6gxuzCwIvrNEUNlbaYNJGonNlpyZkVQI9pLt4LaJE0M4N8hVXNb w==;
X-CSE-ConnectionGUID: XnjCZe4bTV2J9fc8TUHy+w==
X-CSE-MsgGUID: qoprHNnmT6eHpfcQOKkrQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245148"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245148"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:54:42 -0800
X-CSE-ConnectionGUID: SIPHj9tDSuSssVutvjLG9Q==
X-CSE-MsgGUID: wNkR3SoITrOZTEf46xzZqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19886883"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa006.fm.intel.com with ESMTP; 23 Dec 2026 09:54:42 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Subject: [PATCH 2/2] fib: count deferred tbl8s same way as FIB6
Date: Wed, 23 Dec 2026 17:54:38 +0000
Message-ID: <20261223175438.1590034-2-vladimir.medvedkin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223175438.1590034-1-vladimir.medvedkin@intel.com>
References: <20261223175438.1590034-1-vladimir.medvedkin@intel.com>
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

DIR24-8 reclaims the RCU defer queue on every update to learn how many
tbl8s are deferred. With the tbl8 pool, this is the number of tbl8s
taken from the pool minus those in the dataplane, as the trie computes
it.

Make `cur_tbl8s` count the tbl8s in the dataplane, and check the
deferred tbl8s as `modify_dp()` does, reclaiming the defer queue only
when the tbl8s do not fit.

Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 15 +++++++++------
 lib/fib/dir24_8.h |  2 +-
 lib/fib/trie.h    |  2 +-
 3 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index e7d37f5aeb..9fb622c4d7 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -251,7 +251,6 @@ tbl8_cleanup_and_free(struct dir24_8_tbl *dp, uint64_t tbl8_idx)
 
 	memset(ptr, 0, DIR24_8_TBL8_GRP_NUM_ENT << dp->nh_sz);
 	tbl8_put(dp, tbl8_idx);
-	dp->cur_tbl8s--;
 }
 
 static void
@@ -320,6 +319,7 @@ tbl8_recycle(struct dir24_8_tbl *dp, uint32_t ip, uint64_t tbl8_idx)
 		break;
 	}
 
+	dp->cur_tbl8s--;
 	if (dp->v == NULL) {
 		tbl8_cleanup_and_free(dp, tbl8_idx);
 	} else if (dp->rcu_mode == RTE_FIB_QSBR_MODE_SYNC) {
@@ -435,11 +435,14 @@ modify_fib(struct dir24_8_tbl *dp, struct rte_rib *rib, uint32_t ip,
 	/*
 	 * Check if we can safely allocate new tbl8s further in process of modifying the dataplane.
 	 */
-	uint32_t tbl8s_in_defer_queue = 0;
-	if (dp->dq != NULL)
-		rte_rcu_qsbr_dq_reclaim(dp->dq, UINT32_MAX, NULL, &tbl8s_in_defer_queue, NULL);
-	if (dp->rsvd_tbl8s + tbl8s_in_defer_queue > dp->number_tbl8s)
-		return -ENOSPC;
+	uint32_t tbl8s_in_defer_queue = dp->tbl8_pool_pos - dp->cur_tbl8s;
+	if (dp->rsvd_tbl8s + tbl8s_in_defer_queue > dp->number_tbl8s) {
+		rte_rcu_qsbr_dq_reclaim(dp->dq, dp->tbl8_pool_pos - dp->cur_tbl8s,
+			NULL, NULL, NULL);
+		tbl8s_in_defer_queue = dp->tbl8_pool_pos - dp->cur_tbl8s;
+		if (dp->rsvd_tbl8s + tbl8s_in_defer_queue > dp->number_tbl8s)
+			return -ENOSPC;
+	}
 
 	ledge = ip;
 	do {
diff --git a/lib/fib/dir24_8.h b/lib/fib/dir24_8.h
index 532f28a52d..e2bdeb7bb7 100644
--- a/lib/fib/dir24_8.h
+++ b/lib/fib/dir24_8.h
@@ -27,7 +27,7 @@
 struct dir24_8_tbl {
 	uint32_t	number_tbl8s;	/**< Total number of tbl8s */
 	uint32_t	rsvd_tbl8s;	/**< Number of reserved tbl8s */
-	uint32_t	cur_tbl8s;	/**< Current number of tbl8s */
+	uint32_t	cur_tbl8s;	/**< Number of tbl8s in the dataplane */
 	enum rte_fib_dir24_8_nh_sz	nh_sz;	/**< Size of nexthop entry */
 	/* RCU config. */
 	enum rte_fib_qsbr_mode rcu_mode;/* Blocking, defer queue. */
diff --git a/lib/fib/trie.h b/lib/fib/trie.h
index f18bcedd7e..fd179909f3 100644
--- a/lib/fib/trie.h
+++ b/lib/fib/trie.h
@@ -28,7 +28,7 @@
 struct rte_trie_tbl {
 	uint32_t	number_tbl8s;	/**< Total number of tbl8s */
 	uint32_t	rsvd_tbl8s;	/**< Number of reserved tbl8s */
-	uint32_t	cur_tbl8s;	/**< Current cumber of tbl8s */
+	uint32_t	cur_tbl8s;	/**< Number of tbl8s in the dataplane */
 	uint64_t	def_nh;		/**< Default next hop */
 	enum rte_fib_trie_nh_sz	nh_sz;	/**< Size of nexthop entry */
 	uint64_t	*tbl8;		/**< tbl8 table. */
-- 
2.43.0


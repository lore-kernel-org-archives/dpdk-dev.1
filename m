Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118E2606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2Ig8d7O
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 04F06402B8;
	Wed, 23 Dec 2026 18:52:32 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id B73E140243;
 Wed, 23 Dec 2026 18:52:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048344; x=1829584344;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SL6YV1u8ZKdEjBwvVEQsMkgqD4S0fvV4yktndvaNmTY=;
 b=V2Ig8d7OIls/X6PHtELqSu3Kqjz7f0A062vpdRQ8I5A7lSoUBRdhPAVq
 CMOqIBaL6JGRHu3YH+bfVO2Qib7XVuDIQLghdrVmOQyFpEDzAXsSs5j6L
 prWByowLRVl5ePApSoqSGXwkJndz6NH9cP32OCHhwf27qYWP7euRghoCF
 pmS94GxWL7XtIyBkksPENHkJl/+4t3Nv+J3pHVk9FWqY5/rQBZL1/5NIE
 +vKlY7Ee0LLf5+gggV5TNGKSvUGBKvHBxPfjWsyQBj1lGYECRPwm0D0nb
 koJU9qJ3vY/fZ2F8/drUlK8+lqLY5bq6tBClliByc39vF2jH7RrAg7t04 A==;
X-CSE-ConnectionGUID: QURjZv15SoiP29Bq6V1TDQ==
X-CSE-MsgGUID: qS9pmenRSJqg36bLaoOz3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245077"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245077"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:24 -0800
X-CSE-ConnectionGUID: HAe140rxSnCBNtStJpaPqA==
X-CSE-MsgGUID: PNrvZ4UHRw2a3SxruNUTTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293634"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:23 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 07/12] fib: fix ordering of new tbl8 contents and link
Date: Wed, 23 Dec 2026 17:52:11 +0000
Message-ID: <20261223175216.1588256-7-vladimir.medvedkin@intel.com>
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

`tbl8_alloc()` fills a new tbl8, then the caller links it by writing its
index into the parent entry, with no barrier in between. On weakly
ordered CPUs a lookup may see the link before the tbl8 contents.

Add a release fence at the end of `tbl8_alloc()`. Lookups need no
barrier, since the tbl8 address depends on the parent entry they read.

Fixes: 7dc7868b200d ("fib: add DIR24-8 dataplane algorithm")
Fixes: c3e12e0f0354 ("fib: add dataplane algorithm for IPv6")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 2 ++
 lib/fib/trie.c    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index a7590c3df3..f044060fad 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -222,6 +222,8 @@ tbl8_alloc(struct dir24_8_tbl *dp, uint64_t nh)
 	write_to_fib((void *)tbl8_ptr, nh|
 		DIR24_8_EXT_ENT, dp->nh_sz,
 		DIR24_8_TBL8_GRP_NUM_ENT);
+	/* Make the tbl8 contents visible before the caller links it. */
+	rte_atomic_thread_fence(rte_memory_order_release);
 	dp->cur_tbl8s++;
 	return tbl8_idx;
 }
diff --git a/lib/fib/trie.c b/lib/fib/trie.c
index 31e409a8a5..cf2930a1c8 100644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -175,6 +175,8 @@ tbl8_alloc(struct rte_trie_tbl *dp, uint64_t nh)
 	/*Init tbl8 entries with nexthop from tbl24*/
 	write_to_dp((void *)tbl8_ptr, nh, dp->nh_sz,
 		TRIE_TBL8_GRP_NUM_ENT);
+	/* Make the tbl8 contents visible before the caller links it. */
+	rte_atomic_thread_fence(rte_memory_order_release);
 	dp->cur_tbl8s++;
 	return tbl8_idx;
 }
-- 
2.43.0


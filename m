Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22920606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g/rc7RBw
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 32805401BD;
	Wed, 23 Dec 2026 18:52:23 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id A536B4003C;
 Wed, 23 Dec 2026 18:52:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048341; x=1829584341;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ukyJx8ixqaYeXNz4YI4ntujA1A+HIjxgTTN9w5svb5g=;
 b=g/rc7RBwuGXpzSZZcVojg8GIxvYv+S4xAJgxqTDI9ByWVMaBfoeX9oeg
 0bfsSQ3+zoeo4EmmXkZHIfERVMfz8bz28F4BqWOXEIGSOmfdMnSpJ/F0z
 GBvMfPcKe6BqWpjcoGyJTvTen3EMG6kY4Yj5/5hPGI6M2qsuz908AZjBB
 SnHAfrb+i+wpESy3FjZC3p0tg8B7fyx1+C+sgsG46s3qQaT83AvyR3fPs
 bQVAOJBR8qB/cHC1lsqoqc3jGhRZu5U3gFMncfUYzedfBE1w3rpZpIf9c
 25c0ybjS2cTEVlNs6nAMud2pdLpe2ZlyXY8jdJn4NQals1BVKSo3U6vGc Q==;
X-CSE-ConnectionGUID: 4lCGoDffQs6gYoGGmmqB5g==
X-CSE-MsgGUID: jWvAEin0RS2vJCa+l9FFrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245071"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245071"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:19 -0800
X-CSE-ConnectionGUID: 3MMchiM7Qey+sP6BeZk1ZQ==
X-CSE-MsgGUID: lqtKXiGyS/yOa6lSpp63Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293624"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:19 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 01/12] fib: fix error code propagation on next hop update
Date: Wed, 23 Dec 2026 17:52:05 +0000
Message-ID: <20261223175216.1588256-1-vladimir.medvedkin@intel.com>
X-Mailer: git-send-email 2.43.0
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

When the next hop of an existing prefix is updated, `dir24_8_modify()`
ignores the return value of `modify_fib()` and always returns 0. If the
dataplane update fails, the caller is told it succeeded while the RIB
keeps the old next hop.

Return the actual result, as commit 3aca5f52b511 ("fib6: fix error code
propagation on next hop update") does for the trie.

Fixes: 7dc7868b200d ("fib: add DIR24-8 dataplane algorithm")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index 68029c6165..e703d9d00a 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -504,7 +504,8 @@ dir24_8_modify(struct rte_fib *fib, uint32_t ip, uint8_t depth,
 			ret = modify_fib(dp, rib, ip, depth, next_hop);
 			if (ret == 0)
 				rte_rib_set_nh(node, next_hop);
-			return 0;
+
+			return ret;
 		}
 		if (depth > 24) {
 			tmp = rte_rib_get_nxt(rib, ip, 24, NULL,
-- 
2.43.0


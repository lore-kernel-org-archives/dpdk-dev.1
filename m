Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F49606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JFaGLmy6
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4253B4027D;
	Wed, 23 Dec 2026 18:52:28 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 777FD4003C;
 Wed, 23 Dec 2026 18:52:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048343; x=1829584343;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8YL16CId4na9Gc39iJc7Drb1lvHSpJcHVZtZLtJfZKw=;
 b=JFaGLmy6YzSwZBTM2sm43yFeUr+vCGSVP+aZPQQHd317sZDUebd9BMVJ
 afPJewuOMbrGvY8v1PZiSJBbd6w0xzrfpEfEIIk5TxODMMx5KMETmLifQ
 wJnHtI2AFeXO8ZzitSimuBrNofSXItZUakEXIOpdGZ0iM96qHkzqt8ZqJ
 80KM9Zggfg8fHSlYVOSKCajWRs3mRE2YYUtI7Se+oFOT/fc5u8Qj3kcUR
 04b+2TFpho+EpfrvuOdxuqua1/PW9xJkm3hjmwg7V2ThzEJzBSzGzYm48
 63kVyS4MRfsS9zwmgquE9nAsGbkpVA3rzYh5wrSOq+Wtu670BiXl9zqLi w==;
X-CSE-ConnectionGUID: tTUeWiLgS4aShxCyP+3LFg==
X-CSE-MsgGUID: xxX9pUODT4iVmtjhUz5QbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245074"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245074"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:21 -0800
X-CSE-ConnectionGUID: JU+ybkCSTrS8etXnpK5Q9A==
X-CSE-MsgGUID: YNewaxdJRWKbr4VTHrrEsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293629"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:21 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 04/12] fib: fix spurious out of space with few free tbl8s
Date: Wed, 23 Dec 2026 17:52:08 +0000
Message-ID: <20261223175216.1588256-4-vladimir.medvedkin@intel.com>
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

When `install_to_fib()` needs a new tbl8 for the left edge of a range,
it requires two free tbl8s, in case the right edge needs one too. An
add, update or delete that needs the last free tbl8 then fails with
`-ENOSPC`, even if the right edge needs none. As this may happen after
earlier ranges were written, the dataplane is left half updated.

The check is not needed. A range edge needs a tbl8 only in a /24 holding
a prefix longer than /24, which is counted in `rsvd_tbl8s`, and
`modify_fib()` checks that the reserved and deferred tbl8s fit the pool
before writing anything. Remove it.

Fixes: 7dc7868b200d ("fib: add DIR24-8 dataplane algorithm")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index e052ce98e2..3960e5dc4b 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -319,7 +319,6 @@ install_to_fib(struct dir24_8_tbl *dp, uint32_t ledge, uint32_t redge,
 {
 	uint64_t	tbl24_tmp;
 	int	tbl8_idx;
-	int tmp_tbl8_idx;
 	uint8_t	*tbl8_ptr;
 	uint32_t len;
 
@@ -331,20 +330,9 @@ install_to_fib(struct dir24_8_tbl *dp, uint32_t ledge, uint32_t redge,
 			tbl24_tmp = get_tbl24(dp, ledge, dp->nh_sz);
 			if ((tbl24_tmp & DIR24_8_EXT_ENT) !=
 					DIR24_8_EXT_ENT) {
-				/**
-				 * Make sure there is space for two TBL8.
-				 * This is necessary when installing range that
-				 * needs tbl8 for ledge and redge.
-				 */
 				tbl8_idx = tbl8_alloc(dp, tbl24_tmp);
-				tmp_tbl8_idx = tbl8_get_idx(dp);
 				if (tbl8_idx < 0)
 					return -ENOSPC;
-				else if (tmp_tbl8_idx < 0) {
-					tbl8_free_idx(dp, tbl8_idx);
-					return -ENOSPC;
-				}
-				tbl8_free_idx(dp, tmp_tbl8_idx);
 				/*update dir24 entry with tbl8 index*/
 				write_to_fib(get_tbl24_p(dp, ledge,
 					dp->nh_sz), ((uint64_t)tbl8_idx << 1)|
-- 
2.43.0


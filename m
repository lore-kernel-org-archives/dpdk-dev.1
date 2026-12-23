Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DF7606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h7rw7+WP
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 27C9240291;
	Wed, 23 Dec 2026 18:52:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 0801F400D7;
 Wed, 23 Dec 2026 18:52:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048344; x=1829584344;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UEQ7O6+15kdnY2RaOO/sD/u+qQrEB24/0Cwto++cyUE=;
 b=h7rw7+WP1ALjfDFsW/ILko9bwFJtbHWXLl2gfwPHuSYWr+Gc+xBxb129
 7gjuGdrjE7WetY4PRAlpvD1acc0vCtin3tQDW5daa3QQxjQl2jmlsm3mh
 D5U6ftoOAf1p8CrtPXWHpXXH+51iJ+jjLAs/iNxUFXHFpJf03v0rD1MKW
 oYPEIqA9djtlHc7Fcrx0XiTEP7I+2glVwfSKPPpFZCC0ugCERhBPqN2xC
 J/jLslGxEZYqNK9EIMlsK0BsRKOtp4RS41qQ5tnFmhxq9NYR0DmrIezBt
 tNSQSapDBx0/9fe1ZNw/2nbGj90zDj894GLKihIk3SQGC5HSW1ut4i2k6 Q==;
X-CSE-ConnectionGUID: IOgC1SM3TIC17o9GJY4yNw==
X-CSE-MsgGUID: x0c+03NXSCSdQphxsL31cw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245075"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245075"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:22 -0800
X-CSE-ConnectionGUID: +R7o2VUITTmZRDOZgEXZOA==
X-CSE-MsgGUID: jLFWeHvXQrCrHiZ6mf0k2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293630"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:22 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 05/12] fib: fix tbl8 leak when RCU defer queue is full
Date: Wed, 23 Dec 2026 17:52:09 +0000
Message-ID: <20261223175216.1588256-5-vladimir.medvedkin@intel.com>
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

When the RCU defer queue is full, `tbl8_recycle()` only logs an error:
the tbl8 is unlinked from the dataplane but never returned to the pool.
The IPv4 FIB does not count it as deferred either, so a later update may
fail half way.

Wait for readers and free the tbl8 at once.

Fixes: 96c3d06a3547 ("fib: implement RCU rule reclamation")
Fixes: 200ccb9ebd8e ("fib6: implement RCU rule reclamation")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 5 ++++-
 lib/fib/trie.c    | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index 3960e5dc4b..a7590c3df3 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -308,8 +308,11 @@ tbl8_recycle(struct dir24_8_tbl *dp, uint32_t ip, uint64_t tbl8_idx)
 		rte_rcu_qsbr_synchronize(dp->v, RTE_QSBR_THRID_INVALID);
 		tbl8_cleanup_and_free(dp, tbl8_idx);
 	} else { /* RTE_FIB_QSBR_MODE_DQ */
-		if (rte_rcu_qsbr_dq_enqueue(dp->dq, &tbl8_idx))
+		if (rte_rcu_qsbr_dq_enqueue(dp->dq, &tbl8_idx)) {
 			FIB_LOG(ERR, "Failed to push QSBR FIFO");
+			rte_rcu_qsbr_synchronize(dp->v, RTE_QSBR_THRID_INVALID);
+			tbl8_cleanup_and_free(dp, tbl8_idx);
+		}
 	}
 }
 
diff --git a/lib/fib/trie.c b/lib/fib/trie.c
index 871bb923ab..75de5e55c0 100644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -251,8 +251,11 @@ tbl8_recycle(struct rte_trie_tbl *dp, void *par, uint64_t tbl8_idx)
 		rte_rcu_qsbr_synchronize(dp->v, RTE_QSBR_THRID_INVALID);
 		tbl8_cleanup_and_free(dp, tbl8_idx);
 	} else { /* RTE_FIB6_QSBR_MODE_DQ */
-		if (rte_rcu_qsbr_dq_enqueue(dp->dq, &tbl8_idx))
+		if (rte_rcu_qsbr_dq_enqueue(dp->dq, &tbl8_idx)) {
 			FIB_LOG(ERR, "Failed to push QSBR FIFO");
+			rte_rcu_qsbr_synchronize(dp->v, RTE_QSBR_THRID_INVALID);
+			tbl8_cleanup_and_free(dp, tbl8_idx);
+		}
 	}
 }
 
-- 
2.43.0


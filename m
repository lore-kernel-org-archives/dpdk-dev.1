Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BC4606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IJg815kw
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 331DD402B4;
	Wed, 23 Dec 2026 18:52:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 666184003C;
 Wed, 23 Dec 2026 18:52:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048344; x=1829584344;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9wTc6GAuLK70qpEnW8GUQv/9lglkkeSrpDQKWIURiuc=;
 b=IJg815kwMlFyYWhSDWPfQ0Bt4+d1ATHtKkcVrQtp8AUytcc7QVYqMjLd
 bRPwUnqWXexYKDwzS9AtItYZJACm8Ax3c6wILmB/Iq7j/Ypj8tyaxf/QS
 CNIDp1Wi9/06ppMpRle2ogMHkEHV1AfqYq5vw/k0mEKWFemS5XJiPhpC+
 8E763J8Pi4Uvr4xPGJqCCJSpkKvQV6VrKpE7aYAOUw1Kj2nYFsUWVfEMA
 yQJ2XzfAdEV9ME6wGjjxC2uzEFmljsRfxISMxSnZxzG1ZOv/P5zQmtzlf
 PoShCMLc/bZznd8l1/NEJH7xIeTUsBOFNkNNOAKDLvxL0dJrKwGI+m7UP Q==;
X-CSE-ConnectionGUID: EyJqJKWKSjSVhj1SMYWZwg==
X-CSE-MsgGUID: DGiJVQP5RLOnORZIMaTUrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245076"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245076"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:23 -0800
X-CSE-ConnectionGUID: HoDdA5ZtTWaxLl3/b6OMwQ==
X-CSE-MsgGUID: Zqs5TDznR6aUjE9PWRKgHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293633"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:22 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 06/12] fib6: fix tbl8 recycled before being unlinked
Date: Wed, 23 Dec 2026 17:52:10 +0000
Message-ID: <20261223175216.1588256-6-vladimir.medvedkin@intel.com>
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

`write_edge()` passes a local copy of the parent entry to
`tbl8_recycle()` and writes the parent entry to the dataplane only
afterwards. A tbl8 that became uniform is thus freed while the parent
entry still points to it, and the RCU grace period starts before the
tbl8 is unlinked. A concurrent lookup may read a zeroed or reused tbl8
and return a wrong next hop.

Write the parent entry first and recycle the tbl8 through it, as
`recycle_root_path()` does.

Fixes: 200ccb9ebd8e ("fib6: implement RCU rule reclamation")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/trie.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/fib/trie.c b/lib/fib/trie.c
index 75de5e55c0..31e409a8a5 100644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -380,7 +380,9 @@ write_edge(struct rte_trie_tbl *dp, const uint8_t *ip_part, uint64_t next_hop,
 				TRIE_TBL8_GRP_NUM_ENT, dp->nh_sz),
 				next_hop << 1, dp->nh_sz, *ip_part);
 		}
-		tbl8_recycle(dp, &val, tbl8_idx);
+		write_to_dp(ent, val, dp->nh_sz, 1);
+		tbl8_recycle(dp, ent, tbl8_idx);
+		return ret;
 	}
 
 	write_to_dp(ent, val, dp->nh_sz, 1);
-- 
2.43.0


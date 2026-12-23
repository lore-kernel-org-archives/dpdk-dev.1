Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE760606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FZc8WyE6
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 453CF40256;
	Wed, 23 Dec 2026 18:52:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E79A400D7;
 Wed, 23 Dec 2026 18:52:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048343; x=1829584343;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=N33e1eXSF0EgQ3Souol5tMJa6fv62AzO+s1ED5Mmu5s=;
 b=FZc8WyE6LAj6A0iYQ69Lzn7+3Cfs1V8jMRcDaHZwabNAYzYGK7/vzBEI
 d+Watcs+idyKph4J314tsul9HOyRqohuqfy6GDj3fXsupu3SKNdUclDxm
 nWLDchythH4YWvg0M16ONxetdMdhqPyyfNhxd6CGU6HzQE8DxHhB6zPOG
 4f+dILqY4znt2/N4xp+ThWV+53M/mqV/Egi0KhVHEYi9wsqBYYRGuesq7
 8k5gBvXHjO4Q8CVoO0ljagyq9JkyzEfbHHUgQwNCibcuKShiQF2O58TIC
 IkwzfRTAr2HBocLOL0bozvex5Qm9XFY/kOIKwF517GrtshYdWZYAHDCvE A==;
X-CSE-ConnectionGUID: jMXVrg27SpepaKNtvGn5SA==
X-CSE-MsgGUID: 3VWMs36lQkOCr/tk3/aXQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245073"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245073"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:21 -0800
X-CSE-ConnectionGUID: lrKoNWosQzO2dTky1eWdRw==
X-CSE-MsgGUID: sEyKJ8aoQqesMhlVma/ZrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293627"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:20 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 03/12] fib: fix tbl8 reservation with RCU defer queue
Date: Wed, 23 Dec 2026 17:52:07 +0000
Message-ID: <20261223175216.1588256-3-vladimir.medvedkin@intel.com>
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

An update is admitted when the reserved tbl8s fit the pool, and then
must not fail half way. In RCU defer queue mode, a freed tbl8 waits in
the defer queue and is not counted, so an update may pass the check and
run out of tbl8s in `install_to_fib()`. The ranges already written stay
in the dataplane while the prefix is removed from the RIB, so lookups
return the next hop of a route that is not in the FIB.

Before touching the dataplane, reclaim the defer queue and check that
the reserved and deferred tbl8s fit the pool. Take the reservation of a
new prefix before the dataplane update, so that the check covers it.
This is the IPv4 counterpart of commit ccb87446edba ("fib6: fix tbl8
reservation with RCU defer queue").

Fixes: 96c3d06a3547 ("fib: implement RCU rule reclamation")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index b6b4a4bafc..e052ce98e2 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -423,6 +423,15 @@ modify_fib(struct dir24_8_tbl *dp, struct rte_rib *rib, uint32_t ip,
 	int ret;
 	uint8_t tmp_depth;
 
+	/*
+	 * Check if we can safely allocate new tbl8s further in process of modifying the dataplane.
+	 */
+	uint32_t tbl8s_in_defer_queue = 0;
+	if (dp->dq != NULL)
+		rte_rcu_qsbr_dq_reclaim(dp->dq, UINT32_MAX, NULL, &tbl8s_in_defer_queue, NULL);
+	if (dp->rsvd_tbl8s + tbl8s_in_defer_queue > dp->number_tbl8s)
+		return -ENOSPC;
+
 	ledge = ip;
 	do {
 		tmp = rte_rib_get_nxt(rib, ip, depth, tmp,
@@ -518,6 +527,8 @@ dir24_8_modify(struct rte_fib *fib, uint32_t ip, uint8_t depth,
 		node = rte_rib_insert(rib, ip, depth);
 		if (node == NULL)
 			return -rte_errno;
+		if ((depth > 24) && (tmp == NULL))
+			dp->rsvd_tbl8s++;
 		rte_rib_set_nh(node, next_hop);
 		parent = rte_rib_lookup_parent(node);
 		if (parent != NULL) {
@@ -527,12 +538,12 @@ dir24_8_modify(struct rte_fib *fib, uint32_t ip, uint8_t depth,
 		}
 		ret = modify_fib(dp, rib, ip, depth, next_hop);
 		if (ret != 0) {
+			if ((depth > 24) && (tmp == NULL))
+				dp->rsvd_tbl8s--;
 			rte_rib_remove(rib, ip, depth);
 			return ret;
 		}
 successfully_added:
-		if ((depth > 24) && (tmp == NULL))
-			dp->rsvd_tbl8s++;
 		return 0;
 	case RTE_FIB_DEL:
 		if (node == NULL)
-- 
2.43.0


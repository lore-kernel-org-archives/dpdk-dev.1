Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEDE606A33F
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GShpnmOR
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4DB1B40254;
	Wed, 23 Dec 2026 18:52:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 8EC264003C;
 Wed, 23 Dec 2026 18:52:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048342; x=1829584342;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IKHn1hXiEi3pZgN7UdKzuHqURqfqMCBu3YEJwU94gLk=;
 b=GShpnmORniKCwL1fmeKrla5NyBRXVVnQT97p4KNwMr7pA746axYAwIy6
 W6MWAPgVPOg30EoDMAb4Jl/9LYpOAik7zIYYGjzGBrtgPOO076oHReOAI
 CIIGSwsCzGhHaGBO+DR1yKvqjpIT6bWA5Qmq4YI5NHjnCPCGLo+NT441b
 ynPvgw/ss1urW/DA0WmJTfnk9Lv/bkxvyfbVQoe3B0LzhwNwc/JSk6HdU
 kNJiKlYFN7JsGRKCMZ5miMZsLcvhgMOpctnwXu96ckNsdJZnZomcO4xPa
 muVZ7F1s2jddN+9XVGOPzsr2hOrNuPp/HTWwuBoSKowzaLXeVtzXiHegI Q==;
X-CSE-ConnectionGUID: FWKbpAGBSYKHw0KmggS16A==
X-CSE-MsgGUID: hCzZrlgATb2VYvXj7kPx/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245072"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245072"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:20 -0800
X-CSE-ConnectionGUID: Fzko0UlJSPqcNB0Dk8Z//g==
X-CSE-MsgGUID: HMsOR4PPTBKRmZ8vIHCgwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293625"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:19 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 02/12] fib: fix tbl8 index overflow
Date: Wed, 23 Dec 2026 17:52:06 +0000
Message-ID: <20261223175216.1588256-2-vladimir.medvedkin@intel.com>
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

`install_to_fib()` computes the byte offset of a tbl8 entry in 32 bits.
The offset wraps from tbl8 group 2^22 with 4-byte next hops and from
group 2^21 with 8-byte next hops, so the route is written into a wrong
tbl8 group, corrupting another route, while the add returns 0. The
scalar inline and unified lookups also compute the tbl8 index in 32 bits
and read a wrong group from tbl8 group 2^24.

Do these computations in 64 bits, as commit 078d8a39b6aa ("fib6: fix
tbl8 index overflow") does for the trie.

Fixes: 7dc7868b200d ("fib: add DIR24-8 dataplane algorithm")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 12 ++++++------
 lib/fib/dir24_8.h | 10 +++++-----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index e703d9d00a..b6b4a4bafc 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -347,13 +347,13 @@ install_to_fib(struct dir24_8_tbl *dp, uint32_t ledge, uint32_t redge,
 				tbl8_free_idx(dp, tmp_tbl8_idx);
 				/*update dir24 entry with tbl8 index*/
 				write_to_fib(get_tbl24_p(dp, ledge,
-					dp->nh_sz), (tbl8_idx << 1)|
+					dp->nh_sz), ((uint64_t)tbl8_idx << 1)|
 					DIR24_8_EXT_ENT,
 					dp->nh_sz, 1);
 			} else
 				tbl8_idx = tbl24_tmp >> 1;
 			tbl8_ptr = (uint8_t *)dp->tbl8 +
-				(((tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) +
+				((((uint64_t)tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) +
 				(ledge & ~DIR24_8_TBL24_MASK)) <<
 				dp->nh_sz);
 			/*update tbl8 with new next hop*/
@@ -373,13 +373,13 @@ install_to_fib(struct dir24_8_tbl *dp, uint32_t ledge, uint32_t redge,
 					return -ENOSPC;
 				/*update dir24 entry with tbl8 index*/
 				write_to_fib(get_tbl24_p(dp, redge,
-					dp->nh_sz), (tbl8_idx << 1)|
+					dp->nh_sz), ((uint64_t)tbl8_idx << 1)|
 					DIR24_8_EXT_ENT,
 					dp->nh_sz, 1);
 			} else
 				tbl8_idx = tbl24_tmp >> 1;
 			tbl8_ptr = (uint8_t *)dp->tbl8 +
-				((tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) <<
+				(((uint64_t)tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) <<
 				dp->nh_sz);
 			/*update tbl8 with new next hop*/
 			write_to_fib((void *)tbl8_ptr, (next_hop << 1)|
@@ -396,13 +396,13 @@ install_to_fib(struct dir24_8_tbl *dp, uint32_t ledge, uint32_t redge,
 				return -ENOSPC;
 			/*update dir24 entry with tbl8 index*/
 			write_to_fib(get_tbl24_p(dp, ledge, dp->nh_sz),
-				(tbl8_idx << 1)|
+				((uint64_t)tbl8_idx << 1)|
 				DIR24_8_EXT_ENT,
 				dp->nh_sz, 1);
 		} else
 			tbl8_idx = tbl24_tmp >> 1;
 		tbl8_ptr = (uint8_t *)dp->tbl8 +
-			(((tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) +
+			((((uint64_t)tbl8_idx * DIR24_8_TBL8_GRP_NUM_ENT) +
 			(ledge & ~DIR24_8_TBL24_MASK)) <<
 			dp->nh_sz);
 		/*update tbl8 with new next hop*/
diff --git a/lib/fib/dir24_8.h b/lib/fib/dir24_8.h
index b343b5d686..afce7b1a2b 100644
--- a/lib/fib/dir24_8.h
+++ b/lib/fib/dir24_8.h
@@ -69,8 +69,8 @@ get_tbl24_idx(uint32_t ip)
 	return ip >> 8;
 }
 
-static  inline uint32_t
-get_tbl8_idx(uint32_t res, uint32_t ip)
+static  inline uint64_t
+get_tbl8_idx(uint64_t res, uint32_t ip)
 {
 	return (res >> 1) * DIR24_8_TBL8_GRP_NUM_ENT + (uint8_t)ip;
 }
@@ -87,8 +87,8 @@ get_psd_idx(uint32_t val, uint8_t nh_sz)
 	return val & ((1 << (3 - nh_sz)) - 1);
 }
 
-static inline uint32_t
-get_tbl_idx(uint32_t val, uint8_t nh_sz)
+static inline uint64_t
+get_tbl_idx(uint64_t val, uint8_t nh_sz)
 {
 	return val >> (3 - nh_sz);
 }
@@ -102,7 +102,7 @@ get_tbl24(struct dir24_8_tbl *dp, uint32_t ip, uint8_t nh_sz)
 }
 
 static inline uint64_t
-get_tbl8(struct dir24_8_tbl *dp, uint32_t res, uint32_t ip, uint8_t nh_sz)
+get_tbl8(struct dir24_8_tbl *dp, uint64_t res, uint32_t ip, uint8_t nh_sz)
 {
 	return ((dp->tbl8[get_tbl_idx(get_tbl8_idx(res, ip), nh_sz)] >>
 		(get_psd_idx(get_tbl8_idx(res, ip), nh_sz) *
-- 
2.43.0


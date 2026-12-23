Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41F3606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VMod1+JE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EDE5E402C0;
	Wed, 23 Dec 2026 18:52:32 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id A12904003C;
 Wed, 23 Dec 2026 18:52:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048345; x=1829584345;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DlgqmFv5ccCSVNUdxsm8LQSe7cJWpglv6sGsWmEfuYA=;
 b=VMod1+JEAd5azUkTAcn23GNZBbBrd+Gqq0wrBQw8lLtAODlT2nLCZJSt
 IrL9ZCRjG5XmzjUyK0D63bEL/Gd/OcW0d+3Jxb6p+nXvH+8S7KNQVKOA0
 5MQWgdEuWrdXGTg90hhdtiR+g2bIUGaAJ2vF8dDBlCf84hXWjgIzUjT+t
 E+dqXvQjOgLO/o48o4eVptXKBFq79SLUkL7nqd2xcul205B90hbis726E
 WtmP7UdSr6F+WARCxYi3mp26yNjE/DLOTtd+GXOw6hIWFE2NKtJcuUhNi
 GqGb6eM8hdoYxSTCtcAxZi8B8cSPAdBgho0OrRwqle7XDwlh/DN+/1dHI Q==;
X-CSE-ConnectionGUID: RD53OCD6QdOfxQTASUDbww==
X-CSE-MsgGUID: Q+5/LoO2T022jj/OuBpJxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245078"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245078"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:24 -0800
X-CSE-ConnectionGUID: rXqHMd2USDCwLj9uAu0Vyw==
X-CSE-MsgGUID: sttHZt51RSeZE234T5FO9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293635"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:24 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 08/12] fib: fix AVX512 lookup with large tbl8 index
Date: Wed, 23 Dec 2026 17:52:12 +0000
Message-ID: <20261223175216.1588256-8-vladimir.medvedkin@intel.com>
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

The AVX512 lookups with 4-byte next hops gather tbl8 entries with a
signed 32-bit index. From tbl8 group 2^23 the index is negative, and the
lookup reads before the tbl8 array and crashes. Smaller next hops cannot
reach such a group, and 8-byte next hops use 64-bit indexes.

Do not select the 4-byte AVX512 lookup when the FIB has more than 2^23
tbl8s. The default lookup then falls back to scalar, and an explicit
request fails with `-EINVAL`.

Fixes: b3509fa3653e ("fib: add AVX512 lookup")
Fixes: 1e5630e40d95 ("fib6: add AVX512 lookup")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/dir24_8.c | 11 ++++++++---
 lib/fib/trie.c    | 11 ++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/lib/fib/dir24_8.c b/lib/fib/dir24_8.c
index f044060fad..83f4073dcd 100644
--- a/lib/fib/dir24_8.c
+++ b/lib/fib/dir24_8.c
@@ -66,8 +66,10 @@ get_scalar_fn_inlined(enum rte_fib_dir24_8_nh_sz nh_sz, bool be_addr)
 }
 
 static inline rte_fib_lookup_fn_t
-get_vector_fn(enum rte_fib_dir24_8_nh_sz nh_sz, bool be_addr)
+get_vector_fn(const struct dir24_8_tbl *dp, bool be_addr)
 {
+	enum rte_fib_dir24_8_nh_sz nh_sz = dp->nh_sz;
+
 #ifdef CC_AVX512_SUPPORT
 	if (rte_cpu_get_flag_enabled(RTE_CPUFLAG_AVX512F) <= 0 ||
 			rte_cpu_get_flag_enabled(RTE_CPUFLAG_AVX512DQ) <= 0 ||
@@ -85,6 +87,9 @@ get_vector_fn(enum rte_fib_dir24_8_nh_sz nh_sz, bool be_addr)
 		return be_addr ? rte_dir24_8_vec_lookup_bulk_2b_be :
 			rte_dir24_8_vec_lookup_bulk_2b;
 	case RTE_FIB_DIR24_8_4B:
+		/* the gather takes a signed 32-bit index of a tbl8 entry */
+		if (dp->number_tbl8s > (1U << 23))
+			return NULL;
 		return be_addr ? rte_dir24_8_vec_lookup_bulk_4b_be :
 			rte_dir24_8_vec_lookup_bulk_4b;
 	case RTE_FIB_DIR24_8_8B:
@@ -136,9 +141,9 @@ dir24_8_get_lookup_fn(void *p, enum rte_fib_lookup_type type, bool be_addr)
 	case RTE_FIB_LOOKUP_DIR24_8_SCALAR_UNI:
 		return be_addr ? dir24_8_lookup_bulk_uni_be : dir24_8_lookup_bulk_uni;
 	case RTE_FIB_LOOKUP_DIR24_8_VECTOR_AVX512:
-		return get_vector_fn(nh_sz, be_addr);
+		return get_vector_fn(dp, be_addr);
 	case RTE_FIB_LOOKUP_DEFAULT:
-		ret_fn = get_vector_fn(nh_sz, be_addr);
+		ret_fn = get_vector_fn(dp, be_addr);
 		return ret_fn != NULL ? ret_fn : get_scalar_fn(nh_sz, be_addr);
 	default:
 		return NULL;
diff --git a/lib/fib/trie.c b/lib/fib/trie.c
index cf2930a1c8..98c2889d4b 100644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -46,8 +46,10 @@ get_scalar_fn(enum rte_fib_trie_nh_sz nh_sz)
 }
 
 static inline rte_fib6_lookup_fn_t
-get_vector_fn(enum rte_fib_trie_nh_sz nh_sz)
+get_vector_fn(const struct rte_trie_tbl *dp)
 {
+	enum rte_fib_trie_nh_sz nh_sz = dp->nh_sz;
+
 #ifdef CC_AVX512_SUPPORT
 	if (rte_cpu_get_flag_enabled(RTE_CPUFLAG_AVX512F) <= 0 ||
 			rte_cpu_get_flag_enabled(RTE_CPUFLAG_AVX512DQ) <= 0 ||
@@ -58,6 +60,9 @@ get_vector_fn(enum rte_fib_trie_nh_sz nh_sz)
 	case RTE_FIB6_TRIE_2B:
 		return rte_trie_vec_lookup_bulk_2b;
 	case RTE_FIB6_TRIE_4B:
+		/* the gather takes a signed 32-bit index of a tbl8 entry */
+		if (dp->number_tbl8s > (1U << 23))
+			return NULL;
 		return rte_trie_vec_lookup_bulk_4b;
 	case RTE_FIB6_TRIE_8B:
 		return rte_trie_vec_lookup_bulk_8b;
@@ -86,9 +91,9 @@ trie_get_lookup_fn(void *p, enum rte_fib6_lookup_type type)
 	case RTE_FIB6_LOOKUP_TRIE_SCALAR:
 		return get_scalar_fn(nh_sz);
 	case RTE_FIB6_LOOKUP_TRIE_VECTOR_AVX512:
-		return get_vector_fn(nh_sz);
+		return get_vector_fn(dp);
 	case RTE_FIB6_LOOKUP_DEFAULT:
-		ret_fn = get_vector_fn(nh_sz);
+		ret_fn = get_vector_fn(dp);
 		return (ret_fn != NULL) ? ret_fn : get_scalar_fn(nh_sz);
 	default:
 		return NULL;
-- 
2.43.0


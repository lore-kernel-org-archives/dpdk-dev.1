Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C01D606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2cbfTx4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2CFDE402DC;
	Wed, 23 Dec 2026 18:52:34 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 899A74003C;
 Wed, 23 Dec 2026 18:52:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048346; x=1829584346;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=uhwoCTyCxBfEW3owB2uy2KbLvLvCi7wVsz9X0a+/l0E=;
 b=U2cbfTx4c7MosqjqGTJvsWseVqdQqg4sWiO1HP1hlvHzdNSuDOzZs0hM
 2qaP5Q9T9cG5QfQAX6IS/n2VAN/g+/FchCbgapmNDES8u6O+KRIp2+W9g
 2r4V3Xik/6cGU47vLAlilapSFTcQTsEaACcOWSWE2HoedxQG9lcWHDyw/
 uCM7jGQwAwDGvt0wMMTKq6a/5niOrdwouBtFOiq4JaK5Oop0zwxNN7+D2
 5g+FpYUBQ0qGX5h8d6kBUjiw2qD2jDvc7pJRFGIslDhB2cZhsFXEH5xt1
 5b5iIzusTWIGhSjwOeXi6pBbvLvNTu06zHPRV7ljeTyR5gFz4LDmq4QVc A==;
X-CSE-ConnectionGUID: 3mgPVQTuQ82FAyuFPOdP6Q==
X-CSE-MsgGUID: htll31WzQv+sPBd3miVaUA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245079"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245079"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:25 -0800
X-CSE-ConnectionGUID: r5hKUX4PSx2buQHtZDV/oQ==
X-CSE-MsgGUID: 2FUXkmqaStanRO3wM1Uf1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293638"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:25 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 09/12] fib: fix network order lookup with dummy FIB
Date: Wed, 23 Dec 2026 17:52:13 +0000
Message-ID: <20261223175216.1588256-9-vladimir.medvedkin@intel.com>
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

`RTE_FIB_F_LOOKUP_NETWORK_ORDER` is accepted for any FIB type, but
`dummy_lookup()` ignores it and looks up the byte swapped address.

Convert the address to host byte order when the flag is set.

Fixes: e194f3cd5685 ("fib: lookup IPv4 address in network order")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/rte_fib.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/fib/rte_fib.c b/lib/fib/rte_fib.c
index 184210f380..0786d0138a 100644
--- a/lib/fib/rte_fib.c
+++ b/lib/fib/rte_fib.c
@@ -57,7 +57,8 @@ dummy_lookup(void *fib_p, const uint32_t *ips, uint64_t *next_hops,
 	struct rte_rib_node *node;
 
 	for (i = 0; i < n; i++) {
-		node = rte_rib_lookup(fib->rib, ips[i]);
+		node = rte_rib_lookup(fib->rib, (fib->flags & RTE_FIB_F_LOOKUP_NETWORK_ORDER) ?
+			rte_be_to_cpu_32(ips[i]) : ips[i]);
 		if (node != NULL)
 			rte_rib_get_nh(node, &next_hops[i]);
 		else
-- 
2.43.0


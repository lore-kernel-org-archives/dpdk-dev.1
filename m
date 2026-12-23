Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6B5606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRZ4C54f
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3C201402E3;
	Wed, 23 Dec 2026 18:52:37 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 0E4A640243;
 Wed, 23 Dec 2026 18:52:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048347; x=1829584347;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YpZ7MZPhRU/ORidiEJdToSjLezqamWVX2uWjAu1VA2o=;
 b=DRZ4C54fjR+/kYDpvpQ3esysvHynahExhYcGB9Hhsf8y1HYee1J3upJi
 jyqA2Xlt0gTYEnsHQ62KrOoXPE6S4TdbvThNjoNHrePBCYr/+fsGATulU
 Vqp0NGI8oRq78Ure3e79hrRtybrnZdlGTGAagwOjYCkHwEBE3JrDgzLJf
 MqN0MI5EvGyae08OIocJFyAsqqETxEYQzxQ9R81D/cAJ80EZ3lGC9/z4F
 JzcgvDTkFfPCrYYoXFD3NNHeXWO53JsjMqfS3rkznbHdmrtkwbmoaHnxl
 wM38OMFTmikGT3QeLdUku4fJhSwATCc2dIAtg0IsCHjp7qCJyBBMrlrqE A==;
X-CSE-ConnectionGUID: uoe1QvecRK6cH8wxUJHpxw==
X-CSE-MsgGUID: CbpU7pHEQoerwjlWS8fPzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="245080"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="245080"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:52:26 -0800
X-CSE-ConnectionGUID: l/0jca4RTh2p1sp3gTKJOA==
X-CSE-MsgGUID: wjjwhAeqTBmGdnTCCnnQ6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19293639"
Received: from silpixa00401176.ir.intel.com ([10.20.224.212])
 by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 09:52:25 -0800
From: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
To: dev@dpdk.org
Cc: stable@dpdk.org
Subject: [PATCH 10/12] fib: fix overflow of RIB size
Date: Wed, 23 Dec 2026 17:52:14 +0000
Message-ID: <20261223175216.1588256-10-vladimir.medvedkin@intel.com>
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

The RIB is sized as `conf->max_routes * 2`, and only negative values of
`max_routes` are rejected. Above `INT_MAX / 2` the multiplication
overflows.

Reject such values with `EINVAL`.

Fixes: 39e927248416 ("fib: add FIB library")
Fixes: 40d41a8a7b34 ("fib: support IPv6")
Cc: stable@dpdk.org
Signed-off-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>
---
 lib/fib/rte_fib.c  | 1 +
 lib/fib/rte_fib6.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/fib/rte_fib.c b/lib/fib/rte_fib.c
index 0786d0138a..9cdea2b070 100644
--- a/lib/fib/rte_fib.c
+++ b/lib/fib/rte_fib.c
@@ -165,6 +165,7 @@ rte_fib_create(const char *name, int socket_id, struct rte_fib_conf *conf)
 
 	/* Check user arguments. */
 	if ((name == NULL) || (conf == NULL) ||	(conf->max_routes < 0) ||
+			(conf->max_routes > INT_MAX / 2) ||
 			(conf->flags & ~RTE_FIB_ALLOWED_FLAGS) ||
 			(conf->type > RTE_FIB_DIR24_8)) {
 		rte_errno = EINVAL;
diff --git a/lib/fib/rte_fib6.c b/lib/fib/rte_fib6.c
index 770becdb61..5864ee257f 100644
--- a/lib/fib/rte_fib6.c
+++ b/lib/fib/rte_fib6.c
@@ -164,6 +164,7 @@ rte_fib6_create(const char *name, int socket_id, struct rte_fib6_conf *conf)
 
 	/* Check user arguments. */
 	if ((name == NULL) || (conf == NULL) || (conf->max_routes < 0) ||
+			(conf->max_routes > INT_MAX / 2) ||
 			(conf->type > RTE_FIB6_TRIE)) {
 		rte_errno = EINVAL;
 		return NULL;
-- 
2.43.0


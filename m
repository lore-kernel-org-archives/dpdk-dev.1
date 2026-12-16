Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A476C606A68E
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 12:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TWhoLlZL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A637B40240;
	Wed, 16 Dec 2026 13:12:59 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 42B2840221;
 Wed, 16 Dec 2026 13:12:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797423179; x=1828959179;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=I74uRHWUM4HDvSKze0BvJ2sK1aw4eopkhYtHahX1+zM=;
 b=TWhoLlZLwwhdHFnl5J5xcLDnDskVYsATFkQzWV4nEG1H3VzEJ2nQydDm
 nkIhbzzovPaaL/xo3U9nlN7MBJQ6bJW/ebAn/4mmaW2kPQjuFJGCs+FcW
 kUu/PA4+E0dDHgQzq1JSn4Gn4SOcvyoJJJ22ZU10ageCEFskm0k65dU+p
 YZA9SopzxA3ro9RCfV2I6AQ83DwNTX9YBoiwvf09SjN3/HgT0yvDPac8v
 4WWfeP7d6JLTQ6o/R10ejIWqiEU/5bitFOn80kQPiYw7MVV+iDsiD2NSb
 d3elUMdYXonfAtslLnjIzUcPQI7LGaFPkHszok7h4NsTk8dz+tsQ56UdQ w==;
X-CSE-ConnectionGUID: yV+DVA+WSoOXWTcaBBgYwQ==
X-CSE-MsgGUID: Wqg/6W7MQDWkhWqxYxmEFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6401180"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6401180"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:12:56 -0800
X-CSE-ConnectionGUID: xmtHxosEQiuEqZXNWcQiXw==
X-CSE-MsgGUID: CywaK6ptQf6tVvUDG2AdcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17124629"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by orviesa005.jf.intel.com with ESMTP; 16 Dec 2026 04:12:55 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>, stable@dpdk.org,
 Kai Ji <kai.ji@intel.com>,
 Nithinsen Kaithakadan <nkaithakadan@marvell.com>,
 Akhil Goyal <gakhil@marvell.com>
Subject: [PATCH] app/crypto-perf: fix wrong length for some algorithms
Date: Wed, 16 Dec 2026 12:12:47 +0000
Message-ID: <20261216121252.526442-1-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NIA4/5/6 and NEA4/5/6 algorithms require length to be in bits

Fixes: 6e928dcd68ab ("cryptodev: add 256-NxA4/5/6 algorithms")
Cc: stable@dpdk.org

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 app/test-crypto-perf/cperf_ops.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/app/test-crypto-perf/cperf_ops.c b/app/test-crypto-perf/cperf_ops.c
index 1c8d1e263a..a0ecc54ee7 100644
--- a/app/test-crypto-perf/cperf_ops.c
+++ b/app/test-crypto-perf/cperf_ops.c
@@ -608,7 +608,10 @@ cperf_set_ops_cipher(struct rte_crypto_op **ops,
 
 		if (options->cipher_algo == RTE_CRYPTO_CIPHER_SNOW3G_UEA2 ||
 				options->cipher_algo == RTE_CRYPTO_CIPHER_KASUMI_F8 ||
-				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_EEA3)
+				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_EEA3 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_SNOW5G_NEA4 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_AES_NEA5 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_NEA6)
 			sym_op->cipher.data.length <<= 3;
 
 		sym_op->cipher.data.offset = 0;
@@ -707,7 +710,10 @@ cperf_set_ops_auth(struct rte_crypto_op **ops,
 
 		if (options->auth_algo == RTE_CRYPTO_AUTH_SNOW3G_UIA2 ||
 				options->auth_algo == RTE_CRYPTO_AUTH_KASUMI_F9 ||
-				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_EIA3)
+				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_EIA3 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_SNOW5G_NIA4 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_AES_NIA5 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_NIA6)
 			sym_op->auth.data.length <<= 3;
 
 		sym_op->auth.data.offset = 0;
@@ -767,7 +773,10 @@ cperf_set_ops_cipher_auth(struct rte_crypto_op **ops,
 
 		if (options->cipher_algo == RTE_CRYPTO_CIPHER_SNOW3G_UEA2 ||
 				options->cipher_algo == RTE_CRYPTO_CIPHER_KASUMI_F8 ||
-				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_EEA3)
+				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_EEA3 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_SNOW5G_NEA4 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_AES_NEA5 ||
+				options->cipher_algo == RTE_CRYPTO_CIPHER_ZUC_NEA6)
 			sym_op->cipher.data.length <<= 3;
 
 		sym_op->cipher.data.offset = 0;
@@ -817,7 +826,10 @@ cperf_set_ops_cipher_auth(struct rte_crypto_op **ops,
 
 		if (options->auth_algo == RTE_CRYPTO_AUTH_SNOW3G_UIA2 ||
 				options->auth_algo == RTE_CRYPTO_AUTH_KASUMI_F9 ||
-				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_EIA3)
+				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_EIA3 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_SNOW5G_NIA4 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_AES_NIA5 ||
+				options->auth_algo == RTE_CRYPTO_AUTH_ZUC_NIA6)
 			sym_op->auth.data.length <<= 3;
 
 		sym_op->auth.data.offset = 0;
-- 
2.52.0


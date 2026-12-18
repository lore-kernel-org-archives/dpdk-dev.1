Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00CA606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hkQg5lGF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BDCC240B90;
	Fri, 18 Dec 2026 14:56:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id EAD4940646
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602186; x=1829138186;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Rcz53j2135E+a8z5IBoH/SZwpwb53FEQeTuqCXh/X34=;
 b=hkQg5lGFhJqo+HNVOvorhEwXZm84iaQHP9crJlt2PniNPwiIIVaEdBYq
 tMePaSI1ABu2STf+3fbUCUcRo7+3Lib7G+03RU0aeBVjitOJ4zZudo/X7
 escEhg79zIfAS2VRahh4Ernn8AfLbqXZNW6nA41ODQyNlo/BTUhQG09i8
 V30DCrAT9vz6Jg/poJS/27GNfytH9p3+T82nzfvEaastZDeSN0aUvR6RB
 mm6kT7zeN94Uioc2QekYbm669dglAQoOK0IDRskWK/zjOnQONCj5wxkki
 WKhyhnS/G7plFb7nVZgxEdjU+2xsBZTN2xJx4Tzxi6+7E1lqdS4aI5d2g g==;
X-CSE-ConnectionGUID: CYW43Ho5S5iWAWQcYTKchA==
X-CSE-MsgGUID: hlozR2erSUWJO53R4ht0Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521243"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521243"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:19 -0800
X-CSE-ConnectionGUID: e1jAp56lT9SSf7jqUra0qw==
X-CSE-MsgGUID: 6EZocF8zSiiiE88Mhq7fUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926726"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:18 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 9/9] net/iavf: advertise flow keep capability
Date: Fri, 18 Dec 2026 13:56:02 +0000
Message-ID: <19a4eb89b86d1d463a7b815778c9beb4eeb8044e.1797602094.git.anatoly.burakov@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1797602093.git.anatoly.burakov@intel.com>
References: 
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The iavf driver's rte_flow implementation has always endeavored to keep
flows across device restart, however it never advertised this
capability.  Advertise it explicitly.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 doc/guides/rel_notes/release_27_03.rst | 5 +++++
 drivers/net/intel/iavf/iavf_ethdev.c   | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..059ef83261 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,11 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated Intel iavf driver.**
+
+  * Advertised ``RTE_ETH_DEV_CAPA_FLOW_RULE_KEEP`` capability,
+    as flow rules were already kept across device restart.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 55a7b4dffe..9eebd19167 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -1212,6 +1212,8 @@ iavf_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 		dev_info->dev_capa =
 			RTE_ETH_DEV_CAPA_RUNTIME_RX_QUEUE_SETUP |
 			RTE_ETH_DEV_CAPA_RUNTIME_TX_QUEUE_SETUP;
+	/* rte_flow rules are kept across dev_stop/dev_start */
+	dev_info->dev_capa |= RTE_ETH_DEV_CAPA_FLOW_RULE_KEEP;
 	dev_info->rx_offload_capa =
 		(IAVF_RX_SCALAR_OFFLOADS | IAVF_RX_SCALAR_FLEX_OFFLOADS |
 		 IAVF_RX_VECTOR_OFFLOADS | IAVF_RX_VECTOR_OFFLOAD_OFFLOADS |
-- 
2.52.0


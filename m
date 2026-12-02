Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8CC606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0RGeHQl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0932240682;
	Wed,  2 Dec 2026 13:58:03 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 2BA1B4064F
 for <dev@dpdk.org>; Wed,  2 Dec 2026 13:58:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216282; x=1827752282;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BZGpUOczx+w8bw72+aChzPcOav+ZBfsiqUv0UnHYVhM=;
 b=K0RGeHQlNiNxA5AJSxfxLlXYte3y7aCWamdRepEueJ3kF/I8j8YRWgTs
 vGK66SAZHqjukPXKpyKtCbj8jovY1EGStbbJ4pv81Y51kt49g6TOUopSG
 AmTIF1ZzsxqedFM+27vRJz/slQLhaxCrlOJ7121ww9/OS2Wc+NIPd4/Zf
 Lazib2vnEbY4op5PeIzozsz8RQmhO4WT+pphi3Fx2HLTxi10sjpDJVEvX
 lSFA9ZKjTE6yfRgm+waQo1j2NkESdj0bhn82yECmD/jDytwr+amlTsgFt
 dG9QhsdwIuu7ZQ/bTYZF5o5D3j+Se6lGAs8FD3vwAIRqT5S0bQbBxhs4F w==;
X-CSE-ConnectionGUID: d4vXbA0iSqOspPvrfeaO8Q==
X-CSE-MsgGUID: CtPEe8LlSAOMcThS9455zA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052790"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052790"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:58:00 -0800
X-CSE-ConnectionGUID: tT0zS0CZS6eApIyvQunsgg==
X-CSE-MsgGUID: HbdjH07YQs2Byp9S/yqYNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15170027"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:57:57 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 vladimir.medvedkin@intel.com
Subject: [PATCH v1 4/6] net/intel/common: add Tx time queue field for iavf
Date: Wed,  2 Dec 2026 18:27:37 +0530
Message-ID: <20261202125739.3662552-5-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The iavf driver gains Earliest TxTime First (ETF) offload support and
needs a pointer to its Tx time queue in the shared Tx queue structure.
Add it to the iavf-specific fields of struct ci_tx_queue.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/common/tx.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/common/tx.h b/drivers/net/intel/common/tx.h
index 00bf90181c..2f47f62ce1 100644
--- a/drivers/net/intel/common/tx.h
+++ b/drivers/net/intel/common/tx.h
@@ -244,6 +244,7 @@ struct ci_tx_queue {
 			uint8_t vlan_flag;
 			uint8_t tc;
 			bool lldp_enabled;
+			struct iavf_txtime *iavf_tsq; /* Tx Time based queue */
 		};
 		struct { /* ixgbe specific values */
 			const struct ixgbe_txq_ops *ops;
-- 
2.43.0


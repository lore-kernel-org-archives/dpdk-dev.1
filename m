Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B76606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOucHWFG
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D30A440294;
	Thu, 24 Dec 2026 08:14:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 8CEA040285
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:14:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096464; x=1829632464;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BZGpUOczx+w8bw72+aChzPcOav+ZBfsiqUv0UnHYVhM=;
 b=NOucHWFG1JkC5LTZrt4e0h/GphoOfLQuT49gkPPfx6HdixH2dGnXcbbD
 cCllJ9Em6Xp3+JVoNSqpR+44n5RsxCV8F8bZqVQUpv1nv99OQuNHT0KcR
 38F/CxrIKwxC28ydk3ZDSLx8wvyiXmMRjzMCdytcTLiNkm5nVYV3HkKEr
 3ck5xIprk6Qi7PFXUfe6uh6PUtv4F9E4d4wdia9gMEciHrdiM2Q4UrMzT
 fw52UtPZl+EzNU5vAmQw+eb9Q/7vC7pQMWTJZ7phRcaoqC2h1Jv2lrAdU
 D26R94A5IfcqDcPf0wyjlU3dl/++ezFMdYeokF0BQIFdTOrwx6qFcqI+m w==;
X-CSE-ConnectionGUID: iy7idtI5Qr2SUhFEk1EPUQ==
X-CSE-MsgGUID: ES41MCuYQle579nnXhB5FA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7236093"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7236093"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:13:32 -0800
X-CSE-ConnectionGUID: qvta58+qT6m4I/+fi4VjVg==
X-CSE-MsgGUID: 3jDu6mZ4SQaOXLIKYPWgKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19244248"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 23:13:30 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	vladimir.medvedkin@intel.com
Subject: [PATCH v4 4/6] net/intel/common: add Tx time queue field for iavf
Date: Thu, 24 Dec 2026 12:43:14 +0530
Message-ID: <20261224071316.3715691-5-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224071316.3715691-1-soumyadeep.hore@intel.com>
References: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
 <20261224071316.3715691-1-soumyadeep.hore@intel.com>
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


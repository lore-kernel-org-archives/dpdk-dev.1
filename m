Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E99606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 10:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=My42xGLe
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DBA0A42795;
	Fri, 11 Dec 2026 11:56:28 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 4921040F1A
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:56:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796986586; x=1828522586;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BZGpUOczx+w8bw72+aChzPcOav+ZBfsiqUv0UnHYVhM=;
 b=My42xGLeLhMuvNEB4efCe0bK+9Ete84C0XAZri6lXUX9ZRGTpIN4WTFd
 mwdhVRCBYhwDOOzFWXh1Hm1wrCxb6aUvEOkuJ14HA5cXFZFl3/u3PNHSV
 QRVlHkhqEAdQjarMxp7UpOJbdh1EQa/Vd4g23I95YrE6zKRU3NuWJbgx+
 8sZeF8nAtKqCvvYFnieIdznmaOkvnt86XS95roHmMetGhu4XxgEoKkBne
 Bu6a8xilK7QxQAtL21R48yCB3SbfRcHE8Nkn1G1qs6ttEb7BNPKKTKF+Y
 dRRIlC/ouSSuDghHsrCMzFl+7jRJOU/0V2KznXMEr59n3KlJ04RSJBKTb w==;
X-CSE-ConnectionGUID: OpVnZaklQ1WS5xBRXbOADw==
X-CSE-MsgGUID: eXXMm6piR2SO03iH5Jwe6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021104"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6021104"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:56:26 -0800
X-CSE-ConnectionGUID: 5I8Icg1fRziRa7XpG1Vimg==
X-CSE-MsgGUID: gDz5IXVHTAGB9QD4Hwt3yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15722056"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 02:56:25 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 vladimir.medvedkin@intel.com
Subject: [PATCH v2 4/6] net/intel/common: add Tx time queue field for iavf
Date: Fri, 11 Dec 2026 16:26:05 +0530
Message-ID: <20261211105607.553761-5-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211105607.553761-1-soumyadeep.hore@intel.com>
References: <20261202125739.3662552-2-soumyadeep.hore@intel.com>
 <20261211105607.553761-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41CA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Km78I0zV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3947C427A8;
	Fri, 11 Dec 2026 12:58:28 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id E39144275C
 for <dev@dpdk.org>; Fri, 11 Dec 2026 12:58:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796990307; x=1828526307;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BZGpUOczx+w8bw72+aChzPcOav+ZBfsiqUv0UnHYVhM=;
 b=Km78I0zV5qk/Bgg6IFOywTtF+gYlduhGwCapHSLtFMK4Dk1qwmGVLN2S
 oApSLvADRX66NkI4GAN09ix42uOOl/lz2vJNHLZ4WdcderoL5Q7iTlS0a
 DDD8pEHRBNPlF847oajKY155/bqmq7X4/y7vZBqCi9afy4ECvrmgrGTfI
 ESRbChj4lL9DrmA5WI/5bv8ikz+e2RW7gnP3D8n8cDIBcsmdK98X1Aaxg
 GzQSDGh2mfd7VBg2oHVIt7HQEXXQ29ZIKd4BzqCV/0EL8QVXZGkOgF44A
 FNRji6zPO7SyOnuv+WVYkNGdCWHMo5e0JWlay4YKhclrIWNDILkZuXVjM g==;
X-CSE-ConnectionGUID: XKr1+6kOTGGfAtrrP36zEw==
X-CSE-MsgGUID: 2sWWDNxrTCSia5x+RJnn+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988643"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988643"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:58:26 -0800
X-CSE-ConnectionGUID: kMlfA/72Qj2OVk85Wybd4A==
X-CSE-MsgGUID: wrmCx+SGQkGR806NCibDZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17497171"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 03:58:23 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 vladimir.medvedkin@intel.com
Subject: [PATCH v3 4/6] net/intel/common: add Tx time queue field for iavf
Date: Fri, 11 Dec 2026 17:28:05 +0530
Message-ID: <20261211115807.1047717-5-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211115807.1047717-1-soumyadeep.hore@intel.com>
References: <20261211105607.553761-2-soumyadeep.hore@intel.com>
 <20261211115807.1047717-1-soumyadeep.hore@intel.com>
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


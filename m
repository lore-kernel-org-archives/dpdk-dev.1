Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145D4606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6EqHijQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6353B4066C;
	Wed,  2 Dec 2026 13:57:07 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id A645440658;
 Wed,  2 Dec 2026 13:57:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216227; x=1827752227;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0TnRnS2iJ++DvHfZAtnlvIcO8Wx6g832TwgkFyJGC6k=;
 b=Q6EqHijQWxUje8LIospyopRK2C0pefYoOhp772aoXw0Q2GdUUiXif8x5
 J5zGWnaa9rMGXnLeZqbcLmkSQnrDyY3ZBXlTt51bxgkRqx8Filqk5VMxw
 RnoliCvy443QhPsQiVw3r31INbPS3xCQfTNxJCZvRTbVRDveLQZzCL3qv
 FbloUcCq5pF2poV/3p4qX5YRSVMRae1HLTNfISUemOG2SOOYIcqkuMtut
 9U2rInCEK4a0eYDsyVi0bUbvR7fFhX5Kwggo4YPimopHE/wUpebT/FPhZ
 grHXUYAKawlWnRJ8cZwtueh2Fm3zswfDNmIpMg/OFwbDtbCCZEoBMpF60 Q==;
X-CSE-ConnectionGUID: DiKwCqP0THmNAffkFTaOVA==
X-CSE-MsgGUID: MlgCGV8bTV+Re6Tdk9mRCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105046"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5105046"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:57:06 -0800
X-CSE-ConnectionGUID: naIS7e+9RnqKRA7xSpJHbA==
X-CSE-MsgGUID: oEJ0b4gqSOq6OB8bM3PzFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13747954"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 04:57:03 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: [PATCH v1 3/4] net/ice: fix Tx time launch timestamp encoding
Date: Wed,  2 Dec 2026 18:26:22 +0530
Message-ID: <20261202125623.3662084-4-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
References: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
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

The hardware compares the Tx time descriptor timestamp with the free
running PHC shifted by the timestamp resolution, but the driver
encoded the nanoseconds within the current second. Both values drift
apart by a different amount every second, so launch times were off by
up to the whole 67 ms window, the intervals jumped by milliseconds at
every second boundary and packets could be held or sent early.

Encode the launch time from the PHC nanoseconds directly.

Fixes: 0b6ff09a1f19 ("net/intel: support Tx packet pacing for E830")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/ice/ice_rxtx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index 8a3c644b44..488af38678 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -3138,7 +3138,8 @@ ice_write_ts_desc(struct ci_tx_queue *txq,
 		/* Further ahead the timestamp would read as expired */
 		if (txtime > txq->tsq->now + ICE_TXTIME_HORIZON_NS)
 			txtime = txq->tsq->now + ICE_TXTIME_HORIZON_NS;
-		tstamp = (uint32_t)(txtime % NS_PER_S) >> ICE_TXTIME_CTX_RESOLUTION_128NS;
+		/* The hardware compares against the free running PHC, not ns in second */
+		tstamp = (uint32_t)(txtime >> ICE_TXTIME_CTX_RESOLUTION_128NS);
 		tstamp &= ICE_TXTIME_STAMP_M >> rte_bsf32(ICE_TXTIME_STAMP_M);
 		if (tstamp == 0)
 			tstamp = 1;
-- 
2.43.0


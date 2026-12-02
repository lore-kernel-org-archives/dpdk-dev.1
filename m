Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656D4606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nua8/7h3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 52D0C4067A;
	Wed,  2 Dec 2026 13:57:10 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 08EDE402D9;
 Wed,  2 Dec 2026 13:57:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216229; x=1827752229;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dd9TZcc2qpVeIfdnukKM6G1VltB4+1kovvCwBwP3eWk=;
 b=Nua8/7h3fU0yQJX1bi0JEWP47/hxvuzbFyLv4Lm0cgx21rxbNeeMv+/E
 Kotqj4VWhMU2U34jCvFhzeAnQdxb1s86s+F3DJ5eQZTAZS8ertDmcINNj
 J2MikZ78lzl0MEqhMpX7r1AwsNVEppRPU8ATsyMiFvi9tWLDCm7Vu7nBc
 VsTSlmkickvzLW6ERrVVyJxq2Dy8isMAn+xxyTImw8TjgHvmL2clbUq3m
 ZGGr/x0V90kzJUGicJy/Alt/kn+pM+BYdMK9tfFAVTW3qEVPcQa93Hiyp
 omVkgnQ6m//NugXS6IhxZlkoBLepYfBAPnJNOFzyG81fUS5w3DjejWre6 g==;
X-CSE-ConnectionGUID: jS8VsEh6QAKD+aET3Up6EQ==
X-CSE-MsgGUID: Kq7az3j5SRaZFGoo7kfHDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105051"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5105051"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:57:08 -0800
X-CSE-ConnectionGUID: o6pz9vXZRwW+azV8jWbYZA==
X-CSE-MsgGUID: Q3jkD/zzQ9em7iLI8MKmsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13747963"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 04:57:05 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: [PATCH v1 4/4] net/ice: round Tx time launch to timestamp resolution
Date: Wed,  2 Dec 2026 18:26:23 +0530
Message-ID: <20261202125623.3662084-5-soumyadeep.hore@intel.com>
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

The launch time was truncated to the 128 ns timestamp resolution, so
every packet was launched up to 127 ns early, 64 ns on average.

Round to the nearest timestamp unit instead, which centers the launch
error around zero and bounds it to half a unit.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/ice/ice_rxtx.c | 3 ++-
 drivers/net/intel/ice/ice_rxtx.h | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index 488af38678..3ab75a77c3 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -3139,7 +3139,8 @@ ice_write_ts_desc(struct ci_tx_queue *txq,
 		if (txtime > txq->tsq->now + ICE_TXTIME_HORIZON_NS)
 			txtime = txq->tsq->now + ICE_TXTIME_HORIZON_NS;
 		/* The hardware compares against the free running PHC, not ns in second */
-		tstamp = (uint32_t)(txtime >> ICE_TXTIME_CTX_RESOLUTION_128NS);
+		tstamp = (uint32_t)((txtime + ICE_TXTIME_ROUND_NS) >>
+				    ICE_TXTIME_CTX_RESOLUTION_128NS);
 		tstamp &= ICE_TXTIME_STAMP_M >> rte_bsf32(ICE_TXTIME_STAMP_M);
 		if (tstamp == 0)
 			tstamp = 1;
diff --git a/drivers/net/intel/ice/ice_rxtx.h b/drivers/net/intel/ice/ice_rxtx.h
index e4746e0193..ef169e50af 100644
--- a/drivers/net/intel/ice/ice_rxtx.h
+++ b/drivers/net/intel/ice/ice_rxtx.h
@@ -42,6 +42,7 @@
 #define ICE_TXTIME_DRAIN_POLL_US	100
 /* Furthest launch time accepted, inside the ~33.5 ms future half of the window */
 #define ICE_TXTIME_HORIZON_NS		30000000ULL
+#define ICE_TXTIME_ROUND_NS		(1 << (ICE_TXTIME_CTX_RESOLUTION_128NS - 1))
 #define ICE_REQ_DESC_MULTIPLE	32
 
 #define ICE_RX_MAX_BURST CI_RX_MAX_BURST
-- 
2.43.0


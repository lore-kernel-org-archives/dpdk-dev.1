Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E90606A32E
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT46CI3O
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5EFF7406A6;
	Fri, 18 Dec 2026 14:56:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 7DFF04063D
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602181; x=1829138181;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=TEskfgMcCZ0lBqY+nDPf6dUZX07GeWsmLYpwcZC5EG4=;
 b=gT46CI3OOL7WNyE/lz3uFY38UVj3/OSVV5N/0P0GHUTn9w2rF++8IupM
 Wc1n/sOlsphG8ow4YKNAVo2t2EcRG9mFtM7vWb+87WaJtDlfdKs32yvgn
 TtdmAeKAqhQTt5Y7i+WxAjmBoWpI75Y3pYULZ056foHotpFFcUW5Zi7At
 awC4xN/6ItbA4VK5itPYlbH21Dp3Fy7ho9PHgc9s6MroHgFkwsKtObksi
 L8Y+HAlDBDPnkgVpgpN+88zbYQuGfbkLZ6uLRGM/BYY3VZqa/4iWf//DU
 504ooNR2bkj+i4i6pp0TMVtoHgQnNuXh23zdYc1f7K+kWiB0vbkjZE9ej g==;
X-CSE-ConnectionGUID: zDDDMW67RmW5PiLAeUABvA==
X-CSE-MsgGUID: eqQxIjziShGn49yqkZR96w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521217"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521217"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:09 -0800
X-CSE-ConnectionGUID: HfXGU9EuQDC1F0mCsa+L4w==
X-CSE-MsgGUID: wUBUZhQSRh+Uymy+6894pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926589"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:08 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org, Radu Nicolau <radu.nicolau@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Subject: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before security
 sessions
Date: Fri, 18 Dec 2026 13:55:55 +0000
Message-ID: <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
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

A flow with a SECURITY action still references its session during
teardown. Destroy the flow before freeing the session, and keep the
session if flow destruction fails so the reference remains valid.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 examples/ipsec-secgw/ipsec-secgw.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/examples/ipsec-secgw/ipsec-secgw.c b/examples/ipsec-secgw/ipsec-secgw.c
index 2741faf04e..95296dc430 100644
--- a/examples/ipsec-secgw/ipsec-secgw.c
+++ b/examples/ipsec-secgw/ipsec-secgw.c
@@ -2577,6 +2577,19 @@ sessions_free(struct sa_ctx *sa_ctx)
 			continue;
 
 		ips = ipsec_get_primary_session(sa);
+		if (sa->flow != NULL) {
+			struct rte_flow_error error = {0};
+
+			ret = rte_flow_destroy(sa->portid, sa->flow, &error);
+			if (ret != 0) {
+				RTE_LOG(ERR, IPSEC,
+					"Failed to destroy flow for spi %u on port %u: %s; "
+					"keeping its security session\n",
+					sa->spi, sa->portid, error.message);
+				continue;
+			}
+			sa->flow = NULL;
+		}
 		ret = one_session_free(ips);
 		if (ret)
 			RTE_LOG(ERR, IPSEC, "Failed to destroy security "
-- 
2.52.0


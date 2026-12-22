Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7090A606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TQ58DxYa
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6EDD3401C0;
	Tue, 22 Dec 2026 10:03:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 053314018C;
 Tue, 22 Dec 2026 10:03:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797930201; x=1829466201;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bSLICbe0qJRa0tGVJNvcWRtiUWzQdHdj9cFaPNWdVmw=;
 b=TQ58DxYaGIRioVamgg4BhK6xu4SkIxsdKI2ag3u8Vpe9aGULvZ5sm+aO
 Wnh5tG/1K2OIPD8gNpuYEOeMyojG0aBnSbPP2jDKZmjMAXOdJA94u5HGc
 4S6G45ZJqZd/BYD9iQqDxruID9L9JDaEnZgEp/0LbpNGVRl6tdTpnq69F
 PNjcCRFn6Vu+ZjTA5DXt4IZc1DNfuriIlMrifQkia7pAivp+f2E5zWSm0
 VOaFMPhT36Q//BhA5/VjlmtzGk5pddRQuUU/gmR3tUiaDeBGDiBQmLgwC
 NxVmKjesf79uhOnJFLT61X+4crmH3sNUa2adU5cbhyUQP6AM6NQ8NESeU A==;
X-CSE-ConnectionGUID: VlUiGWvOQ3CTRpCM0o5pLA==
X-CSE-MsgGUID: m6RqStP+QSmIaqkp2cDXJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7074501"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7074501"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:03:17 -0800
X-CSE-ConnectionGUID: O1J391poQyi6FMcvbruaWA==
X-CSE-MsgGUID: 2OMF/GH6QsatM41FLOVdpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18768817"
Received: from unknown (HELO localhost.localdomain) ([10.239.252.253])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:03:15 -0800
From: Mingjin Ye <mingjinx.ye@intel.com>
To: dev@dpdk.org
Cc: Mingjin Ye <mingjinx.ye@intel.com>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH] net/ice: fix ACL profile reuse detection
Date: Tue, 22 Dec 2026 08:04:35 +0000
Message-Id: <20261222080435.8703-1-mingjinx.ye@intel.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Treat PF scenario entries containing only zero or the invalid scenario
marker as unused when checking ACL profile reuse. This allows the
extraction sequence to be reprogrammed when a profile is associated
after PF teardown.

Fixes: f3202a097f12 ("net/ice/base: add ACL module")
Cc: stable@dpdk.org

Signed-off-by: Mingjin Ye <mingjinx.ye@intel.com>
---
 drivers/net/intel/ice/base/ice_flow.c | 27 +++++++--------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/drivers/net/intel/ice/base/ice_flow.c b/drivers/net/intel/ice/base/ice_flow.c
index 7b0ecd54df..5294af7d67 100644
--- a/drivers/net/intel/ice/base/ice_flow.c
+++ b/drivers/net/intel/ice/base/ice_flow.c
@@ -2056,6 +2056,7 @@ ice_flow_acl_is_prof_in_use(struct ice_hw *hw, struct ice_flow_prof *prof,
 			    struct ice_aqc_acl_prof_generic_frmt *buf)
 {
 	u8 prof_id = 0;
+	u8 i;
 	int status;
 
 	status = ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
@@ -2066,27 +2067,13 @@ ice_flow_acl_is_prof_in_use(struct ice_hw *hw, struct ice_flow_prof *prof,
 	if (status)
 		return status;
 
-	/* If all PF's associated scenarios are all 0 or all
-	 * ICE_ACL_INVALID_SCEN (63) for the given profile then the latter has
-	 * not been configured yet.
-	 */
-	if (buf->pf_scenario_num[0] == 0 && buf->pf_scenario_num[1] == 0 &&
-	    buf->pf_scenario_num[2] == 0 && buf->pf_scenario_num[3] == 0 &&
-	    buf->pf_scenario_num[4] == 0 && buf->pf_scenario_num[5] == 0 &&
-	    buf->pf_scenario_num[6] == 0 && buf->pf_scenario_num[7] == 0)
-		return 0;
-
-	if (buf->pf_scenario_num[0] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[1] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[2] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[3] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[4] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[5] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[6] == ICE_ACL_INVALID_SCEN &&
-	    buf->pf_scenario_num[7] == ICE_ACL_INVALID_SCEN)
-		return 0;
+	/* Zero and ICE_ACL_INVALID_SCEN both mean no scenario is associated. */
+	for (i = 0; i < ICE_AQC_ACL_PROF_PF_SCEN_NUM_ELEMS; i++)
+		if (buf->pf_scenario_num[i] != 0 &&
+		    buf->pf_scenario_num[i] != ICE_ACL_INVALID_SCEN)
+			return ICE_ERR_IN_USE;
 
-	return ICE_ERR_IN_USE;
+	return 0;
 }
 
 /**
-- 
2.25.1


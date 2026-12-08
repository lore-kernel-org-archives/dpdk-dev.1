Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA12E606A336
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=agPatDCY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A53584279D;
	Tue,  8 Dec 2026 09:07:58 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 9EC4141141;
 Tue,  8 Dec 2026 09:07:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717275; x=1828253275;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jvX1dSDk5wPQ9yQTTU7zNg8b3yaJHLvgOkgCUQtJtrg=;
 b=agPatDCYu2gpLYn6nzBi6r0rmX/Pz4V9hOMNtP9jvp5k3gGMx353ZOyF
 1P2KFwEOfEazchWnph97pQ90JnWb19kdJ2azW93c24AP1bTcDMuJ9wogi
 AQmN87W4PRx3WEXQE1Waqq0xnclne0WT7ID6kNwsRH00bop40B3rPPpVo
 /Kz/ze1H2NWwS30D9wQGE5X3teDO1OAP4ZnLWIqN7AU1V/DxQdVmia/yt
 UyGO0sZpBpkq2BQCA+QeOqFrUkFoSI2K5evvdZG8E2UXXx0nimwp27/cp
 sBFUInDSpNxD/HnTZ02lSuJBiaIW4IyExelwiby4X1KyjCtpYSkrGuPM2 w==;
X-CSE-ConnectionGUID: BZigM1T7QzW08rFuwl3aMw==
X-CSE-MsgGUID: oyENSgDSQxaw5K/rAKRnrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553586"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553586"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:44 -0800
X-CSE-ConnectionGUID: vH0e6JNSTOOPYT1QAact2Q==
X-CSE-MsgGUID: h6pfp/t0QWOY8M488s7tJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778825"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:42 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 10/12] net/idpf: fix unchecked allocation in queue group
 deletion
Date: Tue,  8 Dec 2026 08:01:45 +0000
Message-Id: <e341ab796974467b851a077b249a808a95a5f483.1796712350.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796712350.git.anurag.mandal@intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_vc_queue_grps_del() fills the virtchnl message buffer
without checking that its allocation succeeded.

Return -ENOMEM when the allocation fails.

Bugzilla ID: 2114
Fixes: 78423e76bf70 ("common/idpf: add queue groups add/delete")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/idpf/idpf_common_virtchnl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/intel/idpf/idpf_common_virtchnl.c b/drivers/net/intel/idpf/idpf_common_virtchnl.c
index 4befd5fc83..19664ab1be 100644
--- a/drivers/net/intel/idpf/idpf_common_virtchnl.c
+++ b/drivers/net/intel/idpf/idpf_common_virtchnl.c
@@ -437,6 +437,8 @@ int idpf_vc_queue_grps_del(struct idpf_vport *vport,
 	size = sizeof(*vc_del_q_grps) +
 	       (num_q_grps - 1) * sizeof(struct virtchnl2_queue_group_id);
 	vc_del_q_grps = rte_zmalloc("vc_del_q_grps", size, 0);
+	if (vc_del_q_grps == NULL)
+		return -ENOMEM;
 
 	vc_del_q_grps->vport_id = vport->vport_id;
 	vc_del_q_grps->num_queue_groups = num_q_grps;
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85CF606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQWsI64s
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C624A410D9;
	Tue,  8 Dec 2026 09:07:37 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 2B30140ECF;
 Tue,  8 Dec 2026 09:07:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717256; x=1828253256;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AKWhk95Rwbb6EBCvbYapo+W25nHl/8lBaoXodWO5JBY=;
 b=lQWsI64sbhYjnnOUam2fh7KyNLL50qtrYf1CEypYgr+y3J8JYujX78Cy
 BVjrTcxvZw+5jKlS4qcH7GtTQYTsxHdbguEN7kkkLpCDoMxmxcttMPxyr
 7AfXycxqkoDyiZTfrfKGiBO/yBF/kbFR5cr8xEHRrX30GF1lHHX2Uo77v
 sMSTFCqi5rN6jMvhI43iGEflZZrR3Pu8ie6EMaQAs8yH/1BT2GPhzL6kk
 o4I0/ipBym/Y7iLB5Dw7wtSxuX70yrXgxLdZN6/C51o6Ao4ZmJ1JoM49o
 W27wWTLXP0pZ0kQxAnLzmsdgQ307jn5zgRS37dcwxOOPWNrK3TexP8t0V w==;
X-CSE-ConnectionGUID: 0oRS0zsYRK2+MKqAKXQSvw==
X-CSE-MsgGUID: GBmPWG5/QuOUlmfrVu1gmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553568"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553568"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:26 -0800
X-CSE-ConnectionGUID: WS1XQN0FTi2CTu2A2TADAQ==
X-CSE-MsgGUID: 6PojI7qZROSAwN0N+njetA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778791"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:24 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 02/12] net/cpfl: fix null dereference on PF control path
 failure
Date: Tue,  8 Dec 2026 08:01:37 +0000
Message-Id: <5fc6484e2ae1f45f967e223edee72115b8270af9.1796712350.git.anurag.mandal@intel.com>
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

When the control path setup fails on a PF,
e.g. when the config queues cannot be allocated,
the error path destroys the control vport and
then falls through to vcpf_del_queues(), which is
for vCPF only.
On a PF, the add queues response that this
function reads was never saved, so it dereferences
a null pointer.

Return after destroying the control vport on a PF,
as is done when closing the control path.

Bugzilla ID: 2114
Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index 4fee29011d..2b6bd612d4 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -2455,8 +2455,10 @@ cpfl_ctrl_path_open(struct cpfl_adapter_ext *adapter)
 	cpfl_remove_cfgqs(adapter);
 err_cfgq_setup:
 err_init_ctrl_vport:
-	if (!idpf_is_vf_device(&adapter->base.hw))
+	if (!idpf_is_vf_device(&adapter->base.hw)) {
 		idpf_vc_vport_destroy(&adapter->ctrl_vport.base);
+		return ret;
+	}
 err_del_cfg:
 	vcpf_del_queues(adapter);
 
-- 
2.25.1


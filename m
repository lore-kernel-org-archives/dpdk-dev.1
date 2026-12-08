Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7235606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q9zqloa5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 063F742686;
	Tue,  8 Dec 2026 09:07:40 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 07208410D0;
 Tue,  8 Dec 2026 09:07:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717257; x=1828253257;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FNIbVeE2baEtRMKxJF4xwpb0ieERXLWGueNiLtwy2pg=;
 b=Q9zqloa5E+5GDJ8HOcLZb5+Tf8BCnKfMQ5TPX05meAD8uDJ1wlnJiKD+
 TYNmHhHI+Hg6TH5PnvOb6pwF+tiBM9GrpaInRsXGOndhPC/wM78tiNDKh
 YCTJJQleYzTqJBBKDpRBjAeXIikglhUZ/Ri5Ja3PXBpwaoP7rTB9mVXTt
 Z28thcSBsjvpNTfyVu7zLRVRMgdctbTJn9fozTnEyhVHYjzdtQf2Idx36
 dPmyo6MjVZtvCr7U7uwyokZGgxhHUYKy8ebzL+NkRlJ+dOWLwxdFxkZ11
 WFDS5tTEyDjyScaaaRRGW5LU6ru+Hfy2CpCVFh6fx+UI/3MyJMK4xLpPW g==;
X-CSE-ConnectionGUID: rM7tyYypQ2ewXji9w1TA0w==
X-CSE-MsgGUID: hGZkpWHFScKjM9y0BGFhxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553573"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553573"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:33 -0800
X-CSE-ConnectionGUID: KgY/Us1qTbOQf2ydlbvBRQ==
X-CSE-MsgGUID: Dv8OTMkPRXCoEWWzXoHs0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778805"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:30 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 05/12] net/cpfl: fix resource leak on vCPF control path failure
Date: Tue,  8 Dec 2026 08:01:40 +0000
Message-Id: <c5b203f73d917452962f1b1972d884c13682fdb5.1796712350.git.anurag.mandal@intel.com>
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

When the control path setup fails on a vCPF,
cpfl_adapter_ext_init() returns without
releasing  what it has set up: the vport
array, the representor allowlist, the vport
map and the base adapter.
The device alarm also stays armed, so its
handler keeps polling the mailbox of a
device that failed to probe.

Take the same error path as on a PF.
Also take it when setting the config queue
details fails, although this cannot happen
currently.

Bugzilla ID: 2114
Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index 77ecb5c801..81719048b9 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -2678,17 +2678,15 @@ cpfl_adapter_ext_init(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *a
 	ret = set_config_queue_details(adapter, pci_addr);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "Failed to set the config queue details");
-		return -1;
+		ret = -1;
+		goto err_create_ctrl_vport;
 	}
 
 	if (pci_addr->function == VCPF_FID || pci_addr->function == CPFL_FID) {
 		ret = cpfl_ctrl_path_open(adapter);
 		if (ret) {
 			PMD_INIT_LOG(ERR, "Failed to setup control path");
-			if (pci_addr->function == CPFL_FID)
-				goto err_create_ctrl_vport;
-			else
-				return ret;
+			goto err_create_ctrl_vport;
 		}
 
 	}
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9120606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jYe1Njbp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0C78742792;
	Tue,  8 Dec 2026 09:07:41 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 2CBEB410D9;
 Tue,  8 Dec 2026 09:07:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717257; x=1828253257;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=W8aejzgzgQ1My3xYg3DNK1/TNHHDspKmN9xd9o/Q8Xs=;
 b=jYe1NjbpJehlohv7xyIGatnxkMZo62NK6oOeOmGqSqVkcComm5DdkCO3
 vB5hpRdKMoFYUA70k5iOlGROJAK7MTs6YojUcEg/ZWbRzYMwJXHGdNkqC
 15BQ9aVMV8j3UYyjzHohtAXkOFleE82p1eHx6iq8KGBW6sCtm7T4FGnq/
 l9Emb8uqmrYrIyatawm/XE+7dUPW5YLBaSNK34Lt8tjBSLiFc4bajNhHc
 WGZESB1PKC3FtgEU9rL69BQYyeXYkx+yhjFBqD8zyJziMT0LeGmcnlvB7
 kxZsc3sURsu7gQSezuXdOR04soToBq1tXQWT+PIwHZXoPxR+gsqtuCmBi A==;
X-CSE-ConnectionGUID: 98VRsBc1RRqbXyDcmRNYeQ==
X-CSE-MsgGUID: VUZ2ttUdRqujcj89w8gmNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553576"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553576"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:35 -0800
X-CSE-ConnectionGUID: Qf0lfroIRmiSfQpIJAd7vw==
X-CSE-MsgGUID: xQ1kSHyMQmK46DE5E/Hx3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778809"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:33 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 06/12] net/cpfl: fix adapter leak on probe failure
Date: Tue,  8 Dec 2026 08:01:41 +0000
Message-Id: <6d66329804d3199122acb030a2f5ece9fd0efc64.1796712350.git.anurag.mandal@intel.com>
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

cpfl_pci_probe_first() does not free the adapter
structure when parsing the devargs or initializing
the adapter fails.

Free it on these error paths.
When cpfl_adapter_ext_init() fails, it has already
released everything else it set up, including the
alarm that references the adapter.

Bugzilla ID: 2114
Fixes: 2d823ecd671c ("net/cpfl: support device initialization")
Fixes: 989465ac51ea ("net/cpfl: support probe again")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index 81719048b9..65b53756fa 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -3107,13 +3107,13 @@ cpfl_pci_probe_first(struct rte_pci_device *pci_dev)
 	retval = cpfl_parse_devargs(pci_dev, adapter, true, &devargs);
 	if (retval != 0) {
 		PMD_INIT_LOG(ERR, "Failed to parse private devargs");
-		return retval;
+		goto free_adapter;
 	}
 
 	retval = cpfl_adapter_ext_init(pci_dev, adapter, &devargs);
 	if (retval != 0) {
 		PMD_INIT_LOG(ERR, "Failed to init adapter.");
-		return retval;
+		goto free_adapter;
 	}
 
 	rte_spinlock_lock(&cpfl_adapter_lock);
@@ -3157,6 +3157,7 @@ cpfl_pci_probe_first(struct rte_pci_device *pci_dev)
 	TAILQ_REMOVE(&cpfl_adapter_list, adapter, next);
 	rte_spinlock_unlock(&cpfl_adapter_lock);
 	cpfl_adapter_ext_deinit(adapter);
+free_adapter:
 	rte_free(adapter);
 	return retval;
 }
-- 
2.25.1


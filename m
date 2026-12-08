Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1A2606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oGvEZHdB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E6A3241133;
	Tue,  8 Dec 2026 09:07:38 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id AB45640EF0;
 Tue,  8 Dec 2026 09:07:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717256; x=1828253256;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ypY65ZrnJwH3R6jo0a868IMUBge3so62cUzv9vzcAYs=;
 b=oGvEZHdBI6inPYPsj95hiFvpmQp7DA8hPjkNzjgwWjHTygXrkq28OHNL
 0VnCakTDw1jw7NX32zOtLzM0SdsFit6scDCfyGVedPalMEP/y7ljqz3L2
 GvjvByUQbAF+PQcbb4KzwCtY3oo+Gkn3JxeQLefmenOq63NpZxfbA0JCY
 A9GcVKd0J9GwqiM1G3UYaKGWt7p9v0/QAt3ABojeFsBA7H4oFDbapEb8C
 kJEsb3grMMSQjVHOVJ4O/824d9U+n+S4OvgEPMMxi8rTi5UORVnSxBrk/
 uBHOT4rtSrlKqhUER70Xs9y34792dfLfPJ7UuH3OGMWJ0o43bDblV4OTW g==;
X-CSE-ConnectionGUID: eZV8yYB6STuOJhvWj6MGHA==
X-CSE-MsgGUID: 0iEV/cP1Q0u+832mxkAbYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553572"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553572"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:31 -0800
X-CSE-ConnectionGUID: LVaiqSr4T9+kd/32Fk4Xsw==
X-CSE-MsgGUID: 4TmMdikkQqOdyMbg6NW//w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778801"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:28 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 04/12] net/cpfl: fix config queue info leak on PF
Date: Tue,  8 Dec 2026 08:01:39 +0000
Message-Id: <228da088925c12a5a8cfdc437b2d795ae741a87f.1796712350.git.anurag.mandal@intel.com>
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

The config queue creation info array is allocated
for both PF and vCPF when setting up the config
queues, but only vcpf_del_queues() frees it.
On a PF, it is leaked whenever the control path
is closed, or fails to be set up after the array
is allocated.

Free it in cpfl_remove_cfgqs(), which already
releases the DMA memory it describes, for both
device types.
On a vCPF, this also frees it when deleting the
config queues through virtchnl fails.

Bugzilla ID: 2114
Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 2 ++
 drivers/net/intel/cpfl/cpfl_vchnl.c  | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index 26f31d7aed..77ecb5c801 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -2149,6 +2149,8 @@ cpfl_remove_cfgqs(struct cpfl_adapter_ext *adapter)
 		rte_free(adapter->ctlqp);
 		adapter->ctlqp = NULL;
 	}
+	rte_free(adapter->cfgq_info);
+	adapter->cfgq_info = NULL;
 }
 
 static int
diff --git a/drivers/net/intel/cpfl/cpfl_vchnl.c b/drivers/net/intel/cpfl/cpfl_vchnl.c
index 593516f700..8653abd3b0 100644
--- a/drivers/net/intel/cpfl/cpfl_vchnl.c
+++ b/drivers/net/intel/cpfl/cpfl_vchnl.c
@@ -190,10 +190,6 @@ vcpf_del_queues(struct cpfl_adapter_ext *adapter)
 		return err;
 	}
 
-	if (adapter->cfgq_info) {
-		rte_free(adapter->cfgq_info);
-		adapter->cfgq_info = NULL;
-	}
 	adapter->cfgq_in.num_cfgq = 0;
 	if (adapter->cfgq_in.cfgq_add) {
 		rte_free(adapter->cfgq_in.cfgq_add);
-- 
2.25.1


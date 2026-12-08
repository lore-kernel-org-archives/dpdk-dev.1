Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590FE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FjU/SA9d
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D6674410E7;
	Tue,  8 Dec 2026 09:07:36 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 449A140EE5;
 Tue,  8 Dec 2026 09:07:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717256; x=1828253256;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MJivMQPwbJbNbpzsnTIJIqgbJKd45WFlmZZwt05wOMc=;
 b=FjU/SA9d2wNi5FAoQEhqBJlOT/7YrJeG0UGHYtVq5li9Lh4GpOQoduhZ
 8k4GG4EeLkhqeLQiyQJ3PxRbMmdIQHYe6CWl+gDV5wtO4l1wwleuNv+IN
 Zc8M/YLc76C/kARLYr78F39ojSQaQv1ARTdQe6P8zbH46fg7KHxMhvr/y
 lkLvUvubfpY1cFT8fkKJJByecbGaiOdiKSCAgJrF1sITw8Xnp5ANuVZAP
 fa6PmZ/7eeheLrdYXyJ4ZyHo1kP5ywBHQt07s+x9DE+fs59IZuBKWcJ0M
 W0EQLbktoQXvJpWZy1oFBAL3i1rGLA7ET9Q45C4YsHVKO1AyqXUo+EjR2 Q==;
X-CSE-ConnectionGUID: FcRAqOPBSG2zeCvdSjL/lA==
X-CSE-MsgGUID: KoPGmb+UTfCgMWmM60fKZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553569"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553569"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:29 -0800
X-CSE-ConnectionGUID: dr8DYnieSuSKBnj7yqKnNw==
X-CSE-MsgGUID: VM2lqdzORG6DS3KOizN0jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778796"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:26 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 03/12] net/cpfl: fix double release of config queues
Date: Tue,  8 Dec 2026 08:01:38 +0000
Message-Id: <56124bae7ddae9b1e5d411074903ff88552a3726.1796712350.git.anurag.mandal@intel.com>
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

When adding a config queue fails, cpfl_add_cfgqs()
releases the config queues and returns an error,
then cpfl_ctrl_path_open() releases them again.
Initially, this removed the control queues added
before the failure twice.
Since the control queue array is allocated
dynamically, the first release frees it, so the
second one dereferences a null pointer.
The same happens when the allocation of this
array fails.

Release the config queues only in the error path
of cpfl_ctrl_path_open(), and skip removing the
control queues when the array is not allocated.

Bugzilla ID: 2114
Fixes: 9555c0e8b37a ("net/cpfl: set up control path")
Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index 2b6bd612d4..26f31d7aed 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -2136,7 +2136,7 @@ cpfl_remove_cfgqs(struct cpfl_adapter_ext *adapter)
 	create_cfgq_info = adapter->cfgq_info;
 
 	for (i = 0; i < adapter->num_cfgq; i++) {
-		if (adapter->ctlqp[i]) {
+		if (adapter->ctlqp && adapter->ctlqp[i]) {
 			cpfl_vport_ctlq_remove(hw, adapter->ctlqp[i]);
 			adapter->ctlqp[i] = NULL;
 		}
@@ -2175,7 +2175,6 @@ cpfl_add_cfgqs(struct cpfl_adapter_ext *adapter)
 		if (ret || !cfg_cq) {
 			PMD_DRV_LOG(ERR, "ctlq add failed for queue id: %d",
 				    adapter->cfgq_info[i].id);
-			cpfl_remove_cfgqs(adapter);
 			return ret;
 		}
 		PMD_DRV_LOG(INFO, "added cfgq to hw. queue id: %d",
-- 
2.25.1


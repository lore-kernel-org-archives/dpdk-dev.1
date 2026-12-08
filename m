Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AA6606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LsXoyQ0Y
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E5D8140ED4;
	Tue,  8 Dec 2026 09:07:34 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 7236140ECF;
 Tue,  8 Dec 2026 09:07:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717253; x=1828253253;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TFTORUkxJXjgNKfn28BqESTXm63510aiAbUvMBl1V8U=;
 b=LsXoyQ0YFpNud1ng9xKlTK240IxDBLOF3xJnS44RUGQCV6qhze/XfHWS
 3zaSdQFriy21waWqn9IhEQqLBpEI2TAMProjwkrOUHZ8XsPsEWMzZKImD
 h89mx6s9AkywlzIgxzmhHrD9FU0UFyyzkYAdZXhggvP6oqEoFz9Lwpcsk
 CXsvI7+4Iujsc2BNQPQCslRIKUyf0klqdoyJZfIfFeD/E0OesejDbrsvL
 Z1TNpNRTri88MYN5USjHOa8mliX+JhLFoV7FvfXbu2wg7b1enX7/0tjUM
 5/ZivUzEjMOQsa6QKpy8bdU3v8hnshqDSGqfoq0+kK40uStqsDoF86fZE Q==;
X-CSE-ConnectionGUID: P6wiAPHET5m77BF1ClLlZA==
X-CSE-MsgGUID: 2q+XmNDERDiKCz5yYsQQzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553565"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553565"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:24 -0800
X-CSE-ConnectionGUID: ZqyhBBc1RReYazOqReUBbQ==
X-CSE-MsgGUID: 5qa1x9oBSr6CZA3GLhVBWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778785"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:21 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 01/12] net/cpfl: fix memory leak when saving vCPF queue chunks
Date: Tue,  8 Dec 2026 08:01:36 +0000
Message-Id: <a6a7c601b037c54ba48165b9fbddbd15d2499863.1796712350.git.anurag.mandal@intel.com>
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

vcpf_save_chunk_in_cfgq() allocates the config queue
array, then a copy of the add queues response.
If the second allocation fails, the function returns
without freeing the array, which is only stored in
the adapter at the end of the function.

Free the array on that error path.

Bugzilla ID: 2114
Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index fd84d9b21e..4fee29011d 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -2209,6 +2209,7 @@ int vcpf_save_chunk_in_cfgq(struct cpfl_adapter_ext *adapter)
 	adapter->cfgq_in.cfgq_add = rte_zmalloc("config_queues", struct_size, 0);
 	if (!adapter->cfgq_in.cfgq_add) {
 		PMD_DRV_LOG(ERR, "Failed to allocate memory for add_q");
+		rte_free(cfgq);
 		return -ENOMEM;
 	}
 	memcpy(adapter->cfgq_in.cfgq_add, add_q, struct_size);
-- 
2.25.1


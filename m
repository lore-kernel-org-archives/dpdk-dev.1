Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8FB606A334
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyollRWd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D6C3840ED4;
	Tue,  8 Dec 2026 09:07:53 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 8B04240EE1;
 Tue,  8 Dec 2026 09:07:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717273; x=1828253273;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qWqSqiXSaZAl+C5pcWgxurJZoWS8jtf+g6msIOnJzw4=;
 b=cyollRWdm9MJ8yPzW8GHnQuLW6wwgjghZqdJ1C+v51yWxxoqiu9nEFfC
 qpPUItGFwHqHE9wvSEl7ygJeL/tVh1WrJ/9qdK2YyXXHM70rnXmq5qhT5
 wjZdaHT1RpxVIHn8y7JVW6Hejaulv9pkrayhf01fIdqL12U88tlwXBECL
 tOaDVNNO2RURsJJnHWhcMd0NBb0Z9ykB8SvxKBGqMr+q9KYyIx3X4O8av
 /k7ygzz5tjJuVmXBFPTZHBT4kgColQcyMzKr8UT053fuQ0jKOX6otb1bq
 gsq5+MMdqtp3Em+MWqVFpCyQmSEwrT5VdO+E44zdF6pIPLKssPjwrSXxb w==;
X-CSE-ConnectionGUID: uwN7pqrKRGOjHI4I2SHjAA==
X-CSE-MsgGUID: IsUC0j2wTy+HzpWFFQ1zyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553577"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553577"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:38 -0800
X-CSE-ConnectionGUID: h1br385/TXufNmgnPmXeBw==
X-CSE-MsgGUID: 5MFBc1jJRxC2OvndVMzFww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778813"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:35 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 07/12] net/cpfl: fix null dereference in flow action parsing
Date: Tue,  8 Dec 2026 08:01:42 +0000
Message-Id: <da6dd187f6a0eff9e6e17ae82b482df847c53291.1796712350.git.anurag.mandal@intel.com>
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

A content field of type "parameter" in a flow parser
modification rule takes its value from an argument
of the flow prog action.
This action is only recorded when the rule key
contains a prog action, but the JSON loader accepts
such fields in any rule.
Creating a flow that matches a rule without a prog
action in its key then dereferences a null pointer.

Reject the flow in that case.

Bugzilla ID: 2114
Fixes: c10881d3ee74 ("net/cpfl: support flow prog action")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_flow_parser.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/intel/cpfl/cpfl_flow_parser.c b/drivers/net/intel/cpfl/cpfl_flow_parser.c
index b1d06725e9..a82007ed16 100644
--- a/drivers/net/intel/cpfl/cpfl_flow_parser.c
+++ b/drivers/net/intel/cpfl/cpfl_flow_parser.c
@@ -1988,6 +1988,9 @@ cpfl_parse_content(struct cpfl_flow_js_mr_content *content,
 				uint16_t index = content->fields[i].index;
 				const struct rte_flow_action_prog *act_prog = prog->prog;
 
+				/* NULL unless the rule key has a prog action */
+				if (act_prog == NULL)
+					return -EINVAL;
 				for (k = 0; k < act_prog->args_num; k++) {
 					const char *name = act_prog->args[k].name;
 
-- 
2.25.1


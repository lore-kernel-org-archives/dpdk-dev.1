Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD84606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OvltEvZR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DFD6141060;
	Tue,  8 Dec 2026 09:07:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 626E840ECF
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:07:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717255; x=1828253255;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gMcudGSawrr9Fd0viHTfNDK/X9UUJyxhwVdUGqFVCCY=;
 b=OvltEvZRhwyQmiYMBvDkMrOtRpLM1Lk7GGBcTyTN/smczzDzRnkpQW4O
 0tqQzEmPMPaK6Fl0DuBRNLs1n7EDyTs71bjvK/QJUEvqf/bCFYneUnXwC
 a6ojr1S9T6XEqFf4ooYxqbuYanGqdvW8FFJx1FNP8agvkWQjxyDAuM3vn
 F7d1l1eOnTx601l/Srz5qY6uf06mkIfAxr5aYItOdqxkE6tnUYanJWYuw
 qBwOEear+UHG9gSRZ6cjS4sjRje+hgeZaqTV0kVNd72zFD5r7XGa1qyT8
 ilpOa/VCZJcKi48dHUOH9yXF/moMsBkgo+lTdupfkY8MHBQiwQw4a5gIS Q==;
X-CSE-ConnectionGUID: KMSC3770SSWA2dgfSYo9hA==
X-CSE-MsgGUID: QsGVVtDpT5ukVONdTAodyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553563"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553563"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:22 -0800
X-CSE-ConnectionGUID: 3Ehu4w9VQF2rvBVA09Rzxw==
X-CSE-MsgGUID: GqeorTsfRh6l8Y7spo6XRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778781"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:19 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>
Subject: [PATCH 00/12] net/intel: fix leaks and crashes in cpfl, idpf and ice
Date: Tue,  8 Dec 2026 08:01:35 +0000
Message-Id: <cover.1796712350.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes the cpfl, idpf and ice pmd issues reported in 
Bugzilla Bug 2114 which are found by GCC analyzer.

Bugzilla Bug 2114: https://bugs.dpdk.org/show_bug.cgi?id=2114

cpfl:
- memory leak when saving the vCPF queue chunks fails
- null dereference when the PF control path setup fails, as its error
  path deletes vCPF config queues
- double release of the config queues when adding one fails
- config queue creation info leak on every PF control path close
- resource leaks and a running alarm when the vCPF control path setup
  fails
- adapter leak when probing fails
- null dereference on a flow modification rule that uses a prog
  parameter but has no prog action in its key
- uninitialized return value from representor creation, which can fail
  the probe when no representor is configured

idpf:
- adapter leak when probing fails
- unchecked allocation when deleting queue groups

ice:
- key builder leak when the package lacks the requested section
- null dereference when setting the PVID or TPID of a DCF VF
  representor after the DCF port is closed

Anurag Mandal (12):
  net/cpfl: fix memory leak when saving vCPF queue chunks
  net/cpfl: fix null dereference on PF control path failure
  net/cpfl: fix double release of config queues
  net/cpfl: fix config queue info leak on PF
  net/cpfl: fix resource leak on vCPF control path failure
  net/cpfl: fix adapter leak on probe failure
  net/cpfl: fix null dereference in flow action parsing
  net/cpfl: fix uninitialized return in representor creation
  net/idpf: fix adapter leak on probe failure
  net/idpf: fix unchecked allocation in queue group deletion
  net/ice/base: fix memory leak in XLT key builder
  net/ice: fix null dereference in DCF representor VLAN ops

 drivers/net/intel/cpfl/cpfl_ethdev.c          | 23 +++++++++++--------
 drivers/net/intel/cpfl/cpfl_flow_parser.c     |  3 +++
 drivers/net/intel/cpfl/cpfl_representor.c     |  2 +-
 drivers/net/intel/cpfl/cpfl_vchnl.c           |  4 ----
 drivers/net/intel/ice/base/ice_xlt_kb.c       |  1 +
 .../net/intel/ice/ice_dcf_vf_representor.c    |  6 +++--
 drivers/net/intel/idpf/idpf_common_virtchnl.c |  2 ++
 drivers/net/intel/idpf/idpf_ethdev.c          |  1 +
 8 files changed, 25 insertions(+), 17 deletions(-)

-- 
2.25.1


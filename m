Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BE6606A338
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bAiWd4cf
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DCE1C402B6;
	Fri, 18 Dec 2026 11:08:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 1DCD4400D7
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:08:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588502; x=1829124502;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=L3k8cQILPY38+1I2WgzABMvizz+BF1o3jr2BxtjdFo4=;
 b=bAiWd4cfoZuBXDZ9OwOwcpfGfzWftmw5a7CfwP14pvONuAni6MaQhRKq
 5moeTHcy4z3/eU/V15CpuIQ10tl7XmTAPAj9u/iD4abVv8jGejn4gGCTg
 1CwE0yAz7l97pz7hIznjdDU6tGmeal2YCF7Sq/uJOyh+LXVfQNivIKiJV
 lUya/Kjf5UFu9xdg56mdeEv1prLT2O2xO0d/Q7ijgbqaOuVVYN5PdJfCa
 06rIuv+y23aa6w3rBsnbnmybejm5oiUmctf06qI5XILBdY2yyehFlBHKO
 f2HiM6q4jC721RV/ZFwpcJj3iFLTg49z0SoWJndVsd7jjDHWLIvz+JVBt A==;
X-CSE-ConnectionGUID: 1d2T1vrWTKygcGrwNUQnzQ==
X-CSE-MsgGUID: j9utXnbKRpehlWyLPeO/2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6747721"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6747721"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:08:20 -0800
X-CSE-ConnectionGUID: cBK2Pg9NROOKxQU4mvZFWA==
X-CSE-MsgGUID: xOcs3LevTv2b4KcwA99tqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18087811"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 02:08:18 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v2 0/2] app/testpmd: ieee1588 mode fixes for ice
Date: Fri, 18 Dec 2026 15:38:13 +0530
Message-ID: <cover.1797358328.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
References: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes the Rx timestamp index passed by the ieee1588 forwarding
mode: it was masked to two bits for i40e, while ice and igc use it as
the Rx queue id, so queues 4 and above read the timestamp of another
queue. It is a standalone fix for stable.

Patch 2 makes the mode receive in bursts, as vector Rx paths return no
packet for one-packet bursts, and prints the raw per-packet mbuf
timestamp next to the register value.

On ice, patch 2 needs the driver patch sent separately, which adds PTP
support to the vector Rx paths and re-enables the timestamp offload
there:
  net/ice: support PTP and Rx timestamp on vector path

v2:
* Added patch 1, as suggested in the v1 review.
* Patch 2: print the raw mbuf timestamp next to the register value
  instead of converting it, as its unit is device specific
  (no rte_time.h).
* Patch 2: fixed the timesync index comment (Rx queue id for ice).

Soumyadeep Hore (2):
  app/testpmd: fix Rx timestamp index in ieee1588 mode
  app/testpmd: support vector Rx in ieee1588 mode

 app/test-pmd/ieee1588fwd.c | 54 +++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 15 deletions(-)

-- 
2.43.0


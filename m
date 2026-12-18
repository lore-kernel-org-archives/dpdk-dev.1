Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4FF606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SChJQYPv
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 692C84062C;
	Fri, 18 Dec 2026 14:56:19 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 329F3402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602179; x=1829138179;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=aCusQ04G53L6ez9u03dfWUkAezXs0Bdmvyd5bCTiGNQ=;
 b=SChJQYPvEbD8rwJvSNzJUfXak1fSkrl0B9I4NxwIQs/Yag2JnCT8kYUI
 oLYIqZWRBaifxjS9BuFcpcOrccygLgvQarKjGHIsupTm+Yoclk4TL3tYX
 i7G9k1g9rbI8FedpHZd14KvsCzwHGK4gHjBqxLuC2aNmxHu/3sihq+3jQ
 FgMGfrzDraJtR9nxmIjKPlB8rLjDzLaDVwfqsnOu/sQMvvCgOePOun3bl
 X5u0whB3GB/sJnD5xKYc55YoYHd8mA9zZXhspMIosS95QyzinQbxjqk2W
 Ftu6ifHhU/LwRWvkcoe4BUUdh545uXWGzEIHS+s3fdD0fK6U02Jb1CCC/ A==;
X-CSE-ConnectionGUID: pHRoidJJTyukj1htIIuDFw==
X-CSE-MsgGUID: RB8iQyEmTUulq2eLQ95ZLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521206"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521206"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:07 -0800
X-CSE-ConnectionGUID: nnfANX/iQ3mUkHXKHy0S4Q==
X-CSE-MsgGUID: dYTkSo14SdiL6qEKpYflxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926567"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:06 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org
Subject: [PATCH v1 0/9] Rewrite IAVF flow parser to use common code
Date: Fri, 18 Dec 2026 13:55:53 +0000
Message-ID: <cover.1797602093.git.anatoly.burakov@intel.com>
X-Mailer: git-send-email 2.52.0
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

In 26.11, a `flow_graph` infrastructure was added to Intel common code,
with IXGBE and I40E drivers being ported to it. This patchset continues
the port with the IAVF driver. All rte_flow engines are ported to use it.

Anatoly Burakov (9):
  net/iavf: add support for common flow parsing
  examples/ipsec-secgw: destroy flows before security sessions
  net/iavf: reference count security sessions
  net/iavf: reimplement egress security parser
  net/iavf: reimplement ingress security parser
  net/iavf: reimplement flow subscription parser
  net/iavf: reimplement hash parser
  net/iavf: reimplement FDIR parser
  net/iavf: advertise flow keep capability

 doc/guides/nics/intel_vf.rst                |   17 +
 doc/guides/rel_notes/release_27_03.rst      |    5 +
 drivers/net/intel/iavf/iavf.h               |   24 +-
 drivers/net/intel/iavf/iavf_ethdev.c        |   27 +-
 drivers/net/intel/iavf/iavf_fdir.c          | 1618 -----------
 drivers/net/intel/iavf/iavf_flow_fdir.c     | 2572 ++++++++++++++++++
 drivers/net/intel/iavf/iavf_flow_fsub.c     |  903 +++++++
 drivers/net/intel/iavf/iavf_flow_hash.c     | 2654 +++++++++++++++++++
 drivers/net/intel/iavf/iavf_flow_security.c |  790 ++++++
 drivers/net/intel/iavf/iavf_fsub.c          |  704 -----
 drivers/net/intel/iavf/iavf_generic_flow.c  | 2352 +---------------
 drivers/net/intel/iavf/iavf_generic_flow.h  |  364 +--
 drivers/net/intel/iavf/iavf_hash.c          | 1527 +----------
 drivers/net/intel/iavf/iavf_ipsec_crypto.c  |  556 +---
 drivers/net/intel/iavf/iavf_ipsec_crypto.h  |   57 +-
 drivers/net/intel/iavf/iavf_rxtx.c          |    1 +
 drivers/net/intel/iavf/iavf_rxtx.h          |   35 +-
 drivers/net/intel/iavf/iavf_vchnl.c         |   87 -
 drivers/net/intel/iavf/meson.build          |    6 +-
 examples/ipsec-secgw/ipsec-secgw.c          |   13 +
 20 files changed, 7133 insertions(+), 7179 deletions(-)
 delete mode 100644 drivers/net/intel/iavf/iavf_fdir.c
 create mode 100644 drivers/net/intel/iavf/iavf_flow_fdir.c
 create mode 100644 drivers/net/intel/iavf/iavf_flow_fsub.c
 create mode 100644 drivers/net/intel/iavf/iavf_flow_hash.c
 create mode 100644 drivers/net/intel/iavf/iavf_flow_security.c
 delete mode 100644 drivers/net/intel/iavf/iavf_fsub.c

-- 
2.52.0


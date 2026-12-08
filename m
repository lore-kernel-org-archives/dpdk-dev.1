Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5FC606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DtqxPYns
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 96525427A3;
	Tue,  8 Dec 2026 09:07:59 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 22F4040EF1;
 Tue,  8 Dec 2026 09:07:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717276; x=1828253276;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g3CYUrp9YV5Za2R7R8d0EYlGHxnLlQFt3TN0jlu4TYM=;
 b=DtqxPYnsZeMlFuI/xt6vGBHFkNWr534p0r5TwbL8262toZN015g3j1QH
 v7wq1Gpkr8CAXuQM9nwlYzz/HgKAkTb1Wza4A5W23JeyZR8WHUy4MrCJj
 ghc1IQrWlWRArIljmNqkz5aSt00H2v94zIiMC89MQ55B/EiPZAuaOrL03
 gdLoqkSimPvnJYhxrIdvsdFCcCKYPX9RdhGkxSTb22WAdOP3Lgp5KUHnt
 gjk0+mHGJmezqin8uSY++WbHwXfBsTHYhASeYhDkPIflu4k9HRcr+lB8I
 /P+faXsdAYJ2rYOM5AihsZfHGCaTZtzSSUnuvjqPDUvxUPPdTOrxWqTTR A==;
X-CSE-ConnectionGUID: +L2SchnhRnGrplpY1s46Jw==
X-CSE-MsgGUID: N7peMkOySmy1hoiZ3djvJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553593"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553593"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:49 -0800
X-CSE-ConnectionGUID: gx8+6fIjR6O1WiaQ+Ip7tg==
X-CSE-MsgGUID: XBCjwoOmRAGIbmQIGkZ/ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778831"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:46 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 12/12] net/ice: fix null dereference in DCF representor VLAN
 ops
Date: Tue,  8 Dec 2026 08:01:47 +0000
Message-Id: <b954333fd30e28f630889759d917b197f3e71cc6.1796712350.git.anurag.mandal@intel.com>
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

Once the DCF port is closed, ice_dcf_vf_repr_hw() returns
NULL for its VF representors.
The dev_infos_get callback checks for this, but the
VLAN offload, PVID and TPID callbacks pass the result
unchecked to ice_dcf_vlan_offload_ena(), which
dereferences it.
Setting the PVID or TPID of a representor after the
DCF port is closed crashes.

Treat a released DCF as lacking VLAN offload support, so
that these callbacks return -ENOTSUP instead.

Bugzilla ID: 2114
Fixes: c7e1a1a3bfeb ("net/ice: refactor DCF VLAN handling")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ice/ice_dcf_vf_representor.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/intel/ice/ice_dcf_vf_representor.c b/drivers/net/intel/ice/ice_dcf_vf_representor.c
index 564ff02fd8..b32f43ef1c 100644
--- a/drivers/net/intel/ice/ice_dcf_vf_representor.c
+++ b/drivers/net/intel/ice/ice_dcf_vf_representor.c
@@ -230,8 +230,10 @@ ice_dcf_vf_repr_dev_info_get(struct rte_eth_dev *dev,
 static __rte_always_inline bool
 ice_dcf_vlan_offload_ena(struct ice_dcf_vf_repr *repr)
 {
-	return !!(ice_dcf_vf_repr_hw(repr)->vf_res->vf_cap_flags &
-		  VIRTCHNL_VF_OFFLOAD_VLAN_V2);
+	struct ice_dcf_hw *dcf_hw = ice_dcf_vf_repr_hw(repr);
+
+	return dcf_hw != NULL &&
+	       (dcf_hw->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_VLAN_V2);
 }
 
 static int
-- 
2.25.1


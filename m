Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B96606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KXLUMr/V
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A1443427B5;
	Tue,  8 Dec 2026 09:08:00 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 8541A40F16;
 Tue,  8 Dec 2026 09:07:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717276; x=1828253276;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nqk9ALdUpC0MOiHmZgg1Zm+FCNK980kfo9Hq8daxpFw=;
 b=KXLUMr/VPh5e+QRTVJpzV6WrdozEiR9XSVG5cKWdhbGcF2iYzUJmnZdi
 BZWnOj3JkUzg+1NWO9m95TnN6PhXqQFwMh5RCRsf+s4xGQ6MIZ6tzvNXc
 YzKMDBTCmhMbeYDv780wQNsfC3zxPzsiDE3UPFLmJvdOxeLNgaotiZq5N
 ganAPmUsG3IFuyPKBugNIxDhPScgATUzRgWj5Q0bKQaO5JZz5GjJScyrc
 5PhsFUo8YC6BwidTRDfqNhXITFjOOVgLGxpGXQ4+chmUkPSXN/PMvfCtK
 ITFmp7lxCf1s/KAc++drvM9wwSYF0EgxhudZZGj8DfY5bTO5m/KrOVH0A A==;
X-CSE-ConnectionGUID: LYG3ZG/ETwGk/NfcGHq9sA==
X-CSE-MsgGUID: rtOZzky2RVyJo0GPdicU8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553590"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553590"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:47 -0800
X-CSE-ConnectionGUID: mwHF3YdITtyZUhF/yMl0mQ==
X-CSE-MsgGUID: 8wvjZiQ5TPyxPt0V7QtOBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778828"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:44 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 11/12] net/ice/base: fix memory leak in XLT key builder
Date: Tue,  8 Dec 2026 08:01:46 +0000
Message-Id: <22236ad5191804b1fad1ef255749b0818ee68703.1796712350.git.anurag.mandal@intel.com>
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

When the package has no section of the requested
type, _xlt_kb_get() returns NULL without freeing
the key builder it has allocated.

Free it before returning.

Bugzilla ID: 2114
Fixes: 0cbacf60dce7 ("net/ice/base: init XLT key builder for parser")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ice/base/ice_xlt_kb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/ice/base/ice_xlt_kb.c b/drivers/net/intel/ice/base/ice_xlt_kb.c
index 0d5a510384..bea05c8e4d 100644
--- a/drivers/net/intel/ice/base/ice_xlt_kb.c
+++ b/drivers/net/intel/ice/base/ice_xlt_kb.c
@@ -144,6 +144,7 @@ static struct ice_xlt_kb *_xlt_kb_get(struct ice_hw *hw, u32 sect_type)
 	if (!data) {
 		ice_debug(hw, ICE_DBG_PARSER, "failed to find section type %d.\n",
 			  sect_type);
+		ice_free(hw, kb);
 		return NULL;
 	}
 
-- 
2.25.1


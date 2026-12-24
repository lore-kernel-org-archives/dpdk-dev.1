Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A3606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PVsEFFpO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5BCEB402D8;
	Thu, 24 Dec 2026 08:17:23 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id C46FA4026F
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:17:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096641; x=1829632641;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nFVyCBB6gmqMfQraN2ZWNeml8DT0ymv9wua+FQwpKog=;
 b=PVsEFFpOkny1lvedISh/YJp5dh7eeGJnW1l7ffkUTxQDkRkepGg0Ly0q
 a8FeG/1Aw0zddBsGiyrwk0oz18Pm7gnj9Me6MpMhIwnWHw0EI/5RRn+SC
 CfBZcDfZwQhiS85Lc+QNPKCFRqsze/KhVoiu3o/TvSOMLzjBIghobN424
 MNaIAWCE1wyMbumJLswDWsNQrkoKQzpzHPBWrVXDmmBPSrgm9R+JT0X2M
 flx+YqVgrM04BY+A4g5tPqkxXNok4InQk6Crk+NTXUq1rjvztrMDSgM2K
 uoa6f1xqCFZWOzMs0Tj1ZHk9focRU0WMOHKwjCT4xeXxC7w6YKdNSf7VF w==;
X-CSE-ConnectionGUID: xR4zhOZOT1eZAk8f3prebA==
X-CSE-MsgGUID: 06AyuexoRXG11cFfUJPkgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7227175"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7227175"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:17:21 -0800
X-CSE-ConnectionGUID: XzjCCug4Reqqx1kHxMEqAw==
X-CSE-MsgGUID: L1uUqrJRTU63HfDxwunqeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19626899"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 23:17:19 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v3 1/3] ethdev: document Rx timestamp read index
Date: Thu, 24 Dec 2026 12:47:09 +0530
Message-ID: <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797930484.git.soumyadeep.hore@intel.com>
References: <cover.1797930484.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The flags of rte_eth_timesync_read_rx_timestamp() were documented only
as the i40e Rx timesync register index, while ice, igc and idpf use them
as the Rx queue id.

Document that the timesync field of the received mbuf is to be passed,
and what it holds for each driver which uses it.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 lib/ethdev/rte_ethdev.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/ethdev/rte_ethdev.h b/lib/ethdev/rte_ethdev.h
index 599299a781..a1cf9aab9a 100644
--- a/lib/ethdev/rte_ethdev.h
+++ b/lib/ethdev/rte_ethdev.h
@@ -5351,8 +5351,10 @@ int rte_eth_timesync_disable(uint16_t port_id);
  * @param timestamp
  *   Pointer to the timestamp struct.
  * @param flags
- *   Device specific flags. Used to pass the Rx timesync register index to
- *   i40e. Unused in igb/ixgbe, pass 0 instead.
+ *   Device specific flags. Pass the ``timesync`` field of the received mbuf
+ *   with the RTE_MBUF_F_RX_IEEE1588_TMST flag: it holds the Rx timesync
+ *   register index on i40e and the Rx queue id on ice, igc and idpf.
+ *   It is unused by other drivers.
  *
  * @return
  *   - 0: Success.
-- 
2.43.0


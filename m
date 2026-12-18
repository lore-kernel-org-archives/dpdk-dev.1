Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B13606A32E
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V1JVyhDZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ABA884063A;
	Fri, 18 Dec 2026 11:08:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id C9880400D7;
 Fri, 18 Dec 2026 11:08:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588503; x=1829124503;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=M26ExTjyjEfdIHVnElUwVcjber+qYMwG6j9Ap1Sd2G8=;
 b=V1JVyhDZKlxcFFrNmN8MLG9GKrVK0RN534O/HMYnu9IRuqa9qvSzQqE7
 +v2yq4pLipYLxKewTb8QiGuBgNOdD9bw8lAgNAuuRCqYERAKoSNTpryXl
 gNEFkW2jKH8+BbNvtHR6B9ACLuz5eEyOCrX8D4FKPTJvLetFqnhM+gIX6
 xNM1UIo6t43lwc5lJ0J4ZRMxvoUkhMh2q6VNCBhyeVyEqA3ubk4MKRM+5
 aN74hwC4Fn1sERfweDsUcZJjbx8Y/LTHTw7OmTffWkTbzcI0rgc8FliZQ
 LN5UAV2E5Hh7PDEuQ0Eg1gb7F47c2PTax7otSoRd3Q6v7jdTDJuFzKT+c A==;
X-CSE-ConnectionGUID: lD+1jZanSB25My9RmF68iw==
X-CSE-MsgGUID: BYkpjYxCTo2zyfKuAO47VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6747723"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6747723"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:08:22 -0800
X-CSE-ConnectionGUID: LdWK9IdIRBqvSLg5ZnMOqw==
X-CSE-MsgGUID: ha0+wvNFSQOqoGfTNY5YAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18087823"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 02:08:20 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v2 1/2] app/testpmd: fix Rx timestamp index in ieee1588 mode
Date: Fri, 18 Dec 2026 15:38:14 +0530
Message-ID: <270a076e5d96e275352929d694c2f27ac05e81bf.1797358328.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797358328.git.soumyadeep.hore@intel.com>
References: <cover.1797358328.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The index passed to rte_eth_timesync_read_rx_timestamp() was masked to
two bits, matching the four Rx timestamp registers of i40e. The ice and
igc drivers set the mbuf timesync field to the Rx queue id and use the
index to select the queue, so for PTP packets received on queue 4 or
higher the timestamp of another queue was read.

Pass the timesync value unmasked. i40e already limits it to two bits.

Fixes: 646dcbe6c701 ("net/ice: support IEEE 1588 PTP")
Fixes: 4f6fbbf6f17d ("net/igc: support IEEE 1588 PTP")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 app/test-pmd/ieee1588fwd.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/app/test-pmd/ieee1588fwd.c b/app/test-pmd/ieee1588fwd.c
index afea7735c7..bdc186c329 100644
--- a/app/test-pmd/ieee1588fwd.c
+++ b/app/test-pmd/ieee1588fwd.c
@@ -169,9 +169,8 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
 		return false;
 	}
 
-	/* For i40e we need the timesync register index. It is ignored for the
-	 * other PMDs. */
-	timesync_index = mb->timesync & 0x3;
+	/* Register index for i40e, Rx queue id for ice and igc. */
+	timesync_index = mb->timesync;
 	/* Read and check the RX timestamp. */
 	port_ieee1588_rx_timestamp_check(fs->rx_port, timesync_index);
 
-- 
2.43.0


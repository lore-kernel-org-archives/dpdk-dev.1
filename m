Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF46D606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RYMt1O6s
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8317D402F2;
	Thu, 24 Dec 2026 08:17:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 5419D4026F;
 Thu, 24 Dec 2026 08:17:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096643; x=1829632643;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Gd4U1fgeMTmuW848D5I0OWd/1lqDCVZfSMOBxEy9zSQ=;
 b=RYMt1O6s2O2JmshuYLi5ZQPtLJI0Fs96sHBXoWH5qclIqkzHArShFlhG
 QoaDYURAJGJMWgThsp5L1RnlwB65GuxCRNSrdwFgWGbm5O4t3seC5Q4U4
 8hp873XGQ8ODEP5cBgCnuQpJhhJnh5Dhe7CEh4aljwTtL65KfSQf8hNAj
 h/1Z34ZXgKmQ8Dils0P9RlW5OsR/6UYVZHy/ykZTXsySuspDqiuVoYa+p
 myG5fTSx3MRG1pmIyc5zRD42Ajwy/DT7rBDxg3F0IN96eIoa/rBmSMdCp
 yM7Px4UUUN0GVMZzm77tftiwScSpQ9g4AKDcWo0X+joFXBgdjxE0pTB2h g==;
X-CSE-ConnectionGUID: JLPzJv3KQw2jXMCHl224aA==
X-CSE-MsgGUID: Ehw9Bd+0TNuKY39RdMIJbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7227178"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7227178"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:17:23 -0800
X-CSE-ConnectionGUID: 0XtLdMxiRH+fi9+7dfnnwQ==
X-CSE-MsgGUID: 1tJb4gT8RXecQbrJZu0A8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19626909"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 23:17:21 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v3 2/3] app/testpmd: fix Rx timestamp index in ieee1588 mode
Date: Thu, 24 Dec 2026 12:47:10 +0530
Message-ID: <a2d1c47e8ace96c26b5a933feb5d9343718f7b90.1797930484.git.soumyadeep.hore@intel.com>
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

The index passed to rte_eth_timesync_read_rx_timestamp() was masked to
two bits, matching the four Rx timestamp registers of i40e. The ice
driver sets the mbuf timesync field to the Rx queue id and uses the
index to select the queue, so for PTP packets received on queue 4 or
higher the timestamp of another queue was read.

Pass the timesync value unmasked. i40e already limits it to two bits.

Fixes: 646dcbe6c701 ("net/ice: support IEEE 1588 PTP")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 app/test-pmd/ieee1588fwd.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/app/test-pmd/ieee1588fwd.c b/app/test-pmd/ieee1588fwd.c
index afea7735c7..c0f01918ad 100644
--- a/app/test-pmd/ieee1588fwd.c
+++ b/app/test-pmd/ieee1588fwd.c
@@ -169,9 +169,8 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
 		return false;
 	}
 
-	/* For i40e we need the timesync register index. It is ignored for the
-	 * other PMDs. */
-	timesync_index = mb->timesync & 0x3;
+	/* Register index for i40e, Rx queue id for ice, igc and idpf. */
+	timesync_index = mb->timesync;
 	/* Read and check the RX timestamp. */
 	port_ieee1588_rx_timestamp_check(fs->rx_port, timesync_index);
 
-- 
2.43.0


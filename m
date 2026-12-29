Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2D4606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCKG8b37
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9CDBA401EF;
	Tue, 29 Dec 2026 09:02:08 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 8176B401E1;
 Tue, 29 Dec 2026 09:02:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531326; x=1830067326;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=i1R2pi1pVMG5BommRH6foXjP5EfGCz33nnIJQZaU7dU=;
 b=BCKG8b37G4FQ6xqn18Ab8V87W6KG2OGhyaGdjXt6uPHrEIIAqzwiG3dr
 1WXTpesh34IpjUBibJ0qySdXviCBjFgfp2xUxA/Q3JM8hCUf5OAk5DY8M
 /JyWkbY5PawlBlCAsiY50dsnSbjpVOfr/DrNx0XqOn3FaC1+K1tvnGEBY
 syOB1dq2Kg0CWYRdZ9IPbQR8gU1/AaGNrkwLfsxlf/6iQUb3Cx5uOqhtw
 /KjfDg0yVIXcYn+pO9Wbc6dse9RiCaAmxL8m/dXXl/1iqvJj8miO491we
 VyqNacO9zHFVCjrX+53iZGGHv2N5VvTxwRXr2cZnrdJa5p6QNAs9KbxZf A==;
X-CSE-ConnectionGUID: aFA83fLGQDi8TGH9SkRNmg==
X-CSE-MsgGUID: av5rY+zyQrqcSOFZQNYoMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1153319"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1153319"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:02:04 -0800
X-CSE-ConnectionGUID: AhdgsD9LSFq4PPZvWU4wKA==
X-CSE-MsgGUID: VTfeV8LCQr2ujaQgX/qReQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20697618"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 00:02:03 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v4 2/3] app/testpmd: fix Rx timestamp index in ieee1588 mode
Date: Tue, 29 Dec 2026 13:31:56 +0530
Message-ID: <15fc76ac6edaaf8ee14a3d2577221e506a4655e9.1798530698.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798530698.git.soumyadeep.hore@intel.com>
References: <cover.1798530698.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00EB606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iLPXT0uu
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F105F400FF;
	Tue, 29 Dec 2026 09:02:03 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 679E3400EC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:02:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531323; x=1830067323;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TlcU7iOxu3C9OZ1xGo+U/Fry+9Uww01fallZAofiJLY=;
 b=iLPXT0uuk6CXKB5VDtk0batFgoZ1vREGAhiJ4Q68fc6Imtqppr41gPo7
 8uy0pz20fh8yw0iCAPxnMZCZ8phHdiQ+lCSEbOhVQ/FGbhAq5jiO5qk9R
 Uccn7UX3ST7gm0uRrRgqCQaE+UcVQSzJFov8Stn905z1f3bcgskRbAB8s
 QvkQqdHdiXR6w9YMIwKTdznYmoFTu46N0Atw2D7k872C2C6vBVnsbI0fj
 sZDsIAZjhOjgU79jk5oOfCLXhGRw2hm1N3BlSAvkSLOtfp/1tpvb2r4LY
 nGRNRovsothdAr3IVRtsbioJovXNYwop13ICG7T5rurzjvZaMIZeBEfdf g==;
X-CSE-ConnectionGUID: /hslQ05OSCST0oDng9mTkw==
X-CSE-MsgGUID: X6VLR+qVQv+3g/uVKOM7kA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1153312"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1153312"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:02:01 -0800
X-CSE-ConnectionGUID: hU0jxuMYS3a1VZMf2J4M0A==
X-CSE-MsgGUID: cBhhe946Qumoy+cs4GMQuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20697598"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 00:02:00 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v4 0/3] app/testpmd: ieee1588 mode fixes
Date: Tue, 29 Dec 2026 13:31:54 +0530
Message-ID: <cover.1798530698.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
References: <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 documents the index of rte_eth_timesync_read_rx_timestamp():
the mbuf timesync field, which is a register index on i40e and a queue
id on ice, igc and idpf.

Patch 2 stops masking that index to two bits in testpmd, which made ice
read the timestamp of another queue for queues 4 and above.

Patch 3 makes the ieee1588 mode receive in bursts, as vector Rx paths
return no packet for one-packet bursts (i40e AVX Rx in
RTE_LIBRTE_IEEE1588 builds), prints the raw per-packet mbuf timestamp
next to the register value, and documents the burst limitations.

Every driver which sets RTE_MBUF_F_RX_IEEE1588_TMST was checked for
the unmasked index: i40e masks it itself, ice and igc set it, axgbe
only logs it, and the others ignore it.

This series depends on these driver fixes, sent separately, which
should be applied first:
* net/idpf: fix Rx timestamp queue of PTP packets
  idpf uses the index as queue id but never set it.
* net/ice: fix IEEE1588 timestamp flag in scalar Rx
  The ice scalar and scattered Rx paths did not set the timestamp flag.
* net/e1000: fix igc IEEE1588 Rx timestamp flag and queue
  igc did not set the timestamp flag, and set the queue id on the last
  segment in scattered Rx.

v4:
* Driver fixes for idpf, ice and igc sent separately, as asked in
  review.

v3:
* Added patch 1 (ethdev doc), and sent the idpf fix separately, as
  asked in review.
* Patch 2: dropped igc, which has at most 4 queues, from the commit
  message and Fixes; listed idpf in the comment.
* Patch 3: use i40e as the example instead of ice, add Fixes and
  Cc stable.
* Patch 3: document in the commit message and in testpmd_funcs.rst
  that a burst of at least 8 is needed on Intel AVX Rx paths, that
  with several PTP packets per burst the per-port Rx timestamp may
  belong to another packet or be valid for only one, and that
  "set burst 1" keeps the previous behaviour on scalar Rx paths.

v2:
* Added the index fix, as suggested in the v1 review.
* Print the raw mbuf timestamp next to the register value instead of
  converting it, as its unit is device specific (no rte_time.h).
* Fixed the timesync index comment (Rx queue id for ice).

Soumyadeep Hore (3):
  ethdev: document Rx timestamp read index
  app/testpmd: fix Rx timestamp index in ieee1588 mode
  app/testpmd: support vector Rx in ieee1588 mode

 app/test-pmd/ieee1588fwd.c                  | 54 +++++++++++++++------
 doc/guides/testpmd_app_ug/testpmd_funcs.rst |  6 +++
 lib/ethdev/rte_ethdev.h                     |  6 ++-
 3 files changed, 49 insertions(+), 17 deletions(-)

-- 
2.43.0


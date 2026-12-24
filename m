Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FA4606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U6Ym93fJ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E73E4029E;
	Thu, 24 Dec 2026 08:17:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 183BB4026F
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:17:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096641; x=1829632641;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SJYvP7lva3l18x+LQHuVDNh/3cg28mMHQeANVjwiWdw=;
 b=U6Ym93fJMHGLG2wyEeQhVIAqEQsmOE99BXLWGvB+82/pttff0S9y5T4B
 zjN1x/kViROaodcQTcEvXMIqLfYCeWi/RGn2CAYgdiVdBrDkyjw6cIAh1
 ZEp8+xmH9NeA6mOhJeTEkuZvftNvdZt6Ic4yR5DfrbZi8i7QnMlZVkgTc
 OINVOaf4VQQtUM0MYgzY8ith/KksHCCAkkQS4xfDpmDUmiGwsqO1WjoBZ
 H8C363u2f42VG3UQN03iGSYpdtFDaB34XfJWAwuO955JadW5/uPfwpYVl
 oVEMbIkWh816rMoUnkZFG3XNg9OcjnQqBvq4BUrslKHrbYi1qqaSCR0yB g==;
X-CSE-ConnectionGUID: PyNVPBXhSRefCGBqrmC2Ug==
X-CSE-MsgGUID: arLWbgU4RheUOfSXYSflxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7227174"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7227174"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:17:19 -0800
X-CSE-ConnectionGUID: 9NcS+yLQQ4eFCllBqqZqdg==
X-CSE-MsgGUID: Q3wfCG4jTeulX4tVOmiKDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19626883"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 23:17:18 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v3 0/3] app/testpmd: ieee1588 mode fixes
Date: Thu, 24 Dec 2026 12:47:08 +0530
Message-ID: <cover.1797930484.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8e36ef15650943d68b65e282cbdfe2bb2b1aacbb.1797358328.git.soumyadeep.hore@intel.com>
References: <8e36ef15650943d68b65e282cbdfe2bb2b1aacbb.1797358328.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
only logs it, and the others ignore it. idpf uses it as a queue id but
did not set it; that is fixed by the idpf patch sent separately, which
should be applied before patch 2:
  net/idpf: fix Rx timestamp queue of PTP packets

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


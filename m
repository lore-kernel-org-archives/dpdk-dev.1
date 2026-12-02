Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8473606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R31Tct+Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 75CC3402DD;
	Wed,  2 Dec 2026 13:57:57 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 1605C402D9
 for <dev@dpdk.org>; Wed,  2 Dec 2026 13:57:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216277; x=1827752277;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2hdU3gw89EkV8SjbCdth7ZmgTxob3VjJTTvIsFS8AOQ=;
 b=R31Tct+QtPa+JPmHetIFS7s8/PK3xK9zhZSD+BSXJCdLsbDAHVD0G5yw
 JEcufaNAh3eWjbnN4o/7QlMtEvras9nmYTI80AzBR4Rr1x+ymhOGvZxvi
 Pc5i1F0m4LfSzdJLRarPrpk6N+jhObJaFs3xZhrjh9tsQ0XGDydsny2h5
 +1+YGPeH8Acnl/mcXcocF8V0Yj7J4p5VDWiJCTP0y0VGi8h8y8R4Lhol9
 pFMcUg3gyHVT2bVtb4wp+up17X3Ih7V5YRy/qmLC5ni/WYIHQehJE+GK9
 Rq3sXMygvzRjanEALMwfYQgyCinigDChDltlWJfWiwWpuIBCl0zpl3pmx g==;
X-CSE-ConnectionGUID: 9IX7pX7/QdGqDYKj+g4yLQ==
X-CSE-MsgGUID: T6ESD8FoT+6cEaYJo2vmsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052779"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052779"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:57:49 -0800
X-CSE-ConnectionGUID: hveMD4xMTPqLed39Xuddrw==
X-CSE-MsgGUID: H3OG4GW8Sjm2yotyOPunbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15169968"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:57:46 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 vladimir.medvedkin@intel.com
Subject: [PATCH v1 0/6] net/iavf: support Earliest TxTime First offload
Date: Wed,  2 Dec 2026 18:27:33 +0530
Message-ID: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Earliest TxTime First (ETF) offload, also known as
Tx packet pacing or send-on-timestamp, to the iavf driver on E830.

The first three patches take the virtchnl and register definitions from
the shared base code used by the Linux iavf driver. The VF requests the
VIRTCHNL_VF_OFFLOAD_TXTIME capability with VIRTCHNL_OP_GET_VF_CAPS2 and
passes a timestamp ring per Tx queue to the PF, which configures the Tx
time queue context. The launch time handling follows the fixed E830 PF
support: full PHC timestamp encoding rounded to 128 ns, a 30 ms horizon
and immediate send of unscheduled packets. As a device clock read is a
request to the PF, the Tx path estimates the clock with the TSC.

The offload needs a PF driver that supports Tx time for VFs.

Tested on an E830 100G VF, with a receiver timestamping every packet
in hardware:
- packets 10 us apart: 98.6% of the gaps within +-256 ns, 73 ns launch
  jitter
- 8 Tx queues, bursts of 8 packets 128 ns apart: 100% within +-256 ns,
  47 ns launch jitter

Known issue: the Linux ice PF driver does not disable the Tx time queue
of a VF when the VF stops its queues. Packets still pending then leave
the Tx time engine stuck until a core reset. This is being fixed in the
PF driver.

Paul Greenwalt (3):
  net/iavf/base: add VF Earliest TxTime First offload support
  net/iavf/base: add VF Earliest TxTime First offload flag
  net/iavf/base: add VF Earliest TxTime First offload register

Soumyadeep Hore (3):
  net/intel/common: add Tx time queue field for iavf
  net/iavf: support Earliest TxTime First offload
  doc: add iavf Earliest TxTime First offload

 doc/guides/nics/intel_vf.rst                |  35 ++++
 doc/guides/rel_notes/release_27_03.rst      |   6 +
 drivers/net/intel/common/tx.h               |   1 +
 drivers/net/intel/iavf/base/iavf_register.h |   1 +
 drivers/net/intel/iavf/base/iavf_type.h     |   5 +
 drivers/net/intel/iavf/base/virtchnl.h      |  60 ++++++-
 drivers/net/intel/iavf/iavf.h               |  43 +++++
 drivers/net/intel/iavf/iavf_ethdev.c        | 181 ++++++++++++++++++++
 drivers/net/intel/iavf/iavf_rxtx.c          | 145 +++++++++++++++-
 drivers/net/intel/iavf/iavf_rxtx.h          |  23 +++
 drivers/net/intel/iavf/iavf_vchnl.c         |  65 +++++++
 11 files changed, 561 insertions(+), 4 deletions(-)


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.43.0


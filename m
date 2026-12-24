Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B77E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J2hBCpHk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 203544026F;
	Thu, 24 Dec 2026 08:13:28 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 87F5840236
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:13:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096407; x=1829632407;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=X4qxTIqylIIg4Yl6lvw8pXuKXIHMfSFcH8/NFS56eMc=;
 b=J2hBCpHkhN8UaJwDPAuYTkeKMUy6LsoFOzQHgr/PJ+BVl5fzUGk610lZ
 kgoyRH7xFisuvDOblrXfaa4A74pBQz9DcmPKtGEl2Tze88O0Z4b/ZqnGT
 Ee6NHYED5zG47Y5pPEPN/Elf7CkV7ESke25BbYkzbHDMf8MsVvFG2mx9K
 VwsQdn94DPRWEvdJYhsGGobawzB6j/V5RmFlt7pGHtGU8pLqfXzks2FG8
 RTJ/2bk7xj5AxeZxAF0tUCUAx//4dpXyoVvbxM5NXiHHWsNJPbhS7sEwU
 p+1266eDOZZgvS0+zGjgAqKcjeWYW6LDxT1ImeDEhmsP1KBeDmF/Q6yuf w==;
X-CSE-ConnectionGUID: w2bbLc9cS0awe7qG4svrhA==
X-CSE-MsgGUID: 4xOv6F8RTZSj1K7hatxygg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7236082"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7236082"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:13:24 -0800
X-CSE-ConnectionGUID: sOyML62PRX+skqh/9ag1Rw==
X-CSE-MsgGUID: yUr69L7HRuexoaHRuo/rjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19244234"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 23:13:22 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	vladimir.medvedkin@intel.com
Subject: [PATCH v4 0/6] net/iavf: support Earliest TxTime First offload
Date: Thu, 24 Dec 2026 12:43:10 +0530
Message-ID: <20261224071316.3715691-1-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
References: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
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
of a VF when the VF queue is disabled. A VF that stops with packets
still scheduled, or that is killed, leaves the Tx time engine stuck
until a core reset. This has to be fixed in the PF driver.

v4:
- retry a missed clock refresh after 200 ms instead of 1 s, so the
  estimate does not expire after one failed or slow read
- take the PHC lock with a trylock in the alarm refresh and skip it
  while an application reads the PHC, as the alarm runs in the interrupt
  thread that delivers the reply

v3:
- fix the clang build: store the GET_VF_CAPS2 request in a u32 buffer,
  as a struct ending in a flexible array cannot be followed by another
  member (-Wgnu-variable-sized-type-not-at-end)

v2:
- drop the teardown reconfigure without the Tx time flag and the
  stop_txtime state, the PF disables a VF queue the same way in that
  path, so it has to be fixed on the PF side
- replace the fixed 68 ms busy wait on stop by a sleep until the latest
  scheduled launch time, bounded by the timestamp window, on port and
  queue stop, and skip it during reset recovery
- clear the extended capabilities before negotiating them
- refresh the clock estimate under phc_sync_lock only while Tx time
  queues are started, once per period even on failure, and skip reads
  with a round trip longer than 4 ms
- check the capability before allocating, use one error label
- name the cases of the launch time encoding, drop the redundant
  dynamic flag test
- use a wrapper struct for the GET_VF_CAPS2 request
- explain the encoding, timestamp 0, rounding and the ring length in
  the commit message

Paul Greenwalt (3):
  net/iavf/base: add VF Earliest TxTime First offload support
  net/iavf/base: add VF Earliest TxTime First offload flag
  net/iavf/base: add VF Earliest TxTime First offload register

Soumyadeep Hore (3):
  net/intel/common: add Tx time queue field for iavf
  net/iavf: support Earliest TxTime First offload
  doc: add iavf Earliest TxTime First offload

 doc/guides/nics/intel_vf.rst                |  37 ++++
 doc/guides/rel_notes/release_27_03.rst      |   6 +
 drivers/net/intel/common/tx.h               |   1 +
 drivers/net/intel/iavf/base/iavf_register.h |   1 +
 drivers/net/intel/iavf/base/iavf_type.h     |   5 +
 drivers/net/intel/iavf/base/virtchnl.h      |  60 ++++++-
 drivers/net/intel/iavf/iavf.h               |  51 ++++++
 drivers/net/intel/iavf/iavf_ethdev.c        | 174 ++++++++++++++++++
 drivers/net/intel/iavf/iavf_rxtx.c          | 189 +++++++++++++++++++-
 drivers/net/intel/iavf/iavf_rxtx.h          |  29 +++
 drivers/net/intel/iavf/iavf_vchnl.c         | 108 ++++++++++-
 11 files changed, 652 insertions(+), 9 deletions(-)


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.43.0


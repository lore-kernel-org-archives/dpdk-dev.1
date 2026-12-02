Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31BE606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AxkOT/Nj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 18E43402ED;
	Wed,  2 Dec 2026 13:57:01 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id A21F3402D5;
 Wed,  2 Dec 2026 13:56:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216221; x=1827752221;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=npCwTXXp+/DAhXivprJmy++jdF+2OmJ7prhJdzZP9Qs=;
 b=AxkOT/NjXBcntUJF3C/Q1GKB6E3iLun9KKoRu7levqDa30V81bEjaeKg
 N68iw+CtCYN0MyPPZOEQBbQIMEN5FFmgOteyRer4MXPovYIGmaInUSSS2
 Zpgwl74ylG9N8bDkbT6/swYTdICOHCJsUuVuaUcv91qt0ZneM7Rrt9wr1
 CJdI5IheEjYcx3fV+Z8/g+14224JUDHv4KMf59VpIuTKu1hcyB1hnKF2J
 00ZZY8GcG+Y43EABpw5DPTt3EdBk1BmpCgCxmDdGSclmzsM8lM0NvHyUp
 ngxXOww+dk1LpOZn7KZ8XDIc98smv7SQ8B6LnNDtDfibx7S6Trs57LhB0 w==;
X-CSE-ConnectionGUID: dloyDwPOSmCQuQKeGWoUJQ==
X-CSE-MsgGUID: hD33bLETQeOq72zWikk1Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105035"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5105035"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:56:58 -0800
X-CSE-ConnectionGUID: 60OjjjYvSSiz4ueJwM2mTw==
X-CSE-MsgGUID: 7c9U+mZ2TfCLAKyr3o1Dhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13747938"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 04:56:55 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: [PATCH v1 0/4] net/ice: fix Tx time on E830
Date: Wed,  2 Dec 2026 18:26:19 +0530
Message-ID: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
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

This series fixes the Tx time (send-on-timestamp) support of E830
added in 25.07, found while measuring the pacing precision on an
E830 100G port with a receiver timestamping every packet in hardware.

1. Stopping a Tx time queue while packets wait for their launch time
   leaves the device Tx time engine stuck until a core reset, so Tx
   time stays broken after quitting testpmd during txonly forwarding.
   The queue is now drained before it is disabled.

2. The hardware compares a 19-bit timestamp, the half window ahead of
   the current time is the future. A launch time further ahead, or a
   packet without a launch time, was sent at a wrong time. Launch times
   are now limited to 30 ms ahead and unscheduled packets are sent
   immediately.

3. The launch timestamp was encoded from the nanoseconds within the
   second, while the hardware compares the full PHC time, so packets
   left up to milliseconds away from their launch time.

4. The launch time is rounded, not truncated, to the 128 ns resolution.

With these fixes, packets sent 10 us apart arrive with 99.2-99.8% of
the gaps within +-256 ns and a launch jitter of about 60 ns.

Soumyadeep Hore (4):
  net/ice: fix Tx time queue stop with pending packets
  net/ice: limit Tx time launch to hardware horizon
  net/ice: fix Tx time launch timestamp encoding
  net/ice: round Tx time launch to timestamp resolution

 doc/guides/nics/ice.rst          |  6 ++++
 drivers/net/intel/ice/ice_rxtx.c | 61 +++++++++++++++++++++++++++++---
 drivers/net/intel/ice/ice_rxtx.h |  7 ++++
 3 files changed, 69 insertions(+), 5 deletions(-)


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.43.0


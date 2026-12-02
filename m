Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B23606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hu8f3Xzf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A0D1D402E1;
	Wed,  2 Dec 2026 13:58:37 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by mails.dpdk.org (Postfix) with ESMTPS id AA26D40609
 for <dev@dpdk.org>; Wed,  2 Dec 2026 13:58:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216317; x=1827752317;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=kugWoj3LZ31cNzav8dwc4Npss7y3hSZ0en5xDu9Ia7Y=;
 b=Hu8f3Xzfdv2rvXbbQbvjtDbXgRG/4RwRTfRBTBM9A83GoX77YH39XOHU
 308thDhDmZl9JOC3Pj82rsnF7dic84083AOloyoLFlOCnu+LnjnpqN5on
 HPLjtGF3P8WpyVgNBkoompEPZOvT/eDVSWdFLfcc8y72Xp+l5bjwpryqC
 ETs64AOt6emvI4wRyUw5ZEXVHjcXI5NZZc7FE5gLu0iqu0I1rLhwvX1Mv
 09Rw54ZyFxMbSWdCCi9Fr515GfDRqf+qzM8YvJ9jsN+gqHoMnhLlIcpiR
 2wtqDGjFrPwCbHj7lTLuJQj/PypcCaQ7p8mBiDnLzyVMmaeYyEmFvAWdh Q==;
X-CSE-ConnectionGUID: kgGKQ4UkQPWP24Y33yV1nw==
X-CSE-MsgGUID: P/veg5IfQFOSL/kTRCLPWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5103304"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5103304"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:58:35 -0800
X-CSE-ConnectionGUID: GHDgmyBlSNC8Y9WOqu6KSw==
X-CSE-MsgGUID: uRF0Dh1GTBaCJo1E0B4/ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13815998"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 04:58:33 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 thomas@monjalon.net
Subject: [RFC PATCH v1 0/2] examples/txpp: add Tx packet pacing precision
 tester
Date: Wed,  2 Dec 2026 18:28:27 +0530
Message-ID: <20261202125829.3662865-1-soumyadeep.hore@intel.com>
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

This RFC adds a sample application to measure how precisely a NIC sends
packets at their launch time with the send-on-timestamp offload
(RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP).

It paces packets evenly or in groups of closely spaced packets, on one
or several Tx queues. The receiver is either a second port of the same
host, checking the hardware Rx timestamp of every packet, or another
host, for example capturing with tcpdump and hardware timestamps.

Sent as RFC to agree on the scope of the example, in particular the
Tx-only mode for a remote receiver and the number of options.

Measured on E830 100G, PF and VF, with a remote receiver:
- one queue, packets 10 us apart: 99.2-99.8% within +-256 ns
- one queue, packets 1 us apart: 93-94% within +-256 ns (PF)
- 8 queues, bursts of 8 packets 128 ns apart: 100% within +-256 ns,
  about 48 ns launch jitter
A Tx queue fetches a packet only when its launch time expires, so
packets of one queue closer than about 0.8 us leave together, which
the multiple queue option shows.

Soumyadeep Hore (2):
  examples/txpp: add Tx packet pacing precision tester
  doc: add Tx packet pacing sample app guide

 MAINTAINERS                            |   5 +
 doc/guides/rel_notes/release_27_03.rst |   5 +
 doc/guides/sample_app_ug/index.rst     |   1 +
 doc/guides/sample_app_ug/txpp.rst      | 162 +++++
 examples/meson.build                   |   1 +
 examples/txpp/main.c                   | 800 +++++++++++++++++++++++++
 examples/txpp/meson.build              |  16 +
 7 files changed, 990 insertions(+)
 create mode 100644 doc/guides/sample_app_ug/txpp.rst
 create mode 100644 examples/txpp/main.c
 create mode 100644 examples/txpp/meson.build


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.43.0


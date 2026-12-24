Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0179606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UslwS/5D
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 303C0402DC;
	Thu, 24 Dec 2026 08:14:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id D212040285
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:14:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096466; x=1829632466;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=p14KnLGx9Fsz+ijHzh1x74kPhrydIQhRPDxQt2hmrTI=;
 b=UslwS/5D8qWwK5RG87L+h44k2XmSMaVou5IZ5ddLk+PiuwiQq2evpflX
 OW8lvLoloSo4hNv6yRGjkf/iwIdHmjV8xlQPGtIVl57epOx8zoqMZLUKT
 aol9NjKipkItfISj8Wp4mOHeUFcvg6mqW97lhhRTuQF60sUxrm8r36GUq
 oHTfXCkseCVDJM/eaX9NJHc7LMjq5XRjtJZe4DMvMzcEWPMBvcruH1k53
 SG2TupZylasA1rWdetdVs0HHaOyb0MoCTWQMqbNcAdQK1sfbyEMFV6dqk
 4Bjeq4PT2Y9CiC5Aox6DIx5Su3HUjJf5JZsTf83YkPZmr7ryxqaTvt392 A==;
X-CSE-ConnectionGUID: 78bgK7pLRO+blwAohrTeiw==
X-CSE-MsgGUID: c08e4uTrTCa6c4Jx/bBFRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7236096"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7236096"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:13:36 -0800
X-CSE-ConnectionGUID: yRvpR5RFQKaYDwnqV+gPyQ==
X-CSE-MsgGUID: beB3f5jPT9GxhFtODfhIOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19244254"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 23:13:34 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	vladimir.medvedkin@intel.com
Subject: [PATCH v4 6/6] doc: add iavf Earliest TxTime First offload
Date: Thu, 24 Dec 2026 12:43:16 +0530
Message-ID: <20261224071316.3715691-7-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224071316.3715691-1-soumyadeep.hore@intel.com>
References: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
 <20261224071316.3715691-1-soumyadeep.hore@intel.com>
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

Document the Earliest TxTime First (ETF) offload, also known as Tx packet
pacing, in the Intel VF guide and add a release note entry.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 doc/guides/nics/intel_vf.rst           | 37 ++++++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |  6 +++++
 2 files changed, 43 insertions(+)

diff --git a/doc/guides/nics/intel_vf.rst b/doc/guides/nics/intel_vf.rst
index 51e1f49607..86ba955198 100644
--- a/doc/guides/nics/intel_vf.rst
+++ b/doc/guides/nics/intel_vf.rst
@@ -681,6 +681,43 @@ Inline IPsec Support
     documentation.
 
 
+Tx Packet Pacing
+----------------
+
+Earliest TxTime First (ETF), also known as Tx packet pacing, allows the
+application to request a per-packet transmit time, with hardware enforcing
+the scheduled transmit time. This feature is currently supported only on
+E830 adapters, and the PF must advertise the ``VIRTCHNL_VF_OFFLOAD_TXTIME``
+capability.
+
+The offload is enabled per Tx queue through the
+``RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP`` offload flag. When enabled, a
+timestamp ring is allocated alongside the Tx descriptor ring, and the
+per-packet transmit time is taken from the dynamic mbuf Tx timestamp field
+(registered with ``rte_mbuf_dyn_tx_timestamp_register()``). The DPDK library
+must be built with PTP support enabled.
+
+For example, to deliver timestamps internally in ``testpmd`` the initial
+time is fetched using ``rte_eth_read_clock()`` and the ``set txtimes``
+command provides the inter-burst and intra-burst time intervals in
+nanoseconds::
+
+    dpdk-testpmd -a 0000:xx:xx.x -- -i --tx-offloads=0x200000
+    set fwd txonly
+    set txtimes <inter_burst>,<intra_burst>
+    start
+
+The hardware can schedule a packet at most about 33 ms ahead.
+Packets with a launch time more than 30 ms in the future
+are sent 30 ms after they are queued,
+and packets without a launch time are sent immediately.
+The VF estimates the device time from the last PHC read,
+so applications should read the clock with ``rte_eth_read_clock()``
+before scheduling packets.
+Stopping a Tx queue or the port waits until the scheduled packets are sent,
+at most about 67 ms.
+
+
 Diagnostic Utilities
 --------------------
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..d933fcea9f 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,12 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated Intel iavf driver.**
+
+  * Added Earliest TxTime First (ETF) offload, also known as Tx packet pacing,
+    advertised as ``RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP`` and available on
+    E830 adapters.
+
 
 Removed Items
 -------------
-- 
2.43.0


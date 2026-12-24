Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31056606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RdpnKeC2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 767A840414;
	Thu, 24 Dec 2026 08:17:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 55FC5402E3;
 Thu, 24 Dec 2026 08:17:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096645; x=1829632645;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oM7UUWF1+O/JmMOx9RALjS5w2cLKWNqAmHISSM+yf+c=;
 b=RdpnKeC2gZp7GBQDOEo9xBu0h9kIAIksvxFdDlxWXJiZqwKXU8VSc+Tp
 vq+w1am/BIYz/ApZehs8X5GL+llULfS9gwwn01IK3lQBKFNOU47h4UFUV
 1vyV7sVCexTMICAfLzHgPBFp66B1xefEaBA0clT/JqF4Au8tQj241GcD8
 uoNe69zLAAmDq3Ims4qKMRy0s+jxifjQ9MiOkOT/g2defmwAnrNpy6FwF
 SXwP9k0sgIeMpqNeJ5eKaKiQ0L5LLN9ksnakAGTf6qRxvlHF622ZftEWJ
 UadlJNo5Hl/hIN733MMnIwyucfL8DFwdgcn2MzXlHP0ajeAU6AW5e6FOb A==;
X-CSE-ConnectionGUID: vK6YfibhTmiy9Xt9euGN2Q==
X-CSE-MsgGUID: ZFTXlKtCQJmAjkaSiVRQKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7227181"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7227181"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:17:25 -0800
X-CSE-ConnectionGUID: bITVRuJdQ2C7YkzUTDJFeQ==
X-CSE-MsgGUID: aea8BIYZRM2L0IQssI6VIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19626914"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 23:17:23 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v3 3/3] app/testpmd: support vector Rx in ieee1588 mode
Date: Thu, 24 Dec 2026 12:47:11 +0530
Message-ID: <1d14fcab883f40e79dbd218de19775354d608718.1797930484.git.soumyadeep.hore@intel.com>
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

The ieee1588 forwarding mode received one packet per call. Vector Rx
paths process descriptors in groups and return no packet for such
small bursts. Since i40e can use its AVX Rx paths in RTE_LIBRTE_IEEE1588
builds, no PTP packet was received on i40e in this mode.

Receive bursts of the configured size and forward the packets one by
one, so that each Tx timestamp is still checked.

With several PTP packets in a burst, the Rx timestamp returned by
rte_eth_timesync_read_rx_timestamp() may belong to another packet of
the burst, or be valid for only one of them on drivers which clear it
when read. "set burst 1" keeps the previous behaviour on scalar Rx
paths; this is documented. When the Rx timestamp offload is enabled,
also print the raw per-packet mbuf timestamp. Its unit is device
specific, so it is printed as is next to the register value.

Fixes: 17bfa0a8a3ef ("net/i40e: support IEEE1588 in AVX vector Rx")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 app/test-pmd/ieee1588fwd.c                  | 53 +++++++++++++++------
 doc/guides/testpmd_app_ug/testpmd_funcs.rst |  6 +++
 2 files changed, 45 insertions(+), 14 deletions(-)

diff --git a/app/test-pmd/ieee1588fwd.c b/app/test-pmd/ieee1588fwd.c
index c0f01918ad..c16dc4e28f 100644
--- a/app/test-pmd/ieee1588fwd.c
+++ b/app/test-pmd/ieee1588fwd.c
@@ -6,9 +6,14 @@
 #include <rte_cycles.h>
 #include <rte_ethdev.h>
 #include <rte_flow.h>
+#include <rte_mbuf_dyn.h>
 
 #include "testpmd.h"
 
+/* Rx timestamp mbuf dynamic field, registered by PMDs with timestamp offload. */
+static int rx_tstamp_offset = -1;
+static uint64_t rx_tstamp_flag;
+
 /**
  * The structure of a PTP V2 packet.
  *
@@ -34,7 +39,7 @@ struct ptpv2_msg {
 /*
  * Forwarding of IEEE1588 Precise Time Protocol (PTP) packets.
  *
- * In this mode, packets are received one by one and are expected to be
+ * In this mode, packets are received in bursts and are expected to be
  * PTP V2 L2 Ethernet frames (with the specific Ethernet type "0x88F7")
  * containing PTP "sync" messages (version 2 at offset 1, and message ID
  * 0 at offset 0).
@@ -52,9 +57,17 @@ struct ptpv2_msg {
  */
 
 static void
-port_ieee1588_rx_timestamp_check(portid_t pi, uint32_t index)
+port_ieee1588_rx_timestamp_check(portid_t pi, const struct rte_mbuf *mb)
 {
 	struct timespec timestamp = {0, 0};
+	/* Register index for i40e, Rx queue id for ice, igc and idpf. */
+	uint32_t index = mb->timesync;
+
+	/* Raw per-packet value: its unit is device specific. */
+	if (rx_tstamp_offset >= 0 && (mb->ol_flags & rx_tstamp_flag) != 0)
+		printf("Port %u RX mbuf timestamp %"PRIu64"\n", pi,
+		       *RTE_MBUF_DYNFIELD(mb, rx_tstamp_offset,
+					  const rte_mbuf_timestamp_t *));
 
 	if (rte_eth_timesync_read_rx_timestamp(pi, &timestamp, index) < 0) {
 		printf("Port %u RX timestamp registers not valid\n", pi);
@@ -90,20 +103,12 @@ port_ieee1588_tx_timestamp_check(portid_t pi)
 }
 
 static bool
-ieee1588_packet_fwd(struct fwd_stream *fs)
+ieee1588_fwd_one(struct fwd_stream *fs, struct rte_mbuf *mb)
 {
-	struct rte_mbuf  *mb;
 	struct rte_ether_hdr *eth_hdr;
 	struct rte_ether_addr addr;
 	struct ptpv2_msg *ptp_hdr;
 	uint16_t eth_type;
-	uint32_t timesync_index;
-
-	/*
-	 * Receive 1 packet at a time.
-	 */
-	if (common_fwd_stream_receive(fs, &mb, 1) == 0)
-		return false;
 
 	/*
 	 * Check that the received packet is a PTP packet that was detected
@@ -169,10 +174,8 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
 		return false;
 	}
 
-	/* Register index for i40e, Rx queue id for ice, igc and idpf. */
-	timesync_index = mb->timesync;
 	/* Read and check the RX timestamp. */
-	port_ieee1588_rx_timestamp_check(fs->rx_port, timesync_index);
+	port_ieee1588_rx_timestamp_check(fs->rx_port, mb);
 
 	/* Swap dest and src mac addresses. */
 	rte_ether_addr_copy(&eth_hdr->dst_addr, &addr);
@@ -193,11 +196,33 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
 	return true;
 }
 
+static bool
+ieee1588_packet_fwd(struct fwd_stream *fs)
+{
+	struct rte_mbuf *pkts_burst[MAX_PKT_BURST];
+	uint16_t nb_rx, i;
+	bool fwd = false;
+
+	/* Vector Rx paths may return nothing for small bursts. */
+	nb_rx = common_fwd_stream_receive(fs, pkts_burst, nb_pkt_per_burst);
+
+	/* Forward one by one so that each Tx timestamp can be checked. */
+	for (i = 0; i < nb_rx; i++)
+		fwd |= ieee1588_fwd_one(fs, pkts_burst[i]);
+
+	return fwd;
+}
+
 static int
 port_ieee1588_fwd_begin(portid_t pi)
 {
 	int ret;
 
+	rx_tstamp_offset = rte_mbuf_dynfield_lookup(
+			RTE_MBUF_DYNFIELD_TIMESTAMP_NAME, NULL);
+	ret = rte_mbuf_dynflag_lookup(RTE_MBUF_DYNFLAG_RX_TIMESTAMP_NAME, NULL);
+	rx_tstamp_flag = ret >= 0 ? RTE_BIT64(ret) : 0;
+
 	ret = rte_eth_timesync_enable(pi);
 	if (ret)
 		printf("Port %u enable PTP failed, ret = %d\n", pi, ret);
diff --git a/doc/guides/testpmd_app_ug/testpmd_funcs.rst b/doc/guides/testpmd_app_ug/testpmd_funcs.rst
index 79b6b7e045..f0cc3ae7e9 100644
--- a/doc/guides/testpmd_app_ug/testpmd_funcs.rst
+++ b/doc/guides/testpmd_app_ug/testpmd_funcs.rst
@@ -375,6 +375,12 @@ The available information categories are:
 * ``icmpecho``: Receives a burst of packets, lookup for ICMP echo requests and, if any, send back ICMP echo replies.
 
 * ``ieee1588``: Demonstrate L2 IEEE1588 V2 PTP timestamping for RX and TX.
+  Packets are received in bursts of the configured size, which must be at
+  least 8 on Intel AVX vector Rx paths.
+  With several PTP packets in a burst, the per-port Rx timestamp may belong
+  to another packet of the burst, or be valid for only one of them on drivers
+  which clear it when read. Use ``set burst 1`` on a scalar Rx path to read
+  the Rx timestamp of each packet separately.
 
 * ``noisy``: Noisy neighbor simulation.
   Simulate more realistic behavior of a guest machine engaged in receiving
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18989606A32F
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kRwqg7F1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BB98840647;
	Fri, 18 Dec 2026 11:08:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 27FCC40637
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:08:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588505; x=1829124505;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qk4JmICz4MvLwEU5w9+G7DBEVVVgwxZNQxoOTmtnjSA=;
 b=kRwqg7F1EiTN3mmejWW8IMIycNDYDnb5+IlBMryJsTzXI/cdwA6m0E0I
 FQsduNMV9p8RpSy7QwOYei4skFsG9c0BUOt2Vq2rtIzNwkXAD9VLSK083
 c76g+Yvl0WPnsFAMqiElylpUR2qIuMbthi82k40RvcXAhuG0oeoh+3DXK
 6rWYBQOj2oRHrmjxncIHnS6eEEyV8VECiU19uQaSmGpgQA2Yl38yC3mvn
 AKYtRJth+e0i2rA/eCaVN/T47WKaJtJzJ4ha9qB4zKHoFFRXvstF1Sr3y
 jTq9mK51ZUkuzH88lkxDdg0OZTLb6EGXKQX+dP7u48BdIsjvSGBJ8JivT w==;
X-CSE-ConnectionGUID: cunpZkYaTVu1Gh2Rp/z7JA==
X-CSE-MsgGUID: TNX4Q4qSTuSo5yRNhY9HHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6747724"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6747724"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:08:23 -0800
X-CSE-ConnectionGUID: /rzu48cYQ+arAPwKanjyPw==
X-CSE-MsgGUID: PjtMg/y2TFKJuIvzrEUcGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18087827"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 02:08:22 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v2 2/2] app/testpmd: support vector Rx in ieee1588 mode
Date: Fri, 18 Dec 2026 15:38:15 +0530
Message-ID: <8e36ef15650943d68b65e282cbdfe2bb2b1aacbb.1797358328.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797358328.git.soumyadeep.hore@intel.com>
References: <cover.1797358328.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ieee1588 forwarding mode received one packet per call. Vector Rx
paths process descriptors in groups and return no packet for such
small bursts, so on a port using a vector Rx path with timestamp
offload (e.g. ice AVX2/AVX512) no PTP packet was received.

Receive bursts of the configured size and forward the packets one by
one, so that each Tx timestamp is still checked.

With bursts, the per-queue value returned by
rte_eth_timesync_read_rx_timestamp() may belong to a later PTP packet
of the same burst. When the Rx timestamp offload is enabled, also
print the raw per-packet mbuf timestamp. Its unit is device specific,
so it is printed as is next to the register value.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 app/test-pmd/ieee1588fwd.c | 53 ++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/app/test-pmd/ieee1588fwd.c b/app/test-pmd/ieee1588fwd.c
index bdc186c329..c148b3218d 100644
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
+	/* Register index for i40e, Rx queue id for ice and igc. */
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
 
-	/* Register index for i40e, Rx queue id for ice and igc. */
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
-- 
2.43.0


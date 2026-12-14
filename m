Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BE8606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ibSQP5bC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0301E402CB;
	Mon, 14 Dec 2026 07:51:00 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by mails.dpdk.org (Postfix) with ESMTPS id B8176400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797231059; x=1828767059;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=UynGuhf5JZHrJgFArknZNIsNid+yl39lw2e408Tcf6I=;
 b=ibSQP5bCz94onKIM4gxvgrbE1HhMEWH3f1AUMzXRtqqrGf2bUwULzWR6
 9Wc8aTU2RldW0LN9mWOv2A0fQ1810WstblKb4//DqIdJgU6ndoQnMI9zL
 4Nf5PnXbGgNOU3NPqTqRhE5o0IDYN4HtaOuOSlbiO2uN7GboMJ1e0odju
 a6mO9mReLUL5nwxbzPNZu8+y/xxqj1+7hntfDKJ0iHTA0VRY2UD6MlIDj
 pui1t2OkoN5hLnBMwaLU86A1eMoxMKF0DUZy44BGb1P4od6qhba8ImBnw
 3/k3oEPuI0nfjxxFLtNF1YDVUn4LVnnpqJ7Cfg3XNSfW3QTxLuky7HmEx A==;
X-CSE-ConnectionGUID: QsrFRyyLRBa2IGVoGaKD4Q==
X-CSE-MsgGUID: NjB17bevRTqfOuDlEBJ9UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6356893"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6356893"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:50:57 -0800
X-CSE-ConnectionGUID: 6RK1q4dqRqeHOAXGoGFDqg==
X-CSE-MsgGUID: zQ5oWgrxRbebPt4pNxKbuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16348807"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 13 Dec 2026 22:50:56 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v1] app/testpmd: support vector Rx in ieee1588 mode
Date: Mon, 14 Dec 2026 12:20:48 +0530
Message-ID: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
of the same burst. When the Rx timestamp offload is enabled, report
the per-packet mbuf timestamp instead.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 app/test-pmd/ieee1588fwd.c | 53 +++++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 15 deletions(-)

diff --git a/app/test-pmd/ieee1588fwd.c b/app/test-pmd/ieee1588fwd.c
index afea7735c7..6e09a421e2 100644
--- a/app/test-pmd/ieee1588fwd.c
+++ b/app/test-pmd/ieee1588fwd.c
@@ -6,9 +6,15 @@
 #include <rte_cycles.h>
 #include <rte_ethdev.h>
 #include <rte_flow.h>
+#include <rte_mbuf_dyn.h>
+#include <rte_time.h>
 
 #include "testpmd.h"
 
+/* Rx timestamp mbuf dynamic field, registered by PMDs with timestamp offload. */
+static int rx_tstamp_offset = -1;
+static uint64_t rx_tstamp_flag;
+
 /**
  * The structure of a PTP V2 packet.
  *
@@ -34,7 +40,7 @@ struct ptpv2_msg {
 /*
  * Forwarding of IEEE1588 Precise Time Protocol (PTP) packets.
  *
- * In this mode, packets are received one by one and are expected to be
+ * In this mode, packets are received in bursts and are expected to be
  * PTP V2 L2 Ethernet frames (with the specific Ethernet type "0x88F7")
  * containing PTP "sync" messages (version 2 at offset 1, and message ID
  * 0 at offset 0).
@@ -52,14 +58,20 @@ struct ptpv2_msg {
  */
 
 static void
-port_ieee1588_rx_timestamp_check(portid_t pi, uint32_t index)
+port_ieee1588_rx_timestamp_check(portid_t pi, const struct rte_mbuf *mb)
 {
 	struct timespec timestamp = {0, 0};
+	/* For i40e we need the timesync register index, ignored by other PMDs. */
+	uint32_t index = mb->timesync & 0x3;
 
 	if (rte_eth_timesync_read_rx_timestamp(pi, &timestamp, index) < 0) {
 		printf("Port %u RX timestamp registers not valid\n", pi);
 		return;
 	}
+	/* The per-queue value may belong to a later PTP packet of the burst. */
+	if (rx_tstamp_offset >= 0 && (mb->ol_flags & rx_tstamp_flag) != 0)
+		timestamp = rte_ns_to_timespec(*RTE_MBUF_DYNFIELD(mb,
+				rx_tstamp_offset, const rte_mbuf_timestamp_t *));
 	printf("Port %u RX timestamp value %ju s %lu ns\n",
 		pi, (uintmax_t)timestamp.tv_sec, timestamp.tv_nsec);
 }
@@ -90,20 +102,12 @@ port_ieee1588_tx_timestamp_check(portid_t pi)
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
@@ -169,11 +173,8 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
 		return false;
 	}
 
-	/* For i40e we need the timesync register index. It is ignored for the
-	 * other PMDs. */
-	timesync_index = mb->timesync & 0x3;
 	/* Read and check the RX timestamp. */
-	port_ieee1588_rx_timestamp_check(fs->rx_port, timesync_index);
+	port_ieee1588_rx_timestamp_check(fs->rx_port, mb);
 
 	/* Swap dest and src mac addresses. */
 	rte_ether_addr_copy(&eth_hdr->dst_addr, &addr);
@@ -194,11 +195,33 @@ ieee1588_packet_fwd(struct fwd_stream *fs)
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


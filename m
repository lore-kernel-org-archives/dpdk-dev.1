Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4B6606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j0Qu5k1h
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8B29A40655;
	Wed,  2 Dec 2026 13:57:05 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 4DD04402D9;
 Wed,  2 Dec 2026 13:57:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216224; x=1827752224;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AlweJRQ0AWqgsqVbCobhtJ6DCrIX0ltgPtdGnlnPLnI=;
 b=j0Qu5k1hfefdCcDzIaVwO3Hh3qFFKTxzrShNboHE7aR6WIht4us8Q2sl
 20/5LKXSEe06kFIrYicZnX4Ct62wavc7k5fIh6X6a0yu8NBTrC6+cLNUR
 TeHv7720uiwzS0YBQql6Tn6kbJTjO0RqZTaq8tZ9WIcOJhVI7J9N9KkZc
 KwrWxQ/RiAbPtz4zY3mx54AzGahaIiD0/7WSp6FdjaJ2qy/yHq7PDonMD
 LE3jP/Z9ocE12uKWs8qxXIsEsXVwEsm4kpDMtIv3o5o3cb6n10CdKxmrp
 aaSJwJktUzJtL/eBk1lpzEY6BfHwicdr7++eZ1gDgKULL/+tb++LgaZD+ g==;
X-CSE-ConnectionGUID: l13ucMjASfGw4oh0bTLp7Q==
X-CSE-MsgGUID: zrdWHWK7TISrXVaQsiMbGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105041"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5105041"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:57:03 -0800
X-CSE-ConnectionGUID: Jw9yF/KWR2SQUzqMnlqEgA==
X-CSE-MsgGUID: xlAE8nvdS1+bZbYRPrKt/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13747949"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 04:57:00 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: [PATCH v1 2/4] net/ice: limit Tx time launch to hardware horizon
Date: Wed,  2 Dec 2026 18:26:21 +0530
Message-ID: <20261202125623.3662084-3-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
References: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tx time descriptor holds the launch time in 19 bits at 128 ns
resolution, a 67 ms window of which the hardware treats the half
ahead of the current time as the future and the other half as the
past. A launch time further ahead than about 33 ms wraps to an
unrelated time, so the packet is sent at the wrong time and can block
the queue head. The queue then drains far too slowly, and stopping
the port disables the Tx time queue with packets still pending, which
leaves the Tx time engine stuck until a core reset. Applications that
schedule far ahead, like testpmd txonly with a full Tx ring, hit it.

Sample the PHC once per Tx burst and send packets scheduled beyond
30 ms at that limit. Use the reserved timestamp 0 to send packets
without a launch time or with a launch time in the past immediately,
instead of using a stale mbuf timestamp, and never use it for a
scheduled packet.

Fixes: 0b6ff09a1f19 ("net/intel: support Tx packet pacing for E830")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 doc/guides/nics/ice.rst          |  6 +++++
 drivers/net/intel/ice/ice_rxtx.c | 42 ++++++++++++++++++++++++++++----
 drivers/net/intel/ice/ice_rxtx.h |  3 +++
 3 files changed, 46 insertions(+), 5 deletions(-)

diff --git a/doc/guides/nics/ice.rst b/doc/guides/nics/ice.rst
index dab3aa53fb..993284d965 100644
--- a/doc/guides/nics/ice.rst
+++ b/doc/guides/nics/ice.rst
@@ -625,6 +625,12 @@ as to be placed in packet header.
 The timestamps should be copied to packet mbufs
 and manually adjust packet header length accordingly.
 
+The hardware can schedule a packet at most about 33 ms ahead.
+Packets with a launch time more than 30 ms in the future
+are sent 30 ms after they are queued,
+and packets without a launch time or with a launch time in the past
+are sent immediately.
+
 Generic Flow Support
 ~~~~~~~~~~~~~~~~~~~~
 
diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index cacfdbadd5..8a3c644b44 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -3105,6 +3105,23 @@ ice_get_ts_tail(struct ci_tx_queue *txq)
 	return txq->tsq->ts_tail;
 }
 
+static uint64_t
+ice_txtime_now(struct ci_tx_queue *txq)
+{
+	struct ice_hw *hw = ICE_VSI_TO_HW(txq->ice_vsi);
+	uint8_t tmr_idx = hw->func_caps.ts_func_info.tmr_index_assoc;
+	uint32_t hi, lo, lo2;
+
+	lo = ICE_READ_REG(hw, GLTSYN_TIME_L(tmr_idx));
+	hi = ICE_READ_REG(hw, GLTSYN_TIME_H(tmr_idx));
+	lo2 = ICE_READ_REG(hw, GLTSYN_TIME_L(tmr_idx));
+	if (lo2 < lo) {
+		lo = ICE_READ_REG(hw, GLTSYN_TIME_L(tmr_idx));
+		hi = ICE_READ_REG(hw, GLTSYN_TIME_H(tmr_idx));
+	}
+	return ((uint64_t)hi << 32) | lo;
+}
+
 static uint16_t
 ice_write_ts_desc(struct ci_tx_queue *txq,
 		  struct rte_mbuf *tx_pkt,
@@ -3112,9 +3129,22 @@ ice_write_ts_desc(struct ci_tx_queue *txq,
 		  uint16_t ts_id)
 {
 	uint64_t txtime = *RTE_MBUF_DYNFIELD(tx_pkt, txq->tsq->ts_offset, uint64_t *);
-	uint32_t tstamp = (uint32_t)(txtime % NS_PER_S) >> ICE_TXTIME_CTX_RESOLUTION_128NS;
+	uint32_t tstamp = 0;
 	const uint32_t desc_tx_id = (tx_id == 0) ? txq->nb_tx_desc : tx_id;
-	__le32 ts_desc = rte_cpu_to_le_32(FIELD_PREP(ICE_TXTIME_TX_DESC_IDX_M, desc_tx_id) |
+	__le32 ts_desc;
+
+	/* Timestamp 0 means not paced: send unscheduled and late packets now */
+	if ((tx_pkt->ol_flags & txq->tsq->ts_flag) && txtime > txq->tsq->now) {
+		/* Further ahead the timestamp would read as expired */
+		if (txtime > txq->tsq->now + ICE_TXTIME_HORIZON_NS)
+			txtime = txq->tsq->now + ICE_TXTIME_HORIZON_NS;
+		tstamp = (uint32_t)(txtime % NS_PER_S) >> ICE_TXTIME_CTX_RESOLUTION_128NS;
+		tstamp &= ICE_TXTIME_STAMP_M >> rte_bsf32(ICE_TXTIME_STAMP_M);
+		if (tstamp == 0)
+			tstamp = 1;
+	}
+
+	ts_desc = rte_cpu_to_le_32(FIELD_PREP(ICE_TXTIME_TX_DESC_IDX_M, desc_tx_id) |
 			FIELD_PREP(ICE_TXTIME_STAMP_M, tstamp));
 
 	txq->tsq->ice_ts_ring[ts_id].tx_desc_idx_tstamp = ts_desc;
@@ -3153,9 +3183,11 @@ ice_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 	};
 	struct ci_tx_queue *txq = (struct ci_tx_queue *)tx_queue;
 
-	if (txq->tsq != NULL && txq->tsq->ts_flag > 0)
-		return ci_xmit_pkts(txq, tx_pkts, nb_pkts, CI_TAG_IN_DATA_DESC, CI_TAG_IN_CTX_DESC,
-				get_context_desc, NULL, &ts_fns);
+	if (txq->tsq != NULL && txq->tsq->ts_flag > 0) {
+		txq->tsq->now = ice_txtime_now(txq);
+		return ci_xmit_pkts(txq, tx_pkts, nb_pkts, CI_TAG_IN_DATA_DESC,
+				CI_TAG_IN_CTX_DESC, get_context_desc, NULL, &ts_fns);
+	}
 
 	/* QinQ always places the outer tag in the ctx desc, inner in the data desc. */
 	return ci_xmit_pkts(txq, tx_pkts, nb_pkts, CI_TAG_IN_DATA_DESC, CI_TAG_IN_CTX_DESC,
diff --git a/drivers/net/intel/ice/ice_rxtx.h b/drivers/net/intel/ice/ice_rxtx.h
index 150e147df5..e4746e0193 100644
--- a/drivers/net/intel/ice/ice_rxtx.h
+++ b/drivers/net/intel/ice/ice_rxtx.h
@@ -40,6 +40,8 @@
 /* Longer than the 19-bit, 128 ns Tx time horizon (~67 ms) */
 #define ICE_TXTIME_DRAIN_TIMEOUT_US	100000
 #define ICE_TXTIME_DRAIN_POLL_US	100
+/* Furthest launch time accepted, inside the ~33.5 ms future half of the window */
+#define ICE_TXTIME_HORIZON_NS		30000000ULL
 #define ICE_REQ_DESC_MULTIPLE	32
 
 #define ICE_RX_MAX_BURST CI_RX_MAX_BURST
@@ -162,6 +164,7 @@ struct ice_txtime {
 	uint16_t ts_tail; /* current value of tail register */
 	int ts_offset; /* dynamic mbuf Tx timestamp field offset */
 	uint64_t ts_flag; /* dynamic mbuf Tx timestamp flag */
+	uint64_t now; /* PHC time sampled at the start of a Tx burst */
 	const struct rte_memzone *ts_mz;
 };
 
-- 
2.43.0


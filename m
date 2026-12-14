Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEAA606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0IxCPXj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D5554069D;
	Mon, 14 Dec 2026 07:51:02 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by mails.dpdk.org (Postfix) with ESMTPS id B40794067A
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:51:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797231061; x=1828767061;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FrdwkNlEkJYIfVbCMJubUFw+2OHh+EIVPAVYIRmO4VQ=;
 b=H0IxCPXjpgtPXcxS6i170H9hx+2hZTBYHfU9LSDFBr9N9UI2qXyWmHjg
 Iz3VMblqWYeLDnfr5YROnPAjL0fdLKgSia4Hp/fMli+QdUpXnWKRXglnR
 KMz3VZJ5X47e23oAEH5A1EhFPSrgOAfUXek/jLcb3nomIH6w+NV0Y9H1r
 PJaQ/hMU83niDLsb6LIZg1hobot6mwmQ9a/pwWmzb/UidWsF+SRYAIrVM
 nEGuAzi3RodE8fc+8rfZ8UdVaxCctsoImJNdt+nEH6lrVSvBOaB7UBxF9
 bI/FFUd0t6tXSg/ZgRUEdK46txpsuuoPl2mIl74z0QQqPmL6+MwOjO4FF g==;
X-CSE-ConnectionGUID: loWElCEGS3SaG9eTH8Zarg==
X-CSE-MsgGUID: nBYPeZnTTeO4eRFbgSW1Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6356895"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6356895"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:51:00 -0800
X-CSE-ConnectionGUID: VtA261HTREiL+ZhRuW9DRg==
X-CSE-MsgGUID: z1zZKdW9RdSb5dZQmOFDRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16348832"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 13 Dec 2026 22:50:59 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v1] net/ice: support PTP and Rx timestamp on vector path
Date: Mon, 14 Dec 2026 12:20:50 +0530
Message-ID: <20261214065050.2451716-3-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
References: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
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

Rx timestamp support was added to the AVX2 and AVX512 Rx paths, but
was disabled again because those paths did not set the IEEE1588 PTP
mbuf flags, breaking timesync applications such as ptpclient.

Add the missing support and fix the remaining issues of the vector
timestamp handling, then re-enable the Rx timestamp offload on the
AVX2 and AVX512 offload paths:

- Flag PTP packets with RTE_MBUF_F_RX_IEEE1588_PTP, and with
  RTE_MBUF_F_RX_IEEE1588_TMST when the descriptor timestamp is valid,
  and set the mbuf timesync field, as the scalar path does. The queue
  time_high used by rte_eth_timesync_read_rx_timestamp() is updated
  only for PTP packets, so it returns the PTP packet timestamp rather
  than the timestamp of the last packet in the burst.
- Set the dynamic timestamp flag in ol_flags with a 64-bit write. It
  was merged through a 32-bit SIMD lane and lost when the registered
  flag bit is 32 or higher.
- For scattered packets, convert only the EOP descriptor timestamp and
  store it on the first segment, since reassembly does not copy the
  dynamic field, and keep non-EOP descriptors out of the rollover
  tracking.
- Do the 32b to 64b conversion after the burst is trimmed for
  alignment, so that a packet not yet returned does not update the
  rollover state.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 doc/guides/nics/features/ice.ini            |  2 +-
 doc/guides/rel_notes/release_27_03.rst      |  6 ++
 drivers/net/intel/ice/ice_rxtx.c            |  8 +--
 drivers/net/intel/ice/ice_rxtx.h            |  4 ++
 drivers/net/intel/ice/ice_rxtx_vec_avx2.c   | 57 +++---------------
 drivers/net/intel/ice/ice_rxtx_vec_avx512.c | 57 +++---------------
 drivers/net/intel/ice/ice_rxtx_vec_common.h | 66 +++++++++++++++++++++
 7 files changed, 99 insertions(+), 101 deletions(-)

diff --git a/doc/guides/nics/features/ice.ini b/doc/guides/nics/features/ice.ini
index 68c7f48ff0..ebc516303b 100644
--- a/doc/guides/nics/features/ice.ini
+++ b/doc/guides/nics/features/ice.ini
@@ -37,7 +37,7 @@ VLAN offload         = Y
 QinQ offload         = P
 L3 checksum offload  = Y
 L4 checksum offload  = Y
-Timestamp offload    = P
+Timestamp offload    = Y
 Inner L3 checksum    = Y
 Inner L4 checksum    = Y
 Packet type parsing  = Y
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..a423b0a323 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,12 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated Intel ice driver.**
+
+  * Added support for the Rx hardware timestamp offload
+    (``RTE_ETH_RX_OFFLOAD_TIMESTAMP``) and IEEE1588 PTP packet marking
+    in the AVX2 and AVX512 vector Rx paths.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index 4016e5f8d4..6f19e070ee 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -3317,7 +3317,7 @@ static const struct ci_rx_path_info ice_rx_path_infos[] = {
 		.pkt_burst = ice_recv_pkts_vec_avx2_offload,
 		.info = "Offload Vector AVX2",
 		.features = {
-			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_OFFLOADS,
+			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_TS_OFFLOADS,
 			.simd_width = RTE_VECT_SIMD_256,
 			.bulk_alloc = true
 		}
@@ -3326,7 +3326,7 @@ static const struct ci_rx_path_info ice_rx_path_infos[] = {
 		.pkt_burst = ice_recv_scattered_pkts_vec_avx2_offload,
 		.info = "Offload Vector AVX2 Scattered",
 		.features = {
-			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_OFFLOADS,
+			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_TS_OFFLOADS,
 			.simd_width = RTE_VECT_SIMD_256,
 			.scattered = true,
 			.bulk_alloc = true
@@ -3356,7 +3356,7 @@ static const struct ci_rx_path_info ice_rx_path_infos[] = {
 		.pkt_burst = ice_recv_pkts_vec_avx512_offload,
 		.info = "Offload Vector AVX512",
 		.features = {
-			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_OFFLOADS,
+			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_TS_OFFLOADS,
 			.simd_width = RTE_VECT_SIMD_512,
 			.bulk_alloc = true
 		}
@@ -3365,7 +3365,7 @@ static const struct ci_rx_path_info ice_rx_path_infos[] = {
 		.pkt_burst = ice_recv_scattered_pkts_vec_avx512_offload,
 		.info = "Offload Vector AVX512 Scattered",
 		.features = {
-			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_OFFLOADS,
+			.rx_offloads = ICE_RX_VECTOR_OFFLOAD_TS_OFFLOADS,
 			.simd_width = RTE_VECT_SIMD_512,
 			.scattered = true,
 			.bulk_alloc = true
diff --git a/drivers/net/intel/ice/ice_rxtx.h b/drivers/net/intel/ice/ice_rxtx.h
index abbcee9fe0..3332053d3d 100644
--- a/drivers/net/intel/ice/ice_rxtx.h
+++ b/drivers/net/intel/ice/ice_rxtx.h
@@ -109,6 +109,10 @@
 		RTE_ETH_RX_OFFLOAD_VLAN_STRIP |	\
 		RTE_ETH_RX_OFFLOAD_VLAN_FILTER |\
 		RTE_ETH_RX_OFFLOAD_RSS_HASH)
+/* vector offload paths that also support Rx timestamp (AVX2/AVX512 only) */
+#define ICE_RX_VECTOR_OFFLOAD_TS_OFFLOADS (	\
+		ICE_RX_VECTOR_OFFLOAD_OFFLOADS |\
+		RTE_ETH_RX_OFFLOAD_TIMESTAMP)
 
 /* basic scalar path */
 #define ICE_TX_SCALAR_OFFLOADS (		\
diff --git a/drivers/net/intel/ice/ice_rxtx_vec_avx2.c b/drivers/net/intel/ice/ice_rxtx_vec_avx2.c
index d1b31bb452..1e468d819b 100644
--- a/drivers/net/intel/ice/ice_rxtx_vec_avx2.c
+++ b/drivers/net/intel/ice/ice_rxtx_vec_avx2.c
@@ -46,6 +46,9 @@ _ice_recv_raw_pkts_vec_avx2(struct ci_rx_queue *rxq, struct rte_mbuf **rx_pkts,
 	struct ci_rx_entry *sw_ring = &rxq->sw_ring[rxq->rx_tail];
 	volatile union ci_rx_flex_desc *rxdp = rxq->rx_flex_ring + rxq->rx_tail;
 	const int avx_aligned = ((rxq->rx_tail & 1) == 0);
+#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
+	const uint8_t *split_flags = split_packet;
+#endif
 
 	rte_prefetch0(rxdp);
 
@@ -559,9 +562,6 @@ _ice_recv_raw_pkts_vec_avx2(struct ci_rx_queue *rxq, struct rte_mbuf **rx_pkts,
 					*RTE_MBUF_DYNFIELD(rx_pkts[i + 7],
 						rxq->ts_offset, uint32_t *) =
 						_mm256_extract_epi32(raw_desc_bh6_7, 7);
-
-					mbuf_flags = _mm256_or_si256(mbuf_flags,
-						_mm256_set1_epi32((int)rxq->ts_flag));
 				} /* if() on Rx timestamp parsing */
 			} /* if() on RSS hash or Rx timestamp parsing */
 #endif
@@ -698,51 +698,6 @@ _ice_recv_raw_pkts_vec_avx2(struct ci_rx_queue *rxq, struct rte_mbuf **rx_pkts,
 			break;
 	}
 
-#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
-	/**
-	 * Convert the stashed 32b Rx timestamps to 64b for the packets that
-	 * were actually received, tracking the register rollover. This mirrors
-	 * the scalar Rx path and is only done over valid (received) packets, so
-	 * timestamps of non-DD descriptors never corrupt the rollover state.
-	 */
-	if (offload && received > 0 &&
-			(rxq->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)) {
-		struct ice_vsi *vsi = rxq->ice_vsi;
-		struct ice_hw *hw = ICE_VSI_TO_HW(vsi);
-		struct ice_adapter *ad = vsi->adapter;
-		uint64_t ts_ns;
-		bool is_tsinit = false;
-		uint64_t sw_cur_time =
-			rte_get_timer_cycles() / (rte_get_timer_hz() / 1000);
-
-		if (unlikely(sw_cur_time - rxq->hw_time_update > 4))
-			is_tsinit = true;
-
-		for (uint16_t k = 0; k < received; k++) {
-			uint32_t ts_high = *RTE_MBUF_DYNFIELD(rx_pkts[k],
-					rxq->ts_offset, uint32_t *);
-
-			rxq->time_high = ts_high;
-			if (unlikely(is_tsinit)) {
-				ts_ns = ice_tstamp_convert_32b_64b(hw, ad, 1,
-								   ts_high);
-				rxq->hw_time_low = (uint32_t)ts_ns;
-				rxq->hw_time_high = (uint32_t)(ts_ns >> 32);
-				is_tsinit = false;
-			} else {
-				if (ts_high < rxq->hw_time_low)
-					rxq->hw_time_high += 1;
-				ts_ns = (uint64_t)rxq->hw_time_high << 32 | ts_high;
-				rxq->hw_time_low = ts_high;
-			}
-			*RTE_MBUF_DYNFIELD(rx_pkts[k], rxq->ts_offset,
-					   rte_mbuf_timestamp_t *) = ts_ns;
-		}
-		rxq->hw_time_update = rte_get_timer_cycles() /
-				      (rte_get_timer_hz() / 1000);
-	}
-#endif
-
 	/* update tail pointers */
 	rxq->rx_tail += received;
 	rxq->rx_tail &= (rxq->nb_rx_desc - 1);
@@ -751,6 +706,12 @@ _ice_recv_raw_pkts_vec_avx2(struct ci_rx_queue *rxq, struct rte_mbuf **rx_pkts,
 		received--;
 	}
 	rxq->rxrearm_nb += received;
+
+#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
+	if (offload && received > 0 &&
+			(rxq->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP))
+		ice_rx_vec_ts_finalize(rxq, rx_pkts, received, split_flags);
+#endif
 	return received;
 }
 
diff --git a/drivers/net/intel/ice/ice_rxtx_vec_avx512.c b/drivers/net/intel/ice/ice_rxtx_vec_avx512.c
index 81eaa47842..ef189803d6 100644
--- a/drivers/net/intel/ice/ice_rxtx_vec_avx512.c
+++ b/drivers/net/intel/ice/ice_rxtx_vec_avx512.c
@@ -47,6 +47,9 @@ _ice_recv_raw_pkts_vec_avx512(struct ci_rx_queue *rxq,
 			0, rxq->mbuf_initializer);
 	struct ci_rx_entry *sw_ring = &rxq->sw_ring[rxq->rx_tail];
 	volatile union ci_rx_flex_desc *rxdp = rxq->rx_flex_ring + rxq->rx_tail;
+#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
+	const uint8_t *split_flags = split_packet;
+#endif
 
 	rte_prefetch0(rxdp);
 
@@ -581,9 +584,6 @@ _ice_recv_raw_pkts_vec_avx512(struct ci_rx_queue *rxq,
 					*RTE_MBUF_DYNFIELD(rx_pkts[i + 7],
 						rxq->ts_offset, uint32_t *) =
 						_mm256_extract_epi32(raw_desc_bh6_7, 7);
-
-					mbuf_flags = _mm256_or_si256(mbuf_flags,
-						_mm256_set1_epi32((int)rxq->ts_flag));
 				} /* if() on Rx timestamp parsing */
 			} /* if() on RSS hash or Rx timestamp parsing */
 #endif
@@ -724,51 +724,6 @@ _ice_recv_raw_pkts_vec_avx512(struct ci_rx_queue *rxq,
 			break;
 	}
 
-#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
-	/**
-	 * Convert the stashed 32b Rx timestamps to 64b for the packets that
-	 * were actually received, tracking the register rollover. This mirrors
-	 * the scalar Rx path and is only done over valid (received) packets, so
-	 * timestamps of non-DD descriptors never corrupt the rollover state.
-	 */
-	if (do_offload && received > 0 &&
-			(rxq->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)) {
-		struct ice_vsi *vsi = rxq->ice_vsi;
-		struct ice_hw *hw = ICE_VSI_TO_HW(vsi);
-		struct ice_adapter *ad = vsi->adapter;
-		uint64_t ts_ns;
-		bool is_tsinit = false;
-		uint64_t sw_cur_time =
-			rte_get_timer_cycles() / (rte_get_timer_hz() / 1000);
-
-		if (unlikely(sw_cur_time - rxq->hw_time_update > 4))
-			is_tsinit = true;
-
-		for (uint16_t k = 0; k < received; k++) {
-			uint32_t ts_high = *RTE_MBUF_DYNFIELD(rx_pkts[k],
-					rxq->ts_offset, uint32_t *);
-
-			rxq->time_high = ts_high;
-			if (unlikely(is_tsinit)) {
-				ts_ns = ice_tstamp_convert_32b_64b(hw, ad, 1,
-								   ts_high);
-				rxq->hw_time_low = (uint32_t)ts_ns;
-				rxq->hw_time_high = (uint32_t)(ts_ns >> 32);
-				is_tsinit = false;
-			} else {
-				if (ts_high < rxq->hw_time_low)
-					rxq->hw_time_high += 1;
-				ts_ns = (uint64_t)rxq->hw_time_high << 32 | ts_high;
-				rxq->hw_time_low = ts_high;
-			}
-			*RTE_MBUF_DYNFIELD(rx_pkts[k], rxq->ts_offset,
-					   rte_mbuf_timestamp_t *) = ts_ns;
-		}
-		rxq->hw_time_update = rte_get_timer_cycles() /
-				      (rte_get_timer_hz() / 1000);
-	}
-#endif
-
 	/* update tail pointers */
 	rxq->rx_tail += received;
 	rxq->rx_tail &= (rxq->nb_rx_desc - 1);
@@ -777,6 +732,12 @@ _ice_recv_raw_pkts_vec_avx512(struct ci_rx_queue *rxq,
 		received--;
 	}
 	rxq->rxrearm_nb += received;
+
+#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
+	if (do_offload && received > 0 &&
+			(rxq->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP))
+		ice_rx_vec_ts_finalize(rxq, rx_pkts, received, split_flags);
+#endif
 	return received;
 }
 
diff --git a/drivers/net/intel/ice/ice_rxtx_vec_common.h b/drivers/net/intel/ice/ice_rxtx_vec_common.h
index d5ef213e08..96b9ecf5fc 100644
--- a/drivers/net/intel/ice/ice_rxtx_vec_common.h
+++ b/drivers/net/intel/ice/ice_rxtx_vec_common.h
@@ -5,9 +5,75 @@
 #ifndef _ICE_RXTX_VEC_COMMON_H_
 #define _ICE_RXTX_VEC_COMMON_H_
 
+#include <rte_cycles.h>
+#include <rte_mbuf_dyn.h>
+
 #include "../common/rx.h"
 #include "ice_rxtx.h"
 
+#ifndef RTE_NET_INTEL_USE_16BYTE_DESC
+/*
+ * Extend the 32b Rx timestamps stashed in the mbuf dynfield by the vector
+ * loop to 64b, set the timestamp flag and mark PTP packets. Only EOP
+ * descriptors carry the timestamp; it is stored on the packet's first segment.
+ */
+static inline void
+ice_rx_vec_ts_finalize(struct ci_rx_queue *rxq, struct rte_mbuf **rx_pkts,
+		       uint16_t nb_bufs, const uint8_t *split_flags)
+{
+	struct ice_vsi *vsi = rxq->ice_vsi;
+	struct ice_adapter *ad = vsi->adapter;
+	struct ice_hw *hw = ICE_VSI_TO_HW(vsi);
+	/* called after rx_tail moved past the nb_bufs descriptors handled here */
+	volatile union ci_rx_flex_desc *rxdp = rxq->rx_flex_ring +
+		((rxq->rx_tail - nb_bufs) & (rxq->nb_rx_desc - 1));
+	const uint64_t ms_hz = rte_get_timer_hz() / 1000;
+	bool is_tsinit = rte_get_timer_cycles() / ms_hz - rxq->hw_time_update > 4;
+	/* first segment of a packet that started in a previous burst */
+	struct rte_mbuf *head = split_flags != NULL ? rxq->pkt_first_seg : NULL;
+	uint16_t k;
+
+	for (k = 0; k < nb_bufs; k++) {
+		struct rte_mbuf *mb = rx_pkts[k];
+		uint32_t ts_high;
+		uint64_t ts_ns;
+
+		if (head == NULL)
+			head = mb;
+		if (split_flags != NULL && split_flags[k] != 0)
+			continue;
+
+		ts_high = *RTE_MBUF_DYNFIELD(mb, rxq->ts_offset, uint32_t *);
+		if (unlikely(is_tsinit)) {
+			ts_ns = ice_tstamp_convert_32b_64b(hw, ad, 1, ts_high);
+			rxq->hw_time_low = (uint32_t)ts_ns;
+			rxq->hw_time_high = (uint32_t)(ts_ns >> 32);
+			is_tsinit = false;
+		} else {
+			if (ts_high < rxq->hw_time_low)
+				rxq->hw_time_high += 1;
+			ts_ns = (uint64_t)rxq->hw_time_high << 32 | ts_high;
+			rxq->hw_time_low = ts_high;
+		}
+		*RTE_MBUF_DYNFIELD(head, rxq->ts_offset, rte_mbuf_timestamp_t *) = ts_ns;
+		/* reassembly copies ol_flags from the EOP segment to the head */
+		mb->ol_flags |= rxq->ts_flag;
+
+		if (ad->ptp_ena && (mb->packet_type & RTE_PTYPE_L2_MASK) ==
+				RTE_PTYPE_L2_ETHER_TIMESYNC) {
+			rxq->time_high = ts_high;
+			head->timesync = rxq->queue_id;
+			mb->timesync = rxq->queue_id;
+			mb->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+			if (rxdp[k].wb.time_stamp_low & ICE_RX_FLEX_DESC_TS_L_VALID_M)
+				mb->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+		}
+		head = NULL;
+	}
+	rxq->hw_time_update = rte_get_timer_cycles() / ms_hz;
+}
+#endif
+
 static inline int
 ice_tx_desc_done(struct ci_tx_queue *txq, uint16_t idx)
 {
-- 
2.43.0


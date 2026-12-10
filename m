Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E063D606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=g+xhc84O
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 90E0D42DB0;
	Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 9099740E4C;
 Thu, 10 Dec 2026 13:29:54 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 6F54E60000AB;
 Thu, 10 Dec 2026 13:29:54 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TeeunFpVzMpz; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id C4908600009D;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com C4908600009D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905790;
 bh=vxQTro2PM5WXBwgMlV686HG2kZuWief9U1RNYZqdI7k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=g+xhc84O3KmX4orU2ZubveIvxVFikf65/CWQ1D1cffUl+DQZqCrykf1NjBRr0ebmA
 z+5RCeNz3zSwJtKHKV3Ls+IwRPHsLChYny0s3rKTNdQg1zGMrTSVoClyzB4GVF88xX
 Vqv8D4fl0I3ciE4TUGNWCxyU9i7CtAvShbSco7tZzzv+wOITYf70KJch5kofKfsnub
 pDrze1zDQmPijzoMY2C++oc0flTmA4Oz6NBzQlqJyeOg25wjYNQOql7j7/gOW4324n
 Q2GsoiUS1GLHs/V2rRGbnKMJbCM67GQqk37Mu9nqUeXvhFgNtNQHNjfdaCM2kpUsZ3
 KvlFXmY9YlYUA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 3ADA218000B6;
 Thu, 10 Dec 2026 20:29:50 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 13/60] net/dpaa2: fix VLAN metadata decoding for scattered
 packets
Date: Thu, 10 Dec 2026 17:58:54 +0530
Message-ID: <20261210122942.1609436-14-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

Add the complete bounded VLAN/QinQ decoder, including the VXLAN soft
parser case that repurposes the last VLAN offset. Retain both TCI values
and select L2 encodings without combining them in the annotation decoder.

Assemble the SG chain before reading packet data, so VLAN headers may
cross segment boundaries. Use the final helper implementation from its
first introduction; no later patch repairs or extends it.

Fixes: 2375f8792bf2 ("net/dpaa2: support VLAN TCI population from HW parser")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_parser_decode.h |  45 ++++++
 drivers/net/dpaa2/dpaa2_rxtx.c          | 185 ++++++++++++++++--------
 2 files changed, 166 insertions(+), 64 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_parser_decode.h b/drivers/net/dpaa2/dpaa2_parser_decode.h
index d55e092159..748bba86a9 100644
--- a/drivers/net/dpaa2/dpaa2_parser_decode.h
+++ b/drivers/net/dpaa2/dpaa2_parser_decode.h
@@ -153,6 +153,51 @@ union __rte_packed_begin dpaa2_sp_fafe_parse {
 	uint8_t fafe_8b;
 } __rte_packed_end;
 
+struct __rte_packed_begin dpaa2_faf_l_parse {
+	uint32_t arp_err:1;
+	uint32_t arp:1;
+	uint32_t mpls_err:1;
+	uint32_t mpls_n:1;
+	uint32_t mpls_1:1;
+	uint32_t pppoe_ppp_err:1;
+	uint32_t pppoe_ppp:1;
+	uint32_t vlan_err:1;
+
+	uint32_t gre_eth:1;
+	uint32_t vlan_n:1;
+	uint32_t vlan_1:1;
+	uint32_t llc_snap_err:1;
+	uint32_t unknown_llc_oui:1;
+	uint32_t llc_snap:1;
+	uint32_t eth_err:1;
+	uint32_t fip:1;
+
+	uint32_t fcoe:1;
+	uint32_t bpdu:1;
+	uint32_t broadcast:1;
+	uint32_t multicast:1;
+	uint32_t unicast:1;
+	uint32_t mac:1;
+	uint32_t psr_err:1;
+	uint32_t spsr_err:1;
+
+	uint32_t ike:1;
+	uint32_t eth_slow:1;
+	uint32_t vxlan_err:1;
+	uint32_t vxlan:1;
+	uint32_t ptp:1;
+	uint32_t vlan_prio:1;
+	uint32_t gtp_prim:1;
+	uint32_t i6_r_hdr2:1;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_annot_word3_parse {
+	struct dpaa2_faf_l_parse faf_l;
+	uint8_t rsv;
+	union dpaa2_sp_fafe_parse fafe;
+	rte_be16_t nxthdr;
+} __rte_packed_end;
+
 struct __rte_packed_begin dpaa2_faf_l_parse_be {
 	uint32_t ike:1;
 	uint32_t eth_slow:1;
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index df26a9ddc0..04e80c1dd4 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -30,7 +30,18 @@
 
 static inline uint32_t __rte_hot
 dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
-			struct dpaa2_annot_hdr *annotation);
+			struct dpaa2_annot_hdr *annotation, bool sp);
+
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV4 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4)
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV6 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6)
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP \
+	(DPAA2_FAST_PATH_PTYPE_ETH_IPV4 | RTE_PTYPE_L4_UDP)
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV6_UDP \
+	(DPAA2_FAST_PATH_PTYPE_ETH_IPV6 | RTE_PTYPE_L4_UDP)
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV4_TCP \
+	(DPAA2_FAST_PATH_PTYPE_ETH_IPV4 | RTE_PTYPE_L4_TCP)
+#define DPAA2_FAST_PATH_PTYPE_ETH_IPV6_TCP \
+	(DPAA2_FAST_PATH_PTYPE_ETH_IPV6 | RTE_PTYPE_L4_TCP)
 
 static void enable_tx_tstamp(struct qbman_fd *fd) __rte_unused;
 
@@ -51,6 +62,72 @@ dpaa2_timestamp_dynfield(struct rte_mbuf *mbuf)
 	DPAA2_RESET_FD_FLC(_fd);		\
 } while (0)
 
+static __rte_noinline void
+dpaa2_dev_rx_parse_vlan(struct rte_mbuf *m, uint32_t *packet_type,
+	const struct dpaa2_annot_hdr *annotation, bool qinq, bool sp)
+{
+	union {
+		uint64_t word3;
+		struct dpaa2_annot_word3_parse parse;
+	} word3_u;
+	union {
+		uint64_t word5;
+		struct dpaa2_psr_result_word5 psr_word5;
+	} word5_u;
+	struct rte_vlan_hdr vlan_buf;
+	const struct rte_vlan_hdr *vlan;
+	uint32_t vlan_offset, outer_vlan_offset;
+	rte_be16_t tci_buf;
+	const rte_be16_t *vlan_tci;
+	uint16_t outer_tci, inner_tci;
+
+	word5_u.word5 = rte_cpu_to_be_64(annotation->word5);
+	outer_vlan_offset = word5_u.psr_word5.vlan_tci_1_off;
+	vlan_tci = rte_pktmbuf_read(m, outer_vlan_offset, sizeof(tci_buf), &tci_buf);
+	if (!vlan_tci)
+		goto invalid_vlan;
+	memcpy(&outer_tci, vlan_tci, sizeof(outer_tci));
+	outer_tci = rte_be_to_cpu_16(outer_tci);
+	inner_tci = outer_tci;
+	if (qinq) {
+		word3_u.word3 = annotation->word3;
+		vlan_offset = word5_u.psr_word5.vlan_tci_n_off;
+		if (sp && word3_u.parse.faf_l.vxlan) {
+			/* The VXLAN soft parser reuses the last VLAN offset for inner MAC data. */
+			vlan_offset = outer_vlan_offset;
+			do {
+				vlan = rte_pktmbuf_read(m, vlan_offset,
+					sizeof(vlan_buf), &vlan_buf);
+				if (!vlan)
+					goto invalid_vlan;
+				inner_tci = rte_be_to_cpu_16(vlan->vlan_tci);
+				vlan_offset += sizeof(*vlan);
+			} while (vlan->eth_proto == rte_cpu_to_be_16(RTE_ETHER_TYPE_VLAN) ||
+				vlan->eth_proto == rte_cpu_to_be_16(RTE_ETHER_TYPE_QINQ));
+			if (vlan_offset == outer_vlan_offset + sizeof(*vlan))
+				goto invalid_vlan;
+		} else {
+			vlan_tci = rte_pktmbuf_read(m, vlan_offset, sizeof(tci_buf), &tci_buf);
+			if (!vlan_tci)
+				goto invalid_vlan;
+			memcpy(&inner_tci, vlan_tci, sizeof(inner_tci));
+			inner_tci = rte_be_to_cpu_16(inner_tci);
+		}
+	}
+	*packet_type &= (~RTE_PTYPE_L2_MASK);
+	*packet_type |= qinq ? RTE_PTYPE_L2_ETHER_QINQ : RTE_PTYPE_L2_ETHER_VLAN;
+	m->ol_flags |= RTE_MBUF_F_RX_VLAN;
+	if (qinq) {
+		m->vlan_tci_outer = outer_tci;
+		m->ol_flags |= RTE_MBUF_F_RX_QINQ;
+	}
+	m->vlan_tci = inner_tci;
+	return;
+
+invalid_vlan:
+	DPAA2_PMD_ERR("Invalid Rx VLAN header or parser offset");
+}
+
 static inline void
 dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 	const struct qbman_fd *fd, bool rx_rss_hash)
@@ -72,8 +149,8 @@ dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 }
 
 static inline void __rte_hot
-dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
-	void *hw_annot_addr)
+dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
+	struct rte_mbuf *m, const struct qbman_fd *fd, void *hw_annot_addr)
 {
 	uint16_t frc = DPAA2_GET_FD_FRC_PARSE_SUM(fd);
 	struct dpaa2_annot_hdr *annotation = hw_annot_addr;
@@ -160,7 +237,7 @@ dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
 			RTE_PTYPE_TUNNEL_GTPC;
 		break;
 	default:
-		m->packet_type = dpaa2_dev_rx_parse_slow(m, annotation);
+		m->packet_type = dpaa2_dev_rx_parse_slow(m, annotation, priv->sp_protocol);
 	}
 
 	if (dpaa2_enable_ts[m->port]) {
@@ -177,10 +254,9 @@ dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
 
 static inline uint32_t __rte_hot
 dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
-			struct dpaa2_annot_hdr *annotation)
+			struct dpaa2_annot_hdr *annotation, bool sp)
 {
 	uint32_t pkt_type = RTE_PTYPE_UNKNOWN;
-	uint16_t *vlan_tci;
 
 	DPAA2_PMD_DP_DEBUG("(slow parse)annotation(3)=0x%" PRIx64 "\t"
 			"(4)=0x%" PRIx64 "\t",
@@ -193,51 +269,38 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 	}
 #endif
 
-	if (BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_1_PRESENT)) {
-		vlan_tci = rte_pktmbuf_mtod_offset(mbuf, uint16_t *,
-			(VLAN_TCI_OFFSET_1(annotation->word5) >> 16));
-		mbuf->vlan_tci = rte_be_to_cpu_16(*vlan_tci);
-		mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN;
-		pkt_type |= RTE_PTYPE_L2_ETHER_VLAN;
-	} else if (BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_N_PRESENT)) {
-		vlan_tci = rte_pktmbuf_mtod_offset(mbuf, uint16_t *,
-			(VLAN_TCI_OFFSET_1(annotation->word5) >> 16));
-		mbuf->vlan_tci = rte_be_to_cpu_16(*vlan_tci);
-		mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN | RTE_MBUF_F_RX_QINQ;
-		pkt_type |= RTE_PTYPE_L2_ETHER_QINQ;
+	if (BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_1_PRESENT |
+		L2_VLAN_N_PRESENT)) {
+		dpaa2_dev_rx_parse_vlan(mbuf, &pkt_type, annotation,
+			BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_N_PRESENT), sp);
 	}
 
 	if (BIT_ISSET_AT_POS(annotation->word3, L2_ARP_PRESENT)) {
-		pkt_type |= RTE_PTYPE_L2_ETHER_ARP;
+		pkt_type = (pkt_type & ~RTE_PTYPE_L2_MASK) | RTE_PTYPE_L2_ETHER_ARP;
 		goto parse_done;
 	} else if (BIT_ISSET_AT_POS(annotation->word3, L2_ETH_MAC_PRESENT)) {
-		pkt_type |= RTE_PTYPE_L2_ETHER;
+		if (!(pkt_type & RTE_PTYPE_L2_MASK))
+			pkt_type |= RTE_PTYPE_L2_ETHER;
 	} else {
 		goto parse_done;
 	}
 
-	if (BIT_ISSET_AT_POS(annotation->word3, L2_MPLS_1_PRESENT |
-				L2_MPLS_N_PRESENT))
-		pkt_type |= RTE_PTYPE_L2_ETHER_MPLS;
+	if (BIT_ISSET_AT_POS(annotation->word3, L2_MPLS_1_PRESENT | L2_MPLS_N_PRESENT))
+		pkt_type = (pkt_type & ~RTE_PTYPE_L2_MASK) | RTE_PTYPE_L2_ETHER_MPLS;
 
-	if (BIT_ISSET_AT_POS(annotation->word4, L3_IPV4_1_PRESENT |
-			     L3_IPV4_N_PRESENT)) {
+	if (BIT_ISSET_AT_POS(annotation->word4, L3_IPV4_1_PRESENT | L3_IPV4_N_PRESENT)) {
 		pkt_type |= RTE_PTYPE_L3_IPV4;
-		if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_OPT_PRESENT |
-			L3_IP_N_OPT_PRESENT))
+		if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_OPT_PRESENT | L3_IP_N_OPT_PRESENT))
 			pkt_type |= RTE_PTYPE_L3_IPV4_EXT;
-		if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_IPSEC_ESP_PRESENT |
-					L3_PROTO_ESP_PRESENT))
+		if (BIT_ISSET_AT_POS(annotation->word4,
+			L3_PROTO_IPSEC_ESP_PRESENT | L3_PROTO_ESP_PRESENT))
 			pkt_type |= RTE_PTYPE_TUNNEL_ESP;
-
-	} else if (BIT_ISSET_AT_POS(annotation->word4, L3_IPV6_1_PRESENT |
-		  L3_IPV6_N_PRESENT)) {
+	} else if (BIT_ISSET_AT_POS(annotation->word4, L3_IPV6_1_PRESENT | L3_IPV6_N_PRESENT)) {
 		pkt_type |= RTE_PTYPE_L3_IPV6;
-		if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_OPT_PRESENT |
-		    L3_IP_N_OPT_PRESENT))
+		if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_OPT_PRESENT | L3_IP_N_OPT_PRESENT))
 			pkt_type |= RTE_PTYPE_L3_IPV6_EXT;
-		if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_IPSEC_ESP_PRESENT |
-					L3_PROTO_ESP_PRESENT))
+		if (BIT_ISSET_AT_POS(annotation->word4,
+			L3_PROTO_IPSEC_ESP_PRESENT | L3_PROTO_ESP_PRESENT))
 			pkt_type |= RTE_PTYPE_TUNNEL_ESP;
 	} else {
 		goto parse_done;
@@ -254,9 +317,7 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
 
 	if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_FIRST_FRAGMENT |
-	    L3_IP_1_MORE_FRAGMENT |
-	    L3_IP_N_FIRST_FRAGMENT |
-	    L3_IP_N_MORE_FRAGMENT)) {
+	    L3_IP_1_MORE_FRAGMENT | L3_IP_N_FIRST_FRAGMENT | L3_IP_N_MORE_FRAGMENT)) {
 		pkt_type |= RTE_PTYPE_L4_FRAG;
 		goto parse_done;
 	}
@@ -277,12 +338,13 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 }
 
 static inline uint32_t __rte_hot
-dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
+dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
+	struct rte_mbuf *mbuf, void *hw_annot_addr)
 {
 	struct dpaa2_annot_hdr *annotation = hw_annot_addr;
 
 	DPAA2_PMD_DP_DEBUG("(fast parse) Annotation = 0x%" PRIx64 "\t",
-			   annotation->word4);
+		annotation->word4);
 
 	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CE))
 		mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
@@ -302,32 +364,28 @@ dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 	}
 
 	/* Check detailed parsing requirement */
-	if (annotation->word3 & 0x7FFFFC3FFFF)
-		return dpaa2_dev_rx_parse_slow(mbuf, annotation);
+	if (unlikely(annotation->word3 & 0x7FFFFC3FFFF))
+		return dpaa2_dev_rx_parse_slow(mbuf, annotation, priv->sp_protocol);
 
 	/* Return some common types from parse processing */
 	switch (annotation->word4) {
 	case DPAA2_L3_IPv4:
-		return RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV4;
 	case DPAA2_L3_IPv6:
-		return  RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV6;
 	case DPAA2_L3_IPv4_TCP:
-		return  RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4 |
-				RTE_PTYPE_L4_TCP;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV4_TCP;
 	case DPAA2_L3_IPv4_UDP:
-		return  RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4 |
-				RTE_PTYPE_L4_UDP;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP;
 	case DPAA2_L3_IPv6_TCP:
-		return  RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6 |
-				RTE_PTYPE_L4_TCP;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV6_TCP;
 	case DPAA2_L3_IPv6_UDP:
-		return  RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6 |
-				RTE_PTYPE_L4_UDP;
+		return DPAA2_FAST_PATH_PTYPE_ETH_IPV6_UDP;
 	default:
 		break;
 	}
 
-	return dpaa2_dev_rx_parse_slow(mbuf, annotation);
+	return dpaa2_dev_rx_parse_slow(mbuf, annotation, priv->sp_protocol);
 }
 
 static inline struct rte_mbuf *__rte_hot
@@ -361,14 +419,6 @@ dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	first_seg->nb_segs = 1;
 	first_seg->next = NULL;
 	first_seg->port = priv->port_id;
-	if (priv->svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(first_seg, fd, hw_annot_addr);
-	else
-		first_seg->packet_type = dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
-
-	dpaa2_dev_rx_mbuf_flc_offload(first_seg, fd,
-		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
-
 	rte_mbuf_refcnt_set(first_seg, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)first_seg),
@@ -394,6 +444,13 @@ dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 		next_seg->next = NULL;
 		cur_seg = next_seg;
 	}
+	if (priv->svr_family == SVR_LX2160A)
+		dpaa2_dev_rx_parse_new(priv, first_seg, fd, hw_annot_addr);
+	else
+		first_seg->packet_type = dpaa2_dev_rx_parse(priv, first_seg, hw_annot_addr);
+	dpaa2_dev_rx_mbuf_flc_offload(first_seg, fd,
+		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+
 	temp = DPAA2_INLINE_MBUF_FROM_BUF(fd_addr,
 		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
 	rte_mbuf_refcnt_set(temp, 1);
@@ -439,9 +496,9 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	 */
 
 	if (priv->svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(mbuf, fd, hw_annot_addr);
+		dpaa2_dev_rx_parse_new(priv, mbuf, fd, hw_annot_addr);
 	else
-		mbuf->packet_type = dpaa2_dev_rx_parse(mbuf, hw_annot_addr);
+		mbuf->packet_type = dpaa2_dev_rx_parse(priv, mbuf, hw_annot_addr);
 
 	dpaa2_dev_rx_mbuf_flc_offload(mbuf, fd,
 		!!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
-- 
2.43.0


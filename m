Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4C4606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=bv/zcUdp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 26247427CC;
	Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 1A48740E31
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id E780060000AB;
 Thu, 10 Dec 2026 13:29:52 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g6kAoB9O0RSj; Thu, 10 Dec 2026 13:29:51 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 4902B60000AA;
 Thu, 10 Dec 2026 13:29:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 4902B60000AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905791;
 bh=/3iU26YHd22b4WEpwar2I9Zc+WjLDOrW1kHV7uTxMpM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=bv/zcUdpdUoo5IgJNyK+LwLohePuXvqi1s1/nLdfL07X78kKKaxaE8IN4MOILRjvI
 4XwEYArWaxiVwUqUuKxOEWemQptl/mpq7VUjRR4V5dnFyQ8+07Hrfwq0V5GQvKHHD+
 j9BeeLgMzuKNqWDkoXcFn3UhnFxqJo+fqZvIlNS9tbzlMlTlqe/maQfjIj+ZWcf/4f
 spb3JKUIsm/Szs+fngGRjRBw7AtzHrxS1YrJ525vL0DGxoN9XAvi4J0wzDx3mk5/M0
 BTWi8+K7TZcssvzoEC0WIj8bjTL6p1ERJTxHwqpm/GEB1Qc/4Y5KQOAApnpM5Lu0X3
 INvBOm7kmVdBQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 9BED31800226;
 Thu, 10 Dec 2026 20:29:50 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 14/60] net/dpaa2: rework Rx packet type decoding
Date: Thu, 10 Dec 2026 17:58:55 +0530
Message-ID: <20261210122942.1609436-15-prashant.gupta_3@nxp.com>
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

Keep common IPv4/IPv6 and single-tagged VLAN traffic on the FRC
summary fast path and decode other summaries out of line.

Handle IP Option encoding explicitly in both paths. Report the
corresponding L3 EXT type and use annotation to recover fragment
and transport information, giving fragments precedence. Leave L4
unknown when an IP Option summary has no supporting annotation,
rather than inferring NONFRAG.

Use annotation to supplement ambiguous detailed summaries. Treat
VLAN selector 3 as an L2 extension instead of QinQ, retain Ethernet
classification for ordinary non-IP traffic with custom flags, and
preserve checksum validation results on the detailed and single-VLAN
paths.

Preserve UDP PTP classification without replacing its L2 type and
classify generic GRE summaries as GRE. Advertise the decoded packet
types, exposing GENEVE and inner-header types only when compatible
soft-parser support is detected.

Preserve MPLS classification and Ethernet identification for non-IP
frames while retaining VLAN metadata. Use named VLAN summary encodings
to distinguish tag counts from the L2 extension selector.

Prefetch VLAN packet data using the FD buffer address and offset,
without relying on mbuf fields that have not yet been restored.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_ethdev.c        |  37 ++-
 drivers/net/dpaa2/dpaa2_ethdev.h        |  53 ++--
 drivers/net/dpaa2/dpaa2_parser_decode.h |   9 +
 drivers/net/dpaa2/dpaa2_rxtx.c          | 381 ++++++++++++++++++------
 4 files changed, 357 insertions(+), 123 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 08efa47b5e..030e4540b1 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -97,8 +97,16 @@ static uint64_t dev_tx_offloads_sup =
 		RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE;
 
 /* Tx offloads which cannot be disabled */
-static uint64_t dev_tx_offloads_nodis =
-		RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
+static uint64_t dev_tx_offloads_nodis = RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
+
+#define DPAA2_SP_PTYPES \
+	RTE_PTYPE_TUNNEL_GENEVE, \
+	RTE_PTYPE_INNER_L2_ETHER, \
+	RTE_PTYPE_INNER_L3_IPV4, \
+	RTE_PTYPE_INNER_L3_IPV6
+
+#define DPAA2_SP_PTYPE_COUNT \
+	(sizeof((const uint32_t[]){ DPAA2_SP_PTYPES }) / sizeof(uint32_t))
 
 /* enable timestamp in mbuf */
 bool dpaa2_enable_ts[RTE_MAX_ETHPORTS];
@@ -1385,9 +1393,17 @@ dpaa2_dev_rx_queue_count(void *rx_queue)
 static const uint32_t *
 dpaa2_supported_ptypes_get(struct rte_eth_dev *dev, size_t *no_of_elements)
 {
+	const struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	static const uint32_t ptypes[] = {
-		/*todo -= add more types */
+		/* Keep soft-parser types first for offset-based selection. */
+		DPAA2_SP_PTYPES,
+
 		RTE_PTYPE_L2_ETHER,
+		RTE_PTYPE_L2_ETHER_VLAN,
+		RTE_PTYPE_L2_ETHER_QINQ,
+		RTE_PTYPE_L2_ETHER_ARP,
+		RTE_PTYPE_L2_ETHER_MPLS,
+		RTE_PTYPE_L2_ETHER_TIMESYNC,
 		RTE_PTYPE_L3_IPV4,
 		RTE_PTYPE_L3_IPV4_EXT,
 		RTE_PTYPE_L3_IPV6,
@@ -1397,20 +1413,17 @@ dpaa2_supported_ptypes_get(struct rte_eth_dev *dev, size_t *no_of_elements)
 		RTE_PTYPE_L4_SCTP,
 		RTE_PTYPE_L4_ICMP,
 		RTE_PTYPE_L4_FRAG,
+		RTE_PTYPE_L4_NONFRAG,
 		RTE_PTYPE_TUNNEL_ESP,
 		RTE_PTYPE_TUNNEL_GTPU,
 		RTE_PTYPE_TUNNEL_GTPC,
+		RTE_PTYPE_TUNNEL_GRE,
+		RTE_PTYPE_TUNNEL_VXLAN,
 	};
+	size_t offset = priv->sp_protocol ? 0 : DPAA2_SP_PTYPE_COUNT;
 
-	if (dev->rx_pkt_burst == dpaa2_dev_prefetch_rx ||
-		dev->rx_pkt_burst == dpaa2_dev_rx ||
-		dev->rx_pkt_burst == dpaa2_dev_loopback_rx ||
-		dev->rx_pkt_burst == dpaa2_dev_rx_channel ||
-		dev->rx_pkt_burst == dpaa2_dev_prefetch_rx_channel) {
-		*no_of_elements = RTE_DIM(ptypes);
-		return ptypes;
-	}
-	return NULL;
+	*no_of_elements = RTE_DIM(ptypes) - offset;
+	return ptypes + offset;
 }
 
 /**
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index ca9c031a18..d05ed4be3c 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -131,43 +131,46 @@
 	RTE_ETH_RSS_PPPOE)
 
 /* LX2 FRC Parsed values (Little Endian) */
-#define DPAA2_PKT_TYPE_ETHER		0x0060
-#define DPAA2_PKT_TYPE_IPV4		0x0000
-#define DPAA2_PKT_TYPE_IPV6		0x0020
+#define DPAA2_PKT_TYPE_ETHER \
+	(DPAA2_PSR_SUMMARY_NONIP << DPAA2_PSR_SUMMARY_NON_IP_L2_BIT_SIZE)
+#define DPAA2_PKT_TYPE_IPV4 \
+	(DPAA2_PSR_SUMMARY_IPV4 << DPAA2_PSR_SUMMARY_L4_BIT_SIZE)
+#define DPAA2_PKT_TYPE_IPV6 \
+	(DPAA2_PSR_SUMMARY_IPV6 << DPAA2_PSR_SUMMARY_L4_BIT_SIZE)
+
 #define DPAA2_PKT_TYPE_IPV4_FRAG \
-			(0x0001 | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_IP_FRAG | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_FRAG \
-			(0x0001 | DPAA2_PKT_TYPE_IPV6)
+	(DPAA2_PSR_SUMMARY_IP_FRAG | DPAA2_PKT_TYPE_IPV6)
+#define DPAA2_PKT_TYPE_IPV4_EXT \
+	(DPAA2_PSR_SUMMARY_IP_OPTION | DPAA2_PKT_TYPE_IPV4)
+#define DPAA2_PKT_TYPE_IPV6_EXT \
+	(DPAA2_PSR_SUMMARY_IP_OPTION | DPAA2_PKT_TYPE_IPV6)
 #define DPAA2_PKT_TYPE_IPV4_TCP \
-			(0x000e | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_TCP | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_TCP \
-			(0x000e | DPAA2_PKT_TYPE_IPV6)
+	(DPAA2_PSR_SUMMARY_TCP | DPAA2_PKT_TYPE_IPV6)
 #define DPAA2_PKT_TYPE_IPV4_UDP \
-			(0x0010 | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_UDP | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_UDP \
-			(0x0010 | DPAA2_PKT_TYPE_IPV6)
-#define DPAA2_PKT_TYPE_IPV4_SCTP	\
-			(0x000f | DPAA2_PKT_TYPE_IPV4)
-#define DPAA2_PKT_TYPE_IPV6_SCTP	\
-			(0x000f | DPAA2_PKT_TYPE_IPV6)
-#define DPAA2_PKT_TYPE_IPV4_ICMP \
-			(0x0003 | DPAA2_PKT_TYPE_IPV4_FRAG)
-#define DPAA2_PKT_TYPE_IPV6_ICMP \
-			(0x0003 | DPAA2_PKT_TYPE_IPV6_FRAG)
+	(DPAA2_PSR_SUMMARY_UDP | DPAA2_PKT_TYPE_IPV6)
 #define DPAA2_PKT_TYPE_IPV4_ESP \
-			(0x0005 | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_IPSEC_ESP | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_ESP \
-			(0x0005 | DPAA2_PKT_TYPE_IPV6)
+	(DPAA2_PSR_SUMMARY_IPSEC_ESP | DPAA2_PKT_TYPE_IPV6)
 #define DPAA2_PKT_TYPE_IPV4_GTPU \
-			(0x0014 | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_GTPU | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_GTPU \
-			(0x0014 | DPAA2_PKT_TYPE_IPV6)
+	(DPAA2_PSR_SUMMARY_GTPU | DPAA2_PKT_TYPE_IPV6)
 #define DPAA2_PKT_TYPE_IPV4_GTPC \
-			(0x0015 | DPAA2_PKT_TYPE_IPV4)
+	(DPAA2_PSR_SUMMARY_GTPC | DPAA2_PKT_TYPE_IPV4)
 #define DPAA2_PKT_TYPE_IPV6_GTPC \
-			(0x0015 | DPAA2_PKT_TYPE_IPV6)
-#define DPAA2_PKT_TYPE_VLAN_1		0x0160
-#define DPAA2_PKT_TYPE_VLAN_2		0x0260
+	(DPAA2_PSR_SUMMARY_GTPC | DPAA2_PKT_TYPE_IPV6)
+
+#define DPAA2_PKT_TYPE_VLAN_1	0x0100
+#define DPAA2_PKT_TYPE_VLAN_2	0x0200
+#define DPAA2_PKT_TYPE_VLAN \
+	(DPAA2_PKT_TYPE_VLAN_1 | DPAA2_PKT_TYPE_VLAN_2)
 
 /* mac counters */
 #define DPAA2_MAC_NUM_STATS            (DPMAC_CNT_EGR_CONTROL_FRAME + 1)
diff --git a/drivers/net/dpaa2/dpaa2_parser_decode.h b/drivers/net/dpaa2/dpaa2_parser_decode.h
index 748bba86a9..e989781cbf 100644
--- a/drivers/net/dpaa2/dpaa2_parser_decode.h
+++ b/drivers/net/dpaa2/dpaa2_parser_decode.h
@@ -18,6 +18,14 @@
 #define DPAA2_PSR_SUMMARY_NONIP_PTP 4
 #define DPAA2_PSR_SUMMARY_MPLS 6
 
+#define DPAA2_PSR_SUMMARY_L2_MPLS 2
+
+/* Parser Summary bits [9:8], LX2160A DPAA2 RM Table 9-1. */
+#define DPAA2_PSR_SUMMARY_VLAN_NONE 0
+#define DPAA2_PSR_SUMMARY_VLAN_SINGLE 1
+#define DPAA2_PSR_SUMMARY_VLAN_DOUBLE 2
+#define DPAA2_PSR_SUMMARY_L2_EXT_SELECTOR 3
+
 #define DPAA2_PSR_SUMMARY_L4_EXT 2
 #define DPAA2_PSR_SUMMARY_IPV4 0
 #define DPAA2_PSR_SUMMARY_IPV6 1
@@ -28,6 +36,7 @@
 #define DPAA2_PSR_SUMMARY_GRE_IPV6_UDP_TCP 3
 
 #define DPAA2_PSR_SUMMARY_IP_FRAG 1
+#define DPAA2_PSR_SUMMARY_IP_OPTION 2
 #define DPAA2_PSR_SUMMARY_ICMP 3
 #define DPAA2_PSR_SUMMARY_IPSEC_ESP 5
 #define DPAA2_PSR_SUMMARY_TCP 14
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 04e80c1dd4..90f60eaf10 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -28,10 +28,6 @@
 #include "base/dpaa2_hw_dpni_annot.h"
 #include "dpaa2_parser_decode.h"
 
-static inline uint32_t __rte_hot
-dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
-			struct dpaa2_annot_hdr *annotation, bool sp);
-
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV4 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4)
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV6 (RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6)
 #define DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP \
@@ -128,6 +124,209 @@ dpaa2_dev_rx_parse_vlan(struct rte_mbuf *m, uint32_t *packet_type,
 	DPAA2_PMD_ERR("Invalid Rx VLAN header or parser offset");
 }
 
+static inline void
+dpaa2_dev_rx_parse_checksum(struct rte_mbuf *m,
+	const struct dpaa2_annot_hdr *annotation)
+{
+	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CE))
+		m->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
+	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CV))
+		m->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_GOOD;
+
+	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CE))
+		m->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
+	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CV))
+		m->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+}
+
+static inline uint32_t
+dpaa2_dev_rx_parse_l4(const struct dpaa2_annot_hdr *annotation)
+{
+	if (BIT_ISSET_AT_POS(annotation->word4,
+		L3_IP_1_FIRST_FRAGMENT | L3_IP_1_MORE_FRAGMENT |
+		L3_IP_N_FIRST_FRAGMENT | L3_IP_N_MORE_FRAGMENT))
+		return RTE_PTYPE_L4_FRAG;
+	if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_UDP_PRESENT))
+		return RTE_PTYPE_L4_UDP;
+	if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_TCP_PRESENT))
+		return RTE_PTYPE_L4_TCP;
+	if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_SCTP_PRESENT))
+		return RTE_PTYPE_L4_SCTP;
+	if (BIT_ISSET_AT_POS(annotation->word4, L3_PROTO_ICMP_PRESENT))
+		return RTE_PTYPE_L4_ICMP;
+
+	return RTE_PTYPE_UNKNOWN;
+}
+
+static __rte_noinline uint32_t
+dpaa2_dev_rx_parse_detailed(const void *fd_frc, struct rte_mbuf *m,
+	const struct dpaa2_annot_hdr *annotation, bool sp)
+{
+	const struct dpaa2_ingress_frc *frc = fd_frc;
+	const struct dpaa2_psr_summary *sum = &frc->psr_sum.sum;
+	const union dpaa2_psr_summary_l *sum_l = &sum->sum_l;
+	int ip4_6 = 0, vxlan = 0;
+	uint32_t packet_type = RTE_PTYPE_UNKNOWN, l4_type;
+	union {
+		uint64_t word3;
+		struct dpaa2_annot_word3_parse parse;
+	} word3_u;
+
+	/* Annotation is also needed for VXLAN inner IPv6 (custom flag 4). */
+
+	if (sum_l->l4.l3 == DPAA2_PSR_SUMMARY_IPV4) {
+		packet_type |= RTE_PTYPE_L3_IPV4;
+		ip4_6 = 1;
+	} else if (sum_l->l4.l3 == DPAA2_PSR_SUMMARY_IPV6) {
+		packet_type |= RTE_PTYPE_L3_IPV6;
+		ip4_6 = 1;
+	}
+
+	if (sum->vlan == DPAA2_PSR_SUMMARY_VLAN_SINGLE ||
+		sum->vlan == DPAA2_PSR_SUMMARY_VLAN_DOUBLE) {
+		dpaa2_dev_rx_parse_vlan(m, &packet_type, annotation,
+			sum->vlan == DPAA2_PSR_SUMMARY_VLAN_DOUBLE, sp);
+	} else if (sum->vlan == DPAA2_PSR_SUMMARY_L2_EXT_SELECTOR) {
+		/* This selector describes an L2 extension, not a VLAN count. */
+		if (BIT_ISSET_AT_POS(annotation->word3,
+			L2_VLAN_1_PRESENT | L2_VLAN_N_PRESENT))
+			dpaa2_dev_rx_parse_vlan(m, &packet_type, annotation,
+				BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_N_PRESENT), sp);
+
+		if (BIT_ISSET_AT_POS(annotation->word3, L2_ARP_PRESENT)) {
+			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+				RTE_PTYPE_L2_ETHER_ARP;
+		} else if (BIT_ISSET_AT_POS(annotation->word3, L2_ETH_MAC_PRESENT)) {
+			if (BIT_ISSET_AT_POS(annotation->word3,
+				L2_MPLS_1_PRESENT | L2_MPLS_N_PRESENT))
+				packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+					RTE_PTYPE_L2_ETHER_MPLS;
+			else if (!(packet_type & RTE_PTYPE_L2_MASK))
+				packet_type |= RTE_PTYPE_L2_ETHER;
+		}
+	} else if (ip4_6) {
+		packet_type |= RTE_PTYPE_L2_ETHER;
+	}
+
+	if (ip4_6) {
+		if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_IP_FRAG) {
+			packet_type |= RTE_PTYPE_L4_FRAG;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_IP_OPTION) {
+			packet_type = (packet_type & ~RTE_PTYPE_L3_MASK) |
+				(sum_l->l4.l3 == DPAA2_PSR_SUMMARY_IPV4 ?
+				RTE_PTYPE_L3_IPV4_EXT : RTE_PTYPE_L3_IPV6_EXT);
+			packet_type |= dpaa2_dev_rx_parse_l4(annotation);
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_ICMP) {
+			packet_type |= RTE_PTYPE_L4_ICMP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_IPSEC_ESP) {
+			packet_type |= RTE_PTYPE_TUNNEL_ESP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_TCP) {
+			packet_type |= RTE_PTYPE_L4_TCP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_UDP) {
+			packet_type |= RTE_PTYPE_L4_UDP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_SCTP) {
+			packet_type |= RTE_PTYPE_L4_SCTP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_PTP) {
+			packet_type |= RTE_PTYPE_L4_UDP;
+#if defined(RTE_LIBRTE_IEEE1588)
+			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+#endif
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_UDP_ESP_IKE) {
+			packet_type |= RTE_PTYPE_L4_UDP;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_GTPU) {
+			packet_type |= RTE_PTYPE_L4_UDP | RTE_PTYPE_TUNNEL_GTPU;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_GTPC) {
+			packet_type |= RTE_PTYPE_L4_UDP | RTE_PTYPE_TUNNEL_GTPC;
+		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_VXLAN) {
+			packet_type |= RTE_PTYPE_L4_UDP | RTE_PTYPE_TUNNEL_VXLAN;
+			vxlan = 1;
+		} else {
+			l4_type = dpaa2_dev_rx_parse_l4(annotation);
+			packet_type |= l4_type ? l4_type : RTE_PTYPE_L4_NONFRAG;
+		}
+	} else if (sum_l->l4_ext.l3 == DPAA2_PSR_SUMMARY_L4_EXT) {
+		if (sum->vlan == DPAA2_PSR_SUMMARY_VLAN_NONE)
+			packet_type |= RTE_PTYPE_L2_ETHER;
+		if (sum_l->l4_ext.ip == DPAA2_PSR_SUMMARY_IPV4)
+			packet_type |= RTE_PTYPE_L3_IPV4;
+		else if (sum_l->l4_ext.ip == DPAA2_PSR_SUMMARY_IPV6)
+			packet_type |= RTE_PTYPE_L3_IPV6;
+		if (sum_l->l4_ext.l4_ext == DPAA2_PSR_SUMMARY_GRE_IPV4 ||
+			sum_l->l4_ext.l4_ext == DPAA2_PSR_SUMMARY_GRE_IPV6 ||
+			sum_l->l4_ext.l4_ext == DPAA2_PSR_SUMMARY_GRE_IPV4_UDP_TCP ||
+			sum_l->l4_ext.l4_ext == DPAA2_PSR_SUMMARY_GRE_IPV6_UDP_TCP)
+			packet_type |= RTE_PTYPE_TUNNEL_GRE;
+	} else if (sum_l->non_ip.non_ip == DPAA2_PSR_SUMMARY_NONIP) {
+		if (sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_ARP) {
+			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+				RTE_PTYPE_L2_ETHER_ARP;
+		} else if (sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_NONIP_PTP) {
+			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+				RTE_PTYPE_L2_ETHER_TIMESYNC;
+#if defined(RTE_LIBRTE_IEEE1588)
+			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+#endif
+		} else if (sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_MPLS) {
+			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+				RTE_PTYPE_L2_ETHER_MPLS;
+		} else if (!(packet_type & RTE_PTYPE_L2_MASK) &&
+			BIT_ISSET_AT_POS(annotation->word3, L2_ETH_MAC_PRESENT)) {
+			packet_type |= RTE_PTYPE_L2_ETHER;
+		}
+	}
+
+	if (sum->vlan != DPAA2_PSR_SUMMARY_L2_EXT_SELECTOR &&
+		sum->l2_l2_ext == DPAA2_PSR_SUMMARY_L2_MPLS) {
+		packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
+			RTE_PTYPE_L2_ETHER_MPLS;
+	}
+
+	dpaa2_dev_rx_parse_checksum(m, annotation);
+
+	if (!sp)
+		goto final_type;
+
+	/** eCPRI and RoCEv2 have no matching RTE_PTYPE value.
+	 * Do not interpret their custom flags as tunnel flags.
+	 */
+	if (sum->fafe0 || sum->fafe1)
+		goto final_type;
+
+	if (vxlan) {
+		if (sum_l->l4.fafe3) {
+			packet_type |= RTE_PTYPE_INNER_L2_ETHER;
+			packet_type |= RTE_PTYPE_INNER_L3_IPV4;
+		} else {
+			word3_u.word3 = annotation->word3;
+			if (word3_u.parse.fafe.rocev2_tunnel.in_ipv6) {
+				packet_type |= RTE_PTYPE_INNER_L2_ETHER;
+				packet_type |= RTE_PTYPE_INNER_L3_IPV6;
+			}
+		}
+	} else if (sum->fafe2) {
+		packet_type |= RTE_PTYPE_TUNNEL_GENEVE;
+	}
+
+final_type:
+	/* Supplement summary encodings that do not identify IP options. */
+	if (unlikely(BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_OPT_PRESENT))) {
+		switch (packet_type & RTE_PTYPE_L3_MASK) {
+		case RTE_PTYPE_L3_IPV4:
+			packet_type = (packet_type & ~RTE_PTYPE_L3_MASK) |
+				RTE_PTYPE_L3_IPV4_EXT;
+			break;
+		case RTE_PTYPE_L3_IPV6:
+			packet_type = (packet_type & ~RTE_PTYPE_L3_MASK) |
+				RTE_PTYPE_L3_IPV6_EXT;
+			break;
+		default:
+			break;
+		}
+	}
+
+	return packet_type;
+}
+
 static inline void
 dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 	const struct qbman_fd *fd, bool rx_rss_hash)
@@ -150,106 +349,119 @@ dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 
 static inline void __rte_hot
 dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
-	struct rte_mbuf *m, const struct qbman_fd *fd, void *hw_annot_addr)
+	struct rte_mbuf *m, const struct qbman_fd *fd,
+	void *hw_annot_addr, bool is_vlan)
 {
-	uint16_t frc = DPAA2_GET_FD_FRC_PARSE_SUM(fd);
+	union {
+		uint16_t u16;
+		struct dpaa2_psr_summary sum;
+	} frc_u;
 	struct dpaa2_annot_hdr *annotation = hw_annot_addr;
+	bool default_parsed = false, parse_vlan = false;
 
+	frc_u.u16 = DPAA2_GET_FD_FRC_PARSE_SUM(fd);
 	m->packet_type = RTE_PTYPE_UNKNOWN;
-	switch (frc) {
-	case DPAA2_PKT_TYPE_ETHER:
-		m->packet_type = RTE_PTYPE_L2_ETHER;
-		break;
-	case DPAA2_PKT_TYPE_IPV4:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4;
-		break;
-	case DPAA2_PKT_TYPE_IPV6:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6;
+	if (unlikely(is_vlan && frc_u.sum.vlan < DPAA2_PSR_SUMMARY_VLAN_DOUBLE)) {
+		frc_u.u16 &= (~DPAA2_PKT_TYPE_VLAN);
+		parse_vlan = true;
+	}
+	switch (frc_u.u16) {
+	case DPAA2_PKT_TYPE_IPV4_UDP:
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP;
 		break;
 	case DPAA2_PKT_TYPE_IPV4_TCP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_TCP;
-		break;
-	case DPAA2_PKT_TYPE_IPV6_TCP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_TCP;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4_TCP;
 		break;
-	case DPAA2_PKT_TYPE_IPV4_UDP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_UDP;
+	case DPAA2_PKT_TYPE_IPV4:
+		if (unlikely(parse_vlan))
+			goto parse_detailed;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4;
 		break;
 	case DPAA2_PKT_TYPE_IPV6_UDP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_UDP;
-		break;
-	case DPAA2_PKT_TYPE_IPV4_SCTP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_SCTP;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6_UDP;
 		break;
-	case DPAA2_PKT_TYPE_IPV6_SCTP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_SCTP;
+	case DPAA2_PKT_TYPE_IPV6_TCP:
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6_TCP;
 		break;
-	case DPAA2_PKT_TYPE_IPV4_ICMP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_ICMP;
+	case DPAA2_PKT_TYPE_IPV6:
+		if (unlikely(parse_vlan))
+			goto parse_detailed;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6;
 		break;
-	case DPAA2_PKT_TYPE_IPV6_ICMP:
+	/* IP Option summaries need annotation to identify fragments or transport. */
+	case DPAA2_PKT_TYPE_IPV4_EXT:
+	case DPAA2_PKT_TYPE_IPV6_EXT:
 		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_ICMP;
+			(frc_u.u16 == DPAA2_PKT_TYPE_IPV4_EXT ?
+			RTE_PTYPE_L3_IPV4_EXT : RTE_PTYPE_L3_IPV6_EXT) |
+			dpaa2_dev_rx_parse_l4(annotation);
+		if (!parse_vlan)
+			dpaa2_dev_rx_parse_checksum(m, annotation);
 		break;
 	case DPAA2_PKT_TYPE_IPV4_FRAG:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_FRAG;
+		if (unlikely(parse_vlan))
+			goto parse_detailed;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4 | RTE_PTYPE_L4_FRAG;
 		break;
 	case DPAA2_PKT_TYPE_IPV6_FRAG:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_FRAG;
+		if (unlikely(parse_vlan))
+			goto parse_detailed;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6 | RTE_PTYPE_L4_FRAG;
 		break;
 	case DPAA2_PKT_TYPE_IPV4_ESP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_TUNNEL_ESP;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4 | RTE_PTYPE_TUNNEL_ESP;
 		break;
 	case DPAA2_PKT_TYPE_IPV6_ESP:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_TUNNEL_ESP;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6 | RTE_PTYPE_TUNNEL_ESP;
 		break;
 	case DPAA2_PKT_TYPE_IPV4_GTPU:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_UDP |
-			RTE_PTYPE_TUNNEL_GTPU;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP | RTE_PTYPE_TUNNEL_GTPU;
 		break;
 	case DPAA2_PKT_TYPE_IPV6_GTPU:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_UDP |
-			RTE_PTYPE_TUNNEL_GTPU;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6_UDP | RTE_PTYPE_TUNNEL_GTPU;
 		break;
 	case DPAA2_PKT_TYPE_IPV4_GTPC:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV4 | RTE_PTYPE_L4_UDP |
-			RTE_PTYPE_TUNNEL_GTPC;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV4_UDP | RTE_PTYPE_TUNNEL_GTPC;
 		break;
 	case DPAA2_PKT_TYPE_IPV6_GTPC:
-		m->packet_type = RTE_PTYPE_L2_ETHER |
-			RTE_PTYPE_L3_IPV6 | RTE_PTYPE_L4_UDP |
-			RTE_PTYPE_TUNNEL_GTPC;
+		m->packet_type = DPAA2_FAST_PATH_PTYPE_ETH_IPV6_UDP | RTE_PTYPE_TUNNEL_GTPC;
+		break;
+	case DPAA2_PKT_TYPE_ETHER:
+		m->packet_type = RTE_PTYPE_L2_ETHER;
 		break;
 	default:
-		m->packet_type = dpaa2_dev_rx_parse_slow(m, annotation, priv->sp_protocol);
+parse_detailed:
+		m->packet_type = dpaa2_dev_rx_parse_detailed(&fd->simple.frc, m,
+			annotation, priv->sp_protocol);
+		default_parsed = true;
+	}
+
+	if (unlikely(parse_vlan && !default_parsed)) {
+		dpaa2_dev_rx_parse_vlan(m, &m->packet_type, annotation,
+			false, priv->sp_protocol);
+		dpaa2_dev_rx_parse_checksum(m, annotation);
 	}
 
+#if defined(RTE_LIBRTE_IEEE1588)
+	if ((default_parsed ||
+		frc_u.u16 == DPAA2_PKT_TYPE_IPV4_EXT ||
+		frc_u.u16 == DPAA2_PKT_TYPE_IPV6_EXT) &&
+		BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_PTP))
+		m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+#endif
+
 	if (dpaa2_enable_ts[m->port]) {
 		*dpaa2_timestamp_dynfield(m) = annotation->word2;
 		m->ol_flags |= dpaa2_timestamp_rx_dynflag;
-		DPAA2_PMD_DP_DEBUG("pkt timestamp:0x%" PRIx64 "",
-				*dpaa2_timestamp_dynfield(m));
+#if defined(RTE_LIBRTE_IEEE1588)
+		if (m->ol_flags & RTE_MBUF_F_RX_IEEE1588_PTP)
+			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+#endif
+		DPAA2_PMD_DP_DEBUG("pkt timestamp: 0x%lx", annotation->word2);
 	}
 
-	DPAA2_PMD_DP_DEBUG("HW frc = 0x%x\t packet type =0x%x "
-		"ol_flags =0x%" PRIx64 "",
-		frc, m->packet_type, m->ol_flags);
+	DPAA2_PMD_DP_DEBUG("HW frc = 0x%x packet type = 0x%x ol_flags = 0x%" PRIx64,
+		frc_u.u16, m->packet_type, m->ol_flags);
 }
 
 static inline uint32_t __rte_hot
@@ -306,15 +518,7 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 		goto parse_done;
 	}
 
-	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CE))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
-	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CV))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_GOOD;
-
-	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CE))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
-	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CV))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+	dpaa2_dev_rx_parse_checksum(mbuf, annotation);
 
 	if (BIT_ISSET_AT_POS(annotation->word4, L3_IP_1_FIRST_FRAGMENT |
 	    L3_IP_1_MORE_FRAGMENT | L3_IP_N_FIRST_FRAGMENT | L3_IP_N_MORE_FRAGMENT)) {
@@ -346,15 +550,7 @@ dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
 	DPAA2_PMD_DP_DEBUG("(fast parse) Annotation = 0x%" PRIx64 "\t",
 		annotation->word4);
 
-	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CE))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
-	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L3CV))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IP_CKSUM_GOOD;
-
-	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CE))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
-	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CV))
-		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+	dpaa2_dev_rx_parse_checksum(mbuf, annotation);
 
 	if (dpaa2_enable_ts[mbuf->port]) {
 		*dpaa2_timestamp_dynfield(mbuf) = annotation->word2;
@@ -395,9 +591,14 @@ dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	struct qbman_sge *sgt, *sge;
 	size_t sg_addr, fd_addr;
 	int i = 0;
+	bool is_vlan = false;
 	void *hw_annot_addr;
 	struct rte_mbuf *first_seg, *next_seg, *cur_seg, *temp;
 
+	if (unlikely(priv->svr_family == SVR_LX2160A &&
+		(DPAA2_GET_FD_FRC_PARSE_SUM(fd) & DPAA2_PKT_TYPE_VLAN)))
+		is_vlan = true;
+
 	fd_addr = (size_t)DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	hw_annot_addr = (void *)(fd_addr + DPAA2_FD_PTA_SIZE);
 
@@ -445,7 +646,7 @@ dpaa2_dev_sg_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 		cur_seg = next_seg;
 	}
 	if (priv->svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(priv, first_seg, fd, hw_annot_addr);
+		dpaa2_dev_rx_parse_new(priv, first_seg, fd, hw_annot_addr, is_vlan);
 	else
 		first_seg->packet_type = dpaa2_dev_rx_parse(priv, first_seg, hw_annot_addr);
 	dpaa2_dev_rx_mbuf_flc_offload(first_seg, fd,
@@ -471,6 +672,14 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	void *hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
 	struct rte_mbuf *mbuf = DPAA2_INLINE_MBUF_FROM_BUF(v_addr,
 		     rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
+	bool is_vlan = false;
+
+	if (unlikely(priv->svr_family == SVR_LX2160A &&
+		(DPAA2_GET_FD_FRC_PARSE_SUM(fd) & DPAA2_PKT_TYPE_VLAN))) {
+		rte_prefetch0((char *)v_addr + DPAA2_GET_FD_OFFSET(fd));
+		rte_prefetch0(hw_annot_addr);
+		is_vlan = true;
+	}
 
 	/* need to repopulated some of the fields,
 	 * as they may have changed in last transmission
@@ -496,7 +705,7 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 	 */
 
 	if (priv->svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(priv, mbuf, fd, hw_annot_addr);
+		dpaa2_dev_rx_parse_new(priv, mbuf, fd, hw_annot_addr, is_vlan);
 	else
 		mbuf->packet_type = dpaa2_dev_rx_parse(priv, mbuf, hw_annot_addr);
 
-- 
2.43.0


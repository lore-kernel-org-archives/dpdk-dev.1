Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AE9606A329
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=NlFR8vpq
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A2973427C7;
	Fri, 11 Dec 2026 14:04:05 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 580A941157;
 Fri, 11 Dec 2026 14:04:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 32918600008D;
 Fri, 11 Dec 2026 14:04:02 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v_q5Wq5JxrXk; Fri, 11 Dec 2026 14:04:01 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 91CBE60000B8;
 Fri, 11 Dec 2026 14:04:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 91CBE60000B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796994240;
 bh=l0iZwiXdjIGWmBld+QV9FFNUMOYQ4TxhWxdmq7KhgK4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=NlFR8vpq/xSko9qRxsGLiogsmlXm+B5jW9b4ZxzpmAPm0RxPkcUo2QVuZ9xBu564R
 vaVA8E0w4Xt0LSEtzLyEM6J1N9kXlsX6hmHSHha2JILrUZxAzL8u11iRIVj8rXemdg
 GEekYdpkR3iRVXFUKEs5BA3Dnsci0EIutzg2h2QW+xdEdCv+K81F2XnFaeEim+2Wxr
 6724J0vw6EDvWia9q3TjLRpg39jy4/cq33fVfQWycI4/sdJjYv/HQ0y3tJB0j/11Sl
 xcq4o/DB+7cwBqr8dEi5NDQ3ZxHuMu8ITCXf2PvqIjtJxl9WCTaWkPqD86606BFV++
 HiG05pdhYUhmg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id AFA511800226;
 Fri, 11 Dec 2026 21:03:59 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v2 5/6] net/dpaa2: fix VLAN metadata for scattered Rx
Date: Fri, 11 Dec 2026 18:33:55 +0530
Message-ID: <20261211130356.88574-6-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
 <20261211130356.88574-1-prashant.gupta_3@nxp.com>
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

Assemble the segment chain before reading VLAN TCIs. Check that the
required bytes are present and populate both TCIs for QinQ. When the
VXLAN soft parser reuses the last VLAN offset, locate the final TCI
from the outer EtherType offset.

Fixes: 2375f8792bf2 ("net/dpaa2: support VLAN TCI population from HW parser")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h |  1 +
 drivers/net/dpaa2/dpaa2_rxtx.c               | 99 +++++++++++++++-----
 2 files changed, 77 insertions(+), 23 deletions(-)

diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
index 4b655f5a9e..e391143d75 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
@@ -103,6 +103,7 @@ struct dpaa2_annot_hdr {
 #define FAF_EXTN_IPV6_ROUTE_HDR_PRESENT(var)	BIT_POS(16)
 #define FAF_EXTN_RESERVED(var)		((uint64_t)(var) & 0x00007FFF00000000)
 #define FAF_USER_DEFINED_RESERVED(var)	((uint64_t)(var) & 0x00000000FF000000)
+#define FAF_SP_VXLAN_PRESENT			BIT_POS(27)
 #define SHIM_SHELL_SOFT_PARSING_ERRROR		BIT_POS(23)
 #define PARSING_ERROR				BIT_POS(22)
 #define L2_ETH_MAC_PRESENT			BIT_POS(21)
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index a3f066d193..e2109e9e1d 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -9,6 +9,7 @@
 #include <net/if.h>
 
 #include <eal_export.h>
+#include <rte_ether.h>
 #include <rte_mbuf.h>
 #include <ethdev_driver.h>
 #include <rte_malloc.h>
@@ -175,12 +176,73 @@ dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
 		frc, m->packet_type, m->ol_flags);
 }
 
+static __rte_noinline uint32_t
+dpaa2_dev_rx_parse_vlan(struct rte_mbuf *mbuf, const struct dpaa2_annot_hdr *annotation)
+{
+	uint32_t outer_offset = VLAN_TCI_OFFSET_1(annotation->word5) >> 16;
+	bool qinq = annotation->word3 & L2_VLAN_N_PRESENT;
+	const struct rte_mbuf *seg = mbuf;
+	rte_be16_t outer_tci, inner_tci;
+	uint32_t tci_end, remaining;
+	const void *tci;
+
+	if (qinq) {
+		/* The VXLAN soft parser stores inner MAC data in the last TCI offset. */
+		if (annotation->word3 & FAF_SP_VXLAN_PRESENT)
+			tci_end = LAST_ETYPE_OFFSET(annotation->word5);
+		else
+			tci_end = (VLAN_TCI_OFFSET_N(annotation->word5) >> 8) + sizeof(inner_tci);
+
+		if (tci_end < outer_offset + RTE_VLAN_HLEN + sizeof(inner_tci))
+			goto invalid_vlan;
+	} else {
+		tci_end = outer_offset + sizeof(outer_tci);
+	}
+	if (tci_end > mbuf->pkt_len)
+		goto invalid_vlan;
+
+	/* The descriptor length can exceed the assembled scatter/gather chain. */
+	remaining = tci_end;
+	while (seg && remaining > seg->data_len) {
+		remaining -= seg->data_len;
+		seg = seg->next;
+	}
+	if (!seg)
+		goto invalid_vlan;
+
+	tci = rte_pktmbuf_read(mbuf, outer_offset, sizeof(outer_tci), &outer_tci);
+	if (!tci)
+		goto invalid_vlan;
+	if (tci != &outer_tci)
+		memcpy(&outer_tci, tci, sizeof(outer_tci));
+
+	if (qinq) {
+		tci = rte_pktmbuf_read(mbuf, tci_end - sizeof(inner_tci), sizeof(inner_tci),
+			&inner_tci);
+		if (!tci)
+			goto invalid_vlan;
+		if (tci != &inner_tci)
+			memcpy(&inner_tci, tci, sizeof(inner_tci));
+		mbuf->vlan_tci_outer = rte_be_to_cpu_16(outer_tci);
+		mbuf->vlan_tci = rte_be_to_cpu_16(inner_tci);
+		mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN | RTE_MBUF_F_RX_QINQ;
+		return RTE_PTYPE_L2_ETHER_QINQ;
+	}
+
+	mbuf->vlan_tci = rte_be_to_cpu_16(outer_tci);
+	mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN;
+	return RTE_PTYPE_L2_ETHER_VLAN;
+
+invalid_vlan:
+	DPAA2_PMD_DP_DEBUG("Invalid Rx VLAN header or parser offset");
+	return RTE_PTYPE_UNKNOWN;
+}
+
 static inline uint32_t __rte_hot
 dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 			struct dpaa2_annot_hdr *annotation)
 {
 	uint32_t pkt_type = RTE_PTYPE_UNKNOWN;
-	uint16_t *vlan_tci;
 
 	DPAA2_PMD_DP_DEBUG("(slow parse)annotation(3)=0x%" PRIx64 "\t"
 			"(4)=0x%" PRIx64 "\t",
@@ -193,32 +255,22 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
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
-	}
+	if (annotation->word3 & (L2_VLAN_1_PRESENT | L2_VLAN_N_PRESENT))
+		pkt_type = dpaa2_dev_rx_parse_vlan(mbuf, annotation);
 
 	if (BIT_ISSET_AT_POS(annotation->word3, L2_ARP_PRESENT)) {
-		pkt_type |= RTE_PTYPE_L2_ETHER_ARP;
+		pkt_type = RTE_PTYPE_L2_ETHER_ARP;
 		goto parse_done;
 	} else if (BIT_ISSET_AT_POS(annotation->word3, L2_ETH_MAC_PRESENT)) {
-		pkt_type |= RTE_PTYPE_L2_ETHER;
+		if (!pkt_type)
+			pkt_type = RTE_PTYPE_L2_ETHER;
 	} else {
 		goto parse_done;
 	}
 
 	if (BIT_ISSET_AT_POS(annotation->word3, L2_MPLS_1_PRESENT |
 				L2_MPLS_N_PRESENT))
-		pkt_type |= RTE_PTYPE_L2_ETHER_MPLS;
+		pkt_type = RTE_PTYPE_L2_ETHER_MPLS;
 
 	if (BIT_ISSET_AT_POS(annotation->word4, L3_IPV4_1_PRESENT |
 			     L3_IPV4_N_PRESENT)) {
@@ -366,12 +418,6 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 	first_seg->nb_segs = 1;
 	first_seg->next = NULL;
 	first_seg->port = port_id;
-	if (dpaa2_svr_family == SVR_LX2160A)
-		dpaa2_dev_rx_parse_new(first_seg, fd, hw_annot_addr);
-	else
-		first_seg->packet_type =
-			dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
-
 	rte_mbuf_refcnt_set(first_seg, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)first_seg),
@@ -397,6 +443,13 @@ eth_sg_fd_to_mbuf(const struct qbman_fd *fd,
 		next_seg->next = NULL;
 		cur_seg = next_seg;
 	}
+
+	/* VLAN TCI reads may span two mbuf segments. */
+	if (dpaa2_svr_family == SVR_LX2160A)
+		dpaa2_dev_rx_parse_new(first_seg, fd, hw_annot_addr);
+	else
+		first_seg->packet_type = dpaa2_dev_rx_parse(first_seg, hw_annot_addr);
+
 	temp = DPAA2_INLINE_MBUF_FROM_BUF(fd_addr,
 		rte_dpaa2_bpid_info[DPAA2_GET_FD_BPID(fd)].meta_data_size);
 	rte_mbuf_refcnt_set(temp, 1);
-- 
2.43.0


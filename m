Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488E8606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=qZJBWmf4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 52AFA427A1;
	Thu, 10 Dec 2026 13:30:00 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 8D79C40E31
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 6730860000B5;
 Thu, 10 Dec 2026 13:29:52 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XopNfTRJqhOR; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 3F8B560000AB;
 Thu, 10 Dec 2026 13:29:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 3F8B560000AB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905789;
 bh=slbe6WwyYGXCunTjFl5GpJAU+DqmXV5MapVbSNWFC7Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=qZJBWmf4dJj8aOCgXo0VATaL0eOTwmi5cWZCCMPaHdccozg4P2xs2D22WghKLlvRU
 W7CexS619x500gtLfCUrlinqTx14Jh6jtnAfCieWKCj+3PVddytE7Lbd4YFrb4G60u
 7ftR5ACtPravh0U/wG9dAPS7193+nwfMevHQQzP9EmgoRq5q5rgJRhe8LvgGBYk9HF
 3llAMuVJ1bXV05qlW11/OFYzZdAQiGhKrA+TeRkPTJJ5RQf4XzI2oF5XPARkF/r1GL
 loY8+cw1wI8tQDGgwG/tXwc94i0y+h8RtV/m3ksEa8RfccJZ//QAA60YEGv/ADeAwa
 YOVsGA+wRs1Wg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id AB7951800230;
 Thu, 10 Dec 2026 20:29:48 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH 09/60] net/dpaa2: consolidate parser annotations and
 diagnostics
Date: Thu, 10 Dec 2026 17:58:50 +0530
Message-ID: <20261210122942.1609436-10-prashant.gupta_3@nxp.com>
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

Introduce a shared header describing the parser-result layout used
by flow extraction and diagnostics, including the VXLAN and eCPRI
soft-parser context and the FRC and FAS fields.

Derive the VXLAN inner-header and eCPRI extraction offsets with offsetof()
instead of maintaining separate numeric constants. Preserve the existing
offset values and flow extraction behavior.

Rework parser diagnostic decoding, including eCPRI context interpretation
and type 4 byte order. Route diagnostic output through the PMD log category
at notice level while retaining the existing environment-variable control.

Print annotations before Rx conversion can release the SGT buffer, and
save error-frame status before conversion to avoid accessing freed memory.
Keep diagnostics outside the packet parsers and distinguish error queues
from regular Rx queues.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
Signed-off-by: Hemant Agrawal <hemant.agrawal@nxp.com>
---
 drivers/net/dpaa2/dpaa2_ethdev.h        |  80 ++-
 drivers/net/dpaa2/dpaa2_parse_dump.h    | 707 +++++++++++++-----------
 drivers/net/dpaa2/dpaa2_parser_decode.h | 450 +++++++++++++++
 drivers/net/dpaa2/dpaa2_pmd_logs.h      |  18 +-
 drivers/net/dpaa2/dpaa2_rxtx.c          |  48 +-
 5 files changed, 923 insertions(+), 380 deletions(-)
 create mode 100644 drivers/net/dpaa2/dpaa2_parser_decode.h

diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 3f12e0f529..775a61c1c5 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -21,6 +21,11 @@
 #include <mc/fsl_dpmac.h>
 
 #include "base/dpaa2_hw_dpni_annot.h"
+#include "dpaa2_parser_decode.h"
+#include "dpaa2_parse_dump.h"
+
+#define DPAA2_RX_MBUF_MIN_HEADROOM \
+	(sizeof(struct dpaa2_annot_hdr) + DPAA2_FD_PTA_SIZE)
 
 #define DPAA2_MIN_RX_BUF_SIZE 512
 #define DPAA2_MAX_RX_PKT_LEN  10240 /*WRIOP support*/
@@ -287,30 +292,6 @@ enum dpaa2_ecpri_fafe_type {
 #define DPAA2_PR_L5_OFF_OFFSET 31
 #define DPAA2_PR_NXTHDR_OFF_OFFSET 34
 
-/* Set by SP for vxlan distribution start*/
-#define DPAA2_VXLAN_IN_TCI_OFFSET 16
-
-#define DPAA2_VXLAN_IN_DADDR0_OFFSET 20
-#define DPAA2_VXLAN_IN_DADDR1_OFFSET 22
-#define DPAA2_VXLAN_IN_DADDR2_OFFSET 24
-#define DPAA2_VXLAN_IN_DADDR3_OFFSET 25
-#define DPAA2_VXLAN_IN_DADDR4_OFFSET 26
-#define DPAA2_VXLAN_IN_DADDR5_OFFSET 28
-
-#define DPAA2_VXLAN_IN_SADDR0_OFFSET 29
-#define DPAA2_VXLAN_IN_SADDR1_OFFSET 32
-#define DPAA2_VXLAN_IN_SADDR2_OFFSET 33
-#define DPAA2_VXLAN_IN_SADDR3_OFFSET 35
-#define DPAA2_VXLAN_IN_SADDR4_OFFSET 41
-#define DPAA2_VXLAN_IN_SADDR5_OFFSET 42
-
-#define DPAA2_VXLAN_VNI_OFFSET 43
-#define DPAA2_VXLAN_IN_TYPE_OFFSET 46
-/* Set by SP for vxlan distribution end*/
-
-/* ECPRI shares SP context with VXLAN*/
-#define DPAA2_ECPRI_MSG_OFFSET DPAA2_VXLAN_VNI_OFFSET
-
 #define DPAA2_FS_FLC_FS_MARK_OFFSET \
 	(DPAA2_FLC_DATA_STASHING + DPAA2_FLC_STASHING_MAX_BIT_SIZE)
 
@@ -514,6 +495,57 @@ static inline int dpaa2_dev_cmp_dpni_ver(struct dpaa2_dev_priv *priv,
 	return priv->dpni_ver_major - ver_major;
 }
 
+static inline void
+dpaa2_dev_rx_print_parser_result(const struct dpaa2_dev_priv *priv,
+	const struct qbman_fd *fd)
+{
+	size_t fd_addr;
+	void *hw_annot_addr;
+
+	if (likely(!dpaa2_print_parser_result))
+		return;
+
+	if (priv->svr_family == SVR_LX2160A)
+		dpaa2_print_fd_frc(fd);
+
+	fd_addr = (size_t)DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	hw_annot_addr = (void *)(fd_addr + DPAA2_FD_PTA_SIZE);
+	dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
+}
+
+static inline void
+dpaa2_dev_rx_print_mbuf_result(const struct dpaa2_dev_priv *priv,
+	const struct rte_mbuf *m, struct dpaa2_queue *rxq)
+{
+	uint32_t i;
+
+	if (likely(!dpaa2_print_parser_result))
+		return;
+
+	if (!(m->ol_flags & RTE_MBUF_F_RX_FDIR) &&
+		(m->ol_flags & RTE_MBUF_F_RX_RSS_HASH)) {
+		dpaa2_dump_print("Balanced with hash(0x%08x)\r\n", m->hash.rss);
+	}
+
+	if (rxq == priv->rx_err_vq) {
+		dpaa2_dump_print("Received on error queue\r\n");
+		return;
+	}
+
+	for (i = 0; i < priv->nb_rx_queues; i++) {
+		if (rxq == priv->rx_vq[i])
+			break;
+	}
+	if (i == priv->nb_rx_queues) {
+		dpaa2_dump_print("Received on invalid rxq\r\n");
+		return;
+	}
+
+	dpaa2_dump_print("Received on TC%d-flow%d(rxq%d)\r\n",
+		rxq->tc_index, rxq->flow_id, i);
+}
+
+
 int dpaa2_distset_to_dpkg_profile_cfg(uint64_t req_dist_set,
 				      struct dpkg_profile_cfg *kg_cfg);
 
diff --git a/drivers/net/dpaa2/dpaa2_parse_dump.h b/drivers/net/dpaa2/dpaa2_parse_dump.h
index bcab3bf0cb..991a4b5975 100644
--- a/drivers/net/dpaa2/dpaa2_parse_dump.h
+++ b/drivers/net/dpaa2/dpaa2_parse_dump.h
@@ -1,374 +1,411 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
- *   Copyright 2022 NXP
+ *   Copyright 2022-2026 NXP
  *
  */
 
 #ifndef _DPAA2_PARSE_DUMP_H
 #define _DPAA2_PARSE_DUMP_H
 
-#include <rte_event_eth_rx_adapter.h>
-#include <rte_pmd_dpaa2.h>
+#include "dpaa2_parser_decode.h"
+#include "dpaa2_pmd_logs.h"
 
-#include <dpaa2_hw_pvt.h>
-#include "dpaa2_tm.h"
-
-#include <mc/fsl_dpni.h>
-#include <mc/fsl_mc_sys.h>
-
-#include "base/dpaa2_hw_dpni_annot.h"
-
-#define DPAA2_PR_PRINT printf
-
-struct dpaa2_faf_bit_info {
-	const char *name;
-	int position;
-};
+static inline void
+dpaa2_print_rocev2_parse_result(const struct dpaa2_psr_result_parse *psr)
+{
+	int i;
 
-struct dpaa2_fapr_field_info {
-	const char *name;
-	uint16_t value;
-};
+	dpaa2_dump_print("ROCEv2 opcode: 0x%02x\r\n", psr->word8.rocev2.opcode);
+	dpaa2_dump_print("ROCEv2 qp: ");
+	for (i = 0; i < ROCEV2_DEST_QP_SIZE; i++)
+		dpaa2_dump_print("0x%02x ", psr->word8.rocev2.dest_qp[i]);
 
-struct dpaa2_fapr_array {
-	union {
-		uint64_t pr_64[DPAA2_FAPR_SIZE / 8];
-		uint8_t pr[DPAA2_FAPR_SIZE];
-	};
-};
+	dpaa2_dump_print("\r\n");
+}
 
-#define NEXT_HEADER_NAME "Next Header"
-#define ETH_OFF_NAME "ETH OFFSET"
-#define VLAN_TCI_OFF_NAME "VLAN TCI OFFSET"
-#define LAST_ENTRY_OFF_NAME "LAST ETYPE Offset"
-#define L3_OFF_NAME "L3 Offset"
-#define L4_OFF_NAME "L4 Offset"
-#define L5_OFF_NAME "L5 Offset"
-#define NEXT_HEADER_OFF_NAME "Next Header Offset"
+static inline void
+dpaa2_print_geneve_parse_result(const struct dpaa2_psr_result_parse *psr)
+{
+	dpaa2_dump_print("GENEVE protocol: 0x%04x\r\n",
+		rte_be_to_cpu_16(psr->word8.geneve.protocol));
+	dpaa2_dump_print("GENEVE vni: %02x %02x %02x\r\n",
+		psr->word8.geneve.geneve_vni[0],
+		psr->word8.geneve.geneve_vni[1],
+		psr->word8.geneve.geneve_vni[2]);
+}
 
-static const
-struct dpaa2_fapr_field_info support_dump_fields[] = {
-	{
-		.name = NEXT_HEADER_NAME,
-	},
-	{
-		.name = ETH_OFF_NAME,
-	},
-	{
-		.name = VLAN_TCI_OFF_NAME,
-	},
-	{
-		.name = LAST_ENTRY_OFF_NAME,
-	},
-	{
-		.name = L3_OFF_NAME,
-	},
-	{
-		.name = L4_OFF_NAME,
-	},
-	{
-		.name = L5_OFF_NAME,
-	},
-	{
-		.name = NEXT_HEADER_OFF_NAME,
+static inline void
+dpaa2_print_vxlan_parse_result(const struct dpaa2_psr_result_parse *psr)
+{
+	struct rte_ether_hdr vxlan_in_eth;
+	uint16_t vxlan_vlan_tci, i;
+
+	vxlan_in_eth.dst_addr.addr_bytes[0] = psr->word5.vxlan_in_daddr0;
+	vxlan_in_eth.dst_addr.addr_bytes[1] = psr->word5.vxlan_in_daddr1;
+	vxlan_in_eth.dst_addr.addr_bytes[2] = psr->word6.vxlan_in_daddr2;
+	vxlan_in_eth.dst_addr.addr_bytes[3] = psr->word6.vxlan_in_daddr3;
+	vxlan_in_eth.dst_addr.addr_bytes[4] = psr->word6.vxlan_in_daddr4;
+	vxlan_in_eth.dst_addr.addr_bytes[5] = psr->word6.vxlan_in_daddr5;
+
+	vxlan_in_eth.src_addr.addr_bytes[0] = psr->word6.vxlan_in_saddr0;
+	vxlan_in_eth.src_addr.addr_bytes[1] = psr->word7.vxlan_in_saddr1;
+	vxlan_in_eth.src_addr.addr_bytes[2] = psr->word7.vxlan_in_saddr2;
+	vxlan_in_eth.src_addr.addr_bytes[3] = psr->word7.vxlan_in_saddr3;
+	vxlan_in_eth.src_addr.addr_bytes[4] = psr->word8.vxlan_in_saddr4;
+	vxlan_in_eth.src_addr.addr_bytes[5] = psr->word8.vxlan_in_saddr5;
+
+	vxlan_in_eth.ether_type = psr->word8.vxlan_eth_type;
+	vxlan_in_eth.ether_type = rte_be_to_cpu_16(vxlan_in_eth.ether_type);
+
+	dpaa2_dump_print("VXLAN inner eth:\r\n");
+	dpaa2_dump_print("dst addr: ");
+	for (i = 0; i < RTE_ETHER_ADDR_LEN; i++) {
+		if (i != 0)
+			dpaa2_dump_print(":");
+		dpaa2_dump_print("%02x", vxlan_in_eth.dst_addr.addr_bytes[i]);
+	}
+	dpaa2_dump_print("\r\n");
+	dpaa2_dump_print("src addr: ");
+	for (i = 0; i < RTE_ETHER_ADDR_LEN; i++) {
+		if (i != 0)
+			dpaa2_dump_print(":");
+		dpaa2_dump_print("%02x", vxlan_in_eth.src_addr.addr_bytes[i]);
+	}
+	dpaa2_dump_print("\r\n");
+	dpaa2_dump_print("type: 0x%04x\r\n", vxlan_in_eth.ether_type);
+	if (vxlan_in_eth.ether_type == RTE_ETHER_TYPE_VLAN) {
+		rte_memcpy(&vxlan_vlan_tci,
+			&psr->word5.vxlan_vlan_tci, sizeof(uint16_t));
+		vxlan_vlan_tci = rte_be_to_cpu_16(vxlan_vlan_tci);
+		dpaa2_dump_print("vlan tci: 0x%04x\r\n", vxlan_vlan_tci);
 	}
-};
+}
 
 static inline void
-dpaa2_print_ecpri(struct dpaa2_fapr_array *fapr)
+dpaa2_print_ecpri_parse_result(const struct dpaa2_psr_result_parse *psr)
 {
-	uint8_t ecpri_type;
+	const uint8_t *ctx = psr->word8.sp_psr_ctx;
+	uint8_t msg_type;
 	struct rte_ecpri_combined_msg_hdr ecpri_msg;
+	struct dpaa2_ecpri_msg_rm_access type4;
+	rte_be32_t wire_hdr;
+	uint32_t host_hdr;
+
+	msg_type = psr->word8.nxthdr_frag_off;
+	if (msg_type > RTE_ECPRI_MSG_TYPE_IWF_DCTRL) {
+		dpaa2_dump_print("Invalid ECPRI message type(0x%02x)\r\n", msg_type);
+		return;
+	}
 
-	ecpri_type = fapr->pr[DPAA2_FAFE_PSR_OFFSET];
-	if ((ecpri_type >> 1) > 7) {
-		DPAA2_PR_PRINT("Invalid ECPRI type(0x%02x)\r\n",
-			ecpri_type);
-	} else {
-		DPAA2_PR_PRINT("ECPRI type %d present\r\n",
-			ecpri_type >> 1);
-		if (ecpri_type == ECPRI_FAFE_TYPE_0 ||
-			ecpri_type == ECPRI_FAFE_TYPE_1) {
-			/* Type 0 is identical to type1*/
-			ecpri_msg.type0.pc_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1];
-			ecpri_msg.type0.pc_id =
-				ecpri_msg.type0.pc_id << 8;
-			ecpri_msg.type0.pc_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
-
-			ecpri_msg.type0.seq_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 3];
-			ecpri_msg.type0.seq_id =
-				ecpri_msg.type0.seq_id << 8;
-			ecpri_msg.type0.seq_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 2];
-
-			DPAA2_PR_PRINT("pc_id(0x%04x) seq_id(0x%04x)\r\n",
-				rte_be_to_cpu_16(ecpri_msg.type0.pc_id),
-				rte_be_to_cpu_16(ecpri_msg.type0.seq_id));
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_2) {
-			ecpri_msg.type2.rtc_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1];
-			ecpri_msg.type2.rtc_id =
-				ecpri_msg.type2.rtc_id << 8;
-			ecpri_msg.type2.rtc_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
-
-			ecpri_msg.type2.seq_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 3];
-			ecpri_msg.type2.seq_id =
-				ecpri_msg.type2.seq_id << 8;
-			ecpri_msg.type2.seq_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 2];
-
-			DPAA2_PR_PRINT("rtc_id(0x%04x) seq_id(0x%04x)\r\n",
-				rte_be_to_cpu_16(ecpri_msg.type2.rtc_id),
-				rte_be_to_cpu_16(ecpri_msg.type2.seq_id));
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_3) {
-			DPAA2_PR_PRINT("ECPRI type3 extract not support\r\n");
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_4) {
-			ecpri_msg.type4.rma_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
-			ecpri_msg.type4.rw =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1] >> 4;
-			ecpri_msg.type4.rr =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1] & 0xf;
-
-			ecpri_msg.type4.ele_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 3];
-			ecpri_msg.type4.ele_id =
-				ecpri_msg.type4.ele_id << 8;
-			ecpri_msg.type4.ele_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 2];
-
-			DPAA2_PR_PRINT("rma_id(0x%02x) rw(0x%02x)",
-				ecpri_msg.type4.rma_id, ecpri_msg.type4.rw);
-			DPAA2_PR_PRINT(" rr(0x%02x) ele_id(0x%04x)\r\n",
-				ecpri_msg.type4.rr,
-				rte_be_to_cpu_16(ecpri_msg.type4.ele_id));
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_5) {
-			ecpri_msg.type5.msr_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
-			ecpri_msg.type5.act_type =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1];
-
-			DPAA2_PR_PRINT("rma_id(0x%02x) rw(0x%02x)\r\n",
-				ecpri_msg.type5.msr_id,
-				ecpri_msg.type5.act_type);
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_6) {
-			ecpri_msg.type6.rst_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1];
-			ecpri_msg.type6.rst_id =
-				ecpri_msg.type6.rst_id << 8;
-			ecpri_msg.type6.rst_id |=
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
+	dpaa2_dump_print("ECPRI type %d present\r\n", msg_type);
 
-			ecpri_msg.type6.rst_op =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 2];
+	if (msg_type == RTE_ECPRI_MSG_TYPE_RM_ACC) {
+		rte_memcpy(&wire_hdr, ctx, sizeof(wire_hdr));
+		host_hdr = rte_be_to_cpu_32(wire_hdr);
+		rte_memcpy(&type4, &host_hdr, sizeof(type4));
 
-			DPAA2_PR_PRINT("rst_id(0x%04x) rst_op(0x%02x)\r\n",
-				rte_be_to_cpu_16(ecpri_msg.type6.rst_id),
-				ecpri_msg.type6.rst_op);
-		} else if (ecpri_type == ECPRI_FAFE_TYPE_7) {
-			ecpri_msg.type7.evt_id =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET];
-			ecpri_msg.type7.evt_type =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 1];
-			ecpri_msg.type7.seq =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 2];
-			ecpri_msg.type7.number =
-				fapr->pr[DPAA2_ECPRI_MSG_OFFSET + 3];
+		dpaa2_dump_print("rma_id(0x%02x) rw(0x%02x)", type4.rma_id, type4.rw);
+		dpaa2_dump_print(" rr(0x%02x) ele_id(0x%04x)\r\n", type4.rr, type4.ele_id);
+		return;
+	}
 
-			DPAA2_PR_PRINT("evt_id(0x%02x) evt_type(0x%02x)",
-				ecpri_msg.type7.evt_id,
-				ecpri_msg.type7.evt_type);
-			DPAA2_PR_PRINT(" seq(0x%02x) number(0x%02x)\r\n",
-				ecpri_msg.type7.seq,
-				ecpri_msg.type7.number);
-		}
+	rte_memcpy(ecpri_msg.dummy, ctx, DPAA2_SP_PSR_CTX_LEN);
+	if (msg_type == RTE_ECPRI_MSG_TYPE_IQ_DATA ||
+		msg_type == RTE_ECPRI_MSG_TYPE_BIT_SEQ) {
+		dpaa2_dump_print("pc_id(0x%04x) seq_id(0x%04x)\r\n",
+			rte_be_to_cpu_16(ecpri_msg.type0.pc_id),
+			rte_be_to_cpu_16(ecpri_msg.type0.seq_id));
+	} else if (msg_type == RTE_ECPRI_MSG_TYPE_RTC_CTRL) {
+		dpaa2_dump_print("rtc_id(0x%04x) seq_id(0x%04x)\r\n",
+			rte_be_to_cpu_16(ecpri_msg.type2.rtc_id),
+			rte_be_to_cpu_16(ecpri_msg.type2.seq_id));
+	} else if (msg_type == RTE_ECPRI_MSG_TYPE_GEN_DATA) {
+		dpaa2_dump_print("ECPRI type3 extract not support\r\n");
+	} else if (msg_type == RTE_ECPRI_MSG_TYPE_DLY_MSR) {
+		dpaa2_dump_print("rma_id(0x%02x) rw(0x%02x)\r\n",
+			ecpri_msg.type5.msr_id, ecpri_msg.type5.act_type);
+	} else if (msg_type == RTE_ECPRI_MSG_TYPE_RMT_RST) {
+		dpaa2_dump_print("rst_id(0x%04x) rst_op(0x%02x)\r\n",
+			rte_be_to_cpu_16(ecpri_msg.type6.rst_id),
+			ecpri_msg.type6.rst_op);
+	} else if (msg_type == RTE_ECPRI_MSG_TYPE_EVT_IND) {
+		dpaa2_dump_print("evt_id(0x%02x) evt_type(0x%02x)",
+			ecpri_msg.type7.evt_id, ecpri_msg.type7.evt_type);
+		dpaa2_dump_print(" seq(0x%02x) number(0x%02x)\r\n",
+			ecpri_msg.type7.seq, ecpri_msg.type7.number);
 	}
 }
 
 static inline void
-dpaa2_print_faf(struct dpaa2_fapr_array *fapr)
+dpaa2_print_fd_frc(const struct qbman_fd *fd)
 {
-	const int faf_bit_len = DPAA2_FAF_TOTAL_SIZE * 8;
-	struct dpaa2_faf_bit_info faf_bits[faf_bit_len];
-	int i, byte_pos, bit_pos, vxlan = 0, vxlan_vlan = 0;
-	struct rte_ether_hdr vxlan_in_eth;
-	uint16_t vxlan_vlan_tci;
-	int ecpri = 0;
-
-	for (i = 0; i < faf_bit_len; i++) {
-		faf_bits[i].position = i;
-		if (i == FAFE_VXLAN_IN_VLAN_FRAM)
-			faf_bits[i].name = "VXLAN VLAN Present";
-		else if (i == FAFE_VXLAN_IN_IPV4_FRAM)
-			faf_bits[i].name = "VXLAN IPV4 Present";
-		else if (i == FAFE_VXLAN_IN_IPV6_FRAM)
-			faf_bits[i].name = "VXLAN IPV6 Present";
-		else if (i == FAFE_VXLAN_IN_UDP_FRAM)
-			faf_bits[i].name = "VXLAN UDP Present";
-		else if (i == FAFE_VXLAN_IN_TCP_FRAM)
-			faf_bits[i].name = "VXLAN TCP Present";
-		else if (i == FAF_VXLAN_FRAM)
-			faf_bits[i].name = "VXLAN Present";
-		else if (i == FAF_ETH_FRAM)
-			faf_bits[i].name = "Ethernet MAC Present";
-		else if (i == FAF_VLAN_FRAM)
-			faf_bits[i].name = "VLAN 1 Present";
-		else if (i == FAF_IPV4_FRAM)
-			faf_bits[i].name = "IPv4 1 Present";
-		else if (i == FAF_IPV6_FRAM)
-			faf_bits[i].name = "IPv6 1 Present";
-		else if (i == FAF_IP_FRAG_FRAM)
-			faf_bits[i].name = "IP fragment Present";
-		else if (i == FAF_UDP_FRAM)
-			faf_bits[i].name = "UDP Present";
-		else if (i == FAF_TCP_FRAM)
-			faf_bits[i].name = "TCP Present";
-		else if (i == FAFE_ECPRI_FRAM)
-			faf_bits[i].name = "ECPRI Present";
+	const struct dpaa2_ingress_frc *frc;
+	const struct dpaa2_psr_summary *sum;
+	const union dpaa2_psr_summary_l *sum_l;
+	const char *l4_nm;
+
+	frc = (const void *)&fd->simple.frc;
+	dpaa2_dump_print("FRC faicfdv: %d\r\n", frc->faicfdv);
+	dpaa2_dump_print("FRC faswov: %d\r\n", frc->faswov);
+	dpaa2_dump_print("FRC faiadv: %d\r\n", frc->faiadv);
+	dpaa2_dump_print("FRC faprv: %d\r\n", frc->faprv);
+	dpaa2_dump_print("FRC faeadv: %d\r\n", frc->faeadv);
+	dpaa2_dump_print("FRC fasv: %d\r\n", frc->fasv);
+
+	sum = &frc->psr_sum.sum;
+	sum_l = &sum->sum_l;
+	dpaa2_dump_print("FRC Check sum err: %d\r\n", sum->checksum_err);
+	dpaa2_dump_print("FRC vlan: %d\r\n", sum->vlan);
+	if (sum_l->non_ip.non_ip == DPAA2_PSR_SUMMARY_NONIP) {
+		dpaa2_dump_print("FRC NON IP %s detected, l2: %d\r\n",
+			sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_ARP ?
+			"arp" :
+			sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_NONIP_PTP ?
+			"ptp" : "",
+			sum_l->non_ip.l2);
+	} else if (sum_l->l4_ext.l3 == DPAA2_PSR_SUMMARY_L4_EXT) {
+		dpaa2_dump_print("FRC L4 ext %s (%d) detected\r\n",
+			sum_l->l4_ext.ip == DPAA2_PSR_SUMMARY_IPV4 ?
+			"ipv4" : "ipv6", sum_l->l4_ext.l4_ext);
+	} else {
+		if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_IP_FRAG)
+			l4_nm = "fragment";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_ICMP)
+			l4_nm = "icmp";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_IPSEC_ESP)
+			l4_nm = "IPSec ESP";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_TCP)
+			l4_nm = "tcp";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_SCTP)
+			l4_nm = "sctp";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_UDP)
+			l4_nm = "udp";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_PTP)
+			l4_nm = "ptp";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_UDP_ESP_IKE)
+			l4_nm = "udp/esp/ike";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_GTPU)
+			l4_nm = "gtpu";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_GTPC)
+			l4_nm = "gtpc";
+		else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_VXLAN)
+			l4_nm = "vxlan";
 		else
-			faf_bits[i].name = "Check RM for this unusual frame";
-	}
-
-	DPAA2_PR_PRINT("Frame Annotation Flags:\r\n");
-	for (i = 0; i < faf_bit_len; i++) {
-		byte_pos = i / 8 + DPAA2_FAFE_PSR_OFFSET;
-		bit_pos = i % 8;
-		if (fapr->pr[byte_pos] & (1 << (7 - bit_pos))) {
-			DPAA2_PR_PRINT("FAF bit %d : %s\r\n",
-				faf_bits[i].position, faf_bits[i].name);
-			if (i == FAF_VXLAN_FRAM)
-				vxlan = 1;
-			else if (i == FAFE_ECPRI_FRAM)
-				ecpri = 1;
-		}
-	}
-
-	if (vxlan) {
-		vxlan_in_eth.dst_addr.addr_bytes[0] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR0_OFFSET];
-		vxlan_in_eth.dst_addr.addr_bytes[1] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR1_OFFSET];
-		vxlan_in_eth.dst_addr.addr_bytes[2] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR2_OFFSET];
-		vxlan_in_eth.dst_addr.addr_bytes[3] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR3_OFFSET];
-		vxlan_in_eth.dst_addr.addr_bytes[4] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR4_OFFSET];
-		vxlan_in_eth.dst_addr.addr_bytes[5] =
-			fapr->pr[DPAA2_VXLAN_IN_DADDR5_OFFSET];
-
-		vxlan_in_eth.src_addr.addr_bytes[0] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR0_OFFSET];
-		vxlan_in_eth.src_addr.addr_bytes[1] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR1_OFFSET];
-		vxlan_in_eth.src_addr.addr_bytes[2] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR2_OFFSET];
-		vxlan_in_eth.src_addr.addr_bytes[3] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR3_OFFSET];
-		vxlan_in_eth.src_addr.addr_bytes[4] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR4_OFFSET];
-		vxlan_in_eth.src_addr.addr_bytes[5] =
-			fapr->pr[DPAA2_VXLAN_IN_SADDR5_OFFSET];
-
-		vxlan_in_eth.ether_type =
-			fapr->pr[DPAA2_VXLAN_IN_TYPE_OFFSET];
-		vxlan_in_eth.ether_type =
-			vxlan_in_eth.ether_type << 8;
-		vxlan_in_eth.ether_type |=
-			fapr->pr[DPAA2_VXLAN_IN_TYPE_OFFSET + 1];
-
-		if (vxlan_in_eth.ether_type == RTE_ETHER_TYPE_VLAN)
-			vxlan_vlan = 1;
-		DPAA2_PR_PRINT("VXLAN inner eth:\r\n");
-		DPAA2_PR_PRINT("dst addr: ");
-		for (i = 0; i < RTE_ETHER_ADDR_LEN; i++) {
-			if (i != 0)
-				DPAA2_PR_PRINT(":");
-			DPAA2_PR_PRINT("%02x",
-				vxlan_in_eth.dst_addr.addr_bytes[i]);
-		}
-		DPAA2_PR_PRINT("\r\n");
-		DPAA2_PR_PRINT("src addr: ");
-		for (i = 0; i < RTE_ETHER_ADDR_LEN; i++) {
-			if (i != 0)
-				DPAA2_PR_PRINT(":");
-			DPAA2_PR_PRINT("%02x",
-				vxlan_in_eth.src_addr.addr_bytes[i]);
-		}
-		DPAA2_PR_PRINT("\r\n");
-		DPAA2_PR_PRINT("type: 0x%04x\r\n",
-			vxlan_in_eth.ether_type);
-		if (vxlan_vlan) {
-			vxlan_vlan_tci = fapr->pr[DPAA2_VXLAN_IN_TCI_OFFSET];
-			vxlan_vlan_tci = vxlan_vlan_tci << 8;
-			vxlan_vlan_tci |=
-				fapr->pr[DPAA2_VXLAN_IN_TCI_OFFSET + 1];
-
-			DPAA2_PR_PRINT("vlan tci: 0x%04x\r\n",
-				vxlan_vlan_tci);
-		}
+			l4_nm = "";
+		dpaa2_dump_print("FRC %s(%d) %s(%d) detected\r\n",
+			sum_l->l4.l3 == DPAA2_PSR_SUMMARY_IPV4 ?
+			"ipv4" : "ipv6", sum_l->l4.l3,
+			l4_nm, sum_l->l4.l4);
 	}
 
-	if (ecpri)
-		dpaa2_print_ecpri(fapr);
+	dpaa2_dump_print("FRC FAFE bit0~3: %d%d%d%d\r\n",
+		sum->fafe0, sum->fafe1, sum->fafe2, sum_l->l4.fafe3);
 }
 
 static inline void
-dpaa2_print_parse_result(struct dpaa2_annot_hdr *annotation)
+dpaa2_print_parse_result(const struct dpaa2_annot_hdr *annotation,
+	int is_sp)
 {
-	struct dpaa2_fapr_array fapr;
-	struct dpaa2_fapr_field_info
-		fapr_fields[sizeof(support_dump_fields) /
-		sizeof(struct dpaa2_fapr_field_info)];
-	uint64_t len, i;
-
-	memcpy(&fapr, &annotation->word3, DPAA2_FAPR_SIZE);
-	for (i = 0; i < (DPAA2_FAPR_SIZE / 8); i++)
-		fapr.pr_64[i] = rte_cpu_to_be_64(fapr.pr_64[i]);
-
-	memcpy(fapr_fields, support_dump_fields,
-		sizeof(support_dump_fields));
-
-	for (i = 0;
-		i < sizeof(fapr_fields) /
-		sizeof(struct dpaa2_fapr_field_info);
-		i++) {
-		if (!strcmp(fapr_fields[i].name, NEXT_HEADER_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_NXTHDR_OFFSET];
-			fapr_fields[i].value = fapr_fields[i].value << 8;
-			fapr_fields[i].value |=
-				fapr.pr[DPAA2_PR_NXTHDR_OFFSET + 1];
-		} else if (!strcmp(fapr_fields[i].name, ETH_OFF_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_ETH_OFF_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, VLAN_TCI_OFF_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_TCI_OFF_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, LAST_ENTRY_OFF_NAME)) {
-			fapr_fields[i].value =
-				fapr.pr[DPAA2_PR_LAST_ETYPE_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, L3_OFF_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_L3_OFF_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, L4_OFF_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_L4_OFF_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, L5_OFF_NAME)) {
-			fapr_fields[i].value = fapr.pr[DPAA2_PR_L5_OFF_OFFSET];
-		} else if (!strcmp(fapr_fields[i].name, NEXT_HEADER_OFF_NAME)) {
-			fapr_fields[i].value =
-				fapr.pr[DPAA2_PR_NXTHDR_OFF_OFFSET];
+	struct dpaa2_annot_hdr annot_convert;
+	uint64_t annot_size = sizeof(struct dpaa2_annot_hdr), offset = 0;
+	uint64_t *word;
+	const struct dpaa2_psr_result_parse *psr;
+	const struct dpaa2_fas_parse *fas;
+
+	rte_memcpy(&annot_convert, annotation, sizeof(struct dpaa2_annot_hdr));
+	while (annot_size) {
+		word = (uint64_t *)&annot_convert + offset;
+		*word = rte_cpu_to_be_64(*word);
+		offset++;
+		annot_size -= sizeof(uint64_t);
+	}
+	fas = (const void *)&annotation->word1;
+	psr = (const void *)&annot_convert.word3;
+
+	if (fas->discard)
+		dpaa2_dump_print("FAS discard\r\n");
+	if (fas->macsec)
+		dpaa2_dump_print("FAS MACSEC present\r\n");
+	if (fas->ptp)
+		dpaa2_dump_print("FAS PTP present\r\n");
+	if (fas->multicast)
+		dpaa2_dump_print("FAS Multicast present\r\n");
+	if (fas->broadcast)
+		dpaa2_dump_print("FAS Broadcast present\r\n");
+	if (fas->kse)
+		dpaa2_dump_print("FAS Invalid key or key size error\r\n");
+	if (fas->eofhe)
+		dpaa2_dump_print("FAS extract out of frame header\r\n");
+	if (fas->mnle)
+		dpaa2_dump_print("FAS Max number of chained lookups reached\r\n");
+	if (fas->tide)
+		dpaa2_dump_print("FAS Invalid table ID\r\n");
+	if (fas->piee)
+		dpaa2_dump_print("FAS Policer Initialization Entry Error\r\n");
+	if (fas->fle)
+		dpaa2_dump_print("FAS Frame Length Error\r\n");
+	if (fas->fpe)
+		dpaa2_dump_print("FAS Frame physical Error\r\n");
+	if (fas->pte)
+		dpaa2_dump_print("FAS Parser terminate early\r\n");
+	if (fas->isp)
+		dpaa2_dump_print("FAS Invalid SP instruction is encountered\r\n");
+	if (fas->phe)
+		dpaa2_dump_print("FAS Error during parsing\r\n");
+	if (fas->ble)
+		dpaa2_dump_print("FAS block limit is exceeded\r\n");
+	if (fas->l3cv)
+		dpaa2_dump_print("FAS L3 checksum validation is performed\r\n");
+	if (fas->l3ce)
+		dpaa2_dump_print("FAS L3 checksum error detected\r\n");
+	if (fas->l4cv)
+		dpaa2_dump_print("FAS L4 checksum validation is performed\r\n");
+	if (fas->l4ce)
+		dpaa2_dump_print("FAS L4 checksum error detected\r\n");
+	dpaa2_dump_print("FAS IFPID:%d PPID:%d, status:%02x\r\n",
+		fas->ifpid, fas->ppid, fas->status);
+
+	/** FAF error dump.*/
+	if (psr->word3.faf_l_be.arp_err)
+		dpaa2_dump_print("FAF ARP error detected\r\n");
+	if (psr->word3.faf_l_be.mpls_err)
+		dpaa2_dump_print("FAF MPLS error detected\r\n");
+	if (psr->word3.faf_l_be.pppoe_ppp_err)
+		dpaa2_dump_print("FAF PPPOE/PPP error detected\r\n");
+	if (psr->word3.faf_l_be.vlan_err)
+		dpaa2_dump_print("FAF vLAN error detected\r\n");
+	if (psr->word3.faf_l_be.llc_snap_err)
+		dpaa2_dump_print("FAF LLC/SNAP error detected\r\n");
+	if (psr->word3.faf_l_be.eth_err)
+		dpaa2_dump_print("FAF Ethernet error detected\r\n");
+	if (psr->word3.faf_l_be.psr_err)
+		dpaa2_dump_print("FAF Parser error detected\r\n");
+	if (psr->word3.faf_l_be.spsr_err)
+		dpaa2_dump_print("FAF Soft Parser error detected\r\n");
+	if (psr->word3.faf_l_be.vxlan_err)
+		dpaa2_dump_print("FAF VXLan error detected\r\n");
+	if (psr->word4.faf_h_be.esp_err)
+		dpaa2_dump_print("FAF ESP error detected\r\n");
+	if (psr->word4.faf_h_be.gtp_err)
+		dpaa2_dump_print("FAF GTP error detected\r\n");
+	if (psr->word4.faf_h_be.l4_spsr_err)
+		dpaa2_dump_print("FAF L4 soft Parser error detected\r\n");
+	if (psr->word4.faf_h_be.sctp_err)
+		dpaa2_dump_print("FAF SCTP error detected\r\n");
+	if (psr->word4.faf_h_be.ipsec_err)
+		dpaa2_dump_print("FAF IPSec error detected\r\n");
+	if (psr->word4.faf_h_be.tcp_err)
+		dpaa2_dump_print("FAF TCP error detected\r\n");
+	if (psr->word4.faf_h_be.udp_err)
+		dpaa2_dump_print("FAF UDP error detected\r\n");
+	if (psr->word4.faf_h_be.l3_spsr_err)
+		dpaa2_dump_print("FAF L3 soft Parser error detected\r\n");
+	if (psr->word4.faf_h_be.gre_err)
+		dpaa2_dump_print("FAF GRE error detected\r\n");
+	if (psr->word4.faf_h_be.min_encp_err)
+		dpaa2_dump_print("FAF Min.Encap error detected\r\n");
+	if (psr->word4.faf_h_be.ip_n_err)
+		dpaa2_dump_print("FAF IP.n error detected\r\n");
+	if (psr->word4.faf_h_be.ip_1_err)
+		dpaa2_dump_print("FAF IP.1 error detected\r\n");
+	if (psr->word4.faf_h_be.l2_spsr_err)
+		dpaa2_dump_print("FAF L2 soft parser error detected\r\n");
+
+	dpaa2_dump_print("Next Header: %04x\r\n",
+		rte_be_to_cpu_16(psr->word3.nxthdr));
+
+	if (is_sp) {
+		if (psr->word3.fafe.ecpri.ecpri) {
+			dpaa2_dump_print("FAFE ECPRI present, msg: %d\r\n",
+				psr->word8.nxthdr_frag_off);
+		} else if (psr->word3.fafe.rocev2_tunnel.rocev2) {
+			dpaa2_dump_print("FAFE ROCEV2 present\r\n");
+		} else if (psr->word3.fafe.rocev2_tunnel.geneve) {
+			dpaa2_dump_print("FAFE GENEVE present\r\n");
+		} else {
+			if (psr->word3.fafe.rocev2_tunnel.in_vlan)
+				dpaa2_dump_print("FAFE TUNNEL vLAN present\r\n");
+			if (psr->word3.fafe.rocev2_tunnel.in_ipv4)
+				dpaa2_dump_print("FAFE TUNNEL IPv4 present\r\n");
+			if (psr->word3.fafe.rocev2_tunnel.in_ipv6)
+				dpaa2_dump_print("FAFE TUNNEL IPv6 present\r\n");
+			if (psr->word3.fafe.rocev2_tunnel.in_udp)
+				dpaa2_dump_print("FAFE TUNNEL UDP present\r\n");
+			if (psr->word3.fafe.rocev2_tunnel.in_tcp)
+				dpaa2_dump_print("FAFE TUNNEL TCP present\r\n");
 		}
+	} else {
+		dpaa2_dump_print("FAFE: 0x%02x\r\n", psr->word3.fafe.fafe_8b);
 	}
 
-	len = sizeof(fapr_fields) / sizeof(struct dpaa2_fapr_field_info);
-	DPAA2_PR_PRINT("Parse Result:\r\n");
-	for (i = 0; i < len; i++) {
-		DPAA2_PR_PRINT("%21s : 0x%02x\r\n",
-			fapr_fields[i].name, fapr_fields[i].value);
+	/** FAF popular protocol dump.*/
+	if (psr->word3.faf_l_be.arp)
+		dpaa2_dump_print("FAF ARP Present\r\n");
+	if (psr->word3.faf_l_be.mac)
+		dpaa2_dump_print("FAF Ethernet MAC Present\r\n");
+	if (psr->word3.faf_l_be.vxlan)
+		dpaa2_dump_print("FAF VXLan Present\r\n");
+	if (psr->word3.faf_l_be.ike)
+		dpaa2_dump_print("FAF IKE Present\r\n");
+	if (psr->word3.faf_l_be.ptp)
+		dpaa2_dump_print("FAF PTP Present\r\n");
+	if (psr->word4.faf_h_be.gtp)
+		dpaa2_dump_print("FAF GTP Present\r\n");
+	if (psr->word4.faf_h_be.sctp)
+		dpaa2_dump_print("FAF SCTP Present\r\n");
+	if (psr->word4.faf_h_be.ipsec)
+		dpaa2_dump_print("FAF IPSec Present\r\n");
+	if (psr->word4.faf_h_be.ipsec_esp)
+		dpaa2_dump_print("FAF IPSec ESP Present\r\n");
+	if (psr->word4.faf_h_be.ipsec_ah)
+		dpaa2_dump_print("FAF IPSec AH Present\r\n");
+	if (psr->word4.faf_h_be.gre)
+		dpaa2_dump_print("FAF GRE Present\r\n");
+	if (psr->word4.faf_h_be.icmp)
+		dpaa2_dump_print("FAF ICMP Present\r\n");
+	if (psr->word4.faf_h_be.ipv6_1)
+		dpaa2_dump_print("FAF IPv6 Present\r\n");
+	if (psr->word4.faf_h_be.ipv6_n)
+		dpaa2_dump_print("FAF last IPv6 Present\r\n");
+	if (psr->word4.faf_h_be.ipv4_1)
+		dpaa2_dump_print("FAF IPv4 Present\r\n");
+	if (psr->word4.faf_h_be.ipv4_n)
+		dpaa2_dump_print("FAF last IPv4 Present\r\n");
+	if (psr->word4.faf_h_be.ip_1_opt)
+		dpaa2_dump_print("FAF IP Present\r\n");
+	if (psr->word4.faf_h_be.ip_1_init_frag)
+		dpaa2_dump_print("FAF IP first fragment Present\r\n");
+	if (psr->word4.faf_h_be.ip_1_frag)
+		dpaa2_dump_print("FAF IP fragment Present\r\n");
+	if (psr->word4.faf_h_be.tcp)
+		dpaa2_dump_print("FAF TCP Present\r\n");
+	if (psr->word4.faf_h_be.udp)
+		dpaa2_dump_print("FAF UDP Present\r\n");
+
+	dpaa2_dump_print("Parser result eth header offset: %02x\r\n",
+		psr->word5.eth_off);
+	dpaa2_dump_print("Parser result TCI1 offset: %02x\r\n",
+		psr->word5.vlan_tci_1_off);
+	dpaa2_dump_print("Parser result last eth type offset: %02x\r\n",
+		psr->word5.last_etype_off);
+	dpaa2_dump_print("Parser result l3 header offset: %02x\r\n",
+		psr->word6.l3_off);
+	dpaa2_dump_print("Parser result l4 header offset: %02x\r\n",
+		psr->word6.l4_off);
+	dpaa2_dump_print("Parser result l5 header offset: %02x\r\n",
+		psr->word6.l5_off);
+	dpaa2_dump_print("Parser result next header offset: %02x\r\n",
+		psr->word7.nxthdr_off);
+
+	if (is_sp) {
+		if (psr->word3.fafe.ecpri.ecpri)
+			dpaa2_print_ecpri_parse_result(psr);
+		else if (psr->word3.fafe.rocev2_tunnel.rocev2)
+			dpaa2_print_rocev2_parse_result(psr);
+		else if (psr->word3.fafe.rocev2_tunnel.geneve)
+			dpaa2_print_geneve_parse_result(psr);
+		else if (psr->word3.faf_l_be.vxlan)
+			dpaa2_print_vxlan_parse_result(psr);
 	}
-	dpaa2_print_faf(&fapr);
 }
-
-#endif
+#endif /* _DPAA2_PARSE_DUMP_H */
diff --git a/drivers/net/dpaa2/dpaa2_parser_decode.h b/drivers/net/dpaa2/dpaa2_parser_decode.h
new file mode 100644
index 0000000000..d55e092159
--- /dev/null
+++ b/drivers/net/dpaa2/dpaa2_parser_decode.h
@@ -0,0 +1,450 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ *
+ *   Copyright 2022-2026 NXP
+ *
+ */
+
+#ifndef _DPAA2_PARSER_DECODE_H
+#define _DPAA2_PARSER_DECODE_H
+
+#include <rte_ether.h>
+
+#include "dpaa2_pmd_logs.h"
+
+#define ROCEV2_DEST_QP_SIZE	3
+
+#define DPAA2_PSR_SUMMARY_NONIP 6
+#define DPAA2_PSR_SUMMARY_ARP 3
+#define DPAA2_PSR_SUMMARY_NONIP_PTP 4
+#define DPAA2_PSR_SUMMARY_MPLS 6
+
+#define DPAA2_PSR_SUMMARY_L4_EXT 2
+#define DPAA2_PSR_SUMMARY_IPV4 0
+#define DPAA2_PSR_SUMMARY_IPV6 1
+
+#define DPAA2_PSR_SUMMARY_GRE_IPV4 0
+#define DPAA2_PSR_SUMMARY_GRE_IPV4_UDP_TCP 1
+#define DPAA2_PSR_SUMMARY_GRE_IPV6 2
+#define DPAA2_PSR_SUMMARY_GRE_IPV6_UDP_TCP 3
+
+#define DPAA2_PSR_SUMMARY_IP_FRAG 1
+#define DPAA2_PSR_SUMMARY_ICMP 3
+#define DPAA2_PSR_SUMMARY_IPSEC_ESP 5
+#define DPAA2_PSR_SUMMARY_TCP 14
+#define DPAA2_PSR_SUMMARY_SCTP 15
+#define DPAA2_PSR_SUMMARY_UDP 16
+#define DPAA2_PSR_SUMMARY_PTP 18
+#define DPAA2_PSR_SUMMARY_UDP_ESP_IKE 19
+#define DPAA2_PSR_SUMMARY_GTPU 20
+#define DPAA2_PSR_SUMMARY_GTPC 21
+#define DPAA2_PSR_SUMMARY_VXLAN 27
+
+#define DPAA2_PSR_SUMMARY_L4_BIT_SIZE 5
+#define DPAA2_PSR_SUMMARY_L3_BIT_SIZE 2
+
+#define DPAA2_PSR_SUMMARY_L4_EXT_BIT_SIZE 4
+#define DPAA2_PSR_SUMMARY_L4_EXT_IP_BIT_SIZE 1
+#define DPAA2_PSR_SUMMARY_L4_EXT_L3_BIT_SIZE 2
+
+#define DPAA2_PSR_SUMMARY_NON_IP_L2_BIT_SIZE 4
+#define DPAA2_PSR_SUMMARY_NON_IP_NON_IP_BIT_SIZE 3
+
+union __rte_packed_begin dpaa2_psr_summary_l {
+	struct {
+		uint8_t l4:DPAA2_PSR_SUMMARY_L4_BIT_SIZE;
+		uint8_t l3:DPAA2_PSR_SUMMARY_L3_BIT_SIZE;
+		uint8_t fafe3:1;
+	} l4;
+	struct {
+		uint8_t l4_ext:DPAA2_PSR_SUMMARY_L4_EXT_BIT_SIZE;
+		uint8_t ip:DPAA2_PSR_SUMMARY_L4_EXT_IP_BIT_SIZE;
+		uint8_t l3:DPAA2_PSR_SUMMARY_L4_EXT_L3_BIT_SIZE;
+		uint8_t fafe3:1;
+	} l4_ext;
+	struct {
+		uint8_t l2:DPAA2_PSR_SUMMARY_NON_IP_L2_BIT_SIZE;
+		uint8_t non_ip:DPAA2_PSR_SUMMARY_NON_IP_NON_IP_BIT_SIZE;
+		uint8_t fafe3:1;
+	} non_ip;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_psr_summary {
+	union dpaa2_psr_summary_l sum_l;
+	uint8_t vlan:2;
+	uint8_t l2_l2_ext:2;
+	uint8_t fafe2:1;
+	uint8_t fafe1:1;
+	uint8_t fafe0:1;
+	uint8_t checksum_err:1;
+} __rte_packed_end;
+
+union __rte_packed_begin dpaa2_psr_sum_16b {
+	uint16_t sum_16b;
+	struct dpaa2_psr_summary sum;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_ingress_frc {
+	uint32_t rsv0:10;
+
+	uint32_t faicfdv:1;
+	uint32_t faswov:1;
+	uint32_t faiadv:1;
+	uint32_t faprv:1;
+	uint32_t faeadv:1;
+	uint32_t fasv:1;
+	union dpaa2_psr_sum_16b psr_sum;
+} __rte_packed_end;
+
+/* Frame annotation status */
+struct __rte_packed_begin dpaa2_fas_parse {
+	uint32_t status:8;
+	uint32_t ppid:6;
+	uint32_t rsv4:2;
+	uint32_t ifpid:12;
+	uint32_t rsv3:4;
+	uint32_t l4ce:1;
+	uint32_t l4cv:1;
+	uint32_t l3ce:1;
+	uint32_t l3cv:1;
+	uint32_t ble:1;
+	uint32_t phe:1;
+	uint32_t isp:1;
+	uint32_t pte:1;
+	uint32_t rsv2:4;
+	uint32_t fpe:1;
+	uint32_t fle:1;
+	uint32_t piee:1;
+	uint32_t tide:1;
+	uint32_t mnle:1;
+	uint32_t eofhe:1;
+	uint32_t kse:1;
+	uint32_t rsv1:6;
+	uint32_t broadcast:1;
+	uint32_t multicast:1;
+	uint32_t ptp:1;
+	uint32_t rsv0:2;
+	uint32_t macsec:1;
+	uint32_t discard:1;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_sp_fafe_ecpri {
+	uint8_t reserved:2;
+	uint8_t msg_type_bit2:1;
+	uint8_t msg_type_bit1:1;
+	uint8_t msg_type_bit0:1;
+	uint8_t non_used:2;
+	uint8_t ecpri:1; /**Always 1, FRC FAFE0*/
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_sp_fafe_rocev2_tunnel {
+	uint8_t in_vlan:1;
+	uint8_t in_udp:1;
+	uint8_t in_tcp:1;
+	uint8_t in_ipv6:1;
+	uint8_t in_ipv4:1; /**FRC FAFE3*/
+	uint8_t geneve:1; /**FRC FAFE2*/
+	uint8_t rocev2:1; /**FRC FAFE1*/
+	uint8_t non_used:1;
+} __rte_packed_end;
+
+union __rte_packed_begin dpaa2_sp_fafe_parse {
+	struct dpaa2_sp_fafe_ecpri ecpri;
+	struct dpaa2_sp_fafe_rocev2_tunnel rocev2_tunnel;
+	uint8_t fafe_8b;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_faf_l_parse_be {
+	uint32_t ike:1;
+	uint32_t eth_slow:1;
+	uint32_t vxlan_err:1;
+	uint32_t vxlan:1;
+	uint32_t ptp:1;
+	uint32_t vlan_prio:1;
+	uint32_t gtp_prim:1;
+	uint32_t i6_r_hdr2:1;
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
+	uint32_t gre_eth:1;
+	uint32_t vlan_n:1;
+	uint32_t vlan_1:1;
+	uint32_t llc_snap_err:1;
+	uint32_t unknown_llc_oui:1;
+	uint32_t llc_snap:1;
+	uint32_t eth_err:1;
+	uint32_t fip:1;
+
+	uint32_t arp_err:1;
+	uint32_t arp:1;
+	uint32_t mpls_err:1;
+	uint32_t mpls_n:1;
+	uint32_t mpls_1:1;
+	uint32_t pppoe_ppp_err:1;
+	uint32_t pppoe_ppp:1;
+	uint32_t vlan_err:1;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_faf_h_parse_be {
+	uint32_t ipv4_n_unicast:1;
+	uint32_t ipv4_n:1;
+	uint32_t ipv4_1_broadcast:1;
+	uint32_t ipv4_1_multicast:1;
+	uint32_t ipv4_1_unicast:1;
+	uint32_t ipv4_1:1;
+	uint32_t l2_spsr_err:1;
+	uint32_t l2_unknown:1;
+
+	uint32_t ipv6_n_multicast:1;
+	uint32_t ipv6_n_unicast:1;
+	uint32_t ipv6_n:1;
+	uint32_t ipv6_1_multicast:1;
+	uint32_t ipv6_1_unicast:1;
+	uint32_t ipv6_1:1;
+	uint32_t ipv4_n_broadcast:1;
+	uint32_t ipv4_n_multicast:1;
+
+	uint32_t ip_n_frag:1;
+	uint32_t ip_n_unknown:1;
+	uint32_t ip_n_opt:1;
+	uint32_t ip_1_err:1;
+	uint32_t ip_1_init_frag:1;
+	uint32_t ip_1_frag:1;
+	uint32_t ip_1_unknown:1;
+	uint32_t ip_1_opt:1;
+
+	uint32_t min_encp_s:1;
+	uint32_t min_encp:1;
+	uint32_t ip_n_err:1;
+	uint32_t udp_light:1;
+	uint32_t icmp_v6:1;
+	uint32_t igmp:1;
+	uint32_t icmp:1;
+	uint32_t ip_n_init_frag:1;
+
+	uint32_t udp_err:1;
+	uint32_t udp:1;
+	uint32_t l3_spsr_err:1;
+	uint32_t l3_unknown:1;
+	uint32_t gre_err:1;
+	uint32_t gre_k:1;
+	uint32_t gre:1;
+	uint32_t min_encp_err:1;
+
+	uint32_t ipsec_ah:1;
+	uint32_t ipsec_esp:1;
+	uint32_t ipsec:1;
+	uint32_t tcp_err:1;
+	uint32_t tcp_3_5:1;
+	uint32_t tcp_6_11:1;
+	uint32_t tcp_opt:1;
+	uint32_t tcp:1;
+
+	uint32_t gtp:1;
+	uint32_t l4_spsr_err:1;
+	uint32_t l4_unknown:1;
+	uint32_t dccp_err:1;
+	uint32_t dccp:1;
+	uint32_t sctp_err:1;
+	uint32_t sctp:1;
+	uint32_t ipsec_err:1;
+
+	uint32_t i6_r_hdr1:1;
+	uint32_t l5_spsr:1;
+	uint32_t capwap_data:1;
+	uint32_t capwap_ctl:1;
+	uint32_t iscsi:1;
+	uint32_t esp_err:1;
+	uint32_t esp:1;
+	uint32_t gtp_err:1;
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_ecpri_msg_rm_access {
+#if RTE_BYTE_ORDER == RTE_LITTLE_ENDIAN
+	uint32_t ele_id:16;		/**< Element ID */
+	uint32_t rr:4;			/**< Req/Resp */
+	uint32_t rw:4;			/**< Read/Write */
+	uint32_t rma_id:8;		/**< Remote Memory Access ID */
+#elif RTE_BYTE_ORDER == RTE_BIG_ENDIAN
+	uint32_t rma_id:8;		/**< Remote Memory Access ID */
+	uint32_t rw:4;			/**< Read/Write */
+	uint32_t rr:4;			/**< Req/Resp */
+	uint32_t ele_id:16;		/**< Element ID */
+#endif
+} __rte_packed_end;
+
+union __rte_packed_begin dpaa2_sp_ecpri_msg {
+	struct rte_ecpri_msg_iq_data type0;
+	struct rte_ecpri_msg_bit_seq type1;
+	struct rte_ecpri_msg_rtc_ctrl type2;
+	struct rte_ecpri_msg_bit_seq type3;
+	struct dpaa2_ecpri_msg_rm_access type4;
+	struct rte_ecpri_msg_delay_measure type5;
+	struct rte_ecpri_msg_remote_reset type6;
+	struct rte_ecpri_msg_event_ind type7;
+} __rte_packed_end;
+
+#define DPAA2_SP_PSR_CTX_LEN 5
+
+struct __rte_packed_begin dpaa2_sp_rocev2 {
+	uint8_t opcode;
+	uint8_t dest_qp[ROCEV2_DEST_QP_SIZE];
+} __rte_packed_end;
+
+struct __rte_packed_begin dpaa2_sp_geneve {
+	rte_be16_t protocol;
+	uint8_t geneve_vni[3];
+} __rte_packed_end;
+
+struct dpaa2_psr_result_word3 {
+	rte_be16_t nxthdr;
+	union dpaa2_sp_fafe_parse fafe;
+	uint8_t rsv;
+	struct dpaa2_faf_l_parse_be faf_l_be;
+};
+
+struct dpaa2_psr_result_word4 {
+	struct dpaa2_faf_h_parse_be faf_h_be;
+};
+
+struct dpaa2_psr_result_word5 {
+	union {
+		struct {
+			uint8_t shim_off1;
+			uint8_t shim_off2;
+		};
+		rte_be16_t vxlan_vlan_tci;
+	};
+	uint8_t ip_1_pid_off;
+	uint8_t eth_off;
+	union {
+		uint8_t llc_snap_off;
+		uint8_t vxlan_in_daddr0;
+	};
+	uint8_t vlan_tci_1_off;
+	union {
+		uint8_t vlan_tci_n_off;
+		uint8_t vxlan_in_daddr1;
+	};
+	uint8_t last_etype_off;
+};
+
+struct dpaa2_psr_result_word6 {
+	union {
+		uint8_t pppoe_off;
+		uint8_t vxlan_in_daddr2;
+	};
+	union {
+		uint8_t mpls_1_off;
+		uint8_t vxlan_in_daddr3;
+	};
+	union {
+		uint8_t mpls_n_off;
+		uint8_t vxlan_in_daddr4;
+	};
+	uint8_t l3_off;
+	union {
+		uint8_t ip_n_off;
+		uint8_t vxlan_in_daddr5;
+	};
+	union {
+		uint8_t gre_off;
+		uint8_t vxlan_in_saddr0;
+	};
+	uint8_t l4_off;
+	uint8_t l5_off;
+};
+
+struct dpaa2_psr_result_word7 {
+	union {
+		uint8_t route_hdr1_off;
+		uint8_t vxlan_in_saddr1;
+	};
+	union {
+		uint8_t route_hdr2_off;
+		uint8_t vxlan_in_saddr2;
+	};
+	uint8_t nxthdr_off;
+	union {
+		uint8_t ipv6_frag_off;
+		uint8_t vxlan_in_saddr3;
+	};
+	rte_be16_t gross_running_sum;
+	rte_be16_t running_sum;
+};
+
+struct dpaa2_psr_result_word8 {
+	uint8_t psr_err;
+	union {
+		uint8_t nxthdr_frag_off;
+		uint8_t vxlan_in_saddr4;
+	};
+	union {
+		uint8_t ip_n_pid_off;
+		uint8_t vxlan_in_saddr5;
+	};
+	union __rte_packed_begin {
+		uint8_t sp_psr_ctx[DPAA2_SP_PSR_CTX_LEN];
+		struct __rte_packed_begin {
+			uint8_t vxlan_vni[3];
+			rte_be16_t vxlan_eth_type;
+		} __rte_packed_end;
+		union dpaa2_sp_ecpri_msg ecpri_msg;
+		struct dpaa2_sp_rocev2 rocev2;
+		struct dpaa2_sp_geneve geneve;
+	} __rte_packed_end;
+};
+
+struct __rte_packed_begin dpaa2_psr_result_parse {
+	struct dpaa2_psr_result_word3 word3;
+	struct dpaa2_psr_result_word4 word4;
+	struct dpaa2_psr_result_word5 word5;
+	struct dpaa2_psr_result_word6 word6;
+	struct dpaa2_psr_result_word7 word7;
+	struct dpaa2_psr_result_word8 word8;
+} __rte_packed_end;
+
+/* Set by SP for vxlan distribution start*/
+#define DPAA2_VXLAN_IN_TCI_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word5.vxlan_vlan_tci)
+#define DPAA2_VXLAN_IN_DADDR0_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word5.vxlan_in_daddr0)
+#define DPAA2_VXLAN_IN_DADDR1_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word5.vxlan_in_daddr1)
+#define DPAA2_VXLAN_IN_DADDR2_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word6.vxlan_in_daddr2)
+#define DPAA2_VXLAN_IN_DADDR3_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word6.vxlan_in_daddr3)
+#define DPAA2_VXLAN_IN_DADDR4_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word6.vxlan_in_daddr4)
+#define DPAA2_VXLAN_IN_DADDR5_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word6.vxlan_in_daddr5)
+
+#define DPAA2_VXLAN_IN_SADDR0_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word6.vxlan_in_saddr0)
+#define DPAA2_VXLAN_IN_SADDR1_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word7.vxlan_in_saddr1)
+#define DPAA2_VXLAN_IN_SADDR2_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word7.vxlan_in_saddr2)
+#define DPAA2_VXLAN_IN_SADDR3_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word7.vxlan_in_saddr3)
+#define DPAA2_VXLAN_IN_SADDR4_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word8.vxlan_in_saddr4)
+#define DPAA2_VXLAN_IN_SADDR5_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word8.vxlan_in_saddr5)
+
+#define DPAA2_VXLAN_VNI_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word8.vxlan_vni[0])
+#define DPAA2_VXLAN_IN_TYPE_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word8.vxlan_eth_type)
+/* Set by SP for vxlan distribution end*/
+
+#define DPAA2_ECPRI_MSG_OFFSET \
+	offsetof(struct dpaa2_psr_result_parse, word8.ecpri_msg)
+#endif /* _DPAA2_PARSER_DECODE_H */
diff --git a/drivers/net/dpaa2/dpaa2_pmd_logs.h b/drivers/net/dpaa2/dpaa2_pmd_logs.h
index 28c9bed1ae..d50b28a20b 100644
--- a/drivers/net/dpaa2/dpaa2_pmd_logs.h
+++ b/drivers/net/dpaa2/dpaa2_pmd_logs.h
@@ -1,10 +1,17 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2017 NXP
+ * Copyright 2017-2026 NXP
  */
 
 #ifndef _DPAA2_PMD_LOGS_H_
 #define _DPAA2_PMD_LOGS_H_
 
+#include <stdarg.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_log.h>
+
 extern int dpaa2_logtype_pmd;
 #define RTE_LOGTYPE_DPAA2_NET dpaa2_logtype_pmd
 
@@ -36,4 +43,13 @@ extern int dpaa2_logtype_pmd;
 #define DPAA2_PMD_DP_WARN(fmt, ...) \
 	DPAA2_PMD_DP_LOG(WARNING, fmt, ## __VA_ARGS__)
 
+static inline __rte_format_printf(1, 2) void
+dpaa2_dump_print(const char *fmt, ...)
+{
+	va_list ap;
+
+	va_start(ap, fmt);
+	rte_vlog(RTE_LOG_NOTICE, dpaa2_logtype_pmd, fmt, ap);
+	va_end(ap);
+}
 #endif /* _DPAA2_PMD_LOGS_H_ */
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 344b838dc3..93a829e33a 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -26,7 +26,7 @@
 #include "dpaa2_pmd_logs.h"
 #include "dpaa2_ethdev.h"
 #include "base/dpaa2_hw_dpni_annot.h"
-#include "dpaa2_parse_dump.h"
+#include "dpaa2_parser_decode.h"
 
 static inline uint32_t __rte_hot
 dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
@@ -60,9 +60,6 @@ dpaa2_dev_rx_parse_new(struct rte_mbuf *m, const struct qbman_fd *fd,
 			(struct dpaa2_annot_hdr *)hw_annot_addr;
 	uint32_t flc_lo, tc, flow;
 
-	if (unlikely(dpaa2_print_parser_result))
-		dpaa2_print_parse_result(annotation);
-
 	m->packet_type = RTE_PTYPE_UNKNOWN;
 	switch (frc) {
 	case DPAA2_PKT_TYPE_ETHER:
@@ -295,9 +292,6 @@ dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 	else if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_L4CV))
 		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
 
-	if (unlikely(dpaa2_print_parser_result))
-		dpaa2_print_parse_result(annotation);
-
 	if (dpaa2_enable_ts[mbuf->port]) {
 		*dpaa2_timestamp_dynfield(mbuf) = annotation->word2;
 		mbuf->ol_flags |= dpaa2_timestamp_rx_dynflag;
@@ -431,7 +425,7 @@ eth_fd_to_mbuf(const struct qbman_fd *fd,
 	rte_mbuf_refcnt_set(mbuf, 1);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	rte_mempool_check_cookies(rte_mempool_from_obj((void *)mbuf),
-			(void **)&mbuf, 1, 1);
+		(void **)&mbuf, 1, 1);
 #endif
 
 	/* Parse the packet */
@@ -731,6 +725,7 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 	uint32_t lcore_id = rte_lcore_id();
 	void *v_addr, *hw_annot_addr;
 	struct dpaa2_fas *fas;
+	uint32_t fas_status;
 	struct rte_mbuf *mbuf;
 	char title[32];
 
@@ -787,21 +782,24 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 		v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 		hw_annot_addr = (void *)((size_t)v_addr + DPAA2_FD_PTA_SIZE);
 		fas = hw_annot_addr;
+		fas_status = fas->status;
+
+		if (dpaa2_print_parser_result)
+			dpaa2_dev_rx_print_parser_result(priv, fd);
+		else
+			dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
 
 		if (DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg)
 			mbuf = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 		else
 			mbuf = eth_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 
-		if (!dpaa2_print_parser_result) {
-			/** Don't print parse result twice.*/
-			dpaa2_print_parse_result(hw_annot_addr);
-		}
+		dpaa2_dev_rx_print_mbuf_result(priv, mbuf, dpaa2_q);
 
 		DPAA2_PMD_ERR("Err pkt on port[%d]:", eth_data->port_id);
 		DPAA2_PMD_ERR("FD offset: %d, FD err: %x, FAS status: %x",
 			DPAA2_GET_FD_OFFSET(fd), DPAA2_GET_FD_ERR(fd),
-			fas->status);
+			fas_status);
 
 		if (mbuf) {
 			__rte_mbuf_sanity_check(mbuf, 1);
@@ -855,13 +853,8 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 
 	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
 
-	/* the error-queue drain runs on the regular portal (DPAA2_PER_LCORE_PORTAL);
-	 * the channel/interrupt path owns the ethrx portal, so skip it there
-	 */
-	if (!by_channel) {
-		if (unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
-			dump_err_pkts(priv->rx_err_vq);
-	}
+	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
+		dump_err_pkts(priv->rx_err_vq);
 
 	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
 		ret = dpaa2_affine_qbman_ethrx_swp();
@@ -967,6 +960,8 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 			dpaa2_dev_prefetch_next_psr(dq_storage);
 
 		fd = qbman_result_DQ_fd(dq_storage);
+		dpaa2_dev_rx_print_parser_result(priv, fd);
+
 		if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
 			bufs[num_rx] = eth_sg_fd_to_mbuf(fd, eth_data->port_id, priv->svr_family);
 		else
@@ -977,6 +972,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 				*dpaa2_timestamp_dynfield(bufs[num_rx]);
 		}
 #endif
+		dpaa2_dev_rx_print_mbuf_result(priv, bufs[num_rx], dpaa2_q);
 
 		dq_storage++;
 		num_rx++;
@@ -1047,7 +1043,9 @@ dpaa2_dev_process_parallel_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
+	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	qbman_swp_dqrr_consume(swp, dq);
 }
@@ -1073,7 +1071,9 @@ dpaa2_dev_process_atomic_event(struct qbman_swp *swp __rte_unused,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
+	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	dqrr_index = qbman_get_dqrr_idx(dq);
 	*dpaa2_seqn(ev->mbuf) = dqrr_index + 1;
@@ -1102,7 +1102,9 @@ dpaa2_dev_process_ordered_event(struct qbman_swp *swp,
 	ev->queue_id = rxq->ev.queue_id;
 	ev->priority = rxq->ev.priority;
 
+	dpaa2_dev_rx_print_parser_result(priv, fd);
 	ev->mbuf = eth_fd_to_mbuf(fd, rxq->eth_data->port_id, priv->svr_family);
+	dpaa2_dev_rx_print_mbuf_result(priv, ev->mbuf, rxq);
 
 	*dpaa2_seqn(ev->mbuf) = DPAA2_ENQUEUE_FLAG_ORP;
 	*dpaa2_seqn(ev->mbuf) |= qbman_result_DQ_odpid(dq) << DPAA2_EQCR_OPRID_SHIFT;
@@ -1127,6 +1129,9 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	struct dpaa2_dev_priv *priv = eth_data->dev_private;
 
+	/* the error-queue drain runs on the regular portal (DPAA2_PER_LCORE_PORTAL);
+	 * the channel/interrupt path owns the ethrx portal, so skip it there
+	 */
 	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
 		dump_err_pkts(priv->rx_err_vq);
 
@@ -1214,6 +1219,8 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 				dpaa2_dev_prefetch_next_psr(dq_storage);
 
 			fd = qbman_result_DQ_fd(dq_storage);
+			dpaa2_dev_rx_print_parser_result(priv, fd);
+
 			if (unlikely(DPAA2_FD_GET_FORMAT(fd) == qbman_fd_sg))
 				bufs[num_rx] = eth_sg_fd_to_mbuf(fd,
 							eth_data->port_id, priv->svr_family);
@@ -1227,6 +1234,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 				*dpaa2_timestamp_dynfield(bufs[num_rx]);
 		}
 #endif
+			dpaa2_dev_rx_print_mbuf_result(priv, bufs[num_rx], dpaa2_q);
 
 			dq_storage++;
 			num_rx++;
-- 
2.43.0


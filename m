Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F19606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:43 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EFE9040A77;
	Sat, 19 Dec 2026 11:22:57 +0100 (CET)
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by mails.dpdk.org (Postfix) with ESMTPS id 8689B40E2E
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:56 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675746t8adabfbf
X-QQ-Originating-IP: 99rGQp0L/0CqyQsMOUFETBFbQ81qBlWicHy3GKGm9dg=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14397492738686500819
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 23/26] net/rnpgbe: add Tx VLAN insertion
Date: Sat, 19 Dec 2026 18:21:26 +0800
Message-ID: <AE4521BAE45A7B6C+20261219102129.927297-24-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MUe2PhP7Eq79Y8NbTFDMrYQj7b2na+gjCuGBA/QLGz8qeWxyl/5bHq4h
 A5Ql0ft/nHTsaOs32TqDQI7VjLD+XfaXUd87c7AFw6UP8IghvRwCKyZ7ueKVFVUPOaW3uvO
 ypjFnIRMzBMmvVtZ1LjlEyca2iz11mCYa88BxTFO7Rxl00qbVNIfP1oMukqgiMDoJBU4Iye
 Nyy54Ao79qdjSzCK+fmzSAhLi1XQpJ4vw1neLcqHAheLt/pF1VlW1lgSZScUv4pC2QWKoHI
 zm9uhhfEdRXf78hft8k506mow/aYXQIXnxgvnm+NggYrilrNXZrJmeUEGTqhP5HsqKPK9xS
 NmKheS9UHWCJM1bRM5e9t+DJZOvKYeNV3qlfXqLxjY8doTw8/GKwptxOOXSdleuy7iGI906
 tBuMaeb/pvlowpIChja3cRTjTLXnVRvFnlib6BnMb55PzViA0CxAF2VF43PeFNjHPFiSA+b
 Xgb0D2H2DalbDz+53h3Cfk2pJRCYczc+jteGyekoGjlAGHJUNPmws8rNqw3u2oxJ4+UQi4I
 tHxDKDdY5gYNU13RANRNf01gEqFQRGLgTjApgoJTwi6mviEtx2kIbtmxOLBqzohdXdlu/tP
 Ki36Qaddo6r5wl9qASHpODHhlRs/BlreNo3QZQQZfBIJ/v/wwnGINQdWtkZh9OL7Kp79yuf
 5ip+GGLo09FYE9ELrXQp/kbcR+Xl+jQ88bdJZlPKthNGk+G83WFsouaXOCwx4NzTr5nIeAl
 uzeYskriP1Aojjz4ulkJyW56znV7NFnsN9YRSdefZ6TGsIegjcNrapXCpS4whmguHGE+pfs
 xxoz6hv4DIh7zCp8LYFrgXbK8xyKnCI3C0gw9yB9ET/gqWkQMDhmrJfRakmNBuANq5z26AP
 R3fH37PHh8bjfdtVkfs7zgsCFD5F+bWRrYj7NyvkWJcm9xEVSqAzetflEdohOMFU2KbxSlN
 sPupVKo3b35SGRdkqVoWfcY6HmYDect3z9PP00PxR5WQ1lksAezfhQICCH5LI59SJg6uYr+
 VOf3e8FAtIQ8LnDAgYTLQ3XT7wvRWCrjUO4x6gL5ZI/aQcf/oXecPZtmKNfZxfRM0MGlpqS
 qBPau6IFHA8IF6asut+iDTY1hL1IOif+g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Encode the VLAN tag and insertion command on the first descriptor
of each tagged packet.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/rnpgbe.rst          |  2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c |  3 +-
 drivers/net/rnpgbe/rnpgbe_rxtx.c    | 67 +++++++++++++++++++++++++++--
 drivers/net/rnpgbe/rnpgbe_rxtx.h    |  4 ++
 4 files changed, 71 insertions(+), 5 deletions(-)

diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index e41d4b83b1..c13382846c 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -94,6 +94,8 @@ controls VLAN filtering and stripping. Rx packet type parsing reports
 ``RTE_PTYPE_L2_ETHER_VLAN`` when a VLAN header is detected. Deeper L3/L4
 packet types are not reported by this PMD. Applications can query these
 types with ``rte_eth_dev_get_supported_ptypes``.
+
+The Tx datapath supports VLAN insertion.
 For ports reported as SGMII by firmware, set ``link_speeds`` to zero
 to advertise all supported modes or select a subset of 10 Mbps and
 100 Mbps half- and full-duplex
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index 040494e61f..277cfbd33c 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -31,7 +31,8 @@
 #define RNPGBE_RX_OFFLOAD_CAPA (RTE_ETH_RX_OFFLOAD_RSS_HASH | \
 		RTE_ETH_RX_OFFLOAD_VLAN_FILTER | \
 		RTE_ETH_RX_OFFLOAD_VLAN_STRIP | RTE_ETH_RX_OFFLOAD_SCATTER)
-#define RNPGBE_TX_OFFLOAD_CAPA RTE_ETH_TX_OFFLOAD_MULTI_SEGS
+#define RNPGBE_TX_OFFLOAD_CAPA (RTE_ETH_TX_OFFLOAD_VLAN_INSERT | \
+		RTE_ETH_TX_OFFLOAD_MULTI_SEGS)
 
 static int rnpgbe_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
 static int rnpgbe_rx_scatter_setup(struct rte_eth_dev *dev);
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index 4557c211d6..be4945d9c5 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -9,6 +9,7 @@
 #include <rte_cycles.h>
 #include <rte_ether.h>
 #include <rte_io.h>
+#include <rte_ip.h>
 #include <rte_malloc.h>
 
 #include "base/rnpgbe_dma.h"
@@ -97,6 +98,58 @@ rnpgbe_rx_parse_vlan(struct rte_mbuf *mbuf, uint32_t status)
 	}
 }
 
+static inline uint16_t
+rnpgbe_tx_vlan_cmd(const struct rte_mbuf *mbuf)
+{
+	if ((mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) == 0)
+		return 0;
+
+	return RNPGBE_TX_DESC_VLAN |
+		(RNPGBE_TX_DESC_VLAN_INSERT << RNPGBE_TX_DESC_VLAN_ACTION_SHIFT);
+}
+
+static inline uint16_t
+rnpgbe_tx_header_len(const struct rte_mbuf *mbuf)
+{
+	uint16_t l2_len = mbuf->l2_len;
+	uint16_t l3_len = mbuf->l3_len;
+	uint16_t ether_type;
+	const struct rte_ether_hdr *eth_hdr;
+
+	if (l2_len != 0 || l3_len != 0)
+		goto encode;
+	if (mbuf->data_len < sizeof(*eth_hdr))
+		return 0;
+
+	eth_hdr = rte_pktmbuf_mtod(mbuf, const struct rte_ether_hdr *);
+	l2_len = sizeof(*eth_hdr);
+	ether_type = rte_be_to_cpu_16(eth_hdr->ether_type);
+	if (ether_type == RTE_ETHER_TYPE_VLAN) {
+		const struct rte_vlan_hdr *vlan_hdr;
+
+		if (mbuf->data_len < sizeof(*eth_hdr) + sizeof(*vlan_hdr))
+			return 0;
+		vlan_hdr = (const struct rte_vlan_hdr *)(eth_hdr + 1);
+		l2_len += sizeof(*vlan_hdr);
+		ether_type = rte_be_to_cpu_16(vlan_hdr->eth_proto);
+	}
+
+	switch (ether_type) {
+	case RTE_ETHER_TYPE_IPV4:
+		l3_len = sizeof(struct rte_ipv4_hdr);
+		break;
+	case RTE_ETHER_TYPE_IPV6:
+		l3_len = sizeof(struct rte_ipv6_hdr);
+		break;
+	default:
+		break;
+	}
+
+encode:
+	return rte_cpu_to_le_16((l3_len & UINT16_C(0x1ff)) |
+		((l2_len & UINT16_C(0x7f)) << 9));
+}
+
 int
 rnpgbe_rx_queue_release(struct rte_eth_dev *dev, struct rnpgbe_rx_queue *rxq)
 {
@@ -875,16 +928,22 @@ rnpgbe_tx_burst(void *queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 			txq->descs[index].pkt_addr =
 				rte_cpu_to_le_64(rnpgbe_dma_addr(txq->hw, iova));
 			txq->descs[index].buf_len = rte_cpu_to_le_16(segment->data_len);
-			txq->descs[index].header_len = 0;
-			txq->descs[index].vlan_tci = 0;
-			txq->descs[index].cmd = 0;
+			txq->descs[index].header_len = used == 0 &&
+				(mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) != 0 ?
+				rnpgbe_tx_header_len(mbuf) : 0;
+			txq->descs[index].vlan_tci = used == 0 ?
+				rte_cpu_to_le_16(mbuf->vlan_tci) : 0;
+			txq->descs[index].cmd = rte_cpu_to_le_16(used == 0 ?
+				rnpgbe_tx_vlan_cmd(mbuf) : 0);
 			index = (index + 1) & (txq->nb_desc - 1);
 			segment = segment->next;
 		}
 		if (segment != NULL)
 			goto invalid_packet;
 		last = (index - 1) & (txq->nb_desc - 1);
-		txq->descs[last].cmd = rte_cpu_to_le_16(RNPGBE_DESC_EOP | RNPGBE_DESC_RS);
+		txq->descs[last].cmd =
+			rte_cpu_to_le_16(rte_le_to_cpu_16(txq->descs[last].cmd) |
+			RNPGBE_DESC_EOP | RNPGBE_DESC_RS);
 		txq->sw_ring[last] = mbuf;
 		txq->last_desc[txq->next_to_use] = last;
 		txq->next_to_use = index;
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index ab905d67d8..0917f544d7 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -31,6 +31,10 @@
 #define RNPGBE_RX_EXT_ARP	(UINT32_C(1) << 4)
 #define RNPGBE_RX_DESC_VLAN	(UINT32_C(1) << 15)
 
+#define RNPGBE_TX_DESC_VLAN	(UINT16_C(1) << 15)
+#define RNPGBE_TX_DESC_VLAN_ACTION_SHIFT	13
+#define RNPGBE_TX_DESC_VLAN_INSERT	2
+
 #define RNPGBE_RX_FREE_THRESH	32
 #define RNPGBE_TX_FREE_THRESH	32
 
-- 
2.43.0


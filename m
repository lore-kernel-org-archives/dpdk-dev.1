Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50230606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 06:51:07 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 789BB40A70;
	Fri,  4 Dec 2026 07:50:43 +0100 (CET)
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com
 [115.124.28.218])
 by mails.dpdk.org (Postfix) with ESMTPS id 3C8D640693
 for <dev@dpdk.org>; Fri,  4 Dec 2026 07:50:38 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_regular_dialog|0.00391431-0.000671155-0.995415;
 FP=13292353536221413445|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033068002237; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kGTgbD._1796367035; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kGTgbD._1796367035 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 04 Dec 2026 14:50:36 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 07/11] net/nbl: support draco queue setup and release
Date: Fri,  4 Dec 2026 14:50:15 +0800
Message-ID: <20261204065020.872815-8-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204065020.872815-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261204065020.872815-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Draco Tx and Rx extended header definitions and initialize
the default Tx header when setting up a queue.

Use 16-byte Tx and Rx extended headers for Draco. Reuse the common
queue allocation and release paths.

Check at compile time that the Leonis VLAN fallback header fits
in the reserved Tx header slot.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_resource.h | 71 +++++++++++++++++++++++++++
 drivers/net/nbl/nbl_hw/nbl_txrx.c     | 24 +++++++++
 2 files changed, 95 insertions(+)

diff --git a/drivers/net/nbl/nbl_hw/nbl_resource.h b/drivers/net/nbl/nbl_hw/nbl_resource.h
index 2d4f5d629e..688dba9599 100644
--- a/drivers/net/nbl/nbl_hw/nbl_resource.h
+++ b/drivers/net/nbl/nbl_hw/nbl_resource.h
@@ -75,6 +75,49 @@ union nbl_tx_extend_head {
 		u32 l3_csum_en :1;
 		u32 rsv1 :3;
 	} leonis;
+
+	struct nbl_tx_ehdr_draco {
+		/* DW0 */
+		u32 mac_len :5;
+		u32 ip_len :5;
+		u32 l4_len :4;
+		u32 l4_type :2;
+		u32 inner_ip_type :2;
+		u32 external_ip_type :2;
+		u32 external_ip_len :5;
+		u32 l4_tunnel_len :7;
+		/* DW1 */
+		u32 l4_tunnel_type :2;
+		u32 l4s_sid :15;
+		u32 l4s_sync_ind :1;
+		u32 l4s_redun_ind :1;
+		u32 l4s_redun_head_ind :1;
+		u32 l4s_hdl_ind :1;
+		u32 l4s_pbrac_mode :1;
+		u32 rsv0 :2;
+		u32 acl_tag :8;
+		/* DW2 */
+		u32 dport_info :9;
+		u32 dport_id :9;
+#define NBL_TX_DPORT_ID_LAG_OFT_DRACO	(2)
+		u32 dport :2;
+		u32 fwd :2;
+		u32 rss_lag_en :1;
+		u32 inner_l4_csum_en :1;
+		u32 inner_l3_csum_en :1;
+		u32 outer_l4_csum_en :1;
+		u32 outer_l3_csum_en :1;
+		u32 sc_idx :3;
+		u32 sc_vld :1;
+		u32 mc_en :1;
+		/* DW3 */
+		u32 vlan_tag :16;
+		u32 vlan_etype :1;
+#define NBL_TX_VLAN_ETYPE_0X8100	(0)
+#define NBL_TX_VLAN_ETYPE_0X88A8	(1)
+		u32 vlan_vld :1;
+		u32 rsv1 :14;
+	} draco;
 };
 
 union nbl_rx_extend_head {
@@ -108,6 +151,34 @@ union nbl_rx_extend_head {
 		u32 rsv2 :4;
 		u32 num_buffers :8;
 	} leonis;
+	struct nbl_rx_ehdr_draco {
+		/* DW0 */
+		/* 0x0:eth, 0x1:host, 0x2:emp, 0x3:bmc */
+		u32 sport :2;
+		u32 dport_info :9;
+		/* sport = 0, sport_id[3:0] = eth id,
+		 * sport = 1, sport_id[9:0] = host vsi_id,
+		 */
+		u32 sport_id :9;
+		u32 ptype :8;
+		u32 checksum_report :4;
+		/* DW1 */
+		u32 checksum_status :1;
+		u32 rsv0 :2;
+		u32 l4s_sid :11;
+		u32 l4s_hdl_ind :1;
+		u32 l4s_tcp_offset :14;
+		u32 l4s_resync_ind :1;
+		u32 l4s_check_ind :1;
+		u32 l4s_dec_ind :1;
+		/* DW2 */
+		u32 error_code :4;
+		u32 rsv1 :4;
+		u32 vlan:16;
+		u32 num_buffers :8;
+		/* DW3 */
+		u32 udf_value_l :32;
+	} draco;
 	struct nbl_rx_ehdr_common {
 		u32 dw0;
 		u32 dw1;
diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index 34e62fbb68..e0fd84807b 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -111,6 +111,13 @@ static inline u16 nbl_prep_tx_ehdr_leonis(union nbl_tx_extend_head *head, struct
 	return 0;
 }
 
+static inline u16 nbl_prep_tx_ehdr_draco(union nbl_tx_extend_head *head, struct rte_mbuf *mbuf)
+{
+	RTE_SET_USED(head);
+	RTE_SET_USED(mbuf);
+	return 0;
+}
+
 static int nbl_res_txrx_start_tx_ring(void *priv,
 				      struct nbl_start_tx_ring_param *param,
 				      u64 *dma_addr)
@@ -125,6 +132,7 @@ static int nbl_res_txrx_start_tx_ring(void *priv,
 	const struct rte_memzone *net_hdr_mz;
 	char vq_hdr_name[NBL_VQ_HDR_NAME_MAXSIZE];
 	struct nbl_tx_ehdr_leonis ext_hdr = {0};
+	struct nbl_tx_ehdr_draco draco_hdr = {0};
 	uint64_t offloads;
 	u32 size;
 
@@ -149,6 +157,15 @@ static int nbl_res_txrx_start_tx_ring(void *priv,
 		ext_hdr.fwd = NBL_TX_FWD_TYPE_NORMAL;
 		memcpy(&tx_ring->default_hdr, &ext_hdr, sizeof(struct nbl_tx_ehdr_leonis));
 		break;
+	case NBL_DRACO_TYPE:
+		tx_ring->exthdr_len = sizeof(struct nbl_tx_ehdr_draco);
+		tx_ring->prep_tx_ehdr = nbl_prep_tx_ehdr_draco;
+		draco_hdr.mac_len = RTE_ETHER_HDR_LEN >> 1;
+		draco_hdr.ip_len = sizeof(struct rte_ipv4_hdr) >> 2;
+		draco_hdr.l4_len = sizeof(struct rte_tcp_hdr) >> 2;
+		draco_hdr.fwd = NBL_TX_FWD_TYPE_NORMAL;
+		memcpy(&tx_ring->default_hdr, &draco_hdr, sizeof(draco_hdr));
+		break;
 	default:
 		tx_ring->exthdr_len = sizeof(union nbl_tx_extend_head);
 		break;
@@ -358,6 +375,9 @@ static int nbl_res_txrx_start_rx_ring(void *priv,
 	case NBL_LEONIS_TYPE:
 		rx_ring->exthdr_len = sizeof(struct nbl_rx_ehdr_leonis);
 		break;
+	case NBL_DRACO_TYPE:
+		rx_ring->exthdr_len = sizeof(struct nbl_rx_ehdr_draco);
+		break;
 	default:
 		rx_ring->exthdr_len = sizeof(union nbl_rx_extend_head);
 	};
@@ -491,6 +511,10 @@ static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
 	rxq->next_to_use = desc_index;
 }
 
+static_assert(sizeof(struct nbl_tx_ehdr_leonis) + sizeof(struct rte_ether_hdr) +
+	      sizeof(struct rte_vlan_hdr) <= NBL_TX_HEADER_LEN,
+	      "VLAN fallback header exceeds Tx header slot size");
+
 static inline void nbl_res_txrx_vlan_insert_out_mbuf(struct rte_mbuf *tx_pkt,
 						     union nbl_tx_extend_head *u,
 						     u16 vlan_proto, u16 vlan_tci)
-- 
2.53.0


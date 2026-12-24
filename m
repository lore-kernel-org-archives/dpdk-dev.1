Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9693F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:42 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 40AED40638;
	Thu, 24 Dec 2026 03:55:31 +0100 (CET)
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
 by mails.dpdk.org (Postfix) with ESMTPS id 83D4740624
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:27 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080920t95c54311
X-QQ-Originating-IP: 7CZLPOVm3ar4TtuVXttj6uXI7gS1aaMe8Jj6kqQgYTM=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:19 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13149439432423014109
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 17/29] net/nse: add scalar packet transmission
Date: Thu, 24 Dec 2026 10:54:20 +0800
Message-Id: <20261224025432.17972-18-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MAu4Ycv3Xufao1+1+Cd/ec6oBIkZhIcCSvnhEcqUvcu5KhDZqBNsf2Pf
 EmrylrXzTaAoBv/SFnSzRxWojv9jf34SQWTnX4evLLxHa3k9Xzd6EUXR416DjiM2GJB0DMM
 1ns1sKA/LpgthM+J4CAeiPPfCo6NzpwM54HA0pIzgN8Y7cG0nPM0GmyQ0E7HcCpsc63V0ch
 mEqiNkCC7hx7LQ4JMXGNVHHllVR09yZltEfBi6KSwbigwwQX6yJFilKOZl+dgApi3vA4hsI
 +FIf724Tvt8JwzFQrN7TVvwp0iGPX0LQxrqmZVaSbuvN8Tt1qLYkrhVcuCHBWVLCHNMdohR
 s4tCdkSkhOIQi5fSh9s5Zi0rgB6n7qQkAJlX9qaX4umoTDnJG7xRNxTcHSx4pM3pRyPWzwj
 Eo5XYY0m0rMyTuQGyex19+symmbDe/Gr+WmGK/cNmEwimefJo9sO97MngYaebOlBEWZQYUc
 wg+iDnm5dxn+0Qi1KZAfo4dV5sennnyt2iCcQXBV0ZnjPe67ZoWtNnR/cm04HHhMSjWkl5V
 BXb7eefLxecmnCUObGkxGj04YIEQ3x3bHDLIACnEgTvErQWekLFOmsFiiTWhOnH20fO/cHi
 /FQqv7IPIPTmhGTd3FV/LpigtplkAv1dAfLkNP4ESixbQ+fB+Ch8/P1PDGC6TFTwLTiHrRH
 RPaXD2jTNe+4M0J2TZq9Jyub4drKE5z9ivC+how3JfNuvoI8pPmYqxkPAlPG38HkDN8Lpta
 jbR3LlnB7I3wsNgRN5M/+5j9sgG4entJeYyFG8sgdvsXYm6Ef4rDaQIAGcW0c8wyyc4cL2u
 PBLGssImA2R1mhR8BeFq43yHQN32FhvU70ljcre8pXiWDRhY0cKLJ7qjNAcxc3bck6Sjccf
 Rcwt4jUeKPfQxFLM7dc158gVQX7G+Zn+VbJpmlhUHkjQwQaqmEEL0MFJhqlyGPFVwJZ935U
 jQsZkkOKnwnUv6MDLYGmqB/yLOa+ceR6ZpIrisT7gyEHRb+EIRa/f8v43IHp+ogg2jDME24
 rG0R2EEFEexPpVlw7Df8EC5+dSKPk7yJz9BHafrEAHdXJUrH2r
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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

Implement scalar Tx paths for multi-segment packets and simple
transmission without offloads. Support descriptor writeback and
completion queue processing to reclaim transmitted buffers.

Build data and context descriptors for VLAN and QinQ insertion,
checksum offloads, tunneling and TCP/UDP segmentation. Add packet
preparation to validate offload parameters and prepare checksums.

Select the Tx burst function according to queue configuration and
provide Tx cleanup, descriptor status and burst mode callbacks.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |  10 +
 doc/guides/nics/nse.rst          |   9 +-
 drivers/net/nse/nse_ethdev.c     |  12 +
 drivers/net/nse/nse_lan_tx_rx.h  | 113 +++-
 drivers/net/nse/nse_rxtx.c       | 992 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_rxtx.h       |  65 ++
 drivers/net/nse/nse_type.h       |   1 +
 7 files changed, 1200 insertions(+), 2 deletions(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 3d310e27b1..a9242990a3 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -5,10 +5,20 @@
 ;
 [Features]
 Speed capabilities   = Y
+Fast mbuf free       = Y
+Free Tx mbuf on demand = Y
 Queue start/stop     = Y
+Burst mode info      = Y
 Buffer split on Rx   = P
 Scattered Rx         = Y
+TSO                  = Y
+L3 checksum offload  = Y
+L4 checksum offload  = Y
+Inner L3 checksum    = P
+Inner L4 checksum    = P
 Packet type parsing  = Y
+Descriptor status    = Y
 FW version           = Y
+Multiprocess aware   = Y
 Linux                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index f4a22531de..47f38903f9 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -15,7 +15,9 @@ Features
 - Multiple queues for Tx and Rx
 - Buffer split on Rx
 - Packet type information
-- Scattered and gather for RX
+- Scattered and gather for TX and RX
+- Checksum offload
+- TSO offload
 
 Configuration
 -------------
@@ -94,3 +96,8 @@ be passed as part of EAL arguments. For example,
 
   Bitmask of descriptor cache modes: ``1`` enables Tx descriptor caching,
   ``2`` enables Rx descriptor caching and ``3`` enables both.
+
+- ``lan_tx_rs`` (default **1**)
+
+  Enable Tx report status optimization. When disabled, the RS bit is set
+  on the last descriptor of every packet.
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 7a32348239..6a364e33c3 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -27,6 +27,7 @@
 #define NSE_BYPASS_SCHED_ARG		"bypass_sched"
 #define NSE_SCH_TREE_SCHEME_ARG		"sch_tree_scheme"
 #define NSE_LAN_DESC_CACHE_ARG		"lan_desc_cache"
+#define NSE_LAN_TX_RS_ARG		"lan_tx_rs"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
@@ -39,6 +40,7 @@ static const char * const nse_valid_devargs[] = {
 	NSE_BYPASS_SCHED_ARG,
 	NSE_SCH_TREE_SCHEME_ARG,
 	NSE_LAN_DESC_CACHE_ARG,
+	NSE_LAN_TX_RS_ARG,
 	NULL
 };
 
@@ -149,6 +151,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 		{ NSE_BYPASS_SCHED_ARG, parse_bool, &hw->devargs.bypass_sched},
 		{ NSE_SCH_TREE_SCHEME_ARG, parse_u32_base10, &hw->devargs.sch_tree_scheme},
 		{ NSE_LAN_DESC_CACHE_ARG, parse_u32_base10, &hw->devargs.lan_desc_cache},
+		{ NSE_LAN_TX_RS_ARG, parse_bool, &hw->devargs.lan_tx_rs},
 		{ NULL, NULL, NULL }
 	};
 
@@ -163,6 +166,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	hw->devargs.bypass_sched = 0;
 	hw->devargs.sch_tree_scheme = NSE_SCH_TREE_SCHEME_10_LAYERS;
 	hw->devargs.lan_desc_cache = NSE_LAN_DESC_CACHE_RX;
+	hw->devargs.lan_tx_rs = 1;
 
 	if (devargs == NULL)
 		return 0;
@@ -227,10 +231,14 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	dev->dev_ops = &nse_eth_dev_ops;
 	dev->rx_queue_count = nse_rx_queue_count;
 	dev->rx_descriptor_status = nse_rx_descriptor_status;
+	dev->tx_descriptor_status = nse_tx_descriptor_status;
 	dev->rx_pkt_burst = nse_recv_pkts;
+	dev->tx_pkt_burst = nse_xmit_pkts;
+	dev->tx_pkt_prepare = nse_prep_pkts;
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
 		nse_set_rx_function(dev);
+		nse_set_tx_function(dev);
 		return 0;
 	}
 
@@ -448,6 +456,7 @@ nse_dev_start(struct rte_eth_dev *dev)
 		return -EIO;
 
 	nse_set_rx_function(dev);
+	nse_set_tx_function(dev);
 
 	ret = nse_start_queues(dev);
 	if (ret)
@@ -804,10 +813,12 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.rx_queue_release = nse_dev_rx_queue_release,
 	.tx_queue_setup = nse_dev_tx_queue_setup,
 	.tx_queue_release = nse_dev_tx_queue_release,
+	.tx_done_cleanup = nse_tx_done_cleanup,
 	.buffer_split_supported_hdr_ptypes_get = nse_buffer_split_supported_hdr_ptypes_get,
 	.rxq_info_get = nse_dev_rxq_info_get,
 	.txq_info_get = nse_dev_txq_info_get,
 	.rx_burst_mode_get = nse_rx_burst_mode_get,
+	.tx_burst_mode_get = nse_tx_burst_mode_get,
 	.fw_version_get = nse_fw_version_get,
 };
 
@@ -825,6 +836,7 @@ RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_BYPASS_SCHED_ARG "=<0|1>"
 			      NSE_SCH_TREE_SCHEME_ARG "=<8|10>"
 			      NSE_LAN_DESC_CACHE_ARG "=<1|2|3>"
+			      NSE_LAN_TX_RS_ARG "=<0|1>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_lan_tx_rx.h b/drivers/net/nse/nse_lan_tx_rx.h
index c5c8a5082f..4015eb5203 100644
--- a/drivers/net/nse/nse_lan_tx_rx.h
+++ b/drivers/net/nse/nse_lan_tx_rx.h
@@ -377,7 +377,109 @@ struct __rte_packed_begin nse_tx_desc {
 } __rte_packed_end;
 
 /* @nse_tx_desc.cmd_type_offset_bsz */
-#define NSE_TXD_DD			BIT_ULL(0)
+#define NSE_TXD_DD				BIT_ULL(0)
+#define NSE_TXD_DTYPE_S				1
+#define NSE_TXD_DTYPE_M				BIT_ULL(1)
+#define NSE_TXD_L4TYPE_NONE			NSE_S(0x0ULL, 0x3ULL, 2)
+#define NSE_TXD_L4TYPE_TCP			NSE_S(0x1ULL, 0x3ULL, 2)
+#define NSE_TXD_L4TYPE_SCTP			NSE_S(0x2ULL, 0x3ULL, 2)
+#define NSE_TXD_L4TYPE_UDP			NSE_S(0x3ULL, 0x3ULL, 2)
+#define NSE_TXD_IIPT_NONE			NSE_S(0x0ULL, 0x3ULL, 4)
+#define NSE_TXD_IIPT_IPV6			NSE_S(0x1ULL, 0x3ULL, 4)
+#define NSE_TXD_IIPT_IPV4_NO_CSUM		NSE_S(0x2ULL, 0x3ULL, 4)
+#define NSE_TXD_IIPT_IPV4_CSUM			NSE_S(0x3ULL, 0x3ULL, 4)
+#define NSE_TXD_L4LEN(v)			NSE_S((v), 0xFULL, 6)
+#define NSE_TXD_L4LEN_MAX_IN_DWORD		0xF
+#define NSE_TXD_L4LEN_MAX_IN_BYTE		0x3C
+#define NSE_TXD_EOP				BIT_ULL(10)
+#define NSE_TXD_RS				BIT_ULL(11)
+#define NSE_TXD_L4CSUM				BIT_ULL(12)
+#define NSE_TXD_RSV_1				BIT_ULL(13)
+#define NSE_TXD_LOCAL_DATA			BIT_ULL(14)
+#define NSE_TXD_CC				BIT_ULL(15)
+#define NSE_TXD_TLEN(v)				NSE_S((v), 0x3FFFFULL, 16)
+#define NSE_TXD_MACLEN(v)			NSE_S((v), 0x7FULL, 34)
+#define NSE_TXD_CTX_MACLEN_MAX_IN_WORD		0x7F
+#define NSE_TXD_CTX_MACLEN_MAX_IN_BYTE		0xFE
+#define NSE_TXD_IPLEN(v)			NSE_S((v), 0x7FULL, 41)
+#define NSE_TXD_IPLEN_MAX_IN_DWORD		0x7F
+#define NSE_TXD_IPLEN_MAX_IN_BYTE		0x1FC
+#define NSE_TXD_RSV_2_S				48
+#define NSE_TXD_RSV_2_M				NSE_M(0x3ULL, 48)
+#define NSE_TXD_BSIZE(v)			NSE_S((v), 0x3FFFULL, 50)
+
+/* Tx Context Descriptor */
+struct __rte_packed_begin nse_tx_ctx_desc {
+	__le32 tunneling_params;
+	__le16 l2tag2;
+	__le16 control;
+	__le64 qw1;
+} __rte_packed_end;
+
+#define NSE_TXD_CTX_EIPT_NONE			NSE_S(0x0, 0x3, 0)
+#define NSE_TXD_CTX_EIPT_IPV6			NSE_S(0x1, 0x3, 0)
+#define NSE_TXD_CTX_EIPT_IPV4_NO_CSUM		NSE_S(0x2, 0x3, 0)
+#define NSE_TXD_CTX_EIPT_IPV4_CSUM		NSE_S(0x3, 0x3, 0)
+#define NSE_TXD_CTX_EIPLEN(v)			NSE_S((v), 0x7F, 2)
+#define NSE_TXD_CTX_EIPLEN_MAX_IN_DWORD		0x7F
+#define NSE_TXD_CTX_EIPLEN_MAX_IN_BYTE		0x1FC
+#define NSE_TXD_CTX_L4TUNT_NONE			NSE_S(0x0, 0x3, 9)
+#define NSE_TXD_CTX_L4TUNT_UDP			NSE_S(0x1, 0x3, 9)
+#define NSE_TXD_CTX_L4TUNT_GRE			NSE_S(0x2, 0x3, 9)
+#define NSE_TXD_CTX_L4TUNT_RSV			NSE_S(0x3, 0x3, 9)
+#define NSE_TXD_CTX_L4TUNLE(v)			NSE_S((v), 0x7F, 12)
+#define NSE_TXD_CTX_L4TUNLEN_MAX_IN_WORD	0x7F
+#define NSE_TXD_CTX_L4TUNLEN_MAX_IN_BYTE	0xFE
+#define NSE_TXD_CTX_DECTTL_S			19
+#define NSE_TXD_CTX_DECTTL_M			NSE_M(0xF, 19)
+#define NSE_TXD_CTX_L4T_CS_S			23
+#define NSE_TXD_CTX_L4T_CS_M			BIT(23)
+#define NSE_TXD_CTX_TSEC_S			0
+#define NSE_TXD_CTX_TSEC_M			BIT(0)
+#define NSE_TXD_CTX_PORTID_S			1
+#define NSE_TXD_CTX_PORTID_M			NSE_M(0x3, 1)
+#define NSE_TXD_CTX_CRCP_S			4
+#define NSE_TXD_CTX_CRCP_M			BIT(4)
+#define NSE_TXD_CTX_TLS_S			5
+#define NSE_TXD_CTX_TLS_M			BIT(5)
+#define NSE_TXD_CTX_TX_MD_S			6
+#define NSE_TXD_CTX_TX_MD_M			NSE_M(0xF, 6)
+#define NSE_TXD_CTX_TSYN_REG_S			10
+#define NSE_TXD_CTX_TSYN_REG_M			NSE_M(0x3F, 10)
+#define NSE_TXD_CTX_DTYPE_S			1
+#define NSE_TXD_CTX_DTYPE_M			BIT_ULL(1)
+#define NSE_TXQ_CTX_PORT_VLD_S			2
+#define NSE_TXQ_CTX_PORT_VLD_M			BIT_ULL(2)
+#define NSE_TXQ_CTX_PORT_LOCK_S			3
+#define NSE_TXQ_CTX_PORT_LOCK_M			BIT_ULL(3)
+#define NSE_TXD_CTX_TSO_S			4
+#define NSE_TXD_CTX_TSO_M			BIT_ULL(4)
+#define NSE_TXD_CTX_TSYN_S			5
+#define NSE_TXD_CTX_TSYN_M			BIT_ULL(5)
+#define NSE_TXD_CTX_IL2TAG2			BIT_ULL(6)
+#define NSE_TXD_CTX_IL2TAG_IL2H_S		7
+#define NSE_TXD_CTX_IL2TAG_IL2H_M		BIT_ULL(7)
+#define NSE_TXD_CTX_SWITCH_NONE			NSE_S(0x0ULL, 0x3ULL, 8)
+#define NSE_TXD_CTX_SWITCH_UPLINK		NSE_S(0x1ULL, 0x3ULL, 8)
+#define NSE_TXD_CTX_SWITCH_LOCAL		NSE_S(0x2ULL, 0x3ULL, 8)
+#define NSE_TXD_CTX_SWITCH_VSI			NSE_S(0x3ULL, 0x3ULL, 8)
+#define NSE_TXD_CTX_DEST_QUEUE_VLD_S		10
+#define NSE_TXD_CTX_DEST_QUEUE_VLD_M		BIT_ULL(10)
+#define NSE_TXD_CTX_DEST_QUEUE_S		11
+#define NSE_TXD_CTX_DEST_QUEUE_M		NSE_M(0x3FFULL, 11)
+#define NSE_TXD_CTX_DEST_VSI_S			21
+#define NSE_TXD_CTX_DEST_VSI_M			NSE_M(0xFFULL, 21)
+#define NSE_TXD_CTX_L2TAG1(v)			NSE_S((v), 0xFFFFULL, 30)
+#define NSE_TXD_CTX_IL2TAG1			BIT_ULL(46)
+#define NSE_TXD_CTX_MSS(v)			NSE_S((v), 0x3FFFULL, 50)
+#define NSE_TXD_CTX_MSS_MIN			88
+#define NSE_TXD_CTX_MSS_MAX			8088
+
+/* Values used with NSE_TXD_DTYPE_S or NSE_TXD_CTX_DTYPE_S. */
+enum nse_tx_desc_dtype_value {
+	NSE_TX_DESC_DTYPE_DATA		= 0x0ULL,
+	NSE_TX_DESC_DTYPE_CTX		= 0x1ULL,
+};
 
 /*****************************************************************************
  * LAN TXQ Context
@@ -573,6 +675,15 @@ struct __rte_packed_begin nse_lan_txcq_desc {
 	__le32 data;
 } __rte_packed_end;
 
+#define NSE_LAN_TXCQD_TXQ_ID(v)			NSE_G((v), 0x3FF, 0)
+#define NSE_LAN_TXCQD_GENERATION(v)		NSE_G((v), 0x1, 15)
+#define NSE_LAN_TXCQD_TX_HEAD(v)		NSE_G((v), 0x1FFF, 16)
+#define NSE_LAN_TXCQD_COMPLETION_TYPE_S		29
+#define NSE_LAN_TXCQD_COMPLETION_TYPE_M		NSE_M(0x7, 29)
+#define NSE_LAN_TXCQD_COMPLETION_TYPE_ITR	0x0
+#define NSE_LAN_TXCQD_COMPLETION_TYPE_RS	0x1
+
+
 /*****************************************************************************
  * LAN TXCQ Context
  *****************************************************************************/
diff --git a/drivers/net/nse/nse_rxtx.c b/drivers/net/nse/nse_rxtx.c
index ae16012dd2..24da518aef 100644
--- a/drivers/net/nse/nse_rxtx.c
+++ b/drivers/net/nse/nse_rxtx.c
@@ -5,6 +5,7 @@
 #include <rte_mbuf.h>
 #include <rte_mbuf_ptype.h>
 #include <rte_prefetch.h>
+#include <rte_net.h>
 
 #include "nse_type.h"
 #include "nse_ethdev.h"
@@ -1544,6 +1545,31 @@ nse_rx_descriptor_status(void *rx_queue, u16 offset)
 	return RTE_ETH_RX_DESC_AVAIL;
 }
 
+int
+nse_tx_descriptor_status(void *tx_queue, u16 offset)
+{
+	struct nse_tx_queue *txq = tx_queue;
+	u32 desc;
+
+	if (unlikely(offset >= txq->nb_tx_desc))
+		return -EINVAL;
+
+	desc = txq->tx_tail + offset;
+	/* go to next desc that has the RS bit */
+	desc = ((desc + txq->tx_rs_thresh - 1) / txq->tx_rs_thresh) *
+		txq->tx_rs_thresh;
+	if (desc >= txq->nb_tx_desc) {
+		desc -= txq->nb_tx_desc;
+		if (desc >= txq->nb_tx_desc)
+			desc -= txq->nb_tx_desc;
+	}
+
+	if (le64_to_cpu(txq->tx_ring[desc].cmd_type_offset_bsz) & NSE_TXD_DD)
+		return RTE_ETH_TX_DESC_DONE;
+
+	return RTE_ETH_TX_DESC_FULL;
+}
+
 static inline void
 nse_rxd_to_vlan_tci(struct rte_mbuf *mb, union nse_rx_desc *rxd)
 {
@@ -2310,3 +2336,969 @@ nse_rx_burst_mode_get(struct rte_eth_dev *dev, __rte_unused u16 queue_id,
 
 	return ret;
 }
+
+static int
+nse_xmit_cleanup_by_dd(struct nse_tx_queue *txq)
+{
+	volatile struct nse_tx_desc *txd = txq->tx_ring;
+	u16 last_desc_cleaned = txq->last_desc_cleaned;
+	struct nse_tx_entry *sw_ring = txq->sw_ring;
+	u16 nb_tx_desc = txq->nb_tx_desc;
+	u16 desc_to_clean_to;
+	u16 nb_tx_to_clean;
+
+	/* Determine the last descriptor needing to be cleaned */
+	desc_to_clean_to = (u16)(last_desc_cleaned + txq->tx_rs_thresh);
+	if (desc_to_clean_to >= nb_tx_desc)
+		desc_to_clean_to = (u16)(desc_to_clean_to - nb_tx_desc);
+
+	/* Check to make sure the last descriptor to clean is done */
+	desc_to_clean_to = sw_ring[desc_to_clean_to].last_id;
+	if (!(txd[desc_to_clean_to].cmd_type_offset_bsz &
+	    cpu_to_le64(NSE_TXD_DD))) {
+		PMD_TX_LOG(DEBUG, "TX descriptor %4u is not done "
+			   "(port=%d queue=%d) value=0x%" PRIx64,
+			   desc_to_clean_to,
+			   txq->port_id, txq->queue_id,
+			   txd[desc_to_clean_to].cmd_type_offset_bsz);
+		/* Failed to clean any descriptors */
+		return -1;
+	}
+
+	/* Figure out how many descriptors will be cleaned */
+	if (last_desc_cleaned > desc_to_clean_to)
+		nb_tx_to_clean = (u16)((nb_tx_desc - last_desc_cleaned) +
+				       desc_to_clean_to);
+	else
+		nb_tx_to_clean = (u16)(desc_to_clean_to - last_desc_cleaned);
+
+	/* The last descriptor to clean is done, so that means all the
+	 * descriptors from the last descriptor that was cleaned
+	 * up to the last descriptor with the RS bit set
+	 * are done. Only reset the threshold descriptor.
+	 */
+	txd[desc_to_clean_to].cmd_type_offset_bsz = 0;
+
+	/* Update the txq to reflect the last descriptor that was cleaned */
+	txq->last_desc_cleaned = desc_to_clean_to;
+	txq->nb_tx_free = (u16)(txq->nb_tx_free + nb_tx_to_clean);
+
+	return 0;
+}
+
+static int
+nse_xmit_cleanup_by_txcq_one_cqd(struct nse_tx_queue *txq, u32 cqd)
+{
+	u16 cqd_txq_q_index = (u16)NSE_LAN_TXCQD_TXQ_ID(cqd);
+	u16 cqd_txq_head = (u16)NSE_LAN_TXCQD_TX_HEAD(cqd);
+	struct nse_tx_entry *sw_ring = txq->sw_ring;
+	u16 nb_tx_desc = txq->nb_tx_desc;
+	u16 last_desc_cleaned;
+	u16 desc_to_clean_to;
+	u16 nb_tx_to_clean;
+	int ret = -1;
+
+	if (cqd_txq_q_index != txq->queue_id) {
+		PMD_TX_LOG(DEBUG,
+			   "[%s] BAD case: cqd_txq_q_index=%d, txq->queue_id=%d",
+			   __func__, cqd_txq_q_index, txq->queue_id);
+		return -1;
+	}
+
+	while (1) {
+		nb_tx_to_clean = 0;
+
+		last_desc_cleaned = txq->last_desc_cleaned;
+
+		desc_to_clean_to = (u16)(last_desc_cleaned + txq->tx_rs_thresh);
+		if (desc_to_clean_to >= nb_tx_desc)
+			desc_to_clean_to = (u16)(desc_to_clean_to - nb_tx_desc);
+
+		desc_to_clean_to = sw_ring[desc_to_clean_to].last_id;
+
+		if (last_desc_cleaned < desc_to_clean_to) {
+			/* Without wrap, a head inside this range is not done. */
+			if (cqd_txq_head >= last_desc_cleaned &&
+			    cqd_txq_head <= desc_to_clean_to)
+				break;
+
+			nb_tx_to_clean = (u16)(desc_to_clean_to - last_desc_cleaned);
+			ret = 0;
+		} else {
+			/* With wrap, the head must be between the two endpoints. */
+			if (cqd_txq_head >= last_desc_cleaned ||
+			    cqd_txq_head <= desc_to_clean_to)
+				break;
+
+			nb_tx_to_clean = (u16)(nb_tx_desc - last_desc_cleaned + desc_to_clean_to);
+			ret = 0;
+		}
+
+		txq->last_desc_cleaned = desc_to_clean_to;
+		txq->nb_tx_free = (u16)(txq->nb_tx_free + nb_tx_to_clean);
+	}
+
+	return ret;
+}
+
+static int
+nse_xmit_cleanup_by_txcq(struct nse_vsi *vsi, struct nse_tx_queue *txq,
+			 bool one_cqd)
+{
+	volatile struct nse_lan_txcq_desc *cq_desc;
+	struct nse_txcq_queue *cq;
+	u32 cqd_generation;
+	int ret_one_cqd;
+	u32 cqd;
+	u32 ntc;
+	int ret;
+
+	cq = (struct nse_txcq_queue *)vsi->txcq_rings[txq->queue_id]->txcq;
+	ntc = cq->next_to_clean;
+	ret = -1;
+	ret_one_cqd = -1;
+
+	do {
+		cq_desc = &cq->desc[ntc];
+		cqd = le32_to_cpu(cq_desc->data);
+		cqd_generation = NSE_LAN_TXCQD_GENERATION(cqd);
+
+		if (cqd_generation == cq->generation)
+			break;
+
+		ret_one_cqd = nse_xmit_cleanup_by_txcq_one_cqd(txq, cqd);
+		if (!ret_one_cqd) /* some tx-desc are DONE */
+			ret = 0;
+
+		ntc++;
+		if (ntc == cq->count) {
+			ntc = 0;
+			cq->generation = !cq->generation;
+		}
+	} while (!one_cqd);
+
+	cq->next_to_clean = ntc;
+
+	return ret;
+}
+
+static int
+nse_xmit_cleanup(struct nse_tx_queue *txq)
+{
+	if (txq->vsi->sw_conf.lan_tx_use_cq)
+		return nse_xmit_cleanup_by_txcq(txq->vsi, txq, true);
+	else
+		return nse_xmit_cleanup_by_dd(txq);
+}
+
+/* HW requires that TX buffer size ranges from 1B up to (16K-1)B. */
+#define NSE_MAX_DATA_PER_TXD	0x3FFFULL
+
+/* Calculate the number of TX descriptors needed for each pkt */
+static inline u16
+nse_calc_pkt_desc(struct rte_mbuf *tx_pkt)
+{
+	struct rte_mbuf *txd = tx_pkt;
+	u16 count = 0;
+
+	while (txd != NULL) {
+		count += DIV_ROUND_UP(txd->data_len, NSE_MAX_DATA_PER_TXD);
+		txd = txd->next;
+	}
+
+	return count;
+}
+
+static inline void
+nse_build_tx_offload_params(struct nse_tx_offload_params *off,
+			    struct nse_tx_queue *txq, struct rte_mbuf *m,
+			    u16 *nb_desc_ctx)
+{
+	u64 cd_mss, td_tlen_tso;
+	struct nse_vsi *vsi;
+	struct nse_hw *hw;
+	u64 val64;
+
+	vsi = txq->vsi;
+	hw = vsi->hw;
+
+	*nb_desc_ctx = 0;
+
+	if (m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK)
+		val64 = m->outer_l2_len;
+	else
+		val64 = m->l2_len;
+
+	if (val64 < RTE_ETHER_HDR_LEN)
+		val64 = RTE_ETHER_HDR_LEN;
+
+	off->td_cmd_type_offset_bsz |= NSE_TXD_MACLEN(val64 >> 1);
+
+	if (m->ol_flags & RTE_MBUF_F_TX_QINQ) {
+		*nb_desc_ctx = 1;
+
+		off->tx_flags |= NSE_TX_FLAGS_VLAN_QINQ;
+
+		off->cd_qw1 |= NSE_TXD_CTX_IL2TAG2 | NSE_TXD_CTX_IL2TAG1;
+		off->cd_qw1 |= (u64)NSE_TXD_CTX_L2TAG1(m->vlan_tci);
+		off->cd_l2tag2 = m->vlan_tci_outer;
+	} else if (m->ol_flags & RTE_MBUF_F_TX_VLAN) {
+		*nb_desc_ctx = 1;
+
+		off->tx_flags |= NSE_TX_FLAGS_VLAN;
+
+		if (vsi->vlan_tx_flag & NSE_VLAN_TX_FLAG_TAG_LOC_L2TAG2) {
+			off->cd_qw1 |= NSE_TXD_CTX_IL2TAG2;
+			off->cd_l2tag2 = m->vlan_tci;
+		} else {
+			off->cd_qw1 |= NSE_TXD_CTX_IL2TAG1;
+			off->cd_qw1 |= (u64)NSE_TXD_CTX_L2TAG1(m->vlan_tci);
+		}
+	}
+
+	off->td_tlen = m->pkt_len;
+
+	if (m->ol_flags & (RTE_MBUF_F_TX_TCP_SEG | RTE_MBUF_F_TX_UDP_SEG)) {
+		*nb_desc_ctx = 1;
+
+		off->tx_flags |= NSE_TX_FLAGS_TSO;
+		off->header_len = m->l2_len + m->l3_len + m->l4_len;
+		off->header_len += (m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK) ?
+				   (m->outer_l2_len + m->outer_l3_len) : 0;
+
+		td_tlen_tso = m->pkt_len - off->header_len;
+		cd_mss = m->tso_segsz;
+
+		off->cd_qw1 |= NSE_TXD_CTX_TSO_M | NSE_TXD_CTX_MSS(cd_mss);
+
+		off->td_tlen = td_tlen_tso;
+	}
+
+	if (m->ol_flags & NSE_TX_CKSUM_OFFLOAD_MASK) {
+		if (!(off->tx_flags & NSE_TX_FLAGS_TSO))
+			off->tx_flags |= NSE_TX_FLAGS_TCSUM;
+
+		if (m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK) {
+			if (m->ol_flags & RTE_MBUF_F_TX_OUTER_IP_CKSUM)
+				off->cd_tunneling_params |= NSE_TXD_CTX_EIPT_IPV4_CSUM;
+			else if (m->ol_flags & RTE_MBUF_F_TX_OUTER_IPV4)
+				off->cd_tunneling_params |= NSE_TXD_CTX_EIPT_IPV4_NO_CSUM;
+			else if (m->ol_flags & RTE_MBUF_F_TX_OUTER_IPV6)
+				off->cd_tunneling_params |= NSE_TXD_CTX_EIPT_IPV6;
+
+			/* EIPLEN: External (outer) IP header length, in DWords */
+			off->cd_tunneling_params |=
+				NSE_TXD_CTX_EIPLEN((u32)m->outer_l3_len >> 2);
+
+			switch (m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK) {
+			case RTE_MBUF_F_TX_TUNNEL_IPIP:
+				break;
+			case RTE_MBUF_F_TX_TUNNEL_VXLAN:
+			case RTE_MBUF_F_TX_TUNNEL_VXLAN_GPE:
+			case RTE_MBUF_F_TX_TUNNEL_GENEVE:
+				off->cd_tunneling_params |= NSE_TXD_CTX_L4TUNT_UDP;
+				if (m->ol_flags & RTE_MBUF_F_TX_OUTER_UDP_CKSUM)
+					off->cd_tunneling_params |= NSE_TXD_CTX_L4T_CS_M;
+				break;
+			case RTE_MBUF_F_TX_TUNNEL_GRE:
+				off->cd_tunneling_params |= NSE_TXD_CTX_L4TUNT_GRE;
+				break;
+			default:
+				/* prep_pkts() already checked unsupported tunnel types */
+				break;
+			}
+
+			/* L4TUNLEN: L4 Tunneling Length, in Words
+			 *
+			 * We depend on app to set rte_mbuf.l2_len correctly.
+			 * For IP in GRE it should be set to the length of the GRE
+			 * header;
+			 * For MAC in GRE or MAC in UDP it should be set to the length
+			 * of the GRE or UDP headers plus the inner MAC up to including
+			 * its last Ethertype.
+			 * If MPLS labels exists, it should include them as well.
+			 */
+			off->cd_tunneling_params |=
+				NSE_TXD_CTX_L4TUNLE((u32)m->l2_len >> 1);
+
+			off->tx_flags |= NSE_TX_FLAGS_TUNNEL;
+
+			*nb_desc_ctx = 1;
+		}
+
+		if (m->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
+			off->td_cmd_type_offset_bsz |= NSE_TXD_IIPT_IPV4_CSUM;
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_IPLEN((u64)m->l3_len >> 2);
+		} else if (m->ol_flags & RTE_MBUF_F_TX_IPV4) {
+			off->td_cmd_type_offset_bsz |= NSE_TXD_IIPT_IPV4_NO_CSUM;
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_IPLEN((u64)m->l3_len >> 2);
+		} else if (m->ol_flags & RTE_MBUF_F_TX_IPV6) {
+			off->td_cmd_type_offset_bsz |= NSE_TXD_IIPT_IPV6;
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_IPLEN((u64)m->l3_len >> 2);
+		}
+
+		if ((m->ol_flags & RTE_MBUF_F_TX_TCP_SEG) ||
+		    ((m->ol_flags & RTE_MBUF_F_TX_L4_MASK) == RTE_MBUF_F_TX_TCP_CKSUM)) {
+			/* TSO or TCP CSUM offload */
+			off->td_cmd_type_offset_bsz |=
+				(NSE_TXD_L4TYPE_TCP | NSE_TXD_L4CSUM);
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_L4LEN((u64)m->l4_len >> 2);
+		} else if ((m->ol_flags & RTE_MBUF_F_TX_UDP_SEG) ||
+			   ((m->ol_flags & RTE_MBUF_F_TX_L4_MASK) ==
+			    RTE_MBUF_F_TX_UDP_CKSUM)) {
+			/* USO or UDP CSUM offload */
+			off->td_cmd_type_offset_bsz |=
+				(NSE_TXD_L4TYPE_UDP | NSE_TXD_L4CSUM);
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_L4LEN((u64)m->l4_len >> 2);
+		} else if ((m->ol_flags & RTE_MBUF_F_TX_L4_MASK) ==
+			   RTE_MBUF_F_TX_SCTP_CKSUM) {
+			/* SCTP CRC offload */
+			off->td_cmd_type_offset_bsz |=
+				(NSE_TXD_L4TYPE_SCTP | NSE_TXD_L4CSUM);
+			off->td_cmd_type_offset_bsz |=
+				NSE_TXD_L4LEN((u64)m->l4_len >> 2);
+		}
+	}
+
+	if (hw->devargs.loopback_mode == NSE_LOOPBACK_MODE_SWITCH) {
+		*nb_desc_ctx = 1;
+		off->cd_qw1 |= (NSE_TX_DESC_DTYPE_CTX << NSE_TXD_CTX_DTYPE_S) |
+				NSE_TXD_CTX_SWITCH_UPLINK;
+	}
+
+	if (*nb_desc_ctx) {
+		off->cd_qw1 |= (NSE_TX_DESC_DTYPE_CTX << NSE_TXD_CTX_DTYPE_S);
+		off->td_cmd_type_offset_bsz |= NSE_TXD_CC;
+	}
+}
+
+static inline void
+nse_fill_data_desc(volatile struct nse_tx_desc *desc,
+		   struct nse_tx_offload_params *off, u16 buffsz,
+		   u64 buffer_addr)
+{
+	/* fill data descriptor qw1 from template */
+	desc->cmd_type_offset_bsz =
+		cpu_to_le64((NSE_TX_DESC_DTYPE_DATA << NSE_TXD_DTYPE_S) |
+			    off->td_cmd_type_offset_bsz |
+			    NSE_TXD_TLEN(off->td_tlen) |
+			    NSE_TXD_BSIZE((u64)buffsz));
+
+	desc->buf_addr = cpu_to_le64(buffer_addr);
+}
+
+static inline void
+nse_fill_data_desc_simple(volatile struct nse_tx_desc *desc,
+	u64 td_cmd_type_offset_bsz, u64 td_tlen, u16 buffsz,
+	u64 buffer_addr)
+{
+	/* fill data descriptor qw1 from template */
+	desc->cmd_type_offset_bsz =
+		cpu_to_le64((NSE_TX_DESC_DTYPE_DATA << NSE_TXD_DTYPE_S) |
+			    td_cmd_type_offset_bsz |
+			    NSE_TXD_TLEN(td_tlen) |
+			    NSE_TXD_BSIZE((u64)buffsz));
+
+	desc->buf_addr = cpu_to_le64(buffer_addr);
+}
+
+u16
+nse_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts)
+{
+	u16 nb_desc_ctx, nb_desc_data, nb_desc_required;
+	struct nse_tx_offload_params tx_offload;
+	volatile struct nse_tx_desc *tx_ring;
+	volatile struct nse_tx_desc *txd;
+	struct nse_tx_entry *txe, *txn;
+	struct nse_tx_entry *sw_ring;
+	struct nse_tx_queue *txq;
+	struct rte_mbuf *tx_pkt;
+	struct rte_mbuf *m_seg;
+	u64 buf_dma_addr;
+	u16 tx_last;
+	u16 tx_id;
+	u16 nb_tx;
+	u16 slen;
+
+	txq = tx_queue;
+	sw_ring = txq->sw_ring;
+	tx_ring = txq->tx_ring;
+	tx_id = txq->tx_tail;
+	txe = &sw_ring[tx_id];
+
+	/* Check if the descriptor ring needs to be cleaned. */
+	if (txq->nb_tx_free < txq->tx_free_thresh)
+		(void)nse_xmit_cleanup(txq);
+
+	for (nb_tx = 0; nb_tx < nb_pkts; nb_tx++) {
+		memset(&tx_offload, 0, sizeof(tx_offload));
+
+		tx_pkt = *tx_pkts++;
+
+		nb_desc_data = tx_pkt->nb_segs;
+
+		nse_build_tx_offload_params(&tx_offload, txq, tx_pkt, &nb_desc_ctx);
+
+		/* The number of descriptors that must be allocated for
+		 * a packet equals to the number of the segments of that
+		 * packet plus the number of context descriptor if needed.
+		 * Recalculate the needed tx descs when TSO enabled in case
+		 * the mbuf data size exceeds max data size that hw allows
+		 * per tx desc.
+		 */
+		if (tx_pkt->ol_flags & (RTE_MBUF_F_TX_TCP_SEG | RTE_MBUF_F_TX_UDP_SEG))
+			nb_desc_required = nse_calc_pkt_desc(tx_pkt) + nb_desc_ctx;
+		else
+			nb_desc_required = nb_desc_data + nb_desc_ctx;
+
+		tx_last = (u16)(tx_id + nb_desc_required - 1);
+
+		/* Circular ring */
+		if (tx_last >= txq->nb_tx_desc)
+			tx_last = (u16)(tx_last - txq->nb_tx_desc);
+
+		if (nb_desc_required > txq->nb_tx_free) {
+			if (nse_xmit_cleanup(txq) != 0)
+				goto cleanup_failed;
+			if (unlikely(nb_desc_required > txq->tx_rs_thresh)) {
+				while (nb_desc_required > txq->nb_tx_free) {
+					if (nse_xmit_cleanup(txq) != 0)
+						goto cleanup_failed;
+				}
+			}
+		}
+
+		/* Setup TX context descriptor if required */
+		if (nb_desc_ctx) {
+			volatile struct nse_tx_ctx_desc *cdesc =
+				(volatile struct nse_tx_ctx_desc *)&tx_ring[tx_id];
+
+			txn = &sw_ring[txe->next_id];
+			RTE_MBUF_PREFETCH_TO_FREE(txn->mbuf);
+			if (txe->mbuf) {
+				rte_pktmbuf_free_seg(txe->mbuf);
+				txe->mbuf = NULL;
+			}
+
+			/* setup context descriptor */
+			cdesc->tunneling_params = cpu_to_le32(tx_offload.cd_tunneling_params);
+			cdesc->l2tag2 = cpu_to_le16(tx_offload.cd_l2tag2);
+			cdesc->control = cpu_to_le16(tx_offload.cd_control);
+			cdesc->qw1 = cpu_to_le64(tx_offload.cd_qw1);
+
+			txe->last_id = tx_last;
+			tx_id = txe->next_id;
+			txe = txn;
+		}
+
+		m_seg = tx_pkt;
+
+		do {
+			txd = &tx_ring[tx_id];
+			txn = &sw_ring[txe->next_id];
+
+			if (txe->mbuf)
+				rte_pktmbuf_free_seg(txe->mbuf);
+
+			txe->mbuf = m_seg;
+
+			/* Setup TX Descriptor */
+			slen = m_seg->data_len;
+
+			buf_dma_addr = rte_mbuf_data_iova(m_seg);
+
+			while ((m_seg->ol_flags & (RTE_MBUF_F_TX_TCP_SEG |
+						   RTE_MBUF_F_TX_UDP_SEG)) &&
+			       unlikely(slen > NSE_MAX_DATA_PER_TXD)) {
+				nse_fill_data_desc(txd, &tx_offload,
+						   NSE_MAX_DATA_PER_TXD,
+						   buf_dma_addr);
+
+				buf_dma_addr += NSE_MAX_DATA_PER_TXD;
+				slen -= NSE_MAX_DATA_PER_TXD;
+
+				txe->last_id = tx_last;
+				tx_id = txe->next_id;
+				txe = txn;
+				txd = &tx_ring[tx_id];
+				txn = &sw_ring[txe->next_id];
+			}
+
+			if (slen) {
+				nse_fill_data_desc(txd, &tx_offload,
+						   slen, buf_dma_addr);
+
+				txe->last_id = tx_last;
+				tx_id = txe->next_id;
+				txe = txn;
+			}
+
+			m_seg = m_seg->next;
+		} while (m_seg);
+
+		/* fill the last descriptor with End of Packet (EOP) bit */
+		tx_offload.td_cmd_type_offset_bsz |= NSE_TXD_EOP;
+		/* set RS bit on the last descriptor of one packet */
+		if (!txq->vsi->hw->devargs.lan_tx_rs)
+			tx_offload.td_cmd_type_offset_bsz |= NSE_TXD_RS;
+
+		txq->nb_tx_used = (u16)(txq->nb_tx_used + nb_desc_required);
+		txq->nb_tx_free = (u16)(txq->nb_tx_free - nb_desc_required);
+
+		if (txq->nb_tx_used >= txq->tx_rs_thresh) {
+			PMD_TX_LOG(DEBUG,
+				   "Setting RS bit on TXD id="
+				   "%4u (port=%d queue=%d)",
+				   tx_last, txq->port_id, txq->queue_id);
+
+			tx_offload.td_cmd_type_offset_bsz |= NSE_TXD_RS;
+
+			/* Update txq RS bit counters */
+			txq->nb_tx_used = 0;
+		}
+
+		/* add EOP and RS if any */
+		txd->cmd_type_offset_bsz |= cpu_to_le64(tx_offload.td_cmd_type_offset_bsz);
+	}
+
+end_of_tx:
+	rte_wmb();
+
+	/* update Tail register */
+	writel(tx_id, txq->qtx_tail);
+	txq->tx_tail = tx_id;
+
+	return nb_tx;
+
+cleanup_failed:
+	if (nb_tx == 0)
+		return 0;
+	goto end_of_tx;
+}
+
+static inline int
+nse_tx_free_bufs(struct nse_tx_queue *txq)
+{
+	struct nse_tx_entry *txep;
+	u16 i;
+
+	if (!(txq->tx_ring[txq->tx_next_dd].cmd_type_offset_bsz &
+	      cpu_to_le64(NSE_TXD_DD)))
+		return 0;
+
+	txep = &txq->sw_ring[txq->tx_next_dd - (txq->tx_rs_thresh - 1)];
+
+	for (i = 0; i < txq->tx_rs_thresh; i++)
+		rte_prefetch0((txep + i)->mbuf);
+
+	if (txq->offloads & RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE) {
+		for (i = 0; i < txq->tx_rs_thresh; ++i, ++txep) {
+			rte_mempool_put(txep->mbuf->pool, txep->mbuf);
+			txep->mbuf = NULL;
+		}
+	} else {
+		for (i = 0; i < txq->tx_rs_thresh; ++i, ++txep) {
+			rte_pktmbuf_free_seg(txep->mbuf);
+			txep->mbuf = NULL;
+		}
+	}
+
+	txq->nb_tx_free = (u16)(txq->nb_tx_free + txq->tx_rs_thresh);
+	txq->tx_next_dd = (u16)(txq->tx_next_dd + txq->tx_rs_thresh);
+	if (txq->tx_next_dd >= txq->nb_tx_desc)
+		txq->tx_next_dd = (u16)(txq->tx_rs_thresh - 1);
+
+	return txq->tx_rs_thresh;
+}
+
+static int
+nse_tx_done_cleanup_full(struct nse_tx_queue *txq,
+			u32 free_cnt)
+{
+	struct nse_tx_entry *swr_ring = txq->sw_ring;
+	u16 i, tx_last, tx_id;
+	u16 nb_tx_free_last;
+	u16 nb_tx_to_clean;
+	u32 pkt_cnt;
+
+	/* Start free mbuf from the next of tx_tail */
+	tx_last = txq->tx_tail;
+	tx_id  = swr_ring[tx_last].next_id;
+
+	if (txq->nb_tx_free == 0 && nse_xmit_cleanup(txq))
+		return 0;
+
+	nb_tx_to_clean = txq->nb_tx_free;
+	nb_tx_free_last = txq->nb_tx_free;
+	if (!free_cnt)
+		free_cnt = txq->nb_tx_desc;
+
+	/* Loop through swr_ring to count the amount of
+	 * freeable mbufs and packets.
+	 */
+	for (pkt_cnt = 0; pkt_cnt < free_cnt; ) {
+		for (i = 0; i < nb_tx_to_clean &&
+		     pkt_cnt < free_cnt &&
+		     tx_id != tx_last; i++) {
+			if (swr_ring[tx_id].mbuf != NULL) {
+				rte_pktmbuf_free_seg(swr_ring[tx_id].mbuf);
+				swr_ring[tx_id].mbuf = NULL;
+
+				/* Count the last segment in the packet. */
+				pkt_cnt += (swr_ring[tx_id].last_id == tx_id);
+			}
+
+			tx_id = swr_ring[tx_id].next_id;
+		}
+
+		if (txq->tx_rs_thresh > txq->nb_tx_desc -
+		    txq->nb_tx_free || tx_id == tx_last)
+			break;
+
+		if (pkt_cnt < free_cnt) {
+			if (nse_xmit_cleanup(txq))
+				break;
+
+			nb_tx_to_clean = txq->nb_tx_free - nb_tx_free_last;
+			nb_tx_free_last = txq->nb_tx_free;
+		}
+	}
+
+	return (int)pkt_cnt;
+}
+
+static int
+nse_tx_done_cleanup_simple(struct nse_tx_queue *txq,
+			u32 free_cnt)
+{
+	int i, n, cnt;
+
+	if (free_cnt == 0 || free_cnt > txq->nb_tx_desc)
+		free_cnt = txq->nb_tx_desc;
+
+	cnt = free_cnt - free_cnt % txq->tx_rs_thresh;
+
+	for (i = 0; i < cnt; i += n) {
+		if (txq->nb_tx_desc - txq->nb_tx_free < txq->tx_rs_thresh)
+			break;
+
+		n = nse_tx_free_bufs(txq);
+
+		if (n == 0)
+			break;
+	}
+
+	return i;
+}
+
+int
+nse_tx_done_cleanup(void *txq, u32 free_cnt)
+{
+	struct nse_tx_queue *q = txq;
+	struct nse_adapter *ad;
+
+	ad = nse_dev_adapter(&rte_eth_devices[q->port_id]);
+
+	if (ad->tx_simple_allowed)
+		return nse_tx_done_cleanup_simple(q, free_cnt);
+	else
+		return nse_tx_done_cleanup_full(q, free_cnt);
+}
+
+/* Populate 4 descriptors with data from 4 mbufs */
+static inline void
+nse_tx4(volatile struct nse_tx_desc *txdp, struct rte_mbuf **pkts)
+{
+	u64 dma_addr, cmd_type_offset_bsz;
+	u32 i;
+
+	for (i = 0; i < 4; i++, txdp++, pkts++) {
+		dma_addr = rte_mbuf_data_iova(*pkts);
+
+		if ((*pkts)->l2_len >= RTE_ETHER_HDR_LEN)
+			cmd_type_offset_bsz = NSE_TXD_MACLEN((u64)((*pkts)->l2_len >> 1));
+		else
+			cmd_type_offset_bsz = NSE_TXD_MACLEN((u64)(RTE_ETHER_HDR_LEN >> 1));
+
+		cmd_type_offset_bsz |= (u64)NSE_TXD_EOP;
+
+		nse_fill_data_desc_simple(txdp, cmd_type_offset_bsz,
+					  (*pkts)->data_len, (*pkts)->data_len, dma_addr);
+	}
+}
+
+/* Populate 1 descriptor with data from 1 mbuf */
+static inline void
+nse_tx1(volatile struct nse_tx_desc *txdp, struct rte_mbuf **pkts)
+{
+	u64 dma_addr, cmd_type_offset_bsz;
+
+	dma_addr = rte_mbuf_data_iova(*pkts);
+
+	if ((*pkts)->l2_len >= RTE_ETHER_HDR_LEN)
+		cmd_type_offset_bsz = NSE_TXD_MACLEN((u64)((*pkts)->l2_len >> 1));
+	else
+		cmd_type_offset_bsz = NSE_TXD_MACLEN((u64)(RTE_ETHER_HDR_LEN >> 1));
+
+	cmd_type_offset_bsz |= (u64)NSE_TXD_EOP;
+
+	nse_fill_data_desc_simple(txdp, cmd_type_offset_bsz,
+				  (*pkts)->data_len, (*pkts)->data_len, dma_addr);
+}
+
+#define NSE_TX_DESCS_PER_LOOP 4
+#define NSE_TX_DESCS_PER_LOOP_MASK (NSE_TX_DESCS_PER_LOOP - 1)
+
+static inline void
+nse_tx_fill_hw_ring(struct nse_tx_queue *txq, struct rte_mbuf **pkts,
+		    u16 nb_pkts)
+{
+	volatile struct nse_tx_desc *txdp = &txq->tx_ring[txq->tx_tail];
+	struct nse_tx_entry *txep = &txq->sw_ring[txq->tx_tail];
+	int mainpart, leftover;
+	int i, j;
+
+	/**
+	 * Process most of the packets in chunks of N pkts.  Any
+	 * leftover packets will get processed one at a time.
+	 */
+	mainpart = nb_pkts & ((u32)~NSE_TX_DESCS_PER_LOOP_MASK);
+	leftover = nb_pkts & ((u32)NSE_TX_DESCS_PER_LOOP_MASK);
+	for (i = 0; i < mainpart; i += NSE_TX_DESCS_PER_LOOP) {
+		/* Copy N mbuf pointers to the S/W ring */
+		for (j = 0; j < NSE_TX_DESCS_PER_LOOP; ++j)
+			(txep + i + j)->mbuf = *(pkts + i + j);
+		nse_tx4(txdp + i, pkts + i);
+	}
+
+	if (unlikely(leftover > 0)) {
+		for (i = 0; i < leftover; ++i) {
+			(txep + mainpart + i)->mbuf = *(pkts + mainpart + i);
+			nse_tx1(txdp + mainpart + i, pkts + mainpart + i);
+		}
+	}
+}
+
+static inline u16
+nse_tx_xmit_pkts(struct nse_tx_queue *txq, struct rte_mbuf **tx_pkts,
+		 u16 nb_pkts)
+{
+	volatile struct nse_tx_desc *txr = txq->tx_ring;
+	u16 n = 0;
+
+	/**
+	 * Begin scanning the H/W ring for done descriptors when the number
+	 * of available descriptors drops below tx_free_thresh. For each done
+	 * descriptor, free the associated buffer.
+	 */
+	if (txq->nb_tx_free < txq->tx_free_thresh)
+		nse_tx_free_bufs(txq);
+
+	/* Use available descriptor only */
+	nb_pkts = (u16)RTE_MIN(txq->nb_tx_free, nb_pkts);
+	if (unlikely(!nb_pkts))
+		return 0;
+
+	txq->nb_tx_free = (u16)(txq->nb_tx_free - nb_pkts);
+	if ((txq->tx_tail + nb_pkts) > txq->nb_tx_desc) {
+		n = (u16)(txq->nb_tx_desc - txq->tx_tail);
+		nse_tx_fill_hw_ring(txq, tx_pkts, n);
+		txr[txq->tx_next_rs].cmd_type_offset_bsz |=
+			cpu_to_le64((u64)NSE_TXD_RS);
+		txq->tx_next_rs = (u16)(txq->tx_rs_thresh - 1);
+		txq->tx_tail = 0;
+	}
+
+	/* Fill hardware descriptor ring with mbuf data */
+	nse_tx_fill_hw_ring(txq, tx_pkts + n, (u16)(nb_pkts - n));
+	txq->tx_tail = (u16)(txq->tx_tail + (nb_pkts - n));
+
+	/* Determine if RS bit needs to be set */
+	if (txq->tx_tail > txq->tx_next_rs) {
+		txr[txq->tx_next_rs].cmd_type_offset_bsz |=
+			cpu_to_le64(((u64)NSE_TXD_RS));
+		txq->tx_next_rs = (u16)(txq->tx_next_rs + txq->tx_rs_thresh);
+		if (txq->tx_next_rs >= txq->nb_tx_desc)
+			txq->tx_next_rs = (u16)(txq->tx_rs_thresh - 1);
+	}
+
+	if (txq->tx_tail >= txq->nb_tx_desc)
+		txq->tx_tail = 0;
+
+	/* Update the tx tail register */
+	rte_write32_wc(cpu_to_le32(txq->tx_tail), txq->qtx_tail);
+
+	return nb_pkts;
+}
+
+static u16
+nse_xmit_pkts_simple(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts)
+{
+	u16 nb_tx = 0;
+
+	if (likely(nb_pkts <= NSE_TX_MAX_BURST))
+		return nse_tx_xmit_pkts((struct nse_tx_queue *)tx_queue,
+					tx_pkts, nb_pkts);
+
+	while (nb_pkts) {
+		u16 ret, num;
+
+		num = (u16)RTE_MIN(nb_pkts, NSE_TX_MAX_BURST);
+		ret = nse_tx_xmit_pkts((struct nse_tx_queue *)tx_queue,
+				       &tx_pkts[nb_tx], num);
+		nb_tx = (u16)(nb_tx + ret);
+		nb_pkts = (u16)(nb_pkts - ret);
+		if (ret < num)
+			break;
+	}
+
+	return nb_tx;
+}
+
+u16
+nse_prep_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts)
+{
+	struct nse_tx_queue *txq = tx_queue;
+	struct rte_mbuf *m;
+	u64 ol_flags;
+	int i, ret;
+
+	for (i = 0; i < nb_pkts; i++) {
+		m = tx_pkts[i];
+		ol_flags = m->ol_flags;
+
+		if (!(ol_flags & (RTE_MBUF_F_TX_TCP_SEG | RTE_MBUF_F_TX_UDP_SEG))) {
+			if (m->nb_segs > NSE_TX_MAX_MTU_SEG ||
+			    m->pkt_len > NSE_FRAME_SIZE_MAX) {
+				rte_errno = EINVAL;
+				return i;
+			}
+		} else {
+			if (ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
+				rte_errno = EINVAL;
+				return i;
+			}
+
+			if (m->tso_segsz < NSE_MIN_TSO_MSS ||
+			    m->tso_segsz > NSE_MAX_TSO_MSS ||
+			    m->pkt_len > NSE_MAX_TSO_FRAME_SIZE ||
+			    m->nb_segs > txq->nb_tx_desc) {
+				/* MSS outside the range are considered malicious */
+				rte_errno = EINVAL;
+				return i;
+			}
+		}
+
+		if (ol_flags & NSE_TX_OFFLOAD_NOTSUP_MASK) {
+			rte_errno = ENOTSUP;
+			return i;
+		}
+
+		if (m->pkt_len < NSE_MIN_TX_LEN) {
+			rte_errno = EINVAL;
+			return i;
+		}
+
+		if (m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK) {
+			/* unsupported tunnel types */
+			if (((m->ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK) |
+			     NSE_SUPPORT_TUNNEL_TYPES) !=
+			    NSE_SUPPORT_TUNNEL_TYPES) {
+				rte_errno = EINVAL;
+				return i;
+			}
+
+			if (m->outer_l2_len > NSE_TXD_CTX_MACLEN_MAX_IN_BYTE ||
+			    (m->outer_l2_len & 0x1)) {
+				rte_errno = EINVAL;
+				return i;
+			}
+
+			if (m->outer_l3_len > NSE_TXD_IPLEN_MAX_IN_BYTE ||
+			    (m->outer_l3_len & 0x3)) {
+				rte_errno = EINVAL;
+				return i;
+			}
+		} else {
+			if (m->l2_len > NSE_TXD_CTX_MACLEN_MAX_IN_BYTE ||
+			    (m->l2_len & 0x1)) {
+				rte_errno = EINVAL;
+				return i;
+			}
+
+			if (m->l3_len > NSE_TXD_IPLEN_MAX_IN_BYTE ||
+			    (m->l3_len & 0x3)) {
+				rte_errno = EINVAL;
+				return i;
+			}
+		}
+
+		if (m->l4_len > NSE_TXD_L4LEN_MAX_IN_BYTE || (m->l4_len & 0x3)) {
+			rte_errno = EINVAL;
+			return i;
+		}
+
+#ifdef RTE_ETHDEV_DEBUG_TX
+		ret = rte_validate_tx_offload(m);
+		if (ret != 0) {
+			rte_errno = -ret;
+			return i;
+		}
+#endif
+		ret = rte_net_intel_cksum_prepare(m);
+		if (ret != 0) {
+			rte_errno = -ret;
+			return i;
+		}
+	}
+	return i;
+}
+
+void __rte_cold
+nse_set_tx_function(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+
+	if (ad->tx_simple_allowed) {
+		PMD_INIT_LOG(DEBUG, "Simple tx finally be used.");
+		dev->tx_pkt_burst = nse_xmit_pkts_simple;
+		dev->tx_pkt_prepare = NULL;
+	} else {
+		PMD_INIT_LOG(DEBUG, "Normal tx finally be used.");
+		dev->tx_pkt_burst = nse_xmit_pkts;
+		dev->tx_pkt_prepare = nse_prep_pkts;
+	}
+}
+
+static const struct {
+	eth_tx_burst_t pkt_burst;
+	const char *info;
+} nse_tx_burst_infos[] = {
+	{ nse_xmit_pkts_simple,   "Scalar Simple" },
+	{ nse_xmit_pkts,          "Scalar" },
+};
+
+int
+nse_tx_burst_mode_get(struct rte_eth_dev *dev, __rte_unused u16 queue_id,
+		      struct rte_eth_burst_mode *mode)
+{
+	eth_tx_burst_t pkt_burst = dev->tx_pkt_burst;
+	unsigned int i;
+	int ret = -EINVAL;
+
+	for (i = 0; i < RTE_DIM(nse_tx_burst_infos); ++i) {
+		if (pkt_burst == nse_tx_burst_infos[i].pkt_burst) {
+			snprintf(mode->info, sizeof(mode->info), "%s",
+				 nse_tx_burst_infos[i].info);
+			ret = 0;
+			break;
+		}
+	}
+
+	return ret;
+}
diff --git a/drivers/net/nse/nse_rxtx.h b/drivers/net/nse/nse_rxtx.h
index ca142ee2ff..9ff18db7af 100644
--- a/drivers/net/nse/nse_rxtx.h
+++ b/drivers/net/nse/nse_rxtx.h
@@ -131,6 +131,63 @@ struct nse_tx_ring_meta {
 	u8 tc;		/* TC number that Tx queue belongs to */
 };
 
+struct nse_tx_offload_params {
+	u64 td_cmd_type_offset_bsz;
+	u64 td_tlen;
+	u32 cd_tunneling_params;
+	u16 cd_l2tag2;
+	u16 cd_control;
+	u64 cd_qw1;
+	u32 header_len;
+	u32 tx_flags;
+};
+
+#define NSE_TX_FLAGS_TSO		BIT(0)
+#define NSE_TX_FLAGS_VLAN	BIT(1)
+#define NSE_TX_FLAGS_VLAN_QINQ	BIT(2)
+#define NSE_TX_FLAGS_TCSUM	BIT(3)
+#define NSE_TX_FLAGS_IPV4	BIT(5)
+#define NSE_TX_FLAGS_IPV6	BIT(6)
+#define NSE_TX_FLAGS_TUNNEL	BIT(7)
+
+/* The default values of TSO MSS */
+#define NSE_MIN_TX_LEN			17
+#define NSE_MIN_TSO_MSS			88
+#define NSE_MAX_TSO_MSS			8088
+#define NSE_MAX_TSO_FRAME_SIZE		262144
+
+#define NSE_SUPPORT_TUNNEL_TYPES	(RTE_MBUF_F_TX_TUNNEL_IPIP | \
+					 RTE_MBUF_F_TX_TUNNEL_VXLAN | \
+					 RTE_MBUF_F_TX_TUNNEL_VXLAN_GPE | \
+					 RTE_MBUF_F_TX_TUNNEL_GENEVE | \
+					 RTE_MBUF_F_TX_TUNNEL_GRE)
+
+#define NSE_TX_CKSUM_OFFLOAD_MASK	(RTE_MBUF_F_TX_IPV4 | \
+					 RTE_MBUF_F_TX_IPV6 | \
+					 RTE_MBUF_F_TX_IP_CKSUM | \
+					 RTE_MBUF_F_TX_L4_MASK | \
+					 RTE_MBUF_F_TX_TCP_SEG | \
+					 RTE_MBUF_F_TX_UDP_SEG | \
+					 RTE_MBUF_F_TX_OUTER_IP_CKSUM | \
+					 RTE_MBUF_F_TX_OUTER_UDP_CKSUM)
+
+#define NSE_TX_OFFLOAD_MASK	(RTE_MBUF_F_TX_OUTER_IPV6 | \
+				 RTE_MBUF_F_TX_OUTER_IPV4 | \
+				 RTE_MBUF_F_TX_IPV6 | \
+				 RTE_MBUF_F_TX_IPV4 | \
+				 RTE_MBUF_F_TX_VLAN | \
+				 RTE_MBUF_F_TX_QINQ | \
+				 RTE_MBUF_F_TX_IP_CKSUM | \
+				 RTE_MBUF_F_TX_L4_MASK | \
+				 RTE_MBUF_F_TX_TCP_SEG | \
+				 RTE_MBUF_F_TX_UDP_SEG | \
+				 RTE_MBUF_F_TX_TUNNEL_MASK | \
+				 RTE_MBUF_F_TX_OUTER_IP_CKSUM | \
+				 RTE_MBUF_F_TX_OUTER_UDP_CKSUM)
+
+#define NSE_TX_OFFLOAD_NOTSUP_MASK \
+		(RTE_MBUF_F_TX_OFFLOAD_MASK ^ NSE_TX_OFFLOAD_MASK)
+
 int nse_rx_queue_start(struct rte_eth_dev *dev, u16 queue_id);
 int nse_rx_queue_stop(struct rte_eth_dev *dev, u16 queue_id);
 int nse_tx_queue_start(struct rte_eth_dev *dev, u16 queue_id);
@@ -154,6 +211,7 @@ void nse_free_queues(struct rte_eth_dev *dev);
 
 int nse_rx_queue_count(void *rx_queue);
 int nse_rx_descriptor_status(void *rx_queue, u16 offset);
+int nse_tx_descriptor_status(void *tx_queue, u16 offset);
 u16 nse_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts);
 const u32 *nse_dev_supported_ptypes_get(struct rte_eth_dev *dev,
 					size_t *no_of_elements);
@@ -161,4 +219,11 @@ void nse_set_rx_function(struct rte_eth_dev *dev);
 int nse_rx_burst_mode_get(struct rte_eth_dev *dev, u16 queue_id,
 			  struct rte_eth_burst_mode *mode);
 
+u16 nse_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts);
+u16 nse_prep_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, u16 nb_pkts);
+void nse_set_tx_function(struct rte_eth_dev *dev);
+int nse_tx_done_cleanup(void *tx_queue, u32 free_cnt);
+int nse_tx_burst_mode_get(struct rte_eth_dev *dev, u16 queue_id,
+			  struct rte_eth_burst_mode *mode);
+
 #endif /* _NSE_RXTX_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index babcf0081a..b85cd444fc 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -341,6 +341,7 @@ struct nse_devargs {
 	bool bypass_sched;
 	u32 sch_tree_scheme;
 	u32 lan_desc_cache;
+	bool lan_tx_rs;
 };
 
 /* Bus parameters */
-- 
2.51.0


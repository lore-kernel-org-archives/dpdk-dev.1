Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0A5606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:29 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7FC264062A;
	Thu, 24 Dec 2026 03:55:28 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id 5AD2B4029E
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:24 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080918t9579c005
X-QQ-Originating-IP: 8+BwV9nFT1d9Sh1PksFbFG4M+um0AQWFbhsZQ1yA8G4=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7641792485840037641
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 16/29] net/nse: add scalar packet reception
Date: Thu, 24 Dec 2026 10:54:19 +0800
Message-Id: <20261224025432.17972-17-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NNF5uPB+5DRWTyLnUx8jfh/DUAOitUekM1iOmAgdZx1yXc9jsZI57vWB
 oPSEAw30eO+iS1H5y8TJWYBgv+xjufPopLj+4M67eZOSU7LkM0PqvdP2TY9gS2JPCGvPhgF
 J10L62NGsKS0klNe6mjo9Brz0z+pPJ5ngSFfSCMrWZ2260dRnfNZqrfB/vpzlFUH/8QxWyF
 fvz9EgpQgTzr5OxumiQo3pa4JaYoHHIF26C80rNc4HZSllTE0ahzWQjuex2b7lQ+tyDiWBQ
 8+u2z8GZRNVfTFX3qaF+f5phxcLQw70/KeXKky6iYsjKhAYwRM3mF0CKAvbfZLK8iwEaoUV
 8UlR7fWUctbXEicRWBcS2Ox2uMWMA50UHaiw4svKXPl+y95dSqLaoxMgaZTxFFhdwX84Oym
 Zf0nfGyT9HFA1JibbnLatCybP3TVA/8RWYScFSG6e8Ka9hDe1fAeItIdPRot0zmWx+cJJXd
 jM//0JS8QSvvlu3ZjnwiCttUgJKUJpxBJtCBXzmwWFJ4FcZ4Pt4TJOkzOyWglucWCjs3kej
 Nz1QM0kRcI/BUACLBWYlVxm6K/IAm14uhB7e3mEPZvrmAXat2zJjW6TtHhiq9r2h43Q65jD
 pn3rDNPb+ganTjUn+KE04b1ipUeE6FvJIcVZK2vJh6QTHF3AfIs2RvtcxkPuc/ZncJpBhS7
 1qxwGmih0fFxwHZZMoLbEJ008o30DhXBKuzWhpb5YiGAMbQN+OPENBONqMc3Zoi8jJmkU3F
 QtCoKiUngRnn4DABmKKoxU+157QjBni11mnTexpAGrgAWcAY7VjOk+MdHJdJlc74LqQvilw
 kGcC4p57VlqUtdLSSGtqR9N4k1vQ9FM+nfml+i6uWWjt/8FtaynqmXRJfEDRZSIb6ENvF1K
 AUJElnd+rs30aDRRjs82cHlXJPRlqcGxemWFchyADAm09FOz8vK15va6+xb7soOwGGjcre2
 wpWoZP/ydThODFZwHjMzxdvC7Nf4XupOSZ0poEb/KNsdkyCFmbR+KQywj9t837yFkGh6KX9
 04SpGlkLXHZNWgcpCbampNPjMQ4P/kK/4UKIjTMsfawdmdW/xU9FYmnExOlheoZO1DMftSQ
 w==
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

Implement scalar Rx paths for normal reception, bulk buffer allocation
and scattered packets.

Decode hardware packet types, VLAN and QinQ tags, RSS hashes, Flow
Director results and checksum status into mbuf metadata.

Select the Rx burst function according to queue configuration and
buffer size. Add supported packet type, Rx queue count, descriptor
status and burst mode queries.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   2 +
 doc/guides/nics/nse.rst          |   2 +
 drivers/net/nse/nse_ethdev.c     |  11 +-
 drivers/net/nse/nse_lan_tx_rx.h  |  87 ++++
 drivers/net/nse/nse_ptype.h      | 725 +++++++++++++++++++++++++++
 drivers/net/nse/nse_rxtx.c       | 821 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_rxtx.h       |   9 +
 7 files changed, 1656 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/nse/nse_ptype.h

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 37c5f17cfd..3d310e27b1 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -7,6 +7,8 @@
 Speed capabilities   = Y
 Queue start/stop     = Y
 Buffer split on Rx   = P
+Scattered Rx         = Y
+Packet type parsing  = Y
 FW version           = Y
 Linux                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 32366d62d8..f4a22531de 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -14,6 +14,8 @@ Features
 - Firmware version
 - Multiple queues for Tx and Rx
 - Buffer split on Rx
+- Packet type information
+- Scattered and gather for RX
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 9ca9d9fc2b..7a32348239 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -225,9 +225,14 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	int ret = 0;
 
 	dev->dev_ops = &nse_eth_dev_ops;
+	dev->rx_queue_count = nse_rx_queue_count;
+	dev->rx_descriptor_status = nse_rx_descriptor_status;
+	dev->rx_pkt_burst = nse_recv_pkts;
 
-	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		nse_set_rx_function(dev);
 		return 0;
+	}
 
 	ad->eth_dev = dev;
 	ad->pci_dev = pci_dev;
@@ -442,6 +447,8 @@ nse_dev_start(struct rte_eth_dev *dev)
 	if (ret)
 		return -EIO;
 
+	nse_set_rx_function(dev);
+
 	ret = nse_start_queues(dev);
 	if (ret)
 		return ret;
@@ -788,6 +795,7 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.dev_stop = nse_dev_stop,
 	.dev_close = nse_dev_close,
 	.dev_infos_get = nse_dev_info_get,
+	.dev_supported_ptypes_get = nse_dev_supported_ptypes_get,
 	.rx_queue_start = nse_rx_queue_start,
 	.rx_queue_stop = nse_rx_queue_stop,
 	.tx_queue_start = nse_tx_queue_start,
@@ -799,6 +807,7 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.buffer_split_supported_hdr_ptypes_get = nse_buffer_split_supported_hdr_ptypes_get,
 	.rxq_info_get = nse_dev_rxq_info_get,
 	.txq_info_get = nse_dev_txq_info_get,
+	.rx_burst_mode_get = nse_rx_burst_mode_get,
 	.fw_version_get = nse_fw_version_get,
 };
 
diff --git a/drivers/net/nse/nse_lan_tx_rx.h b/drivers/net/nse/nse_lan_tx_rx.h
index 6c3e7b7b38..c5c8a5082f 100644
--- a/drivers/net/nse/nse_lan_tx_rx.h
+++ b/drivers/net/nse/nse_lan_tx_rx.h
@@ -59,6 +59,53 @@ union nse_32b_rx_desc {
 	} wb; /* writeback */
 };
 
+/* Rx Flex Descriptor NIC Profile
+ * RxDID Profile: NSE_RXDID_FLEX_NIC
+ * FlexiMD.0: RSS hash lower 16-bits from POH-MDID
+ * FlexiMD.1: RSS hash upper 16-bits from POH-MDID
+ * FlexiMD.2: FDir fdir_hash_result 16-bits from POH-MDID
+ * FlexiMD.3: FDir fdir_filter_id 16-bits from POH-MDID
+ * FlexiMD.4: unused or ts_high word #0
+ * FlexiMD.5: unused or ts_high word #0
+ * FlexiMD.6: unused
+ */
+struct __rte_packed_begin nse_32b_rx_desc_nic {
+	/* Word 0 */
+	u8 rxdid;
+	u8 qsrc_sport_md01valid;
+	__le16 l2tag1_nextp; /* Word 1 */
+	/* Word 2 - FlexMD.0: RSS hash lower 16-bits from POH-MDID
+	 * Word 3 - FlexMD.1: RSS hash upper 16-bits from POH-MDID
+	 */
+	__le32 rss_hash;
+	__le16 status_error0; /* Word 4 */
+	/* Word 5 */
+	u8 ptype;
+	u8 misc;
+	__le16 pktlen_sph_reentry; /* Word 6 */
+	__le16 hdrlen_rsccnt; /* Word 7 */
+	/* Word 8 */
+	u8 status_error1;
+	u8 ts_low;
+	__le16 md6; /* Word 9 */
+	/* Word 10, 11*/
+	__le16 l2tag2_1st;
+	__le16 l2tag2_2nd;
+	/* Word 12 - FlexiMD.2: FDir fdir_hash_result 16-bits from POH-MDID
+	 * Word 13 - FlexiMD.3: FDir fdir_filter_id 16-bits from POH-MDID
+	 */
+	__le16 fdir_hash_result;
+	__le16 fdir_filter_id;
+	/* Word 14, 15 */
+	union {
+		struct __rte_packed_begin {
+			__le16 md4;
+			__le16 md5;
+		} __rte_packed_end;
+		__le32 ts_high;
+	};
+} __rte_packed_end;
+
 union nse_16b_rx_desc {
 	struct {
 		__le64 pkt_addr; /* Packet buffer address */
@@ -80,6 +127,46 @@ union nse_16b_rx_desc {
 	} wb; /* writeback */
 };
 
+struct __rte_packed_begin nse_16b_rx_desc_nic {
+	/* Word 0 */
+	u8 rxdid;
+	u8 qsrc_sport_md01valid;
+	/* Word 1 */
+	__le16 l2tag1_nextp;
+	/* Word 2 - FlexMD.0: RSS hash lower 16-bits from POH-MDID
+	 * Word 3 - FlexMD.1: RSS hash upper 16-bits from POH-MDID
+	 */
+	__le32 rss_hash;
+	/* Word 4 */
+	__le16 status_error0;
+	/* Word 5 */
+	u8 ptype;
+	u8 misc;
+	/* Word 6 */
+	__le16 pktlen_sph_reentry;
+	/* Word 7 */
+	__le16 hdrlen_rsccnt;
+} __rte_packed_end;
+
+#define NSE_RXD_QSRC_S				0
+#define NSE_RXD_QSRC_M				NSE_M(0x3, 0)
+#define NSE_RXD_QSRC_SW				0x0
+#define NSE_RXD_QSRC_ACL			0x1
+#define NSE_RXD_QSRC_FD				0x2
+#define NSE_RXD_QSRC_RSS			0x3
+
+#define NSE_RXD_STATUS0_DD_M			BIT(0)
+#define NSE_RXD_STATUS0_EOP_M			BIT(1)
+#define NSE_RXD_STATUS0_XSUM_IPE_M		BIT(4)
+#define NSE_RXD_STATUS0_XSUM_L4E_M		BIT(5)
+#define NSE_RXD_STATUS0_XSUM_EIPE_M		BIT(6)
+#define NSE_RXD_STATUS0_XSUM_EUDPE_M		BIT(7)
+#define NSE_RXD_STATUS0_L2TAG1P_M		BIT(13)
+#define NSE_RXD_STATUS1_L2TAG2P_M		BIT(2)
+
+#define NSE_RXD_PKT_LEN_M			0x3FFF
+#define NSE_RXD_HDR_LEN_M			0x3FF
+
 /* in 128-byte units - common to amber and moostone */
 #define NSE_LAN_RXQ_CTX_DBUFF_SHIFT		7
 
diff --git a/drivers/net/nse/nse_ptype.h b/drivers/net/nse/nse_ptype.h
new file mode 100644
index 0000000000..cfa08e7f0d
--- /dev/null
+++ b/drivers/net/nse/nse_ptype.h
@@ -0,0 +1,725 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_PTYPE_H_
+#define _NSE_PTYPE_H_
+
+struct nse_rx_ptype_decoded {
+	u32 known:1;
+	u32 outer_ip:1;
+	u32 outer_ip_ver:2;
+	u32 outer_frag:1;
+	u32 tunnel_type:3;
+	u32 tunnel_end_prot:2;
+	u32 tunnel_end_frag:1;
+	u32 inner_prot:4;
+	u32 payload_layer:3;
+};
+
+enum nse_rx_ptype_outer_ip {
+	NSE_RX_PTYPE_OUTER_L2	= 0,
+	NSE_RX_PTYPE_OUTER_IP	= 1,
+};
+
+enum nse_rx_ptype_outer_ip_ver {
+	NSE_RX_PTYPE_OUTER_NONE	= 0,
+	NSE_RX_PTYPE_OUTER_IPV4	= 1,
+	NSE_RX_PTYPE_OUTER_IPV6	= 2,
+};
+
+enum nse_rx_ptype_outer_fragmented {
+	NSE_RX_PTYPE_NOT_FRAG	= 0,
+	NSE_RX_PTYPE_FRAG	= 1,
+};
+
+enum nse_rx_ptype_tunnel_type {
+	NSE_RX_PTYPE_TUNNEL_NONE		= 0,
+	NSE_RX_PTYPE_TUNNEL_IP_IP		= 1,
+	NSE_RX_PTYPE_TUNNEL_IP_GRENAT		= 2,
+	NSE_RX_PTYPE_TUNNEL_IP_GRENAT_MAC	= 3,
+	NSE_RX_PTYPE_TUNNEL_IP_GRENAT_MAC_VLAN	= 4,
+};
+
+enum nse_rx_ptype_tunnel_end_prot {
+	NSE_RX_PTYPE_TUNNEL_END_NONE	= 0,
+	NSE_RX_PTYPE_TUNNEL_END_IPV4	= 1,
+	NSE_RX_PTYPE_TUNNEL_END_IPV6	= 2,
+};
+
+enum nse_rx_ptype_inner_prot {
+	NSE_RX_PTYPE_INNER_PROT_NONE		= 0,
+	NSE_RX_PTYPE_INNER_PROT_UDP		= 1,
+	NSE_RX_PTYPE_INNER_PROT_TCP		= 2,
+	NSE_RX_PTYPE_INNER_PROT_SCTP		= 3,
+	NSE_RX_PTYPE_INNER_PROT_ICMP		= 4,
+	NSE_RX_PTYPE_INNER_PROT_TIMESYNC	= 5,
+};
+
+enum nse_rx_ptype_payload_layer {
+	NSE_RX_PTYPE_PAYLOAD_LAYER_NONE	= 0,
+	NSE_RX_PTYPE_PAYLOAD_LAYER_PAY2	= 1,
+	NSE_RX_PTYPE_PAYLOAD_LAYER_PAY3	= 2,
+	NSE_RX_PTYPE_PAYLOAD_LAYER_PAY4	= 3,
+};
+
+/* shorter macros makes the table fit but are terse */
+#define NSE_RX_PTYPE_NOF		NSE_RX_PTYPE_NOT_FRAG
+#define NSE_RX_PTYPE_FRG		NSE_RX_PTYPE_FRAG
+#define NSE_RX_PTYPE_INNER_PROT_TS	NSE_RX_PTYPE_INNER_PROT_TIMESYNC
+
+/* macro to make the table lines short, use explicit indexing with [PTYPE] */
+#define NSE_PTT(PTYPE, OUTER_IP, OUTER_IP_VER, OUTER_FRAG, T, TE, TEF, I, PL) \
+	[PTYPE] = { \
+		1, \
+		NSE_RX_PTYPE_OUTER_##OUTER_IP, \
+		NSE_RX_PTYPE_OUTER_##OUTER_IP_VER, \
+		NSE_RX_PTYPE_##OUTER_FRAG, \
+		NSE_RX_PTYPE_TUNNEL_##T, \
+		NSE_RX_PTYPE_TUNNEL_END_##TE, \
+		NSE_RX_PTYPE_##TEF, \
+		NSE_RX_PTYPE_INNER_PROT_##I, \
+		NSE_RX_PTYPE_PAYLOAD_LAYER_##PL }
+
+#define NSE_PTT_UNUSED_ENTRY(PTYPE) \
+	[PTYPE] = { 0, 0, 0, 0, 0, 0, 0, 0, 0 }
+
+/* Hardware packet type decoding, indexed by the 8-bit PTYPE field. */
+const struct nse_rx_ptype_decoded nse_hw_ptype_decoded[256] __rte_cache_aligned = {
+	NSE_PTT_UNUSED_ENTRY(16),
+	NSE_PTT(17, L2, NONE, NOF, NONE, NONE, NOF, NONE, PAY2),
+	NSE_PTT(18, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+	NSE_PTT(19, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+	NSE_PTT(20, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+	NSE_PTT(21, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+	NSE_PTT(22, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+	NSE_PTT(23, L2, NONE, NOF, NONE, NONE, NOF, NONE, NONE),
+
+	NSE_PTT_UNUSED_ENTRY(32),
+
+	NSE_PTT(33, IP, IPV4, FRG, NONE, NONE, NOF, NONE, PAY3),
+	NSE_PTT(34, IP, IPV4, NOF, NONE, NONE, NOF, NONE, PAY3),
+	NSE_PTT(35, IP, IPV4, NOF, NONE, NONE, NOF, UDP,  PAY4),
+	NSE_PTT(36, IP, IPV4, NOF, NONE, NONE, NOF, TCP,  PAY4),
+	NSE_PTT(37, IP, IPV4, NOF, NONE, NONE, NOF, SCTP,  PAY4),
+	NSE_PTT(38, IP, IPV4, NOF, NONE, NONE, NOF, ICMP,  PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(39),
+	NSE_PTT_UNUSED_ENTRY(40),
+
+	NSE_PTT(41, IP, IPV6, FRG, NONE, NONE, NOF, NONE, PAY3),
+	NSE_PTT(42, IP, IPV6, NOF, NONE, NONE, NOF, NONE, PAY3),
+	NSE_PTT(43, IP, IPV6, NOF, NONE, NONE, NOF, UDP,  PAY4),
+	NSE_PTT(44, IP, IPV6, NOF, NONE, NONE, NOF, TCP,  PAY4),
+	NSE_PTT(45, IP, IPV6, NOF, NONE, NONE, NOF, SCTP,  PAY4),
+	NSE_PTT(46, IP, IPV6, NOF, NONE, NONE, NOF, ICMP,  PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(47),
+
+	NSE_PTT(128, IP, IPV4, NOF, NONE, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(129, IP, IPV4, NOF, IP_IP, IPV4, FRG, NONE, PAY3),
+	NSE_PTT(130, IP, IPV4, NOF, IP_IP, IPV4, NOF, NONE, PAY3),
+	NSE_PTT(131, IP, IPV4, NOF, IP_IP, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(132, IP, IPV4, NOF, IP_IP, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(133, IP, IPV4, NOF, IP_IP, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(134, IP, IPV4, NOF, IP_IP, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(135),
+	NSE_PTT_UNUSED_ENTRY(136),
+
+	NSE_PTT(137, IP, IPV4, NOF, IP_IP, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(138, IP, IPV4, NOF, IP_IP, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(139, IP, IPV4, NOF, IP_IP, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(140, IP, IPV4, NOF, IP_IP, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(141, IP, IPV4, NOF, IP_IP, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(142, IP, IPV4, NOF, IP_IP, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(143),
+
+	NSE_PTT(144, IP, IPV4, NOF, IP_GRENAT, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(145, IP, IPV4, NOF, IP_GRENAT, IPV4, FRG, NONE, PAY3),
+	NSE_PTT(146, IP, IPV4, NOF, IP_GRENAT, IPV4, NOF, NONE, PAY3),
+	NSE_PTT(147, IP, IPV4, NOF, IP_GRENAT, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(148, IP, IPV4, NOF, IP_GRENAT, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(149, IP, IPV4, NOF, IP_GRENAT, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(150, IP, IPV4, NOF, IP_GRENAT, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(151),
+	NSE_PTT_UNUSED_ENTRY(152),
+
+	NSE_PTT(153, IP, IPV4, NOF, IP_GRENAT, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(154, IP, IPV4, NOF, IP_GRENAT, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(155, IP, IPV4, NOF, IP_GRENAT, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(156, IP, IPV4, NOF, IP_GRENAT, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(157, IP, IPV4, NOF, IP_GRENAT, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(158, IP, IPV4, NOF, IP_GRENAT, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(159),
+
+	NSE_PTT(160, IP, IPV4, NOF, IP_GRENAT_MAC, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(161, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, FRG, NONE, PAY3),
+	NSE_PTT(162, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, NOF, NONE, PAY3),
+	NSE_PTT(163, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(164, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(165, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(166, IP, IPV4, NOF, IP_GRENAT_MAC, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(167),
+	NSE_PTT_UNUSED_ENTRY(168),
+
+	NSE_PTT(169, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(170, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(171, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(172, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(173, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(174, IP, IPV4, NOF, IP_GRENAT_MAC, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(175),
+
+	NSE_PTT(192, IP, IPV6, NOF, NONE, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(193, IP, IPV6, NOF, IP_IP, IPV4, FRG, NONE, PAY4),
+	NSE_PTT(194, IP, IPV6, NOF, IP_IP, IPV4, NOF, NONE, PAY4),
+	NSE_PTT(195, IP, IPV6, NOF, IP_IP, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(196, IP, IPV6, NOF, IP_IP, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(197, IP, IPV6, NOF, IP_IP, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(198, IP, IPV6, NOF, IP_IP, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(199),
+	NSE_PTT_UNUSED_ENTRY(200),
+
+	NSE_PTT(201, IP, IPV6, NOF, IP_IP, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(202, IP, IPV6, NOF, IP_IP, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(203, IP, IPV6, NOF, IP_IP, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(204, IP, IPV6, NOF, IP_IP, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(205, IP, IPV6, NOF, IP_IP, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(206, IP, IPV6, NOF, IP_IP, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(207),
+
+	NSE_PTT(208, IP, IPV6, NOF, IP_GRENAT, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(209, IP, IPV6, NOF, IP_GRENAT, IPV4, FRG, NONE, PAY3),
+	NSE_PTT(210, IP, IPV6, NOF, IP_GRENAT, IPV4, NOF, NONE, PAY3),
+	NSE_PTT(211, IP, IPV6, NOF, IP_GRENAT, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(212, IP, IPV6, NOF, IP_GRENAT, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(213, IP, IPV6, NOF, IP_GRENAT, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(214, IP, IPV6, NOF, IP_GRENAT, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(215),
+	NSE_PTT_UNUSED_ENTRY(216),
+
+	NSE_PTT(217, IP, IPV6, NOF, IP_GRENAT, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(218, IP, IPV6, NOF, IP_GRENAT, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(219, IP, IPV6, NOF, IP_GRENAT, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(220, IP, IPV6, NOF, IP_GRENAT, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(221, IP, IPV6, NOF, IP_GRENAT, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(222, IP, IPV6, NOF, IP_GRENAT, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(223),
+
+	NSE_PTT(224, IP, IPV6, NOF, IP_GRENAT_MAC, NONE, NOF, NONE, PAY2),
+
+	NSE_PTT(225, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, FRG, NONE, PAY3),
+	NSE_PTT(226, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, NOF, NONE, PAY3),
+	NSE_PTT(227, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, NOF, UDP, PAY4),
+	NSE_PTT(228, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, NOF, TCP, PAY4),
+	NSE_PTT(229, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, NOF, SCTP, PAY4),
+	NSE_PTT(230, IP, IPV6, NOF, IP_GRENAT_MAC, IPV4, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(231),
+	NSE_PTT_UNUSED_ENTRY(232),
+
+	NSE_PTT(233, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, FRG, NONE, PAY3),
+	NSE_PTT(234, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, NOF, NONE, PAY3),
+	NSE_PTT(235, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, NOF, UDP, PAY4),
+	NSE_PTT(236, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, NOF, TCP, PAY4),
+	NSE_PTT(237, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, NOF, SCTP, PAY4),
+	NSE_PTT(238, IP, IPV6, NOF, IP_GRENAT_MAC, IPV6, NOF, ICMP, PAY4),
+
+	NSE_PTT_UNUSED_ENTRY(239),
+
+	[240 ... 255] = { 0, 0, 0, 0, 0, 0, 0, 0, 0 }
+};
+
+const u32 nse_hw_ptype_to_mbuf_ptype[256] __rte_cache_aligned = {
+	[17] = RTE_PTYPE_L2_ETHER,
+	[18] = RTE_PTYPE_L2_ETHER_TIMESYNC,
+	[20] = RTE_PTYPE_L2_ETHER_LLDP,
+	[23] = RTE_PTYPE_L2_ETHER_ARP,
+
+	[33] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_FRAG,
+	[34] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_NONFRAG,
+	[35] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_UDP,
+	[36] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_TCP,
+	[37] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_SCTP,
+	[38] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_L4_ICMP,
+
+	[41] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_FRAG,
+	[42] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_NONFRAG,
+	[43] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_UDP,
+	[44] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_TCP,
+	[45] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_SCTP,
+	[46] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_L4_ICMP,
+
+	[128] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[129] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[130] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[131] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[132] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[133] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[134] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[137] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[138] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[139] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[140] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[141] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[142] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[144] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[145] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[146] = RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[147] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[148] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[149] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[150] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[153] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[154] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[155] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[156] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[157] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[158] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[160] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[161] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[162] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[163] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[164] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[165] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[166] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[169] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[170] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[171] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[172] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[173] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[174] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[192] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[193] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[194] = RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[195] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[196] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[197] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[198] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[201] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[202] = RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[203] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[204] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[205] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[206] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_IP |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[208] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[209] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[210] = RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[211] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[212] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[213] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[214] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[217] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[218] = RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[219] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[220] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[221] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[222] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[224] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER,
+
+	[225] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[226] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[227] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[228] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[229] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[230] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+
+	[233] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_FRAG,
+	[234] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_NONFRAG,
+	[235] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_UDP,
+	[236] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_TCP,
+	[237] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_SCTP,
+	[238] = RTE_PTYPE_L2_ETHER |
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_TUNNEL_GRENAT |
+		RTE_PTYPE_INNER_L2_ETHER |
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN |
+		RTE_PTYPE_INNER_L4_ICMP,
+};
+
+static inline struct nse_rx_ptype_decoded
+nse_decode_rx_desc_ptype(u8 hw_ptype)
+{
+	return nse_hw_ptype_decoded[hw_ptype];
+}
+
+static inline u32
+nse_hw_ptype_2_mbuf_ptype(u8 hw_ptype)
+{
+	return nse_hw_ptype_to_mbuf_ptype[hw_ptype];
+}
+
+#endif /* _NSE_PTYPE_H_ */
diff --git a/drivers/net/nse/nse_rxtx.c b/drivers/net/nse/nse_rxtx.c
index a2c6ac77a5..ae16012dd2 100644
--- a/drivers/net/nse/nse_rxtx.c
+++ b/drivers/net/nse/nse_rxtx.c
@@ -4,6 +4,7 @@
 #include <ethdev_driver.h>
 #include <rte_mbuf.h>
 #include <rte_mbuf_ptype.h>
+#include <rte_prefetch.h>
 
 #include "nse_type.h"
 #include "nse_ethdev.h"
@@ -13,6 +14,7 @@
 #include "nse_sched.h"
 #include "nse_logs.h"
 #include "nse_hw_reg.h"
+#include "nse_ptype.h"
 
 static int
 nse_vsi_cfg_rx_ring(struct nse_ring *ring)
@@ -1489,3 +1491,822 @@ nse_free_queues(struct rte_eth_dev *dev)
 	}
 	dev->data->nb_tx_queues = 0;
 }
+
+int
+nse_rx_queue_count(void *rx_queue)
+{
+#define NSE_RXQ_SCAN_INTERVAL 4
+	volatile union nse_rx_desc *rxdp;
+	struct nse_rx_queue *rxq;
+	u16 desc = 0;
+
+	rxq = rx_queue;
+	rxdp = &rxq->rx_ring[rxq->rx_tail];
+
+	while ((desc < rxq->nb_rx_desc) &&
+	       (le16_to_cpu(rxdp->wb.status_error0) & NSE_RXD_STATUS0_DD_M)) {
+		/**
+		 * Check the DD bit of a rx descriptor of each 4 in a group,
+		 * to avoid checking too frequently and downgrading performance
+		 * too much.
+		 */
+		desc += NSE_RXQ_SCAN_INTERVAL;
+		rxdp += NSE_RXQ_SCAN_INTERVAL;
+		if (rxq->rx_tail + desc >= rxq->nb_rx_desc)
+			rxdp = &(rxq->rx_ring[rxq->rx_tail +
+				 desc - rxq->nb_rx_desc]);
+	}
+
+	return desc;
+}
+
+int
+nse_rx_descriptor_status(void *rx_queue, u16 offset)
+{
+	struct nse_rx_queue *rxq = rx_queue;
+	volatile union nse_rx_desc *rxdp;
+	u32 desc;
+
+	if (unlikely(offset >= rxq->nb_rx_desc))
+		return -EINVAL;
+
+	if (offset >= rxq->nb_rx_desc - rxq->nb_rx_hold)
+		return RTE_ETH_RX_DESC_UNAVAIL;
+
+	desc = rxq->rx_tail + offset;
+	if (desc >= rxq->nb_rx_desc)
+		desc -= rxq->nb_rx_desc;
+
+	rxdp = &rxq->rx_ring[desc];
+	if (le16_to_cpu(rxdp->wb.status_error0) & NSE_RXD_STATUS0_DD_M)
+		return RTE_ETH_RX_DESC_DONE;
+
+	return RTE_ETH_RX_DESC_AVAIL;
+}
+
+static inline void
+nse_rxd_to_vlan_tci(struct rte_mbuf *mb, union nse_rx_desc *rxd)
+{
+#ifndef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+	struct nse_32b_rx_desc_nic *rx_desc = (struct nse_32b_rx_desc_nic *)rxd;
+	u16 status0;
+	u8 status1;
+
+	status0 = le16_to_cpu(rx_desc->status_error0);
+	status1 = rx_desc->status_error1;
+
+	if ((status0 & NSE_RXD_STATUS0_L2TAG1P_M) && (status1 & NSE_RXD_STATUS1_L2TAG2P_M)) {
+		mb->ol_flags |= RTE_MBUF_F_RX_QINQ_STRIPPED | RTE_MBUF_F_RX_QINQ |
+				RTE_MBUF_F_RX_VLAN_STRIPPED | RTE_MBUF_F_RX_VLAN;
+
+		mb->vlan_tci_outer = le16_to_cpu(rx_desc->l2tag2_2nd);
+		mb->vlan_tci = le16_to_cpu(rx_desc->l2tag1_nextp);
+	} else if (status1 & NSE_RXD_STATUS1_L2TAG2P_M) {
+		mb->ol_flags |= RTE_MBUF_F_RX_VLAN | RTE_MBUF_F_RX_VLAN_STRIPPED;
+
+		mb->vlan_tci = le16_to_cpu(rx_desc->l2tag2_2nd);
+	} else if (status0 & NSE_RXD_STATUS0_L2TAG1P_M) {
+		mb->ol_flags |= RTE_MBUF_F_RX_VLAN | RTE_MBUF_F_RX_VLAN_STRIPPED;
+
+		mb->vlan_tci = le16_to_cpu(rx_desc->l2tag1_nextp);
+	}
+#else
+	struct nse_16b_rx_desc_nic *rx_desc = (struct nse_16b_rx_desc_nic *)rxd;
+	u16 status0;
+
+	status0 = le16_to_cpu(rx_desc->status_error0);
+
+	if (status0 & NSE_RXD_STATUS0_L2TAG1P_M) {
+		mb->ol_flags |= RTE_MBUF_F_RX_VLAN | RTE_MBUF_F_RX_VLAN_STRIPPED;
+
+		mb->vlan_tci = le16_to_cpu(rx_desc->l2tag1_nextp);
+	}
+#endif
+}
+
+/* Translate the rx descriptor status and error fields to pkt flags */
+static inline void
+nse_rxd_to_pkt_flags(struct rte_mbuf *mb, union nse_rx_desc *rxd)
+{
+#ifndef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+	struct nse_32b_rx_desc_nic *rx_desc = (struct nse_32b_rx_desc_nic *)rxd;
+#else
+	struct nse_16b_rx_desc_nic *rx_desc = (struct nse_16b_rx_desc_nic *)rxd;
+#endif
+	struct nse_rx_ptype_decoded decoded;
+	u16 status_error0;
+	u64 flags = 0;
+
+	mb->packet_type = nse_hw_ptype_2_mbuf_ptype(rx_desc->ptype);
+
+	status_error0 = le16_to_cpu(rx_desc->status_error0);
+
+	decoded = nse_decode_rx_desc_ptype(rx_desc->ptype);
+
+	if ((rx_desc->qsrc_sport_md01valid & NSE_RXD_QSRC_M) == NSE_RXD_QSRC_RSS)
+		flags |= RTE_MBUF_F_RX_RSS_HASH;
+	else if ((rx_desc->qsrc_sport_md01valid & NSE_RXD_QSRC_M) == NSE_RXD_QSRC_FD)
+		flags |= RTE_MBUF_F_RX_FDIR;
+
+	if (decoded.known && decoded.outer_ip) {
+		if (!(status_error0 & (NSE_RXD_STATUS0_XSUM_IPE_M |
+				       NSE_RXD_STATUS0_XSUM_L4E_M |
+				       NSE_RXD_STATUS0_XSUM_EIPE_M |
+				       NSE_RXD_STATUS0_XSUM_EUDPE_M))) {
+			flags |= (RTE_MBUF_F_RX_IP_CKSUM_GOOD |
+				  RTE_MBUF_F_RX_L4_CKSUM_GOOD |
+				  RTE_MBUF_F_RX_OUTER_L4_CKSUM_GOOD);
+		} else {
+			if (status_error0 & NSE_RXD_STATUS0_XSUM_IPE_M)
+				flags |= RTE_MBUF_F_RX_IP_CKSUM_BAD;
+			else
+				flags |= RTE_MBUF_F_RX_IP_CKSUM_GOOD;
+
+			if (status_error0 & NSE_RXD_STATUS0_XSUM_L4E_M)
+				flags |= RTE_MBUF_F_RX_L4_CKSUM_BAD;
+			else
+				flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+
+			if (status_error0 & NSE_RXD_STATUS0_XSUM_EIPE_M)
+				flags |= RTE_MBUF_F_RX_OUTER_IP_CKSUM_BAD;
+
+			if (status_error0 & NSE_RXD_STATUS0_XSUM_EUDPE_M)
+				flags |= RTE_MBUF_F_RX_OUTER_L4_CKSUM_BAD;
+			else
+				flags |= RTE_MBUF_F_RX_OUTER_L4_CKSUM_GOOD;
+		}
+	}
+
+	if (flags & RTE_MBUF_F_RX_RSS_HASH)
+		mb->hash.rss = le32_to_cpu(rx_desc->rss_hash);
+
+#ifndef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+	if (flags & RTE_MBUF_F_RX_FDIR) {
+		mb->hash.fdir.hash = le16_to_cpu(rx_desc->fdir_hash_result);
+		mb->hash.fdir.id = le16_to_cpu(rx_desc->fdir_filter_id);
+
+		flags |= RTE_MBUF_F_RX_FDIR_ID;
+	}
+#endif
+
+	mb->ol_flags |= flags;
+}
+
+static void
+nse_process_mbuf_fields_from_rxd(struct rte_mbuf *mb, union nse_rx_desc *rxd)
+{
+	nse_rxd_to_vlan_tci(mb, rxd);
+	nse_rxd_to_pkt_flags(mb, rxd);
+}
+
+u16
+nse_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
+{
+	struct nse_rx_queue *rxq = rx_queue;
+	volatile union nse_rx_desc *rx_ring;
+	struct rte_eth_dev_data *dev_data;
+	volatile union nse_rx_desc *rxdp;
+	struct nse_rx_entry *sw_ring;
+	struct nse_rx_entry *rxe;
+	struct rte_mbuf *nmb_pay;
+	union nse_rx_desc rxd;
+	struct rte_mbuf *nmb;
+	struct rte_mbuf *rxm;
+	u16 rx_packet_len;
+	u16 rx_header_len;
+	u16 rx_stat_err0;
+	u16 nb_hold = 0;
+	u16 nb_rx = 0;
+	u64 dma_addr;
+	u16 rx_id;
+
+	dev_data = rxq->vsi->pf->dev_data;
+	rx_ring = rxq->rx_ring;
+	sw_ring = rxq->sw_ring;
+	rx_id = rxq->rx_tail;
+
+	while (nb_rx < nb_pkts) {
+		rxdp = &rx_ring[rx_id];
+		rx_stat_err0 = le16_to_cpu(rxdp->wb.status_error0);
+
+		/* Check the DD bit first */
+		if (!(rx_stat_err0 & NSE_RXD_STATUS0_DD_M))
+			break;
+
+		rte_atomic_thread_fence(rte_memory_order_acquire);
+
+		/* allocate mbuf */
+		nmb = rte_mbuf_raw_alloc(rxq->mp);
+		if (unlikely(!nmb)) {
+			dev_data->rx_mbuf_alloc_failed++;
+			break;
+		}
+
+		rxd = *rxdp; /* copy descriptor in ring to temp variable */
+
+		nb_hold++;
+		rxe = &sw_ring[rx_id]; /* get corresponding mbuf in SW ring */
+		rx_id++;
+		if (unlikely(rx_id == rxq->nb_rx_desc))
+			rx_id = 0;
+		rxm = rxe->mbuf;
+		rxe->mbuf = nmb;
+		dma_addr = cpu_to_le64(rte_mbuf_data_iova_default(nmb));
+
+		if (!(rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+			/**
+			 * fill the read format of descriptor with physic address in
+			 * new allocated mbuf: nmb
+			 */
+			rxdp->read.hdr_addr = 0;
+			rxdp->read.pkt_addr = dma_addr;
+		} else {
+			/* allocate payload mbuf */
+			nmb_pay = rte_mbuf_raw_alloc(rxq->rxseg[1].mp);
+			if (unlikely(!nmb_pay)) {
+				dev_data->rx_mbuf_alloc_failed++;
+				rxe->mbuf = rxm;
+				nb_hold--;
+				if (unlikely(rx_id == 0))
+					rx_id = rxq->nb_rx_desc;
+
+				rx_id--;
+				rte_pktmbuf_free(nmb);
+				break;
+			}
+
+			nmb->next = nmb_pay;
+			nmb_pay->next = NULL;
+			nmb_pay->data_off = RTE_PKTMBUF_HEADROOM;
+
+			/**
+			 * fill the read format of descriptor with physic address in
+			 * new allocated mbuf: nmb
+			 */
+			rxdp->read.hdr_addr = dma_addr;
+			rxdp->read.pkt_addr = cpu_to_le64(rte_mbuf_data_iova_default(nmb_pay));
+		}
+
+		/* fill old mbuf with received descriptor: rxd */
+		rxm->data_off = RTE_PKTMBUF_HEADROOM;
+		rte_prefetch0(RTE_PTR_ADD(rxm->buf_addr, RTE_PKTMBUF_HEADROOM));
+		if (!(rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+			rxm->nb_segs = 1;
+			rxm->next = NULL;
+			/* calculate rx_packet_len of the received pkt */
+			rx_packet_len = le16_to_cpu(rxd.wb.pktlen_sph_reentry) &
+					NSE_RXD_PKT_LEN_M;
+			rxm->pkt_len = rx_packet_len;
+			rxm->data_len = rx_packet_len;
+		} else {
+			rxm->nb_segs = (u16)(rxm->nb_segs + rxm->next->nb_segs);
+			rxm->next->next = NULL;
+			/* calculate rx_packet_len of the received pkt */
+			rx_header_len = le16_to_cpu(rxd.wb.hdrlen_rsccnt) & NSE_RXD_HDR_LEN_M;
+			rx_packet_len = le16_to_cpu(rxd.wb.pktlen_sph_reentry) &
+					NSE_RXD_PKT_LEN_M;
+			rxm->data_len = rx_header_len;
+			rxm->pkt_len = rx_header_len + rx_packet_len;
+			rxm->next->data_len = rx_packet_len;
+
+#ifdef RTE_ETHDEV_DEBUG_RX
+			rte_pktmbuf_dump(stdout, rxm, rte_pktmbuf_pkt_len(rxm));
+#endif
+		}
+		rxm->port = rxq->port_id;
+		rxm->ol_flags = 0;
+
+		nse_process_mbuf_fields_from_rxd(rxm, &rxd);
+
+		/* copy old mbuf to rx_pkts */
+		rx_pkts[nb_rx++] = rxm;
+	}
+
+	rxq->rx_tail = rx_id;
+	/**
+	 * If the number of free RX descriptors is greater than the RX free
+	 * threshold of the queue, advance the receive tail register of queue.
+	 * Update that register with the value of the last processed RX
+	 * descriptor minus 1.
+	 */
+	nb_hold = (u16)(nb_hold + rxq->nb_rx_hold);
+	if (nb_hold > rxq->rx_free_thresh) {
+		rx_id = (u16)(rx_id == 0 ?
+			      (rxq->nb_rx_desc - 1) : (rx_id - 1));
+		/* write TAIL register */
+		rte_write32_wc(cpu_to_le32(rx_id), rxq->qrx_tail);
+		nb_hold = 0;
+	}
+	rxq->nb_rx_hold = nb_hold;
+
+	/* return received packet in the burst */
+	return nb_rx;
+}
+
+#define NSE_LOOK_AHEAD 8
+
+static inline int
+nse_rx_scan_hw_ring(struct nse_rx_queue *rxq)
+{
+	volatile union nse_rx_desc *rxdp;
+	s32 s[NSE_LOOK_AHEAD], nb_dd;
+	struct nse_rx_entry *rxep;
+	union nse_rx_desc rxd;
+	u16 pkt_len, hdr_len;
+	struct rte_mbuf *mb;
+	s32 i, j, nb_rx = 0;
+	u16 stat_err0;
+
+	rxdp = &rxq->rx_ring[rxq->rx_tail];
+	rxep = &rxq->sw_ring[rxq->rx_tail];
+
+	stat_err0 = le16_to_cpu(rxdp->wb.status_error0);
+
+	/* Make sure there is at least 1 packet to receive */
+	if (!(stat_err0 & NSE_RXD_STATUS0_DD_M))
+		return 0;
+
+	/**
+	 * Scan LOOK_AHEAD descriptors at a time to determine which
+	 * descriptors reference packets that are ready to be received.
+	 */
+	for (i = 0; i < NSE_RX_MAX_BURST; i += NSE_LOOK_AHEAD,
+	     rxdp += NSE_LOOK_AHEAD, rxep += NSE_LOOK_AHEAD) {
+		/* Read desc statuses backwards to avoid race condition */
+		for (j = NSE_LOOK_AHEAD - 1; j >= 0; j--)
+			s[j] = le16_to_cpu(rxdp[j].wb.status_error0);
+
+		rte_atomic_thread_fence(rte_memory_order_acquire);
+
+		/* Compute how many status bits were set */
+		for (j = 0, nb_dd = 0; j < NSE_LOOK_AHEAD; j++)
+			nb_dd += s[j] & NSE_RXD_STATUS0_DD_M;
+
+		nb_rx += nb_dd;
+
+		/* Translate descriptor info to mbuf parameters */
+		for (j = 0; j < nb_dd; j++) {
+			mb = rxep[j].mbuf;
+			if (!(rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+				pkt_len = (le16_to_cpu(rxdp[j].wb.pktlen_sph_reentry) &
+					NSE_RXD_PKT_LEN_M);
+				mb->data_len = pkt_len;
+				mb->pkt_len = pkt_len;
+			} else {
+				mb->nb_segs = 2;
+				mb->next->next = NULL;
+				hdr_len = le16_to_cpu(rxdp[j].wb.hdrlen_rsccnt) &
+					NSE_RXD_HDR_LEN_M;
+				pkt_len = (le16_to_cpu(rxdp[j].wb.pktlen_sph_reentry) &
+					NSE_RXD_PKT_LEN_M);
+				mb->data_len = hdr_len;
+				mb->pkt_len = hdr_len + pkt_len;
+				mb->next->data_len = pkt_len;
+#ifdef RTE_ETHDEV_DEBUG_RX
+				rte_pktmbuf_dump(stdout, mb, rte_pktmbuf_pkt_len(mb));
+#endif
+			}
+
+			mb->ol_flags = 0;
+
+			rxd = rxdp[j];
+			nse_process_mbuf_fields_from_rxd(mb, &rxd);
+		}
+
+		for (j = 0; j < NSE_LOOK_AHEAD; j++)
+			rxq->rx_stage[i + j] = rxep[j].mbuf;
+
+		if (nb_dd != NSE_LOOK_AHEAD)
+			break;
+	}
+
+	/* Clear software ring entries */
+	for (i = 0; i < nb_rx; i++)
+		rxq->sw_ring[rxq->rx_tail + i].mbuf = NULL;
+
+	PMD_RX_LOG(DEBUG, "port_id=%u, queue_id=%u, nb_rx=%d",
+		   rxq->port_id, rxq->queue_id, nb_rx);
+
+	return nb_rx;
+}
+
+static inline u16
+nse_rx_fill_from_stage(struct nse_rx_queue *rxq,
+		       struct rte_mbuf **rx_pkts,
+		       u16 nb_pkts)
+{
+	struct rte_mbuf **stage;
+	u16 i;
+
+	stage = &rxq->rx_stage[rxq->rx_next_avail];
+
+	nb_pkts = (u16)RTE_MIN(nb_pkts, rxq->rx_nb_avail);
+
+	for (i = 0; i < nb_pkts; i++)
+		rx_pkts[i] = stage[i];
+
+	rxq->rx_nb_avail = (u16)(rxq->rx_nb_avail - nb_pkts);
+	rxq->rx_next_avail = (u16)(rxq->rx_next_avail + nb_pkts);
+
+	return nb_pkts;
+}
+
+static inline int
+nse_rx_alloc_bufs(struct nse_rx_queue *rxq)
+{
+	volatile union nse_rx_desc *rxdp;
+	struct nse_rx_entry *rxep;
+	struct rte_mbuf *mb;
+	int diag, diag_pay;
+	u16 alloc_idx, i;
+	u64 dma_addr;
+	u64 pay_addr;
+
+	/* Allocate buffers in bulk */
+	alloc_idx = (u16)(rxq->rx_free_trigger - (rxq->rx_free_thresh - 1));
+	rxep = &rxq->sw_ring[alloc_idx];
+	diag = rte_mempool_get_bulk(rxq->mp, (void *)rxep,
+				    rxq->rx_free_thresh);
+	if (unlikely(diag != 0)) {
+		PMD_RX_LOG(ERR, "Failed to get mbufs in bulk");
+		return -ENOMEM;
+	}
+
+	if (rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) {
+		diag_pay = rte_mempool_get_bulk(rxq->rxseg[1].mp,
+				(void *)rxq->sw_split_buf, rxq->rx_free_thresh);
+		if (unlikely(diag_pay != 0)) {
+			PMD_RX_LOG(ERR, "Failed to get payload mbufs in bulk");
+			rte_mempool_put_bulk(rxq->mp, (void **)rxep,
+					     rxq->rx_free_thresh);
+			memset(rxep, 0, sizeof(*rxep) * rxq->rx_free_thresh);
+			return -ENOMEM;
+		}
+	}
+
+	rxdp = &rxq->rx_ring[alloc_idx];
+	for (i = 0; i < rxq->rx_free_thresh; i++) {
+		if (likely(i < (rxq->rx_free_thresh - 1)))
+			/* Prefetch next mbuf */
+			rte_prefetch0(rxep[i + 1].mbuf);
+
+		mb = rxep[i].mbuf;
+		rte_mbuf_refcnt_set(mb, 1);
+		mb->next = NULL;
+		mb->data_off = RTE_PKTMBUF_HEADROOM;
+		mb->nb_segs = 1;
+		mb->port = rxq->port_id;
+		dma_addr = cpu_to_le64(rte_mbuf_data_iova_default(mb));
+
+		if (!(rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+			mb->next = NULL;
+			rxdp[i].read.hdr_addr = 0;
+			rxdp[i].read.pkt_addr = dma_addr;
+		} else {
+			mb->next = rxq->sw_split_buf[i].mbuf;
+			rte_mbuf_refcnt_set(mb->next, 1);
+			mb->next->next = NULL;
+			mb->next->data_off = RTE_PKTMBUF_HEADROOM;
+			mb->next->nb_segs = 1;
+			mb->next->port = rxq->port_id;
+			pay_addr = cpu_to_le64(rte_mbuf_data_iova_default(mb->next));
+			rxdp[i].read.hdr_addr = dma_addr;
+			rxdp[i].read.pkt_addr = pay_addr;
+		}
+	}
+
+	/* Update Rx tail register */
+	writel(rxq->rx_free_trigger, rxq->qrx_tail);
+
+	rxq->rx_free_trigger = (u16)(rxq->rx_free_trigger + rxq->rx_free_thresh);
+	if (rxq->rx_free_trigger >= rxq->nb_rx_desc)
+		rxq->rx_free_trigger = (u16)(rxq->rx_free_thresh - 1);
+
+	return 0;
+}
+
+static inline u16
+nse_rx_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
+{
+	struct nse_rx_queue *rxq = (struct nse_rx_queue *)rx_queue;
+	u16 nb_rx = 0;
+
+	if (!nb_pkts)
+		return 0;
+
+	if (rxq->rx_nb_avail)
+		return nse_rx_fill_from_stage(rxq, rx_pkts, nb_pkts);
+
+	nb_rx = (u16)nse_rx_scan_hw_ring(rxq);
+	rxq->rx_next_avail = 0;
+	rxq->rx_nb_avail = nb_rx;
+	rxq->rx_tail = (u16)(rxq->rx_tail + nb_rx);
+
+	if (rxq->rx_tail > rxq->rx_free_trigger) {
+		if (nse_rx_alloc_bufs(rxq) != 0) {
+			u16 i, j;
+
+			rxq->vsi->pf->dev_data->rx_mbuf_alloc_failed +=
+				rxq->rx_free_thresh;
+			PMD_RX_LOG(DEBUG, "Rx mbuf alloc failed for "
+				   "port_id=%u, queue_id=%u",
+				   rxq->port_id, rxq->queue_id);
+			rxq->rx_nb_avail = 0;
+			rxq->rx_tail = (u16)(rxq->rx_tail - nb_rx);
+			for (i = 0, j = rxq->rx_tail; i < nb_rx; i++, j++)
+				rxq->sw_ring[j].mbuf = rxq->rx_stage[i];
+
+			return 0;
+		}
+	}
+
+	if (rxq->rx_tail >= rxq->nb_rx_desc)
+		rxq->rx_tail = 0;
+
+	if (rxq->rx_nb_avail)
+		return nse_rx_fill_from_stage(rxq, rx_pkts, nb_pkts);
+
+	return 0;
+}
+
+static u16
+nse_recv_pkts_bulk_alloc(void *rx_queue, struct rte_mbuf **rx_pkts,
+			 u16 nb_pkts)
+{
+	u16 nb_rx = 0;
+	u16 count;
+	u16 n;
+
+	if (unlikely(nb_pkts == 0))
+		return nb_rx;
+
+	if (likely(nb_pkts <= NSE_RX_MAX_BURST))
+		return nse_rx_recv_pkts(rx_queue, rx_pkts, nb_pkts);
+
+	while (nb_pkts) {
+		n = RTE_MIN(nb_pkts, NSE_RX_MAX_BURST);
+		count = nse_rx_recv_pkts(rx_queue, &rx_pkts[nb_rx], n);
+		nb_rx = (u16)(nb_rx + count);
+		nb_pkts = (u16)(nb_pkts - count);
+		if (count < n)
+			break;
+	}
+
+	return nb_rx;
+}
+
+static u16
+nse_recv_scattered_pkts(void *rx_queue,
+		  struct rte_mbuf **rx_pkts,
+		  u16 nb_pkts)
+{
+	struct nse_rx_queue *rxq = rx_queue;
+	volatile union nse_rx_desc *rx_ring;
+	volatile union nse_rx_desc *rxdp;
+	struct nse_rx_entry *sw_ring;
+	struct rte_mbuf *first_seg;
+	struct rte_mbuf *last_seg;
+	struct nse_rx_entry *rxe;
+	union nse_rx_desc rxd;
+	struct rte_mbuf *nmb;
+	struct rte_mbuf *rxm;
+	u16 rx_packet_len;
+	u16 rx_stat_err0;
+	u16 nb_hold = 0;
+	u16 nb_rx = 0;
+	u64 dma_addr;
+	u16 rx_id;
+
+	rx_ring = rxq->rx_ring;
+	sw_ring = rxq->sw_ring;
+	first_seg = rxq->pkt_first_seg;
+	last_seg = rxq->pkt_last_seg;
+	rx_id = rxq->rx_tail;
+
+	while (nb_rx < nb_pkts) {
+		rxdp = &rx_ring[rx_id];
+		rx_stat_err0 = le16_to_cpu(rxdp->wb.status_error0);
+
+		/* Check the DD bit first */
+		if (!(rx_stat_err0 & NSE_RXD_STATUS0_DD_M))
+			break;
+
+		rte_atomic_thread_fence(rte_memory_order_acquire);
+
+		/* allocate mbuf */
+		nmb = rte_mbuf_raw_alloc(rxq->mp);
+		if (unlikely(!nmb)) {
+			rxq->vsi->pf->dev_data->rx_mbuf_alloc_failed++;
+			break;
+		}
+		rxd = *rxdp; /* copy descriptor in ring to temp variable */
+
+		nb_hold++;
+		rxe = &sw_ring[rx_id]; /* get corresponding mbuf in SW ring */
+		rx_id++;
+		if (unlikely(rx_id == rxq->nb_rx_desc))
+			rx_id = 0;
+
+		/* Prefetch next mbuf */
+		rte_prefetch0(sw_ring[rx_id].mbuf);
+
+		/**
+		 * When next RX descriptor is on a cache line boundary,
+		 * prefetch the next 4 RX descriptors and next 8 pointers
+		 * to mbufs.
+		 */
+		if ((rx_id & 0x3) == 0) {
+			rte_prefetch0(&rx_ring[rx_id]);
+			rte_prefetch0(&sw_ring[rx_id]);
+		}
+
+		rxm = rxe->mbuf;
+		rxe->mbuf = nmb;
+		dma_addr = cpu_to_le64(rte_mbuf_data_iova_default(nmb));
+
+		/* Set data buffer address and data length of the mbuf */
+		rxdp->read.hdr_addr = 0;
+		rxdp->read.pkt_addr = dma_addr;
+		rx_packet_len = le16_to_cpu(rxd.wb.pktlen_sph_reentry) &
+				NSE_RXD_PKT_LEN_M;
+		rxm->data_len = rx_packet_len;
+		rxm->next = NULL;
+		rxm->data_off = RTE_PKTMBUF_HEADROOM;
+
+		/**
+		 * If this is the first buffer of the received packet, set the
+		 * pointer to the first mbuf of the packet and initialize its
+		 * context. Otherwise, update the total length and the number
+		 * of segments of the current scattered packet, and update the
+		 * pointer to the last mbuf of the current packet.
+		 */
+		if (!first_seg) {
+			first_seg = rxm;
+			first_seg->nb_segs = 1;
+			first_seg->pkt_len = rx_packet_len;
+		} else {
+			first_seg->pkt_len += rx_packet_len;
+			first_seg->nb_segs++;
+			last_seg->next = rxm;
+		}
+
+		/**
+		 * If this is not the last buffer of the received packet,
+		 * update the pointer to the last mbuf of the current scattered
+		 * packet and continue to parse the RX ring.
+		 */
+		if (!(rx_stat_err0 & NSE_RXD_STATUS0_EOP_M)) {
+			last_seg = rxm;
+			continue;
+		}
+
+		rxm->next = NULL;
+
+		first_seg->port = rxq->port_id;
+		first_seg->ol_flags = 0;
+
+		nse_process_mbuf_fields_from_rxd(first_seg, &rxd);
+
+		/* Prefetch data of first segment, if configured to do so. */
+		rte_prefetch0(RTE_PTR_ADD(first_seg->buf_addr,
+					  first_seg->data_off));
+		rx_pkts[nb_rx++] = first_seg;
+		first_seg = NULL;
+	}
+
+	/* Record index of the next RX descriptor to probe. */
+	rxq->rx_tail = rx_id;
+	rxq->pkt_first_seg = first_seg;
+	rxq->pkt_last_seg = last_seg;
+
+	/**
+	 * If the number of free RX descriptors is greater than the RX free
+	 * threshold of the queue, advance the Receive Descriptor Tail (RDT)
+	 * register. Update the RDT with the value of the last processed RX
+	 * descriptor minus 1, to guarantee that the RDT register is never
+	 * equal to the RDH register, which creates a "full" ring situation
+	 * from the hardware point of view.
+	 */
+	nb_hold = (u16)(nb_hold + rxq->nb_rx_hold);
+	if (nb_hold > rxq->rx_free_thresh) {
+		rx_id = (u16)(rx_id == 0 ?
+				 (rxq->nb_rx_desc - 1) : (rx_id - 1));
+		/* write TAIL register */
+		rte_write32_wc(cpu_to_le32(rx_id), rxq->qrx_tail);
+		nb_hold = 0;
+	}
+	rxq->nb_rx_hold = nb_hold;
+
+	/* return received packet in the burst */
+	return nb_rx;
+}
+
+const u32 *
+nse_dev_supported_ptypes_get(struct rte_eth_dev *dev __rte_unused,
+			     size_t *no_of_elements)
+{
+	static const u32 ptypes_os[] = {
+		RTE_PTYPE_L2_ETHER,
+		RTE_PTYPE_L2_ETHER_TIMESYNC,
+		RTE_PTYPE_L2_ETHER_LLDP,
+		RTE_PTYPE_L2_ETHER_ARP,
+		RTE_PTYPE_L3_IPV4_EXT_UNKNOWN,
+		RTE_PTYPE_L3_IPV6_EXT_UNKNOWN,
+		RTE_PTYPE_L4_FRAG,
+		RTE_PTYPE_L4_ICMP,
+		RTE_PTYPE_L4_NONFRAG,
+		RTE_PTYPE_L4_SCTP,
+		RTE_PTYPE_L4_TCP,
+		RTE_PTYPE_L4_UDP,
+		RTE_PTYPE_TUNNEL_GRENAT,
+		RTE_PTYPE_TUNNEL_IP,
+		RTE_PTYPE_INNER_L2_ETHER,
+		RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN,
+		RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN,
+		RTE_PTYPE_INNER_L4_FRAG,
+		RTE_PTYPE_INNER_L4_ICMP,
+		RTE_PTYPE_INNER_L4_NONFRAG,
+		RTE_PTYPE_INNER_L4_SCTP,
+		RTE_PTYPE_INNER_L4_TCP,
+		RTE_PTYPE_INNER_L4_UDP,
+	};
+
+	*no_of_elements = RTE_DIM(ptypes_os);
+	return ptypes_os;
+}
+
+void
+nse_set_rx_function(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_rx_queue *rxq;
+	u32 frame_size, buf_size;
+	u16 i;
+
+	PMD_INIT_FUNC_TRACE();
+
+	dev->data->scattered_rx = 0;
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		rxq = dev->data->rx_queues[i];
+		if (!rxq)
+			continue;
+		if (rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)
+			continue;
+		buf_size = rte_pktmbuf_data_room_size(rxq->mp) - RTE_PKTMBUF_HEADROOM;
+		buf_size = RTE_ALIGN_FLOOR(buf_size, BIT(NSE_LAN_RXQ_CTX_DBUFF_SHIFT));
+		buf_size = RTE_MIN(buf_size, (u32)NSE_RX_MAX_DATA_BUF_SIZE);
+		frame_size = dev->data->mtu + NSE_ETH_OVERHEAD;
+		if ((rxq->offloads & RTE_ETH_RX_OFFLOAD_SCATTER) || frame_size > buf_size)
+			dev->data->scattered_rx = 1;
+	}
+
+	if (dev->data->scattered_rx) {
+		/* Set the non-LRO scattered function */
+		PMD_INIT_LOG(DEBUG,
+			     "Using a Scattered function on port %d.",
+			     dev->data->port_id);
+		dev->rx_pkt_burst = nse_recv_scattered_pkts;
+	} else if (ad->rx_bulk_alloc_allowed) {
+		PMD_INIT_LOG(DEBUG,
+			     "Rx Burst Bulk Alloc Preconditions are "
+			     "satisfied. Rx Burst Bulk Alloc function "
+			     "will be used on port %d.",
+			     dev->data->port_id);
+		dev->rx_pkt_burst = nse_recv_pkts_bulk_alloc;
+	} else {
+		PMD_INIT_LOG(DEBUG,
+			     "Rx Burst Bulk Alloc Preconditions are not "
+			     "satisfied, Normal Rx will be used on port %d.",
+			     dev->data->port_id);
+		dev->rx_pkt_burst = nse_recv_pkts;
+	}
+}
+
+static const struct {
+	eth_rx_burst_t pkt_burst;
+	const char *info;
+} nse_rx_burst_infos[] = {
+	{ nse_recv_scattered_pkts,          "Scalar Scattered" },
+	{ nse_recv_pkts_bulk_alloc,         "Scalar Bulk Alloc" },
+	{ nse_recv_pkts,                    "Scalar" },
+};
+
+int
+nse_rx_burst_mode_get(struct rte_eth_dev *dev, __rte_unused u16 queue_id,
+		      struct rte_eth_burst_mode *mode)
+{
+	eth_rx_burst_t pkt_burst = dev->rx_pkt_burst;
+	int ret = -EINVAL;
+	unsigned int i;
+
+	for (i = 0; i < RTE_DIM(nse_rx_burst_infos); ++i) {
+		if (pkt_burst == nse_rx_burst_infos[i].pkt_burst) {
+			snprintf(mode->info, sizeof(mode->info), "%s",
+				 nse_rx_burst_infos[i].info);
+			ret = 0;
+			break;
+		}
+	}
+
+	return ret;
+}
diff --git a/drivers/net/nse/nse_rxtx.h b/drivers/net/nse/nse_rxtx.h
index 98eefb54f6..ca142ee2ff 100644
--- a/drivers/net/nse/nse_rxtx.h
+++ b/drivers/net/nse/nse_rxtx.h
@@ -152,4 +152,13 @@ void nse_dev_txq_info_get(struct rte_eth_dev *dev, u16 queue_id,
 int nse_start_queues(struct rte_eth_dev *dev);
 void nse_free_queues(struct rte_eth_dev *dev);
 
+int nse_rx_queue_count(void *rx_queue);
+int nse_rx_descriptor_status(void *rx_queue, u16 offset);
+u16 nse_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts);
+const u32 *nse_dev_supported_ptypes_get(struct rte_eth_dev *dev,
+					size_t *no_of_elements);
+void nse_set_rx_function(struct rte_eth_dev *dev);
+int nse_rx_burst_mode_get(struct rte_eth_dev *dev, u16 queue_id,
+			  struct rte_eth_burst_mode *mode);
+
 #endif /* _NSE_RXTX_H_ */
-- 
2.51.0


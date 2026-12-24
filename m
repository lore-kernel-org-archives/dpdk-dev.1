Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1384606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:59:14 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3C21640A7F;
	Thu, 24 Dec 2026 03:55:51 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id 11470406B6
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:45 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080936t75fdab35
X-QQ-Originating-IP: j1XhYgeKE0B3X5ua8ZQSJZdEFn1f0tkiI0aYRKsMxo4=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4608297843880018186
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 25/29] net/nse: add statistics counters
Date: Thu, 24 Dec 2026 10:54:28 +0800
Message-Id: <20261224025432.17972-26-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M6KHmhDZNJ1FuTONAMEZVOlsNrl9fIj4EsEjH1pa/yutvmcnSEcKXjOh
 dx67pW2lVSXx0Xzj9VgnO/bgk0xPMQ9gpn4lKhhBjYB+rRx2IPup+PxfN1rgBI0BX86f0Ok
 3eOPS5AWIGJeV3ORyGiSQy4PmDphFLDXLtlafIloOCxc22PcCj4AfRHKvWB5FFtV25ylwsX
 qofdO659jYcaOyooihukB58+vsENqWXlgXc4HCu6lcIErn/C/5/8jhuEH7YhQY4WHBPmr+B
 dpBGb+saI266hgbHgQ0tcY6DGx8UVl4VtY9rW14b5lQUszFjhdD6fPwWJpNgDUCJ5JsMmUw
 +AObgu7yrRdFNBcgVQZZ9eQ8RF8VnpyQ7ppYtH3iSNmar2XtlQMYjhZfRnCcrbZog0cdeFn
 n5c6NVWBpC4K5nKvxUQPsyi5i7gMo+iOlAh5524GMH5CeFuQ1Y9BUzcXHe3tp1uqzUb5Sus
 OB+zk/iliL+iLLAqzDitLebhg94XecyJs+eCyPyoOfFCZBZOwNMutDMQJJUwZubWGxsSWGV
 KapODVnWIIygKrbiX83bLWlAgryvfzBAp761kq4mASd5axCekIafQU1rCBcqiJ9LYlK5DYY
 0w/54GOh63uc/RsTzSD9/DUA9QGJP7fC6t7CehP/HlQjGPXIMBLUq3kONF9gWTSOskqMgH0
 YraLtrd+A2I/NAJY6mGUSsB6OvbplhGyd6EdWxwprpR1xF0ICNiKwZ7Kg5UFiFrSTo3oQFt
 7mGROBpepzplbWwp6A1zY5wBhaP8eYw4r55Vi+S+tJXO2SrWEQ5zZb6zKLxhxmfK8u++jFq
 JDLucQBukOugFhX2zfoGCDZwqq2Dkis3tBsiYLzz58+VHpnyX6ejgtMytoZ3oc5C+tXt51y
 JRIVAm3beTgYU1U89bNFlUaDDS7ZXr2pzFoAgBfQkYZAZgBDHH8Iv4hCyTNsgWIxxW3Bc78
 SdxFiNV3Sh7yF4x5uhIuFg68KjCB9frrx3N7/Y8991QJMa7gObWmpQVS3hD9NNP9oC4Exws
 mB5YEoy1y0nvPzHQFp8j16U2h6hQXh8QGRF/LEorKdp3EN/A92eIkfNTKISDk=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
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

Implement the stats_get, stats_reset, xstats_get, xstats_get_names and
xstats_reset ethdev callbacks.

Add AdminQ commands and structures to read LMAC, DMA per-VSI and QoS DB
statistics. Normalize the raw hardware counters in nse_common, handling
read-clear accumulation and converting LMAC type1/type2 counters into
the common port statistics layout. Update software counters in ethdev
from the normalized values.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   1 +
 doc/guides/nics/nse.rst          |   2 +
 drivers/net/nse/nse_adminq.h     | 480 ++++++++++++++++++++++++++
 drivers/net/nse/nse_common.c     | 193 +++++++++++
 drivers/net/nse/nse_common.h     |   9 +
 drivers/net/nse/nse_ethdev.c     | 562 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_ethdev.h     |  20 ++
 drivers/net/nse/nse_lmac_phy.c   | 291 +++++++++++++++-
 drivers/net/nse/nse_rxtx.c       |  19 ++
 drivers/net/nse/nse_rxtx.h       |   6 +
 drivers/net/nse/nse_type.h       | 123 +++++++
 11 files changed, 1705 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index ff06c75c87..b5bdcc25ba 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -24,6 +24,7 @@ Inner L3 checksum    = P
 Inner L4 checksum    = P
 Packet type parsing  = Y
 Descriptor status    = Y
+Extended stats       = Y
 FW version           = Y
 Multiprocess aware   = Y
 Linux                = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index fc8502dae1..a03e5d70f5 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -24,6 +24,8 @@ Features
 - MAC filtering
 - Promiscuous mode
 - Multicast mode
+- Port hardware statistics
+- Extended statistics
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index f15f853233..67f0ce8f43 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -539,6 +539,149 @@ struct __rte_packed_begin nse_aqc_legacy_fltrs {
 #define NSE_LEGACY_ETYPE_FLTR_ETYPE(v)		NSE_S((v), 0xFFFF, 0) /* content0 Bit 15:0 */
 #define NSE_LEGACY_ETYPE_FLTR_VSI_LIST(v)	NSE_S((v), 0xFF, 0) /* content1 Bit 7:0 */
 
+struct __rte_packed_begin nse_aqc_qos_db_rpb_stat_cnt_amber {
+	/* reg_rpb_rana[0, 1, 2, 3] /stat */
+	__le32 rpb_stat;
+	__le32 rpb_pb_sz_used[8];
+	__le32 rpb_tc_share_sz_used[8];
+	__le32 rpb_share_sz_used;
+	__le32 rpb_global_sz_used;
+	__le32 rpb_exist_pkt_cnt[8];
+	__le32 rpb_pb_linklist_ptr[8];
+	__le32 rpb_fbcb_linklist_ptr;
+	__le32 rpb_tc_tail_stat1[8];
+	__le32 rpb_tc_tail_stat2[8];
+
+	/* reg_rpb_rana[0, 1, 2, 3] /cnt */
+	__le32 rpb_rx_pkt[8];
+	__le32 rpb_miss_pkt[8];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_rdb_stat_cnt_amber {
+	/* reg_rdb[0, 1] /stat */
+	__le32 rdb_stat;
+	__le32 rdb_pb_sz_used;
+	__le32 rdb_exist_pkt_cnt;
+	__le32 rdb_exist_mpo_cnt;
+	__le32 rdb_pb_linklist_ptr;
+	__le32 rdb_fbcb_linklist_ptr;
+	__le32 rdb_inter_buf_stat;
+
+	/* reg_rdb[0, 1] /cnt */
+	__le32 rdb_rx_pkt;
+	__le32 rdb_drp_pkt;
+	__le32 rdb_miss_pkt;
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_tdb_stat_cnt_amber {
+	/* reg_tdb[0, 1] /stat */
+	__le32 tdb_stat;
+	__le32 tdb_pb_sz_used[32];
+	__le32 tdb_tc_share_sz_used[32];
+	__le32 tdb_share_sz_used;
+	__le32 tdb_exist_pkt_cnt[32];
+	__le32 tdb_exist_mpo_cnt[32];
+	__le32 tdb_pb_linklist_ptr[32];
+	__le32 tdb_fbcb_linklist_ptr;
+
+	/* reg_tdb[0, 1] /cnt */
+	__le32 tdb_rx_pkt[32];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_trt_stat_cnt_amber {
+	/* reg_trt[0, 1] /stat */
+	__le32 trt_stat;
+	__le32 trt_pb_sz_used[17];
+	__le32 trt_tc_share_sz_used[17];
+	__le32 trt_share_sz_used;
+	__le32 trt_exist_pkt_cnt[17];
+	__le32 trt_pb_linklist_ptr[17];
+	__le32 trt_fbcb_linklist_ptr;
+	__le32 trt_rfcs;
+	__le32 trt_frsz_ctl_stat;
+	__le32 trt_frsz_ctl_stat1;
+	__le32 trt_tx_ctl_stat;
+	__le32 trt_pkt_rel_stat;
+
+	/* reg_trt[0, 1] /cnt */
+	__le32 out_pkt[2];
+	__le32 lpbk_pkt;
+	__le32 mng_pkt;
+	__le32 lpbk_drp_pkt;
+	__le32 mng_drp_pkt;
+	__le32 mng_oversz_drp_pkt;
+	__le32 nodst_drp_pkt;
+	__le32 mpos_drp_pkt;
+	__le32 flush_drp_pkt[16];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_stat_cnt_amber {
+	nse_aqc_generic_common_hdr_t hdr;
+	struct nse_aqc_qos_db_rpb_stat_cnt_amber rpb[4];
+	struct nse_aqc_qos_db_rdb_stat_cnt_amber rdb[2];
+	struct nse_aqc_qos_db_tdb_stat_cnt_amber tdb[2];
+	struct nse_aqc_qos_db_trt_stat_cnt_amber trt[2];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_rpb_stat_cnt_ms {
+	/* reg_rpb0 /buffer_stat, stat, cnt */
+	__le32 port_global_used;
+	__le32 port_share_used;
+	__le32 tc_share_used[8];
+	__le32 tc_dedicate_used[8];
+	__le32 rpb_stat;
+	__le32 tc_pfc_stat;
+	__le32 rpb_fifo_stat1;
+	__le32 tc_linklist_ptr[8];
+	__le32 free_linklist_ptr;
+	__le32 rpb_exist_cnt[9];
+	__le32 rpb_rx_cnt[9];
+	__le32 rpb_mcast_cnt[9];
+	__le32 rpb_miss_cnt[9];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_rdb_stat_cnt_ms {
+	/* reg_rdb0 / stat, cnt */
+	__le32 rdb_stat;
+	__le32 rdb_pb_sz_used;
+	__le32 rdb_exist_pkt_cnt;
+	__le32 rdb_exist_mpo_cnt;
+	__le32 rdb_pb_linklist_ptr;
+	__le32 rdb_fbcb_linklist_ptr;
+	__le32 rdb_rx_pkt;
+	__le32 rdb_drp_pkt;
+	__le32 rdb_miss_pkt;
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_tdb_stat_cnt_ms {
+	/* reg_tdb0 / stat, cnt */
+	__le32 tdb_stat;
+	__le32 tdb_pb_sz_used[8];
+	__le32 tdb_tc_share_sz_used[8];
+	__le32 tdb_share_sz_used;
+	__le32 tdb_exist_pkt_cnt[8];
+	__le32 tdb_exist_mpo_cnt[8];
+	__le32 tdb_pb_linklist_ptr[8];
+	__le32 tdb_fbcb_linklist_ptr;
+	__le32 tdb_rx_pkt[8];
+} __rte_packed_end;
+
+struct __rte_packed_begin nse_aqc_qos_db_stat_cnt_ms {
+	nse_aqc_generic_common_hdr_t hdr;
+	struct nse_aqc_qos_db_rpb_stat_cnt_ms rpb;
+	struct nse_aqc_qos_db_rdb_stat_cnt_ms rdb;
+	struct nse_aqc_qos_db_tdb_stat_cnt_ms tdb;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_QOS_DB_GET_STAT_CNT */
+struct __rte_packed_begin nse_aqc_qos_db_stat_cnt {
+	union {
+		nse_aqc_generic_common_hdr_t hdr; /* common header to amber and ms */
+		struct nse_aqc_qos_db_stat_cnt_amber amber;
+		struct nse_aqc_qos_db_stat_cnt_ms ms;
+	};
+} __rte_packed_end;
+
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_RW_CTL */
 struct __rte_packed_begin nse_aqc_qos_sch_rw_ctl {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -815,6 +958,277 @@ struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
 	};
 } __rte_packed_end;
 
+enum lmac_type1_tx_stats_id {
+	LMAC_TYPE1_TX_OCTET_COUNT_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_OCTET_COUNT_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_FRAME_COUNT_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_FRAME_COUNT_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_BROADCAST_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_TX_BROADCAST_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_TX_MULTICAST_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_TX_MULTICAST_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_TX_64OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_64OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_65TO127OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_65TO127OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_128TO255OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_128TO255OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_256TO511OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_256TO511OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_512TO1023OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_512TO1023OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_1024TOMAXOCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_1024TOMAXOCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_UNICAST_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_UNICAST_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_MULTICAST_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_MULTICAST_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_BROADCAST_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_TX_BROADCAST_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_TX_UNDERFLOW_ERROR_FRAMES_LOW,
+	LMAC_TYPE1_TX_UNDERFLOW_ERROR_FRAMES_HIGH,
+	LMAC_TYPE1_TX_OCTET_COUNT_GOOD_LOW,
+	LMAC_TYPE1_TX_OCTET_COUNT_GOOD_HIGH,
+	LMAC_TYPE1_TX_FRAME_COUNT_GOOD_LOW,
+	LMAC_TYPE1_TX_FRAME_COUNT_GOOD_HIGH,
+	LMAC_TYPE1_TX_PAUSE_FRAMES_LOW,
+	LMAC_TYPE1_TX_PAUSE_FRAMES_HIGH,
+	LMAC_TYPE1_TX_VLAN_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_TX_VLAN_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_TX_STATS_ID_MAX,
+};
+
+enum lmac_type1_rx_stats_id {
+	LMAC_TYPE1_RX_FRAME_COUNT_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_FRAME_COUNT_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_OCTET_COUNT_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_OCTET_COUNT_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_OCTET_COUNT_GOOD_LOW,
+	LMAC_TYPE1_RX_OCTET_COUNT_GOOD_HIGH,
+	LMAC_TYPE1_RX_BROADCAST_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_RX_BROADCAST_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_RX_MULTICAST_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_RX_MULTICAST_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_RX_CRC_ERROR_FRAMES_LOW,
+	LMAC_TYPE1_RX_CRC_ERROR_FRAMES_HIGH,
+	LMAC_TYPE1_RX_RUNT_ERROR_FRAMES,
+	LMAC_TYPE1_RX_JABBER_ERROR_FRAMES,
+	LMAC_TYPE1_RX_UNDERSIZE_FRAMES_GOOD,
+	LMAC_TYPE1_RX_OVERSIZE_FRAMES_GOOD,
+	LMAC_TYPE1_RX_64OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_64OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_65TO127OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_65TO127OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_128TO255OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_128TO255OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_256TO511OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_256TO511OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_512TO1023OCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_512TO1023OCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_1024TOMAXOCTETS_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_1024TOMAXOCTETS_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_UNICAST_FRAMES_GOOD_LOW,
+	LMAC_TYPE1_RX_UNICAST_FRAMES_GOOD_HIGH,
+	LMAC_TYPE1_RX_LENGTH_ERROR_FRAMES_LOW,
+	LMAC_TYPE1_RX_LENGTH_ERROR_FRAMES_HIGH,
+	LMAC_TYPE1_RX_OUTOFRANGE_FRAMES_LOW,
+	LMAC_TYPE1_RX_OUTOFRANGE_FRAMES_HIGH,
+	LMAC_TYPE1_RX_PAUSE_FRAMES_LOW,
+	LMAC_TYPE1_RX_PAUSE_FRAMES_HIGH,
+	LMAC_TYPE1_RX_VLAN_FRAMES_GOOD_BAD_LOW,
+	LMAC_TYPE1_RX_VLAN_FRAMES_GOOD_BAD_HIGH,
+	LMAC_TYPE1_RX_WATCHDOG_ERROR_FRAMES,
+	LMAC_TYPE1_RX_STATS_ID_MAX,
+};
+
+struct __rte_packed_begin nse_aqc_lmac_stats_type1 {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 tx_stats[LMAC_TYPE1_TX_STATS_ID_MAX];
+	__le32 rx_stats[LMAC_TYPE1_RX_STATS_ID_MAX];
+	__le32 fc_lxofftxc;
+	__le32 fc_lxontxc;
+	__le32 fc_pxon2xoffc[8];
+	__le32 fc_pxofftxc[8];
+	__le32 fc_pxontxc[8];
+	__le32 fc_lxoffrxc;
+	__le32 fc_lxonrxc;
+	__le32 fc_pxoffrxc[8];
+	__le32 fc_pxonrxc[8];
+} __rte_packed_end;
+
+enum lmac_type2_rx_stats_id {
+	LMAC_TYPE2_CNTR_RX_FRAGMENTS_LO,
+	LMAC_TYPE2_CNTR_RX_FRAGMENTS_HI,
+	LMAC_TYPE2_CNTR_RX_JABBERS_LO,
+	LMAC_TYPE2_CNTR_RX_JABBERS_HI,
+	LMAC_TYPE2_CNTR_RX_DUMMY_0_LO,
+	LMAC_TYPE2_CNTR_RX_DUMMY_0_HI,
+	LMAC_TYPE2_CNTR_RX_FCS_ERR_OKPKT_LO,
+	LMAC_TYPE2_CNTR_RX_FCS_ERR_OKPKT_HI,
+	LMAC_TYPE2_CNTR_RX_MCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_MCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_BCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_BCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_UCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_UCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_MCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_MCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_BCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_BCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_UCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_UCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_PAUSE_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_PAUSE_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_64B_LO,
+	LMAC_TYPE2_CNTR_RX_64B_HI,
+	LMAC_TYPE2_CNTR_RX_65TO127B_LO,
+	LMAC_TYPE2_CNTR_RX_65TO127B_HI,
+	LMAC_TYPE2_CNTR_RX_128TO255B_LO,
+	LMAC_TYPE2_CNTR_RX_128TO255B_HI,
+	LMAC_TYPE2_CNTR_RX_256TO511B_LO,
+	LMAC_TYPE2_CNTR_RX_256TO511B_HI,
+	LMAC_TYPE2_CNTR_RX_512TO1023B_LO,
+	LMAC_TYPE2_CNTR_RX_512TO1023B_HI,
+	LMAC_TYPE2_CNTR_RX_1024TO1518B_LO,
+	LMAC_TYPE2_CNTR_RX_1024TO1518B_HI,
+	LMAC_TYPE2_CNTR_RX_1519TOMAXB_LO,
+	LMAC_TYPE2_CNTR_RX_1519TOMAXB_HI,
+	LMAC_TYPE2_CNTR_RX_OVERSIZE_LO,
+	LMAC_TYPE2_CNTR_RX_OVERSIZE_HI,
+	LMAC_TYPE2_CNTR_RX_MCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_RX_MCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_RX_BCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_RX_BCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_RX_UCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_RX_UCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_RX_MCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_RX_MCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_RX_BCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_RX_BCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_RX_UCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_RX_UCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_RX_PAUSE_LO,
+	LMAC_TYPE2_CNTR_RX_PAUSE_HI,
+	LMAC_TYPE2_CNTR_RX_RUNT_LO,
+	LMAC_TYPE2_CNTR_RX_RUNT_HI,
+	LMAC_TYPE2_CNTR_RX_ST_LO,
+	LMAC_TYPE2_CNTR_RX_ST_HI,
+	LMAC_TYPE2_CNTR_RX_LENERR_LO,
+	LMAC_TYPE2_CNTR_RX_LENERR_HI,
+	LMAC_TYPE2_CNTR_RX_PFC_ERR_LO,
+	LMAC_TYPE2_CNTR_RX_PFC_ERR_HI,
+	LMAC_TYPE2_CNTR_RX_PFC_LO,
+	LMAC_TYPE2_CNTR_RX_PFC_HI,
+	LMAC_TYPE2_CNTR_RX_PAYLOADOCTETSOK_LO,
+	LMAC_TYPE2_CNTR_RX_PAYLOADOCTETSOK_HI,
+	LMAC_TYPE2_CNTR_RX_OCTETSOK_LO,
+	LMAC_TYPE2_CNTR_RX_OCTETSOK_HI,
+	LMAC_TYPE2_CNTR_RX_MALFORMED_LO,
+	LMAC_TYPE2_CNTR_RX_MALFORMED_HI,
+	LMAC_TYPE2_CNTR_RX_DROPPED_LO,
+	LMAC_TYPE2_CNTR_RX_DROPPED_HI,
+	LMAC_TYPE2_CNTR_RX_BADLT_LO,
+	LMAC_TYPE2_CNTR_RX_BADLT_HI,
+	LMAC_TYPE2_CNTR_RX_TOTAL_PTP_TS,
+	LMAC_TYPE2_RX_STATS_ID_MAX,
+};
+
+enum lmac_type2_tx_stats_id {
+	LMAC_TYPE2_CNTR_TX_FRAGMENTS_LO,
+	LMAC_TYPE2_CNTR_TX_FRAGMENTS_HI,
+	LMAC_TYPE2_CNTR_TX_JABBERS_LO,
+	LMAC_TYPE2_CNTR_TX_JABBERS_HI,
+	LMAC_TYPE2_CNTR_TX_DUMMY_0_LO,
+	LMAC_TYPE2_CNTR_TX_DUMMY_0_HI,
+	LMAC_TYPE2_CNTR_TX_FCS_ERR_OKPKT_LO,
+	LMAC_TYPE2_CNTR_TX_FCS_ERR_OKPKT_HI,
+	LMAC_TYPE2_CNTR_TX_MCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_MCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_BCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_BCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_UCAST_DATA_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_UCAST_DATA_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_MCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_MCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_BCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_BCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_UCAST_CTRL_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_UCAST_CTRL_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_PAUSE_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_PAUSE_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_64B_LO,
+	LMAC_TYPE2_CNTR_TX_64B_HI,
+	LMAC_TYPE2_CNTR_TX_65TO127B_LO,
+	LMAC_TYPE2_CNTR_TX_65TO127B_HI,
+	LMAC_TYPE2_CNTR_TX_128TO255B_LO,
+	LMAC_TYPE2_CNTR_TX_128TO255B_HI,
+	LMAC_TYPE2_CNTR_TX_256TO511B_LO,
+	LMAC_TYPE2_CNTR_TX_256TO511B_HI,
+	LMAC_TYPE2_CNTR_TX_512TO1023B_LO,
+	LMAC_TYPE2_CNTR_TX_512TO1023B_HI,
+	LMAC_TYPE2_CNTR_TX_1024TO1518B_LO,
+	LMAC_TYPE2_CNTR_TX_1024TO1518B_HI,
+	LMAC_TYPE2_CNTR_TX_1519TOMAXB_LO,
+	LMAC_TYPE2_CNTR_TX_1519TOMAXB_HI,
+	LMAC_TYPE2_CNTR_TX_OVERSIZE_LO,
+	LMAC_TYPE2_CNTR_TX_OVERSIZE_HI,
+	LMAC_TYPE2_CNTR_TX_MCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_TX_MCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_TX_BCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_TX_BCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_TX_UCAST_DATA_OK_LO,
+	LMAC_TYPE2_CNTR_TX_UCAST_DATA_OK_HI,
+	LMAC_TYPE2_CNTR_TX_MCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_TX_MCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_TX_BCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_TX_BCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_TX_UCAST_CTRL_LO,
+	LMAC_TYPE2_CNTR_TX_UCAST_CTRL_HI,
+	LMAC_TYPE2_CNTR_TX_PAUSE_LO,
+	LMAC_TYPE2_CNTR_TX_PAUSE_HI,
+	LMAC_TYPE2_CNTR_TX_RUNT_LO,
+	LMAC_TYPE2_CNTR_TX_RUNT_HI,
+	LMAC_TYPE2_CNTR_TX_ST_LO,
+	LMAC_TYPE2_CNTR_TX_ST_HI,
+	LMAC_TYPE2_CNTR_TX_LENERR_LO,
+	LMAC_TYPE2_CNTR_TX_LENERR_HI,
+	LMAC_TYPE2_CNTR_TX_PFC_ERR_LO,
+	LMAC_TYPE2_CNTR_TX_PFC_ERR_HI,
+	LMAC_TYPE2_CNTR_TX_PFC_LO,
+	LMAC_TYPE2_CNTR_TX_PFC_HI,
+	LMAC_TYPE2_CNTR_TX_PAYLOADOCTETSOK_LO,
+	LMAC_TYPE2_CNTR_TX_PAYLOADOCTETSOK_HI,
+	LMAC_TYPE2_CNTR_TX_OCTETSOK_LO,
+	LMAC_TYPE2_CNTR_TX_OCTETSOK_HI,
+	LMAC_TYPE2_CNTR_TX_MALFORMED_LO,
+	LMAC_TYPE2_CNTR_TX_MALFORMED_HI,
+	LMAC_TYPE2_CNTR_TX_DROPPED_LO,
+	LMAC_TYPE2_CNTR_TX_DROPPED_HI,
+	LMAC_TYPE2_CNTR_TX_BADLT_LO,
+	LMAC_TYPE2_CNTR_TX_BADLT_HI,
+	LMAC_TYPE2_CNTR_TX_TOTAL_PTP_PKTS,
+	LMAC_TYPE2_CNTR_TX_TOTAL_1STEP_PTP_PKTS,
+	LMAC_TYPE2_CNTR_TX_TOTAL_2STEP_PTP_PKTS,
+	LMAC_TYPE2_CNTR_TX_TOTAL_V1_PTP_PKTS,
+	LMAC_TYPE2_CNTR_TX_TOTAL_V2_PTP_PKTS,
+	LMAC_TYPE2_TX_STATS_ID_MAX,
+};
+
+struct __rte_packed_begin nse_aqc_lmac_stats_type2 {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 tx_stats[LMAC_TYPE2_TX_STATS_ID_MAX];
+	__le32 rx_stats[LMAC_TYPE2_RX_STATS_ID_MAX];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_LMAC_READ_STATS */
+struct __rte_packed_begin nse_aqc_lmac_stats {
+	union {
+		nse_aqc_generic_common_hdr_t hdr;
+		struct nse_aqc_lmac_stats_type1 stats_type1;
+		struct nse_aqc_lmac_stats_type2 stats_type2;
+	};
+} __rte_packed_end;
+
 struct __rte_packed_begin nse_aqc_lmac_phy_event_ephy_sfp {
 	__le32 mod_abs;
 	__le32 tx_fault;
@@ -1088,6 +1502,68 @@ struct __rte_packed_begin nse_aqc_set_tso_hsb {
 	__le32 hsb_msb;
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_RC_DMA_CHAN_TOTAL_STATS */
+struct __rte_packed_begin nse_aqc_rc_dma_chan_total_stats {
+	nse_aqc_generic_common_hdr_t hdr;
+	u8 read_or_clear;
+	u8 pad[3];
+	__le32 rdm_total_gpkt_cnt_lo;
+	__le32 rdm_total_gpkt_cnt_hi;
+	__le32 rdm_total_goct_cnt_lo;
+	__le32 rdm_total_goct_cnt_hi;
+	__le32 rdm_total_dpkt_cnt_lo;
+	__le32 rdm_total_dpkt_cnt_high;
+	__le32 rdm_total_b2os_cnt_lo;
+	__le32 rdm_total_b2os_cnt_hi;
+	__le32 rdm_total_vlen_256_cnt;
+	__le32 rdm_total_vlen_1024_cnt;
+	__le32 rdm_total_vlen_1534_cnt;
+	__le32 rdm_total_vlen_over1534_cnt;
+	__le32 rdm_total_rel_cnt_lo;
+	__le32 rdm_total_rel_cnt_hi;
+	__le32 rdm_total_fetch_cnt_lo;
+	__le32 rdm_total_fetch_cnt_hi;
+	__le32 tdm_total_gptc_lo;
+	__le32 tdm_total_gptc_hi;
+	__le32 tdm_total_gotc_lo;
+	__le32 tdm_total_gotc_hi;
+	__le32 tdm_total_dptc_lo;
+	__le32 tdm_total_dptc_hi;
+	__le32 fdir_match_cnt;
+	__le32 fdir_miss_cnt;
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_RC_DMA_CHAN_PER_VSI_STATS */
+struct __rte_packed_begin nse_aqc_rc_dma_chan_per_vsi_stats {
+	nse_aqc_generic_common_hdr_t hdr;
+	u8 read_or_clear;
+	u8 pad[3];
+	__le32 rdm_vsi_drop_err;
+	__le32 rdm_vsi_dpkt_lo;
+	__le32 rdm_vsi_dpkt_hi;
+	__le32 rdm_vsi_goct_lo;
+	__le32 rdm_vsi_goct_hi;
+	__le32 rdm_vsi_gpkt_lo;
+	__le32 rdm_vsi_gpkt_hi;
+	__le32 rdm_vsi_mpkt_lo;
+	__le32 rdm_vsi_mpkt_hi;
+	__le32 rdm_vsi_bpkt_lo;
+	__le32 rdm_vsi_bpkt_hi;
+	__le32 tdm_vsi_gptc_lo;
+	__le32 tdm_vsi_gptc_hi;
+	__le32 tdm_vsi_dptc_lo;
+	__le32 tdm_vsi_dptc_hi;
+	__le32 tdm_vsi_gotc_lo;
+	__le32 tdm_vsi_gotc_hi;
+	__le32 tdm_vsi_mptc_lo;
+	__le32 tdm_vsi_mptc_hi;
+	__le32 tdm_vsi_bptc_lo;
+	__le32 tdm_vsi_bptc_hi;
+} __rte_packed_end;
+
+#define RDM_VSI_DROP_ERR_NO_DESC_CNT(v)	NSE_G((v), 0xFFFF, 16)
+#define RDM_VSI_DROP_ERR_CNT(v)		NSE_G((v), 0xFFFF, 0)
+
 /* struct for cmd: NSE_AQ_OPC_READ_LAN_CQ_CTX */
 /* struct for cmd: NSE_AQ_OPC_WRITE_LAN_CQ_CTX */
 struct __rte_packed_begin nse_aqc_read_write_lan_cq_ctx {
@@ -1201,6 +1677,7 @@ enum nse_adminq_opc_category_switch_subcodes {
 };
 
 enum nse_adminq_opc_category_qos_subcodes {
+	NSE_AQ_OPC_QOS_DB_GET_STAT_CNT			= 0x3,
 	NSE_AQ_OPC_QOS_SCH_RW_CTL			= 0x10,
 	NSE_AQ_OPC_QOS_SCH_PER_PF_INIT			= 0x11,
 	NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE			= 0x12,
@@ -1215,6 +1692,7 @@ enum nse_adminq_opc_category_qos_subcodes {
 
 enum nse_adminq_opc_category_lmac_phy_subcodes {
 	NSE_AQ_OPC_LMAC_GET_SET_BASIC_CFG		= 0x0,
+	NSE_AQ_OPC_LMAC_READ_STATS			= 0x1,
 	NSE_AQ_OPC_LMAC_PHY_EVENT			= 0x2,
 	NSE_AQ_OPC_EPHY_CMD				= 0x3,
 	NSE_AQ_OPC_ETH_SET_LINK				= 0x4,
@@ -1235,6 +1713,8 @@ enum nse_adminq_opc_category_lan_subcodes {
 	NSE_AQ_OPC_ENABLE_LAN_RXQ			= 0x4,
 	NSE_AQ_OPC_ENABLE_LAN_TXQ			= 0x5,
 	NSE_AQ_OPC_SET_TSO_HSB				= 0xB,
+	NSE_AQ_OPC_RC_DMA_CHAN_TOTAL_STATS		= 0xC,
+	NSE_AQ_OPC_RC_DMA_CHAN_PER_VSI_STATS		= 0xD,
 	NSE_AQ_OPC_READ_LAN_CQ_CTX			= 0xE,
 	NSE_AQ_OPC_WRITE_LAN_CQ_CTX			= 0xF,
 	NSE_AQ_OPC_DISABLE_LAN_CQ			= 0x10,
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 4b030b934a..5df38d5cc8 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -1212,3 +1212,196 @@ int nse_switch_rpp_set_bypass(struct nse_hw *hw, bool en,
 
 	return nse_aq_send_cmd(hw, &desc, &buf, sizeof(buf));
 }
+
+static int
+nse_aq_read_or_clear_dma_chan_per_vsi_stats(struct nse_hw *hw, u16 vsi_abs_id,
+					    u8 read_or_clear,
+					    struct nse_aqc_rc_dma_chan_per_vsi_stats *vsi_stats)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN,
+			      NSE_AQ_OPC_RC_DMA_CHAN_PER_VSI_STATS);
+	nse_fill_dflt_aq_common_hdr(hw, &vsi_stats->hdr, vsi_abs_id);
+
+	vsi_stats->read_or_clear = read_or_clear;
+
+	return nse_aq_send_cmd(hw, &desc, vsi_stats, sizeof(*vsi_stats));
+}
+
+static int
+nse_aq_qos_db_get_stat_cnt(struct nse_hw *hw,
+			   struct nse_aqc_qos_db_stat_cnt *db_stat_cnt)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_QOS,
+			      NSE_AQ_OPC_QOS_DB_GET_STAT_CNT);
+	nse_fill_dflt_aq_common_hdr(hw, &db_stat_cnt->hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, db_stat_cnt, sizeof(*db_stat_cnt));
+}
+
+
+static void
+nse_pf_stats_raw_2_normalized_db_stats_amber(struct nse_hw *hw,
+					     struct nse_hw_port_stats *dst,
+					     struct nse_aqc_qos_db_stat_cnt_amber *db_stat)
+{
+	int i;
+
+	for (i = 0; i < 8; i++) {
+		dst->db_rpb_rx_pkt[i] =
+			le32_to_cpu(db_stat->rpb[hw->lan_id].rpb_rx_pkt[i]);
+		dst->db_rpb_miss_pkt[i] =
+			le32_to_cpu(db_stat->rpb[hw->lan_id].rpb_miss_pkt[i]);
+	}
+
+	dst->db_rdb_rx_pkt = le32_to_cpu(db_stat->rdb[hw->chan_id].rdb_rx_pkt);
+	dst->db_rdb_drp_pkt = le32_to_cpu(db_stat->rdb[hw->chan_id].rdb_drp_pkt);
+	dst->db_rdb_miss_pkt = le32_to_cpu(db_stat->rdb[hw->chan_id].rdb_miss_pkt);
+}
+
+static void
+nse_pf_stats_raw_2_normalized_db_stats_ms(struct nse_hw_port_stats *dst,
+					  struct nse_aqc_qos_db_stat_cnt_ms *db_stat)
+{
+	int i;
+
+	for (i = 0; i < 9; i++) {
+		dst->db_rpb_rx_pkt[i] = le32_to_cpu(db_stat->rpb.rpb_rx_cnt[i]);
+		dst->db_rpb_miss_pkt[i] =
+			le32_to_cpu(db_stat->rpb.rpb_miss_cnt[i]);
+	}
+
+	dst->db_rdb_rx_pkt = le32_to_cpu(db_stat->rdb.rdb_rx_pkt);
+	dst->db_rdb_drp_pkt = le32_to_cpu(db_stat->rdb.rdb_drp_pkt);
+	dst->db_rdb_miss_pkt = le32_to_cpu(db_stat->rdb.rdb_miss_pkt);
+}
+
+static void
+nse_pf_stats_raw_2_normalized_amber(struct nse_pf *pf)
+{
+	struct nse_hw_port_stats *new_ps;
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	new_ps = &pf->stats_new;
+
+	memset(new_ps, 0, sizeof(*new_ps));
+
+	nse_lmac_stats_type1_raw_2_normalized(new_ps,
+					      &pf->stats_raw.raw_lmac_stats.stats_type1);
+	nse_pf_stats_raw_2_normalized_db_stats_amber(hw, new_ps,
+						     &pf->stats_raw.raw_db_stats.amber);
+}
+
+static void
+nse_pf_stats_raw_2_normalized_ms(struct nse_pf *pf)
+{
+	struct nse_hw_port_stats *new_ps;
+
+	new_ps = &pf->stats_new;
+
+	memset(new_ps, 0, sizeof(*new_ps));
+
+	nse_lmac_stats_type2_raw_2_normalized(new_ps,
+					      &pf->stats_raw.raw_lmac_stats.stats_type2);
+	nse_pf_stats_raw_2_normalized_db_stats_ms(new_ps,
+						  &pf->stats_raw.raw_db_stats.ms);
+}
+
+static void
+nse_pf_stats_raw_2_normalized(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		nse_pf_stats_raw_2_normalized_amber(pf);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		nse_pf_stats_raw_2_normalized_ms(pf);
+}
+
+int
+nse_get_pf_stats(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int status;
+
+	status = nse_aq_lmac_read_stats(hw, &pf->stats_raw.raw_lmac_stats);
+	if (status) {
+		nse_err_s(hw, status, "aq_lmac_read_stats() fails");
+		return status;
+	}
+
+	status = nse_aq_qos_db_get_stat_cnt(hw, &pf->stats_raw.raw_db_stats);
+	if (status) {
+		nse_err_s(hw, status, "aq_qos_db_get_stat_cnt() fails");
+		return status;
+	}
+
+	nse_pf_stats_raw_2_normalized(pf);
+
+	return 0;
+}
+
+static void
+nse_per_vsi_hw_stats_raw_2_normalized(struct nse_vsi *vsi)
+{
+	struct nse_aqc_rc_dma_chan_per_vsi_stats *src =
+					&vsi->hw_stats_raw.raw_vsi_stats;
+	struct nse_vsi_hw_stats *dst = &vsi->hw_stats_new;
+
+	dst->rx_drop_err =
+		RDM_VSI_DROP_ERR_CNT(le32_to_cpu(src->rdm_vsi_drop_err));
+	dst->rx_drop_no_desc =
+		RDM_VSI_DROP_ERR_NO_DESC_CNT(le32_to_cpu(src->rdm_vsi_drop_err));
+	dst->rx_dpkt = ((u64)le32_to_cpu(src->rdm_vsi_dpkt_lo)) |
+		       ((u64)le32_to_cpu(src->rdm_vsi_dpkt_hi) << 32);
+	dst->rx_goct = ((u64)le32_to_cpu(src->rdm_vsi_goct_lo)) |
+		       ((u64)le32_to_cpu(src->rdm_vsi_goct_hi) << 32);
+	dst->rx_gpkt = ((u64)le32_to_cpu(src->rdm_vsi_gpkt_lo)) |
+		       ((u64)le32_to_cpu(src->rdm_vsi_gpkt_hi) << 32);
+	dst->rx_mpkt = ((u64)le32_to_cpu(src->rdm_vsi_mpkt_lo)) |
+		       ((u64)le32_to_cpu(src->rdm_vsi_mpkt_hi) << 32);
+	dst->rx_bpkt = ((u64)le32_to_cpu(src->rdm_vsi_bpkt_lo)) |
+		       ((u64)le32_to_cpu(src->rdm_vsi_bpkt_hi) << 32);
+
+	dst->rx_upkt = 0;
+	if (dst->rx_gpkt > (dst->rx_mpkt + dst->rx_bpkt))
+		dst->rx_upkt = dst->rx_gpkt - dst->rx_mpkt - dst->rx_bpkt;
+
+	dst->tx_gptc = ((u64)le32_to_cpu(src->tdm_vsi_gptc_lo)) |
+		       ((u64)le32_to_cpu(src->tdm_vsi_gptc_hi) << 32);
+	dst->tx_gotc = ((u64)le32_to_cpu(src->tdm_vsi_gotc_lo)) |
+		       ((u64)le32_to_cpu(src->tdm_vsi_gotc_hi) << 32);
+	dst->tx_dptc = ((u64)le32_to_cpu(src->tdm_vsi_dptc_lo)) |
+		       ((u64)le32_to_cpu(src->tdm_vsi_dptc_hi) << 32);
+	dst->tx_mptc = ((u64)le32_to_cpu(src->tdm_vsi_mptc_lo)) |
+		       ((u64)le32_to_cpu(src->tdm_vsi_mptc_hi) << 32);
+	dst->tx_bptc = ((u64)le32_to_cpu(src->tdm_vsi_bptc_lo)) |
+		       ((u64)le32_to_cpu(src->tdm_vsi_bptc_hi) << 32);
+
+	dst->tx_uptc = 0;
+	if (dst->tx_gptc > (dst->tx_mptc + dst->tx_bptc))
+		dst->tx_uptc = dst->tx_gptc - dst->tx_mptc - dst->tx_bptc;
+}
+
+int
+nse_get_vsi_stats(struct nse_vsi *vsi)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	status = nse_aq_read_or_clear_dma_chan_per_vsi_stats(hw,
+							     vsi->vsi_abs_num,
+							     1,
+							     &vsi->hw_stats_raw.raw_vsi_stats);
+	if (status) {
+		nse_err_s(hw, status, "read_dma_chan_per_vsi_stats() fails");
+		return status;
+	}
+
+	nse_per_vsi_hw_stats_raw_2_normalized(vsi);
+
+	return 0;
+}
\ No newline at end of file
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index f597c5dfb3..d09d46380d 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -54,6 +54,15 @@ void nse_test_phy_handle_link_event(struct nse_hw *hw,
 				    struct nse_rq_event_info *event);
 void nse_lmac_phy_subtask(struct nse_pf *pf);
 
+int nse_aq_lmac_read_stats(struct nse_hw *hw,
+			   struct nse_aqc_lmac_stats *lmac_stats);
+void nse_lmac_stats_type1_raw_2_normalized(struct nse_hw_port_stats *dst,
+					   struct nse_aqc_lmac_stats_type1 *raw_lmac_stats);
+void nse_lmac_stats_type2_raw_2_normalized(struct nse_hw_port_stats *dst,
+					   struct nse_aqc_lmac_stats_type2 *raw_lmac_stats);
+int nse_get_pf_stats(struct nse_pf *pf);
+int nse_get_vsi_stats(struct nse_vsi *vsi);
+
 static inline void nse_lmac_phy_lock(struct nse_hw *hw)
 {
 	nse_acquire_lock(&hw->port_info->lmac_phy_info.mtx);
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 42d3dd21d0..885d462efd 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -8,6 +8,7 @@
 #include <rte_interrupts.h>
 #include <rte_kvargs.h>
 #include <rte_log.h>
+#include <rte_string_fns.h>
 #include <rte_tailq.h>
 
 #include "nse_osdep.h"
@@ -51,6 +52,8 @@ static const char * const nse_valid_devargs[] = {
 
 static const struct eth_dev_ops nse_eth_dev_ops;
 
+static int nse_stats_reset(struct rte_eth_dev *dev);
+
 static const struct rte_pci_id pci_id_nse_map[] = {
 	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FPGA) },
 	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_WANGXUN, NSE_DEV_ID_AMBER_FDBTACXX) },
@@ -63,6 +66,77 @@ static const struct rte_pci_id pci_id_nse_map[] = {
 	{ .vendor_id = 0, /* sentinel */ },
 };
 
+/* store statistics names and its offset in stats structure */
+struct nse_xstats_name_off {
+	char name[RTE_ETH_XSTATS_NAME_SIZE];
+	unsigned int offset;
+};
+
+static const struct nse_xstats_name_off nse_vsi_hw_stats_strings[] = {
+	{"rx_packets", offsetof(struct nse_vsi_hw_stats, rx_gpkt)},
+	{"rx_bytes", offsetof(struct nse_vsi_hw_stats, rx_goct)},
+	{"rx_unicast_packets", offsetof(struct nse_vsi_hw_stats, rx_upkt)},
+	{"rx_multicast_packets", offsetof(struct nse_vsi_hw_stats, rx_mpkt)},
+	{"rx_broadcast_packets", offsetof(struct nse_vsi_hw_stats, rx_bpkt)},
+	{"rx_dropped_packets", offsetof(struct nse_vsi_hw_stats, rx_dpkt)},
+	{"tx_packets", offsetof(struct nse_vsi_hw_stats, tx_gptc)},
+	{"tx_bytes", offsetof(struct nse_vsi_hw_stats, tx_gotc)},
+	{"tx_unicast_packets", offsetof(struct nse_vsi_hw_stats, tx_uptc)},
+	{"tx_multicast_packets", offsetof(struct nse_vsi_hw_stats, tx_mptc)},
+	{"tx_broadcast_packets", offsetof(struct nse_vsi_hw_stats, tx_bptc)},
+	{"tx_dropped_packets", offsetof(struct nse_vsi_hw_stats, tx_dptc)},
+};
+
+#define NSE_NB_VSI_HW_XSTATS (sizeof(nse_vsi_hw_stats_strings) / \
+		sizeof(nse_vsi_hw_stats_strings[0]))
+
+static const struct nse_xstats_name_off nse_hw_port_stats_strings[] = {
+	{"rx_packets.nic", offsetof(struct nse_hw_port_stats, rx_pkts_good_bad)},
+	{"rx_bytes.nic", offsetof(struct nse_hw_port_stats, rx_bytes_good_bad)},
+	{"rx_unicast_packets.nic", offsetof(struct nse_hw_port_stats, rx_unicast_good)},
+	{"rx_multicast_packets.nic", offsetof(struct nse_hw_port_stats, rx_multicast_good)},
+	{"rx_broadcast_packets.nic", offsetof(struct nse_hw_port_stats, rx_broadcast_good)},
+	{"rx_crc_errors.nic", offsetof(struct nse_hw_port_stats, rx_crc_error)},
+	{"rx_runt_error.nic", offsetof(struct nse_hw_port_stats, rx_runt_error)},
+	{"rx_len_errors.nic", offsetof(struct nse_hw_port_stats, rx_length_error)},
+	{"rx_64_packets.nic", offsetof(struct nse_hw_port_stats, rx_64_good_bad)},
+	{"rx_64_to_127_packets.nic", offsetof(struct nse_hw_port_stats, rx_64_to_127_good_bad)},
+	{"rx_128_to_255_packets.nic", offsetof(struct nse_hw_port_stats, rx_128_to_255_good_bad)},
+	{"rx_256_to_511_packets.nic", offsetof(struct nse_hw_port_stats, rx_256_to_511_good_bad)},
+	{"rx_512_to_1023_packets.nic", offsetof(struct nse_hw_port_stats, rx_512_to_1023_good_bad)},
+	{"rx_1024_to_max_packets.nic", offsetof(struct nse_hw_port_stats, rx_1024_to_max_good_bad)},
+	{"rx_undersized_errors.nic", offsetof(struct nse_hw_port_stats, rx_undersize_good)},
+	{"rx_oversize_errors.nic", offsetof(struct nse_hw_port_stats, rx_oversize_good)},
+	{"rx_out_of_range.nic", offsetof(struct nse_hw_port_stats, rx_out_of_range)},
+	{"rx_pause.nic", offsetof(struct nse_hw_port_stats, rx_lfc)},
+	{"rx_jabber_errors.nic", offsetof(struct nse_hw_port_stats, rx_jabber_error)},
+	{"tx_packets.nic", offsetof(struct nse_hw_port_stats, tx_pkts_good_bad)},
+	{"tx_bytes.nic", offsetof(struct nse_hw_port_stats, tx_bytes_good_bad)},
+	{"tx_unicast_packets.nic", offsetof(struct nse_hw_port_stats, tx_unicast_good_bad)},
+	{"tx_multicast_packets.nic", offsetof(struct nse_hw_port_stats, tx_multicast_good_bad)},
+	{"tx_broadcast_packets.nic", offsetof(struct nse_hw_port_stats, tx_broadcast_good_bad)},
+	{"tx_64_packets.nic", offsetof(struct nse_hw_port_stats, tx_64_good_bad)},
+	{"tx_64_to_127_packets.nic", offsetof(struct nse_hw_port_stats, tx_64_to_127_good_bad)},
+	{"tx_128_to_255_packets.nic", offsetof(struct nse_hw_port_stats, tx_128_to_255_good_bad)},
+	{"tx_256_to_511_packets.nic", offsetof(struct nse_hw_port_stats, tx_256_to_511_good_bad)},
+	{"tx_512_to_1023_packets.nic", offsetof(struct nse_hw_port_stats, tx_512_to_1023_good_bad)},
+	{"tx_1024_to_max_packets.nic", offsetof(struct nse_hw_port_stats, tx_1024_to_max_good_bad)},
+	{"tx_underflow_error.nic", offsetof(struct nse_hw_port_stats, tx_underflow_error)},
+	{"tx_pause.nic", offsetof(struct nse_hw_port_stats, tx_lfc)},
+	{"tx_xon_packets.nic", offsetof(struct nse_hw_port_stats, tx_lfc_xon)},
+	{"rx_xon_packets.nic", offsetof(struct nse_hw_port_stats, rx_lfc_xon)},
+	{"tx_xoff_packets.nic", offsetof(struct nse_hw_port_stats, tx_lfc_xoff)},
+	{"rx_xoff_packets.nic", offsetof(struct nse_hw_port_stats, rx_lfc_xoff)},
+	{"db_rpb_rx_packets", offsetof(struct nse_hw_port_stats, db_rpb_rx_pkt_sum)},
+	{"db_rpb_miss_packets", offsetof(struct nse_hw_port_stats, db_rpb_miss_pkt_sum)},
+	{"db_rdb_rx_packets", offsetof(struct nse_hw_port_stats, db_rdb_rx_pkt)},
+	{"db_rdb_drp_packets", offsetof(struct nse_hw_port_stats, db_rdb_drp_pkt)},
+	{"db_rdb_miss_packets", offsetof(struct nse_hw_port_stats, db_rdb_miss_pkt)},
+};
+
+#define NSE_NB_HW_PORT_XSTATS (sizeof(nse_hw_port_stats_strings) / \
+		sizeof(nse_hw_port_stats_strings[0]))
+
 static int
 parse_u32_base10(__rte_unused const char *key, const char *value, void *args)
 {
@@ -196,6 +270,484 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	return ret;
 }
 
+#define NSE_UPDATE_PF_STATS_ONE_COUNTER(cname) \
+	nse_stat_update(new_ps->cname, 64, pf->stat_prev_loaded, \
+			&prev_ps->cname, &cur_ps->cname)
+
+static void
+nse_pf_stats_update_amber(struct nse_pf *pf)
+{
+	struct nse_hw_port_stats *new_ps, *prev_ps, *cur_ps;
+	int i;
+
+	new_ps = &pf->stats_new;
+	prev_ps = &pf->stats_prev;
+	cur_ps = &pf->stats;
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_bytes_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_pkts_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_broadcast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_multicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_64_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_64_to_127_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_128_to_255_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_256_to_511_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_512_to_1023_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_1024_to_max_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_unicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_multicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_broadcast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_underflow_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_bytes_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_pkts_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_lfc);
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_pkts_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_bytes_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_bytes_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_broadcast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_multicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_crc_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_runt_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_jabber_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_undersize_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_oversize_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_64_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_64_to_127_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_128_to_255_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_256_to_511_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_512_to_1023_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_1024_to_max_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_unicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_length_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_out_of_range);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_lfc);
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_lfc_xoff);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_lfc_xon);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_lfc_xoff);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_lfc_xon);
+
+	for (i = 0; i < 8; i++) {
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_pfc_xoff[i]);
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_pfc_xon[i]);
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_pfc_xoff[i]);
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_pfc_xon[i]);
+	}
+
+	cur_ps->db_rpb_rx_pkt_sum = 0;
+	cur_ps->db_rpb_miss_pkt_sum = 0;
+
+	for (i = 0; i < 8; i++) {
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rpb_rx_pkt[i]);
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rpb_miss_pkt[i]);
+
+		cur_ps->db_rpb_rx_pkt_sum += cur_ps->db_rpb_rx_pkt[i];
+		cur_ps->db_rpb_miss_pkt_sum += cur_ps->db_rpb_miss_pkt[i];
+	}
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_rx_pkt);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_drp_pkt);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_miss_pkt);
+
+	cur_ps->rx_error = cur_ps->rx_length_error + cur_ps->rx_crc_error +
+			   cur_ps->rx_runt_error + cur_ps->rx_jabber_error;
+
+	if (cur_ps->tx_bytes_good_bad > cur_ps->tx_bytes_good)
+		cur_ps->tx_bytes_bad = cur_ps->tx_bytes_good_bad -
+				       cur_ps->tx_bytes_good;
+
+	if (cur_ps->tx_pkts_good_bad > cur_ps->tx_pkts_good)
+		cur_ps->tx_pkts_bad = cur_ps->tx_pkts_good_bad -
+				      cur_ps->tx_pkts_good;
+
+	if (cur_ps->tx_broadcast_good_bad > cur_ps->tx_broadcast_good)
+		cur_ps->tx_broadcast_bad = cur_ps->tx_broadcast_good_bad -
+					   cur_ps->tx_broadcast_good;
+
+	if (cur_ps->tx_multicast_good_bad > cur_ps->tx_multicast_good)
+		cur_ps->tx_multicast_bad = cur_ps->tx_multicast_good_bad -
+					   cur_ps->tx_multicast_good;
+
+	if (cur_ps->tx_pkts_good > (cur_ps->tx_broadcast_good +
+				    cur_ps->tx_multicast_good))
+		cur_ps->tx_unicast_good = cur_ps->tx_pkts_good -
+					  cur_ps->tx_broadcast_good -
+					  cur_ps->tx_multicast_good;
+
+	if (cur_ps->tx_unicast_good_bad > cur_ps->tx_unicast_good)
+		cur_ps->tx_unicast_bad = cur_ps->tx_unicast_good_bad -
+					 cur_ps->tx_unicast_good;
+
+	cur_ps->rx_pkts_good = cur_ps->rx_broadcast_good +
+			       cur_ps->rx_multicast_good +
+			       cur_ps->rx_unicast_good;
+
+	if (cur_ps->rx_pkts_good_bad > cur_ps->rx_pkts_good)
+		cur_ps->rx_pkts_bad = cur_ps->rx_pkts_good_bad -
+				      cur_ps->rx_pkts_good;
+
+	if (cur_ps->rx_bytes_good_bad > cur_ps->rx_bytes_good)
+		cur_ps->rx_bytes_bad = cur_ps->rx_bytes_good_bad -
+				       cur_ps->rx_bytes_good;
+
+	/* type1 can't calculate, if a rx_pkt is bad, then can not
+	 * differentiate if it is BC/MC/UC
+	 */
+	cur_ps->rx_broadcast_bad = 0;
+	cur_ps->rx_multicast_bad = 0;
+	cur_ps->rx_unicast_bad = 0;
+	cur_ps->rx_unicast_good_bad = cur_ps->rx_unicast_good;
+}
+
+static void
+nse_pf_stats_update_ms(struct nse_pf *pf)
+{
+	struct nse_hw_port_stats *new_ps, *prev_ps, *cur_ps;
+	int i;
+
+	new_ps = &pf->stats_new;
+	prev_ps = &pf->stats_prev;
+	cur_ps = &pf->stats;
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_bytes_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_bytes_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_broadcast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_broadcast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_broadcast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_multicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_multicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_multicast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_unicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_unicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_unicast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_64_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_64_to_127_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_128_to_255_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_256_to_511_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_512_to_1023_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_1024_to_max_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_lfc);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(tx_pfc);
+
+	cur_ps->tx_pkts_good_bad = cur_ps->tx_broadcast_good_bad +
+				   cur_ps->tx_multicast_good_bad +
+				   cur_ps->tx_unicast_good_bad;
+	cur_ps->tx_pkts_good = cur_ps->tx_broadcast_good +
+			       cur_ps->tx_multicast_good +
+			       cur_ps->tx_unicast_good;
+
+	if (cur_ps->tx_pkts_good_bad > cur_ps->tx_pkts_good)
+		cur_ps->tx_pkts_bad = cur_ps->tx_pkts_good_bad -
+				      cur_ps->tx_pkts_good;
+
+	if (cur_ps->tx_bytes_good_bad > cur_ps->tx_bytes_good)
+		cur_ps->tx_bytes_bad = cur_ps->tx_bytes_good_bad -
+				       cur_ps->tx_bytes_good;
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_bytes_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_bytes_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_broadcast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_broadcast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_broadcast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_multicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_multicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_multicast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_unicast_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_unicast_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_unicast_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_crc_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_runt_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_jabber_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_length_error);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_out_of_range);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_oversize_good);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_64_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_64_to_127_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_128_to_255_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_256_to_511_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_512_to_1023_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_1024_to_max_good_bad);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_lfc);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(rx_pfc);
+
+	cur_ps->db_rpb_rx_pkt_sum = 0;
+	cur_ps->db_rpb_miss_pkt_sum = 0;
+
+	for (i = 0; i < 9; i++) {
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rpb_rx_pkt[i]);
+		NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rpb_miss_pkt[i]);
+
+		cur_ps->db_rpb_rx_pkt_sum += cur_ps->db_rpb_rx_pkt[i];
+		cur_ps->db_rpb_miss_pkt_sum += cur_ps->db_rpb_miss_pkt[i];
+	}
+
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_rx_pkt);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_drp_pkt);
+	NSE_UPDATE_PF_STATS_ONE_COUNTER(db_rdb_miss_pkt);
+
+	cur_ps->rx_pkts_good_bad = cur_ps->rx_broadcast_good_bad +
+				   cur_ps->rx_multicast_good_bad +
+				   cur_ps->rx_unicast_good_bad;
+	cur_ps->rx_pkts_good = cur_ps->rx_broadcast_good +
+			       cur_ps->rx_multicast_good +
+			       cur_ps->rx_unicast_good;
+
+	if (cur_ps->rx_pkts_good_bad > cur_ps->rx_pkts_good)
+		cur_ps->rx_pkts_bad = cur_ps->rx_pkts_good_bad -
+				      cur_ps->rx_pkts_good;
+
+	if (cur_ps->rx_bytes_good_bad > cur_ps->rx_bytes_good)
+		cur_ps->rx_bytes_bad = cur_ps->rx_bytes_good_bad -
+				       cur_ps->rx_bytes_good;
+}
+
+#undef NSE_UPDATE_PF_STATS_ONE_COUNTER
+
+/**
+ * nse_update_pf_stats - Update PF port stats counters
+ * @pf: PF whose stats needs to be updated
+ */
+static void
+nse_update_pf_stats(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int status;
+
+	status = nse_get_pf_stats(pf);
+	if (status)
+		return;
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		nse_pf_stats_update_amber(pf);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		nse_pf_stats_update_ms(pf);
+
+	pf->stat_prev_loaded = true;
+}
+
+#define NSE_UPDATE_VSI_HW_STATS(cname, width) \
+	nse_stat_update(new_hs->cname, width, vsi->hw_stats_prev_loaded, \
+			&prev_hs->cname, &cur_hs->cname)
+
+static void
+nse_update_vsi_hw_stats(struct nse_vsi *vsi)
+{
+	struct nse_vsi_hw_stats *new_hs, *prev_hs, *cur_hs;
+	int status;
+
+	new_hs = &vsi->hw_stats_new;
+	prev_hs = &vsi->hw_stats_prev;
+	cur_hs = &vsi->hw_stats;
+
+	memset(new_hs, 0, sizeof(*new_hs));
+
+	/* hw_stats_new will be updated here */
+	status = nse_get_vsi_stats(vsi);
+	if (status)
+		return;
+
+	NSE_UPDATE_VSI_HW_STATS(rx_drop_err, 16);
+	NSE_UPDATE_VSI_HW_STATS(rx_drop_no_desc, 16);
+	NSE_UPDATE_VSI_HW_STATS(rx_dpkt, 64);
+	NSE_UPDATE_VSI_HW_STATS(rx_goct, 64);
+	NSE_UPDATE_VSI_HW_STATS(rx_gpkt, 48);
+	NSE_UPDATE_VSI_HW_STATS(rx_mpkt, 48);
+	NSE_UPDATE_VSI_HW_STATS(rx_bpkt, 48);
+	NSE_UPDATE_VSI_HW_STATS(rx_upkt, 48);
+
+	NSE_UPDATE_VSI_HW_STATS(tx_gptc, 48);
+	NSE_UPDATE_VSI_HW_STATS(tx_gotc, 64);
+	NSE_UPDATE_VSI_HW_STATS(tx_dptc, 48);
+	NSE_UPDATE_VSI_HW_STATS(tx_mptc, 48);
+	NSE_UPDATE_VSI_HW_STATS(tx_bptc, 48);
+	NSE_UPDATE_VSI_HW_STATS(tx_uptc, 48);
+
+	vsi->hw_stats_prev_loaded = true;
+}
+
+#undef NSE_UPDATE_VSI_HW_STATS
+
+static void
+nse_update_stats(struct nse_pf *pf)
+{
+	nse_update_pf_stats(pf);
+	if (pf->main_vsi)
+		nse_update_vsi_hw_stats(pf->main_vsi);
+}
+
+static void
+nse_update_fdir_stats(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_rx_queue *rxq;
+	u64 fdir_match = 0;
+	u64 fdir_miss = 0;
+	u16 nb_rxq;
+
+	for (nb_rxq = 0; nb_rxq < dev->data->nb_rx_queues; nb_rxq++) {
+		rxq = dev->data->rx_queues[nb_rxq];
+		fdir_match += rxq->stats.qsrc_cnt[NSE_RXD_QSRC_FD];
+		fdir_miss += rxq->stats.qsrc_cnt[NSE_RXD_QSRC_RSS];
+	}
+
+	pf->stats.fdir_match = fdir_match;
+	pf->stats.fdir_miss = fdir_miss;
+
+	nse_debug(hw, NSE_DBG_RCF, "[%s] fdir_match=%ld, rss=%ld",
+		  __func__, fdir_match, fdir_miss);
+}
+
+static void
+nse_clear_sw_stats(struct rte_eth_dev *dev)
+{
+	struct nse_rx_queue *rxq;
+	u16 nb_rxq;
+
+	for (nb_rxq = 0; nb_rxq < dev->data->nb_rx_queues; nb_rxq++) {
+		rxq = dev->data->rx_queues[nb_rxq];
+		memset(&rxq->stats, 0, sizeof(rxq->stats));
+	}
+}
+
+/* Get all statistics of a port */
+static int
+nse_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats,
+	      __rte_unused struct eth_queue_stats *qstats)
+{
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_hw_port_stats *ns;
+	struct nse_vsi *vsi;
+
+	/* call read registers - updates values, now write them to struct */
+	nse_update_stats(pf);
+	nse_update_fdir_stats(dev);
+
+	vsi = pf->main_vsi;
+	if (vsi) {
+		stats->ipackets = vsi->hw_stats.rx_gpkt;
+		stats->ibytes = vsi->hw_stats.rx_goct;
+		stats->opackets = vsi->hw_stats.tx_gptc;
+		stats->obytes = vsi->hw_stats.tx_gotc;
+		stats->imissed = vsi->hw_stats.rx_dpkt;
+		stats->oerrors = vsi->hw_stats.tx_dptc;
+	}
+
+	ns = &pf->stats;
+	/* Rx Errors */
+	stats->ierrors = ns->rx_crc_error +
+			 ns->rx_oversize_good +
+			 ns->rx_undersize_good +
+			 ns->rx_jabber_error +
+			 ns->rx_length_error +
+			 ns->rx_runt_error +
+			 ns->rx_out_of_range;
+
+	return 0;
+}
+
+/* Reset the statistics */
+static int
+nse_stats_reset(struct rte_eth_dev *dev)
+{
+	struct nse_pf *pf = nse_dev_pf(dev);
+
+	/* Clear accumulated counters and reload the hardware baselines. */
+	memset(&pf->stats, 0, sizeof(pf->stats));
+	pf->stat_prev_loaded = false;
+
+	if (pf->main_vsi) {
+		memset(&pf->main_vsi->hw_stats, 0,
+		       sizeof(pf->main_vsi->hw_stats));
+		pf->main_vsi->hw_stats_prev_loaded = false;
+	}
+
+	/* read the stats, reading current register values into offset */
+	nse_update_stats(pf);
+
+	nse_clear_sw_stats(dev);
+
+	return 0;
+}
+
+static u32
+nse_xstats_calc_num(void)
+{
+	return NSE_NB_VSI_HW_XSTATS + NSE_NB_HW_PORT_XSTATS;
+}
+
+static int
+nse_xstats_get(struct rte_eth_dev *dev, struct rte_eth_xstat *xstats,
+	       unsigned int n)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	struct nse_pf *pf = nse_dev_pf(dev);
+	unsigned int count;
+	unsigned int i;
+
+	count = nse_xstats_calc_num();
+	if (n < count)
+		return count;
+
+	nse_update_stats(pf);
+
+	if (!xstats)
+		return 0;
+
+	count = 0;
+
+	for (i = 0; i < NSE_NB_VSI_HW_XSTATS; i++) {
+		if (vsi)
+			xstats[count].value =
+				*(u64 *)((char *)&vsi->hw_stats +
+					 nse_vsi_hw_stats_strings[i].offset);
+		else
+			xstats[count].value = 0;
+
+		xstats[count].id = count;
+		count++;
+	}
+
+	for (i = 0; i < NSE_NB_HW_PORT_XSTATS; i++) {
+		xstats[count].value =
+			*(u64 *)((char *)&pf->stats +
+				 nse_hw_port_stats_strings[i].offset);
+		xstats[count].id = count;
+		count++;
+	}
+
+	return count;
+}
+
+static int
+nse_xstats_get_names(__rte_unused struct rte_eth_dev *dev,
+		     struct rte_eth_xstat_name *xstats_names,
+		     unsigned int limit)
+{
+	unsigned int count = 0;
+	unsigned int i;
+
+	if (!xstats_names)
+		return nse_xstats_calc_num();
+
+	for (i = 0; i < NSE_NB_VSI_HW_XSTATS && count < limit; i++) {
+		strlcpy(xstats_names[count].name,
+			nse_vsi_hw_stats_strings[i].name,
+			sizeof(xstats_names[count].name));
+		count++;
+	}
+
+	for (i = 0; i < NSE_NB_HW_PORT_XSTATS && count < limit; i++) {
+		strlcpy(xstats_names[count].name,
+			nse_hw_port_stats_strings[i].name,
+			sizeof(xstats_names[count].name));
+		count++;
+	}
+
+	return count;
+}
+
 static int
 nse_init_mac_address(struct rte_eth_dev *dev)
 {
@@ -1046,6 +1598,8 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		return 0;
 	}
 
+	dev->data->dev_flags |= RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS;
+
 	ad->eth_dev = dev;
 	ad->pci_dev = pci_dev;
 
@@ -1185,6 +1739,9 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_unregister_intr;
 	}
 
+	/* reset all stats of the device, including pf and main vsi */
+	nse_stats_reset(dev);
+
 	hw->probe_remove_state = 0;
 
 	return 0;
@@ -1992,6 +2549,11 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.tx_queue_setup = nse_dev_tx_queue_setup,
 	.tx_queue_release = nse_dev_tx_queue_release,
 	.tx_done_cleanup = nse_tx_done_cleanup,
+	.stats_get = nse_stats_get,
+	.stats_reset = nse_stats_reset,
+	.xstats_get = nse_xstats_get,
+	.xstats_get_names = nse_xstats_get_names,
+	.xstats_reset = nse_stats_reset,
 	.buffer_split_supported_hdr_ptypes_get = nse_buffer_split_supported_hdr_ptypes_get,
 	.rxq_info_get = nse_dev_rxq_info_get,
 	.txq_info_get = nse_dev_txq_info_get,
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 58ccb67a90..eaf991ee65 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -134,4 +134,24 @@ void nse_dev_event_post(struct rte_eth_dev *dev,
 			enum rte_eth_event_type event,
 			void *param, size_t param_alloc_size);
 
+static inline void
+nse_stat_update(u64 new_data, u8 width, bool prev_stat_loaded,
+		u64 *prev_stat, u64 *cur_stat)
+{
+	u64 mask = (width >= 64) ? UINT64_MAX : (BIT_ULL(width) - 1);
+
+	new_data &= mask;
+
+	if (!prev_stat_loaded) {
+		*prev_stat = new_data;
+		return;
+	}
+
+	/* Calculate the wrapped difference between the new and old values. */
+	*cur_stat += (new_data - *prev_stat) & mask;
+
+	/* Update the previously stored value to prepare for next read */
+	*prev_stat = new_data;
+}
+
 #endif /* _NSE_ETHDEV_H_ */
diff --git a/drivers/net/nse/nse_lmac_phy.c b/drivers/net/nse/nse_lmac_phy.c
index 10bd05a1ea..f43add9095 100644
--- a/drivers/net/nse/nse_lmac_phy.c
+++ b/drivers/net/nse/nse_lmac_phy.c
@@ -237,6 +237,295 @@ nse_lmac_set_basic_cfg(struct nse_hw *hw)
 	return status;
 }
 
+int
+nse_aq_lmac_read_stats(struct nse_hw *hw,
+		       struct nse_aqc_lmac_stats *lmac_stats)
+{
+	struct nse_aq_desc desc;
+
+	memset(lmac_stats, 0, sizeof(*lmac_stats));
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LMAC_PHY,
+			      NSE_AQ_OPC_LMAC_READ_STATS);
+	nse_fill_dflt_aq_common_hdr(hw, &lmac_stats->hdr, NSE_VSI_INVAL_ID);
+
+	return nse_aq_send_cmd(hw, &desc, lmac_stats, sizeof(*lmac_stats));
+}
+
+#define LMAC_STATS_TYPE1_NORMALIZE_TX(dst_field_name, src_idx_name)	\
+		dst->dst_field_name = ((u64)le32_to_cpu( \
+		raw_lmac_stats->tx_stats[LMAC_TYPE1_##src_idx_name##_LOW])) | \
+		((u64)le32_to_cpu( \
+		raw_lmac_stats->tx_stats[LMAC_TYPE1_##src_idx_name##_HIGH]) << 32)
+
+#define LMAC_STATS_TYPE1_NORMALIZE_RX(dst_field_name, src_idx_name)	\
+		dst->dst_field_name = ((u64)le32_to_cpu( \
+		raw_lmac_stats->rx_stats[LMAC_TYPE1_##src_idx_name##_LOW])) | \
+		((u64)le32_to_cpu( \
+		raw_lmac_stats->rx_stats[LMAC_TYPE1_##src_idx_name##_HIGH]) << 32)
+
+void
+nse_lmac_stats_type1_raw_2_normalized(struct nse_hw_port_stats *dst,
+				      struct nse_aqc_lmac_stats_type1 *raw_lmac_stats)
+{
+	int i;
+
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_bytes_good_bad,
+				      TX_OCTET_COUNT_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_pkts_good_bad,
+				      TX_FRAME_COUNT_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_broadcast_good,
+				      TX_BROADCAST_FRAMES_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_multicast_good,
+				      TX_MULTICAST_FRAMES_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_64_good_bad,
+				      TX_64OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_64_to_127_good_bad,
+				      TX_65TO127OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_128_to_255_good_bad,
+				      TX_128TO255OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_256_to_511_good_bad,
+				      TX_256TO511OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_512_to_1023_good_bad,
+				      TX_512TO1023OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_1024_to_max_good_bad,
+				      TX_1024TOMAXOCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_unicast_good_bad,
+				      TX_UNICAST_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_multicast_good_bad,
+				      TX_MULTICAST_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_broadcast_good_bad,
+				      TX_BROADCAST_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_underflow_error,
+				      TX_UNDERFLOW_ERROR_FRAMES);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_bytes_good,
+				      TX_OCTET_COUNT_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_pkts_good,
+				      TX_FRAME_COUNT_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_TX(tx_lfc, TX_PAUSE_FRAMES);
+
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_pkts_good_bad,
+				      RX_FRAME_COUNT_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_bytes_good_bad,
+				      RX_OCTET_COUNT_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_bytes_good,
+				      RX_OCTET_COUNT_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_broadcast_good,
+				      RX_BROADCAST_FRAMES_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_multicast_good,
+				      RX_MULTICAST_FRAMES_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_crc_error,
+				      RX_CRC_ERROR_FRAMES);
+	dst->rx_runt_error = (u64)
+		le32_to_cpu(raw_lmac_stats->rx_stats[LMAC_TYPE1_RX_RUNT_ERROR_FRAMES]);
+	dst->rx_jabber_error = (u64)
+		le32_to_cpu(raw_lmac_stats->rx_stats[LMAC_TYPE1_RX_JABBER_ERROR_FRAMES]);
+	dst->rx_undersize_good = (u64)
+		le32_to_cpu(raw_lmac_stats->rx_stats[LMAC_TYPE1_RX_UNDERSIZE_FRAMES_GOOD]);
+	dst->rx_oversize_good = (u64)
+		le32_to_cpu(raw_lmac_stats->rx_stats[LMAC_TYPE1_RX_OVERSIZE_FRAMES_GOOD]);
+
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_64_good_bad,
+				      RX_64OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_64_to_127_good_bad,
+				      RX_65TO127OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_128_to_255_good_bad,
+				      RX_128TO255OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_256_to_511_good_bad,
+				      RX_256TO511OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_512_to_1023_good_bad,
+				      RX_512TO1023OCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_1024_to_max_good_bad,
+				      RX_1024TOMAXOCTETS_FRAMES_GOOD_BAD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_unicast_good,
+				      RX_UNICAST_FRAMES_GOOD);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_length_error,
+				      RX_LENGTH_ERROR_FRAMES);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_out_of_range,
+				      RX_OUTOFRANGE_FRAMES);
+	LMAC_STATS_TYPE1_NORMALIZE_RX(rx_lfc, RX_PAUSE_FRAMES);
+
+	dst->tx_lfc_xoff = le32_to_cpu(raw_lmac_stats->fc_lxofftxc);
+	dst->tx_lfc_xon = le32_to_cpu(raw_lmac_stats->fc_lxontxc);
+	dst->rx_lfc_xoff = le32_to_cpu(raw_lmac_stats->fc_lxoffrxc);
+	dst->rx_lfc_xon = le32_to_cpu(raw_lmac_stats->fc_lxonrxc);
+
+	for (i = 0; i < 8; i++) {
+		dst->tx_pfc_xoff[i] = le32_to_cpu(raw_lmac_stats->fc_pxofftxc[i]);
+		dst->tx_pfc_xon[i] = le32_to_cpu(raw_lmac_stats->fc_pxontxc[i]);
+		dst->rx_pfc_xoff[i] = le32_to_cpu(raw_lmac_stats->fc_pxoffrxc[i]);
+		dst->rx_pfc_xon[i] = le32_to_cpu(raw_lmac_stats->fc_pxonrxc[i]);
+	}
+}
+
+#undef LMAC_STATS_TYPE1_NORMALIZE_TX
+#undef LMAC_STATS_TYPE1_NORMALIZE_RX
+
+#define LMAC_STATS_TYPE2_NORMALIZE_TX(dst_field_name, src_idx_name)	\
+		dst->dst_field_name += ((u64)le32_to_cpu( \
+		raw_lmac_stats->tx_stats[LMAC_TYPE2_##src_idx_name##_LO])) | \
+		((u64)le32_to_cpu( \
+		raw_lmac_stats->tx_stats[LMAC_TYPE2_##src_idx_name##_HI]) << 32)
+
+#define LMAC_STATS_TYPE2_NORMALIZE_RX(dst_field_name, src_idx_name)	\
+		dst->dst_field_name += ((u64)le32_to_cpu( \
+		raw_lmac_stats->rx_stats[LMAC_TYPE2_##src_idx_name##_LO])) | \
+		((u64)le32_to_cpu( \
+		raw_lmac_stats->rx_stats[LMAC_TYPE2_##src_idx_name##_HI]) << 32)
+
+void
+nse_lmac_stats_type2_raw_2_normalized(struct nse_hw_port_stats *dst,
+				      struct nse_aqc_lmac_stats_type2 *raw_lmac_stats)
+{
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_64_good_bad, CNTR_TX_64B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_64_to_127_good_bad,
+				      CNTR_TX_65TO127B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_128_to_255_good_bad,
+				      CNTR_TX_128TO255B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_256_to_511_good_bad,
+				      CNTR_TX_256TO511B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_512_to_1023_good_bad,
+				      CNTR_TX_512TO1023B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_1024_to_max_good_bad,
+				      CNTR_TX_1024TO1518B);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_1024_to_max_good_bad,
+				      CNTR_TX_1519TOMAXB);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good_bad,
+				      CNTR_TX_UCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good_bad,
+				      CNTR_TX_UCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good_bad,
+				      CNTR_TX_UCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good_bad,
+				      CNTR_TX_UCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good,
+				      CNTR_TX_UCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_good,
+				      CNTR_TX_UCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_bad,
+				      CNTR_TX_UCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_unicast_bad,
+				      CNTR_TX_UCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good_bad,
+				      CNTR_TX_MCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good_bad,
+				      CNTR_TX_MCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good_bad,
+				      CNTR_TX_MCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good_bad,
+				      CNTR_TX_MCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good,
+				      CNTR_TX_MCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_good,
+				      CNTR_TX_MCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_bad,
+				      CNTR_TX_MCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_multicast_bad,
+				      CNTR_TX_MCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good_bad,
+				      CNTR_TX_BCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good_bad,
+				      CNTR_TX_BCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good_bad,
+				      CNTR_TX_BCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good_bad,
+				      CNTR_TX_BCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good,
+				      CNTR_TX_BCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_good,
+				      CNTR_TX_BCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_bad,
+				      CNTR_TX_BCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_broadcast_bad,
+				      CNTR_TX_BCAST_CTRL_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_lfc, CNTR_TX_PAUSE);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_pfc, CNTR_TX_PFC);
+
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_bytes_good_bad,
+				      CNTR_TX_OCTETSOK);
+	LMAC_STATS_TYPE2_NORMALIZE_TX(tx_bytes_good,
+				      CNTR_TX_PAYLOADOCTETSOK);
+
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_64_good_bad, CNTR_RX_64B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_64_to_127_good_bad,
+				      CNTR_RX_65TO127B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_128_to_255_good_bad,
+				      CNTR_RX_128TO255B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_256_to_511_good_bad,
+				      CNTR_RX_256TO511B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_512_to_1023_good_bad,
+				      CNTR_RX_512TO1023B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_1024_to_max_good_bad,
+				      CNTR_RX_1024TO1518B);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_1024_to_max_good_bad,
+				      CNTR_RX_1519TOMAXB);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_broadcast_good,
+				      CNTR_RX_BCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_broadcast_good,
+				      CNTR_RX_BCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_broadcast_bad,
+				      CNTR_RX_BCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_broadcast_bad,
+				      CNTR_RX_BCAST_CTRL_ERR);
+
+	dst->rx_broadcast_good_bad = dst->rx_broadcast_good +
+				     dst->rx_broadcast_bad;
+
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_multicast_good,
+				      CNTR_RX_MCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_multicast_good,
+				      CNTR_RX_MCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_multicast_bad,
+				      CNTR_RX_MCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_multicast_bad,
+				      CNTR_RX_MCAST_CTRL_ERR);
+
+	dst->rx_multicast_good_bad = dst->rx_multicast_good +
+				     dst->rx_multicast_bad;
+
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_unicast_good,
+				      CNTR_RX_UCAST_DATA_OK);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_unicast_good,
+				      CNTR_RX_UCAST_CTRL);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_unicast_bad,
+				      CNTR_RX_UCAST_DATA_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_unicast_bad,
+				      CNTR_RX_UCAST_CTRL_ERR);
+
+	dst->rx_unicast_good_bad = dst->rx_unicast_good +
+				   dst->rx_unicast_bad;
+
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_lfc, CNTR_RX_PAUSE);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_pfc, CNTR_RX_PFC);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_crc_error,
+				      CNTR_RX_FCS_ERR_OKPKT);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_runt_error, CNTR_RX_RUNT);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_jabber_error,
+				      CNTR_RX_JABBERS);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_oversize_good,
+				      CNTR_RX_OVERSIZE);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_length_error,
+				      CNTR_RX_LENERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_out_of_range,
+				      CNTR_RX_LENERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_bytes_good_bad,
+				      CNTR_RX_OCTETSOK);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_bytes_good,
+				      CNTR_RX_PAYLOADOCTETSOK);
+
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error, CNTR_RX_FRAGMENTS);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error, CNTR_RX_JABBERS);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error,
+				      CNTR_RX_FCS_ERR_OKPKT);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error,
+				      CNTR_RX_PAUSE_ERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error, CNTR_RX_LENERR);
+	LMAC_STATS_TYPE2_NORMALIZE_RX(rx_error, CNTR_RX_PFC_ERR);
+
+}
+
+#undef LMAC_STATS_TYPE2_NORMALIZE_TX
+#undef LMAC_STATS_TYPE2_NORMALIZE_RX
+
 static void
 nse_ephy_reset_info(struct nse_hw *hw, bool reset_raw_bytes_info)
 {
@@ -363,7 +652,7 @@ nse_lmac_phy_init_early_am(struct nse_hw *hw)
 		} else {
 			/* 25GbaseR */
 			lpinfo->supported_link_types = NSE_ETH_LINK_TYPE_25GBASER |
-						       NSE_ETH_LINK_TYPE_10GBASER;
+				        NSE_ETH_LINK_TYPE_10GBASER;
 			lpinfo->supported_link_speeds = NSE_ETH_LINK_SPEED_25GB |
 							NSE_ETH_LINK_SPEED_10GB;
 			lpinfo->supported_fec = FEC_RS | FEC_BASER | FEC_OFF; /* 25G */
diff --git a/drivers/net/nse/nse_rxtx.c b/drivers/net/nse/nse_rxtx.c
index 24da518aef..f67ad3a481 100644
--- a/drivers/net/nse/nse_rxtx.c
+++ b/drivers/net/nse/nse_rxtx.c
@@ -1705,6 +1705,7 @@ nse_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
 	u16 nb_rx = 0;
 	u64 dma_addr;
 	u16 rx_id;
+	u32 qsrc;
 
 	dev_data = rxq->vsi->pf->dev_data;
 	rx_ring = rxq->rx_ring;
@@ -1802,6 +1803,11 @@ nse_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, u16 nb_pkts)
 		rxm->port = rxq->port_id;
 		rxm->ol_flags = 0;
 
+		/* fdir matched/missed count */
+		qsrc = (rxd.wb.qsrc_sport_md01valid & NSE_RXD_QSRC_M) >>
+		       NSE_RXD_QSRC_S;
+		rxq->stats.qsrc_cnt[qsrc]++;
+
 		nse_process_mbuf_fields_from_rxd(rxm, &rxd);
 
 		/* copy old mbuf to rx_pkts */
@@ -1842,6 +1848,7 @@ nse_rx_scan_hw_ring(struct nse_rx_queue *rxq)
 	struct rte_mbuf *mb;
 	s32 i, j, nb_rx = 0;
 	u16 stat_err0;
+	u32 qsrc;
 
 	rxdp = &rxq->rx_ring[rxq->rx_tail];
 	rxep = &rxq->sw_ring[rxq->rx_tail];
@@ -1896,6 +1903,12 @@ nse_rx_scan_hw_ring(struct nse_rx_queue *rxq)
 			mb->ol_flags = 0;
 
 			rxd = rxdp[j];
+
+			/* fdir matched/missed count */
+			qsrc = (rxd.wb.qsrc_sport_md01valid & NSE_RXD_QSRC_M) >>
+			       NSE_RXD_QSRC_S;
+			rxq->stats.qsrc_cnt[qsrc]++;
+
 			nse_process_mbuf_fields_from_rxd(mb, &rxd);
 		}
 
@@ -2102,6 +2115,7 @@ nse_recv_scattered_pkts(void *rx_queue,
 	u16 nb_rx = 0;
 	u64 dma_addr;
 	u16 rx_id;
+	u32 qsrc;
 
 	rx_ring = rxq->rx_ring;
 	sw_ring = rxq->sw_ring;
@@ -2191,6 +2205,11 @@ nse_recv_scattered_pkts(void *rx_queue,
 		first_seg->port = rxq->port_id;
 		first_seg->ol_flags = 0;
 
+		/* fdir matched/missed count */
+		qsrc = (rxd.wb.qsrc_sport_md01valid & NSE_RXD_QSRC_M) >>
+		       NSE_RXD_QSRC_S;
+		rxq->stats.qsrc_cnt[qsrc]++;
+
 		nse_process_mbuf_fields_from_rxd(first_seg, &rxd);
 
 		/* Prefetch data of first segment, if configured to do so. */
diff --git a/drivers/net/nse/nse_rxtx.h b/drivers/net/nse/nse_rxtx.h
index 9ff18db7af..e8efd18939 100644
--- a/drivers/net/nse/nse_rxtx.h
+++ b/drivers/net/nse/nse_rxtx.h
@@ -30,6 +30,10 @@ struct nse_rx_entry {
 	struct rte_mbuf *mbuf;
 };
 
+struct nse_rx_queue_stats {
+	uint64_t qsrc_cnt[4];
+};
+
 struct nse_rx_queue {
 	volatile union nse_rx_desc *rx_ring;
 	struct rte_mempool *mp;
@@ -69,6 +73,8 @@ struct nse_rx_queue {
 	u32 exist_magic;
 
 	void (*rel_mbufs)(struct nse_rx_queue *rxq);
+
+	struct nse_rx_queue_stats stats;
 };
 
 struct nse_tx_entry {
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 0599d7f45d..f0eb6fb24e 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -84,6 +84,117 @@ struct nse_sw {
 #define BRIDGE_MODE_VEB		0 /* Default loopback mode */
 #define BRIDGE_MODE_VEPA	1 /* 802.1Qbg defined VEPA mode */
 
+struct nse_vsi_hw_stats_raw {
+	struct nse_aqc_rc_dma_chan_per_vsi_stats raw_vsi_stats;
+};
+
+struct nse_vsi_hw_stats {
+	u64 rx_drop_err;
+	u64 rx_drop_no_desc;
+	u64 rx_dpkt;
+	u64 rx_goct;
+	u64 rx_gpkt;
+	u64 rx_mpkt;
+	u64 rx_bpkt;
+	u64 rx_upkt;
+
+	u64 tx_gptc;
+	u64 tx_gotc;
+	u64 tx_dptc;
+	u64 tx_mptc;
+	u64 tx_bptc;
+	u64 tx_uptc;
+};
+
+struct nse_hw_port_stats_raw {
+	struct nse_aqc_lmac_stats raw_lmac_stats;
+	struct nse_aqc_qos_db_stat_cnt raw_db_stats;
+};
+
+/* Statistics collected by the MAC */
+struct nse_hw_port_stats {
+	u64 tx_pkts_good_bad;
+	u64 tx_pkts_good;
+	u64 tx_pkts_bad;
+	u64 tx_bytes_good_bad;
+	u64 tx_bytes_good;
+	u64 tx_bytes_bad;
+	u64 tx_broadcast_good_bad;
+	u64 tx_broadcast_good;
+	u64 tx_broadcast_bad;
+	u64 tx_multicast_good_bad;
+	u64 tx_multicast_good;
+	u64 tx_multicast_bad;
+	u64 tx_unicast_good_bad;
+	u64 tx_unicast_good;
+	u64 tx_unicast_bad;
+	u64 tx_64_good_bad;
+	u64 tx_64_to_127_good_bad;
+	u64 tx_128_to_255_good_bad;
+	u64 tx_256_to_511_good_bad;
+	u64 tx_512_to_1023_good_bad;
+	u64 tx_1024_to_max_good_bad;
+	u64 tx_underflow_error;
+	u64 tx_lfc;
+	u64 tx_pfc;
+
+	u64 rx_pkts_good_bad;
+	u64 rx_pkts_good;
+	u64 rx_pkts_bad;
+	u64 rx_bytes_good_bad;
+	u64 rx_bytes_good;
+	u64 rx_bytes_bad;
+	u64 rx_broadcast_good_bad;
+	u64 rx_broadcast_good;
+	u64 rx_broadcast_bad;
+	u64 rx_multicast_good_bad;
+	u64 rx_multicast_good;
+	u64 rx_multicast_bad;
+	u64 rx_unicast_good_bad;
+	u64 rx_unicast_good;
+	u64 rx_unicast_bad;
+	u64 rx_64_good_bad;
+	u64 rx_64_to_127_good_bad;
+	u64 rx_128_to_255_good_bad;
+	u64 rx_256_to_511_good_bad;
+	u64 rx_512_to_1023_good_bad;
+	u64 rx_1024_to_max_good_bad;
+	u64 rx_undersize_good;
+	u64 rx_oversize_good;
+	u64 rx_crc_error;
+	u64 rx_runt_error;
+	u64 rx_jabber_error;
+	u64 rx_length_error;
+	u64 rx_out_of_range;
+
+	u64 rx_lfc;
+	u64 rx_pfc;
+
+	u64 rx_error;
+
+	u64 fdir_match;
+	u64 fdir_miss;
+
+	u64 tx_lfc_xoff;
+	u64 tx_lfc_xon;
+	u64 rx_lfc_xoff;
+	u64 rx_lfc_xon;
+	u64 tx_pfc_xoff[8];
+	u64 tx_pfc_xon[8];
+	u64 rx_pfc_xoff[8];
+	u64 rx_pfc_xon[8];
+
+	/* DB stats, not show all, but some */
+	u64 db_rpb_rx_pkt[9]; /* am is 8, ms is 9 */
+	u64 db_rpb_rx_pkt_sum;
+	u64 db_rpb_miss_pkt[9];
+	u64 db_rpb_miss_pkt_sum;
+
+	u64 db_rdb_rx_pkt;
+	u64 db_rdb_drp_pkt;
+	u64 db_rdb_miss_pkt;
+};
+
 struct nse_pf {
 	struct nse_adapter *adapter;
 	struct rte_eth_dev_data *dev_data;
@@ -94,6 +205,12 @@ struct nse_pf {
 
 	struct nse_pf_sw_conf sw_conf;
 
+	struct nse_hw_port_stats stats;
+	struct nse_hw_port_stats stats_prev;
+	struct nse_hw_port_stats stats_new;
+	struct nse_hw_port_stats_raw stats_raw;
+	bool stat_prev_loaded;
+
 	u16 stag_ethertype;
 	u16 vxlan_port;
 	u16 vxlan_gpe_port;
@@ -295,6 +412,12 @@ struct nse_vsi {
 	u16 *rss_lut;
 	u8 *rss_key;
 	u64 rss_hf;
+
+	struct nse_vsi_hw_stats hw_stats;
+	struct nse_vsi_hw_stats hw_stats_prev;
+	struct nse_vsi_hw_stats hw_stats_new;
+	struct nse_vsi_hw_stats_raw hw_stats_raw;
+	bool hw_stats_prev_loaded;
 };
 
 struct nse_ring {
-- 
2.51.0



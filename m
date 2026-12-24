Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB5D606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:20 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8DC4140626;
	Thu, 24 Dec 2026 03:55:27 +0100 (CET)
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 78B4D402D2
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:23 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080915tdae83235
X-QQ-Originating-IP: ds3ii7y9fCPcFNB5i8+bXc7wnqCZQ3DYtdnFHrLpmQ8=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4333084911079584182
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 15/29] net/nse: add Rx and Tx queue management
Date: Thu, 24 Dec 2026 10:54:18 +0800
Message-Id: <20261224025432.17972-16-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M0YfekmnA1Ql6pAtfwpMHgRAsgX+Z+VM+VicDPtTqO1NVxkSuZjU5wpJ
 86HzzpDXRCuHO5Q1zIDRebLCldT6KHuXAIbhU/OMQRBG6Y5az+k8UkTCBeEaFBaczjYMVm4
 7PYDKTE2QdzpT7Ug1sCt6+0I9KogirigvfqujGXvyHgHPs8UAszM2wlGSZDBkd3SABEbJzA
 SthBnPJnKUUDhO5I86N25JntedGpdnbn1G8p6GBhkUIKv5IFtxFfyB1rzmNjFIq7A3JG8r1
 gtGP2WZcYiti94yZHMGBmdQ84QFk785fBd5SA40TzYnfJuqe9lmGm09RaR51rHsl6Fs4Zhw
 nFYTX4w5l6IuteqCnDd0FYEoeRuqqGr/hUzvPFE4TUjUuDSwjQS+Hoj+oss6cZBnBPvW8mi
 8YP4uDKUQBT947AWEankTMkUj9rckqMbT7iHHXSDLlM51ju0VtqkOI8VRmPtkg5mZXAhKBA
 Wn+ALYLKNOCsXS/q90wklaVDEquJ44wSY3StK4G+dMF6RWDyfdWddplW3wB9lSCsoS/XgQK
 REIyHGlQXayu1uRrzhrNyAau8RD/IQWjGinoYiK2ubE7A648rCbkXAgLr2/CnXDgo69rOq7
 ADCNP0KYwTYM3XUboLHmP+Y9gucIvlgJcxLdN5entAbqiXz90j7KI1oR92FrEDEbKzgWdMH
 oHb3Ulg6AK2C+pwvU5UzGD7cyyHymBLHRH8dSoEtcQx4QXhvM5znaEQ7KdgHl6PJDKkZ80j
 hw0XyqG6teC/KXF7KVkKi2Kw1JxmMRFJW+y4ixVjB9ciyr4ulx7FYDoyMQffe7fdszJt7Fd
 Xm0PdT03i9IsFciTkn2Ru2NTrRDzSNxC5rKwHkuIsbXKjS9C9zWqkBS4tletMf1JosODQUz
 N9pS0YnQmTJIUciLb4RYdgCTr41HELTHSrIgu2bLZJKUJ41bwsZUPiBTPlbGFumzihVaOD2
 //7v5r6XtXVGdKSVZFj/jdRsRABKaec0m4MxZqAsMDpwaBNpQIajTci7chELZmm2bIU2zid
 hIJ+XwaPFSJrNZcTJEt4lDw94tliNz9Q7TdGcC6XzkPojA7xhsP3PImNOmr+Hat5uvyeMvP
 w==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

Add Rx and Tx queue setup, start, stop, release and information
callbacks. Allocate descriptor rings, software rings and Rx buffers,
with support for optional Tx completion queues.

Implement Amber and Moonstone queue context programming through AdminQ.
Integrate Tx queue enable and disable operations with scheduler leaf
management and bandwidth configuration replay.

Connect queue management to the device lifecycle and support deferred
queue startup. Update the RSS lookup table to use enabled Rx queues.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |    2 +
 doc/guides/nics/nse.rst          |    7 +
 drivers/net/nse/meson.build      |    2 +
 drivers/net/nse/nse_adminq.h     |   88 ++
 drivers/net/nse/nse_ethdev.c     |   74 ++
 drivers/net/nse/nse_ethdev.h     |    3 +
 drivers/net/nse/nse_hw_reg.h     |    3 +
 drivers/net/nse/nse_lan_tx_rx.c  | 1674 ++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lan_tx_rx.h  |  546 ++++++++++
 drivers/net/nse/nse_lib.c        |   62 ++
 drivers/net/nse/nse_lib.h        |    1 +
 drivers/net/nse/nse_osdep.h      |    2 +
 drivers/net/nse/nse_rxtx.c       | 1491 ++++++++++++++++++++++++++
 drivers/net/nse/nse_rxtx.h       |  155 +++
 drivers/net/nse/nse_sched.c      |  541 ++++++++++
 drivers/net/nse/nse_sched.h      |    5 +
 drivers/net/nse/nse_type.h       |   13 +
 17 files changed, 4669 insertions(+)
 create mode 100644 drivers/net/nse/nse_lan_tx_rx.c
 create mode 100644 drivers/net/nse/nse_lan_tx_rx.h
 create mode 100644 drivers/net/nse/nse_rxtx.c
 create mode 100644 drivers/net/nse/nse_rxtx.h

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 07f4d4a380..37c5f17cfd 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -5,6 +5,8 @@
 ;
 [Features]
 Speed capabilities   = Y
+Queue start/stop     = Y
+Buffer split on Rx   = P
 FW version           = Y
 Linux                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 1283db716e..32366d62d8 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -12,6 +12,8 @@ Features
 
 - Link speed capabilities
 - Firmware version
+- Multiple queues for Tx and Rx
+- Buffer split on Rx
 
 Configuration
 -------------
@@ -85,3 +87,8 @@ be passed as part of EAL arguments. For example,
 
   Number of layers in the Amber ASIC Tx scheduler tree. Supported values
   are ``8`` and ``10``.
+
+- ``lan_desc_cache`` (default **2**)
+
+  Bitmask of descriptor cache modes: ``1`` enables Tx descriptor caching,
+  ``2`` enables Rx descriptor caching and ``3`` enables both.
diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 9bf52a342b..67c4ea9186 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -15,6 +15,8 @@ sources = files(
         'nse_sched.c',
         'nse_lib.c',
         'nse_fltr.c',
+        'nse_rxtx.c',
+        'nse_lan_tx_rx.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 68f84384b2..ddd511949f 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -686,6 +686,22 @@ struct __rte_packed_begin nse_aqc_qos_sch_suspend_resume_node_one {
 #define RESUME_STATE_EIR	0x2
 #define RESUME_STATE_CIR	0x3
 
+/* struct for cmd: NSE_AQ_OPC_QOS_SCH_SET_UNSET_QID2LNID */
+struct __rte_packed_begin nse_aqc_qos_sch_set_unset_qid2lnid {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 flags;
+	__le32 leaf_tnid;
+	__le32 leaf_suid;
+	__le32 leaf_logic_idx_in_su;
+	__le16 qid; /* LAN-TXQ ID or RDMA-QSET ID */
+	__le16 qid_type;
+	__le32 leaf_qid2lnid;
+} __rte_packed_end;
+
+#define SET_UNSET_QID2LNID_FLAG_SET	0x1
+#define QID_TYPE_LAN_TXQ		0x1
+#define QID_TYPE_RDMA_QSET		0x2
+
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_GET_SET_NODE_PARAM_ONE */
 struct __rte_packed_begin nse_aqc_qos_sch_get_set_node_param_one {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -694,6 +710,24 @@ struct __rte_packed_begin nse_aqc_qos_sch_get_set_node_param_one {
 	struct nse_sch_node_param sch_param;
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_QOS_SCH_CONF_CIR */
+struct __rte_packed_begin nse_aqc_qos_sch_conf_cir {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le32 tnid;
+	__le16 op;
+	u8 pad_0[2];
+	__le16 cir; /* only for debug print */
+	u8 pad_1[6];
+	__le16 factor_int;
+	__le16 factor_df_int;
+	__le16 factor_df_df;
+	u8 conf_status;
+	u8 pad_2;
+} __rte_packed_end;
+
+#define NSE_AQC_QOS_SCH_CONF_CIR_OP_SET		0x0
+#define NSE_AQC_QOS_SCH_CONF_CIR_OP_RESET	0x1
+
 /* struct for cmd: NSE_AQ_OPC_QOS_SCH_CONF_PIR */
 struct __rte_packed_begin nse_aqc_qos_sch_conf_pir {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -779,6 +813,28 @@ struct __rte_packed_begin nse_aqc_lmac_get_set_basic_cfg {
 	};
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_WRITE_LAN_RXQ_CTX */
+/* struct for cmd: NSE_AQ_OPC_WRITE_LAN_TXQ_CTX */
+struct __rte_packed_begin nse_aqc_lan_rxq_txq_ctx {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 q_abs_id;
+	__le16 flags;
+	__le32 ctx_data[32];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_DISABLE_LAN_RXQ
+ * struct for cmd: NSE_AQ_OPC_DISABLE_LAN_TXQ
+ * struct for cmd: NSE_AQ_OPC_ENABLE_LAN_RXQ
+ * struct for cmd: NSE_AQ_OPC_ENABLE_LAN_TXQ
+ */
+struct __rte_packed_begin nse_aqc_lan_ena_dis_rxq_txq {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 q_abs_id;
+	__le16 irqll_msix;
+	u8 irqll_conf_result; /* writeback irqll ADD/DEL 'err' here */
+	u8 pad[3];
+} __rte_packed_end;
+
 /* struct for cmd: NSE_AQ_OPC_SET_TSO_HSB */
 struct __rte_packed_begin nse_aqc_set_tso_hsb {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -788,6 +844,26 @@ struct __rte_packed_begin nse_aqc_set_tso_hsb {
 	__le32 hsb_msb;
 } __rte_packed_end;
 
+/* struct for cmd: NSE_AQ_OPC_READ_LAN_CQ_CTX */
+/* struct for cmd: NSE_AQ_OPC_WRITE_LAN_CQ_CTX */
+struct __rte_packed_begin nse_aqc_read_write_lan_cq_ctx {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 cq_abs_id;
+	__le16 cq_type;
+	__le32 flags;
+	__le32 ctx_data[32];
+} __rte_packed_end;
+
+/* struct for cmd: NSE_AQ_OPC_DISABLE_LAN_CQ */
+/* struct for cmd: NSE_AQ_OPC_ENABLE_LAN_CQ */
+struct __rte_packed_begin nse_aqc_disable_enable_lan_cq {
+	nse_aqc_generic_common_hdr_t hdr;
+	__le16 cq_abs_id;
+	__le16 irqll_msix;
+	u8 irqll_conf_result;
+	u8 pad[3];
+} __rte_packed_end;
+
 /* struct for cmd: NSE_AQ_OPC_CONF_TDM_LEGACY_WB_MODE */
 struct __rte_packed_begin nse_aqc_conf_tdm_legacy_wb_mode {
 	nse_aqc_generic_common_hdr_t hdr;
@@ -886,7 +962,9 @@ enum nse_adminq_opc_category_qos_subcodes {
 	NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE			= 0x12,
 	NSE_AQ_OPC_QOS_SCH_DEL_NODE_ONE			= 0x13,
 	NSE_AQ_OPC_QOS_SCH_SUSPEND_RESUME_NODE_ONE	= 0x14,
+	NSE_AQ_OPC_QOS_SCH_SET_UNSET_QID2LNID		= 0x16,
 	NSE_AQ_OPC_QOS_SCH_GET_SET_NODE_PARAM_ONE	= 0x18,
+	NSE_AQ_OPC_QOS_SCH_CONF_CIR			= 0x1B,
 	NSE_AQ_OPC_QOS_SCH_CONF_PIR			= 0x1C,
 	NSE_AQ_OPC_CATEGORY_QOS_MAX,
 };
@@ -897,7 +975,17 @@ enum nse_adminq_opc_category_lmac_phy_subcodes {
 };
 
 enum nse_adminq_opc_category_lan_subcodes {
+	NSE_AQ_OPC_WRITE_LAN_RXQ_CTX			= 0x0,
+	NSE_AQ_OPC_WRITE_LAN_TXQ_CTX			= 0x1,
+	NSE_AQ_OPC_DISABLE_LAN_RXQ			= 0x2,
+	NSE_AQ_OPC_DISABLE_LAN_TXQ			= 0x3,
+	NSE_AQ_OPC_ENABLE_LAN_RXQ			= 0x4,
+	NSE_AQ_OPC_ENABLE_LAN_TXQ			= 0x5,
 	NSE_AQ_OPC_SET_TSO_HSB				= 0xB,
+	NSE_AQ_OPC_READ_LAN_CQ_CTX			= 0xE,
+	NSE_AQ_OPC_WRITE_LAN_CQ_CTX			= 0xF,
+	NSE_AQ_OPC_DISABLE_LAN_CQ			= 0x10,
+	NSE_AQ_OPC_ENABLE_LAN_CQ			= 0x11,
 	NSE_AQ_OPC_CONF_TDM_LEGACY_WB_MODE		= 0x16,
 	NSE_AQ_OPC_CATEGORY_LAN_MAX,
 };
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 5259e8f785..9ca9d9fc2b 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -26,6 +26,7 @@
 #define NSE_LAN_TX_USE_CQ_FOR_VF_ARG	"lan_tx_use_cq_for_vf"
 #define NSE_BYPASS_SCHED_ARG		"bypass_sched"
 #define NSE_SCH_TREE_SCHEME_ARG		"sch_tree_scheme"
+#define NSE_LAN_DESC_CACHE_ARG		"lan_desc_cache"
 
 static const char * const nse_valid_devargs[] = {
 	NSE_HW_DEBUG_MASK_ARG,
@@ -37,6 +38,7 @@ static const char * const nse_valid_devargs[] = {
 	NSE_LAN_TX_USE_CQ_FOR_VF_ARG,
 	NSE_BYPASS_SCHED_ARG,
 	NSE_SCH_TREE_SCHEME_ARG,
+	NSE_LAN_DESC_CACHE_ARG,
 	NULL
 };
 
@@ -146,6 +148,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 		{ NSE_LAN_TX_USE_CQ_FOR_VF_ARG, parse_bool, &hw->devargs.lan_tx_use_cq_for_vf},
 		{ NSE_BYPASS_SCHED_ARG, parse_bool, &hw->devargs.bypass_sched},
 		{ NSE_SCH_TREE_SCHEME_ARG, parse_u32_base10, &hw->devargs.sch_tree_scheme},
+		{ NSE_LAN_DESC_CACHE_ARG, parse_u32_base10, &hw->devargs.lan_desc_cache},
 		{ NULL, NULL, NULL }
 	};
 
@@ -159,6 +162,7 @@ nse_parse_devargs(struct rte_eth_dev *dev)
 	hw->devargs.lan_tx_use_cq_for_vf = 0;
 	hw->devargs.bypass_sched = 0;
 	hw->devargs.sch_tree_scheme = NSE_SCH_TREE_SCHEME_10_LAYERS;
+	hw->devargs.lan_desc_cache = NSE_LAN_DESC_CACHE_RX;
 
 	if (devargs == NULL)
 		return 0;
@@ -372,6 +376,12 @@ nse_dev_configure(struct rte_eth_dev *dev)
 	if (!vsi)
 		return -ENODEV;
 
+	/* Initialize to TRUE. If any of Rx queues doesn't meet the
+	 * bulk allocation or vector Rx preconditions we will reset it.
+	 */
+	ad->rx_bulk_alloc_allowed = true;
+	ad->tx_simple_allowed = true;
+
 	if (data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG)
 		data->dev_conf.rxmode.offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;
 
@@ -396,6 +406,13 @@ nse_dev_stop(struct rte_eth_dev *dev)
 	struct nse_adapter *ad = nse_dev_adapter(dev);
 	struct rte_eth_dev_data *data = dev->data;
 	struct nse_pf *pf = &ad->pf;
+	u16 i;
+
+	for (i = 0; i < data->nb_rx_queues; i++)
+		nse_rx_queue_stop(dev, i);
+
+	for (i = data->nb_tx_queues; i > 0; i--)
+		nse_tx_queue_stop(dev, i - 1);
 
 	pf->adapter_stopped = true;
 	data->dev_started = 0;
@@ -425,6 +442,10 @@ nse_dev_start(struct rte_eth_dev *dev)
 	if (ret)
 		return -EIO;
 
+	ret = nse_start_queues(dev);
+	if (ret)
+		return ret;
+
 	pf->adapter_stopped = false;
 	return 0;
 }
@@ -444,6 +465,7 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	if (ret)
 		return ret;
 
+	nse_free_queues(dev);
 	nse_vsi_release_all(pf);
 	nse_clear_interrupt_scheme(pf);
 	nse_clear_rss_scheme(pf);
@@ -544,6 +566,9 @@ nse_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 				    RTE_ETH_RX_OFFLOAD_TCP_CKSUM |
 				    RTE_ETH_RX_OFFLOAD_RSS_HASH;
 
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		dev_info->rx_queue_offload_capa = RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT;
+
 	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
 				    RTE_ETH_TX_OFFLOAD_MULTI_SEGS |
 				    RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE |
@@ -637,6 +662,43 @@ nse_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	return 0;
 }
 
+static const u32 *
+nse_buffer_split_supported_hdr_ptypes_get(struct rte_eth_dev *dev,
+					 size_t *no_of_elements)
+{
+	static const u32 ptypes[] = {
+		RTE_PTYPE_L2_ETHER,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4_EXT_UNKNOWN,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4_EXT_UNKNOWN | RTE_PTYPE_L4_UDP,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV4_EXT_UNKNOWN | RTE_PTYPE_L4_TCP,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN | RTE_PTYPE_L4_UDP,
+		RTE_PTYPE_L2_ETHER | RTE_PTYPE_L3_IPV6_EXT_UNKNOWN | RTE_PTYPE_L4_TCP,
+		RTE_PTYPE_TUNNEL_GRENAT,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN | RTE_PTYPE_INNER_L4_UDP,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN | RTE_PTYPE_INNER_L4_TCP,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN | RTE_PTYPE_INNER_L4_UDP,
+		RTE_PTYPE_TUNNEL_GRENAT | RTE_PTYPE_INNER_L2_ETHER |
+			RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN | RTE_PTYPE_INNER_L4_TCP,
+	};
+
+	if (nse_dev_hw(dev)->mac_type != NSE_MAC_TYPE_AMBER) {
+		*no_of_elements = 0;
+		return NULL;
+	}
+
+	*no_of_elements = RTE_DIM(ptypes);
+	return ptypes;
+}
+
 static int
 nse_fw_version_get(struct rte_eth_dev *dev, char *fw_version, size_t fw_size)
 {
@@ -726,6 +788,17 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.dev_stop = nse_dev_stop,
 	.dev_close = nse_dev_close,
 	.dev_infos_get = nse_dev_info_get,
+	.rx_queue_start = nse_rx_queue_start,
+	.rx_queue_stop = nse_rx_queue_stop,
+	.tx_queue_start = nse_tx_queue_start,
+	.tx_queue_stop = nse_tx_queue_stop,
+	.rx_queue_setup = nse_dev_rx_queue_setup,
+	.rx_queue_release = nse_dev_rx_queue_release,
+	.tx_queue_setup = nse_dev_tx_queue_setup,
+	.tx_queue_release = nse_dev_tx_queue_release,
+	.buffer_split_supported_hdr_ptypes_get = nse_buffer_split_supported_hdr_ptypes_get,
+	.rxq_info_get = nse_dev_rxq_info_get,
+	.txq_info_get = nse_dev_txq_info_get,
 	.fw_version_get = nse_fw_version_get,
 };
 
@@ -742,6 +815,7 @@ RTE_PMD_REGISTER_PARAM_STRING(net_nse,
 			      NSE_LAN_TX_USE_CQ_FOR_VF_ARG "=<0|1>"
 			      NSE_BYPASS_SCHED_ARG "=<0|1>"
 			      NSE_SCH_TREE_SCHEME_ARG "=<8|10>"
+			      NSE_LAN_DESC_CACHE_ARG "=<1|2|3>"
 );
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 2decdcc7df..d97b2121c7 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -58,6 +58,9 @@ struct nse_adapter {
 	struct nse_pf pf;
 	struct rte_eth_dev *eth_dev;
 	struct rte_pci_device *pci_dev;
+
+	bool rx_bulk_alloc_allowed;
+	bool tx_simple_allowed;
 };
 
 static inline struct nse_adapter *
diff --git a/drivers/net/nse/nse_hw_reg.h b/drivers/net/nse/nse_hw_reg.h
index 48ef04a18d..92327fc5dd 100644
--- a/drivers/net/nse/nse_hw_reg.h
+++ b/drivers/net/nse/nse_hw_reg.h
@@ -40,6 +40,9 @@
 #define  NSE_REG_PMBX_CTL_MSIX_IDX(v)	NSE_S((v), 0x3FF, 13)
 #define  NSE_REG_PMBX_CTL_CAUSE_EN	BIT(12)
 
+#define NSE_REG_QTX_DBELL(_i)		(0x6000 + ((_i) * 8))
+#define NSE_REG_QRX_TAIL(_i)		(0x6004 + ((_i) * 8))
+
 /* AQM common fields */
 #define NSE_REG_AQM_QLEN_STAT_Q_EN		NSE_S(0, 0x1, 17)
 #define NSE_REG_AQM_QLEN_STAT_Q_PAUSE_N		NSE_S(1, 0x1, 17)
diff --git a/drivers/net/nse/nse_lan_tx_rx.c b/drivers/net/nse/nse_lan_tx_rx.c
new file mode 100644
index 0000000000..2389fa5b6f
--- /dev/null
+++ b/drivers/net/nse/nse_lan_tx_rx.c
@@ -0,0 +1,1674 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <rte_mbuf_ptype.h>
+
+#include "nse_type.h"
+#include "nse_logs.h"
+#include "nse_adminq.h"
+#include "nse_hw_reg.h"
+#include "nse_lan_tx_rx.h"
+#include "nse_common.h"
+
+static int
+nse_aq_dis_ena_lan_rxq_txq(struct nse_ring *ring, u8 opc_subcode,
+			   u16 q_abs_id, u16 irqll_msix)
+{
+	struct nse_aqc_lan_ena_dis_rxq_txq cmd_data = { 0 };
+	struct nse_hw *hw = ring->hw;
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data.hdr, NSE_VSI_INVAL_ID);
+	cmd_data.q_abs_id = cpu_to_le16(q_abs_id);
+	cmd_data.irqll_msix = cpu_to_le16(irqll_msix);
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN, opc_subcode);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_data, sizeof(cmd_data));
+}
+
+static int
+nse_aq_dis_ena_lan_txcq(struct nse_ring *ring, u8 opc_subcode,
+			u16 abs_id, u16 irqll_msix)
+{
+	struct nse_aqc_disable_enable_lan_cq cmd_data;
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = ring->hw;
+	struct nse_aq_desc desc;
+
+	if (!vsi || !hw)
+		return NSE_ERR_BAD_PTR;
+
+	memset(&cmd_data, 0, sizeof(cmd_data));
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data.hdr, vsi->vsi_abs_num);
+
+	cmd_data.cq_abs_id = cpu_to_le16(abs_id);
+	cmd_data.irqll_msix = cpu_to_le16(irqll_msix);
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN, opc_subcode);
+
+	return nse_aq_send_cmd(hw, &desc, &cmd_data, sizeof(cmd_data));
+}
+
+static int
+nse_aq_lan_rw_rxq_txq_ctx(struct nse_hw *hw,
+			  struct nse_aqc_lan_rxq_txq_ctx *cmd_data,
+			  u8 opc_subcode)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN, opc_subcode);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+}
+
+static int
+nse_write_rxq_ctx(struct nse_hw *hw, struct nse_vsi *vsi,
+		  struct nse_lan_rxq_ctx *rlan_ctx,
+		  u16 rxq_abs_id)
+{
+	struct nse_aqc_lan_rxq_txq_ctx *cmd_data = NULL;
+	int ret;
+	u32 i;
+
+	if (!rlan_ctx)
+		return NSE_ERR_BAD_PTR;
+
+	if (!rlan_ctx->ctx_data_len ||
+	    rlan_ctx->ctx_data_len > NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MAX) {
+		nse_err(hw, "[%s] BAD: ctx_data_len=%d",
+			__func__, rlan_ctx->ctx_data_len);
+		return NSE_ERR_INVAL_SIZE;
+	}
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, vsi->vsi_abs_num);
+	cmd_data->q_abs_id = cpu_to_le16(rxq_abs_id);
+
+	for (i = 0; i < rlan_ctx->ctx_data_len; i++)
+		cmd_data->ctx_data[i] = cpu_to_le32(rlan_ctx->data[i]);
+
+	ret = nse_aq_lan_rw_rxq_txq_ctx(hw, cmd_data, NSE_AQ_OPC_WRITE_LAN_RXQ_CTX);
+
+	rte_free(cmd_data);
+	return ret;
+}
+
+static int
+nse_write_txq_ctx(struct nse_hw *hw, struct nse_vsi *vsi,
+		  struct nse_lan_txq_ctx *tlan_ctx,
+		  u16 txq_abs_id)
+{
+	struct nse_aqc_lan_rxq_txq_ctx *cmd_data = NULL;
+	int ret;
+	u32 i;
+
+	if (!tlan_ctx)
+		return NSE_ERR_BAD_PTR;
+
+	if (!tlan_ctx->ctx_data_len ||
+	    tlan_ctx->ctx_data_len > NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MAX) {
+		nse_err(hw, "[%s] BAD: ctx_data_len=%d",
+			__func__, tlan_ctx->ctx_data_len);
+		return NSE_ERR_INVAL_SIZE;
+	}
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, vsi->vsi_abs_num);
+	cmd_data->q_abs_id = cpu_to_le16(txq_abs_id);
+
+	for (i = 0; i < tlan_ctx->ctx_data_len; i++)
+		cmd_data->ctx_data[i] = cpu_to_le32(tlan_ctx->data[i]);
+
+	ret = nse_aq_lan_rw_rxq_txq_ctx(hw, cmd_data, NSE_AQ_OPC_WRITE_LAN_TXQ_CTX);
+
+	rte_free(cmd_data);
+	return ret;
+}
+
+int
+nse_disable_lan_rxq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_rxq_txq(ring, NSE_AQ_OPC_DISABLE_LAN_RXQ,
+					  abs_id, irqll_msix);
+}
+
+int
+nse_enable_lan_rxq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_rxq_txq(ring, NSE_AQ_OPC_ENABLE_LAN_RXQ,
+					  abs_id, irqll_msix);
+}
+
+int
+nse_disable_lan_txq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_rxq_txq(ring, NSE_AQ_OPC_DISABLE_LAN_TXQ,
+					  abs_id, irqll_msix);
+}
+
+int
+nse_enable_lan_txq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_rxq_txq(ring, NSE_AQ_OPC_ENABLE_LAN_TXQ,
+					  abs_id, irqll_msix);
+}
+
+int
+nse_disable_lan_txcq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_txcq(ring, NSE_AQ_OPC_DISABLE_LAN_CQ,
+				       abs_id, irqll_msix);
+}
+
+int
+nse_enable_lan_txcq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix)
+{
+	return nse_aq_dis_ena_lan_txcq(ring, NSE_AQ_OPC_ENABLE_LAN_CQ,
+				       abs_id, irqll_msix);
+}
+
+static void
+nse_lan_rxq_ctx_dump_amber(struct nse_hw *hw,
+			   struct nse_lan_rxq_ctx_amber *rlan_ctx,
+			   u32 dump_dword_bitmap)
+{
+	u64 val64;
+	u32 val32;
+
+	/* DATA[0]: BASE_low */
+	/* DATA[1]: BASE_high, TPHRDesc, TPHWDesc, Desc_coalesc_en, Cause_en */
+	if ((dump_dword_bitmap & BIT(0)) ||
+	    (dump_dword_bitmap & BIT(1))) {
+		nse_info(hw, "\t raw_data[0]: %X", rlan_ctx->data[0]);
+		nse_info(hw, "\t raw_data[1]: %X", rlan_ctx->data[1]);
+
+		/* get the base */
+		val64 = rlan_ctx->data[1] & AM_LAN_RXQ_CTX_BASE_HIGH_M;
+		val64 <<= 32;
+		val64 |= rlan_ctx->data[0];
+		val64 <<= AM_LAN_RXQ_BASE_SHIFT;
+
+		nse_info(hw, "BASE: 0x%lX", (unsigned long)val64);
+		val32 = !!(rlan_ctx->data[1] & AM_LAN_RXQ_CTX_TPHRDESC);
+		nse_info(hw, "TPHRDESC: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & AM_LAN_RXQ_CTX_TPHWDESC);
+		nse_info(hw, "TPHWDESC: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & AM_LAN_RXQ_CTX_DESC_COALESC_EN);
+		nse_info(hw, "DESC_COALESC_EN: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & AM_LAN_RXQ_CTX_CAUSE_EN);
+		nse_info(hw, "CAUSE_EN: %d", val32);
+	}
+
+	/* DATA[2]: Msix_idx, DBUFF, HBUFF, CPUID, TS */
+	if (dump_dword_bitmap & BIT(2)) {
+		nse_info(hw, "\t raw_data[2]: %X", rlan_ctx->data[2]);
+		val32 = AM_LAN_RXQ_CTX_MSIX_IDX_G(rlan_ctx->data[2]);
+		nse_info(hw, "MSIX_IDX: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_DBUFF_G(rlan_ctx->data[2]);
+		nse_info(hw, "DBUFF: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_HBUFF_G(rlan_ctx->data[2]);
+		nse_info(hw, "HBUFF: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_CPUID_G(rlan_ctx->data[2]);
+		nse_info(hw, "CPUID: %d", val32);
+		val32 = !!(rlan_ctx->data[2] & AM_LAN_RXQ_CTX_TS);
+		nse_info(hw, "TS: %d", val32);
+	}
+
+	/* DATA[3]: QLEN, Rsc_en, Rsc_max_buf, Rsc_overflow, DTYPE, DSIZE, L2TSEL, L2TAG_STRIP_EN,
+	 * TPHData, TPHHead, LRXQTRESH, LL, Pf_num, Drop_ctrl, QTYPE(native or virtio)
+	 */
+
+	if (dump_dword_bitmap & BIT(3)) {
+		nse_info(hw, "\t raw_data[3]: %X", rlan_ctx->data[3]);
+		val32 = AM_LAN_RXQ_CTX_QLEN_G(rlan_ctx->data[3]);
+		nse_info(hw, "QLEN: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_RSC_EN);
+		nse_info(hw, "RSC_EN: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_RSC_MAX_BUF_G(rlan_ctx->data[3]);
+		nse_info(hw, "RSC_MAX_BUF: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_RSC_OVERFLOW);
+		nse_info(hw, "RSC_OVERFLOW: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_DTYPE_G(rlan_ctx->data[3]);
+		nse_info(hw, "DTYPE: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_DSIZE_G(rlan_ctx->data[3]);
+		nse_info(hw, "DSIZE: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_L2TSEL);
+		nse_info(hw, "L2TSEL: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_L2TAG_STRIP_EN);
+		nse_info(hw, "L2TAG_STRIP_EN: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_TPHDATA);
+		nse_info(hw, "TPHDATA: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_TPHHEAD);
+		nse_info(hw, "TPHHEAD: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_LRXQTRESH_G(rlan_ctx->data[3]);
+		nse_info(hw, "LRXQTRESH: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & AM_LAN_RXQ_CTX_LL);
+		nse_info(hw, "LL: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_PF_NUM_G(rlan_ctx->data[3]);
+		nse_info(hw, "PF_NUM: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_DROP_CTRL_G(rlan_ctx->data[3]);
+		nse_info(hw, "DROP_CTRL: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_QTYPE_G(rlan_ctx->data[3]);
+		nse_info(hw, "QTYPE: %d", val32);
+	}
+
+	/* DATA[4]: RXDID, HSPLIT_0, HSPLIT_1, VSI, Statistic_cnt_id, Statistic_en */
+	if (dump_dword_bitmap & BIT(4)) {
+		nse_info(hw, "\t raw_data[4]: %X", rlan_ctx->data[4]);
+		val32 = AM_LAN_RXQ_CTX_RXDID_G(rlan_ctx->data[4]);
+		nse_info(hw, "RXDID: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_HSPLIT0_G(rlan_ctx->data[4]);
+		nse_info(hw, "HSPLIT0: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_HSPLIT1_G(rlan_ctx->data[4]);
+		nse_info(hw, "HSPLIT1: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_VSI_G(rlan_ctx->data[4]);
+		nse_info(hw, "VSI: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_STATS_CNT_ID_G(rlan_ctx->data[4]);
+		nse_info(hw, "STATS_CNT_ID: %d", val32);
+		val32 = !!(rlan_ctx->data[4] & AM_LAN_RXQ_CTX_STATS_EN);
+		nse_info(hw, "STATS_EN: %d", val32);
+	}
+
+	/* DATA[5]: vis_addr_l */
+	/* DATA[6]: vis_addr_h */
+	if (dump_dword_bitmap & BIT(5)) {
+		nse_info(hw, "\t raw_data[5]: %X", rlan_ctx->data[5]);
+		nse_info(hw, "vis_addr_l: %X", rlan_ctx->data[5]);
+	}
+	if (dump_dword_bitmap & BIT(6)) {
+		nse_info(hw, "\t raw_data[6]: %X", rlan_ctx->data[6]);
+		nse_info(hw, "vis_addr_h: %X", rlan_ctx->data[6]);
+	}
+
+	/* DATA[7]: TAIL, TAIL_WRAP_CNT, HEAD, HEAD_WRAP_CNT */
+	if (dump_dword_bitmap & BIT(7)) {
+		nse_info(hw, "\t raw_data[7]: %X", rlan_ctx->data[7]);
+		val32 = AM_LAN_RXQ_CTX_TAIL_G(rlan_ctx->data[7]);
+		nse_info(hw, "TAIL: %d", val32);
+		val32 = !!(rlan_ctx->data[7] & AM_LAN_RXQ_CTX_TAIL_WRAP_CNT);
+		nse_info(hw, "TAIL_WRAP_CNT: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_HEAD_G(rlan_ctx->data[7]);
+		nse_info(hw, "HEAD: %d", val32);
+		val32 = !!(rlan_ctx->data[7] & AM_LAN_RXQ_CTX_HEAD_WRAP_CNT);
+		nse_info(hw, "HEAD_WRAP_CNT: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(8)) {
+		nse_info(hw, "\t raw_data[8]: %X", rlan_ctx->data[8]);
+		val32 = !!(rlan_ctx->data[8] & AM_LAN_RXQ_CTX_PRE_USED_WRAP_CNT);
+		nse_info(hw, "PRE_USED_WRAP_CNT: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_PRE_USED_G(rlan_ctx->data[8]);
+		nse_info(hw, "PRE_USED: %d", val32);
+		val32 = !!(rlan_ctx->data[8] & AM_LAN_RXQ_CTX_FETCH_WRAP_CNT);
+		nse_info(hw, "FETCH_WRAP_CNT: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_FETCH_G(rlan_ctx->data[8]);
+		nse_info(hw, "FETCH: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(9)) {
+		nse_info(hw, "\t raw_data[9]: %X", rlan_ctx->data[9]);
+		val32 = AM_LAN_RXQ_CTX_QMRD_CNT_G(rlan_ctx->data[9]);
+		nse_info(hw, "QMRD_CNT: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_REAL_CNT_G(rlan_ctx->data[9]);
+		nse_info(hw, "REAL_CNT: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(10)) {
+		nse_info(hw, "\t raw_data[10]: %X", rlan_ctx->data[10]);
+		val32 = AM_LAN_RXQ_CTX_VIRTIO_DESC_LEN_G(rlan_ctx->data[10]);
+		nse_info(hw, "VIRTIO_DESC_LEN: %d", val32);
+		val32 = AM_LAN_RXQ_CTX_EST_CNT_G(rlan_ctx->data[10]);
+		nse_info(hw, "REAL_CNT: %d", val32);
+	}
+}
+
+static void
+nse_lan_rxq_ctx_dump_ms(struct nse_hw *hw,
+			struct nse_lan_rxq_ctx_ms *rlan_ctx,
+			u32 dump_dword_bitmap)
+{
+	u64 val64;
+	u32 val32;
+
+	/* DATA[0]: */
+	/* DATA[1]: */
+	if ((dump_dword_bitmap & BIT(0)) ||
+	    (dump_dword_bitmap & BIT(1))) {
+		nse_info(hw, "\t raw_data[0]: %X", rlan_ctx->data[0]);
+		nse_info(hw, "\t raw_data[1]: %X", rlan_ctx->data[1]);
+
+		/* get the base */
+		val64 = rlan_ctx->data[1] & MS_LAN_RXQ_CTX_BASE_HIGH_M;
+		val64 <<= 32;
+		val64 |= rlan_ctx->data[0];
+		val64 <<= MS_LAN_RXQ_BASE_SHIFT;
+
+		nse_info(hw, "BASE: 0x%lX", (unsigned long)val64);
+		val32 = !!(rlan_ctx->data[1] & MS_LAN_RXQ_CTX_CAUSE_EN);
+		nse_info(hw, "CAUSE_EN: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & MS_LAN_RXQ_CTX_DESC_COALESC_EN);
+		nse_info(hw, "DESC_COALESC_EN: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & MS_LAN_RXQ_CTX_TPHWDESC);
+		nse_info(hw, "TPHWDESC: %d", val32);
+		val32 = !!(rlan_ctx->data[1] & MS_LAN_RXQ_CTX_TPHRDESC);
+		nse_info(hw, "TPHRDESC: %d", val32);
+	}
+
+	/* DATA[2]: */
+	if (dump_dword_bitmap & BIT(2)) {
+		nse_info(hw, "\t raw_data[2]: %X", rlan_ctx->data[2]);
+		val32 = !!(rlan_ctx->data[2] & MS_LAN_RXQ_CTX_TS);
+		nse_info(hw, "TS: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_CPUID_G(rlan_ctx->data[2]);
+		nse_info(hw, "CPUID: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_DBUFF_G(rlan_ctx->data[2]);
+		nse_info(hw, "DBUFF: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_MSIX_IDX_G(rlan_ctx->data[2]);
+		nse_info(hw, "MSIX_IDX: %d", val32);
+	}
+
+	/* DATA[3]: */
+	if (dump_dword_bitmap & BIT(3)) {
+		nse_info(hw, "\t raw_data[3]: %X", rlan_ctx->data[3]);
+		val32 = MS_LAN_RXQ_CTX_DROP_CTRL_G(rlan_ctx->data[3]);
+		nse_info(hw, "DROP_CTRL: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_PF_NUM_G(rlan_ctx->data[3]);
+		nse_info(hw, "PF_NUM: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_LRXQTRESH_G(rlan_ctx->data[3]);
+		nse_info(hw, "LRXQTRESH: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & MS_LAN_RXQ_CTX_TPHDATA);
+		nse_info(hw, "TPHDATA: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & MS_LAN_RXQ_CTX_L2TAG_STRIP_EN);
+		nse_info(hw, "L2TAG_STRIP_EN: %d", val32);
+		val32 = !!(rlan_ctx->data[3] & MS_LAN_RXQ_CTX_L2TSEL);
+		nse_info(hw, "L2TSEL: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_DSIZE_G(rlan_ctx->data[3]);
+		nse_info(hw, "DSIZE: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_QLEN_G(rlan_ctx->data[3]);
+		nse_info(hw, "QLEN: %d", val32);
+	}
+
+	/* DATA[4]: */
+	if (dump_dword_bitmap & BIT(4)) {
+		nse_info(hw, "\t raw_data[4]: %X", rlan_ctx->data[4]);
+		val32 = MS_LAN_RXQ_CTX_VSI_G(rlan_ctx->data[4]);
+		nse_info(hw, "VSI: %d", val32);
+	}
+
+	/* DATA[5]: not used in ms */
+	/* DATA[6]: not used in ms  */
+	/* DATA[7]: */
+	if (dump_dword_bitmap & BIT(7)) {
+		nse_info(hw, "\t raw_data[7]: %X", rlan_ctx->data[7]);
+		val32 = !!(rlan_ctx->data[7] & MS_LAN_RXQ_CTX_HEAD_WRAP_CNT);
+		nse_info(hw, "HEAD_WRAP_CNT: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_HEAD_G(rlan_ctx->data[7]);
+		nse_info(hw, "HEAD: %d", val32);
+		val32 = !!(rlan_ctx->data[7] & MS_LAN_RXQ_CTX_TAIL_WRAP_CNT);
+		nse_info(hw, "TAIL_WRAP_CNT: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_TAIL_G(rlan_ctx->data[7]);
+		nse_info(hw, "TAIL: %d", val32);
+	}
+
+	/* DATA[8]: */
+	if (dump_dword_bitmap & BIT(8)) {
+		nse_info(hw, "\t raw_data[8]: %X", rlan_ctx->data[8]);
+		val32 = !!(rlan_ctx->data[8] & MS_LAN_RXQ_CTX_PRE_USED_WRAP_CNT);
+		nse_info(hw, "PRE_USED_WRAP_CNT: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_PRE_USED_G(rlan_ctx->data[8]);
+		nse_info(hw, "PRE_USED: %d", val32);
+		val32 = !!(rlan_ctx->data[8] & MS_LAN_RXQ_CTX_FETCH_WRAP_CNT);
+		nse_info(hw, "FETCH_WRAP_CNT: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_FETCH_G(rlan_ctx->data[8]);
+		nse_info(hw, "FETCH: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(9)) {
+		nse_info(hw, "\t raw_data[9]: %X", rlan_ctx->data[9]);
+		val32 = MS_LAN_RXQ_CTX_QMRD_CNT_G(rlan_ctx->data[9]);
+		nse_info(hw, "QMRD_CNT: %d", val32);
+		val32 = MS_LAN_RXQ_CTX_REAL_CNT_G(rlan_ctx->data[9]);
+		nse_info(hw, "REAL_CNT: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(10)) {
+		nse_info(hw, "\t raw_data[10]: %X", rlan_ctx->data[10]);
+		val32 = MS_LAN_RXQ_CTX_EST_CNT_G(rlan_ctx->data[10]);
+		nse_info(hw, "REAL_CNT: %d", val32);
+	}
+}
+
+static void
+nse_lan_rxq_ctx_dump(struct nse_hw *hw, u16 qid_pf, u16 qid_abs,
+		     struct nse_lan_rxq_ctx *rlan_ctx, u32 dump_dword_bitmap)
+{
+	nse_info(hw, "RXQ context: qid_pf=%d, qid_abs=%d", qid_pf, qid_abs);
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		nse_lan_rxq_ctx_dump_amber(hw, &rlan_ctx->amber, dump_dword_bitmap);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		nse_lan_rxq_ctx_dump_ms(hw, &rlan_ctx->ms, dump_dword_bitmap);
+}
+
+static int
+nse_lan_rxq_ctx_generate_amber(struct nse_ring *ring,
+			       struct nse_lan_rxq_ctx_amber *ctx)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	u32 hsplit_0 = 0, hsplit_1 = 0;
+	struct nse_hw *hw = vsi->hw;
+	u32 dtype = 0;
+	u32 proto_hdr;
+	u64 base;
+
+	/* clear the context structure first */
+	memset(ctx, 0, sizeof(*ctx));
+
+	if (vsi->type == NSE_VSI_PF && ring->rxseg_split_proto_hdr) {
+		proto_hdr = ring->rxseg_split_proto_hdr;
+
+		if (proto_hdr == RTE_PTYPE_UNKNOWN) {
+			nse_err(hw, "Buffer split protocol must be configured");
+			return NSE_ERR_PARAM;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_L4_MASK) {
+		case RTE_PTYPE_L4_TCP:
+		case RTE_PTYPE_L4_UDP:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_TCP_UDP;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_L3_MASK) {
+		case RTE_PTYPE_L3_IPV4_EXT_UNKNOWN:
+		case RTE_PTYPE_L3_IPV6_EXT_UNKNOWN:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_IP;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_L2_MASK) {
+		case RTE_PTYPE_L2_ETHER:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_L2;
+			hsplit_1 = AM_LAN_RXQ_CTX_HSPLIT1_SPLIT_L2;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_INNER_L4_MASK) {
+		case RTE_PTYPE_INNER_L4_TCP:
+		case RTE_PTYPE_INNER_L4_UDP:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_TCP_UDP;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_INNER_L3_MASK) {
+		case RTE_PTYPE_INNER_L3_IPV4_EXT_UNKNOWN:
+		case RTE_PTYPE_INNER_L3_IPV6_EXT_UNKNOWN:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_IP;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_INNER_L2_MASK) {
+		case RTE_PTYPE_INNER_L2_ETHER:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_0 = AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_L2;
+			goto set_hsplit_finish;
+		}
+
+		switch (proto_hdr & RTE_PTYPE_TUNNEL_MASK) {
+		case RTE_PTYPE_TUNNEL_GRENAT:
+			dtype = AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC;
+			hsplit_1 = AM_LAN_RXQ_CTX_HSPLIT1_SPLIT_ALWAYS;
+			goto set_hsplit_finish;
+		}
+
+		nse_err(hw, "Buffer split protocol is not supported");
+		return NSE_ERR_PARAM;
+
+set_hsplit_finish:
+		ring->rx_hdr_len = NSE_RX_HDR_BUF_SIZE;
+	} else {
+		ring->rx_hdr_len = 0;
+
+		/* No Protocol Based Buffer Split mode */
+		dtype = AM_LAN_RXQ_CTX_DTYPE_SINGLE_BUF_DESC;
+	}
+
+	/* DATA[0]: BASE_low */
+	/* BASE is in 16-byte units, leaving 60 bits. */
+	base = ring->dma >> AM_LAN_RXQ_BASE_SHIFT;
+
+	ctx->data[0] = (u32)AM_LAN_RXQ_CTX_BASE_LOW_S(base);
+
+	/* DATA[1]: BASE_high, TPHRDesc, TPHWDesc, Desc_coalesc_en, Cause_en */
+	/* explicitly set:
+	 *   BASE_high, Desc_coalesc_en, Cause_en
+	 *
+	 * implicit = 0:
+	 *   TPHRDesc, TPHWDesc
+	 */
+	ctx->data[1] = AM_LAN_RXQ_CTX_BASE_HIGH_S((u32)(base >> 32));
+	if (hw->devargs.lan_desc_cache & NSE_LAN_DESC_CACHE_RX)
+		ctx->data[1] |= AM_LAN_RXQ_CTX_DESC_COALESC_EN;
+	if (vsi->rxq_vec_map[ring->q_index])
+		ctx->data[1] |= AM_LAN_RXQ_CTX_CAUSE_EN;
+
+	/* DATA[2]: Msix_idx, DBUFF, HBUFF, CPUID, TS */
+	/* explicitly set:
+	 *   Msix_idx, DBUFF, TS
+	 *
+	 * implicit = 0:
+	 *   CPUID, HBUFF unless header split is enabled
+	 */
+	ctx->data[2] = AM_LAN_RXQ_CTX_MSIX_IDX_S((u32)vsi->rxq_vec_map[ring->q_index]);
+	if (dtype == AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC)
+		ctx->data[2] |= AM_LAN_RXQ_CTX_HBUFF_S((u32)ring->rx_hdr_len >>
+						       AM_LAN_RXQ_CTX_HBUFF_SHIFT);
+
+	ctx->data[2] |= AM_LAN_RXQ_CTX_DBUFF_S((u32)ring->rx_buf_len >>
+					       AM_LAN_RXQ_CTX_DBUFF_SHIFT);
+
+	if (vsi->type == NSE_VSI_PF)
+		ctx->data[2] |= AM_LAN_RXQ_CTX_TS;
+
+	/* DATA[3]: QLEN, Rsc_en, Rsc_max_buf, Rsc_overflow, DTYPE, DSIZE, L2TSEL, L2TAG_STRIP_EN,
+	 * TPHData, TPHHead, LRXQTRESH, LL, Pf_num, Drop_ctrl, QTYPE(native or virtio)
+	 */
+	/* explicitly set:
+	 *   QLEN, DTYPE, DSIZE, L2TSEL, L2TAG_STRIP_EN, LRXQTRESH,
+	 *   Pf_num, Drop_ctrl, QTYPE
+	 *
+	 * implicit = 0:
+	 *   Rsc_en, Rsc_max_buf, Rsc_overflow, TPHData, TPHHead, LL
+	 */
+	ctx->data[3] = AM_LAN_RXQ_CTX_QLEN_S(ring->count);
+	ctx->data[3] |= dtype;
+
+#ifndef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+	ctx->data[3] |= AM_LAN_RXQ_CTX_DSIZE_32B;
+#else
+	ctx->data[3] |= AM_LAN_RXQ_CTX_DSIZE_16B;
+#endif
+
+	/* L2TSEL flag - we support DVM from the very beginning. */
+	ctx->data[3] &= ~AM_LAN_RXQ_CTX_L2TSEL;
+	ctx->data[3] |= AM_LAN_RXQ_CTX_L2TAG_STRIP_EN;
+	/* Rx queue threshold in units of 64 */
+	ctx->data[3] |= AM_LAN_RXQ_CTX_LRXQTRESH_S(0);
+
+	ctx->data[3] |= AM_LAN_RXQ_CTX_PF_NUM_S((u32)hw->pcore_pf_id);
+	ctx->data[3] |= AM_LAN_RXQ_CTX_DROP_CTRL_ALLOW_DROP;
+	ctx->data[3] |= AM_LAN_RXQ_CTX_QTYPE_NATIVE;
+
+	/* DATA[4]: RXDID, HSPLIT_0, HSPLIT_1, VSI, Statistic_cnt_id, Statistic_en */
+	/* explicitly set:
+	 *   RXDID, VSI, HSPLIT_0 and HSPLIT_1 when header split is enabled
+	 *
+	 * implicit = 0:
+	 *   Statistic_cnt_id, Statistic_en (HW internal debug)
+	 */
+	ctx->data[4] = AM_LAN_RXQ_CTX_RXDID_S(vsi->rxdid);
+	ctx->data[4] |= AM_LAN_RXQ_CTX_VSI_S(vsi->vsi_abs_num);
+	if (dtype == AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC) {
+		ctx->data[4] |= hsplit_0;
+		ctx->data[4] |= hsplit_1;
+	}
+
+	return 0;
+}
+
+static int
+nse_lan_rxq_ctx_generate_ms(struct nse_ring *ring,
+			    struct nse_lan_rxq_ctx_ms *ctx)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	u64 base;
+
+	/* clear the context structure first */
+	memset(ctx, 0, sizeof(*ctx));
+
+	if (ring->rxseg_split_proto_hdr) {
+		nse_err(hw, "Buffer split protocol is not supported");
+		return NSE_ERR_PARAM;
+	}
+
+	/* DATA[0]: BASE_low
+	 * BASE is in 16-byte units, leaving 60 bits.
+	 */
+	base = ring->dma >> MS_LAN_RXQ_BASE_SHIFT;
+
+	ctx->data[0] = (u32)MS_LAN_RXQ_CTX_BASE_LOW_S(base);
+
+	/* DATA[1]: BASE_high, TPHRDesc, TPHWDesc, Desc_coalesc_en, Cause_en
+	 * explicitly set:
+	 *   BASE_high, Desc_coalesc_en, Cause_en
+	 *
+	 * implicit = 0:
+	 *   TPHRDesc, TPHWDesc
+	 */
+	ctx->data[1] = MS_LAN_RXQ_CTX_BASE_HIGH_S((u32)(base >> 32));
+	if (hw->devargs.lan_desc_cache & NSE_LAN_DESC_CACHE_RX)
+		ctx->data[1] |= MS_LAN_RXQ_CTX_DESC_COALESC_EN;
+	if (vsi->rxq_vec_map[ring->q_index])
+		ctx->data[1] |= MS_LAN_RXQ_CTX_CAUSE_EN;
+
+	/* DATA[2]: Msix_idx, DBUFF, HBUFF, CPUID, TS
+	 * explicitly set:
+	 *   Msix_idx, DBUFF, TS
+	 *
+	 * implicit = 0:
+	 *   CPUID, HBUFF
+	 */
+	if (vsi->rxq_vec_map[ring->q_index])
+		ctx->data[2] = MS_LAN_RXQ_CTX_MSIX_IDX_S((u32)vsi->rxq_vec_map[ring->q_index]);
+	ctx->data[2] |= MS_LAN_RXQ_CTX_DBUFF_S((u32)ring->rx_buf_len >>
+					       MS_LAN_RXQ_CTX_DBUFF_SHIFT);
+
+	if (vsi->type == NSE_VSI_PF)
+		ctx->data[2] |= MS_LAN_RXQ_CTX_TS;
+
+	/* DATA[3]: QLEN, Rsc_en, Rsc_max_buf, Rsc_overflow, DTYPE, DSIZE, L2TSEL, L2TAG_STRIP_EN,
+	 * TPHData, TPHHead, LRXQTRESH, LL, Pf_num, Drop_ctrl, QTYPE(native or virtio)
+	 *
+	 * explicitly set:
+	 *   QLEN, DSIZE, L2TSEL, L2TAG_STRIP_EN, LRXQTRESH, Pf_num, Drop_ctrl
+	 *
+	 * implicit = 0:
+	 *   TPHData, TPHHead, LL
+	 */
+	ctx->data[3] = MS_LAN_RXQ_CTX_QLEN_S(ring->count);
+	ctx->data[3] |= MS_LAN_RXQ_CTX_DSIZE_32B;
+	ctx->data[3] &= ~MS_LAN_RXQ_CTX_L2TSEL;
+	ctx->data[3] |= MS_LAN_RXQ_CTX_L2TAG_STRIP_EN;
+	ctx->data[3] |= MS_LAN_RXQ_CTX_LRXQTRESH_S(1);	/* Rx queue threshold in units of 64 */
+
+	ctx->data[3] |= MS_LAN_RXQ_CTX_PF_NUM_S((u32)hw->pcore_pf_id);
+	ctx->data[3] |= MS_LAN_RXQ_CTX_DROP_CTRL_ALLOW_DROP;
+
+	/* DATA[4]: RXDID, HSPLIT_0, HSPLIT_1, VSI, Statistic_cnt_id, Statistic_en
+	 * explicitly set:
+	 *   VSI
+	 *
+	 * implicit = 0:
+	 *   RXDID, HSPLIT_0, HSPLIT_1, Statistic_cnt_id, Statistic_en
+	 */
+	ctx->data[4] |= MS_LAN_RXQ_CTX_VSI_S((u32)vsi->vsi_abs_num);
+
+	return 0;
+}
+
+static int
+nse_lan_rxq_ctx_generate(struct nse_ring *ring, struct nse_lan_rxq_ctx *ctx)
+{
+	struct nse_hw *hw = ring->hw;
+	int ret;
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER) {
+		ret = nse_lan_rxq_ctx_generate_amber(ring, &ctx->amber);
+		ctx->ctx_data_len = NSE_LAN_RXQ_CTX_LEN_IN_DWORD_AMBER;
+	} else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE) {
+		ret = nse_lan_rxq_ctx_generate_ms(ring, &ctx->ms);
+		ctx->ctx_data_len = NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MS;
+	} else {
+		ret = NSE_ERR_NOT_SUP;
+	}
+
+	return ret;
+}
+
+static bool
+nse_lan_rxq_is_need_irqll_amber(struct nse_lan_rxq_ctx_amber *rctx, u16 *msix)
+{
+	bool ret = false;
+
+	if (rctx->data[1] & AM_LAN_RXQ_CTX_DESC_COALESC_EN)
+		ret = true;
+
+	if (rctx->data[3] & AM_LAN_RXQ_CTX_RSC_EN)
+		ret = true;
+
+	if ((rctx->data[3] & AM_LAN_RXQ_CTX_QTYPE_VIRTIO) &&
+	    (rctx->data[5] || rctx->data[6]))
+		ret = true;
+
+	/* relative ID inside PCI function */
+	if (ret)
+		*msix = AM_LAN_RXQ_CTX_MSIX_IDX_G(rctx->data[2]);
+
+	return ret;
+}
+
+static bool
+nse_lan_rxq_is_need_irqll_ms(struct nse_lan_rxq_ctx_ms *rctx, u16 *msix)
+{
+	bool ret = false;
+
+	if (rctx->data[1] & MS_LAN_RXQ_CTX_DESC_COALESC_EN)
+		ret = true;
+
+	/* relative ID inside PCI function */
+	if (ret)
+		*msix = MS_LAN_RXQ_CTX_MSIX_IDX_G(rctx->data[2]);
+
+	return ret;
+}
+
+static bool
+nse_lan_rxq_is_need_irqll(struct nse_hw *hw, struct nse_lan_rxq_ctx *rctx, u16 *msix)
+{
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		return nse_lan_rxq_is_need_irqll_amber(&rctx->amber, msix);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		return nse_lan_rxq_is_need_irqll_ms(&rctx->ms, msix);
+	else
+		return false;
+}
+
+static void
+nse_lan_rxq_determine_irqll(struct nse_hw *hw, struct nse_vsi *vsi, struct nse_ring *ring)
+{
+	struct nse_lan_rxq_ctx *rctx = &ring->saved_lan_rxq_ctx;
+	struct nse_pf *pf = vsi->pf;
+	u16 msix;
+
+	ring->need_irqll = false;
+	ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+	if (!nse_lan_rxq_is_need_irqll(hw, rctx, &msix))
+		return;
+
+	msix += pf->irq_space_start;
+
+	ring->need_irqll = true;
+	ring->irqll_msix = msix;
+}
+
+int
+nse_setup_lan_rxq_ctx(struct nse_ring *ring)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_lan_rxq_ctx rlan_ctx;
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	u16 pf_q, rxq_abs_id;
+	int status, ret;
+
+	/* rel ID inside PF rxq space */
+	pf_q = ring->reg_idx;
+	/* abs ID inside LAN rxq space */
+	rxq_abs_id = pf->lan_rxq_space_start + pf_q;
+
+	ret = nse_lan_rxq_ctx_generate(ring, &rlan_ctx);
+	if (ret) {
+		nse_err_s(hw, ret,
+			  "[%s] FAIL: lan_rxq_ctx_generate(qid_rel=%d, qid_abs=%d)",
+			  __func__, pf_q, rxq_abs_id);
+		return ret;
+	}
+
+	if (hw->debug_mask & NSE_DBG_LAN)
+		nse_lan_rxq_ctx_dump(hw, pf_q, rxq_abs_id, &rlan_ctx, 0xFF);
+
+	/* here, for satety, we set TAIL to 0 before write rxq context */
+	ring->tail = hw->hw_addr + NSE_REG_QRX_TAIL(pf_q);
+	writel(0, ring->tail);
+
+	/* Absolute queue number out of 1K needs to be passed */
+	status = nse_write_rxq_ctx(hw, vsi, &rlan_ctx, rxq_abs_id);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: Write LAN RXQ context for RXQ (qid_abs=%d)",
+			  __func__, rxq_abs_id);
+		return status;
+	}
+
+	memcpy(&ring->saved_lan_rxq_ctx, &rlan_ctx, sizeof(rlan_ctx));
+
+	nse_lan_rxq_determine_irqll(hw, vsi, ring);
+
+	return 0;
+}
+
+static void
+nse_lan_txq_ctx_dump_amber(struct nse_hw *hw,
+			   struct nse_lan_txq_ctx_amber *tlan_ctx,
+			   u32 dump_dword_bitmap)
+{
+	u64 val64;
+	u32 val32;
+
+	/* DATA[0]: BASE_low */
+	/* DATA[1]: BASE_high, Port_id, Port_lock, Port_vld */
+	if ((dump_dword_bitmap & BIT(0)) ||
+	    (dump_dword_bitmap & BIT(1))) {
+		nse_info(hw, "\t raw_data[0]: %X", tlan_ctx->data[0]);
+		nse_info(hw, "\t raw_data[1]: %X", tlan_ctx->data[1]);
+
+		/* get the base */
+		val64 = tlan_ctx->data[1] & AM_LAN_TXQ_CTX_BASE_HIGH_M;
+		val64 <<= 32;
+		val64 |= tlan_ctx->data[0];
+		val64 <<= AM_LAN_TXQ_BASE_SHIFT;
+		nse_info(hw, "BASE: 0x%lX", (unsigned long)val64);
+
+		val32 = AM_LAN_TXQ_CTX_PORT_ID_G(tlan_ctx->data[1]);
+		nse_info(hw, "PORT_ID: %d", val32);
+		val32 = !!(tlan_ctx->data[1] & AM_LAN_TXQ_CTX_PORT_LOCK);
+		nse_info(hw, "PORT_LOCK: %d", val32);
+		val32 = !!(tlan_ctx->data[1] & AM_LAN_TXQ_CTX_PORT_VLD);
+		nse_info(hw, "PORT_VLD: %d", val32);
+	}
+
+	/* DATA[2]: TC, SRC_VSI, TSYN_ENA, CPUID, WB_mode, TPHRDdesc, TPHRDdata, TPHWRdesc */
+	if (dump_dword_bitmap & BIT(2)) {
+		nse_info(hw, "\t raw_data[2]: %X", tlan_ctx->data[2]);
+
+		val32 = AM_LAN_TXQ_CTX_TC_G(tlan_ctx->data[2]);
+		nse_info(hw, "TC: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_SRC_VSI_G(tlan_ctx->data[2]);
+		nse_info(hw, "SRC_VSI: %d", val32);
+		val32 = !!(tlan_ctx->data[2] & AM_LAN_TXQ_CTX_TSYN_ENA);
+		nse_info(hw, "TSYN_ENA: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_CPUID_G(tlan_ctx->data[2]);
+		nse_info(hw, "CPUID: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_WB_MODE_G(tlan_ctx->data[2]);
+		nse_info(hw, "WB_MODE: %d", val32);
+		val32 = !!(tlan_ctx->data[2] & AM_LAN_TXQ_CTX_TPHRDDESC);
+		nse_info(hw, "TPHRDDESC: %d", val32);
+		val32 = !!(tlan_ctx->data[2] & AM_LAN_TXQ_CTX_TPHRDDATA);
+		nse_info(hw, "TPHRDDATA: %d", val32);
+		val32 = !!(tlan_ctx->data[2] & AM_LAN_TXQ_CTX_TPHWRDESC);
+		nse_info(hw, "TPHWRDESC: %d", val32);
+	}
+
+	/* DATA[3]: CMPQ_ID, Qnum_in_func */
+	if (dump_dword_bitmap & BIT(3)) {
+		nse_info(hw, "\t raw_data[3]: %X", tlan_ctx->data[3]);
+
+		val32 = AM_LAN_TXQ_CTX_CMPQ_ID_G(tlan_ctx->data[3]);
+		nse_info(hw, "CMPQ_ID: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_QNUM_IN_FUNC_G(tlan_ctx->data[3]);
+		nse_info(hw, "QNUM_IN_FUNC: %d", val32);
+	}
+
+	/* DATA[4]: Queue length, TSO_enabled_queue, Queue_type, LL */
+	if (dump_dword_bitmap & BIT(4)) {
+		nse_info(hw, "\t raw_data[4]: %X", tlan_ctx->data[4]);
+
+		val32 = AM_LAN_TXQ_CTX_QLEN_G(tlan_ctx->data[4]);
+		nse_info(hw, "QLEN: %d", val32);
+		val32 = !!(tlan_ctx->data[4] & AM_LAN_TXQ_CTX_TSO_ENA_QUEUE);
+		nse_info(hw, "TSO_ENA: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_QTYPE_G(tlan_ctx->data[4]);
+		nse_info(hw, "QTYPE: %d", val32);
+		val32 = !!(tlan_ctx->data[4] & AM_LAN_TXQ_CTX_LL);
+		nse_info(hw, "LL: %d", val32);
+	}
+
+	/* DATA[5]: MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en,
+	 * statistic_en, statistic_cnt_id
+	 */
+	if (dump_dword_bitmap & BIT(5)) {
+		nse_info(hw, "\t raw_data[5]: %X", tlan_ctx->data[5]);
+
+		val32 = AM_LAN_TXQ_CTX_MSIX_IDX_G(tlan_ctx->data[5]);
+		nse_info(hw, "MSIX_IDX: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_PF_ID_G(tlan_ctx->data[5]);
+		nse_info(hw, "PF_ID: %d", val32);
+		val32 = !!(tlan_ctx->data[5] & AM_LAN_TXQ_CTX_CAUSE_EN);
+		nse_info(hw, "CAUSE_EN: %d", val32);
+		val32 = !!(tlan_ctx->data[5] & AM_LAN_TXQ_CTX_LOCAL_DESC);
+		nse_info(hw, "LOCAL_DESC: %d", val32);
+		val32 = !!(tlan_ctx->data[5] & AM_LAN_TXQ_CTX_DESC_COALESCE_EN);
+		nse_info(hw, "DESC_COALESCE_EN: %d", val32);
+		val32 = !!(tlan_ctx->data[5] & AM_LAN_TXQ_CTX_STATS_EN);
+		nse_info(hw, "STATS_EN: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_STATS_CNT_ID_G(tlan_ctx->data[5]);
+		nse_info(hw, "STATS_CNT_ID: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(6)) {
+		nse_info(hw, "\t raw_data[6]: %X", tlan_ctx->data[6]);
+
+		nse_info(hw, "vis_addr_lsb: %X", tlan_ctx->data[6]);
+	}
+
+	if (dump_dword_bitmap & BIT(7)) {
+		nse_info(hw, "\t raw_data[7]: %X", tlan_ctx->data[7]);
+
+		nse_info(hw, "vis_addr_msb: %X", tlan_ctx->data[7]);
+	}
+
+	if (dump_dword_bitmap & BIT(8)) {
+		nse_info(hw, "\t raw_data[8]: %X", tlan_ctx->data[8]);
+
+		val32 = !!(tlan_ctx->data[8] & AM_LAN_TXQ_CTX_DEV_WRAP_CNT);
+		nse_info(hw, "DEV_WRAP_CNT: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_WBPTR_G(tlan_ctx->data[8]);
+		nse_info(hw, "WBPTR: %d", val32);
+		val32 = !!(tlan_ctx->data[8] & AM_LAN_TXQ_CTX_DRV_WRAP_CNT);
+		nse_info(hw, "DRV_WRAP_CNT: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_WPTR_G(tlan_ctx->data[8]);
+		nse_info(hw, "WPTR: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(9)) {
+		nse_info(hw, "\t raw_data[9]: %X", tlan_ctx->data[9]);
+
+		val32 = AM_LAN_TXQ_CTX_RPTR_G(tlan_ctx->data[9]);
+		nse_info(hw, "RPTR: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_FPTR_G(tlan_ctx->data[9]);
+		nse_info(hw, "FPTR: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(10)) {
+		nse_info(hw, "\t raw_data[10]: %X", tlan_ctx->data[10]);
+
+		val32 = !!(tlan_ctx->data[10] & AM_LAN_TXQ_CTX_RCV_QUANTA_CNT_UNFL);
+		nse_info(hw, "RCV_QUANTA_CNT_UNFL: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_RCV_QUANTA_BYTE_G(tlan_ctx->data[10]);
+		nse_info(hw, "RCV_QUANTA_BYTE: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(11)) {
+		nse_info(hw, "\t raw_data[11]: %X", tlan_ctx->data[11]);
+
+		val32 = AM_LAN_TXQ_CTX_ADJ_CNT_G(tlan_ctx->data[11]);
+		nse_info(hw, "ADJ_CNT: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(12)) {
+		nse_info(hw, "\t raw_data[12]: %X", tlan_ctx->data[12]);
+
+		val32 = AM_LAN_TXQ_CTX_ACC_QUANTA_CONSUME_DESC_CNT_G(tlan_ctx->data[12]);
+		nse_info(hw, "ACC_QUANTA_CONSUME_DESC_CNT: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_ACC_QUANTA_CNT_G(tlan_ctx->data[12]);
+		nse_info(hw, "ACC_QUANTA_CNT: %d", val32);
+		val32 = AM_LAN_TXQ_CTX_PREDICT_DESC_NUM_G(tlan_ctx->data[12]);
+		nse_info(hw, "PREDICT_DESC_NUM: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(13)) {
+		nse_info(hw, "\t raw_data[13]: %X", tlan_ctx->data[13]);
+		val32 = AM_LAN_TXQ_CTX_SUM_DESC_BSIZE_G(tlan_ctx->data[13]);
+		nse_info(hw, "SUM_DESC_BSIZE: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(14)) {
+		nse_info(hw, "\t raw_data[14]: %X", tlan_ctx->data[14]);
+
+		val32 = AM_LAN_TXQ_CTX_PENDING_BYTE_G(tlan_ctx->data[14]);
+		nse_info(hw, "PENDING_BYTE: %d", val32);
+	}
+}
+
+static void
+nse_lan_txq_ctx_dump_ms(struct nse_hw *hw,
+			struct nse_lan_txq_ctx_ms *tlan_ctx,
+			u32 dump_dword_bitmap)
+{
+	u64 val64;
+	u32 val32;
+
+	/* DATA[0]: */
+	/* DATA[1]: */
+	if ((dump_dword_bitmap & BIT(0)) ||
+	    (dump_dword_bitmap & BIT(1))) {
+		nse_info(hw, "\t raw_data[0]: %X", tlan_ctx->data[0]);
+		nse_info(hw, "\t raw_data[1]: %X", tlan_ctx->data[1]);
+
+		/* get the base */
+		val64 = tlan_ctx->data[1] & MS_LAN_TXQ_CTX_BASE_HIGH_M;
+		val64 <<= 32;
+		val64 |= tlan_ctx->data[0];
+		val64 <<= MS_LAN_TXQ_BASE_SHIFT;
+
+		nse_info(hw, "BASE: 0x%lX", (unsigned long)val64);
+	}
+
+	/* DATA[2]: */
+
+	if (dump_dword_bitmap & BIT(2)) {
+		nse_info(hw, "\t raw_data[2]: %X", tlan_ctx->data[2]);
+
+		val32 = !!(tlan_ctx->data[2] & MS_LAN_TXQ_CTX_TPHWRDESC);
+		nse_info(hw, "TPHWRDESC: %d", val32);
+
+		val32 = !!(tlan_ctx->data[2] & MS_LAN_TXQ_CTX_TPHRDDATA);
+		nse_info(hw, "TPHRDDATA: %d", val32);
+
+		val32 = !!(tlan_ctx->data[2] & MS_LAN_TXQ_CTX_TPHRDDESC);
+		nse_info(hw, "TPHRDDESC: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_WB_MODE_G(tlan_ctx->data[2]);
+		nse_info(hw, "WB_MODE: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_CPUID_G(tlan_ctx->data[2]);
+		nse_info(hw, "CPUID: %d", val32);
+
+		val32 = !!(tlan_ctx->data[2] & MS_LAN_TXQ_CTX_TSYN_ENA);
+		nse_info(hw, "TSYN_ENA: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_SRC_VSI_G(tlan_ctx->data[2]);
+		nse_info(hw, "SRC_VSI: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_TC_G(tlan_ctx->data[2]);
+		nse_info(hw, "TC: %d", val32);
+	}
+
+	/* DATA[3]: */
+
+	if (dump_dword_bitmap & BIT(3)) {
+		nse_info(hw, "\t raw_data[3]: %X", tlan_ctx->data[3]);
+
+		val32 = MS_LAN_TXQ_CTX_QNUM_IN_FUNC_G(tlan_ctx->data[3]);
+		nse_info(hw, "QNUM_IN_FUNC: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_CMPQ_ID_G(tlan_ctx->data[3]);
+		nse_info(hw, "CMPQ_ID: %d", val32);
+	}
+
+	/* DATA[4]: */
+	if (dump_dword_bitmap & BIT(4)) {
+		nse_info(hw, "\t raw_data[4]: %X", tlan_ctx->data[4]);
+
+		val32 = !!(tlan_ctx->data[4] & MS_LAN_TXQ_CTX_LL);
+		nse_info(hw, "LL: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_QTYPE_G(tlan_ctx->data[4]);
+		nse_info(hw, "QTYPE: %d", val32);
+
+		val32 = !!(tlan_ctx->data[4] & MS_LAN_TXQ_CTX_TSO_ENA_QUEUE);
+		nse_info(hw, "TSO_ENA: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_QLEN_G(tlan_ctx->data[4]);
+		nse_info(hw, "QLEN: %d", val32);
+	}
+
+	/* DATA[5]: MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en, statistic_en,
+	 * statistic_cnt_id
+	 */
+
+	if (dump_dword_bitmap & BIT(5)) {
+		nse_info(hw, "\t raw_data[5]: %X", tlan_ctx->data[5]);
+
+		val32 = !!(tlan_ctx->data[5] & MS_LAN_TXQ_CTX_DESC_COALESCE_EN);
+		nse_info(hw, "DESC_COALESCE_EN: %d", val32);
+
+		val32 = !!(tlan_ctx->data[5] & MS_LAN_TXQ_CTX_CAUSE_EN);
+		nse_info(hw, "CAUSE_EN: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_PF_ID_G(tlan_ctx->data[5]);
+		nse_info(hw, "PF_ID: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_MSIX_IDX_G(tlan_ctx->data[5]);
+		nse_info(hw, "MSIX_IDX: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(8)) {
+		nse_info(hw, "\t raw_data[8]: %X", tlan_ctx->data[8]);
+
+		val32 = !!(tlan_ctx->data[8] & MS_LAN_TXQ_CTX_DEV_WRAP_CNT);
+		nse_info(hw, "DEV_WRAP_CNT: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_WBPTR_G(tlan_ctx->data[8]);
+		nse_info(hw, "WBPTR: %d", val32);
+
+		val32 = !!(tlan_ctx->data[8] & MS_LAN_TXQ_CTX_DRV_WRAP_CNT);
+		nse_info(hw, "DRV_WRAP_CNT: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_WPTR_G(tlan_ctx->data[8]);
+		nse_info(hw, "WPTR: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(9)) {
+		nse_info(hw, "\t raw_data[9]: %X", tlan_ctx->data[9]);
+
+		val32 = MS_LAN_TXQ_CTX_RPTR_G(tlan_ctx->data[9]);
+		nse_info(hw, "RPTR: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_FPTR_G(tlan_ctx->data[9]);
+		nse_info(hw, "FPTR: %d", val32);
+	}
+
+	if (dump_dword_bitmap & BIT(10)) {
+		nse_info(hw, "\t raw_data[10]: %X", tlan_ctx->data[10]);
+
+		val32 = !!(tlan_ctx->data[10] & MS_LAN_TXQ_CTX_RCV_QUANTA_CNT_UNFL);
+		nse_info(hw, "RCV_QUANTA_CNT_UNFL: %d", val32);
+
+		val32 = MS_LAN_TXQ_CTX_RCV_QUANTA_BYTE_G(tlan_ctx->data[10]);
+		nse_info(hw, "RCV_QUANTA_BYTE: %d", val32);
+	}
+}
+
+static void
+nse_lan_txq_ctx_dump(struct nse_hw *hw, u16 qid_pf, u16 qid_abs,
+		     struct nse_lan_txq_ctx *tlan_ctx,
+		     u32 dump_dword_bitmap)
+{
+	nse_info(hw, "TXQ context: qid_pf=%d, qid_abs=%d", qid_pf, qid_abs);
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		nse_lan_txq_ctx_dump_amber(hw, &tlan_ctx->amber,
+					   dump_dword_bitmap);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		nse_lan_txq_ctx_dump_ms(hw, &tlan_ctx->ms, dump_dword_bitmap);
+}
+
+static void
+nse_lan_txq_ctx_generate_amber(struct nse_ring *ring,
+			       struct nse_lan_txq_ctx_amber *ctx)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	u32 txcq_abs_id;
+	u64 base;
+
+	/* clear the context structure first */
+	memset(ctx, 0, sizeof(*ctx));
+
+	/* DATA[0]: BASE_low */
+	/* BASE is in 16-byte units, leaving 60 bits. */
+	base = ring->dma >> AM_LAN_TXQ_BASE_SHIFT;
+	ctx->data[0] = (u32)AM_LAN_TXQ_CTX_BASE_LOW_S(base);
+
+	/* DATA[1]: BASE_high, Port_id, Port_lock, Port_vld */
+	ctx->data[1] = AM_LAN_TXQ_CTX_BASE_HIGH_S((u32)(base >> 32));
+	if (vsi->type != NSE_VSI_VF) {
+		ctx->data[1] |= AM_LAN_TXQ_CTX_PORT_ID_S((u32)hw->lan_id);
+		ctx->data[1] |= AM_LAN_TXQ_CTX_PORT_LOCK;
+		ctx->data[1] |= AM_LAN_TXQ_CTX_PORT_VLD;
+	}
+
+	/* DATA[2]: TC, SRC_VSI, TSYN_ENA, CPUID, WB_mode, TPHRDdesc, TPHRDdata, TPHWRdesc
+	 *   explicitly set:
+	 *     TC, SRC_VSI, TSYN_ENA, WB_mode
+	 *   implicit = 0:
+	 *     CPUID, TPHRDdesc, TPHRDdata, TPHWRdesc
+	 */
+	ctx->data[2] |= AM_LAN_TXQ_CTX_TC_S(0);
+	ctx->data[2] |= AM_LAN_TXQ_CTX_SRC_VSI_S((u32)vsi->vsi_abs_num);
+	if (vsi->type == NSE_VSI_PF)
+		ctx->data[2] |= AM_LAN_TXQ_CTX_TSYN_ENA;
+	if (vsi->sw_conf.lan_tx_use_cq)
+		ctx->data[2] |= AM_LAN_TXQ_CTX_WB_MODE_CMPQ;
+	else
+		ctx->data[2] |= AM_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR;
+
+	/* DATA[3]: CMPQ_ID, Qnum_in_func */
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		txcq_abs_id = vsi->txcq_rings[ring->q_index]->abs_id;
+		ctx->data[3] |= AM_LAN_TXQ_CTX_CMPQ_ID_S(txcq_abs_id);
+		ctx->data[3] |= AM_LAN_TXQ_CTX_QNUM_IN_FUNC_S((u32)ring->q_index);
+	}
+
+	/* DATA[4]: Queue length, TSO_enabled_queue, Queue_type, LL
+	 *   explicitly set:
+	 *      Queue length, TSO_enabled_queue
+	 *      Queue_type = 0b = native descriptor
+	 *
+	 *   implicit = 0: LL
+	 */
+
+	ctx->data[4] = AM_LAN_TXQ_CTX_QLEN_S((u32)ring->count);
+	ctx->data[4] |= AM_LAN_TXQ_CTX_TSO_ENA_QUEUE;
+	ctx->data[4] |= AM_LAN_TXQ_CTX_QTYPE_NATIVE;
+
+	/* DATA[5]: MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en,
+	 * statistic_en, statistic_cnt_id
+	 *   explicitly set:
+	 *     MSIx_idx, Cause_en, PF_NUM, desc_coalesce en
+	 *
+	 *   implicit = 0:
+	 *     Local_desc, statistic_en, statistic_cnt_id
+	 */
+	ctx->data[5] |= AM_LAN_TXQ_CTX_MSIX_IDX_S((u32)vsi->txq_vec_map[ring->q_index]);
+	if (vsi->txq_vec_map[ring->q_index])
+		ctx->data[5] |= AM_LAN_TXQ_CTX_CAUSE_EN;
+	ctx->data[5] |= AM_LAN_TXQ_CTX_PF_ID_S((u32)hw->pcore_pf_id);
+	if (hw->devargs.lan_desc_cache & NSE_LAN_DESC_CACHE_TX)
+		ctx->data[5] |= AM_LAN_TXQ_CTX_DESC_COALESCE_EN;
+}
+
+static void
+nse_lan_txq_ctx_generate_ms(struct nse_ring *ring,
+			    struct nse_lan_txq_ctx_ms *ctx)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = ring->hw;
+	u32 txcq_abs_id;
+	u64 base;
+
+	/* clear the context structure first */
+	memset(ctx, 0, sizeof(*ctx));
+
+	/* DATA[0]: BASE_low */
+	/* BASE is in 16-byte units, leaving 60 bits. */
+	base = ring->dma >> MS_LAN_TXQ_BASE_SHIFT;
+	ctx->data[0] = (u32)MS_LAN_TXQ_CTX_BASE_LOW_S(base);
+
+	/* DATA[1]: BASE_high */
+	ctx->data[1] = MS_LAN_TXQ_CTX_BASE_HIGH_S((u32)(base >> 32));
+
+	/* DATA[2]: TC, SRC_VSI, TSYN_ENA, CPUID, WB_mode, TPHRDdesc,
+	 * TPHRDdata, TPHWRdesc
+	 */
+	if (vsi->sw_conf.lan_tx_use_cq)
+		ctx->data[2] |= MS_LAN_TXQ_CTX_WB_MODE_CMPQ;
+	else
+		ctx->data[2] |= MS_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR;
+	if (vsi->type == NSE_VSI_PF)
+		ctx->data[2] |= MS_LAN_TXQ_CTX_TSYN_ENA;
+	ctx->data[2] |= MS_LAN_TXQ_CTX_SRC_VSI_S((u32)vsi->vsi_abs_num);
+	ctx->data[2] |= MS_LAN_TXQ_CTX_TC_S(0);
+
+	/* DATA[3]: CMPQ_ID, Qnum_in_func */
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		txcq_abs_id = vsi->txcq_rings[ring->q_index]->abs_id;
+		ctx->data[3] |= MS_LAN_TXQ_CTX_QNUM_IN_FUNC_S((u32)ring->q_index);
+		ctx->data[3] |= MS_LAN_TXQ_CTX_CMPQ_ID_S(txcq_abs_id);
+	}
+
+	/* DATA[4]: Queue length, TSO_enabled_queue, Queue_type, LL */
+	ctx->data[4] |= MS_LAN_TXQ_CTX_QTYPE_NATIVE;
+	ctx->data[4] |= MS_LAN_TXQ_CTX_TSO_ENA_QUEUE;
+	ctx->data[4] |= MS_LAN_TXQ_CTX_QLEN_S((u32)ring->count);
+
+	/* DATA[5]: MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en,
+	 * statistic_en, statistic_cnt_id
+	 */
+	if (hw->devargs.lan_desc_cache & NSE_LAN_DESC_CACHE_TX)
+		ctx->data[5] |= MS_LAN_TXQ_CTX_DESC_COALESCE_EN;
+	ctx->data[5] |= MS_LAN_TXQ_CTX_MSIX_IDX_S((u32)vsi->txq_vec_map[ring->q_index]);
+	if (vsi->txq_vec_map[ring->q_index])
+		ctx->data[5] |= MS_LAN_TXQ_CTX_CAUSE_EN;
+	ctx->data[5] |= MS_LAN_TXQ_CTX_PF_ID_S((u32)hw->pcore_pf_id);
+}
+
+static void
+nse_lan_txq_ctx_generate(struct nse_ring *ring, struct nse_lan_txq_ctx *ctx)
+{
+	struct nse_hw *hw = ring->hw;
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER) {
+		nse_lan_txq_ctx_generate_amber(ring, &ctx->amber);
+		ctx->ctx_data_len = NSE_LAN_TXQ_CTX_LEN_IN_DWORD_AMBER;
+	} else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE) {
+		nse_lan_txq_ctx_generate_ms(ring, &ctx->ms);
+		ctx->ctx_data_len = NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MS;
+	}
+}
+
+static bool
+nse_lan_txq_is_need_irqll_amber(struct nse_lan_txq_ctx_amber *tctx, u16 *msix)
+{
+	bool ret = false;
+
+	if (AM_LAN_TXQ_CTX_QTYPE_G(tctx->data[4]) == AM_LAN_TXQ_CTX_QTYPE_NATIVE) {
+		if (AM_LAN_TXQ_CTX_WB_MODE_G(tctx->data[2]) ==
+		    AM_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR)
+			ret = true;
+	} else if (AM_LAN_TXQ_CTX_QTYPE_G(tctx->data[4]) == AM_LAN_TXQ_CTX_QTYPE_VIRTIO) {
+		if (tctx->data[5] & AM_LAN_TXQ_CTX_DESC_COALESCE_EN)
+			ret = true;
+		if (tctx->data[7] || tctx->data[8])
+			ret = true;
+	}
+
+	/* relative ID inside PCI function */
+	if (ret)
+		*msix = AM_LAN_TXQ_CTX_MSIX_IDX_G(tctx->data[5]);
+
+	return ret;
+}
+
+static bool
+nse_lan_txq_is_need_irqll_ms(struct nse_lan_txq_ctx_ms *tctx, u16 *msix)
+{
+	bool ret = false;
+
+	if (MS_LAN_TXQ_CTX_WB_MODE_G(tctx->data[2]) == MS_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR &&
+	    MS_LAN_TXQ_CTX_QTYPE_G(tctx->data[4]) == MS_LAN_TXQ_CTX_QTYPE_NATIVE)
+		ret = true;
+
+	/* relative ID inside PCI function */
+	if (ret)
+		*msix = MS_LAN_TXQ_CTX_MSIX_IDX_G(tctx->data[5]);
+
+	return ret;
+}
+
+static bool
+nse_lan_txq_is_need_irqll(struct nse_hw *hw,
+			  struct nse_lan_txq_ctx *rctx, u16 *msix)
+{
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		return nse_lan_txq_is_need_irqll_amber(&rctx->amber, msix);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		return nse_lan_txq_is_need_irqll_ms(&rctx->ms, msix);
+	else
+		return false;
+}
+
+static void
+nse_lan_txq_determine_irqll(struct nse_ring *ring)
+{
+	struct nse_lan_txq_ctx *tctx = &ring->saved_lan_txq_ctx;
+	struct nse_pf *pf = ring->pf;
+	u16 msix;
+
+	ring->need_irqll = false;
+	ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+	if (!nse_lan_txq_is_need_irqll(ring->hw, tctx, &msix))
+		return;
+
+	msix += pf->irq_space_start;
+
+	ring->need_irqll = true;
+	ring->irqll_msix = msix;
+}
+
+int nse_setup_lan_txq_ctx(struct nse_ring *ring)
+{
+	struct nse_lan_txq_ctx tlan_ctx;
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_pf *pf = vsi->pf;
+	struct nse_hw *hw = vsi->hw;
+	u16 pf_q, txq_abs_id;
+	int status;
+
+	/* rel ID inside PF txq space */
+	pf_q = ring->reg_idx;
+	/* abs ID insider LAN txq space */
+	txq_abs_id = pf->lan_txq_space_start + pf_q;
+
+	nse_lan_txq_ctx_generate(ring, &tlan_ctx);
+	if (hw->debug_mask & NSE_DBG_LAN)
+		nse_lan_txq_ctx_dump(hw, pf_q, txq_abs_id, &tlan_ctx, 0xFF);
+
+	/* here, for satety, we set TAIL to 0 before write txq context */
+	ring->tail = hw->hw_addr + NSE_REG_QTX_DBELL(pf_q);
+	writel(0, ring->tail);
+
+	/* Write into TXQ context */
+	status = nse_write_txq_ctx(hw, vsi, &tlan_ctx, txq_abs_id);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: Write LAN TXQ context for TXQ (qid_abs=%d)",
+			  __func__, txq_abs_id);
+		return status;
+	}
+
+	memcpy(&ring->saved_lan_txq_ctx, &tlan_ctx, sizeof(tlan_ctx));
+
+	nse_lan_txq_determine_irqll(ring);
+
+	writel(0, ring->tail);
+
+	return NSE_SUCCESS;
+}
+
+static void
+nse_lan_txcq_ctx_dump(struct nse_hw *hw, u16 qid_pf, u16 qid_abs,
+		      struct nse_lan_txcq_ctx *cq_ctx,
+		      u32 dump_dword_bitmap)
+{
+	u64 val64;
+	u32 val32;
+
+	nse_info(hw, "LAN-TXCQ context: qid_pf=%d, qid_abs=%d", qid_pf, qid_abs);
+
+	/* DATA[0]: BASE_low */
+	/* DATA[1]: BASE_high */
+	if ((dump_dword_bitmap & BIT(0)) ||
+	    (dump_dword_bitmap & BIT(1))) {
+		nse_info(hw, "\t raw_data[0]: %X", cq_ctx->data[0]);
+		nse_info(hw, "\t raw_data[1]: %X", cq_ctx->data[1]);
+
+		/* get the base */
+		val64 = cq_ctx->data[1] & LAN_TXCQ_CTX_BASE_HIGH_M;
+		val64 <<= 32;
+		val64 |= cq_ctx->data[0];
+		val64 <<= LAN_TXCQ_BASE_SHIFT;
+		nse_info(hw, "BASE: 0x%lX", (unsigned long)val64);
+	}
+
+	/* DATA[2]: Queue length */
+	if (dump_dword_bitmap & BIT(2)) {
+		nse_info(hw, "\t raw_data[2]: %X", cq_ctx->data[2]);
+
+		val32 = cq_ctx->data[2] & LAN_TXCQ_CTX_QLEN_M;
+		nse_info(hw, "QLEN: %d (x 16 desc unit = %d)", val32, (val32 * 16));
+	}
+
+	/* DATA[3]: src_vsi, desc_coalesce_en, cause_en, msix_idx, tphwr_desc, cpuid */
+	if (dump_dword_bitmap & BIT(3)) {
+		nse_info(hw, "\t raw_data[3]: %X", cq_ctx->data[3]);
+
+		val32 = LAN_TXCQ_CTX_SRC_VSI_G(cq_ctx->data[3]);
+		nse_info(hw, "SRC_VSI: %d", val32);
+
+		val32 = !!(cq_ctx->data[3] & LAN_TXCQ_CTX_DESC_COALESCE_EN);
+		nse_info(hw, "DESC_COALESCE_EN: %d", val32);
+
+		val32 = !!(cq_ctx->data[3] & LAN_TXCQ_CTX_CAUSE_EN);
+		nse_info(hw, "CAUSE_EN: %d", val32);
+
+		val32 = LAN_TXCQ_CTX_MSIX_IDX_G(cq_ctx->data[3]);
+		nse_info(hw, "MSIX_IDX: %d", val32);
+
+		val32 = !!(cq_ctx->data[3] & LAN_TXCQ_CTX_TPHWRDESC);
+		nse_info(hw, "TPHWRDESC: %d", val32);
+
+		val32 = cq_ctx->data[3] & LAN_TXCQ_CTX_CPUID_M;
+		nse_info(hw, "CPUID: %d", val32);
+	}
+
+	/* DATA[4]: cq_wptr, generation */
+	if (dump_dword_bitmap & BIT(4)) {
+		nse_info(hw, "\t raw_data[4]: %X", cq_ctx->data[4]);
+
+		val32 = LAN_TXCQ_CTX_WPTR_G(cq_ctx->data[4]);
+		nse_info(hw, "WPTR: %d", val32);
+
+		val32 = !!(cq_ctx->data[4] & LAN_TXCQ_CTX_GENERATION);
+		nse_info(hw, "GENERATION: %d", val32);
+	}
+}
+
+static void
+nse_lan_txcq_ctx_compare(struct nse_hw *hw, struct nse_lan_txcq_ctx *ctx_0,
+			 struct nse_lan_txcq_ctx *ctx_1, u32 dword_num)
+{
+	u32 diff_dword_bitmap = 0;
+	u32 i;
+
+	nse_info(hw, "Compare LAN-TX-CQ context: ctx_0 is saved one, ctx_1 is newly read one");
+
+	for (i = 0; i < 5 && i < dword_num; i++) {
+		if (ctx_0->data[i] != ctx_1->data[i])
+			diff_dword_bitmap |= BIT(i);
+	}
+
+	if (!diff_dword_bitmap) {
+		nse_info(hw, "Result: Same");
+	} else {
+		nse_info(hw, "!!! Result: Different, dump different parts");
+		nse_lan_txcq_ctx_dump(hw, -1, -1, ctx_0, diff_dword_bitmap);
+		nse_lan_txcq_ctx_dump(hw, -1, -1, ctx_1, diff_dword_bitmap);
+	}
+}
+
+static int
+nse_lan_txcq_ctx_read(struct nse_hw *hw, struct nse_lan_txcq_ctx *cq_ctx,
+		      u16 cq_abs_id)
+{
+	struct nse_aqc_read_write_lan_cq_ctx *cmd_data = NULL;
+	struct nse_aq_desc desc;
+	int i, ret;
+
+	if (!cq_ctx)
+		return NSE_ERR_BAD_PTR;
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+	cmd_data->cq_abs_id = cpu_to_le16(cq_abs_id);
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN,
+			      NSE_AQ_OPC_READ_LAN_CQ_CTX);
+
+	ret = nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+	if (!ret) {
+		for (i = 0; i < NSE_LAN_TXCQ_CTX_LEN_IN_DWORD; i++)
+			cq_ctx->data[i] = le32_to_cpu(cmd_data->ctx_data[i]);
+	}
+
+	rte_free(cmd_data);
+	return ret;
+}
+
+static int
+nse_lan_txcq_ctx_write(struct nse_hw *hw, struct nse_vsi *vsi,
+		       struct nse_lan_txcq_ctx *cq_ctx,
+		       u16 cq_abs_id)
+{
+	struct nse_aqc_read_write_lan_cq_ctx *cmd_data = NULL;
+	struct nse_aq_desc desc;
+	int i, ret;
+
+	if (!cq_ctx)
+		return NSE_ERR_BAD_PTR;
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, vsi->vsi_abs_num);
+	cmd_data->cq_abs_id = cpu_to_le16(cq_abs_id);
+	for (i = 0; i < NSE_LAN_TXCQ_CTX_LEN_IN_DWORD; i++)
+		cmd_data->ctx_data[i] = cpu_to_le32(cq_ctx->data[i]);
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_LAN,
+			      NSE_AQ_OPC_WRITE_LAN_CQ_CTX);
+
+	ret = nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+
+	rte_free(cmd_data);
+	return ret;
+}
+
+static void
+nse_lan_txcq_ctx_generate(struct nse_ring *ring, struct nse_lan_txcq_ctx *ctx)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	u64 base;
+
+	/* clear the context structure first */
+	memset(ctx, 0, sizeof(*ctx));
+
+	/* DATA[0]: BASE_low */
+	base = (ring->dma >> LAN_TXCQ_BASE_SHIFT);
+	ctx->data[0] = (u32)LAN_TXCQ_CTX_BASE_LOW(base);
+
+	/* DATA[1]: BASE_high */
+	ctx->data[1] = LAN_TXCQ_CTX_BASE_HIGH((u32)(base >> 32));
+
+	/* DATA[2]: Queue length */
+	ctx->data[2] = LAN_TXCQ_CTX_QLEN((u32)ring->count >> LAN_TXCQ_QLEN_SHIFT);
+
+	/* DATA[3]: src_vsi, desc_coalesce_en, cause_en, msix_idx, tphwr_desc, cpuid
+	 * implicily:
+	 *     tphwr_desc = 0
+	 *     cpuid = 0
+	 */
+	ctx->data[3] = LAN_TXCQ_CTX_SRC_VSI_S((u32)vsi->vsi_abs_num);
+	if (hw->devargs.lan_desc_cache & NSE_LAN_DESC_CACHE_TX)
+		ctx->data[3] |= LAN_TXCQ_CTX_DESC_COALESCE_EN;
+	if (vsi->txcq_vec_map[ring->q_index])
+		ctx->data[3] |= LAN_TXCQ_CTX_CAUSE_EN;
+	ctx->data[3] |= LAN_TXCQ_CTX_MSIX_IDX_S((u32)vsi->txcq_vec_map[ring->q_index]);
+}
+
+static void
+nse_lan_txcq_determine_irqll(struct nse_ring *cq_ring)
+{
+	struct nse_lan_txcq_ctx *cqctx = &cq_ring->saved_lan_txcq_ctx;
+	struct nse_pf *pf = cq_ring->pf;
+	u16 msix;
+
+	cq_ring->need_irqll = false;
+	cq_ring->irqll_msix = NSE_IRQLL_INVALD_MSIX;
+
+	/* does not need irq */
+	if (!(cqctx->data[3] & LAN_TXCQ_CTX_DESC_COALESCE_EN))
+		return;
+
+	msix = LAN_TXCQ_CTX_MSIX_IDX_G(cqctx->data[3]);
+	msix += pf->irq_space_start;
+
+	cq_ring->need_irqll = true;
+	cq_ring->irqll_msix = msix;
+}
+
+int
+nse_setup_lan_txcq_ctx(struct nse_ring *cq_ring)
+{
+	struct nse_vsi *vsi = cq_ring->vsi;
+	struct nse_hw *hw = cq_ring->hw;
+	struct nse_lan_txcq_ctx cq_ctx;
+	int status = NSE_SUCCESS;
+
+	nse_lan_txcq_ctx_generate(cq_ring, &cq_ctx);
+
+	if (hw->debug_mask & NSE_DBG_LAN)
+		nse_lan_txcq_ctx_dump(hw, cq_ring->reg_idx, cq_ring->abs_id,
+				      &cq_ctx, 0xFF);
+
+	status = nse_lan_txcq_ctx_write(hw, vsi, &cq_ctx, cq_ring->abs_id);
+	if (status) {
+		nse_err_s(hw, status,
+			"[%s] FAIL: Write LAN-TX-CQ context for CQ (qid_abs=%d)",
+			__func__, cq_ring->abs_id);
+		return status;
+	}
+
+	memcpy(&cq_ring->saved_lan_txcq_ctx, &cq_ctx, sizeof(cq_ctx));
+
+	nse_lan_txcq_determine_irqll(cq_ring);
+
+	/* here make a check */
+	if (!(hw->debug_mask & NSE_DBG_LAN))
+		return NSE_SUCCESS;
+
+	status = nse_lan_txcq_ctx_read(hw, &cq_ctx, cq_ring->abs_id);
+	if (status) {
+		nse_err_s(hw, status,
+			"[%s] FAIL: Read LAN-TX-CQ context for CQ (qid_abs=%d)",
+			__func__, cq_ring->abs_id);
+		/* ignore the error, check it later in debugfs */
+		status = NSE_SUCCESS;
+	} else {
+		nse_lan_txcq_ctx_compare(hw, &cq_ring->saved_lan_txcq_ctx,
+					 &cq_ctx, 5);
+	}
+
+	return status;
+}
diff --git a/drivers/net/nse/nse_lan_tx_rx.h b/drivers/net/nse/nse_lan_tx_rx.h
new file mode 100644
index 0000000000..6c3e7b7b38
--- /dev/null
+++ b/drivers/net/nse/nse_lan_tx_rx.h
@@ -0,0 +1,546 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_LAN_TX_RX_H_
+#define _NSE_LAN_TX_RX_H_
+
+/* Max header size can be 2K - 64 bytes */
+#define NSE_RX_HDR_BUF_SIZE		(2048 - 64)
+
+/* Match the AQ context array length. */
+#define NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MAX	32
+#define NSE_LAN_RXQ_CTX_LEN_IN_DWORD_AMBER	11
+#define NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MS		11
+#define NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MAX	32
+#define NSE_LAN_TXQ_CTX_LEN_IN_DWORD_AMBER	15
+#define NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MS		11
+#define NSE_LAN_TXCQ_CTX_LEN_IN_DWORD		5
+
+union nse_32b_rx_desc {
+	struct {
+		__le64 pkt_addr; /* Packet buffer address */
+		__le64 hdr_addr; /* Header buffer address */
+				 /* bit 0 of hdr_addr is DD bit */
+		__le64 rsvd1;
+		__le64 rsvd2;
+	} read;
+	struct {
+		/* Word 0 */
+		u8 rxdid;
+		u8 qsrc_sport_md01valid;
+		__le16 l2tag1_nextp; /* Word 1 */
+		__le16 md0; /* Word 2 */
+		__le16 md1; /* Word 3 */
+		__le16 status_error0; /* Word 4 */
+		/* Word 5 */
+		u8 ptype;
+		u8 misc;
+		__le16 pktlen_sph_reentry; /* Word 6 */
+		__le16 hdrlen_rsccnt; /* Word 7 */
+		/* Word 8 */
+		u8 status_error1;
+		u8 ts_low;
+
+		__le16 md6; /* Word 9 */
+		/* Word 10, 11*/
+		__le16 l2tag2_1st;
+		__le16 l2tag2_2nd;
+		/* Word 12, 13 */
+		__le16 md2;
+		__le16 md3;
+		/* Word 14, 15 */
+		union {
+			struct {
+				__le16 md4;
+				__le16 md5;
+			};
+			__le32 ts_high;
+		};
+	} wb; /* writeback */
+};
+
+union nse_16b_rx_desc {
+	struct {
+		__le64 pkt_addr; /* Packet buffer address */
+		__le64 hdr_addr; /* Header buffer address */
+	} read;
+	struct {
+		/* Word 0 */
+		u8 rxdid;
+		u8 qsrc_sport_md01valid;
+		__le16 l2tag1_nextp; /* Word 1 */
+		__le16 md0; /* Word 2 */
+		__le16 md1; /* Word 3 */
+		__le16 status_error0; /* Word 4 */
+		/* Word 5 */
+		u8 ptype;
+		u8 misc;
+		__le16 pktlen_sph_reentry; /* Word 6 */
+		__le16 hdrlen_rsccnt; /* Word 7 */
+	} wb; /* writeback */
+};
+
+/* in 128-byte units - common to amber and moostone */
+#define NSE_LAN_RXQ_CTX_DBUFF_SHIFT		7
+
+/* BASE is in 16-byte units -  common to amber and moostone */
+#define NSE_LAN_RXQ_BASE_SHIFT			4
+
+/*****************************************************************************
+ * Rx Descriptor
+ *****************************************************************************/
+struct __rte_packed_begin nse_lan_rxq_ctx_amber {
+	u32 data[NSE_LAN_RXQ_CTX_LEN_IN_DWORD_AMBER];
+} __rte_packed_end;
+
+/* @nse_lan_rxq_ctx_amber.data[0]: BASE_low */
+#define AM_LAN_RXQ_BASE_SHIFT			4
+#define AM_LAN_RXQ_CTX_BASE_LOW_M		NSE_M(0xFFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_BASE_LOW_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+/* @nse_lan_rxq_ctx_amber.data[1]: BASE_high, TPHRDesc, TPHWDesc, Desc_coalesc_en, Cause_en */
+#define AM_LAN_RXQ_CTX_BASE_HIGH_M		NSE_M(0xFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_BASE_HIGH_S(v)		NSE_S((v), 0xFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_TPHRDESC			BIT(28)
+#define AM_LAN_RXQ_CTX_TPHWDESC			BIT(29)
+#define AM_LAN_RXQ_CTX_DESC_COALESC_EN		BIT(30)
+#define AM_LAN_RXQ_CTX_CAUSE_EN			BIT(31)
+/* @nse_lan_rxq_ctx_amber.data[2]: Msix_idx, DBUFF, HBUFF, CPUID, TS */
+#define AM_LAN_RXQ_CTX_MSIX_IDX_S(v)		NSE_S((v), 0x3FF, 0)
+#define AM_LAN_RXQ_CTX_MSIX_IDX_G(v)		NSE_G((v), 0x3FF, 0)
+#define AM_LAN_RXQ_CTX_DBUFF_SHIFT		NSE_LAN_RXQ_CTX_DBUFF_SHIFT
+#define AM_LAN_RXQ_CTX_DBUFF_S(v)		NSE_S((v), 0x7F, 10)
+#define AM_LAN_RXQ_CTX_DBUFF_G(v)		NSE_G((v), 0x7F, 10)
+#define AM_LAN_RXQ_CTX_HBUFF_SHIFT		6
+#define AM_LAN_RXQ_CTX_HBUFF_S(v)		NSE_S((v), 0x1F, 17)
+#define AM_LAN_RXQ_CTX_HBUFF_G(v)		NSE_G((v), 0x1F, 17)
+#define AM_LAN_RXQ_CTX_CPUID_S(v)		NSE_S((v), 0xFF, 22)
+#define AM_LAN_RXQ_CTX_CPUID_G(v)		NSE_G((v), 0xFF, 22)
+#define AM_LAN_RXQ_CTX_TS			BIT(30)
+/* @nse_lan_rxq_ctx_amber.data[3]:
+ * QLEN, Rsc_en, Rsc_max_buf, Rsc_overflow, DTYPE, DSIZE, L2TSEL, L2TAG_STRIP_EN, TPHData,
+ * TPHHead, LRXQTRESH, LL, Pf_num, Drop_ctrl, QTYPE(native or virtio)
+ */
+#define AM_LAN_RXQ_CTX_QLEN_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_RXQ_CTX_QLEN_G(v)		NSE_G((v), 0x1FFF, 0)
+#define AM_LAN_RXQ_CTX_RSC_EN			BIT(13)
+#define AM_LAN_RXQ_CTX_RSC_MAX_BUF_G(v)		NSE_G((v), 0x3, 14)
+#define AM_LAN_RXQ_CTX_RSC_MAX_BUF_1_BUF	NSE_S(0x0, 0x3, 14)
+#define AM_LAN_RXQ_CTX_RSC_MAX_BUF_4_BUF	NSE_S(0x1, 0x3, 14)
+#define AM_LAN_RXQ_CTX_RSC_MAX_BUF_8_BUF	NSE_S(0x2, 0x3, 14)
+#define AM_LAN_RXQ_CTX_RSC_MAX_BUF_16_BUF	NSE_S(0x3, 0x3, 14)
+#define AM_LAN_RXQ_CTX_RSC_OVERFLOW		BIT(16)
+#define AM_LAN_RXQ_CTX_DTYPE_G(v)		NSE_G((v), 0x1, 17)
+#define AM_LAN_RXQ_CTX_DTYPE_SINGLE_BUF_DESC	NSE_S(0x0, 0x1, 17)
+#define AM_LAN_RXQ_CTX_DTYPE_HEADER_SPLIT_DESC	NSE_S(0x1, 0x1, 17)
+#define AM_LAN_RXQ_CTX_DSIZE_G(v)		NSE_G((v), 0x1, 18)
+#define AM_LAN_RXQ_CTX_DSIZE_16B		NSE_S(0x0, 0x1, 18)
+#define AM_LAN_RXQ_CTX_DSIZE_32B		NSE_S(0x1, 0x1, 18)
+#define AM_LAN_RXQ_CTX_L2TSEL			BIT(19)
+#define AM_LAN_RXQ_CTX_L2TAG_STRIP_EN		BIT(20)
+#define AM_LAN_RXQ_CTX_TPHDATA			BIT(21)
+#define AM_LAN_RXQ_CTX_TPHHEAD			BIT(22)
+#define AM_LAN_RXQ_CTX_LRXQTRESH_S(v)		NSE_S((v), 0x7, 23)
+#define AM_LAN_RXQ_CTX_LRXQTRESH_G(v)		NSE_G((v), 0x7, 23)
+#define AM_LAN_RXQ_CTX_LL			BIT(26)
+#define AM_LAN_RXQ_CTX_PF_NUM_S(v)		NSE_S((v), 0x3, 27)
+#define AM_LAN_RXQ_CTX_PF_NUM_G(v)		NSE_G((v), 0x3, 27)
+#define AM_LAN_RXQ_CTX_DROP_CTRL_G(v)		NSE_G((v), 0x3, 29)
+#define AM_LAN_RXQ_CTX_DROP_CTRL_ALLOW_DROP	NSE_S(0x0, 0x3, 29)
+#define AM_LAN_RXQ_CTX_DROP_CTRL_DROP_WAIT	NSE_S(0x1, 0x3, 29)
+#define AM_LAN_RXQ_CTX_QTYPE_G(v)		NSE_G((v), 0x1, 31)
+#define AM_LAN_RXQ_CTX_QTYPE_NATIVE		0
+#define AM_LAN_RXQ_CTX_QTYPE_VIRTIO		BIT(31)
+/* @nse_lan_rxq_ctx_amber.data[4]:
+ * RXDID, HSPLIT_0, HSPLIT_1, VSI, Statistic_cnt_id, Statistic_en
+ */
+#define AM_LAN_RXQ_CTX_RXDID_S(v)		NSE_S((v), 0xF, 0)
+#define AM_LAN_RXQ_CTX_RXDID_G(v)		NSE_G((v), 0xF, 0)
+#define AM_LAN_RXQ_CTX_HSPLIT0_G(v)		NSE_G((v), 0xF, 4)
+#define AM_LAN_RXQ_CTX_HSPLIT0_NO_SPLIT		NSE_S(0x0, 0xF, 4)
+#define AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_L2		NSE_S(0x1, 0xF, 4)
+#define AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_IP		NSE_S(0x2, 0xF, 4)
+#define AM_LAN_RXQ_CTX_HSPLIT0_SPLIT_TCP_UDP	NSE_S(0x4, 0xF, 4)
+#define AM_LAN_RXQ_CTX_HSPLIT1_G(v)		NSE_G((v), 0x3, 8)
+#define AM_LAN_RXQ_CTX_HSPLIT1_NO_SPLIT		NSE_S(0x0, 0x3, 8)
+#define AM_LAN_RXQ_CTX_HSPLIT1_SPLIT_L2		NSE_S(0x1, 0x3, 8)
+#define AM_LAN_RXQ_CTX_HSPLIT1_SPLIT_ALWAYS	NSE_S(0x2, 0x3, 8)
+#define AM_LAN_RXQ_CTX_VSI_S(v)			NSE_S((v), 0xFF, 10)
+#define AM_LAN_RXQ_CTX_VSI_G(v)			NSE_G((v), 0xFF, 10)
+#define AM_LAN_RXQ_CTX_STATS_CNT_ID_S(v)	NSE_S((v), 0xF, 18)
+#define AM_LAN_RXQ_CTX_STATS_CNT_ID_G(v)	NSE_G((v), 0xF, 18)
+#define AM_LAN_RXQ_CTX_STATS_EN			BIT(22)
+/* @nse_lan_rxq_ctx_amber.data[5]: vis_addr_l */
+/* @nse_lan_rxq_ctx_amber.data[6]: vis_addr_h */
+#define AM_LAN_RXQ_CTX_VIS_ADDR_L_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_VIS_ADDR_L_G(v)		NSE_G((v), 0xFFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_VIS_ADDR_H_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+#define AM_LAN_RXQ_CTX_VIS_ADDR_H_G(v)		NSE_G((v), 0xFFFFFFFF, 0)
+/* @nse_lan_rxq_ctx_amber.data[7]: TAIL, TAIL_WRAP_CNT, HEAD, HEAD_WRAP_CNT */
+#define AM_LAN_RXQ_CTX_HEAD_WRAP_CNT		BIT(31)
+#define AM_LAN_RXQ_CTX_HEAD_S(v)		NSE_S((v), 0x1FFF, 16)
+#define AM_LAN_RXQ_CTX_HEAD_G(v)		NSE_G((v), 0x1FFF, 16)
+#define AM_LAN_RXQ_CTX_TAIL_WRAP_CNT		BIT(15)
+#define AM_LAN_RXQ_CTX_TAIL_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_RXQ_CTX_TAIL_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_amber.data[8]: fetch, fetch_wrap_cnt, pre_used, pre_used_wrap_cnt */
+#define AM_LAN_RXQ_CTX_PRE_USED_WRAP_CNT	BIT(29)
+#define AM_LAN_RXQ_CTX_PRE_USED_S(v)		NSE_S((v), 0x1FFF, 16)
+#define AM_LAN_RXQ_CTX_PRE_USED_G(v)		NSE_G((v), 0x1FFF, 16)
+#define AM_LAN_RXQ_CTX_FETCH_WRAP_CNT		BIT(13)
+#define AM_LAN_RXQ_CTX_FETCH_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_RXQ_CTX_FETCH_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_amber.data[9]: qmrd_cnt, real_cnt */
+#define AM_LAN_RXQ_CTX_QMRD_CNT_S(v)		NSE_S((v), 0xFF, 16)
+#define AM_LAN_RXQ_CTX_QMRD_CNT_G(v)		NSE_G((v), 0xFF, 16)
+#define AM_LAN_RXQ_CTX_REAL_CNT_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_RXQ_CTX_REAL_CNT_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_amber.data[10]: virtio_desc_len, est_cnt */
+#define AM_LAN_RXQ_CTX_VIRTIO_DESC_LEN_S(v)	NSE_S((v), 0x3FFF, 16)
+#define AM_LAN_RXQ_CTX_VIRTIO_DESC_LEN_G(v)	NSE_G((v), 0x3FFF, 16)
+#define AM_LAN_RXQ_CTX_EST_CNT_S(v)		NSE_S((v), 0x3FFF, 0)
+#define AM_LAN_RXQ_CTX_EST_CNT_G(v)		NSE_G((v), 0x3FFF, 0)
+
+struct __rte_packed_begin nse_lan_rxq_ctx_ms {
+	u32 data[NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MS];
+} __rte_packed_end;
+
+/* @nse_lan_rxq_ctx_ms.data[0] */
+#define MS_LAN_RXQ_BASE_SHIFT			4
+#define MS_LAN_RXQ_CTX_BASE_LOW_M		NSE_M(0xFFFFFFFF, 0)
+#define MS_LAN_RXQ_CTX_BASE_LOW_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[1] */
+#define MS_LAN_RXQ_CTX_CAUSE_EN			BIT(31)
+#define MS_LAN_RXQ_CTX_DESC_COALESC_EN		BIT(30)
+#define MS_LAN_RXQ_CTX_TPHWDESC			BIT(29)
+#define MS_LAN_RXQ_CTX_TPHRDESC			BIT(28)
+#define MS_LAN_RXQ_CTX_BASE_HIGH_M		NSE_M(0xFFFFFFF, 0)
+#define MS_LAN_RXQ_CTX_BASE_HIGH_S(v)		NSE_S((v), 0xFFFFFFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[2] */
+#define MS_LAN_RXQ_CTX_TS			BIT(30)
+#define MS_LAN_RXQ_CTX_CPUID_S(v)		NSE_S((v), 0xFF, 22)
+#define MS_LAN_RXQ_CTX_CPUID_G(v)		NSE_G((v), 0xFF, 22)
+#define MS_LAN_RXQ_CTX_DBUFF_SHIFT		NSE_LAN_RXQ_CTX_DBUFF_SHIFT
+#define MS_LAN_RXQ_CTX_DBUFF_S(v)		NSE_S((v), 0x7F, 10)
+#define MS_LAN_RXQ_CTX_DBUFF_G(v)		NSE_G((v), 0x7F, 10)
+#define MS_LAN_RXQ_CTX_MSIX_IDX_S(v)		NSE_S((v), 0x3FF, 0)
+#define MS_LAN_RXQ_CTX_MSIX_IDX_G(v)		NSE_G((v), 0x3FF, 0)
+/* @nse_lan_rxq_ctx_ms.data[3] */
+#define MS_LAN_RXQ_CTX_DROP_CTRL_G(v)		NSE_G((v), 0x3, 29)
+#define MS_LAN_RXQ_CTX_DROP_CTRL_ALLOW_DROP	NSE_S(0x0, 0x3, 29)
+#define MS_LAN_RXQ_CTX_DROP_CTRL_DROP_WAIT	NSE_S(0x1, 0x3, 29)
+#define MS_LAN_RXQ_CTX_PF_NUM_S(v)		NSE_S((v), 0x3, 27)
+#define MS_LAN_RXQ_CTX_PF_NUM_G(v)		NSE_G((v), 0x3, 27)
+#define MS_LAN_RXQ_CTX_LRXQTRESH_S(v)		NSE_S((v), 0x7, 23)
+#define MS_LAN_RXQ_CTX_LRXQTRESH_G(v)		NSE_G((v), 0x7, 23)
+#define MS_LAN_RXQ_CTX_TPHDATA			BIT(21)
+#define MS_LAN_RXQ_CTX_L2TAG_STRIP_EN		BIT(20)
+#define MS_LAN_RXQ_CTX_L2TSEL			BIT(19)
+#define MS_LAN_RXQ_CTX_DSIZE_G(v)		NSE_G((v), 0x1, 18)
+#define MS_LAN_RXQ_CTX_DSIZE_16B		NSE_S(0x0, 0x1, 18)
+#define MS_LAN_RXQ_CTX_DSIZE_32B		NSE_S(0x1, 0x1, 18)
+#define MS_LAN_RXQ_CTX_QLEN_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_RXQ_CTX_QLEN_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[4] */
+#define MS_LAN_RXQ_CTX_VSI_S(v)			NSE_S((v), 0x7, 10)
+#define MS_LAN_RXQ_CTX_VSI_G(v)			NSE_G((v), 0x7, 10)
+/* @nse_lan_rxq_ctx_ms.data[5]: not used in ms */
+/* @nse_lan_rxq_ctx_ms.data[6]: not used in ms */
+/* @nse_lan_rxq_ctx_ms.data[7] */
+#define MS_LAN_RXQ_CTX_HEAD_WRAP_CNT		BIT(31)
+#define MS_LAN_RXQ_CTX_HEAD_S(v)		NSE_S((v), 0x1FFF, 16)
+#define MS_LAN_RXQ_CTX_HEAD_G(v)		NSE_G((v), 0x1FFF, 16)
+#define MS_LAN_RXQ_CTX_TAIL_WRAP_CNT		BIT(15)
+#define MS_LAN_RXQ_CTX_TAIL_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_RXQ_CTX_TAIL_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[8] */
+#define MS_LAN_RXQ_CTX_PRE_USED_WRAP_CNT	BIT(29)
+#define MS_LAN_RXQ_CTX_PRE_USED_S(v)		NSE_S((v), 0x1FFF, 16)
+#define MS_LAN_RXQ_CTX_PRE_USED_G(v)		NSE_G((v), 0x1FFF, 16)
+#define MS_LAN_RXQ_CTX_FETCH_WRAP_CNT		BIT(13)
+#define MS_LAN_RXQ_CTX_FETCH_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_RXQ_CTX_FETCH_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[9] */
+#define MS_LAN_RXQ_CTX_QMRD_CNT_S(v)		NSE_S((v), 0xFF, 16)
+#define MS_LAN_RXQ_CTX_QMRD_CNT_G(v)		NSE_G((v), 0xFF, 16)
+#define MS_LAN_RXQ_CTX_REAL_CNT_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_RXQ_CTX_REAL_CNT_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_rxq_ctx_ms.data[10] */
+#define MS_LAN_RXQ_CTX_EST_CNT_S(v)		NSE_S((v), 0x3FFF, 0)
+#define MS_LAN_RXQ_CTX_EST_CNT_G(v)		NSE_G((v), 0x3FFF, 0)
+
+/*****************************************************************************
+ * LAN RXQ Context
+ *****************************************************************************/
+struct __rte_packed_begin nse_lan_rxq_ctx {
+	union {
+		u32 data[NSE_LAN_RXQ_CTX_LEN_IN_DWORD_MAX];
+		struct nse_lan_rxq_ctx_amber amber;
+		struct nse_lan_rxq_ctx_ms ms;
+	};
+
+	u32 ctx_data_len;
+} __rte_packed_end;
+
+/*****************************************************************************
+ * Tx Descriptor
+ *****************************************************************************/
+struct __rte_packed_begin nse_tx_desc {
+	__le64 buf_addr;
+	__le64 cmd_type_offset_bsz;
+} __rte_packed_end;
+
+/* @nse_tx_desc.cmd_type_offset_bsz */
+#define NSE_TXD_DD			BIT_ULL(0)
+
+/*****************************************************************************
+ * LAN TXQ Context
+ *****************************************************************************/
+struct __rte_packed_begin nse_lan_txq_ctx_amber {
+	u32 data[NSE_LAN_TXQ_CTX_LEN_IN_DWORD_AMBER];
+} __rte_packed_end;
+
+/* @nse_lan_txq_ctx_amber.data[0]: BASE_low
+ * BASE is in 16-byte units.
+ */
+#define AM_LAN_TXQ_BASE_SHIFT			4
+#define AM_LAN_TXQ_CTX_BASE_LOW_M		NSE_M(0xFFFFFFFF, 0)
+#define AM_LAN_TXQ_CTX_BASE_LOW_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+/* @nse_lan_txq_ctx_amber.data[1]:
+ * BASE_high, Port_id, Port_lock, Port_vld
+ */
+#define AM_LAN_TXQ_CTX_PORT_VLD			BIT(31)
+#define AM_LAN_TXQ_CTX_PORT_LOCK		BIT(30)
+#define AM_LAN_TXQ_CTX_PORT_ID_S(v)		NSE_S((v), 0x3, 28)
+#define AM_LAN_TXQ_CTX_PORT_ID_G(v)		NSE_G((v), 0x3, 28)
+#define AM_LAN_TXQ_CTX_BASE_HIGH_M		NSE_M(0xFFFFFFF, 0)
+#define AM_LAN_TXQ_CTX_BASE_HIGH_S(v)		NSE_S((v), 0xFFFFFFF, 0)
+/* @nse_lan_txq_ctx_amber.data[2]:
+ * TC, SRC_VSI, TSYN_ENA, CPUID, WB_mode, TPHRDdesc, TPHRDdata, TPHWRdesc
+ */
+#define AM_LAN_TXQ_CTX_TPHWRDESC		BIT(27)
+#define AM_LAN_TXQ_CTX_TPHRDDATA		BIT(26)
+#define AM_LAN_TXQ_CTX_TPHRDDESC		BIT(25)
+#define AM_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR	NSE_S(0x0, 0x1, 24)
+#define AM_LAN_TXQ_CTX_WB_MODE_CMPQ		NSE_S(0x1, 0x1, 24)
+#define AM_LAN_TXQ_CTX_WB_MODE_G(v)		NSE_G((v), 0x1, 24)
+#define AM_LAN_TXQ_CTX_CPUID_S(v)		NSE_S((v), 0xFF, 16)
+#define AM_LAN_TXQ_CTX_CPUID_G(v)		NSE_G((v), 0xFF, 16)
+#define AM_LAN_TXQ_CTX_TSYN_ENA			BIT(12)
+#define AM_LAN_TXQ_CTX_SRC_VSI_S(v)		NSE_S((v), 0xFF, 4)
+#define AM_LAN_TXQ_CTX_SRC_VSI_G(v)		NSE_G((v), 0xFF, 4)
+#define AM_LAN_TXQ_CTX_TC_S(v)			NSE_S((v), 0x7, 0)
+#define AM_LAN_TXQ_CTX_TC_G(v)			NSE_G((v), 0x7, 0)
+/* @nse_lan_txq_ctx_amber.data[3]: CMPQ_ID, Qnum_in_func */
+#define AM_LAN_TXQ_CTX_QNUM_IN_FUNC_S(v)	NSE_S((v), 0x3FF, 8)
+#define AM_LAN_TXQ_CTX_QNUM_IN_FUNC_G(v)	NSE_G((v), 0x3FF, 8)
+#define AM_LAN_TXQ_CTX_CMPQ_ID_S(v)		NSE_S((v), 0xFF, 0)
+#define AM_LAN_TXQ_CTX_CMPQ_ID_G(v)		NSE_G((v), 0xFF, 0)
+/* @nse_lan_txq_ctx_amber.data[4]:
+ * Queue length, TSO_enabled_queue, Queue_type, LL
+ */
+#define AM_LAN_TXQ_CTX_LL			BIT(18)
+#define AM_LAN_TXQ_CTX_QTYPE_NATIVE		NSE_S(0x0, 0x1, 17)
+#define AM_LAN_TXQ_CTX_QTYPE_VIRTIO		NSE_S(0x1, 0x1, 17)
+#define AM_LAN_TXQ_CTX_QTYPE_G(v)		NSE_G((v), 0x1, 17)
+#define AM_LAN_TXQ_CTX_TSO_ENA_QUEUE		BIT(16)
+#define AM_LAN_TXQ_CTX_QLEN_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_TXQ_CTX_QLEN_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_amber.data[5]:
+ * MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en, statistic_en,
+ * statistic_cnt_id
+ */
+#define AM_LAN_TXQ_CTX_STATS_CNT_ID_S(v)	NSE_S((v), 0xF, 18)
+#define AM_LAN_TXQ_CTX_STATS_CNT_ID_G(v)	NSE_G((v), 0xF, 18)
+#define AM_LAN_TXQ_CTX_STATS_EN			BIT(17)
+#define AM_LAN_TXQ_CTX_DESC_COALESCE_EN		BIT(16)
+#define AM_LAN_TXQ_CTX_LOCAL_DESC		BIT(14)
+#define AM_LAN_TXQ_CTX_CAUSE_EN			BIT(12)
+#define AM_LAN_TXQ_CTX_PF_ID_S(v)		NSE_S((v), 0x3, 10)
+#define AM_LAN_TXQ_CTX_PF_ID_G(v)		NSE_G((v), 0x3, 10)
+#define AM_LAN_TXQ_CTX_MSIX_IDX_S(v)		NSE_S((v), 0x3FF, 0)
+#define AM_LAN_TXQ_CTX_MSIX_IDX_G(v)		NSE_G((v), 0x3FF, 0)
+/* @nse_lan_txq_ctx_amber.data[8]:
+ * wptr, driver_wrap_cnt, wbptr, device_wrap_cnt
+ */
+#define AM_LAN_TXQ_CTX_DEV_WRAP_CNT		BIT(31)
+#define AM_LAN_TXQ_CTX_WBPTR_S(v)		NSE_S((v), 0x1FFF, 16)
+#define AM_LAN_TXQ_CTX_WBPTR_G(v)		NSE_G((v), 0x1FFF, 16)
+#define AM_LAN_TXQ_CTX_DRV_WRAP_CNT		BIT(15)
+#define AM_LAN_TXQ_CTX_WPTR_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_TXQ_CTX_WPTR_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_amber.data[9]: fptr, rptr */
+#define AM_LAN_TXQ_CTX_RPTR_S(v)		NSE_S((v), 0x1FFF, 16)
+#define AM_LAN_TXQ_CTX_RPTR_G(v)		NSE_G((v), 0x1FFF, 16)
+#define AM_LAN_TXQ_CTX_FPTR_S(v)		NSE_S((v), 0x1FFF, 0)
+#define AM_LAN_TXQ_CTX_FPTR_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_amber.data[10] */
+#define AM_LAN_TXQ_CTX_RCV_QUANTA_CNT_UNFL	BIT(31)
+#define AM_LAN_TXQ_CTX_RCV_QUANTA_BYTE_S(v)	NSE_S((v), 0x1FFFFF, 0)
+#define AM_LAN_TXQ_CTX_RCV_QUANTA_BYTE_G(v)	NSE_G((v), 0x1FFFFF, 0)
+/* @nse_lan_txq_ctx_amber.data[11] */
+#define AM_LAN_TXQ_CTX_ADJ_CNT_S(v)		NSE_S((v), 0x1FFFFF, 0)
+#define AM_LAN_TXQ_CTX_ADJ_CNT_G(v)		NSE_G((v), 0x1FFFFF, 0)
+/* @nse_lan_txq_ctx_amber.data[12] */
+#define AM_LAN_TXQ_CTX_ACC_QUANTA_CONSUME_DESC_CNT_S(v)	NSE_S((v), 0x3FFF, 16)
+#define AM_LAN_TXQ_CTX_ACC_QUANTA_CONSUME_DESC_CNT_G(v)	NSE_G((v), 0x3FFF, 16)
+#define AM_LAN_TXQ_CTX_ACC_QUANTA_CNT_S(v)	NSE_S((v), 0x7F, 8)
+#define AM_LAN_TXQ_CTX_ACC_QUANTA_CNT_G(v)	NSE_G((v), 0x7F, 8)
+#define AM_LAN_TXQ_CTX_PREDICT_DESC_NUM_S(v)	NSE_S((v), 0xFF, 0)
+#define AM_LAN_TXQ_CTX_PREDICT_DESC_NUM_G(v)	NSE_G((v), 0xFF, 0)
+/* @nse_lan_txq_ctx_amber.data[13] */
+#define AM_LAN_TXQ_CTX_SUM_DESC_BSIZE_S(v)	NSE_S((v), 0x3FFFF, 0)
+#define AM_LAN_TXQ_CTX_SUM_DESC_BSIZE_G(v)	NSE_G((v), 0x3FFFF, 0)
+/* @nse_lan_txq_ctx_amber.data[14] */
+#define AM_LAN_TXQ_CTX_PENDING_BYTE_S(v)	NSE_S((v), 0x3FFFF, 0)
+#define AM_LAN_TXQ_CTX_PENDING_BYTE_G(v)	NSE_G((v), 0x3FFFF, 0)
+
+struct __rte_packed_begin nse_lan_txq_ctx_ms {
+	u32 data[NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MS];
+} __rte_packed_end;
+
+/* @nse_lan_txq_ctx_ms.data[0]: BASE_low
+ * BASE is in 16-byte units.
+ */
+#define MS_LAN_TXQ_BASE_SHIFT			4
+#define MS_LAN_TXQ_CTX_BASE_LOW_M		NSE_M(0xFFFFFFFF, 0)
+#define MS_LAN_TXQ_CTX_BASE_LOW_S(v)		NSE_S((v), 0xFFFFFFFF, 0)
+/* @nse_lan_txq_ctx_ms.data[1]: BASE_high */
+#define MS_LAN_TXQ_CTX_BASE_HIGH_M		NSE_M(0xFFFFFFF, 0)
+#define MS_LAN_TXQ_CTX_BASE_HIGH_S(v)		NSE_S((v), 0xFFFFFFF, 0)
+#define MS_LAN_TXQ_CTX_BASE_HIGH_G(v)		NSE_G((v), 0xFFFFFFF, 0)
+/* @nse_lan_txq_ctx_ms.data[2]:
+ * TC, SRC_VSI, TSYN_ENA, CPUID, WB_mode, TPHRDdesc, TPHRDdata, TPHWRdesc
+ */
+#define MS_LAN_TXQ_CTX_TPHWRDESC		BIT(27)
+#define MS_LAN_TXQ_CTX_TPHRDDATA		BIT(26)
+#define MS_LAN_TXQ_CTX_TPHRDDESC		BIT(25)
+#define MS_LAN_TXQ_CTX_WB_MODE_DESCRIPTOR	NSE_S(0x0, 0x1, 24)
+#define MS_LAN_TXQ_CTX_WB_MODE_CMPQ		NSE_S(0x1, 0x1, 24)
+#define MS_LAN_TXQ_CTX_WB_MODE_G(v)		NSE_G((v), 0x1, 24)
+#define MS_LAN_TXQ_CTX_CPUID_S(v)		NSE_S((v), 0xFF, 16)
+#define MS_LAN_TXQ_CTX_CPUID_G(v)		NSE_G((v), 0xFF, 16)
+#define MS_LAN_TXQ_CTX_TSYN_ENA			BIT(12)
+#define MS_LAN_TXQ_CTX_SRC_VSI_S(v)		NSE_S((v), 0x7, 4)
+#define MS_LAN_TXQ_CTX_SRC_VSI_G(v)		NSE_G((v), 0x7, 4)
+#define MS_LAN_TXQ_CTX_TC_S(v)			NSE_S((v), 0x7, 0)
+#define MS_LAN_TXQ_CTX_TC_G(v)			NSE_G((v), 0x7, 0)
+/* @nse_lan_txq_ctx_ms.data[3]: CMPQ_ID, Qnum_in_func */
+#define MS_LAN_TXQ_CTX_QNUM_IN_FUNC_S(v)	NSE_S((v), 0x1F, 8)
+#define MS_LAN_TXQ_CTX_QNUM_IN_FUNC_G(v)	NSE_G((v), 0x1F, 8)
+#define MS_LAN_TXQ_CTX_CMPQ_ID_S(v)		NSE_S((v), 0xFF, 0)
+#define MS_LAN_TXQ_CTX_CMPQ_ID_G(v)		NSE_G((v), 0xFF, 0)
+
+/* @nse_lan_txq_ctx_ms.data[4]:
+ * Queue length, TSO_enabled_queue, Queue_type, LL
+ */
+#define MS_LAN_TXQ_CTX_LL			BIT(18)
+#define MS_LAN_TXQ_CTX_QTYPE_S(v)		NSE_S((v), 0x1, 17)
+#define MS_LAN_TXQ_CTX_QTYPE_G(v)		NSE_G((v), 0x1, 17)
+#define MS_LAN_TXQ_CTX_QTYPE_NATIVE		NSE_S(0x0, 0x1, 17)
+#define MS_LAN_TXQ_CTX_QTYPE_VIRTIO		NSE_S(0x1, 0x1, 17)
+#define MS_LAN_TXQ_CTX_TSO_ENA_QUEUE		BIT(16)
+#define MS_LAN_TXQ_CTX_QLEN_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_TXQ_CTX_QLEN_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_ms.data[5]:
+ * MSIx_idx, Cause_en, PF_NUM, Local_desc, desc_coalesce_en, statistic_en,
+ * statistic_cnt_id
+ */
+#define MS_LAN_TXQ_CTX_DESC_COALESCE_EN		BIT(16)
+#define MS_LAN_TXQ_CTX_CAUSE_EN			BIT(12)
+#define MS_LAN_TXQ_CTX_PF_ID_S(v)		NSE_S((v), 0x1, 10)
+#define MS_LAN_TXQ_CTX_PF_ID_G(v)		NSE_G((v), 0x1, 10)
+#define MS_LAN_TXQ_CTX_MSIX_IDX_S(v)		NSE_S((v), 0x3FF, 0)
+#define MS_LAN_TXQ_CTX_MSIX_IDX_G(v)		NSE_G((v), 0x3FF, 0)
+/* @nse_lan_txq_ctx_ms.data[8]:
+ * wptr, driver_wrap_cnt, wbptr, device_wrap_cnt
+ */
+#define MS_LAN_TXQ_CTX_DEV_WRAP_CNT		BIT(31)
+#define MS_LAN_TXQ_CTX_WBPTR_S(v)		NSE_S((v), 0x1FFF, 16)
+#define MS_LAN_TXQ_CTX_WBPTR_G(v)		NSE_G((v), 0x1FFF, 16)
+#define MS_LAN_TXQ_CTX_DRV_WRAP_CNT		BIT(15)
+#define MS_LAN_TXQ_CTX_WPTR_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_TXQ_CTX_WPTR_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_ms.data[9]: fptr, rptr */
+#define MS_LAN_TXQ_CTX_RPTR_S(v)		NSE_S((v), 0x1FFF, 16)
+#define MS_LAN_TXQ_CTX_RPTR_G(v)		NSE_G((v), 0x1FFF, 16)
+#define MS_LAN_TXQ_CTX_FPTR_S(v)		NSE_S((v), 0x1FFF, 0)
+#define MS_LAN_TXQ_CTX_FPTR_G(v)		NSE_G((v), 0x1FFF, 0)
+/* @nse_lan_txq_ctx_ms.data[10] */
+#define MS_LAN_TXQ_CTX_RCV_QUANTA_CNT_UNFL	BIT(31)
+#define MS_LAN_TXQ_CTX_RCV_QUANTA_BYTE_S(v)	NSE_S((v), 0x1FFFFF, 0)
+#define MS_LAN_TXQ_CTX_RCV_QUANTA_BYTE_G(v)	NSE_G((v), 0x1FFFFF, 0)
+
+struct __rte_packed_begin nse_lan_txq_ctx {
+	union {
+		u32 data[NSE_LAN_TXQ_CTX_LEN_IN_DWORD_MAX];
+		struct nse_lan_txq_ctx_amber amber;
+		struct nse_lan_txq_ctx_ms ms;
+	};
+	u32 ctx_data_len;
+} __rte_packed_end;
+
+/*****************************************************************************
+ * Tx CompletionQ Descriptor
+ *****************************************************************************/
+struct __rte_packed_begin nse_lan_txcq_desc {
+	__le32 data;
+} __rte_packed_end;
+
+/*****************************************************************************
+ * LAN TXCQ Context
+ *****************************************************************************/
+struct __rte_packed_begin nse_lan_txcq_ctx {
+	u32 data[NSE_LAN_TXCQ_CTX_LEN_IN_DWORD];
+} __rte_packed_end;
+
+/* @nse_lan_txcq_ctx.data[0]: BASE_low
+ * BASE is in 128-byte unit, unlike RXQ/TXQ which are 16-byte unit
+ */
+#define LAN_TXCQ_BASE_SHIFT			7
+#define LAN_TXCQ_CTX_BASE_LOW_M			NSE_M(0xFFFFFFFF, 0)
+#define LAN_TXCQ_CTX_BASE_LOW(v)		NSE_S((v), 0xFFFFFFFFU, 0)
+
+/* @nse_lan_txcq_ctx.data[1]: BASE_high */
+#define LAN_TXCQ_CTX_BASE_HIGH_M		NSE_M(0x1FFFFFF, 0)
+#define LAN_TXCQ_CTX_BASE_HIGH(v)		NSE_S((v), 0x1FFFFFFU, 0)
+
+/* @nse_lan_txcq_ctx.data[2]: Queue length
+ * CQ length is in 16 desc unit, unlike RXQ/TXQ which are 1 desc unit
+ */
+#define LAN_TXCQ_QLEN_SHIFT			4
+#define LAN_TXCQ_QLEN_MULTIPLE			16
+#define LAN_TXCQ_CTX_QLEN_M			NSE_M(0x3FFFF, 0)
+#define LAN_TXCQ_CTX_QLEN(v)			NSE_S((v), 0x3FFFFU, 0)
+
+/* @nse_lan_txcq_ctx.data[3]:
+ * src_vsi, desc_coalesce_en, cause_en, msix_idx, tphwr_desc, cpuid
+ */
+#define LAN_TXCQ_CTX_SRC_VSI_S(v)		NSE_S((v), 0xFFU, 24)
+#define LAN_TXCQ_CTX_SRC_VSI_G(v)		NSE_G((v), 0xFFU, 24)
+#define LAN_TXCQ_CTX_DESC_COALESCE_EN		BIT(23)
+#define LAN_TXCQ_CTX_CAUSE_EN			BIT(22)
+#define LAN_TXCQ_CTX_MSIX_IDX_S(v)		NSE_S((v), 0x3FFU, 12)
+#define LAN_TXCQ_CTX_MSIX_IDX_G(v)		NSE_G((v), 0x3FFU, 12)
+/* RSV: 3b */
+#define LAN_TXCQ_CTX_TPHWRDESC			BIT(8)
+#define LAN_TXCQ_CTX_CPUID_M			NSE_M(0xFF, 0)
+#define LAN_TXCQ_CTX_CPUID(v)			NSE_S((v), 0xFFU, 0)
+
+/* @nse_lan_txcq_ctx.data[4]: cq_wptr, generation */
+#define LAN_TXCQ_CTX_WPTR_S(v)			NSE_S((v), 0x3FFFFFU, 1)
+#define LAN_TXCQ_CTX_WPTR_G(v)			NSE_G((v), 0x3FFFFFU, 1)
+#define LAN_TXCQ_CTX_GENERATION			BIT(0)
+
+struct nse_ring;
+
+int nse_disable_lan_rxq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_enable_lan_rxq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_disable_lan_txq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_enable_lan_txq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_disable_lan_txcq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_enable_lan_txcq(struct nse_ring *ring, u16 abs_id, u16 irqll_msix);
+int nse_setup_lan_rxq_ctx(struct nse_ring *ring);
+int nse_setup_lan_txq_ctx(struct nse_ring *ring);
+int nse_setup_lan_txcq_ctx(struct nse_ring *ring);
+
+#endif /* _NSE_LAN_TX_RX_H_ */
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 3c4f17b82b..50b8d43780 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -1245,6 +1245,68 @@ static int nse_rss_set_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size)
 	return 0;
 }
 
+static void nse_rss_fill_lut_default(u16 *lut, u16 rss_table_size, u16 rss_size)
+{
+	u16 i;
+
+	for (i = 0; i < rss_table_size; i++) {
+		if (rss_size)
+			lut[i] = i % rss_size;
+		else
+			lut[i] = 0;
+	}
+}
+
+int nse_rss_update_lut_with_enabled_rx_rings(struct nse_vsi *vsi)
+{
+	u16 first_active_qid = 0, qid, i;
+	struct nse_ring *ring;
+	u16 *lut = NULL;
+	int err;
+
+	lut = rte_zmalloc(NULL, sizeof(u16) * vsi->rss_lut_size_aligned, 0);
+	if (!lut)
+		return -ENOMEM;
+
+	if (vsi->rss_lut)
+		memcpy(lut, vsi->rss_lut,
+		       sizeof(u16) * vsi->rss_lut_size_aligned);
+	else
+		nse_rss_fill_lut_default(lut, vsi->rss_lut_size_aligned,
+					 vsi->num_rxq);
+
+	for (qid = 0; qid < vsi->alloc_rxq; qid++) {
+		ring = vsi->rx_rings[qid];
+		if (!ring)
+			continue;
+
+		if (ring->enabled) {
+			first_active_qid = qid;
+			break;
+		}
+	}
+
+	for (i = 0; i < vsi->rss_lut_size_aligned; i++) {
+		qid = lut[i];
+
+		if (qid >= vsi->alloc_rxq) {
+			lut[i] = first_active_qid;
+		} else {
+			ring = vsi->rx_rings[qid];
+			if (!ring || !ring->enabled)
+				lut[i] = first_active_qid;
+		}
+	}
+
+	err = nse_rss_set_lut(vsi, lut, vsi->rss_lut_size_aligned);
+
+	if (!err && vsi->rss_lut)
+		memcpy(vsi->rss_lut, lut, sizeof(u16) * vsi->rss_lut_size_aligned);
+
+	rte_free(lut);
+	return 0;
+}
+
 static int nse_vsi_rss_cfg_dflt(struct nse_vsi *vsi, bool init)
 {
 	struct nse_hw *hw = vsi->hw;
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index a7916d0f26..1d6d629f7e 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -77,6 +77,7 @@ int nse_init_rss_scheme(struct nse_pf *pf);
 void nse_clear_rss_scheme(struct nse_pf *pf);
 int nse_init_interrupt_scheme(struct nse_pf *pf);
 void nse_clear_interrupt_scheme(struct nse_pf *pf);
+int nse_rss_update_lut_with_enabled_rx_rings(struct nse_vsi *vsi);
 int nse_init_rss_for_main_vsi(struct nse_pf *pf);
 bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle);
 u16 nse_get_hw_vsi_num(struct nse_hw *hw, u16 vsi_handle);
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 2acf87ffa1..39e70a8058 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -26,6 +26,7 @@ typedef int64_t         s64;
 #ifndef __le16
 #define __le16  u16
 #define __le32  u32
+#define __le64  u64
 #endif
 #ifndef __be16
 #define __be16  u16
@@ -34,6 +35,7 @@ typedef int64_t         s64;
 
 #define cpu_to_le16(o) rte_cpu_to_le_16(o)
 #define cpu_to_le32(s) rte_cpu_to_le_32(s)
+#define cpu_to_le64(o) rte_cpu_to_le_64(o)
 #define cpu_to_be64(h) rte_cpu_to_be_64(h)
 #define le16_to_cpu(a) rte_le_to_cpu_16(a)
 #define le32_to_cpu(c) rte_le_to_cpu_32(c)
diff --git a/drivers/net/nse/nse_rxtx.c b/drivers/net/nse/nse_rxtx.c
new file mode 100644
index 0000000000..a2c6ac77a5
--- /dev/null
+++ b/drivers/net/nse/nse_rxtx.c
@@ -0,0 +1,1491 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <ethdev_driver.h>
+#include <rte_mbuf.h>
+#include <rte_mbuf_ptype.h>
+
+#include "nse_type.h"
+#include "nse_ethdev.h"
+#include "nse_rxtx.h"
+#include "nse_common.h"
+#include "nse_lib.h"
+#include "nse_sched.h"
+#include "nse_logs.h"
+#include "nse_hw_reg.h"
+
+static int
+nse_vsi_cfg_rx_ring(struct nse_ring *ring)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	int err = 0;
+
+	err = nse_setup_lan_rxq_ctx(ring);
+	if (err) {
+		nse_err(hw,
+			"[%s] FAIL: setup_rx_ctx(), VSI(abs_id=%d, rel_id=%d) TXQ(idx=%d)",
+			__func__, vsi->vsi_abs_num, vsi->vsi_rel_num, ring->q_index);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_vsi_stop_rx_ring(struct nse_ring *ring, bool rdm_stopped)
+{
+	u16 rxq_abs_id = ring->pf->lan_rxq_space_start + ring->reg_idx;
+	struct nse_vsi *vsi = ring->vsi;
+	int status;
+
+	if (rdm_stopped || !ring->enabled)
+		goto skip_aq_cmd;
+
+	status = nse_disable_lan_rxq(ring, rxq_abs_id,
+				     ring->already_in_irqll ? ring->irqll_msix :
+				    NSE_IRQLL_INVALD_MSIX);
+	if (status) {
+		nse_err_s(vsi->hw, status, "[%s] FAIL: disable_lan_rxq(), "
+			  "vsi (rel_id=%d, abs_id=%d), rxq (idx=%d, abs_id=%d)",
+			  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+			  ring->q_index, rxq_abs_id);
+		return -EIO;
+	}
+
+skip_aq_cmd:
+	ring->already_in_irqll = false;
+	ring->enabled = false;
+
+	return 0;
+}
+
+static int
+nse_vsi_start_rx_ring(struct nse_ring *ring)
+{
+	u16 rxq_abs_id = ring->pf->lan_rxq_space_start + ring->reg_idx;
+	struct nse_vsi *vsi = ring->vsi;
+	int status;
+
+	status = nse_enable_lan_rxq(ring, rxq_abs_id, ring->irqll_msix);
+	if (status) {
+		nse_err_s(vsi->hw, status, "[%s] FAIL: enable_lan_rxq(), "
+			  "vsi (rel_id=%d, abs_id=%d), rxq (idx=%d, abs_id=%d)",
+			  __func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+			  ring->q_index, rxq_abs_id);
+		return -EIO;
+	}
+
+	if (ring->need_irqll)
+		ring->already_in_irqll = true;
+	else
+		ring->already_in_irqll = false;
+
+	ring->enabled = true;
+
+	return 0;
+}
+
+static struct nse_ring *
+nse_vsi_get_txcq_ring_by_idx(struct nse_vsi *vsi, u16 q_idx)
+{
+	struct nse_hw *hw = vsi->hw;
+
+	if (q_idx >= vsi->alloc_txcq) {
+		nse_err(hw, "[%s] BAD: txcq_ring index(%d) is out of range(%d)",
+			__func__, q_idx, vsi->alloc_txcq);
+		return NULL;
+	}
+	if (!vsi->txcq_rings || !vsi->txcq_rings[q_idx]) {
+		nse_err(hw, "[%s] BAD: txcq_ring is not allocated", __func__);
+		return NULL;
+	}
+
+	return vsi->txcq_rings[q_idx];
+}
+
+static int
+nse_vsi_cfg_txcq_ring(struct nse_vsi *vsi, struct nse_ring *txcq_ring)
+{
+	int ret;
+
+	if (!txcq_ring->dma) {
+		nse_err(vsi->hw, "[%s] BAD: txcq_ring->dma not set, "
+			"VSI(abs_id=%d, rel_id=%d) LAN-TXCQ(idx=%d, abs_id=%d)",
+			__func__, vsi->vsi_abs_num, vsi->vsi_rel_num,
+			txcq_ring->q_index, txcq_ring->abs_id);
+		return -EINVAL;
+	}
+
+	ret = nse_setup_lan_txcq_ctx(txcq_ring);
+	if (ret) {
+		nse_err(vsi->hw, "[%s] FAIL: setup_lan_txcq_ctx(), "
+			"VSI(abs_id=%d, rel_id=%d) LAN-TXCQ(idx=%d, abs_id=%d)",
+			__func__, vsi->vsi_abs_num, vsi->vsi_rel_num,
+			txcq_ring->q_index, txcq_ring->abs_id);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_vsi_cfg_txcq_ring_by_idx(struct nse_vsi *vsi, u16 q_idx)
+{
+	struct nse_ring *ring;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	ring = nse_vsi_get_txcq_ring_by_idx(vsi, q_idx);
+	if (!ring)
+		return -EINVAL;
+
+	return nse_vsi_cfg_txcq_ring(vsi, ring);
+}
+
+static int
+nse_vsi_stop_txcq_ring(struct nse_vsi *vsi, struct nse_ring *ring, bool tdm_stopped)
+{
+	int ret = 0;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	if (tdm_stopped || !ring->enabled)
+		goto skip_aq_cmd;
+
+	ret = nse_disable_lan_txcq(ring, ring->abs_id,
+				   ring->already_in_irqll ? ring->irqll_msix :
+				    NSE_IRQLL_INVALD_MSIX);
+	if (ret) {
+		nse_err(vsi->hw,
+			"[%s] FAIL: disable_lan_txcq(), "
+			"vsi (rel_id=%d, abs_id=%d), txcq(idx=%d, abs_id=%d)",
+			__func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+			ring->q_index, ring->abs_id);
+		return -EIO;
+	}
+
+skip_aq_cmd:
+	ring->already_in_irqll = false;
+	ring->enabled = false;
+
+	return 0;
+}
+
+static int
+nse_vsi_stop_txcq_ring_by_idx(struct nse_vsi *vsi, u16 q_idx, bool tdm_stopped)
+{
+	struct nse_ring *ring;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	ring = nse_vsi_get_txcq_ring_by_idx(vsi, q_idx);
+	if (!ring)
+		return -EINVAL;
+
+	return nse_vsi_stop_txcq_ring(vsi, ring, tdm_stopped);
+}
+
+static int
+nse_vsi_start_txcq_ring(struct nse_vsi *vsi, struct nse_ring *ring)
+{
+	int ret = 0;
+
+	ret = nse_enable_lan_txcq(ring, ring->abs_id, ring->irqll_msix);
+	if (ret) {
+		nse_err(vsi->hw, "[%s] FAIL: enable_lan_txcq(), "
+			"vsi (rel_id=%d, abs_id=%d), rxq (idx=%d, abs_id=%d)",
+			__func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+			ring->q_index, ring->abs_id);
+		return -EIO;
+	}
+
+	if (ring->need_irqll)
+		ring->already_in_irqll = true;
+	else
+		ring->already_in_irqll = false;
+
+	ring->enabled = true;
+
+	return 0;
+}
+
+static int
+nse_vsi_start_txcq_ring_by_idx(struct nse_vsi *vsi, u16 q_idx)
+{
+	struct nse_ring *ring;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	ring = nse_vsi_get_txcq_ring_by_idx(vsi, q_idx);
+	if (!ring)
+		return -EINVAL;
+
+	return nse_vsi_start_txcq_ring(vsi, ring);
+}
+
+static int
+nse_vsi_cfg_tx_ring(struct nse_ring *ring)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	u32 leaf_node_tnid;
+	int status;
+
+	/* write TXQ context*/
+	status = nse_setup_lan_txq_ctx(ring);
+	if (status) {
+		nse_err(hw,
+			"[%s] FAIL: setup_tx_ctx(): VSI(abs_id=%d, rel_id=%d) TXQ(idx=%d)",
+			__func__, vsi->vsi_abs_num, vsi->vsi_rel_num,
+			ring->q_index);
+		return -EIO;
+	}
+
+	status = nse_ena_vsi_tx_ring(ring, vsi->idx, 0, &leaf_node_tnid);
+	if (status) {
+		nse_err_s(hw, status,
+			  "[%s] FAIL: ena_vsi_tx_ring(txq rel_id=%d, abs_id=%d)",
+			  __func__, ring->reg_idx, ring->abs_id);
+		return -ENODEV;
+	}
+
+	/* Add Tx Queue TEID into the VSI Tx ring from the
+	 * response. This will complete configuring and
+	 * enabling the queue.
+	 */
+	ring->txq_tnid = leaf_node_tnid;
+
+	return 0;
+}
+
+static int
+nse_vsi_stop_tx_ring(struct nse_ring *ring, struct nse_tx_ring_meta *txr_meta,
+		     bool tdm_stopped)
+{
+	struct nse_vsi *vsi = ring->vsi;
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	/* if request disable Q, and we are in reset_recovery.
+	 * Then we know Q is already disabled by underlying-FW-cleanup,
+	 * so no need to send adminq-cmd.
+	 * Besides, underlying-FW-cleanup might already disable adminq,
+	 * aq-cmd would definitely fail.
+	 */
+	if (!tdm_stopped && ring->enabled)
+		nse_disable_lan_txq(ring, txr_meta->q_abs_id,
+				    ring->already_in_irqll ? ring->irqll_msix :
+				    NSE_IRQLL_INVALD_MSIX);
+
+	ring->already_in_irqll = false;
+	ring->enabled = false;
+
+	/* destroy LEAF-node */
+	status = nse_dis_vsi_tx_ring(ring, txr_meta->vsi_idx,
+				     txr_meta->tc, txr_meta->q_handle,
+				     txr_meta->q_tnid);
+
+	ring->txq_tnid = NSE_SCHED_INVAL_TNID;
+
+	if (status == NSE_ERR_HIGH_RST_ON) {
+		nse_info(hw,
+			 "[%s] txq_abs_id=%d, High_Reset in progress. "
+			 "LAN Tx queues already disabled",
+			 __func__, txr_meta->q_abs_id);
+	} else if (status == NSE_ERR_DOES_NOT_EXIST) {
+		nse_info(hw,
+			 "[%s] txq_abs_id=%d, LAN Tx queues do not exist, nothing to disable",
+			 __func__, txr_meta->q_abs_id);
+	} else if (status) {
+		nse_err_s(hw, status,
+			  "[%s] txq_abs_id=%d, Failed to disable LAN Tx queues",
+			  __func__, txr_meta->q_abs_id);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int
+nse_vsi_start_tx_ring(struct nse_ring *ring)
+{
+	u16 txq_abs_id = ring->pf->lan_txq_space_start + ring->reg_idx;
+	struct nse_vsi *vsi = ring->vsi;
+	int ret = 0;
+
+	ret = nse_enable_lan_txq(ring, txq_abs_id, ring->irqll_msix);
+	if (ret) {
+		nse_err(vsi->hw, "[%s] FAIL: enable_lan_txq(), "
+			"vsi (rel_id=%d, abs_id=%d), txq (idx=%d, abs_id=%d)",
+			__func__, vsi->vsi_rel_num, vsi->vsi_abs_num,
+			ring->q_index, txq_abs_id);
+		return -EIO;
+	}
+
+	if (ring->need_irqll)
+		ring->already_in_irqll = true;
+	else
+		ring->already_in_irqll = false;
+
+	ring->enabled = true;
+
+	return 0;
+}
+
+static int
+nse_cfg_rx_queue_for_pf_main_vsi(struct nse_rx_queue *rxq)
+{
+	struct rte_eth_dev_data *dev_data = rxq->vsi->pf->dev_data;
+	struct nse_ring *mng_ring = rxq->mng_rx_ring;
+	u32 frame_size;
+	u16 buf_size;
+	int err;
+
+	if (rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) {
+		if (dev_data->scattered_rx ||
+		    rte_pktmbuf_data_room_size(rxq->mp) <
+		    NSE_RX_HDR_BUF_SIZE + RTE_PKTMBUF_HEADROOM) {
+			PMD_DRV_LOG(ERR, "Buffer split requires a full header buffer without scatter");
+			return -EINVAL;
+		}
+		buf_size = rte_pktmbuf_data_room_size(rxq->rxseg[1].mp);
+	} else {
+		buf_size = rte_pktmbuf_data_room_size(rxq->mp);
+	}
+	buf_size -= RTE_PKTMBUF_HEADROOM;
+	rxq->rx_buf_len = RTE_ALIGN_FLOOR(buf_size,
+					  BIT(NSE_LAN_RXQ_CTX_DBUFF_SHIFT));
+	rxq->rx_buf_len = RTE_MIN(rxq->rx_buf_len, NSE_RX_MAX_DATA_BUF_SIZE);
+
+	frame_size = dev_data->mtu + NSE_ETH_OVERHEAD;
+	if ((rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) &&
+	    frame_size > rxq->rx_buf_len) {
+		PMD_DRV_LOG(ERR, "Split payload buffer is too small for the maximum frame");
+		return -EINVAL;
+	}
+	if (frame_size > (u32)NSE_SUPPORT_CHAIN_NUM * rxq->rx_buf_len) {
+		PMD_DRV_LOG(ERR, "Maximum frame exceeds the Rx buffer chain capacity");
+		return -EINVAL;
+	}
+	rxq->max_pkt_len = frame_size;
+
+	if (rxq->max_pkt_len <= RTE_ETHER_MIN_LEN ||
+	    rxq->max_pkt_len > NSE_FRAME_SIZE_MAX) {
+		PMD_DRV_LOG(ERR,
+			    "maximum packet length must be larger than %u and smaller than %u",
+			    RTE_ETHER_MIN_LEN, NSE_FRAME_SIZE_MAX);
+		return -EINVAL;
+	}
+
+	mng_ring->rx_buf_len = rxq->rx_buf_len;
+	mng_ring->max_pkt_len = rxq->max_pkt_len;
+
+	if ((rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) &&
+	    rxq->rxseg[0].proto_hdr != RTE_PTYPE_UNKNOWN)
+		mng_ring->rxseg_split_proto_hdr = rxq->rxseg[0].proto_hdr;
+
+	err = nse_vsi_cfg_rx_ring(mng_ring);
+	if (err)
+		return err;
+
+	rxq->rx_hdr_len = mng_ring->rx_hdr_len;
+
+	/* Check if scattered RX needs to be used. */
+	if ((rxq->offloads & RTE_ETH_RX_OFFLOAD_SCATTER) ||
+	    frame_size > rxq->rx_buf_len)
+		dev_data->scattered_rx = 1;
+
+	rxq->qrx_tail = mng_ring->tail;
+
+	/* Init the Rx tail register*/
+	writel(0, rxq->qrx_tail);
+
+	return 0;
+}
+
+static int
+nse_check_rx_burst_bulk_alloc_preconditions(struct nse_rx_queue *rxq)
+{
+	int ret = 0;
+
+	if (!(rxq->rx_free_thresh >= NSE_RX_MAX_BURST)) {
+		PMD_INIT_LOG(DEBUG, "Rx Burst Bulk Alloc Preconditions: "
+			     "rxq->rx_free_thresh=%u, NSE_RX_MAX_BURST=%u",
+			     rxq->rx_free_thresh, NSE_RX_MAX_BURST);
+		ret = -EINVAL;
+	} else if (!(rxq->rx_free_thresh < rxq->nb_rx_desc)) {
+		PMD_INIT_LOG(DEBUG, "Rx Burst Bulk Alloc Preconditions: "
+			     "rxq->rx_free_thresh=%u, rxq->nb_rx_desc=%u",
+			     rxq->rx_free_thresh, rxq->nb_rx_desc);
+		ret = -EINVAL;
+	} else if (rxq->nb_rx_desc % rxq->rx_free_thresh != 0) {
+		PMD_INIT_LOG(DEBUG, "Rx Burst Bulk Alloc Preconditions: "
+			     "rxq->nb_rx_desc=%u, rxq->rx_free_thresh=%u",
+			     rxq->nb_rx_desc, rxq->rx_free_thresh);
+		ret = -EINVAL;
+	}
+
+	return ret;
+}
+
+static void
+nse_set_tx_function_flag(struct rte_eth_dev *dev, struct nse_tx_queue *txq)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_pf *pf = &ad->pf;
+	struct nse_hw *hw = &ad->hw;
+
+	/* Use a simple Tx queue if possible (only fast free is allowed) */
+	ad->tx_simple_allowed =
+		(txq->offloads == (txq->offloads &
+				   RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE) &&
+		 txq->tx_rs_thresh >= NSE_TX_MAX_BURST);
+
+	if (pf->sw_conf.lan_tx_use_cq)
+		ad->tx_simple_allowed = false;
+
+	if (hw->devargs.loopback_mode == NSE_LOOPBACK_MODE_SWITCH)
+		ad->tx_simple_allowed = false;
+
+	if (ad->tx_simple_allowed)
+		PMD_INIT_LOG(INFO,
+			     "Simple Tx can be enabled on Tx queue %u.",
+			     txq->queue_id);
+	else
+		PMD_INIT_LOG(INFO,
+			     "Simple Tx can NOT be enabled on Tx queue %u.",
+			     txq->queue_id);
+}
+
+static void
+nse_fill_tx_ring_meta(struct nse_vsi *vsi, struct nse_ring *ring,
+		      struct nse_tx_ring_meta *txr_meta)
+{
+	txr_meta->q_abs_id = ring->abs_id;
+	txr_meta->q_tnid = ring->txq_tnid;
+	txr_meta->q_handle = ring->q_handle;
+	txr_meta->vsi_idx = vsi->idx;
+	txr_meta->tc = 0;
+}
+
+static int
+nse_alloc_rx_queue_mbufs(struct nse_rx_queue *rxq)
+{
+	struct nse_rx_entry *rxe = rxq->sw_ring;
+	u64 dma_addr;
+	u16 i;
+
+	for (i = 0; i < rxq->nb_rx_desc; i++) {
+		volatile union nse_rx_desc *rxd = &rxq->rx_ring[i];
+		struct rte_mbuf *mbuf = rte_mbuf_raw_alloc(rxq->mp);
+
+		if (unlikely(!mbuf)) {
+			PMD_DRV_LOG(ERR, "Failed to allocate mbuf for RX");
+			return -ENOMEM;
+		}
+
+		mbuf->data_off = RTE_PKTMBUF_HEADROOM;
+		mbuf->nb_segs = 1;
+		mbuf->port = rxq->port_id;
+
+		dma_addr = cpu_to_le64(rte_mbuf_data_iova_default(mbuf));
+
+		if (!(rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+			rte_mbuf_refcnt_set(mbuf, 1);
+			mbuf->next = NULL;
+			rxd->read.hdr_addr = 0;
+			rxd->read.pkt_addr = dma_addr;
+		} else {
+			struct rte_mbuf *mbuf_pay;
+
+			mbuf_pay = rte_mbuf_raw_alloc(rxq->rxseg[1].mp);
+			if (unlikely(!mbuf_pay)) {
+				PMD_DRV_LOG(ERR, "Failed to allocate payload mbuf for RX");
+				rte_pktmbuf_free(mbuf);
+				return -ENOMEM;
+			}
+
+			mbuf_pay->next = NULL;
+			mbuf_pay->data_off = RTE_PKTMBUF_HEADROOM;
+			mbuf_pay->nb_segs = 1;
+			mbuf_pay->port = rxq->port_id;
+			mbuf->next = mbuf_pay;
+
+			rxd->read.hdr_addr = dma_addr;
+			/* The LS bit should be set to zero regardless of
+			 * buffer split enablement.
+			 */
+			rxd->read.pkt_addr = cpu_to_le64(rte_mbuf_data_iova_default(mbuf_pay));
+		}
+
+		rxe[i].mbuf = mbuf;
+	}
+
+	return 0;
+}
+
+static void
+nse_rx_queue_release_mbufs(struct nse_rx_queue *rxq)
+{
+	u16 i;
+
+	if (!rxq || !rxq->sw_ring) {
+		PMD_DRV_LOG(DEBUG, "Pointer to sw_ring is NULL");
+		return;
+	}
+
+	for (i = 0; i < rxq->nb_rx_desc; i++) {
+		if (rxq->sw_ring[i].mbuf) {
+			rte_pktmbuf_free(rxq->sw_ring[i].mbuf);
+			rxq->sw_ring[i].mbuf = NULL;
+		}
+	}
+
+	if (rxq->pkt_first_seg) {
+		rte_pktmbuf_free(rxq->pkt_first_seg);
+		rxq->pkt_first_seg = NULL;
+		rxq->pkt_last_seg = NULL;
+	}
+
+	if (rxq->rx_nb_avail == 0)
+		return;
+
+	for (i = 0; i < rxq->rx_nb_avail; i++)
+		rte_pktmbuf_free(rxq->rx_stage[rxq->rx_next_avail + i]);
+
+	rxq->rx_nb_avail = 0;
+}
+
+static void
+nse_tx_queue_release_mbufs(struct nse_tx_queue *txq)
+{
+	u16 i;
+
+	if (!txq || !txq->sw_ring) {
+		PMD_DRV_LOG(DEBUG, "Pointer to txq or sw_ring is NULL");
+		return;
+	}
+
+	for (i = 0; i < txq->nb_tx_desc; i++) {
+		if (txq->sw_ring[i].mbuf) {
+			rte_pktmbuf_free_seg(txq->sw_ring[i].mbuf);
+			txq->sw_ring[i].mbuf = NULL;
+		}
+	}
+}
+
+static void
+nse_reset_rx_queue(struct nse_rx_queue *rxq)
+{
+	u16 len;
+	u32 i;
+
+	if (!rxq) {
+		PMD_DRV_LOG(DEBUG, "Pointer to rxq is NULL");
+		return;
+	}
+
+	len = rxq->nb_rx_desc + NSE_RX_MAX_BURST;
+
+	for (i = 0; i < len * sizeof(union nse_rx_desc); i++)
+		((volatile char *)rxq->rx_ring)[i] = 0;
+
+	memset(&rxq->fake_mbuf, 0x0, sizeof(rxq->fake_mbuf));
+	for (i = 0; i < NSE_RX_MAX_BURST; ++i)
+		rxq->sw_ring[rxq->nb_rx_desc + i].mbuf = &rxq->fake_mbuf;
+
+	rxq->rx_nb_avail = 0;
+	rxq->rx_next_avail = 0;
+	rxq->rx_free_trigger = (uint16_t)(rxq->rx_free_thresh - 1);
+
+	rxq->rx_tail = 0;
+	rxq->nb_rx_hold = 0;
+	rxq->pkt_first_seg = NULL;
+	rxq->pkt_last_seg = NULL;
+}
+
+static void
+nse_reset_txcq(struct nse_vsi *vsi, u16 q_idx)
+{
+	struct nse_txcq_queue *cq = NULL;
+
+	if (!vsi || !vsi->sw_conf.lan_tx_use_cq ||
+	    !vsi->txcq_rings || !vsi->txcq_rings[q_idx])
+		return;
+
+	cq = (struct nse_txcq_queue *)vsi->txcq_rings[q_idx]->txcq;
+	if (!cq)
+		return;
+
+	cq->next_to_clean = 0;
+	cq->generation = 1;
+	if (cq->desc)
+		memset((void *)(uintptr_t)cq->desc, 0xFF, cq->size);
+}
+
+static void
+nse_reset_tx_queue(struct nse_tx_queue *txq)
+{
+	struct nse_tx_entry *txe;
+	size_t i, size;
+	u16 prev;
+
+	if (!txq) {
+		PMD_DRV_LOG(DEBUG, "Pointer to txq is NULL");
+		return;
+	}
+
+	txe = txq->sw_ring;
+	size = sizeof(struct nse_tx_desc) * txq->nb_tx_desc;
+	for (i = 0; i < size; i++)
+		((volatile char *)txq->tx_ring)[i] = 0;
+
+	prev = txq->nb_tx_desc - 1;
+	for (i = 0; i < txq->nb_tx_desc; i++) {
+		volatile struct nse_tx_desc *txd = &txq->tx_ring[i];
+
+		txd->cmd_type_offset_bsz = cpu_to_le64(NSE_TXD_DD);
+		txe[i].mbuf =  NULL;
+		txe[i].last_id = i;
+		txe[prev].next_id = i;
+		prev = i;
+	}
+
+	txq->tx_next_dd = txq->tx_rs_thresh - 1;
+	txq->tx_next_rs = txq->tx_rs_thresh - 1;
+
+	txq->tx_tail = 0;
+	txq->nb_tx_used = 0;
+
+	txq->last_desc_cleaned = txq->nb_tx_desc - 1;
+	txq->nb_tx_free = txq->nb_tx_desc - 1;
+
+	nse_reset_txcq(txq->vsi, txq->queue_id);
+}
+
+int
+nse_rx_queue_stop(struct rte_eth_dev *dev, uint16_t rx_queue_id)
+{
+	struct nse_ring *mng_ring;
+	struct nse_rx_queue *rxq;
+	int ret;
+
+	PMD_INIT_FUNC_TRACE();
+
+	if (rx_queue_id < dev->data->nb_rx_queues) {
+		rxq = dev->data->rx_queues[rx_queue_id];
+
+		if (!rxq)
+			return 0;
+
+		mng_ring = rxq->mng_rx_ring;
+		if (!mng_ring)
+			return 0;
+
+		ret = nse_vsi_stop_rx_ring(mng_ring, false);
+		if (ret)
+			return ret;
+
+		rxq->rel_mbufs(rxq);
+		nse_reset_rx_queue(rxq);
+		dev->data->rx_queue_state[rx_queue_id] = RTE_ETH_QUEUE_STATE_STOPPED;
+	}
+
+	return 0;
+}
+
+int
+nse_rx_queue_start(struct rte_eth_dev *dev, uint16_t rx_queue_id)
+{
+	struct nse_rx_queue *rxq;
+	int err;
+
+	PMD_INIT_FUNC_TRACE();
+
+	if (rx_queue_id >= dev->data->nb_rx_queues) {
+		PMD_DRV_LOG(ERR, "RX queue %u is out of range %u",
+			    rx_queue_id, dev->data->nb_rx_queues);
+		return -EINVAL;
+	}
+
+	rxq = dev->data->rx_queues[rx_queue_id];
+	if (!rxq || !rxq->q_set) {
+		PMD_DRV_LOG(ERR, "RX queue %u not available or setup",
+			    rx_queue_id);
+		return -EINVAL;
+	}
+
+	if (dev->data->rx_queue_state[rx_queue_id] ==
+	    RTE_ETH_QUEUE_STATE_STARTED)
+		return 0;
+
+	err = nse_cfg_rx_queue_for_pf_main_vsi(rxq);
+	if (err) {
+		PMD_DRV_LOG(ERR, "fail to program RX queue %u",
+			    rx_queue_id);
+		return -EIO;
+	}
+
+	err = nse_alloc_rx_queue_mbufs(rxq);
+	if (err) {
+		PMD_DRV_LOG(ERR, "Failed to allocate RX queue mbuf");
+		rxq->rel_mbufs(rxq);
+		nse_reset_rx_queue(rxq);
+		return -ENOMEM;
+	}
+
+	err = nse_vsi_start_rx_ring(rxq->mng_rx_ring);
+	if (err) {
+		PMD_DRV_LOG(ERR, "Failed to switch RX queue %u on",
+			    rx_queue_id);
+
+		rxq->rel_mbufs(rxq);
+		nse_reset_rx_queue(rxq);
+		return -EIO;
+	}
+
+	/* Init the RX tail register. */
+	writel(rxq->nb_rx_desc - 1, rxq->qrx_tail);
+
+	dev->data->rx_queue_state[rx_queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
+
+	return 0;
+}
+
+int
+nse_tx_queue_stop(struct rte_eth_dev *dev, u16 queue_id)
+{
+	struct nse_tx_ring_meta txr_meta = { 0 };
+	struct nse_ring *mng_ring;
+	struct nse_tx_queue *txq;
+	struct nse_vsi *vsi;
+
+	PMD_INIT_FUNC_TRACE();
+
+	if (queue_id >= dev->data->nb_tx_queues) {
+		PMD_DRV_LOG(ERR, "TX queue %u is out of range %u",
+			    queue_id, dev->data->nb_tx_queues);
+		return -EINVAL;
+	}
+
+	txq = dev->data->tx_queues[queue_id];
+	if (!txq) {
+		PMD_DRV_LOG(ERR, "TX queue %u is not available",
+			    queue_id);
+		return -EINVAL;
+	}
+
+	mng_ring = txq->mng_tx_ring;
+	if (!mng_ring) {
+		PMD_DRV_LOG(ERR, "TX queue %u does not associate to mng_tx_ring",
+			    queue_id);
+		return -EINVAL;
+	}
+
+	vsi = mng_ring->vsi;
+	nse_vsi_stop_txcq_ring_by_idx(vsi, queue_id, false);
+
+	nse_fill_tx_ring_meta(vsi, mng_ring, &txr_meta);
+	nse_vsi_stop_tx_ring(mng_ring, &txr_meta, false);
+
+	txq->rel_mbufs(txq);
+	nse_reset_tx_queue(txq);
+	dev->data->tx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STOPPED;
+
+	return 0;
+}
+
+int
+nse_tx_queue_start(struct rte_eth_dev *dev, u16 queue_id)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_ring *mng_ring;
+	struct nse_tx_queue *txq;
+	struct nse_vsi *vsi;
+	int ret;
+
+	PMD_INIT_FUNC_TRACE();
+
+	if (queue_id >= dev->data->nb_tx_queues) {
+		PMD_DRV_LOG(ERR, "TX queue %u is out of range %u",
+			    queue_id, dev->data->nb_tx_queues);
+		return -EINVAL;
+	}
+
+	txq = dev->data->tx_queues[queue_id];
+	if (!txq || !txq->q_set) {
+		PMD_DRV_LOG(ERR, "TX queue %u is not available or setup",
+			    queue_id);
+		return -EINVAL;
+	}
+
+	mng_ring = txq->mng_tx_ring;
+	if (!mng_ring) {
+		PMD_DRV_LOG(ERR, "TX queue %u does not associate to mng_tx_ring",
+			    queue_id);
+		return -EINVAL;
+	}
+
+	vsi = mng_ring->vsi;
+
+	/* need recall this here for auto_reset: nse_rebuild_reopen_main_vsi()
+	 * because no Q setup would be called in auto_reset
+	 */
+	nse_set_tx_function_flag(dev, txq);
+
+	if (vsi->sw_conf.lan_tx_use_cq) {
+		ret = nse_vsi_cfg_txcq_ring_by_idx(vsi, queue_id);
+		if (ret) {
+			nse_err(hw, "[%s] FAIL: vsi_cfg_txcq_ring_by_idx(qidx=%d)",
+				__func__, queue_id);
+			return ret;
+		}
+
+		ret = nse_vsi_start_txcq_ring_by_idx(vsi, queue_id);
+		if (ret) {
+			nse_err(hw, "[%s] FAIL: vsi_start_txcq_ring_by_idx(qidx=%d)",
+				__func__, queue_id);
+			return ret;
+		}
+	}
+
+	ret = nse_vsi_cfg_tx_ring(mng_ring);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: vsi_cfg_tx_ring( TX queue %u ), ret=%d",
+			__func__, queue_id, ret);
+		goto roll_back_txcq;
+	}
+
+	ret = nse_vsi_start_tx_ring(mng_ring);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: vsi_start_tx_ring( TX queue %u ), ret=%d",
+			__func__, queue_id, ret);
+
+		txq->rel_mbufs(txq);
+		nse_reset_tx_queue(txq);
+		goto roll_back_txcq;
+	}
+
+	txq->qtx_tail = mng_ring->tail;
+
+	dev->data->tx_queue_state[queue_id] = RTE_ETH_QUEUE_STATE_STARTED;
+
+	return 0;
+
+roll_back_txcq:
+	nse_vsi_stop_txcq_ring_by_idx(vsi, queue_id, false);
+
+	return ret;
+}
+
+static void
+nse_rx_queue_release(void *queue)
+{
+	struct nse_rx_queue *rxq = (struct nse_rx_queue *)queue;
+	struct nse_ring *mng_ring = NULL;
+
+	if (!rxq) {
+		PMD_DRV_LOG(DEBUG, "Pointer to rxq is NULL");
+		return;
+	}
+
+	rxq->exist_magic = 0;
+
+	if (rxq->rel_mbufs != NULL)
+		rxq->rel_mbufs(rxq);
+
+	mng_ring = rxq->mng_rx_ring;
+	if (mng_ring) {
+		mng_ring->rxq = NULL;
+		mng_ring->dma = 0;
+	}
+	rxq->mng_rx_ring = NULL;
+
+	rte_free(rxq->sw_ring);
+	rte_memzone_free(rxq->mz);
+	rte_free(rxq);
+}
+
+void
+nse_dev_rx_queue_release(struct rte_eth_dev *dev, u16 qid)
+{
+	nse_rx_queue_release(dev->data->rx_queues[qid]);
+}
+
+int
+nse_dev_rx_queue_setup(struct rte_eth_dev *dev, u16 queue_idx, u16 nb_desc,
+		       unsigned int socket_id,
+		       const struct rte_eth_rxconf *rx_conf,
+		       struct rte_mempool *mp)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_vsi *vsi = ad->pf.main_vsi;
+	u16 n_seg = rx_conf->rx_nseg;
+	const struct rte_memzone *rz;
+	struct nse_ring *mng_ring;
+	struct nse_rx_queue *rxq;
+	u32 ring_size;
+	u16 len, tlen;
+	u64 offloads;
+	u16 i;
+
+	if (nb_desc < NSE_MIN_RING_DESC || nb_desc > NSE_MAX_RING_DESC ||
+	    nb_desc % NSE_ALIGN_RING_DESC) {
+		PMD_INIT_LOG(ERR,
+			     "Number (%u) of receive descriptors is invalid",
+			     nb_desc);
+		return -EINVAL;
+	}
+
+	offloads = rx_conf->offloads | dev->data->dev_conf.rxmode.offloads;
+
+	if (mp)
+		n_seg = 1;
+
+	if (n_seg > 1 && !(offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT)) {
+		PMD_INIT_LOG(ERR,
+			     "port %u queue index %u split offload not configured",
+			     dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+
+	if (rx_conf->rx_free_thresh >= nb_desc) {
+		PMD_INIT_LOG(ERR, "Rx free threshold must be less than %u", nb_desc);
+		return -EINVAL;
+	}
+
+	if (offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) {
+		if (mp || n_seg != NSE_RX_MAX_NSEG ||
+		    rx_conf->rx_seg[0].split.proto_hdr == RTE_PTYPE_UNKNOWN ||
+		    (offloads & RTE_ETH_RX_OFFLOAD_SCATTER)) {
+			PMD_INIT_LOG(ERR, "Buffer split requires two segments without scatter");
+			return -EINVAL;
+		}
+	}
+
+	/* Free memory if needed */
+	if (dev->data->rx_queues[queue_idx]) {
+		nse_rx_queue_release(dev->data->rx_queues[queue_idx]);
+		dev->data->rx_queues[queue_idx] = NULL;
+	}
+
+	/* Allocate the rx queue data structure */
+	rxq = rte_zmalloc_socket("nse rxq", sizeof(struct nse_rx_queue),
+				 RTE_CACHE_LINE_SIZE, socket_id);
+	if (!rxq) {
+		PMD_INIT_LOG(ERR,
+			     "Failed to allocate memory for rx queue data structure");
+		return -ENOMEM;
+	}
+
+	rxq->nb_rxseg = n_seg;
+	if (n_seg > 1) {
+		for (i = 0; i < n_seg; i++)
+			memcpy(&rxq->rxseg[i], &rx_conf->rx_seg[i].split,
+			       sizeof(struct rte_eth_rxseg_split));
+
+		rxq->mp = rxq->rxseg[0].mp;
+	} else {
+		rxq->mp = mp;
+	}
+
+	rxq->nb_rx_desc = nb_desc;
+	rxq->rx_free_thresh = rx_conf->rx_free_thresh ?
+		rx_conf->rx_free_thresh : NSE_DEFAULT_RX_FREE_THRESH;
+	rxq->queue_id = queue_idx;
+	rxq->reg_idx = vsi->vsi_rxq_space_start + queue_idx;
+	rxq->port_id = dev->data->port_id;
+	rxq->crc_len = 0;
+	rxq->drop_en = rx_conf->rx_drop_en;
+	rxq->rx_deferred_start = rx_conf->rx_deferred_start;
+	rxq->offloads = offloads;
+	rxq->vsi = vsi;
+
+	/* always reserve more for bulk alloc */
+	len = nb_desc + NSE_RX_MAX_BURST;
+	ring_size = sizeof(union nse_rx_desc) * len;
+	rz = rte_eth_dma_zone_reserve(dev, "rx_ring", queue_idx,
+				      ring_size, NSE_RING_BASE_ALIGN,
+				      socket_id);
+	if (!rz) {
+		nse_rx_queue_release(rxq);
+		PMD_INIT_LOG(ERR, "Failed to reserve DMA memory for RX");
+		return -ENOMEM;
+	}
+
+	rxq->mz = rz;
+	/* Zero all the descriptors in the ring. */
+	memset(rz->addr, 0, ring_size);
+
+	rxq->rx_ring_dma = rz->iova;
+	rxq->rx_ring = rz->addr;
+
+	/* Allocate extra entries for SW split buffer. */
+	tlen = ((rxq->offloads & RTE_ETH_RX_OFFLOAD_BUFFER_SPLIT) != 0) ?
+		rxq->rx_free_thresh : 0;
+	tlen += len;
+
+	/* Allocate the software ring. */
+	rxq->sw_ring = rte_zmalloc_socket("rxq->sw_ring",
+					  sizeof(struct nse_rx_entry) * tlen,
+					  RTE_CACHE_LINE_SIZE,
+					  socket_id);
+	if (!rxq->sw_ring) {
+		nse_rx_queue_release(rxq);
+		PMD_INIT_LOG(ERR, "Failed to allocate memory for SW ring");
+		return -ENOMEM;
+	}
+
+	rxq->sw_split_buf = (tlen == len) ? NULL : rxq->sw_ring + len;
+
+	nse_reset_rx_queue(rxq);
+	rxq->q_set = true;
+	dev->data->rx_queues[queue_idx] = rxq;
+	rxq->rel_mbufs = nse_rx_queue_release_mbufs;
+	rxq->exist_magic = NSE_EXIST_MAGIC;
+
+	if (nse_check_rx_burst_bulk_alloc_preconditions(rxq)) {
+		PMD_INIT_LOG(DEBUG,
+			     "Rx Burst Bulk Alloc Preconditions are not satisfied, "
+			     "Scattered Rx is requested on port=%d, queue=%d.",
+			     rxq->port_id, rxq->queue_id);
+		ad->rx_bulk_alloc_allowed = false;
+	} else {
+		PMD_INIT_LOG(DEBUG,
+			     "Rx Burst Bulk Alloc Preconditions are satisfied. "
+			     "Rx Burst Bulk Alloc function will be used on port=%d, queue=%d.",
+			     rxq->port_id, rxq->queue_id);
+	}
+
+	mng_ring = vsi->rx_rings[queue_idx];
+	rxq->mng_rx_ring = mng_ring;
+
+	mng_ring->rxq = (void *)rxq;
+	mng_ring->dma = (u64)rxq->rx_ring_dma;
+	mng_ring->count = rxq->nb_rx_desc;
+	mng_ring->need_irqll = false;
+	mng_ring->already_in_irqll = false;
+
+	return 0;
+}
+
+static void
+nse_txcq_queue_release(struct nse_vsi *vsi, u16 queue_idx)
+{
+	struct nse_ring *mng_ring = NULL;
+	struct nse_txcq_queue *cq = NULL;
+
+	if (!vsi || !vsi->sw_conf.lan_tx_use_cq)
+		return;
+
+	mng_ring = vsi->txcq_rings[queue_idx];
+	if (mng_ring && mng_ring->txcq) {
+		cq = (struct nse_txcq_queue *)mng_ring->txcq;
+
+		cq->exist_magic = 0;
+		mng_ring->txcq = NULL;
+		mng_ring->dma = 0;
+		cq->mng_txcq_ring = NULL;
+
+		rte_memzone_free(cq->mz);
+		rte_free(cq);
+	}
+}
+
+static int
+nse_txcq_queue_setup(struct nse_vsi *vsi, u16 queue_idx, unsigned int socket_id)
+{
+	struct rte_eth_dev *dev = vsi->pf->adapter->eth_dev;
+	struct nse_ring *mng_ring = NULL;
+	struct nse_txcq_queue *cq = NULL;
+	u32 ring_size;
+	const struct rte_memzone *mz;
+	const char *name = NULL;
+
+	if (!vsi->sw_conf.lan_tx_use_cq)
+		return 0;
+
+	mng_ring = vsi->txcq_rings[queue_idx];
+
+	cq = rte_zmalloc_socket(NULL, sizeof(struct nse_txcq_queue),
+				RTE_CACHE_LINE_SIZE, socket_id);
+	if (!cq) {
+		PMD_INIT_LOG(ERR,
+			     "Failed to allocate memory for txcq data structure");
+		return -ENOMEM;
+	}
+
+	cq->queue_index = queue_idx;
+	cq->cq_abs_id = mng_ring->abs_id;
+	cq->count = NSE_DFLT_NUM_CQ_DESC;
+
+	if (vsi->type == NSE_VSI_SWITCHDEV_CTRL)
+		name = "txcq_swdev";
+	else
+		name = "txcq";
+
+	ring_size = sizeof(struct nse_lan_txcq_desc) * cq->count;
+	mz = rte_eth_dma_zone_reserve(dev, name, queue_idx, ring_size,
+				      NSE_RING_BASE_ALIGN, socket_id);
+	if (!mz) {
+		PMD_INIT_LOG(ERR, "Failed to reserve DMA memory for CQ");
+		rte_free(cq);
+		return -ENOMEM;
+	}
+
+	cq->size = ring_size;
+	cq->dma = mz->iova;
+	cq->desc = (volatile struct nse_lan_txcq_desc *)mz->addr;
+	cq->mz = mz;
+	cq->next_to_clean = 0;
+	memset((void *)(uintptr_t)cq->desc, 0xFF, cq->size);
+
+	cq->generation = 1;
+	cq->exist_magic = NSE_EXIST_MAGIC;
+
+	cq->mng_txcq_ring = mng_ring;
+	mng_ring->txcq = (void *)cq;
+	mng_ring->dma = (u64)cq->dma;
+	mng_ring->count = cq->count;
+	mng_ring->need_irqll = false;
+	mng_ring->already_in_irqll = false;
+
+	return 0;
+}
+
+static void
+nse_tx_queue_release(void *queue)
+{
+	struct nse_tx_queue *txq = (struct nse_tx_queue *)queue;
+	struct nse_ring *mng_ring = NULL;
+
+	if (!txq) {
+		PMD_DRV_LOG(DEBUG, "Pointer to TX queue is NULL");
+		return;
+	}
+
+	txq->exist_magic = 0;
+
+	if (txq->rel_mbufs != NULL)
+		txq->rel_mbufs(txq);
+
+	mng_ring = txq->mng_tx_ring;
+	if (mng_ring) {
+		mng_ring->txq = NULL;
+		mng_ring->dma = 0;
+	}
+	txq->mng_tx_ring = NULL;
+
+	nse_txcq_queue_release(txq->vsi, txq->queue_id);
+
+	rte_free(txq->sw_ring);
+	rte_memzone_free(txq->mz);
+	rte_free(txq);
+}
+
+void
+nse_dev_tx_queue_release(struct rte_eth_dev *dev, u16 qid)
+{
+	nse_tx_queue_release(dev->data->tx_queues[qid]);
+}
+
+int
+nse_dev_tx_queue_setup(struct rte_eth_dev *dev, u16 queue_idx, u16 nb_desc,
+		       unsigned int socket_id,
+		       const struct rte_eth_txconf *tx_conf)
+{
+	struct nse_vsi *vsi = nse_dev_adapter(dev)->pf.main_vsi;
+	u16 tx_rs_thresh, tx_free_thresh;
+	const struct rte_memzone *tz;
+	struct nse_ring *mng_ring;
+	struct nse_tx_queue *txq;
+	u64 offloads;
+	int ret;
+
+	offloads = tx_conf->offloads | dev->data->dev_conf.txmode.offloads;
+
+	if (nb_desc % NSE_ALIGN_RING_DESC != 0 ||
+	    nb_desc > NSE_MAX_RING_DESC ||
+	    nb_desc < NSE_MIN_RING_DESC) {
+		PMD_INIT_LOG(ERR,
+			     "Number (%u) of transmit descriptors is invalid",
+			     nb_desc);
+		return -EINVAL;
+	}
+
+	tx_free_thresh = tx_conf->tx_free_thresh ? tx_conf->tx_free_thresh :
+						   NSE_DEFAULT_TX_FREE_THRESH;
+	/* force tx_rs_thresh to adapt an aggressive tx_free_thresh */
+	tx_rs_thresh =
+		(NSE_DEFAULT_TX_RSBIT_THRESH + tx_free_thresh > nb_desc) ?
+			nb_desc - tx_free_thresh : NSE_DEFAULT_TX_RSBIT_THRESH;
+	if (tx_conf->tx_rs_thresh)
+		tx_rs_thresh = tx_conf->tx_rs_thresh;
+	if (tx_rs_thresh + tx_free_thresh > nb_desc) {
+		PMD_INIT_LOG(ERR,
+			     "tx_rs_thresh + tx_free_thresh must not exceed nb_desc. "
+			     "(tx_rs_thresh=%u tx_free_thresh=%u nb_desc=%u port = %u queue=%u)",
+			     tx_rs_thresh, tx_free_thresh, nb_desc,
+			     dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+	if (tx_rs_thresh >= (nb_desc - 2)) {
+		PMD_INIT_LOG(ERR,
+			     "tx_rs_thresh must be less than the number of TX descriptors minus 2."
+			     " (tx_rs_thresh=%u port=%u queue=%u)",
+			     tx_rs_thresh, dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+	if (tx_free_thresh >= (nb_desc - 3)) {
+		PMD_INIT_LOG(ERR,
+			     "tx_rs_thresh must be less than the tx_free_thresh "
+			     "must be less than the number of TX descriptors minus 3. "
+			     "(tx_free_thresh=%u port=%u queue=%u)",
+			     tx_free_thresh, dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+	if (tx_rs_thresh > tx_free_thresh) {
+		PMD_INIT_LOG(ERR,
+			     "tx_rs_thresh must be less than or equal to tx_free_thresh. "
+			     "(tx_free_thresh=%u tx_rs_thresh=%u port=%u queue=%u)",
+			     tx_free_thresh, tx_rs_thresh,
+			     dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+	if ((nb_desc % tx_rs_thresh) != 0) {
+		PMD_INIT_LOG(ERR,
+			     "tx_rs_thresh must be a divisor of the number of TX descriptors. "
+			     "(tx_rs_thresh=%u port=%u queue=%u)",
+			     tx_rs_thresh, dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+	if (tx_rs_thresh > 1 && tx_conf->tx_thresh.wthresh != 0) {
+		PMD_INIT_LOG(ERR,
+			     "TX WTHRESH must be set to 0 if tx_rs_thresh is greater than 1. "
+			     "(tx_rs_thresh=%u port=%u queue=%u)",
+			     tx_rs_thresh, dev->data->port_id, queue_idx);
+		return -EINVAL;
+	}
+
+	/* Free memory if needed. */
+	if (dev->data->tx_queues[queue_idx]) {
+		nse_tx_queue_release(dev->data->tx_queues[queue_idx]);
+		dev->data->tx_queues[queue_idx] = NULL;
+	}
+
+	/* Allocate the TX queue data structure. */
+	txq = rte_zmalloc_socket("nse txq",
+				 sizeof(struct nse_tx_queue),
+				 RTE_CACHE_LINE_SIZE,
+				 socket_id);
+	if (!txq) {
+		PMD_INIT_LOG(ERR,
+			     "Failed to allocate memory for tx queue structure");
+		return -ENOMEM;
+	}
+
+	/* Allocate TX hardware ring descriptors. */
+	tz = rte_eth_dma_zone_reserve(dev, "tx_ring", queue_idx,
+				      sizeof(struct nse_tx_desc) * nb_desc,
+				      NSE_RING_BASE_ALIGN, socket_id);
+	if (!tz) {
+		PMD_INIT_LOG(ERR, "Failed to reserve DMA memory for TX");
+		ret = -ENOMEM;
+		goto fail;
+	}
+
+	txq->mz = tz;
+	txq->tx_ring_dma = tz->iova;
+	txq->tx_ring = tz->addr;
+
+	txq->nb_tx_desc = nb_desc;
+	txq->tx_rs_thresh = tx_rs_thresh;
+	txq->tx_free_thresh = tx_free_thresh;
+	txq->pthresh = tx_conf->tx_thresh.pthresh;
+	txq->hthresh = tx_conf->tx_thresh.hthresh;
+	txq->wthresh = tx_conf->tx_thresh.wthresh;
+
+	txq->queue_id = queue_idx;
+	txq->reg_idx = vsi->vsi_txq_space_start + queue_idx;
+	txq->port_id = dev->data->port_id;
+	txq->tx_deferred_start = tx_conf->tx_deferred_start;
+	txq->offloads = offloads;
+	txq->vsi = vsi;
+
+	/* Allocate software ring */
+	txq->sw_ring = rte_zmalloc_socket("txq->sw_ring",
+					  sizeof(struct nse_tx_entry) * nb_desc,
+					  RTE_CACHE_LINE_SIZE, socket_id);
+	if (!txq->sw_ring) {
+		PMD_INIT_LOG(ERR, "Failed to allocate memory for SW TX ring");
+		ret = -ENOMEM;
+		goto fail;
+	}
+
+	nse_reset_tx_queue(txq);
+	txq->q_set = true;
+	dev->data->tx_queues[queue_idx] = txq;
+	txq->rel_mbufs = nse_tx_queue_release_mbufs;
+	txq->exist_magic = NSE_EXIST_MAGIC;
+
+	nse_set_tx_function_flag(dev, txq);
+
+	mng_ring = vsi->tx_rings[queue_idx];
+	txq->mng_tx_ring = mng_ring;
+
+	mng_ring->txq = (void *)txq;
+	mng_ring->dma = (u64)txq->tx_ring_dma;
+	mng_ring->count = txq->nb_tx_desc;
+	mng_ring->txq_tnid = NSE_SCHED_INVAL_TNID;
+	mng_ring->need_irqll = false;
+	mng_ring->already_in_irqll = false;
+
+	ret = nse_txcq_queue_setup(vsi, queue_idx, socket_id);
+	if (ret)
+		goto fail;
+
+	return 0;
+
+fail:
+	nse_tx_queue_release(txq);
+	return ret;
+}
+
+void
+nse_dev_rxq_info_get(struct rte_eth_dev *dev, u16 queue_id,
+		     struct rte_eth_rxq_info *qinfo)
+{
+	struct nse_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+	qinfo->mp = rxq->mp;
+	qinfo->scattered_rx = dev->data->scattered_rx;
+	qinfo->nb_desc = rxq->nb_rx_desc;
+	qinfo->conf.rx_free_thresh = rxq->rx_free_thresh;
+	qinfo->conf.rx_drop_en = rxq->drop_en;
+	qinfo->conf.offloads = rxq->offloads;
+	qinfo->conf.rx_deferred_start = rxq->rx_deferred_start;
+}
+
+void
+nse_dev_txq_info_get(struct rte_eth_dev *dev, u16 queue_id,
+		     struct rte_eth_txq_info *qinfo)
+{
+	struct nse_tx_queue *txq = dev->data->tx_queues[queue_id];
+
+	qinfo->nb_desc = txq->nb_tx_desc;
+	qinfo->conf.tx_thresh.pthresh = txq->pthresh;
+	qinfo->conf.tx_thresh.hthresh = txq->hthresh;
+	qinfo->conf.tx_thresh.wthresh = txq->wthresh;
+	qinfo->conf.tx_free_thresh = txq->tx_free_thresh;
+	qinfo->conf.tx_rs_thresh = txq->tx_rs_thresh;
+	qinfo->conf.offloads = txq->offloads;
+	qinfo->conf.tx_deferred_start = txq->tx_deferred_start;
+}
+
+int
+nse_start_queues(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_hw *hw = &ad->hw;
+	struct nse_rx_queue *rxq;
+	struct nse_tx_queue *txq;
+	u16 nb_rxq, nb_txq;
+	int ret;
+
+	PMD_INIT_FUNC_TRACE();
+
+	/* sanity check first */
+	for (nb_rxq = 0; nb_rxq < data->nb_rx_queues; nb_rxq++) {
+		rxq = data->rx_queues[nb_rxq];
+		if (!rxq || !rxq->q_set) {
+			nse_err(hw,
+				"[%s] BAD: RX queue %u not available or setup",
+				__func__, nb_rxq);
+			return -EINVAL;
+		}
+	}
+	for (nb_txq = 0; nb_txq < data->nb_tx_queues; nb_txq++) {
+		txq = data->tx_queues[nb_txq];
+		if (!txq || !txq->q_set) {
+			nse_err(hw,
+				"[%s] BAD: TX queue %u not available or setup",
+				__func__, nb_txq);
+			return -EINVAL;
+		}
+	}
+
+	/* actually start RXQ, skip rx_deferred_start */
+	for (nb_rxq = 0; nb_rxq < data->nb_rx_queues; nb_rxq++) {
+		rxq = data->rx_queues[nb_rxq];
+		if (rxq->rx_deferred_start)
+			continue;
+
+		ret = nse_rx_queue_start(dev, nb_rxq);
+		if (ret)
+			goto rx_err;
+	}
+	ret = nse_rss_update_lut_with_enabled_rx_rings(ad->pf.main_vsi);
+	if (ret)
+		goto rx_err;
+
+	/* actually start TXQ, skip tx_deferred_start */
+	for (nb_txq = 0; nb_txq < data->nb_tx_queues; nb_txq++) {
+		txq = data->tx_queues[nb_txq];
+		if (txq->tx_deferred_start)
+			continue;
+
+		ret = nse_tx_queue_start(dev, nb_txq);
+		if (ret)
+			goto tx_err;
+	}
+
+	return 0;
+
+tx_err:
+	for (; nb_txq > 0; nb_txq--) {
+		txq = data->rx_queues[nb_txq - 1];
+		if (txq->tx_deferred_start)
+			continue;
+		nse_tx_queue_stop(dev, nb_txq - 1);
+	}
+
+rx_err:
+	for (; nb_rxq > 0; nb_rxq--) {
+		rxq = data->rx_queues[nb_rxq - 1];
+		if (rxq->rx_deferred_start)
+			continue;
+		nse_rx_queue_stop(dev, nb_rxq - 1);
+	}
+
+	return ret;
+}
+
+void
+nse_free_queues(struct rte_eth_dev *dev)
+{
+	u16 i;
+
+	PMD_INIT_FUNC_TRACE();
+
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		if (!dev->data->rx_queues[i])
+			continue;
+		nse_rx_queue_release(dev->data->rx_queues[i]);
+		dev->data->rx_queues[i] = NULL;
+	}
+	dev->data->nb_rx_queues = 0;
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		if (!dev->data->tx_queues[i])
+			continue;
+		nse_tx_queue_release(dev->data->tx_queues[i]);
+		dev->data->tx_queues[i] = NULL;
+	}
+	dev->data->nb_tx_queues = 0;
+}
diff --git a/drivers/net/nse/nse_rxtx.h b/drivers/net/nse/nse_rxtx.h
new file mode 100644
index 0000000000..98eefb54f6
--- /dev/null
+++ b/drivers/net/nse/nse_rxtx.h
@@ -0,0 +1,155 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_RXTX_H_
+#define _NSE_RXTX_H_
+
+#include "nse_lan_tx_rx.h"
+
+#define NSE_ALIGN_RING_DESC	32
+#define NSE_MIN_RING_DESC	64
+#define NSE_MAX_RING_DESC	8160
+#define NSE_DFLT_NUM_CQ_DESC	(2048 * 128)
+
+#define NSE_RX_MAX_BURST	32
+#define NSE_TX_MAX_BURST	32
+#define NSE_RX_MAX_NSEG		2
+#define NSE_TX_MAX_MTU_SEG	8
+
+#define NSE_RING_BASE_ALIGN	128
+#define NSE_SUPPORT_CHAIN_NUM	8
+#define NSE_RX_MAX_DATA_BUF_SIZE	(16 * 1024 - 128)
+
+#ifdef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+#define nse_rx_desc nse_16b_rx_desc
+#else
+#define nse_rx_desc nse_32b_rx_desc
+#endif
+
+struct nse_rx_entry {
+	struct rte_mbuf *mbuf;
+};
+
+struct nse_rx_queue {
+	volatile union nse_rx_desc *rx_ring;
+	struct rte_mempool *mp;
+	const struct rte_memzone *mz;
+	rte_iova_t rx_ring_dma;
+	struct nse_rx_entry *sw_ring;
+	struct rte_mbuf fake_mbuf;
+	struct rte_mbuf *rx_stage[NSE_RX_MAX_BURST * 2];
+	u16 nb_rx_desc;
+	u16 rx_free_thresh;
+	u16 rx_tail;
+	u16 nb_rx_hold;
+	u16 rx_nb_avail;
+	u16 rx_next_avail;
+	u16 rx_free_trigger;
+
+	struct nse_rx_entry *sw_split_buf;
+	struct rte_eth_rxseg_split rxseg[NSE_RX_MAX_NSEG];
+	struct rte_mbuf *pkt_first_seg;
+	struct rte_mbuf *pkt_last_seg;
+	u16 nb_rxseg;
+
+	u16 port_id;
+	u16 queue_id;
+	u16 reg_idx;
+	u16 rx_buf_len;
+	u16 rx_hdr_len;
+	u16 max_pkt_len;
+	u8 crc_len;
+	u8 drop_en;
+	u64 offloads;
+	volatile u8 *qrx_tail;
+	struct nse_vsi *vsi;
+	bool q_set;
+	bool rx_deferred_start;
+	struct nse_ring *mng_rx_ring;
+	u32 exist_magic;
+
+	void (*rel_mbufs)(struct nse_rx_queue *rxq);
+};
+
+struct nse_tx_entry {
+	struct rte_mbuf *mbuf;
+	u16 next_id;
+	u16 last_id;
+};
+
+struct nse_txcq_queue {
+	volatile struct nse_lan_txcq_desc *desc;
+	const struct rte_memzone *mz;
+	rte_iova_t dma;
+	u32 next_to_clean;
+	u32 count;
+	u32 size;
+	u16 queue_index;
+	u16 cq_abs_id;
+	u32 generation;
+	struct nse_ring *mng_txcq_ring;
+	u32 exist_magic;
+};
+
+struct nse_tx_queue {
+	volatile struct nse_tx_desc *tx_ring;
+	const struct rte_memzone *mz;
+	rte_iova_t tx_ring_dma;
+	struct nse_tx_entry *sw_ring;
+	u16 nb_tx_desc;
+	u16 tx_tail;
+	u16 nb_tx_used;
+	u16 last_desc_cleaned;
+	u16 nb_tx_free;
+	u16 tx_next_dd;
+	u16 tx_next_rs;
+	u16 tx_free_thresh;
+	u16 tx_rs_thresh;
+	u8 pthresh;
+	u8 hthresh;
+	u8 wthresh;
+
+	u16 port_id;
+	u16 queue_id;
+	u16 reg_idx;
+	u64 offloads;
+	volatile u8 *qtx_tail;
+	struct nse_vsi *vsi;
+	bool q_set;
+	bool tx_deferred_start;
+	struct nse_ring *mng_tx_ring;
+	u32 exist_magic;
+
+	void (*rel_mbufs)(struct nse_tx_queue *txq);
+};
+
+struct nse_tx_ring_meta {
+	u32 q_tnid;	/* Tx-scheduler element identifier */
+	u16 q_abs_id;
+	u16 q_handle;	/* Relative index of Tx queue within TC */
+	u16 vsi_idx;	/* VSI index that Tx queue belongs to */
+	u8 tc;		/* TC number that Tx queue belongs to */
+};
+
+int nse_rx_queue_start(struct rte_eth_dev *dev, u16 queue_id);
+int nse_rx_queue_stop(struct rte_eth_dev *dev, u16 queue_id);
+int nse_tx_queue_start(struct rte_eth_dev *dev, u16 queue_id);
+int nse_tx_queue_stop(struct rte_eth_dev *dev, u16 queue_id);
+
+void nse_dev_rx_queue_release(struct rte_eth_dev *dev, u16 qid);
+void nse_dev_tx_queue_release(struct rte_eth_dev *dev, u16 qid);
+int nse_dev_rx_queue_setup(struct rte_eth_dev *dev, u16 queue_idx, u16 nb_desc,
+			   unsigned int socket_id,
+			   const struct rte_eth_rxconf *rx_conf,
+			   struct rte_mempool *mp);
+int nse_dev_tx_queue_setup(struct rte_eth_dev *dev, u16 queue_idx, u16 nb_desc,
+			   unsigned int socket_id,
+			   const struct rte_eth_txconf *tx_conf);
+void nse_dev_rxq_info_get(struct rte_eth_dev *dev, u16 queue_id,
+			  struct rte_eth_rxq_info *qinfo);
+void nse_dev_txq_info_get(struct rte_eth_dev *dev, u16 queue_id,
+			  struct rte_eth_txq_info *qinfo);
+int nse_start_queues(struct rte_eth_dev *dev);
+void nse_free_queues(struct rte_eth_dev *dev);
+
+#endif /* _NSE_RXTX_H_ */
diff --git a/drivers/net/nse/nse_sched.c b/drivers/net/nse/nse_sched.c
index 35a6d014d3..a216f87f8a 100644
--- a/drivers/net/nse/nse_sched.c
+++ b/drivers/net/nse/nse_sched.c
@@ -1040,6 +1040,18 @@ nse_sched_node_sch_param_compute_pir_cir(struct nse_hw *hw,
 	}
 }
 
+static void nse_dump_aqc_conf_cir(struct nse_hw *hw,
+				  struct nse_aqc_qos_sch_conf_cir *cmd_data)
+{
+	nse_info(hw, "issue aq-cmd: NSE_AQ_OPC_QOS_SCH_CONF_CIR, cmd_data:");
+	nse_info(hw, "\t tnid=%d", le32_to_cpu(cmd_data->tnid));
+	nse_info(hw, "\t op=%d", le16_to_cpu(cmd_data->op));
+	nse_info(hw, "\t new_cir=%d", le16_to_cpu(cmd_data->cir));
+	nse_info(hw, "\t factor_int=%d", le16_to_cpu(cmd_data->factor_int));
+	nse_info(hw, "\t factor_df_int=%d", le16_to_cpu(cmd_data->factor_df_int));
+	nse_info(hw, "\t factor_df_df=%d", le16_to_cpu(cmd_data->factor_df_df));
+}
+
 static void nse_dump_aqc_conf_pir(struct nse_hw *hw,
 				  struct nse_aqc_qos_sch_conf_pir *cmd_data)
 {
@@ -1052,6 +1064,21 @@ static void nse_dump_aqc_conf_pir(struct nse_hw *hw,
 	nse_info(hw, "\t factor_df_df=%d", le16_to_cpu(cmd_data->factor_df_df));
 }
 
+static int nse_sched_aqc_conf_cir(struct nse_hw *hw,
+				  struct nse_aqc_qos_sch_conf_cir *cmd_data)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_QOS,
+			      NSE_AQ_OPC_QOS_SCH_CONF_CIR);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+
+	if (hw->debug_mask & NSE_DBG_SCHED_AQC)
+		nse_dump_aqc_conf_cir(hw, cmd_data);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+}
+
 static int nse_sched_aqc_conf_pir(struct nse_hw *hw,
 				  struct nse_aqc_qos_sch_conf_pir *cmd_data)
 {
@@ -1067,6 +1094,50 @@ static int nse_sched_aqc_conf_pir(struct nse_hw *hw,
 	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
 }
 
+static int
+nse_sched_conf_node_sch_param_cir(struct nse_hw *hw,
+				  struct nse_sched_node *node, u16 op,
+				  struct nse_sched_rl_factor *rlf,
+				  u8 *conf_status)
+{
+	struct nse_aqc_qos_sch_conf_cir *cmd_data;
+	int ret = NSE_SUCCESS;
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data)
+		return NSE_ERR_NOMEM;
+
+	cmd_data->tnid = cpu_to_le32(node->tnid);
+	cmd_data->op = cpu_to_le16(op);
+	cmd_data->cir = cpu_to_le16(rlf->factor_idx);
+	cmd_data->factor_int = cpu_to_le16(rlf->factor_int);
+	cmd_data->factor_df_int = cpu_to_le16(rlf->factor_df_int);
+	cmd_data->factor_df_df = cpu_to_le16(rlf->factor_df_df);
+
+	ret = nse_sched_aqc_conf_cir(hw, cmd_data);
+	if (ret) {
+		nse_err(hw,
+			"FAIL: sched_aqc_conf_cir(tnid=%d, op=%d, new_cir=%d)",
+			node->tnid, op, rlf->factor_idx);
+		goto out;
+	}
+
+	if (conf_status)
+		*conf_status = cmd_data->conf_status;
+
+	if (cmd_data->conf_status) {
+		nse_err(hw,
+			"FAIL: sched_aqc_conf_cir(tnid=%d, op=%d, new_cir=%d), conf_status=%d",
+			node->tnid, op, rlf->factor_idx, cmd_data->conf_status);
+		ret = NSE_ERR_CFG;
+		goto out;
+	}
+
+out:
+	rte_free(cmd_data);
+	return ret;
+}
+
 static int
 nse_sched_conf_node_sch_param_pir(struct nse_hw *hw,
 				  struct nse_sched_node *node, u16 op,
@@ -1152,6 +1223,114 @@ static int nse_sched_set_port_node_pir(struct nse_hw *hw)
 	return status;
 }
 
+static int
+nse_sched_replay_node_bw_pir(struct nse_sched_node *node, u32 pir_user_bw)
+{
+	struct nse_sched_rl_factor rlf;
+	struct nse_hw *hw = node->hw;
+	int status = NSE_SUCCESS;
+
+	nse_sched_node_sch_param_compute_pir_cir(hw, (u64)pir_user_bw, &rlf);
+
+	if (rlf.factor_idx)
+		status = nse_sched_conf_node_sch_param_pir(hw, node,
+							   NSE_AQC_QOS_SCH_CONF_PIR_OP_SET,
+							   &rlf);
+
+	return status;
+}
+
+static int
+nse_sched_replay_node_bw_cir(struct nse_sched_node *node, u32 cir_user_bw)
+{
+	struct nse_sched_rl_factor rlf;
+	struct nse_hw *hw = node->hw;
+	int status = NSE_SUCCESS;
+	u8 conf_status;
+
+	nse_sched_node_sch_param_compute_pir_cir(hw, (u64)cir_user_bw, &rlf);
+
+	if (!rlf.factor_idx)
+		return NSE_SUCCESS;
+
+	status = nse_sched_conf_node_sch_param_cir(hw, node,
+						   NSE_AQC_QOS_SCH_CONF_CIR_OP_SET,
+						   &rlf, &conf_status);
+	if (status) {
+		nse_err_s(hw, status,
+			 "FAIL: sched_conf_node_sch_param_cir(node=%d, op=%d, cir=%d)",
+			 node->tnid, NSE_AQC_QOS_SCH_CONF_CIR_OP_SET, rlf.factor_idx);
+		return status;
+	}
+
+	node->sch_param.cir = cpu_to_le16(rlf.factor_idx);
+	if (rlf.factor_idx)
+		node->sch_param.valid_section |= le16_to_cpu(NODE_SECTION_CIR_VALID);
+	else
+		node->sch_param.valid_section &= ~(le16_to_cpu(NODE_SECTION_CIR_VALID));
+
+	return status;
+}
+
+/**
+ * nse_sched_replay_node_bw - replay node(s) BW
+ * @node: sched node to configure
+ * @bw_t_info: BW type information
+ *
+ * This function restores node's BW from bw_t_info. The caller needs
+ * to hold the scheduler lock.
+ */
+static int
+nse_sched_replay_node_bw(struct nse_sched_node *node,
+			 struct nse_bw_type_info *bw_t_info)
+{
+	struct nse_hw *hw = node->hw;
+	int status = NSE_SUCCESS;
+
+	if (!node)
+		return NSE_ERR_PARAM;
+	if (!nse_is_any_bit_set(bw_t_info->bw_t_bitmap, NSE_BW_TYPE_CNT))
+		return NSE_SUCCESS;
+
+	if (nse_is_bit_set(NSE_BW_TYPE_PIR, bw_t_info->bw_t_bitmap)) {
+		status = nse_sched_replay_node_bw_pir(node, bw_t_info->pir_user_bw);
+		if (status)
+			nse_warn(hw,
+				 "WARN: sched_replay_node_bw_pir(node=%d, pir_user_bw=%d) fail",
+				 node->tnid, bw_t_info->pir_user_bw);
+	}
+
+	if (nse_is_bit_set(NSE_BW_TYPE_CIR, bw_t_info->bw_t_bitmap)) {
+		status = nse_sched_replay_node_bw_cir(node, bw_t_info->cir_user_bw);
+		if (status)
+			nse_warn(hw,
+				 "WARN: sched_replay_node_bw_cir(node=%d, cir_user_bw=%d) fail",
+				 node->tnid, bw_t_info->cir_user_bw);
+	}
+
+	return status;
+}
+
+/**
+ * nse_sched_replay_q_bw - replay queue type node BW
+ * @si: Tx sched information structure
+ * @q_ctx: queue context structure
+ *
+ * This function replays queue type node bandwidth. This function needs to be
+ * called with scheduler lock held.
+ */
+static int
+nse_sched_replay_q_bw(struct nse_sched_info *si, struct nse_q_ctx *q_ctx)
+{
+	struct nse_sched_node *q_node;
+
+	/* Following also checks the presence of node in tree */
+	q_node = nse_sched_find_node_by_tnid(si->root, q_ctx->q_tnid);
+	if (!q_node)
+		return NSE_ERR_PARAM;
+	return nse_sched_replay_node_bw(q_node, &q_ctx->bw_t_info);
+}
+
 static void nse_link_parent_child(struct nse_sched_node *parent,
 				  struct nse_sched_node *child,
 				  struct nse_sched_node *prev_sibling)
@@ -2557,6 +2736,33 @@ nse_alloc_lan_q_ctx(struct nse_hw *hw, u16 vsi_handle, u8 tc, u16 new_numqs)
 	return 0;
 }
 
+/**
+ * nse_get_lan_q_ctx - get the LAN queue context for the given VSI and TC
+ * @hw: pointer to the HW struct
+ * @vsi_handle: software VSI handle
+ * @tc: TC number
+ * @q_handle: software queue handle
+ */
+static struct nse_q_ctx *
+nse_get_lan_q_ctx(struct nse_hw *hw, u16 vsi_handle, u8 tc, u16 q_handle)
+{
+	struct nse_vsi_ctx *vsi;
+	struct nse_q_ctx *q_ctx;
+
+	vsi = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi)
+		return NULL;
+
+	if (q_handle >= vsi->num_lan_q_entries[tc])
+		return NULL;
+
+	if (!vsi->lan_q_ctx[tc])
+		return NULL;
+
+	q_ctx = vsi->lan_q_ctx[tc];
+	return &q_ctx[q_handle];
+}
+
 /**
  * nse_sched_calc_vsi_child_nodes - calculate number of VSI child nodes
  * @hw: pointer to the HW struct
@@ -2861,3 +3067,338 @@ nse_sched_rm_vsi_cfg(struct nse_hw *hw, u16 vsi_handle, u8 owner)
 	nse_release_lock(&si->sched_lock);
 	return status;
 }
+
+/**
+ * nse_sched_find_node_in_subtree - Find node in part of base node subtree
+ * @base: pointer to the base node
+ * @node: pointer to the node to search
+ *
+ * This function checks whether a given node is part of the base node
+ * subtree or not
+ */
+static bool
+nse_sched_find_node_in_subtree(struct nse_sched_node *base,
+			       struct nse_sched_node *node)
+{
+	struct nse_sched_node *child = NULL;
+
+	list_for_each_entry(child, &base->direct_children_list, direct_sibling) {
+		if (child == node)
+			return true;
+
+		if (child->layer_id > node->layer_id)
+			return false;
+
+		if (nse_sched_find_node_in_subtree(child, node))
+			return true;
+	}
+
+	return false;
+}
+
+/**
+ * nse_sched_get_free_qparent - Get a free LAN or RDMA queue group node
+ * @hw: pointer to the HW struct
+ * @vsi_handle: software VSI handle
+ * @tc: branch number
+ * @owner: LAN or RDMA
+ *
+ * This function retrieves a free LAN or RDMA queue group node
+ */
+static struct nse_sched_node *
+nse_sched_get_free_qparent(struct nse_hw *hw, u16 vsi_handle, u8 tc,
+			   u8 owner)
+{
+	struct nse_sched_info *si = &hw->port_info->sched_info;
+	struct nse_sched_node *vsi_node, *qgrp_node;
+	struct nse_vsi_ctx *vsi_ctx;
+	u16 qgrp_layer, vsi_layer;
+	u16 max_children;
+
+	qgrp_layer = si->layer_id_qgrp;
+	vsi_layer = si->layer_id_vsi;
+	max_children = si->max_children[qgrp_layer];
+
+	vsi_ctx = nse_get_vsi_ctx(hw, vsi_handle);
+	if (!vsi_ctx)
+		return NULL;
+
+	vsi_node = vsi_ctx->sched.vsi_node[tc];
+	/* validate invalid VSI ID */
+	if (!vsi_node)
+		return NULL;
+
+	/* If the queue group and vsi layer are same then queues
+	 * are all attached directly to VSI
+	 */
+	if (qgrp_layer == vsi_layer)
+		return vsi_node;
+
+	/* get the first queue group node from VSI sub-tree */
+	qgrp_node = nse_sched_get_first_node(si, vsi_node, qgrp_layer);
+	while (qgrp_node) {
+		/* make sure the qgroup node is part of the VSI subtree */
+		if (nse_sched_find_node_in_subtree(vsi_node, qgrp_node))
+			if (qgrp_node->num_children < max_children &&
+			    qgrp_node->owner == owner)
+				break;
+		qgrp_node = qgrp_node->layer_sibling;
+	}
+
+	return qgrp_node;
+}
+
+static void
+nse_dump_aqc_sch_set_unset_qid2lnid(struct nse_hw *hw,
+				    struct nse_aqc_qos_sch_set_unset_qid2lnid *cmd_data)
+{
+	nse_info(hw,  "issue aq-cmd: NSE_AQ_OPC_QOS_SCH_SET_UNSET_QID2LNID, cmd_data:");
+
+	nse_info(hw, "\t flags=%d", le32_to_cpu(cmd_data->flags));
+	nse_info(hw, "\t leaf_tnid=%d", le32_to_cpu(cmd_data->leaf_tnid));
+	nse_info(hw, "\t leaf_suid=%d", le32_to_cpu(cmd_data->leaf_suid));
+	nse_info(hw, "\t leaf_logic_idx_in_su=%d",
+		 le32_to_cpu(cmd_data->leaf_logic_idx_in_su));
+	nse_info(hw, "\t qid=%d", le16_to_cpu(cmd_data->qid));
+	nse_info(hw, "\t qid_type=%d", le16_to_cpu(cmd_data->qid_type));
+}
+
+static int
+nse_sched_aqc_set_unset_qid2lnid(struct nse_hw *hw,
+				 struct nse_aqc_qos_sch_set_unset_qid2lnid *cmd_data)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_QOS,
+			      NSE_AQ_OPC_QOS_SCH_SET_UNSET_QID2LNID);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+
+	if (hw->debug_mask & NSE_DBG_SCHED_AQC)
+		nse_dump_aqc_sch_set_unset_qid2lnid(hw, cmd_data);
+
+	return nse_aq_send_cmd(hw, &desc, cmd_data, sizeof(*cmd_data));
+}
+
+static int
+nse_sched_set_leaf_qid2lnid(struct nse_hw *hw, u16 qid, u16 qid_type,
+			    u16 leaf_tnid, u32 leaf_suid,
+			    u32 leaf_logic_idx_in_su)
+{
+	struct nse_aqc_qos_sch_set_unset_qid2lnid cmd_data;
+
+	memset(&cmd_data, 0, sizeof(cmd_data));
+
+	cmd_data.flags = cpu_to_le32(SET_UNSET_QID2LNID_FLAG_SET);
+	cmd_data.leaf_tnid = cpu_to_le32(leaf_tnid);
+	cmd_data.leaf_suid = cpu_to_le32(leaf_suid);
+	cmd_data.leaf_logic_idx_in_su = cpu_to_le32(leaf_logic_idx_in_su);
+	cmd_data.qid = cpu_to_le16(qid);
+	cmd_data.qid_type = cpu_to_le16(qid_type);
+	cmd_data.leaf_qid2lnid =  cpu_to_le16((u32)qid);
+
+	return nse_sched_aqc_set_unset_qid2lnid(hw, &cmd_data);
+}
+
+int
+nse_dis_vsi_tx_ring(struct nse_ring *tx_ring, u16 vsi_handle, u8 tc,
+		    u16 q_handle, u32 q_tnid)
+{
+	struct nse_aqc_qos_sch_del_node_one *cmd_data = NULL;
+	struct nse_sched_node *prev_sibling, *next_sibling;
+	struct nse_sched_node *node, *parent, *dummy;
+	int status = NSE_ERR_DOES_NOT_EXIST;
+	struct nse_sched_info *si = NULL;
+	struct nse_hw *hw = tx_ring->hw;
+	bool already_unlinked = false;
+	struct nse_q_ctx *q_ctx;
+
+	si = &hw->port_info->sched_info;
+	if (si->sched_state != NSE_SCHED_STATE_READY)
+		return NSE_ERR_DOES_NOT_EXIST;
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data) {
+		nse_err(hw, "FAIL: memory allocation");
+		return NSE_ERR_NOMEM;
+	}
+
+	nse_acquire_lock(&si->sched_lock);
+
+	node = nse_sched_find_node_by_tnid(si->root, q_tnid);
+	if (!node) {
+		nse_debug(hw, NSE_DBG_SCHED,
+			  "WARN: node (q_tnid=%d) not exist in SW-tree", q_tnid);
+		goto dis_txq_exit;
+	}
+
+	parent = node->parent;
+	if (!parent) {
+		nse_err(hw, "FAIL: how come node (q_tnid=%d) does not have parent", q_tnid);
+		goto dis_txq_exit;
+	}
+
+	q_ctx = nse_get_lan_q_ctx(hw, vsi_handle, tc, q_handle);
+	if (!q_ctx) {
+		nse_err(hw, "FAIL: lan_q_ctx (vsi_handle=%d, tc=%d, q_handle=%d) not exist",
+			vsi_handle, tc, q_handle);
+		goto dis_txq_exit;
+	}
+
+	if (q_ctx->q_handle != q_handle) {
+		nse_err(hw, "FAIL: lan_q_ctx->q_handle=%d != q_handle=%d",
+			q_ctx->q_handle, q_handle);
+		goto dis_txq_exit;
+	}
+
+	if (nse_sched_no_need_to_del_hw_node(hw)) {
+		nse_debug(hw, NSE_DBG_SCHED,
+			  "current status make no need to delete HW-node, delete SW-node only");
+		goto delete_sw_node;
+	}
+
+	/* fill in cmd data for deleting a HW-LEAF-node */
+	status = nse_sched_fill_cmd_data_del_unlink_node(hw, cmd_data, parent,
+							 node->tnid, &dummy,
+							 &prev_sibling,
+							 &next_sibling,
+							 true);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: fill_cmd_data_del_node_one()");
+		if (node == dummy)
+			already_unlinked = true;
+		goto delete_sw_node;
+	}
+
+	already_unlinked = true;
+
+	/* issue aq-cmd: NSE_AQ_OPC_QOS_SCH_DEL_NODE_ONE */
+	status = nse_sched_aqc_del_node_one(hw, cmd_data);
+	if (status)
+		nse_err_s(hw, status,
+			  "FAIL: sched_aqc_del_node_one() to delete HW-node");
+
+delete_sw_node:
+	nse_sched_del_one_sw_node(hw, parent, node, already_unlinked);
+
+	q_ctx->q_handle = NSE_INVAL_Q_HANDLE;
+	q_ctx->q_tnid = NSE_SCHED_INVAL_TNID;
+
+	status = NSE_SUCCESS;
+
+dis_txq_exit:
+	nse_release_lock(&si->sched_lock);
+	rte_free(cmd_data);
+	return status;
+}
+
+int
+nse_ena_vsi_tx_ring(struct nse_ring *tx_ring, u16 vsi_handle, u8 tc,
+		    u32 *leaf_node_tnid)
+{
+	struct nse_sched_node *parent = NULL, *prev_sibling = NULL;
+	struct nse_sched_node *tc_node = NULL, *new_node = NULL;
+	struct nse_aqc_qos_sch_add_node_one *cmd_data = NULL;
+	struct nse_hw *hw = tx_ring->hw;
+	struct nse_pf *pf = tx_ring->pf;
+	struct nse_q_ctx *q_ctx = NULL;
+	struct nse_sched_info *si;
+	u16 q_abs_id = 0;
+	int status;
+
+	si = &hw->port_info->sched_info;
+	if (si->sched_state != NSE_SCHED_STATE_READY)
+		return NSE_ERR_CFG;
+
+	if (!nse_is_vsi_valid(hw, vsi_handle)) {
+		nse_err(hw, "FAIL: invalid vsi_handle=%d", vsi_handle);
+		return NSE_ERR_PARAM;
+	}
+
+	tc_node = nse_sched_get_tc_node(si, tc);
+	if (!tc_node) {
+		nse_err(hw, "FAIL: SW-TC-node (tc=%d) not exist", tc);
+		return NSE_ERR_PARAM;
+	}
+
+	cmd_data = rte_zmalloc(NULL, sizeof(*cmd_data), 0);
+	if (!cmd_data) {
+		nse_err(hw, "FAIL: memory allocation");
+		return NSE_ERR_NOMEM;
+	}
+	memset(cmd_data, 0, sizeof(*cmd_data));
+
+	nse_acquire_lock(&si->sched_lock);
+
+	q_ctx = nse_get_lan_q_ctx(hw, vsi_handle, tc, tx_ring->q_handle);
+	if (!q_ctx) {
+		nse_err(hw, "FAIL: invalid queue handle %d",
+			tx_ring->q_handle);
+		status = NSE_ERR_PARAM;
+		goto ena_txq_exit;
+	}
+
+	/* find a parent node */
+	parent = nse_sched_get_free_qparent(hw, vsi_handle, tc,
+					    NSE_SCHED_NODE_OWNER_LAN);
+	if (!parent) {
+		nse_err(hw, "FAIL: sched_get_free_qparent() return no free qparent");
+		status = NSE_ERR_PARAM;
+		goto ena_txq_exit;
+	}
+
+	/* fill in cmd data for adding a LEAF_node */
+	q_abs_id = tx_ring->reg_idx + pf->lan_txq_space_start;
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_data->hdr, NSE_VSI_INVAL_ID);
+	nse_sched_fill_cmd_data_add_node_one(cmd_data, parent, &prev_sibling,
+					     true, q_abs_id);
+
+	nse_sched_aqc_fill_node_default_sch_param(&cmd_data->sch_param, true,
+						  tc, hw->lan_id);
+
+	/* issue aq-cmd: NSE_AQ_OPC_QOS_SCH_ADD_NODE_ONE */
+	status = nse_sched_aqc_add_node_one(hw, cmd_data);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: sched_aqc_add_node_one()");
+		goto ena_txq_exit;
+	}
+
+	*leaf_node_tnid = le32_to_cpu(cmd_data->new_child_tnid);
+
+	q_ctx->q_handle = tx_ring->q_handle;
+	q_ctx->q_tnid = *leaf_node_tnid;
+
+	/* aq-cmd success, HW-node created, then create SW-node in SW-tree */
+	status = nse_sched_add_one_sw_node(si, tc_node, parent, si->layer_id_leaf,
+					   prev_sibling, *leaf_node_tnid,
+					   cmd_data, &new_node);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: add_one_sw_node(), "
+			  "try to rollback ( del created HW-LEAF-node (tnid=%d))",
+			  *leaf_node_tnid);
+		goto ena_txq_exit;
+	}
+
+	new_node->qid = q_abs_id;
+	new_node->qid_type = QID_TYPE_LAN_TXQ;
+
+	status = nse_sched_set_leaf_qid2lnid(hw, q_abs_id, QID_TYPE_LAN_TXQ,
+					     new_node->tnid, new_node->suid,
+					     new_node->logic_idx_in_su);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: sched_set_leaf_qid2lnid(), "
+			  "HW-LEAF-node (tnid=%d, LAN-TXQ=%d) not functional",
+			  *leaf_node_tnid, q_abs_id);
+		goto ena_txq_exit;
+	}
+
+	status = nse_sched_replay_q_bw(si, q_ctx);
+	if (status)
+		nse_info(hw, "WARN: sched_replay_q_bw(tnid=%d)", new_node->tnid);
+
+	status = NSE_SUCCESS;
+
+ena_txq_exit:
+	nse_release_lock(&si->sched_lock);
+	rte_free(cmd_data);
+	return status;
+}
diff --git a/drivers/net/nse/nse_sched.h b/drivers/net/nse/nse_sched.h
index c198b638fa..388f0a37d6 100644
--- a/drivers/net/nse/nse_sched.h
+++ b/drivers/net/nse/nse_sched.h
@@ -68,4 +68,9 @@ nse_sched_cfg_vsi(struct nse_sched_info *si, struct nse_sched_node *tc_node,
 int
 nse_sched_rm_vsi_cfg(struct nse_hw *hw, u16 vsi_handle, u8 owner);
 
+int nse_dis_vsi_tx_ring(struct nse_ring *tx_ring, u16 vsi_handle, u8 tc,
+			u16 q_handle, u32 q_tnid);
+int nse_ena_vsi_tx_ring(struct nse_ring *tx_ring, u16 vsi_handle, u8 tc,
+			u32 *leaf_node_tnid);
+
 #endif /* _NSE_SCHED_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 730282ea0b..babcf0081a 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -13,6 +13,7 @@
 #include "nse_hw_conf.h"
 #include "nse_fw_conf.h"
 #include "nse_lmac_phy.h"
+#include "nse_lan_tx_rx.h"
 
 #define DRV_VERSION_MAJOR	0
 #define DRV_VERSION_MINOR	1
@@ -42,6 +43,11 @@
 
 #define NSE_FRAME_SIZE_MAX	9500
 
+#define NSE_EXIST_MAGIC		0x80888926
+
+#define NSE_LAN_DESC_CACHE_TX	0x1
+#define NSE_LAN_DESC_CACHE_RX	0x2
+
 enum nse_pf_flags {
 	NSE_PF_FW_LLDP_AGENT_DFLT_ENA,	/* FW-LLDP-agent default running from NVM setting */
 	NSE_PF_FLAGS_NBITS		/* must be last */
@@ -298,6 +304,12 @@ struct nse_ring {
 	u16 abs_id; /* lan-channel absolute ID */
 	u32 txq_tnid; /* Added Tx queue TNID */
 
+	union {
+		struct nse_lan_rxq_ctx saved_lan_rxq_ctx;
+		struct nse_lan_txq_ctx saved_lan_txq_ctx;
+		struct nse_lan_txcq_ctx saved_lan_txcq_ctx;
+	};
+
 	bool need_irqll;
 	u16 irqll_msix;
 	bool already_in_irqll;
@@ -328,6 +340,7 @@ struct nse_devargs {
 	bool lan_tx_use_cq_for_vf;
 	bool bypass_sched;
 	u32 sch_tree_scheme;
+	u32 lan_desc_cache;
 };
 
 /* Bus parameters */
-- 
2.51.0


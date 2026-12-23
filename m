Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE493606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 03:04:44 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B19F440256;
	Wed, 23 Dec 2026 04:04:15 +0100 (CET)
Received: from out28-146.mail.aliyun.com (out28-146.mail.aliyun.com
 [115.124.28.146])
 by mails.dpdk.org (Postfix) with ESMTPS id 6FAC14018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 04:04:11 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0104889-0.00348471-0.986026;
 FP=13724278124992532078|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033032106048; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUACapG_1797995047; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUACapG_1797995047 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 11:04:07 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v7 04/12] net/nbl: add draco channel layer
Date: Wed, 23 Dec 2026 11:03:47 +0800
Message-ID: <20261223030356.1763796-5-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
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

Use common channel initialization and removal callbacks for Leonis
and draco, and remove the Leonis-specific management wrapper.

Add draco mailbox descriptor layouts and select descriptor field
access using the product type in the channel manager. Both native
mailbox and userdev channels use that field to select the layout.
Preserve the Leonis descriptor layout and existing ACK synchronization.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_core.c                    |   6 +-
 drivers/net/nbl/nbl_hw/nbl_channel.c          | 126 +++++++++++-------
 drivers/net/nbl/nbl_hw/nbl_channel.h          |  53 ++++++--
 drivers/net/nbl/nbl_include/nbl_def_channel.h |   4 +-
 4 files changed, 125 insertions(+), 64 deletions(-)

diff --git a/drivers/net/nbl/nbl_core.c b/drivers/net/nbl/nbl_core.c
index 3a79b362f1..9a6faf084e 100644
--- a/drivers/net/nbl/nbl_core.c
+++ b/drivers/net/nbl/nbl_core.c
@@ -10,12 +10,14 @@ const struct nbl_product_core_ops nbl_product_core_ops[NBL_PRODUCT_MAX] = {
 		.hw_remove	= nbl_hw_remove_snic,
 		.res_init	= nbl_res_init_leonis,
 		.res_remove	= nbl_res_remove_leonis,
-		.chan_init	= nbl_chan_init_leonis,
-		.chan_remove	= nbl_chan_remove_leonis,
+		.chan_init	= nbl_chan_init,
+		.chan_remove	= nbl_chan_remove,
 	},
 	[NBL_DRACO_TYPE] = {
 		.hw_init	= nbl_hw_init_snic,
 		.hw_remove	= nbl_hw_remove_snic,
+		.chan_init	= nbl_chan_init,
+		.chan_remove	= nbl_chan_remove,
 	},
 };
 
diff --git a/drivers/net/nbl/nbl_hw/nbl_channel.c b/drivers/net/nbl/nbl_hw/nbl_channel.c
index c08269ff3d..0408919eeb 100644
--- a/drivers/net/nbl/nbl_hw/nbl_channel.c
+++ b/drivers/net/nbl/nbl_hw/nbl_channel.c
@@ -4,6 +4,25 @@
 
 #include "nbl_channel.h"
 
+static_assert(sizeof(struct nbl_chan_tx_desc) == 64 &&
+	      offsetof(struct nbl_chan_tx_desc, msg_type) == 18 &&
+	      offsetof(struct nbl_chan_tx_desc, data) == 20 &&
+	      offsetof(struct nbl_chan_tx_desc, msgid) == 36,
+	      "Invalid mailbox Tx descriptor layout");
+static_assert(offsetof(struct nbl_chan_tx_desc, buf_len) == 8 &&
+	      offsetof(struct nbl_chan_tx_desc, buf_addr) == 10 &&
+	      offsetof(struct nbl_chan_tx_desc, buf_addr_v2) == 8 &&
+	      offsetof(struct nbl_chan_tx_desc, buf_len_v2) == 16,
+	      "Invalid mailbox Tx buffer layout");
+static_assert(sizeof(struct nbl_chan_rx_desc) == 16 &&
+	      offsetof(struct nbl_chan_rx_desc, buf_addr) == 8,
+	      "Invalid mailbox Rx descriptor layout");
+static_assert(offsetof(struct nbl_chan_rx_desc, buf_len) == 2 &&
+	      offsetof(struct nbl_chan_rx_desc, buf_id) == 6 &&
+	      offsetof(struct nbl_chan_rx_desc, buf_id_v2) == 2 &&
+	      offsetof(struct nbl_chan_rx_desc, buf_len_v2) == 4,
+	      "Invalid mailbox Rx buffer layout");
+
 static int nbl_chan_send_ack(void *priv, struct nbl_chan_ack_info *chan_ack);
 static void nbl_chan_set_queue_state(void *priv, enum nbl_chan_queue_state state, u8 set);
 
@@ -153,6 +172,15 @@ do {											\
 							_tail_ptr, _qid);		\
 } while (0)
 
+static void nbl_chan_set_rx_desc(struct nbl_chan_rx_desc *desc,
+				enum nbl_product_type product_type,
+				uint64_t buf_addr, uint32_t buf_len)
+{
+	desc->flags = NBL_CHAN_RX_DESC_AVAIL;
+	desc->buf_addr = buf_addr;
+	NBL_CHAN_DESC_W(product_type, desc, buf_len, buf_len);
+}
+
 static int nbl_chan_prepare_rx_bufs(struct nbl_channel_mgt *chan_mgt,
 				    union nbl_chan_info *chan_info)
 {
@@ -160,6 +188,7 @@ static int nbl_chan_prepare_rx_bufs(struct nbl_channel_mgt *chan_mgt,
 	struct nbl_chan_ring *rxq = &chan_info->mailbox.rxq;
 	struct nbl_chan_rx_desc *desc;
 	void *hw_priv;
+	uint64_t buf_addr;
 	u16 rx_tail_ptr;
 	u32 retry_times = 0;
 	u16 i;
@@ -167,9 +196,9 @@ static int nbl_chan_prepare_rx_bufs(struct nbl_channel_mgt *chan_mgt,
 	hw_ops = NBL_CHAN_MGT_TO_HW_OPS(chan_mgt);
 	desc = rxq->desc;
 	for (i = 0; i < chan_info->mailbox.num_rxq_entries - 1; i++) {
-		desc[i].flags = NBL_CHAN_RX_DESC_AVAIL;
-		desc[i].buf_addr = rxq->buf_mem.pa + (u64)i * (u64)chan_info->mailbox.rxq_buf_size;
-		desc[i].buf_len = chan_info->mailbox.rxq_buf_size;
+		buf_addr = rxq->buf_mem.pa + (u64)i * chan_info->mailbox.rxq_buf_size;
+		nbl_chan_set_rx_desc(&desc[i], chan_mgt->product_type, buf_addr,
+				     chan_info->mailbox.rxq_buf_size);
 	}
 
 	rxq->next_to_clean = 0;
@@ -238,8 +267,7 @@ static int nbl_chan_kick_tx_ring(struct nbl_channel_mgt *chan_mgt,
 			NBL_UPDATE_QUEUE_TAIL_PTR(hw_ops, chan_mgt, txq->tail_ptr, NBL_MB_TX_QID);
 
 		if (i == NBL_CHAN_TX_WAIT_TIMES) {
-			NBL_LOG(ERR, "chan send message type: %d timeout",
-				tx_desc->msg_type);
+			NBL_LOG(ERR, "chan send message type: %d timeout", tx_desc->msg_type);
 			return -1;
 		}
 	}
@@ -295,7 +323,7 @@ static void nbl_chan_recv_ack_msg(void *priv, uint16_t srcid, uint16_t msgid,
 	if (wait_head->ack_err >= 0 && (data_len > 3 * sizeof(uint32_t))) {
 		/* the mailbox msg parameter structure may change */
 		if (data_len - 3 * sizeof(uint32_t) != wait_head->ack_data_len)
-			NBL_LOG(INFO, "payload_len does not match ack_len!,"
+			NBL_LOG(DEBUG, "payload_len does not match ack_len!,"
 				" srcid:%u, msgtype:%u, msgid:%u, ack_msgid %u,"
 				" data_len:%u, ack_data_len:%u",
 				srcid, ack_msgtype, msgid,
@@ -328,11 +356,11 @@ static void nbl_chan_recv_msg(struct nbl_channel_mgt *chan_mgt, void *data)
 	}
 
 	if (tx_desc->data_len) {
-		payload = (void *)tx_desc->data;
+		payload = tx_desc->data;
 		payload_len = tx_desc->data_len;
 	} else {
 		payload = (void *)(tx_desc + 1);
-		payload_len = tx_desc->buf_len;
+		payload_len = NBL_CHAN_DESC_R(chan_mgt->product_type, tx_desc, buf_len);
 	}
 
 	msg_handler = &chan_mgt->msg_handler[msg_type];
@@ -352,6 +380,7 @@ static void nbl_chan_advance_rx_ring(struct nbl_channel_mgt *chan_mgt,
 {
 	const struct nbl_hw_ops *hw_ops;
 	struct nbl_chan_rx_desc *rx_desc;
+	uint64_t buf_addr;
 	u16 next_to_use;
 
 	hw_ops = NBL_CHAN_MGT_TO_HW_OPS(chan_mgt);
@@ -359,10 +388,9 @@ static void nbl_chan_advance_rx_ring(struct nbl_channel_mgt *chan_mgt,
 	next_to_use = rxq->next_to_use;
 	rx_desc = NBL_CHAN_RX_DESC(rxq, next_to_use);
 
-	rx_desc->flags = NBL_CHAN_RX_DESC_AVAIL;
-	rx_desc->buf_addr = rxq->buf_mem.pa +
-				(u64)chan_info->mailbox.rxq_buf_size * (u64)next_to_use;
-	rx_desc->buf_len = chan_info->mailbox.rxq_buf_size;
+	buf_addr = rxq->buf_mem.pa + (u64)next_to_use * chan_info->mailbox.rxq_buf_size;
+	nbl_chan_set_rx_desc(rx_desc, chan_mgt->product_type, buf_addr,
+			     chan_info->mailbox.rxq_buf_size);
 
 	rte_wmb();
 	rxq->next_to_use++;
@@ -400,14 +428,16 @@ static void nbl_chan_clean_queue(void *priv)
 	rxq->next_to_clean = next_to_clean;
 }
 
-static uint16_t nbl_chan_update_txqueue(union nbl_chan_info *chan_info,
+static uint16_t nbl_chan_update_txqueue(struct nbl_channel_mgt *chan_mgt,
 					uint16_t dstid,
 					enum nbl_chan_msg_type msg_type,
 					void *arg, size_t arg_len)
 {
+	union nbl_chan_info *chan_info = NBL_CHAN_MGT_TO_CHAN_INFO(chan_mgt);
 	struct nbl_chan_ring *txq;
 	struct nbl_chan_tx_desc *tx_desc;
 	struct nbl_chan_waitqueue_head *wait_head;
+	enum nbl_product_type product_type = chan_mgt->product_type;
 	uint64_t pa;
 	void *va;
 	uint16_t next_to_use;
@@ -438,12 +468,12 @@ static uint16_t nbl_chan_update_txqueue(union nbl_chan_info *chan_info,
 
 	if (arg_len > NBL_CHAN_TX_DESC_EMBEDDED_DATA_LEN) {
 		memcpy(va, arg, arg_len);
-		tx_desc->buf_addr = pa;
-		tx_desc->buf_len = arg_len;
+		NBL_CHAN_DESC_W(product_type, tx_desc, buf_addr, pa);
+		NBL_CHAN_DESC_W(product_type, tx_desc, buf_len, arg_len);
 		tx_desc->data_len = 0;
 	} else {
 		memcpy(tx_desc->data, arg, arg_len);
-		tx_desc->buf_len = 0;
+		NBL_CHAN_DESC_W(product_type, tx_desc, buf_len, 0);
 		tx_desc->data_len = arg_len;
 	}
 	tx_desc->flags = NBL_CHAN_TX_DESC_AVAIL;
@@ -473,7 +503,7 @@ static int nbl_chan_send_msg(void *priv, struct nbl_chan_send_info *chan_send)
 	chan_info = NBL_CHAN_MGT_TO_CHAN_INFO(chan_mgt);
 
 	rte_spinlock_lock(&chan_info->mailbox.txq_lock);
-	msgid = nbl_chan_update_txqueue(chan_info, chan_send->dstid,
+	msgid = nbl_chan_update_txqueue(chan_mgt, chan_send->dstid,
 					chan_send->msg_type,
 					chan_send->arg, chan_send->arg_len);
 
@@ -926,7 +956,7 @@ static void nbl_chan_remove_state_bitmap(void *priv)
 }
 
 static int nbl_chan_setup_chan_mgt(struct nbl_adapter *adapter,
-				   struct nbl_channel_mgt_leonis **chan_mgt_leonis)
+				   struct nbl_channel_mgt **chan_mgt)
 {
 	struct nbl_hw_ops_tbl *hw_ops_tbl;
 	union nbl_chan_info *mailbox;
@@ -934,20 +964,21 @@ static int nbl_chan_setup_chan_mgt(struct nbl_adapter *adapter,
 
 	hw_ops_tbl = NBL_ADAPTER_TO_HW_OPS_TBL(adapter);
 
-	*chan_mgt_leonis = rte_zmalloc("nbl_chan_mgt", sizeof(struct nbl_channel_mgt_leonis), 0);
-	if (!*chan_mgt_leonis)
-		goto alloc_channel_mgt_leonis_fail;
+	*chan_mgt = rte_zmalloc("nbl_chan_mgt", sizeof(struct nbl_channel_mgt), 0);
+	if (!*chan_mgt)
+		goto alloc_channel_mgt_fail;
 
-	(*chan_mgt_leonis)->chan_mgt.hw_ops_tbl = hw_ops_tbl;
+	(*chan_mgt)->hw_ops_tbl = hw_ops_tbl;
+	(*chan_mgt)->product_type = adapter->caps.product_type;
 
 	mailbox = rte_zmalloc("nbl_mailbox", sizeof(union nbl_chan_info), 0);
 	if (!mailbox)
 		goto alloc_mailbox_fail;
 
-	NBL_CHAN_MGT_TO_CHAN_INFO(&(*chan_mgt_leonis)->chan_mgt) = mailbox;
-	NBL_CHAN_MGT_TO_COMMON(&(*chan_mgt_leonis)->chan_mgt) = &adapter->common;
+	NBL_CHAN_MGT_TO_CHAN_INFO(*chan_mgt) = mailbox;
+	NBL_CHAN_MGT_TO_COMMON(*chan_mgt) = &adapter->common;
 
-	ret = nbl_chan_init_state_bitmap(*chan_mgt_leonis);
+	ret = nbl_chan_init_state_bitmap(*chan_mgt);
 	if (ret)
 		goto state_bitmap_init_fail;
 
@@ -956,17 +987,18 @@ static int nbl_chan_setup_chan_mgt(struct nbl_adapter *adapter,
 state_bitmap_init_fail:
 	rte_free(mailbox);
 alloc_mailbox_fail:
-	rte_free(*chan_mgt_leonis);
-alloc_channel_mgt_leonis_fail:
+	rte_free(*chan_mgt);
+	*chan_mgt = NULL;
+alloc_channel_mgt_fail:
 	return -ENOMEM;
 }
 
-static void nbl_chan_remove_chan_mgt(struct nbl_channel_mgt_leonis **chan_mgt_leonis)
+static void nbl_chan_remove_chan_mgt(struct nbl_channel_mgt **chan_mgt)
 {
-	nbl_chan_remove_state_bitmap(*chan_mgt_leonis);
-	rte_free(NBL_CHAN_MGT_TO_CHAN_INFO(&(*chan_mgt_leonis)->chan_mgt));
-	rte_free(*chan_mgt_leonis);
-	*chan_mgt_leonis = NULL;
+	nbl_chan_remove_state_bitmap(*chan_mgt);
+	rte_free(NBL_CHAN_MGT_TO_CHAN_INFO(*chan_mgt));
+	rte_free(*chan_mgt);
+	*chan_mgt = NULL;
 }
 
 static void nbl_chan_remove_ops(struct nbl_channel_ops_tbl **chan_ops_tbl)
@@ -976,7 +1008,7 @@ static void nbl_chan_remove_ops(struct nbl_channel_ops_tbl **chan_ops_tbl)
 }
 
 static int nbl_chan_setup_ops(struct nbl_channel_ops_tbl **chan_ops_tbl,
-			      struct nbl_channel_mgt_leonis *chan_mgt_leonis)
+			      struct nbl_channel_mgt *chan_mgt)
 {
 	struct nbl_common_info *common;
 
@@ -984,54 +1016,54 @@ static int nbl_chan_setup_ops(struct nbl_channel_ops_tbl **chan_ops_tbl,
 	if (!*chan_ops_tbl)
 		return -ENOMEM;
 
-	common = NBL_CHAN_MGT_TO_COMMON(&chan_mgt_leonis->chan_mgt);
+	common = NBL_CHAN_MGT_TO_COMMON(chan_mgt);
 	if (NBL_IS_NOT_COEXISTENCE(common))
 		NBL_CHAN_OPS_TBL_TO_OPS(*chan_ops_tbl) = &nbl_chan_ops;
 	else
 		NBL_CHAN_OPS_TBL_TO_OPS(*chan_ops_tbl) = &nbl_userdev_ops;
-	NBL_CHAN_OPS_TBL_TO_PRIV(*chan_ops_tbl) = chan_mgt_leonis;
+	NBL_CHAN_OPS_TBL_TO_PRIV(*chan_ops_tbl) = chan_mgt;
 
-	chan_mgt_leonis->chan_mgt.msg_handler[NBL_CHAN_MSG_ACK].func = nbl_chan_recv_ack_msg;
-	chan_mgt_leonis->chan_mgt.msg_handler[NBL_CHAN_MSG_ACK].priv = chan_mgt_leonis;
+	chan_mgt->msg_handler[NBL_CHAN_MSG_ACK].func = nbl_chan_recv_ack_msg;
+	chan_mgt->msg_handler[NBL_CHAN_MSG_ACK].priv = chan_mgt;
 
 	return 0;
 }
 
-int nbl_chan_init_leonis(void *p)
+int nbl_chan_init(void *p)
 {
 	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
-	struct nbl_channel_mgt_leonis **chan_mgt_leonis;
+	struct nbl_channel_mgt **chan_mgt;
 	struct nbl_channel_ops_tbl **chan_ops_tbl;
 	int ret = 0;
 
-	chan_mgt_leonis = (struct nbl_channel_mgt_leonis **)&NBL_ADAPTER_TO_CHAN_MGT(adapter);
+	chan_mgt = (struct nbl_channel_mgt **)&NBL_ADAPTER_TO_CHAN_MGT(adapter);
 	chan_ops_tbl = &NBL_ADAPTER_TO_CHAN_OPS_TBL(adapter);
 
-	ret = nbl_chan_setup_chan_mgt(adapter, chan_mgt_leonis);
+	ret = nbl_chan_setup_chan_mgt(adapter, chan_mgt);
 	if (ret)
 		goto setup_mgt_fail;
 
-	ret = nbl_chan_setup_ops(chan_ops_tbl, *chan_mgt_leonis);
+	ret = nbl_chan_setup_ops(chan_ops_tbl, *chan_mgt);
 	if (ret)
 		goto setup_ops_fail;
 
 	return 0;
 
 setup_ops_fail:
-	nbl_chan_remove_chan_mgt(chan_mgt_leonis);
+	nbl_chan_remove_chan_mgt(chan_mgt);
 setup_mgt_fail:
 	return ret;
 }
 
-void nbl_chan_remove_leonis(void *p)
+void nbl_chan_remove(void *p)
 {
 	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
-	struct nbl_channel_mgt_leonis **chan_mgt_leonis;
+	struct nbl_channel_mgt **chan_mgt;
 	struct nbl_channel_ops_tbl **chan_ops_tbl;
 
-	chan_mgt_leonis = (struct nbl_channel_mgt_leonis **)&NBL_ADAPTER_TO_CHAN_MGT(adapter);
+	chan_mgt = (struct nbl_channel_mgt **)&NBL_ADAPTER_TO_CHAN_MGT(adapter);
 	chan_ops_tbl = &NBL_ADAPTER_TO_CHAN_OPS_TBL(adapter);
 
-	nbl_chan_remove_chan_mgt(chan_mgt_leonis);
+	nbl_chan_remove_chan_mgt(chan_mgt);
 	nbl_chan_remove_ops(chan_ops_tbl);
 }
diff --git a/drivers/net/nbl/nbl_hw/nbl_channel.h b/drivers/net/nbl/nbl_hw/nbl_channel.h
index 21fce7478d..f17229e8da 100644
--- a/drivers/net/nbl/nbl_hw/nbl_channel.h
+++ b/drivers/net/nbl/nbl_hw/nbl_channel.h
@@ -21,6 +21,24 @@
 #define NBL_CHAN_RX_DESC(rx_ring, i) \
 	(&(((struct nbl_chan_rx_desc *)((rx_ring)->desc))[i]))
 
+/* Use these accessors for fields whose offsets differ between products. */
+#define NBL_CHAN_DESC_R(product_type, desc, field) \
+	({ \
+		typeof(desc) _desc = (desc); \
+		(product_type) == NBL_LEONIS_TYPE ? \
+			_desc->NBL_NAME(field) : _desc->NBL_NAME(field##_v2); \
+	})
+
+#define NBL_CHAN_DESC_W(product_type, desc, field, value) \
+	do { \
+		typeof(value) _value = (value); \
+		typeof(desc) _desc = (desc); \
+		if ((product_type) == NBL_LEONIS_TYPE) \
+			_desc->NBL_NAME(field) = _value; \
+		else \
+			_desc->NBL_NAME(field##_v2) = _value; \
+	} while (0)
+
 #define NBL_CHAN_QUEUE_LEN			64
 #define NBL_CHAN_BUF_LEN			4096
 
@@ -54,18 +72,34 @@ struct __rte_packed_begin nbl_chan_tx_desc {
 	uint16_t srcid;
 	uint16_t dstid;
 	uint16_t data_len;
-	uint16_t buf_len;
-	uint64_t buf_addr;
+	union {
+		struct __rte_packed_begin {
+			uint16_t buf_len;
+			uint64_t buf_addr;
+		} __rte_packed_end;
+		struct __rte_packed_begin {
+			uint64_t buf_addr_v2;
+			uint16_t buf_len_v2;
+		} __rte_packed_end;
+	};
 	uint16_t msg_type;
-	uint8_t data[16];
+	uint8_t data[NBL_CHAN_TX_DESC_EMBEDDED_DATA_LEN];
 	uint16_t msgid;
 	uint8_t rsv[26];
 } __rte_packed_end;
 
 struct __rte_packed_begin nbl_chan_rx_desc {
 	uint16_t flags;
-	uint32_t buf_len;
-	uint16_t buf_id;
+	union {
+		struct __rte_packed_begin {
+			uint32_t buf_len;
+			uint16_t buf_id;
+		} __rte_packed_end;
+		struct __rte_packed_begin {
+			uint16_t buf_id_v2;
+			uint32_t buf_len_v2;
+		} __rte_packed_end;
+	};
 	uint64_t buf_addr;
 } __rte_packed_end;
 
@@ -121,6 +155,7 @@ struct nbl_chan_msg_handler {
 
 struct nbl_channel_mgt {
 	uint32_t mode;
+	enum nbl_product_type product_type;
 	struct nbl_common_info *common;
 	struct nbl_hw_ops_tbl *hw_ops_tbl;
 	union nbl_chan_info *chan_info;
@@ -128,12 +163,4 @@ struct nbl_channel_mgt {
 	enum nbl_chan_state state;
 };
 
-/* Mgt structure for each product.
- * Every individual mgt must have the common mgt as its first member, and contains its unique
- * data structure in the reset of it.
- */
-struct nbl_channel_mgt_leonis {
-	struct nbl_channel_mgt chan_mgt;
-};
-
 #endif
diff --git a/drivers/net/nbl/nbl_include/nbl_def_channel.h b/drivers/net/nbl/nbl_include/nbl_def_channel.h
index 257c81e01e..9e36dfabdd 100644
--- a/drivers/net/nbl/nbl_include/nbl_def_channel.h
+++ b/drivers/net/nbl/nbl_include/nbl_def_channel.h
@@ -464,7 +464,7 @@ struct nbl_channel_ops_tbl {
 	void *priv;
 };
 
-int nbl_chan_init_leonis(void *p);
-void nbl_chan_remove_leonis(void *p);
+int nbl_chan_init(void *p);
+void nbl_chan_remove(void *p);
 
 #endif
-- 
2.53.0


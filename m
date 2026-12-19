Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E732606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:27 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E9D6E40B9E;
	Sat, 19 Dec 2026 11:22:45 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id 58570406B8
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:42 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675737tff196a87
X-QQ-Originating-IP: ShSg6nD1jRaWv7mBL0EyoFYzoTbd90LhjSmFw7WuXfI=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:16 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15584124371358829134
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 19/26] net/rnpgbe: configure RSS and RETA
Date: Sat, 19 Dec 2026 18:21:22 +0800
Message-ID: <7347B6E784C53643+20261219102129.927297-20-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MHAMmLg4tmnV9VKQWiYMlvdDQaPi89FMJmTD+KR5hKOB04CwsJRZKp+5
 EPdPS04YDrmuAAVyJ+Mo/wZClECPOfDqEeXZ6hugktYYjxvtf7F3D/L4r+yh361UUYR6ZRn
 DWeE14y0CHrmlfMkeAjhUvAbuTfgGhpJC5H6t4NKQz1BWojVcAyGsUPNb0u5Zl5TAZMqH9y
 daudDULH9L314ouNGp9aqpc5v4LgGy/Ifg1vooaancfnOuJVATTUfI44OhT68wuBv+DTqNK
 FLpBJs7eTtaHdx5QNJDbCZd+G3mcC7qq7WcC05jIVotRwyw9GNdTz/wc+W4dEmMTiHKWxDB
 XLsmMMBdd7G4neYy7EXNWM73W/4jX0GRnoLfXVkFt8seFRhTG+Bi8rSdeqCpzD8EuaGXmug
 9r6k7drpyAlou0DEpiTS7VEfLBfPuOa3ycSMxnPNn9RSMO6D9ygstUOdraKKbd7APrLG5gt
 RUEXSNZwndLWIgUXohawaQmdtErHm3u/670NsXSGX3HAfDAUfnFYXZTLiKjRfmAKVXh3aRj
 r8Cdb9AXMq7hdhgFJl527tVVvYLzoL6l9V++p1X4e+y59ZX/wZj2N5XqYhR7oWmUTvUf3/P
 GTROyjy1Rw+1tCd0XxQYPjHonS9TB48dr88PKuEr83cRhIKJPDYsI8GDFHJocpe8NLtAjCX
 xKHAOn7lCsSKFD7fJWN7L5RXpxoRiVdevALP5DyK4x8vtv2ExhwmkpWpf6lT2lfrkNjAMt9
 bFrvhwHkRj5r+G1gFalzxz+sFW4t1H6AYjqwhcyIgW5iGU1l26cdPfGo1S6z8a6tCBK15h8
 pbliPEgDo9WyQM0QvRsNKjUZLY1Fup0Oj7DOieQXaP52iKJgK9OkCtqF0tYyJh+ScSonltH
 SOGsplAuo+M1czkMwBc0czaVD+gEh65FxT6CL+ixOShJAWn+E4orfrgyzrJaCZjYSkBY/yC
 gklsOgcCwdrUH9gXNAIQQ0coqLv15aD7jpruLaKAsKtOqUTm4xn0a/Ry/RFoyXF2Aeq3uF+
 T4IQjdrRzR571aoE21uCtICnBP5qkhfS/qJzoF50JiwApCwfqz3RtMl0EpxkdWIDxK5FSk9
 9b7JTLgBN6E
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

Copy the RSS key during configuration so that start does not depend
on application storage. Rebuild the default table before a partial
update if the number of Rx queues has changed.

Publish each Rx queue hash mask atomically for runtime updates.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |   3 +
 doc/guides/nics/rnpgbe.rst          |  13 +++
 drivers/net/rnpgbe/rnpgbe.h         |   5 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 172 +++++++++++++++++++++++++++-
 drivers/net/rnpgbe/rnpgbe_rxtx.c    |  50 ++++++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h    |   9 ++
 6 files changed, 251 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 66864785c0..bdab3cefd3 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -14,4 +14,7 @@ Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
 Multicast MAC filter = Y
+RSS hash             = Y
+RSS key update       = Y
+RSS reta update      = Y
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 0bc0ed35a8..4b58721f73 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -58,6 +58,19 @@ allows restart with the existing configuration.
 During probe, the PMD discovers the permanent MAC address and the initial
 link state reported by firmware.
 
+RSS configuration supports a 40-byte hash key and a 128-entry redirection
+table. Supported RSS input types include IPv4 and IPv6 base, fragmented, and
+other traffic, and non-fragmented TCP, UDP, and SCTP traffic. The PMD exposes
+the default and Toeplitz modes, as well as symmetric Toeplitz and symmetric
+Toeplitz sort. MRQC bit 14 enables symmetric Toeplitz by XORing the source and
+destination IP addresses and ports; bit 15 enables symmetric Toeplitz sort by
+sorting the source and destination IP addresses and ports, then hashing them
+as minimum IP, maximum IP, minimum port, and maximum port.
+With both bits clear, RSS uses Toeplitz when an RSS input type is enabled and
+reports ``RTE_ETH_HASH_FUNCTION_DEFAULT`` when none is enabled. These modes
+are advertised through ``rte_eth_dev_info.rss_algo_capa``.
+``RTE_ETH_HASH_FUNCTION_SIMPLE_XOR`` and L2 payload hashing are not supported.
+
 The PMD supports runtime unicast and multicast MAC address filters, as well
 as promiscuous and all-multicast mode control.
 
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 0ddced4f39..20042d1f22 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -13,6 +13,7 @@
 #include <rte_thread.h>
 
 #include "base/rnpgbe_hw.h"
+#include "base/rnpgbe_rss.h"
 
 #define RNPGBE_LINK_QUERY_LIMIT 3
 
@@ -51,6 +52,10 @@ struct rnpgbe_eth_port {
 	rte_spinlock_t stats_lock;
 	uint16_t port_id;
 	struct rte_ether_addr permanent_mac_addr;
+	bool rss_reta_configured;
+	uint16_t rss_reta_queues;
+	struct rte_eth_rss_conf rss_conf;
+	uint8_t rss_key[RNPGBE_RSS_KEY_SIZE];
 };
 
 static inline uint8_t
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index cdeedd151e..aa30f93d07 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -17,6 +17,7 @@
 #include "base/rnpgbe_dma.h"
 #include "base/rnpgbe_fw.h"
 #include "base/rnpgbe_mac.h"
+#include "base/rnpgbe_rss.h"
 
 #define RNPGBE_START_LSC_DELAY_US 1000
 #define RNPGBE_MAX_RX_QUEUES 8
@@ -24,6 +25,8 @@
 #define RNPGBE_MAX_FRAME_LEN 9722
 static int rnpgbe_dev_stop(struct rte_eth_dev *dev);
 
+static int rnpgbe_rss_configure(struct rte_eth_dev *dev);
+
 static const struct {
 	uint32_t speed;
 	uint32_t fw_mode;
@@ -66,6 +69,7 @@ rnpgbe_link_advertise(const struct rnpgbe_hw *hw, uint32_t cfg, uint32_t *advert
 static int
 rnpgbe_dev_configure(struct rte_eth_dev *dev)
 {
+	const struct rte_eth_rss_conf *rss = &dev->data->dev_conf.rx_adv_conf.rss_conf;
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	const struct rte_eth_conf *conf = &dev->data->dev_conf;
 	uint32_t advertised;
@@ -77,8 +81,19 @@ rnpgbe_dev_configure(struct rte_eth_dev *dev)
 
 	if (conf->txmode.mq_mode != RTE_ETH_MQ_TX_NONE)
 		return -ENOTSUP;
-	if (conf->rxmode.mq_mode != RTE_ETH_MQ_RX_NONE)
+	if (conf->rxmode.mq_mode != RTE_ETH_MQ_RX_NONE &&
+		conf->rxmode.mq_mode != RTE_ETH_MQ_RX_RSS)
+		return -EINVAL;
+	/* The application may reuse the key buffer after configure returns. */
+	if (rss->rss_key != NULL && rss->rss_key_len != RNPGBE_RSS_KEY_SIZE)
 		return -EINVAL;
+	port->rss_conf = *rss;
+	if (rss->rss_key != NULL) {
+		memmove(port->rss_key, rss->rss_key, RNPGBE_RSS_KEY_SIZE);
+		port->rss_conf.rss_key = port->rss_key;
+	} else {
+		port->rss_conf.rss_key_len = 0;
+	}
 
 	return 0;
 }
@@ -557,6 +572,9 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 		if (ret != 0)
 			goto stop_tx;
 	}
+	ret = rnpgbe_rss_configure(dev);
+	if (ret != 0)
+		goto stop_tx;
 	ret = rnpgbe_speed_link_setup(dev);
 	if (ret != 0)
 		goto stop_tx;
@@ -639,6 +657,7 @@ rnpgbe_dev_stop(struct rte_eth_dev *dev)
 int
 rnpgbe_pmd_close(struct rte_eth_dev *dev)
 {
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	uint16_t queue_id;
 	int ret;
 
@@ -663,6 +682,8 @@ rnpgbe_pmd_close(struct rte_eth_dev *dev)
 		dev->data->tx_queues[queue_id] = NULL;
 	}
 	dev->data->nb_tx_queues = 0;
+	port->rss_reta_configured = false;
+	port->rss_reta_queues = 0;
 
 	return 0;
 }
@@ -793,6 +814,146 @@ rnpgbe_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 	qinfo->conf.offloads = txq->offloads;
 }
 
+static int
+rnpgbe_rss_hash_update(struct rte_eth_dev *dev,
+		struct rte_eth_rss_conf *rss_conf)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t reta[RNPGBE_RSS_RETA_SIZE];
+	uint16_t queue_id;
+	int ret;
+
+	ret = rnpgbe_rss_hash_update_hw(&port->hw, rss_conf->algorithm,
+		rss_conf->rss_key,
+		rss_conf->rss_key_len, rss_conf->rss_hf);
+	if (ret != 0)
+		return ret;
+	if (rss_conf->rss_key != NULL) {
+		if (rss_conf->rss_key != port->rss_key)
+			memcpy(port->rss_key, rss_conf->rss_key,
+				RNPGBE_RSS_KEY_SIZE);
+		port->rss_conf.rss_key = port->rss_key;
+		port->rss_conf.rss_key_len = RNPGBE_RSS_KEY_SIZE;
+	}
+	port->rss_conf.algorithm = rss_conf->algorithm;
+	port->rss_conf.rss_hf = rss_conf->rss_hf;
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+		if (rxq != NULL)
+			rte_atomic_store_explicit(&rxq->rss_hf, rss_conf->rss_hf,
+				rte_memory_order_relaxed);
+	}
+	if (rss_conf->rss_hf == 0 ||
+		dev->data->nb_rx_queues == 0 ||
+		(port->rss_reta_configured &&
+		 port->rss_reta_queues == dev->data->nb_rx_queues))
+		return 0;
+	for (queue_id = 0; queue_id < RNPGBE_RSS_RETA_SIZE; queue_id++)
+		reta[queue_id] = queue_id % dev->data->nb_rx_queues;
+	ret = rnpgbe_rss_reta_update_hw(&port->hw, reta,
+		RNPGBE_RSS_RETA_SIZE);
+	if (ret == 0) {
+		port->rss_reta_configured = true;
+		port->rss_reta_queues = dev->data->nb_rx_queues;
+	}
+
+	return ret;
+}
+
+static int
+rnpgbe_rss_configure(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_eth_rss_conf rss_conf = port->rss_conf;
+
+	if ((dev->data->dev_conf.rxmode.mq_mode &
+		RTE_ETH_MQ_RX_RSS_FLAG) == 0)
+		rss_conf.rss_hf = 0;
+
+	return rnpgbe_rss_hash_update(dev, &rss_conf);
+}
+
+static int
+rnpgbe_rss_hash_conf_get(struct rte_eth_dev *dev,
+		struct rte_eth_rss_conf *rss_conf)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_rss_hash_get_hw(&port->hw, rss_conf->rss_key,
+		rss_conf->rss_key_len, &rss_conf->rss_hf,
+		&rss_conf->algorithm);
+}
+
+static int
+rnpgbe_reta_update(struct rte_eth_dev *dev,
+		struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t reta[RNPGBE_RSS_RETA_SIZE];
+	uint16_t index;
+	uint16_t group;
+	int ret;
+
+	if (reta_conf == NULL || reta_size != RNPGBE_RSS_RETA_SIZE ||
+			dev->data->nb_rx_queues == 0)
+		return -EINVAL;
+	/* Unmasked entries must refer to the current queue configuration. */
+	if (port->rss_reta_configured &&
+			port->rss_reta_queues == dev->data->nb_rx_queues) {
+		ret = rnpgbe_rss_reta_get_hw(&port->hw, reta, reta_size);
+		if (ret != 0)
+			return ret;
+	} else {
+		for (index = 0; index < reta_size; index++)
+			reta[index] = index % dev->data->nb_rx_queues;
+	}
+	for (group = 0; group < reta_size / RTE_ETH_RETA_GROUP_SIZE; group++) {
+		for (index = 0; index < RTE_ETH_RETA_GROUP_SIZE; index++) {
+			if ((reta_conf[group].mask & RTE_BIT64(index)) == 0)
+				continue;
+			if (reta_conf[group].reta[index] >= dev->data->nb_rx_queues)
+				return -EINVAL;
+			reta[group * RTE_ETH_RETA_GROUP_SIZE + index] =
+				reta_conf[group].reta[index];
+		}
+	}
+
+	ret = rnpgbe_rss_reta_update_hw(&port->hw, reta, reta_size);
+	if (ret == 0) {
+		port->rss_reta_configured = true;
+		port->rss_reta_queues = dev->data->nb_rx_queues;
+	}
+
+	return ret;
+}
+
+static int
+rnpgbe_reta_query(struct rte_eth_dev *dev,
+		struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t reta[RNPGBE_RSS_RETA_SIZE];
+	uint16_t index;
+	uint16_t group;
+	int ret;
+
+	if (reta_conf == NULL || reta_size != RNPGBE_RSS_RETA_SIZE)
+		return -EINVAL;
+	ret = rnpgbe_rss_reta_get_hw(&port->hw, reta, reta_size);
+	if (ret != 0)
+		return ret;
+	for (group = 0; group < reta_size / RTE_ETH_RETA_GROUP_SIZE; group++) {
+		for (index = 0; index < RTE_ETH_RETA_GROUP_SIZE; index++) {
+			if (reta_conf[group].mask & RTE_BIT64(index))
+				reta_conf[group].reta[index] =
+					reta[group * RTE_ETH_RETA_GROUP_SIZE + index];
+		}
+	}
+
+	return 0;
+}
+
 static int
 rnpgbe_dev_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *addr)
 {
@@ -1004,6 +1165,11 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	info->min_rx_bufsize = RTE_ETHER_MIN_LEN;
 	info->max_mac_addrs = RNPGBE_MAC_ADDR_TABLE_SIZE;
 	info->max_hash_mac_addrs = RNPGBE_MAC_MAX_MC_ADDRS;
+	info->flow_type_rss_offloads = RNPGBE_RSS_HF_SUPPORTED;
+	info->hash_key_size = RNPGBE_RSS_KEY_SIZE;
+	info->reta_size = RNPGBE_RSS_RETA_SIZE;
+	info->rss_algo_capa = RNPGBE_RSS_ALGO_CAPA;
+	info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_RSS_HASH;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
 		RTE_ETHER_CRC_LEN;
@@ -1037,6 +1203,10 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_set_link_down = rnpgbe_dev_set_link_down,
 	.dev_infos_get = rnpgbe_dev_infos_get,
 	.link_update = rnpgbe_link_update,
+	.rss_hash_update = rnpgbe_rss_hash_update,
+	.rss_hash_conf_get = rnpgbe_rss_hash_conf_get,
+	.reta_update = rnpgbe_reta_update,
+	.reta_query = rnpgbe_reta_query,
 	.mac_addr_set = rnpgbe_dev_mac_addr_set,
 	.mac_addr_add = rnpgbe_dev_mac_addr_add,
 	.mac_addr_remove = rnpgbe_dev_mac_addr_remove,
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.c b/drivers/net/rnpgbe/rnpgbe_rxtx.c
index b45681d3cf..88505402a2 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.c
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.c
@@ -153,6 +153,9 @@ rnpgbe_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->queue_id = queue_id;
 	rxq->offloads = dev->data->dev_conf.rxmode.offloads |
 		conf->offloads;
+	if (dev->data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG)
+		rte_atomic_store_explicit(&rxq->rss_hf, port->rss_conf.rss_hf,
+			rte_memory_order_relaxed);
 	rxq->deferred_start = conf->rx_deferred_start != 0;
 	rxq->port_id = dev->data->port_id;
 	rxq->free_thresh = conf->rx_free_thresh == 0 ? RNPGBE_RX_FREE_THRESH :
@@ -653,6 +656,46 @@ rnpgbe_tx_clean(struct rnpgbe_tx_queue *txq)
 	return cleaned;
 }
 
+static inline bool
+rnpgbe_rx_rss_hash_valid(const struct rnpgbe_rx_queue *rxq,
+		uint32_t status, uint32_t ext_status)
+{
+	uint16_t cmd = status >> RNPGBE_RX_DESC_STATE_SHIFT;
+	uint16_t ext_cmd = ext_status >> RNPGBE_RX_DESC_STATE_SHIFT;
+	uint64_t ipv4_hf = RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 |
+		RTE_ETH_RSS_NONFRAG_IPV4_OTHER;
+	uint64_t ipv6_hf = RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 |
+		RTE_ETH_RSS_NONFRAG_IPV6_OTHER;
+	uint64_t flow_hf;
+	bool ipv6;
+
+	if ((ext_cmd & RNPGBE_RX_EXT_L2_VALID) == 0 ||
+		(ext_cmd & RNPGBE_RX_EXT_ARP) != 0)
+		return false;
+
+	ipv6 = (cmd & RNPGBE_RX_DESC_IPV6) != 0;
+	flow_hf = ipv6 ? ipv6_hf : ipv4_hf;
+	switch (cmd & RNPGBE_RX_DESC_L4_MASK) {
+	case RNPGBE_RX_DESC_L4_TCP:
+		flow_hf |= ipv6 ? RTE_ETH_RSS_NONFRAG_IPV6_TCP :
+			RTE_ETH_RSS_NONFRAG_IPV4_TCP;
+		break;
+	case RNPGBE_RX_DESC_L4_UDP:
+		flow_hf |= ipv6 ? RTE_ETH_RSS_NONFRAG_IPV6_UDP :
+			RTE_ETH_RSS_NONFRAG_IPV4_UDP;
+		break;
+	case RNPGBE_RX_DESC_L4_SCTP:
+		flow_hf |= ipv6 ? RTE_ETH_RSS_NONFRAG_IPV6_SCTP :
+			RTE_ETH_RSS_NONFRAG_IPV4_SCTP;
+		break;
+	default:
+		break;
+	}
+
+	return (rxq->offloads & RTE_ETH_RX_OFFLOAD_RSS_HASH) != 0 &&
+		(rte_atomic_load_explicit(&rxq->rss_hf, rte_memory_order_relaxed) & flow_hf) != 0;
+}
+
 uint16_t
 rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 {
@@ -662,6 +705,8 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 	struct rte_mbuf *replacement;
 	rte_iova_t iova;
 	uint32_t status;
+	uint32_t ext_status;
+	uint32_t rss_hash;
 	uint16_t count = 0;
 	uint16_t index;
 	uint16_t length;
@@ -677,6 +722,7 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			break;
 		/* Observe descriptor contents after the device completion write. */
 		rte_io_rmb();
+		ext_status = rte_le_to_cpu_32(desc->write.ext_vlan_cmd);
 
 		replacement = rte_pktmbuf_alloc(rxq->mb_pool);
 		if (replacement == NULL) {
@@ -689,6 +735,7 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			rnpgbe_count(&rxq->errors, 1);
 			break;
 		}
+		rss_hash = rte_le_to_cpu_32(desc->write.rss_hash);
 		mbuf = rxq->sw_ring[index];
 		rxq->sw_ring[index] = replacement;
 		desc->write.vlan_cmd = 0;
@@ -723,6 +770,9 @@ rnpgbe_rx_burst(void *queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			goto next;
 		rxq->partial_first->nb_segs = rxq->partial_segs;
 		rxq->partial_first->port = rxq->port_id;
+		rxq->partial_first->hash.rss = rss_hash;
+		if (rnpgbe_rx_rss_hash_valid(rxq, status, ext_status))
+			rxq->partial_first->ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
 		rx_pkts[count++] = rxq->partial_first;
 		rnpgbe_count(&rxq->packets, 1);
 		rnpgbe_count(&rxq->bytes, rxq->partial_first->pkt_len);
diff --git a/drivers/net/rnpgbe/rnpgbe_rxtx.h b/drivers/net/rnpgbe/rnpgbe_rxtx.h
index d1cf359ebe..c9bba76fd8 100644
--- a/drivers/net/rnpgbe/rnpgbe_rxtx.h
+++ b/drivers/net/rnpgbe/rnpgbe_rxtx.h
@@ -21,6 +21,14 @@
 
 #define RNPGBE_RX_DESC_EOP	(UINT32_C(1) << 16)
 #define RNPGBE_RX_DESC_DONE	(UINT32_C(1) << 17)
+#define RNPGBE_RX_DESC_STATE_SHIFT	16
+#define RNPGBE_RX_DESC_IPV6	(UINT32_C(1) << 5)
+#define RNPGBE_RX_DESC_L4_TCP	(UINT32_C(1) << 6)
+#define RNPGBE_RX_DESC_L4_SCTP	(UINT32_C(2) << 6)
+#define RNPGBE_RX_DESC_L4_UDP	(UINT32_C(3) << 6)
+#define RNPGBE_RX_DESC_L4_MASK	(UINT32_C(3) << 6)
+#define RNPGBE_RX_EXT_L2_VALID	(UINT32_C(1) << 2)
+#define RNPGBE_RX_EXT_ARP	(UINT32_C(1) << 4)
 
 #define RNPGBE_RX_FREE_THRESH	32
 #define RNPGBE_TX_FREE_THRESH	32
@@ -86,6 +94,7 @@ struct rnpgbe_rx_queue {
 	struct rte_mbuf *partial_first;
 	struct rte_mbuf *partial_last;
 	uint64_t offloads;
+	__rte_atomic uint64_t rss_hf;
 	struct rnpgbe_counter packets;
 	struct rnpgbe_counter bytes;
 	struct rnpgbe_counter errors;
-- 
2.43.0


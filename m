Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB4606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:24:06 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 02AC640E20;
	Sat, 19 Dec 2026 11:22:34 +0100 (CET)
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by mails.dpdk.org (Postfix) with ESMTPS id 7448C40A6B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:31 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675731td5eadb16
X-QQ-Originating-IP: 0RKo5immOx4MCYEBl0LARjzTnQ2dtfK/N24D3mdglR8=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:09 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4912559450191922901
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 16/26] net/rnpgbe: add receive address filtering
Date: Sat, 19 Dec 2026 18:21:19 +0800
Message-ID: <9A64D78020F7C06E+20261219102129.927297-17-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OFelQXFBryTbQlMB2FOovGH1LReZVTIbIbGLkPimSSQdp2bpoOXkGPNo
 rnviX8kr9oyTkaMOh0hxSdMftIlyMmQUhYU07R0xSuEf0UfqLJ225TUyPzNzl3l7CbMH83q
 SsyovMFTz9x7V+uWnOeDY3pwQuVI0sVl4lNeBQko+ovHX0/x6mG2O8ExeEOKSZUcnaLBxrB
 bgtRi++J54MMZLmAnVtn2fklb6pAd0S73BkLpEUxuFG6QhsoFyRBV4ayZQKR2pnqvdPHXzT
 oplQkD71YGjtqY0aqCWZDyHXswDZegMT+b7vvHztAIV4wEj4Sp73FjmFLyUjL8oG3/szfMF
 xEBLrpRKsp7L+YhWWjDC9TeF5RXw3GqbdoLbhrNrU3MH5MHRX0es9cOwg26Gr/LZnK3IhfF
 KFBQkOLKG0iL5fWATD2HBngg7J0EyjRAPI7ZZFeGcd1r5jhILguPDp6DbuvXUDPo5ml2M0h
 ABc985vMDUxTpHkXLymkBBSZs2BRPC/cls8RobpR2AGawh6cR6w3X5XJN27riZQfhNydS1x
 ltWafxVt9JKSKv8mK/K0PQM6XiHwnkpkX1CFat3USDdCp1+PtkFxNO0lLaw4Ym6HDSEh0py
 U5r2OBw4EVIGJd6GlNCqPePfgimbfcQ+YweWuX+lIesDU3yJCF16lShNkJqYECd+p7eDp8M
 lfAd+2cCoGfW8KD9kZo7MCMzuTPnqPJwQTJgvAurLcRShA3dSw3Yyc+NIRNMla3lqB39Dzs
 cuHrSeJz7d4Z6uh/X1I0hZtJWFnRzy9+q/+8GJNm8RFb7mQNiV7YzV9LWZaIks2gUUPJxpw
 X10ENKKxTD3H7Rv4Un8pu4X4dDFFXgOSoWoPsT6TR+to26sSetwE6vPbFOAVgbyxzKk3aes
 KjDvsmfK5wnF/j7Xqtj4LZfRPea3uXe+LXwUAYI89L80j58vWzUD3FOaNhozvOikqFUa83P
 24UGVtCil2gMH8sW2JSQ3T6yivNlzizj7zkXtxyoZU+iE7ZNT7VOYKZIBkA5pRx42ANk6Qu
 UGLCJULfpaJUpa0c77DXIEBj976y1ykX/NRulE7DeYxo75Y1HZ4cdy+OY5B8Kpv9biuvL0S
 NkzmNp8OHl5skJSi1t0zA8=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

Support primary and additional MAC address configuration,
promiscuous mode and all-multicast mode.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |  3 +
 doc/guides/nics/rnpgbe.rst          |  3 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 87 ++++++++++++++++++++++++++++-
 3 files changed, 92 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 9850db985a..2b2bc50ef3 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -10,4 +10,7 @@ Link status event    = Y
 Linux                = Y
 x86-64               = Y
 Queue start/stop     = Y
+Promiscuous mode     = Y
+Allmulticast mode    = Y
+Unicast MAC filter   = Y
 Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index a72de0584f..73b38f17ed 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -58,6 +58,9 @@ allows restart with the existing configuration.
 During probe, the PMD discovers the permanent MAC address and the initial
 link state reported by firmware.
 
+The PMD supports runtime unicast MAC address filtering,
+promiscuous mode and all-multicast mode.
+
 Basic packet, byte, and error counters are available through the ethdev
 statistics callbacks, including per-queue packet and byte counters. The
 counters can be cleared with the statistics reset operation.
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index f380b3eb55..b29554970f 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -793,6 +793,84 @@ rnpgbe_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 	qinfo->conf.offloads = txq->offloads;
 }
 
+static int
+rnpgbe_dev_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *addr)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	if (!rte_is_valid_assigned_ether_addr(addr))
+		return -EINVAL;
+	return rnpgbe_mac_addr_set(&port->hw, 0, addr->addr_bytes);
+}
+
+static int
+rnpgbe_dev_mac_addr_add(struct rte_eth_dev *dev, struct rte_ether_addr *addr,
+		uint32_t index, uint32_t pool)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	RTE_SET_USED(pool);
+	if (!rte_is_valid_assigned_ether_addr(addr))
+		return -EINVAL;
+	return rnpgbe_mac_addr_set(&port->hw, index, addr->addr_bytes);
+}
+
+static void
+rnpgbe_dev_mac_addr_remove(struct rte_eth_dev *dev, uint32_t index)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	if (index != 0)
+		rnpgbe_mac_addr_clear(&port->hw, index);
+}
+
+static int
+rnpgbe_set_rx_mode(struct rnpgbe_eth_port *port, bool promisc, bool allmulti)
+{
+	int ret;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	ret = rnpgbe_mac_filter_mode_set(&port->hw, promisc, allmulti);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	return ret;
+}
+
+static int
+rnpgbe_promiscuous_enable(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_set_rx_mode(port, true,
+		dev->data->all_multicast);
+}
+
+static int
+rnpgbe_promiscuous_disable(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_set_rx_mode(port, false,
+		dev->data->all_multicast);
+}
+
+static int
+rnpgbe_allmulticast_enable(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_set_rx_mode(port, dev->data->promiscuous,
+		true);
+}
+
+static int
+rnpgbe_allmulticast_disable(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	return rnpgbe_set_rx_mode(port, dev->data->promiscuous,
+		false);
+}
+
 static uint64_t
 rnpgbe_counter_read(const struct rnpgbe_counter *counter)
 {
@@ -914,7 +992,7 @@ rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 		.nb_mtu_seg_max = RNPGBE_TX_MAX_SEGS,
 	};
 	info->min_rx_bufsize = RTE_ETHER_MIN_LEN;
-	info->max_mac_addrs = 1;
+	info->max_mac_addrs = RNPGBE_MAC_ADDR_TABLE_SIZE;
 	info->min_mtu = RTE_ETHER_MIN_MTU;
 	info->max_mtu = RNPGBE_MAX_FRAME_LEN - RTE_ETHER_HDR_LEN -
 		RTE_ETHER_CRC_LEN;
@@ -948,6 +1026,13 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_set_link_down = rnpgbe_dev_set_link_down,
 	.dev_infos_get = rnpgbe_dev_infos_get,
 	.link_update = rnpgbe_link_update,
+	.mac_addr_set = rnpgbe_dev_mac_addr_set,
+	.mac_addr_add = rnpgbe_dev_mac_addr_add,
+	.mac_addr_remove = rnpgbe_dev_mac_addr_remove,
+	.promiscuous_enable = rnpgbe_promiscuous_enable,
+	.promiscuous_disable = rnpgbe_promiscuous_disable,
+	.allmulticast_enable = rnpgbe_allmulticast_enable,
+	.allmulticast_disable = rnpgbe_allmulticast_disable,
 	.stats_get = rnpgbe_stats_get,
 	.stats_reset = rnpgbe_stats_reset,
 	.rx_queue_setup = rnpgbe_rx_queue_setup,
-- 
2.43.0


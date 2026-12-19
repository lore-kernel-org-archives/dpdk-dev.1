Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F60606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:27 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2266C40BA5;
	Sat, 19 Dec 2026 11:22:26 +0100 (CET)
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by mails.dpdk.org (Postfix) with ESMTPS id E3E564069F
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:22 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675720t91a43cc3
X-QQ-Originating-IP: 7T3jrJbpgtvO7l+WL3/1xvw1e9SSwfC/je7SSgSfh0E=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9311194713071886680
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 11/26] net/rnpgbe: add basic queue statistics
Date: Sat, 19 Dec 2026 18:21:14 +0800
Message-ID: <D86724A058793903+20261219102129.927297-12-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MDSqlvH8sYTtT6oOP0Tb/8XlhoMoeH7wi7sBNBUPWWH2S5uV0em6FRqt
 65NRRNjQ2Wm8AGr+ZsAQJShlysafq/cE9VidDYKRN0IcLkmqtGTeEA8glT8ax657fdRkci7
 zXRfc6svzfLjTy6gAx3PGRowv/mWVas0HcN+lJL/N+EdsY5UzWevkL1p/2QPogYBSRPlDIa
 acXs/uka2YMvCk72KdxfXZxn4wn6wnja1IwsANFOHIpheO63eXyvPZGTQ5FlhwYW1fs84Ml
 Yt+UB+pu1P+bCildbDDrWbw0ysTg7Q4J51doJpK7zrpPAmhjf3AVxUjxj1eXD1vFORKruhP
 uHQnB3n/CC1cEsqPQVij8Fj1w3JnX1C1N+qooh54oeezdJxlYLJGJtFKxr6c6km0GEa1dix
 bIZ2LkSG/N6GyrlASRo0Pt3YD28aDcG7qbmsxyyC7f/irISv4dB5KkXf9lULXL67NA4kDbI
 0vtULmG3HCywa+OxVCIA+tewQFp+IZt4zioiCpE9JsTxeyytZtNpljAwFzY/8dHtHaMYPqG
 IcpGKUx2DbVoB4glqoUOikwqu8I7rlsbLa9MpyjSc0GfS7CPGBk62rrwCJZLDd+BHDr3q+3
 11xVJeYtjCrTtBteETeFavpoeApDs20seNe/YhjajJk2BItMbUtPl+r80Ryjg/j4DsE40FS
 AO9XwT7crIXJCXhPvRv+h54SoNYAz9No6k6Mrzq+IsnYihodkCo64KxQIQ7xVVEgJkRh9ZT
 b7vOqza+N8OOCVQRELJoZ6xOR0qhDVLEoeixIYdFZhQ3oMpzil8ljB5UYPGDtMu0inx+xAJ
 QyQ2rk8vrWkApznJUayzqPnXHBcftwf2qS1lxzknXfBJ2zFaDb8b5rX9GBl+WPWt8AnB94f
 wYtKLyuDwHPwk6j0z1Ft/70En+VUnDT0Xr9M4eGgEcnIbxqVYtURJjUMlUUXTgBQtihSSwY
 no+vAWSZ8S7MFY6N9j7L517A7l9rnf1WLFndJmIcEQThAokMkHo3xr2JOXI0n0JYyyrTTde
 tXoxgcVZpN4uD0axyutkK6h6RoF4Zbueym9Y8aIajPeeFwk6fnu1opUr+62+ene6MeqEovH
 mbHf5dr3PgxthTiLYZJ6KQ=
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

Expose Rx and Tx queue counters through ethdev statistics callbacks.

Keep queue counters single-writer and reset their baselines under
a control-plane lock.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |  1 +
 doc/guides/nics/rnpgbe.rst          |  4 ++
 drivers/net/rnpgbe/rnpgbe.h         |  2 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 99 +++++++++++++++++++++++++++++
 4 files changed, 106 insertions(+)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 878822084d..0a83c9aea5 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -7,3 +7,4 @@
 Linux                = Y
 x86-64               = Y
 Queue start/stop     = Y
+Stats per queue      = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index f45cd57ba1..76f5f423f5 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -53,3 +53,7 @@ allows restart with the existing configuration.
 
 During probe, the PMD discovers the permanent MAC address and the initial
 link state reported by firmware.
+
+Basic packet, byte, and error counters are available through the ethdev
+statistics callbacks, including per-queue packet and byte counters. The
+counters can be cleared with the statistics reset operation.
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 2baf29b3b6..132de3d95e 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -8,11 +8,13 @@
 #include <stdint.h>
 
 #include <rte_ether.h>
+#include <rte_spinlock.h>
 
 #include "base/rnpgbe_hw.h"
 
 struct rnpgbe_eth_port {
 	struct rnpgbe_hw hw;
+	rte_spinlock_t stats_lock;
 	uint16_t port_id;
 	struct rte_ether_addr permanent_mac_addr;
 };
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index c72698bfe1..20978afeb8 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -5,6 +5,8 @@
 #include <ethdev_driver.h>
 #include <rte_ether.h>
 
+#include <string.h>
+
 #include "rnpgbe.h"
 #include "rnpgbe_logs.h"
 #include "rnpgbe_pmd_ops.h"
@@ -279,6 +281,99 @@ rnpgbe_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 	qinfo->conf.offloads = txq->offloads;
 }
 
+static uint64_t
+rnpgbe_counter_read(const struct rnpgbe_counter *counter)
+{
+	return rte_atomic_load_explicit(&counter->value, rte_memory_order_relaxed) -
+		counter->baseline;
+}
+
+static void
+rnpgbe_counter_reset(struct rnpgbe_counter *counter)
+{
+	counter->baseline = rte_atomic_load_explicit(&counter->value, rte_memory_order_relaxed);
+}
+
+static int
+rnpgbe_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats,
+		struct eth_queue_stats *qstats)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t queue_id;
+
+	rte_spinlock_lock(&port->stats_lock);
+	/* ethdev initializes stats, including the port allocation counter. */
+	if (qstats != NULL)
+		memset(qstats, 0, sizeof(*qstats));
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+		uint64_t packets, bytes;
+
+		if (rxq == NULL)
+			continue;
+		packets = rnpgbe_counter_read(&rxq->packets);
+		bytes = rnpgbe_counter_read(&rxq->bytes);
+		stats->ipackets += packets;
+		stats->ibytes += bytes;
+		stats->ierrors += rnpgbe_counter_read(&rxq->errors);
+		stats->rx_nombuf += rnpgbe_counter_read(&rxq->alloc_failed);
+		if (qstats != NULL) {
+			qstats[queue_id].q_ipackets = packets;
+			qstats[queue_id].q_ibytes = bytes;
+		}
+	}
+	for (queue_id = 0; queue_id < dev->data->nb_tx_queues; queue_id++) {
+		struct rnpgbe_tx_queue *txq = dev->data->tx_queues[queue_id];
+		uint64_t packets, bytes;
+
+		if (txq == NULL)
+			continue;
+		packets = rnpgbe_counter_read(&txq->packets);
+		bytes = rnpgbe_counter_read(&txq->bytes);
+		stats->opackets += packets;
+		stats->obytes += bytes;
+		stats->oerrors += rnpgbe_counter_read(&txq->errors);
+		if (qstats != NULL) {
+			qstats[queue_id].q_opackets = packets;
+			qstats[queue_id].q_obytes = bytes;
+		}
+	}
+	rte_spinlock_unlock(&port->stats_lock);
+
+	return 0;
+}
+
+static int
+rnpgbe_stats_reset(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	uint16_t queue_id;
+
+	rte_spinlock_lock(&port->stats_lock);
+	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
+		struct rnpgbe_rx_queue *rxq = dev->data->rx_queues[queue_id];
+
+		if (rxq != NULL) {
+			rnpgbe_counter_reset(&rxq->packets);
+			rnpgbe_counter_reset(&rxq->bytes);
+			rnpgbe_counter_reset(&rxq->errors);
+			rnpgbe_counter_reset(&rxq->alloc_failed);
+		}
+	}
+	for (queue_id = 0; queue_id < dev->data->nb_tx_queues; queue_id++) {
+		struct rnpgbe_tx_queue *txq = dev->data->tx_queues[queue_id];
+
+		if (txq != NULL) {
+			rnpgbe_counter_reset(&txq->packets);
+			rnpgbe_counter_reset(&txq->bytes);
+			rnpgbe_counter_reset(&txq->errors);
+		}
+	}
+	rte_spinlock_unlock(&port->stats_lock);
+
+	return 0;
+}
+
 static int
 rnpgbe_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -333,6 +428,8 @@ static const struct eth_dev_ops rnpgbe_eth_dev_ops = {
 	.dev_close = rnpgbe_dev_close,
 	.dev_infos_get = rnpgbe_dev_infos_get,
 	.link_update = rnpgbe_link_update,
+	.stats_get = rnpgbe_stats_get,
+	.stats_reset = rnpgbe_stats_reset,
 	.rx_queue_setup = rnpgbe_rx_queue_setup,
 	.rx_queue_release = rnpgbe_dev_rx_queue_release,
 	.rx_queue_start = rnpgbe_dev_rx_queue_start,
@@ -349,6 +446,8 @@ void
 rnpgbe_pmd_ops_setup(struct rnpgbe_eth_port *port, struct rte_eth_dev *dev)
 {
 	port->port_id = dev->data->port_id;
+	rte_spinlock_init(&port->stats_lock);
+	dev->data->dev_flags |= RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS;
 	dev->dev_ops = &rnpgbe_eth_dev_ops;
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
-- 
2.43.0


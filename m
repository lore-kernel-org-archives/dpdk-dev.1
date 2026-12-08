Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9841606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSl42Xx5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DF6F54113D;
	Tue,  8 Dec 2026 09:25:21 +0100 (CET)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 434E34111B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:20 +0100 (CET)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38699cf08dfso6504170eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718319; x=1797323119; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NYOOHVDKx6sd5f/4ZWbRBCmi/pLCmzZGNysD47FrOSY=;
 b=jSl42Xx59+TU6JhofhCZsFXX4U7HfX6s52MszeEhzmpFWaKaMco27CnOf8Pc3RJyTi
 SDQ3VZwyiQUBOg0uIouvEoPv0fXEuYsPYYzNLfnn9BLBQfu5mQd1IqqRkB4dn5FbVBHw
 NfZvbiRCW1wHZBr7gD7y4Baqp9VR3JY9YrOcontiOHWqyzdv5BCcvbufMpBsh0y7KBMp
 fKZvvaLHSGOMGfFkwM/W4EgF1T0/vyaGtz5OhdbHH3wPoqQSU5c0lhjA4Ue/JbG/1Cai
 qzR8KnbQ68l14Vxq413Rxf4Rhs2kdFFR/qN3unwCiK7nqqb3p/j+vJrvcq04bED4r+jb
 kTTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718319; x=1797323119;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NYOOHVDKx6sd5f/4ZWbRBCmi/pLCmzZGNysD47FrOSY=;
 b=Fti1eJF6WOw9FtheTVjUW2JanaVUIIMHipYP5wwtTxu5cLXZz7osscreUI1aIcyNQU
 FMfLwqURfHvxWNYSZXoJd36zABcX/fNKDw1m39S6X+dconzf1jeRf/7/87oggb+fLcQd
 7DLN/eu79mipkyOqhCBPR0LuEugGtOE2KvqAHqEvzLGiObm/6o1VQ2I3EbdsholYSVb+
 SdCP4HONAbKXsw/+/3Ma4ahcM1LWLsgqzgnlcwlhYzXTxCTtX41T1NUbt6Z2JF5dQd97
 RRdzyJjdVj/5cgAwkMkxMiAkiw0p93lwaacKTVMS3TxFS/lAP6aPT6kPrhS+3BGKI5/S
 duaA==
X-Gm-Message-State: AB4q+uFIpnVQI+kIOEKmWa+7euW1dW9EYhSp1mEFA5t0wj0zZIan0+x6
 EDv43zAZ6r3nOEN89AgvJ4epoSJ6CbKMY4iZVcI/k/0IUdcVfDXPkBxWC1SF1g==
X-Gm-Gg: AZFdTZe03fI0nYNWx9mEe6bEmbURbkyBrXbyRxBvooZdt8pI+ZQWz7XwUicq1Pb1blr
 dQUlx3U6l0ogwh5/cKtjxE7Tvoo2zxXLgbvhxAmIZraAoy3klaIBgzwvQQlN7jc0JNBlU+4Gbc9
 0kH5AbypCEnsDOSqJWD3oozKA+m9sd0YNQ5hKfhC8l4Re6WCA2NfqkLZnrJ4bltmJrxY914K0tm
 mIWxpxVYVwI343eZxgm2L8IPhgy7b04hMIJDIdSZFOg2o2HQg+a01jKDvz24iWWEUUJ8sPNd6bj
 eOkJ/2aowzWF/tHsow5+pI8szoVndfLIe+XqGOO49KQzonuPdk/VGTeIYm7ImhAdKf59YnyLurV
 o6X/JUyJKX1sEgQ4xfhXVi+Q3yWz8ePqc1AFJgpqrMngV2ugsFMqqtC2rwCyaenrlRSt9M7BH3i
 j9ayKGoZXc/n+AbNoRPZUuM1nroDLmSHFaVFRIwGuGK+o0eTS/pa7NS3sNufgQU0Ri9hDRjx4z9
 /FaxBjY287BzLDhvpb/PhDHcJ9Yoceuj9vsZUM/VKMZ+932yW1htYvqSaqwcnKXOf+Dae/dc0uW
 RG9BcVm9AGvKmYiUAlTL2KsNXI4rXYvPZu2CbjzAIbuSW97nFgtFchhBnlyzUny85ZHMSsGuB95
 wO72u/PZgtNy64/XxISRjKGHKBarYvgDksvhSYckUsf73UkWceXom
X-Received: by 2002:a05:7300:b089:b0:386:964d:45d2 with SMTP id
 5a478bee46e88-387520eb58cmr13133779eec.11.1796718318529; 
 Tue, 08 Dec 2026 00:25:18 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:18 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v11 3/8] net/af_packet: fix maximum Rx packet length
Date: Tue,  8 Dec 2026 00:24:54 -0800
Message-ID: <20261208082459.27417-4-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel writes a received packet at tp_mac, which tpacket_rcv()
places past the frame header and aligns: 66 bytes into the frame for
Ethernet. The driver used the Tx offset of 32 bytes, so it advertised
a maximum Rx packet length and MTU 34 bytes too large, and the kernel
silently truncated packets between the two sizes.

Use the Rx offset for the maximum Rx packet length, the MTU and the Rx
scatter check. Reject frame sizes that can't hold a minimum Ethernet
frame at that offset, which would make the maximum Rx length wrap.
Drop frames the kernel still truncates (tp_snaplen < tp_len, e.g. GRO
aggregates or a peer with a larger MTU) instead of passing them up.
This includes the host's own outgoing GSO packets when ignore_outgoing
is off; set ignore_outgoing=1 to skip them.
Count datapath drops separately from the kernel drop count, which
stats_get() adds to rx_dropped_pkts, so each counter has one writer.

For a given frame size the maximum MTU is now 34 bytes lower, so a port
whose frame size only allowed an MTU of 1500 by counting the wrong
offset gets a smaller MTU; such ports were truncating full-size frames.

Fixes: b5a8868bde2f ("net/af_packet: guard against buffer overruns in Rx path")
Fixes: 220a5c7b75c9 ("net/af_packet: support jumbo frames")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 33 ++++++++++++++++++-----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 2c7175adc5..23d28dd5c6 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -55,6 +55,10 @@
 #define DFLT_FRAME_SIZE		(1 << 11)
 #define DFLT_FRAME_COUNT	(1 << 9)
 
+/* RX data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
+#define ETH_AF_PACKET_RX_FRAME_OVERHEAD \
+	(TPACKET_ALIGN(TPACKET2_HDRLEN + 16) - RTE_ETHER_HDR_LEN)
+
 static uint64_t timestamp_dynflag;
 static int timestamp_dynfield_offset = -1;
 
@@ -76,7 +80,8 @@ struct __rte_cache_aligned pkt_rx_queue {
 	volatile unsigned long rx_pkts;
 	volatile unsigned long rx_bytes;
 	volatile unsigned long rx_nombuf;
-	volatile unsigned long rx_dropped_pkts;
+	volatile unsigned long rx_dropped_pkts;	/* kernel drops, updated by stats_get */
+	volatile unsigned long rx_dropped_dp;	/* drops on the datapath */
 };
 
 struct __rte_cache_aligned pkt_tx_queue {
@@ -229,6 +234,12 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				goto release_frame;
 		}
 
+		/* the kernel cut a frame too large for the slot (GRO, larger peer MTU) */
+		if (unlikely(ppd->tp_snaplen < ppd->tp_len)) {
+			pkt_q->rx_dropped_dp++;
+			goto release_frame;
+		}
+
 		/* allocate the next mbuf */
 		mbuf = rte_pktmbuf_alloc(pkt_q->mb_pool);
 		if (unlikely(mbuf == NULL)) {
@@ -254,7 +265,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		} else {
 			/* oversized and no scatter - drop */
 			rte_pktmbuf_free(mbuf);
-			pkt_q->rx_dropped_pkts++;
+			pkt_q->rx_dropped_dp++;
 			goto release_frame;
 		}
 
@@ -506,7 +517,7 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->if_index = internals->if_index;
 	dev_info->max_mac_addrs = 1;
 	dev_info->max_rx_pktlen = internals->req.tp_frame_size -
-		TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+		ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 	dev_info->max_mtu = dev_info->max_rx_pktlen -
 		RTE_ETHER_HDR_LEN - RTE_ETHER_CRC_LEN;
 	dev_info->max_rx_queues = (uint16_t)internals->nb_queues;
@@ -558,7 +569,8 @@ eth_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats, struct eth_q
 
 		rx_total += internal->rx_queue[i].rx_pkts;
 		rx_bytes_total += internal->rx_queue[i].rx_bytes;
-		rx_dropped_total += internal->rx_queue[i].rx_dropped_pkts;
+		rx_dropped_total += internal->rx_queue[i].rx_dropped_pkts +
+				    internal->rx_queue[i].rx_dropped_dp;
 		rx_nombuf_total += internal->rx_queue[i].rx_nombuf;
 
 		tx_total += internal->tx_queue[i].tx_pkts;
@@ -601,6 +613,7 @@ eth_stats_reset(struct rte_eth_dev *dev)
 		internal->rx_queue[i].rx_bytes = 0;
 		internal->rx_queue[i].rx_nombuf = 0;
 		internal->rx_queue[i].rx_dropped_pkts = 0;
+		internal->rx_queue[i].rx_dropped_dp = 0;
 
 		internal->tx_queue[i].tx_pkts = 0;
 		internal->tx_queue[i].err_pkts = 0;
@@ -692,8 +705,7 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 
 	buf_size = rte_pktmbuf_data_room_size(pkt_q->mb_pool) -
 		RTE_PKTMBUF_HEADROOM;
-	data_size = internals->req.tp_frame_size;
-	data_size -= TPACKET2_HDRLEN - sizeof(struct sockaddr_ll);
+	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	scatter_enabled = !!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
 
@@ -735,7 +747,7 @@ eth_dev_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
 	int ret;
 	int s;
 	unsigned int data_size = internals->req.tp_frame_size -
-				 TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+				 ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	/* ethdev layer validates mtu <= max_mtu before calling this */
 	RTE_ASSERT(mtu <= data_size);
@@ -1368,6 +1380,13 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		return -1;
 	}
 
+	/* A frame must hold a minimum Ethernet frame after the Rx offset */
+	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN) {
+		PMD_LOG(ERR, "%s: framesz %u below minimum %zu", name, framesize,
+			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
+		return -1;
+	}
+
 	blockcount = framecount / (blocksize / framesize);
 	if (!blockcount) {
 		PMD_LOG(ERR,
-- 
2.54.0 (Apple Git-157)


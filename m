Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C3A606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fa9MA3Qu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A27E341144;
	Wed,  9 Dec 2026 07:33:08 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 9938F4069D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:05 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso5339265ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797984; x=1797402784; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0w0ijv6gvVVGNKKEAQA5B4lI6AQWBqH2Su1WzUQZvU=;
 b=fa9MA3QuY+ecCmB9TiPOSELy3YHDcc4YOpnsh6odLRP/Cf41hhWzX8ncIEQ/j03xi3
 VA3Ohki9WS4X/ZfXzN9P7AE9FNYn1DqjnJBROGPg4pbniN3OI65hEZRdMFNmBnFEqGTk
 oPUu++CgUBlFC3dAkoWRgfFEQFre5OHALzbNDzKZuLbWZk+bqlbV21Ts+4MGfoETpvsa
 7LUvLTXMQGCIzuQ5baMcqBgYJsvF5IIFT3EpIxoqTLXowELFKyRPBCucczNYW2eX5Vlc
 hq5OcLKasbJ/hhCzqrtLkbAko98w2Bo12bnzjuMf2eNX7BwcZ7AgtfjaCC/G/+IrqPos
 ReDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797984; x=1797402784;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0w0ijv6gvVVGNKKEAQA5B4lI6AQWBqH2Su1WzUQZvU=;
 b=SiMzF/XmBpG29kJSh0hTOc/JimiTogumDGX6opZPak3zQ3QynCOWxWMN3IvRhXKH0c
 86mPamAmneon3GNqEl08o1mhrevJSYABtCdi5f4WlU5dzEuHrfZzaDZ7UTwN+b3JyhsU
 SnuBEkPHZ+X06bPoE69kwpe7cuzjGzaCDZE9SOX4eU3JRwAtBtE5e0Vb2hJ4cESrmcIW
 4K64MPM+BB8BDOMuh4FV12N/F39lzQPaY32MS2Dr5Bp8fthQJAmu9evNifNxMrsngMls
 plNlbtaAr40SifbowWAal1Ipqo3VSa78oLkHCvRYX/sqp9KU+kb/viozQMRLki18mOsG
 3a+w==
X-Gm-Message-State: APuU4Z9OW4zYI1ddWQFy6xKwoiY9WcTrh2UW1yM/bVbu1IG58vDoeSYq
 p2DCfqbh+3oQS5gboq2ERRAzFcRCvoJ34wWufDjeXh8Kjbxm02w2EWLqQLvTfQ==
X-Gm-Gg: AZFdTZcu4Zm4qM0gc9D14UHDRK04e/pX0dNjBLw/uzf9K1TTSqbqubh9v4pIOUBmT44
 QaZWlvTIWq5yPSF9bHXM25MSFhcxU7t7W0odruoiKXv73rM4DM7y1vrqwEzPiqDlm4FU05HXdkL
 ZipXDpiJgqz96frxmsq1pXQBGml29tHHmGne3pzv1q9LC8wIRA7Fvb5tLsBvLXJu3MO1qFCegcd
 GujfRukoqEUylY6/Iay0X/+/KaRWnvgTBZSmw/9Nhet7uCcPURv/YGollhwHW53k1xJyHzJxRGk
 6ZHXpcwEMEYRnoNwhohzjME67HnZyEeDJzj6znVBV/tXrPfnGu+bqI8IChCrxlWkpAxFsCIKXDr
 23/6FWF6ai8q3s4rjGPHzf/RluhVvdgqoSRr3YM2WdkiNEdZ2luOm1f1jV5PfsnaJdaTFDuc/V+
 ZBmV+4husSmFJ0cEV69OiCdmqJD/zJpbgC7kYWyrj6jIIf3rAogGKANgmlBNs28LDvlhD5RHoz9
 BQ5SJDRW0hnrAthG5gjmvzeQ4uHVP1YnrsFkT5wdlSy93dRCiTW+VVyfuvVtrcHHxp97ccauGGW
 AHwtF0IpaaokgX3/1kaI2Eq9Vbz6dYRXPwMlQmc1OBoObjpzwd+GxZln9l9xOSKJvbjiLZ5cnyQ
 z3PWxFKA1S4bZPZ4plshgqFDgv5xftdgy/KzPiT1oSwPfYVwLm3oD9dg33dRP
X-Received: by 2002:a17:903:8cc:b0:2e2:d77b:e586 with SMTP id
 d9443c01a7336-2f42c55a35fmr18071025ad.60.1796797984150; 
 Tue, 08 Dec 2026 22:33:04 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:03 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v12 3/7] net/af_packet: fix maximum Rx packet length
Date: Tue,  8 Dec 2026 22:32:54 -0800
Message-ID: <20261209063258.56468-4-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209063258.56468-1-scott.k.mitch1@gmail.com>
References: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261209063258.56468-1-scott.k.mitch1@gmail.com>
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
stats_get() adds to rx_dropped_pkts, so each counter has one writer, and
report them as ierrors while imissed keeps the kernel ring drops.

For a given frame size the maximum MTU is now 34 bytes lower, so a port
whose frame size only allowed an MTU of 1500 by counting the wrong
offset gets a smaller MTU; such ports were truncating full-size frames.

Fixes: b5a8868bde2f ("net/af_packet: guard against buffer overruns in Rx path")
Fixes: 220a5c7b75c9 ("net/af_packet: support jumbo frames")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 34 ++++++++++++++++++-----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 2c7175adc5..4a7d405d6f 100644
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
@@ -546,7 +557,7 @@ static int
 eth_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats, struct eth_queue_stats *qstats)
 {
 	unsigned int i;
-	unsigned long rx_total = 0, rx_dropped_total = 0, rx_nombuf_total = 0;
+	unsigned long rx_total = 0, rx_dropped_total = 0, rx_err_total = 0, rx_nombuf_total = 0;
 	unsigned long tx_total = 0, tx_err_total = 0;
 	unsigned long rx_bytes_total = 0, tx_bytes_total = 0;
 	const struct pmd_internals *internal = dev->data->dev_private;
@@ -559,6 +570,7 @@ eth_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats, struct eth_q
 		rx_total += internal->rx_queue[i].rx_pkts;
 		rx_bytes_total += internal->rx_queue[i].rx_bytes;
 		rx_dropped_total += internal->rx_queue[i].rx_dropped_pkts;
+		rx_err_total += internal->rx_queue[i].rx_dropped_dp;
 		rx_nombuf_total += internal->rx_queue[i].rx_nombuf;
 
 		tx_total += internal->tx_queue[i].tx_pkts;
@@ -580,6 +592,7 @@ eth_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats, struct eth_q
 	stats->ipackets = rx_total;
 	stats->ibytes = rx_bytes_total;
 	stats->imissed = rx_dropped_total;
+	stats->ierrors = rx_err_total;
 	stats->rx_nombuf = rx_nombuf_total;
 	stats->opackets = tx_total;
 	stats->oerrors = tx_err_total;
@@ -601,6 +614,7 @@ eth_stats_reset(struct rte_eth_dev *dev)
 		internal->rx_queue[i].rx_bytes = 0;
 		internal->rx_queue[i].rx_nombuf = 0;
 		internal->rx_queue[i].rx_dropped_pkts = 0;
+		internal->rx_queue[i].rx_dropped_dp = 0;
 
 		internal->tx_queue[i].tx_pkts = 0;
 		internal->tx_queue[i].err_pkts = 0;
@@ -692,8 +706,7 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 
 	buf_size = rte_pktmbuf_data_room_size(pkt_q->mb_pool) -
 		RTE_PKTMBUF_HEADROOM;
-	data_size = internals->req.tp_frame_size;
-	data_size -= TPACKET2_HDRLEN - sizeof(struct sockaddr_ll);
+	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	scatter_enabled = !!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
 
@@ -735,7 +748,7 @@ eth_dev_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
 	int ret;
 	int s;
 	unsigned int data_size = internals->req.tp_frame_size -
-				 TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+				 ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	/* ethdev layer validates mtu <= max_mtu before calling this */
 	RTE_ASSERT(mtu <= data_size);
@@ -1368,6 +1381,13 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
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


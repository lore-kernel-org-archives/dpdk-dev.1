Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C07A606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpxnm9pc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BDD51406B6;
	Wed,  2 Dec 2026 18:19:32 +0100 (CET)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 2471940695
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:30 +0100 (CET)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-14394530ec6so9200956c88.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231968; x=1796836768; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yelKw0mo4zkzk4eeHkBf21pPAk5rFENS/e8mvyBUakg=;
 b=kpxnm9pcXSf9k1zLxqrwREIOX8qsap2NcMMFwbBTCBnvNuz77dWfFDAoKsFz2pl9+K
 9eBzTYBtTKKXxK7mIjUADm/X4jICe/ff1WenD76VkIQSiWuJb2g9GkyBF/Ng3sVLOyhc
 CsCF8VrTNEnAUJK9GhvvrxStMHf4VQGq5N20FgowtAzEmtl0iJ1dj6rWIpRL4ecwdC4h
 SYtxf5F0HdEHsEXu5z66rO8Ug7DhPTOTDYN1LQL/ZXOrwVd0FY0lcVUr+32ifQskR+CT
 CDFyuA7WHJT2eqijU0fU4Ey31YX5qOA3LKzVceOH9afwMEbicWZOHhsyfGmXZXrd+59w
 10wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231968; x=1796836768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yelKw0mo4zkzk4eeHkBf21pPAk5rFENS/e8mvyBUakg=;
 b=L3XQ5FmJ875eyYVdPIUM9nyom6bxXBAlAtGc7gnFoA1QuqWIE/NQl5mjrIDdZcXSXZ
 AtAIuRRxpEt38UpIX5P86NiEaCHTn1dTVsnyicgnEdNL7rVvBITg5Py0vttHpml4aA6F
 EbPy9YCifMlIoQxXguX3X7lLKIpeGxmnAuCl/pID9tlkQVMM6x/aMCdh8EpjMPOy5YME
 wQGLTwaMd6TtrpaCpoMbllU/bchsgO9OnkIzETqh1ZlX+XWQwXZ/YVaUBVob5fotE9Yd
 vulzovoqkdHEGQpjEtXAPITTIq+Yex3uZlZOkiMvNkWl9q6rKtIhptSgyF38JLGbBezJ
 xEfg==
X-Gm-Message-State: APuU4Z+zkZ+HlMWC3QbbdbmYnUiVwewtmAI9PTkgqMptJQ7lX0Uw9Sm2
 UrPpiTY2oK3S5JJnMhREuDidwyIxGnZDs0sok8/GBk4lVqGVYOv72Nt9VVqbug==
X-Gm-Gg: AZFdTZdt38Eu2JevzXo5hNfNA32zu/AJjdBT8Q0XixIlebb4E5NCT7/wcE+JA5cmfXt
 ph7tPFo7NM7+/uuI71AIPEIZe1k+lp6ILPTfxgJ9yJX+M0hO08p4WoMqQmR7yqZtako9JliWrt7
 PwkOAOj+hsz847f6+iFuu4TaSZGvP5L4mIgoJm/ceqDNWf1LgA5HjzN2ILoUNSYnBU56z21gHQU
 l+PgEY5fJk3ZabgzkIdcccrcgsDqjFzBHgwr9PqG+qzWOQct74dmANfv6rNVD32purIPg/Um9tH
 nYH5zThgsO9MDgRXKFfBcHj8KW+WoGqoaGWvq4v1DpEbKsI4ytSSeKqQCASBS3EseT1fVtaIz2X
 E9nQvVZeqMfqe34AEQ83dJUwTSR1LqDTQjkbEfMBD3uXQ7RxlFS1hs7ITgAKLl6VGRycGMz6bOC
 UYourYQgVrE2szR6fw62DxBvo8ihQTt/dKXhDKFYHjRVnJFJTIlweeMgBjdyygX04YCHddnz4m9
 R2qtX8pwYVvAlijdrFAlzQxzkLyF3JNQImBdfABP5TGWpX9r6QUDGlSafB661Y6HdPVW6mPe4Xg
 8ihBwE2BCMuzNdOnx3amkHR4cN0R56bGzkdcbt/9Sue4JdVj4RsjzmNeEDglMXeMECzJKM+01w=
 =
X-Received: by 2002:a05:701a:cc96:10b0:1b5:883f:5b80 with SMTP id
 a92af1059eb24-1b5883f5c8fmr24018548c88.14.1796231968331; 
 Wed, 02 Dec 2026 09:19:28 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:27 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v8 6/8] net/af_packet: clean up Tx and bulk free mbufs
Date: Wed,  2 Dec 2026 09:18:02 -0800
Message-ID: <20261202171804.50287-7-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Free sent and dropped TX mbufs with one rte_pktmbuf_free_bulk() call,
mark the drop and ring full paths unlikely, add a macro for the Tx frame
overhead, and drop the redundant nb_pkts == 0 check in RX.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 162 ++++++++++++++++++++++
 drivers/net/af_packet/rte_eth_af_packet.c |  47 +++----
 2 files changed, 181 insertions(+), 28 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 6a72829b6a..bddc61b074 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -1808,6 +1808,166 @@ test_af_packet_frame_max_size(void)
 	return ret;
 }
 
+/*
+ * Test: VLAN insertion happens before the size check. A frame that only
+ * exceeds the slot after its tag is inserted is dropped; one that fits is
+ * sent with the tag.
+ */
+static int
+test_af_packet_tx_vlan_oversize(void)
+{
+	const char *name = "net_af_packet_vlan";
+	struct rte_eth_stats stats;
+	struct rte_mbuf *m[2];
+	uint8_t buf[RTE_MBUF_DEFAULT_BUF_SIZE];
+	const uint16_t tci = 0x123;
+	const size_t fit_len = LAYOUT_FRAME_LEN;
+	char devargs[256];
+	const uint32_t max_len = LAYOUT_TX_MAX_LEN;
+	uint64_t elapsed;
+	uint16_t pid;
+	ssize_t len;
+	int flags, ret;
+	unsigned int i;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	layout_devargs(devargs, sizeof(devargs), "");
+	ret = create_test_port(name, devargs, RTE_ETH_TX_OFFLOAD_VLAN_INSERT, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+	tap_drain();
+
+	ret = TEST_FAILED;
+	if (rte_pktmbuf_alloc_bulk(mp, m, 2) != 0)
+		goto out;
+
+	/* m[0] fits only without the 4-byte tag; m[1] fits with it */
+	for (i = 0; i < 2; i++) {
+		size_t flen = i == 0 ? max_len - 2 : fit_len;
+		uint8_t *data = (uint8_t *)rte_pktmbuf_append(m[i], flen);
+
+		if (data == NULL) {
+			rte_pktmbuf_free_bulk(m, 2);
+			goto out;
+		}
+		fill_seq_frame(data, flen, &DEV_MAC_TAG, i);
+		m[i]->ol_flags |= RTE_MBUF_F_TX_VLAN;
+		m[i]->vlan_tci = tci;
+	}
+
+	rte_eth_stats_reset(pid);
+	if (do_tx_burst(pid, 0, m, 2) != 2) {
+		printf("TX burst was short\n");
+		goto out;
+	}
+	if (rte_eth_stats_get(pid, &stats) != 0 || stats.opackets != 1 ||
+	    stats.oerrors != 1) {
+		printf("opackets=%" PRIu64 " oerrors=%" PRIu64 ", expected 1/1\n",
+		       stats.opackets, stats.oerrors);
+		goto out;
+	}
+
+	/* The fitting frame arrives tagged: strip the tag and check the rest */
+	for (elapsed = 0; elapsed < TAP_READ_TIMEOUT_US;
+	     elapsed += STATS_POLL_INTERVAL_US) {
+		struct rte_vlan_hdr *vh;
+
+		len = read(tap_fd, buf, sizeof(buf));
+		if (len <= 0) {
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+			continue;
+		}
+		if (len < (ssize_t)(sizeof(struct rte_ether_hdr) + sizeof(*vh)) ||
+		    ((struct rte_ether_hdr *)buf)->ether_type !=
+				rte_cpu_to_be_16(RTE_ETHER_TYPE_VLAN))
+			continue;
+
+		vh = (struct rte_vlan_hdr *)(buf + sizeof(struct rte_ether_hdr));
+		if (rte_be_to_cpu_16(vh->vlan_tci) != tci) {
+			printf("VLAN TCI 0x%x, expected 0x%x\n",
+			       rte_be_to_cpu_16(vh->vlan_tci), tci);
+			goto out;
+		}
+		memmove(buf + 2 * RTE_ETHER_ADDR_LEN,
+			buf + 2 * RTE_ETHER_ADDR_LEN + sizeof(*vh),
+			len - 2 * RTE_ETHER_ADDR_LEN - sizeof(*vh));
+		if (check_seq_frame(buf, len - sizeof(*vh), &DEV_MAC_TAG, fit_len) != 1) {
+			printf("Tagged frame is corrupt\n");
+			goto out;
+		}
+		ret = TEST_SUCCESS;
+		break;
+	}
+	if (ret != TEST_SUCCESS)
+		printf("Tagged frame did not arrive\n");
+out:
+	fcntl(tap_fd, F_SETFL, flags);
+	destroy_test_port(name, pid);
+	return ret;
+}
+
+/*
+ * Test: Every mbuf passed to TX is freed exactly once, whether it is sent
+ * or dropped.
+ */
+static int
+test_af_packet_tx_mbuf_accounting(void)
+{
+	const char *name = "net_af_packet_mbufs";
+	struct rte_mbuf *bufs[BURST_SIZE];
+	unsigned int in_use, i, n = 0;
+	char devargs[256];
+	uint16_t pid;
+	int flags, ret;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	layout_devargs(devargs, sizeof(devargs), "");
+	ret = create_test_port(name, devargs, 0, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+
+	ret = TEST_FAILED;
+	in_use = rte_mempool_in_use_count(mp);
+	if (rte_pktmbuf_alloc_bulk(mp, bufs, 16) != 0)
+		goto out;
+	/* 12 frames that fit and 4 that are one byte too long */
+	for (i = 0; i < 16; i++) {
+		size_t flen = i < 12 ? TEST_FRAME_LEN : LAYOUT_TX_MAX_LEN + 1;
+		uint8_t *data = (uint8_t *)rte_pktmbuf_append(bufs[i], flen);
+
+		if (data == NULL) {
+			rte_pktmbuf_free_bulk(bufs, 16);
+			goto out;
+		}
+		fill_seq_frame(data, flen, &DEV_MAC_TAG, i);
+	}
+	n = do_tx_burst(pid, 0, bufs, 16);
+	tap_drain();
+
+	if (n != 16 || rte_mempool_in_use_count(mp) != in_use) {
+		printf("TX consumed %u of 16, mbufs in use %u -> %u\n",
+		       n, in_use, rte_mempool_in_use_count(mp));
+		goto out;
+	}
+	ret = TEST_SUCCESS;
+out:
+	fcntl(tap_fd, F_SETFL, flags);
+	destroy_test_port(name, pid);
+	return ret;
+}
+
 static struct unit_test_suite af_packet_test_suite = {
 	.suite_name = "AF_PACKET PMD Unit Test Suite",
 	.setup = test_af_packet_setup,
@@ -1834,6 +1994,8 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_invalid_frame_config),
 		TEST_CASE(test_af_packet_frame_layout),
 		TEST_CASE(test_af_packet_frame_max_size),
+		TEST_CASE(test_af_packet_tx_vlan_oversize),
+		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 9f7f50d20f..a0403276fe 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -55,10 +55,13 @@
 #define DFLT_FRAME_SIZE		(1 << 11)
 #define DFLT_FRAME_COUNT	(1 << 9)
 
-/* RX data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
+/* Rx data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
 #define ETH_AF_PACKET_RX_FRAME_OVERHEAD \
 	(TPACKET_ALIGN(TPACKET2_HDRLEN + 16) - RTE_ETHER_HDR_LEN)
 
+/* Tx packet data starts right after the frame header */
+#define ETH_AF_PACKET_TX_FRAME_OVERHEAD (TPACKET2_HDRLEN - sizeof(struct sockaddr_ll))
+
 static uint64_t timestamp_dynflag;
 static int timestamp_dynfield_offset = -1;
 
@@ -209,9 +212,6 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	uint32_t pkt_len;
 	uint32_t tp_status;
 
-	if (unlikely(nb_pkts == 0))
-		return 0;
-
 	/*
 	 * Reads the given number of packets from the AF_PACKET socket one by
 	 * one and copies the packet data into a newly allocated mbuf.
@@ -360,24 +360,16 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	framenum = pkt_q->framenum;
 	ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
 	for (i = 0; i < nb_pkts; i++) {
-		mbuf = *bufs++;
+		mbuf = bufs[i];
 
-		/* insert vlan info if necessary */
-		if (mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) {
-			if (rte_vlan_insert(&mbuf)) {
-				rte_pktmbuf_free(mbuf);
-				continue;
-			}
-		}
-
-		/* drop oversized packets */
-		if (mbuf->pkt_len > pkt_q->frame_data_size) {
-			rte_pktmbuf_free(mbuf);
+		/* insert vlan info if necessary, drop oversized packets */
+		if (unlikely(((mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) != 0 &&
+			      rte_vlan_insert(&mbuf) != 0) ||
+			     mbuf->pkt_len > pkt_q->frame_data_size))
 			continue;
-		}
 
 		/* point at the next incoming frame */
-		if (!tx_ring_status_available(tpacket_read_status(ppd))) {
+		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd)))) {
 			if (poll(&pfd, 1, -1) < 0)
 				break;
 
@@ -400,12 +392,11 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		 *
 		 * This results in poll() returning POLLOUT.
 		 */
-		if (!tx_ring_status_available(tpacket_read_status(ppd)))
+		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd))))
 			break;
 
 		/* copy the tx frame data */
-		pbuf = (uint8_t *) ppd + TPACKET2_HDRLEN -
-			sizeof(struct sockaddr_ll);
+		pbuf = (uint8_t *)ppd + ETH_AF_PACKET_TX_FRAME_OVERHEAD;
 
 		struct rte_mbuf *tmp_mbuf = mbuf;
 		while (tmp_mbuf) {
@@ -426,12 +417,14 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 		num_tx++;
 		num_tx_bytes += mbuf->pkt_len;
-		rte_pktmbuf_free(mbuf);
 	}
 
-	/* kick-off transmits */
-	if (sendto(pkt_q->sockfd, NULL, 0, MSG_DONTWAIT, NULL, 0) == -1 &&
-			errno != ENOBUFS && errno != EAGAIN) {
+	/* sent and dropped mbufs; bufs[i] onward stay with the caller */
+	rte_pktmbuf_free_bulk(bufs, i);
+
+	/* kick-off transmits, even if nothing new was queued */
+	if (unlikely(sendto(pkt_q->sockfd, NULL, 0, MSG_DONTWAIT, NULL, 0) == -1 &&
+		     errno != ENOBUFS && errno != EAGAIN)) {
 		/*
 		 * In case of a ENOBUFS/EAGAIN error all of the enqueued
 		 * packets will be considered successful even though only some
@@ -1152,9 +1145,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 
 		tx_queue = &((*internals)->tx_queue[q]);
 		tx_queue->framecount = req->tp_frame_nr;
-		tx_queue->frame_data_size = req->tp_frame_size;
-		tx_queue->frame_data_size -= TPACKET2_HDRLEN -
-			sizeof(struct sockaddr_ll);
+		tx_queue->frame_data_size = req->tp_frame_size - ETH_AF_PACKET_TX_FRAME_OVERHEAD;
 
 		tx_queue->map = rx_queue->map + req->tp_block_size * req->tp_block_nr;
 
-- 
2.54.0 (Apple Git-157)


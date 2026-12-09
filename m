Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A38D606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQOvjlO7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4676A427B1;
	Wed,  9 Dec 2026 07:33:14 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 212E54278D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:10 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f03920c477so3382145ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797988; x=1797402788; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V8d7mCq9DywXuSLQLLcyRxeKjnFk1z+ZsNkvV5obq2w=;
 b=mQOvjlO7n3A2YyHSs9Y7FThgYAf8hNz9Fx7fCHiKr94MqQt58axZroufdMKSamvFDz
 gfpGC6IWstBsaaFJ97j5ZIU4pO+NIm5XOCZa61YhGdsDhUuu3cVVa7IifMIsROXMfDpl
 le6tH6qLj2cgvYhKmRWt13xl63wqiYppsZsIRGJqdAyrXDNeQdUuZgqDieS7mRTTvNLJ
 NW3hkuurTLKGN9GS2YT7cq1OOLUyViJaHPqcfdg4P9Myi+Q52pFbkYUrKSs4youLxErP
 VPyhvXz/n2eh8FLXpSA6wut833qGptnAEYs6s9c00830UH6AWxZltGtMZ6NCYfNd1ZSH
 5PuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797988; x=1797402788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V8d7mCq9DywXuSLQLLcyRxeKjnFk1z+ZsNkvV5obq2w=;
 b=Tdaw/lIScHYrGqyVnddprAv5rN7wnrDXSf+CsrmrgXIs74txdRwDYVYQCB6lmlblDV
 fDVd1MGn3nY0yE26YfguNvw/nwNvbyukD3iRc9+r+hmJfJ9U/I1ErIaZO2YA3rT3JwPq
 tp4/cOCj3+zrhC+vM+mY8R9WWEg51n1HRoEHpvrlp+vXWYN7kxHHLT6UPG/DD2nEhFMx
 yIGPrjIXodFY8mRnsqkHc/VqPNR+hXI3XB+V96dfXl8VKPHM/dVmdNk7OIPp8LSdFvXe
 j6o966PwKBk2BqY4K3S6khqicDIDrA7n4PNwJjNhGQ2DEXyIR+9UtrJXyYHzNv6OoSXF
 CDxQ==
X-Gm-Message-State: AB4q+uHI0V8attqgHsYtvL5yj5wyjpXikDYww8rKlzCSScplxkja1Rcq
 AtwWUlh0u+LtIP6t2NwVS6DtCcdvnnd+D2jd+hk9L4uogBR4IfrMD1TdwKAarQ==
X-Gm-Gg: AZFdTZdXOEWNjKJn9HKFcSFWPA5Lc1NtMQ/dPxCL7c9n0jUeOdUhs+m/5j8nwSZbTlP
 mTyUkFXF7Q3ZHA8UgNwgz16IF0o/ZozVNQhr3vRvsfyjhpTRDsypHS82XGtZEfyUkhinKgNKLgH
 beIG6e5hL8/jk3VxSFoqDfWLhJHZuTAG1IaNJpkvR+RygeUoJYwhkHy0pNfba+2g7BZqnbSWlHh
 qsjiB+IcHRQTNy2cpM4gnZl6uDNmVN4sb0SkTKW+v4y3jAQqncaMPI4wHxV+WGRLyV2MUhP70au
 1T05vALq6yk7KIGQecDmO91ZhiijKzTwCWPyZpi+x4R2uILI0LHw+wL8WgYqJPpPOL/xTDanKpA
 +59lJoiAcXik6mCGeZVD/Ej2pOCDXBdhCR+V5ZARaRhOguY4S/B9627L03SM3D7AJkq5v8fP65u
 7LJS+qz+Ms3YB+9FXYsM9q1OjX2ZJbGsfs05xZpS0wqBilCniZ255+Ke6PgWuIEw4Aa3d+Xac3p
 mco4qkaR0nZMqn04yq7n2JgCVgSjYb99KBMkMhmCAWe7ZO3IfubyEQf/F76cBXbawpjKmT2FESJ
 58QZamqSiifD7n4RPOqBaprIgky1rEz3TMlPm/x1wBJCuiYCsvGhfdOFmZYK5TN5ZjvVUuD4NtS
 fnc+axquw/Atk8ieRMdvKXxL1eIaTwgvINmLLIQn7TvVs6Hce6u80INJrdNrM
X-Received: by 2002:a17:902:d984:b0:2ef:e5b9:5841 with SMTP id
 d9443c01a7336-2f42c42722dmr19619995ad.35.1796797988541; 
 Tue, 08 Dec 2026 22:33:08 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:07 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v12 7/7] net/af_packet: clean up Tx and bulk free mbufs
Date: Tue,  8 Dec 2026 22:32:58 -0800
Message-ID: <20261209063258.56468-8-scott.k.mitch1@gmail.com>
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

Free sent and dropped TX mbufs with one rte_pktmbuf_free_bulk() call,
mark the drop and ring full paths unlikely, add a macro for the Tx frame
overhead, and drop the redundant nb_pkts == 0 check in RX. Add tests
for VLAN insertion with oversized packets, for freeing every mbuf, and
for a full ring returning short and draining once the kernel can send.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 272 ++++++++++++++++++++++
 drivers/net/af_packet/rte_eth_af_packet.c |  45 ++--
 2 files changed, 290 insertions(+), 27 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 117b2cc8cc..ad481dfa2a 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -91,6 +91,10 @@ struct tag_count {
 /* Largest packet a LAYOUT_FRAMESZ frame holds on Tx */
 #define LAYOUT_TX_MAX_LEN (LAYOUT_FRAMESZ - (TPACKET2_HDRLEN - sizeof(struct sockaddr_ll)))
 
+/* Tx ring size for the ring full test: at least this, and at least one page */
+#define TX_FULL_MIN_FRAMECNT 16u
+#define TX_FULL_MAX_FRAMECNT 64u
+
 static struct rte_mempool *mp;
 static uint16_t port_id = RTE_MAX_ETHPORTS;
 static int tap_fd = -1;
@@ -1848,6 +1852,271 @@ test_af_packet_frame_max_size(void)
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
+/* Helper: Set or clear IFF_UP on the TAP interface. */
+static int
+set_tap_link(bool up)
+{
+	struct ifreq ifr;
+	int sock, ret = -1;
+
+	sock = socket(AF_INET, SOCK_DGRAM, 0);
+	if (sock < 0)
+		return -1;
+	memset(&ifr, 0, sizeof(ifr));
+	snprintf(ifr.ifr_name, IFNAMSIZ, "%s", TAP_DEV_NAME);
+	if (ioctl(sock, SIOCGIFFLAGS, &ifr) == 0) {
+		if (up)
+			ifr.ifr_flags |= IFF_UP;
+		else
+			ifr.ifr_flags &= ~IFF_UP;
+		ret = ioctl(sock, SIOCSIFFLAGS, &ifr);
+	}
+	close(sock);
+	return ret;
+}
+
+/*
+ * Test: A full ring makes TX return short, and later bursts drain it. With the
+ * link down the kernel leaves frames in SEND_REQUEST, so the ring fills; once
+ * the link is back, bursts into the full ring must still kick the kernel.
+ * Taking the link down leaves ENETDOWN pending on every socket bound to the
+ * TAP, so tests that count Tx on the main port must run before this one.
+ */
+static int
+test_af_packet_tx_ring_full(void)
+{
+	const char *name = "net_af_packet_txfull";
+	const unsigned int pagesize = getpagesize();
+	const unsigned int framecnt = RTE_MAX(TX_FULL_MIN_FRAMECNT, pagesize / 2048);
+	const unsigned int n = 2 * framecnt;
+	struct rte_mbuf *bufs[2 * TX_FULL_MAX_FRAMECNT];
+	char devargs[256];
+	uint64_t start, elapsed_ms, elapsed;
+	uint16_t pid, nb_tx, nb_tx2, nb_tx3 = 0;
+	int flags, ret;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+	if (framecnt > TX_FULL_MAX_FRAMECNT) {
+		printf("SKIPPED: page size %u too large\n", pagesize);
+		return TEST_SKIPPED;
+	}
+
+	snprintf(devargs, sizeof(devargs), "iface=%s,blocksz=%u,framesz=2048,framecnt=%u",
+		 TAP_DEV_NAME, pagesize, framecnt);
+	ret = create_test_port(name, devargs, 0, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+
+	ret = TEST_FAILED;
+	if (set_tap_link(false) != 0) {
+		printf("Could not take %s down\n", TAP_DEV_NAME);
+		goto out;
+	}
+
+	start = rte_get_timer_cycles();
+	if (alloc_tx_mbufs(bufs, n) == 0)
+		goto out;
+	nb_tx = do_tx_burst(pid, 0, bufs, n);
+	if (alloc_tx_mbufs(bufs, n) == 0)
+		goto out;
+	nb_tx2 = do_tx_burst(pid, 0, bufs, n);
+	elapsed_ms = (rte_get_timer_cycles() - start) * MS_PER_S / rte_get_timer_hz();
+
+	printf("Link down: TX %u then %u of %u in %" PRIu64 " ms\n",
+	       nb_tx, nb_tx2, n, elapsed_ms);
+	if (nb_tx > framecnt || nb_tx2 != 0 || elapsed_ms > 1000)
+		goto out;
+
+	if (set_tap_link(true) != 0) {
+		printf("Could not bring %s up\n", TAP_DEV_NAME);
+		goto out;
+	}
+	for (elapsed = 0; nb_tx3 == 0 && elapsed < TAP_READ_TIMEOUT_US;
+	     elapsed += STATS_POLL_INTERVAL_US) {
+		if (alloc_tx_mbufs(bufs, 1) == 0)
+			goto out;
+		nb_tx3 = do_tx_burst(pid, 0, bufs, 1);
+		tap_drain();
+		if (nb_tx3 == 0)
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+	}
+	printf("Link up: TX %u after the ring was full\n", nb_tx3);
+	if (nb_tx3 == 0)
+		goto out;
+	ret = TEST_SUCCESS;
+out:
+	set_tap_link(true);
+	tap_drain();
+	fcntl(tap_fd, F_SETFL, flags);
+	destroy_test_port(name, pid);
+	return ret;
+}
+
 static struct unit_test_suite af_packet_test_suite = {
 	.suite_name = "AF_PACKET PMD Unit Test Suite",
 	.setup = test_af_packet_setup,
@@ -1874,6 +2143,9 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_invalid_frame_config),
 		TEST_CASE(test_af_packet_frame_layout),
 		TEST_CASE(test_af_packet_frame_max_size),
+		TEST_CASE(test_af_packet_tx_vlan_oversize),
+		TEST_CASE(test_af_packet_tx_mbuf_accounting),
+		TEST_CASE(test_af_packet_tx_ring_full),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 202ad73f66..03545cc155 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -54,10 +54,13 @@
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
@@ -360,29 +360,20 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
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
 
 		/* ring full: return short, the caller retries the rest */
-		if (!tx_ring_status_available(tpacket_read_status(ppd)))
+		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd))))
 			break;
 
 		/* copy the tx frame data */
-		pbuf = (uint8_t *) ppd + TPACKET2_HDRLEN -
-			sizeof(struct sockaddr_ll);
+		pbuf = (uint8_t *)ppd + ETH_AF_PACKET_TX_FRAME_OVERHEAD;
 
 		struct rte_mbuf *tmp_mbuf = mbuf;
 		while (tmp_mbuf) {
@@ -403,12 +394,14 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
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
@@ -1132,9 +1125,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 
 		tx_queue = &((*internals)->tx_queue[q]);
 		tx_queue->framecount = req->tp_frame_nr;
-		tx_queue->frame_data_size = req->tp_frame_size;
-		tx_queue->frame_data_size -= TPACKET2_HDRLEN -
-			sizeof(struct sockaddr_ll);
+		tx_queue->frame_data_size = req->tp_frame_size - ETH_AF_PACKET_TX_FRAME_OVERHEAD;
 
 		tx_queue->map = rx_queue->map + req->tp_block_size * req->tp_block_nr;
 
-- 
2.54.0 (Apple Git-157)


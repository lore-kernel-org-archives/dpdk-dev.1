Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF57606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYOljpNN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 694C340616;
	Tue,  1 Dec 2026 23:25:41 +0100 (CET)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by mails.dpdk.org (Postfix) with ESMTPS id CDFF340611
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:25:39 +0100 (CET)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-3863db981d4so17012637eec.0
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796163938; x=1796768738; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Vm424wVucdoa/he3KHTGlDvVd/UUB4ZnlBBRdGcGbM=;
 b=HYOljpNNfIGwI/cG+MR5nBeXuk809dw6kkZHSpIaE7H4mRO/WqlhV/uddG/99HWqLL
 sW55U7ygwC2F3QjJHdkAzI9HK7zXzUrlZ5jw9ST7OJs1GV1ny5dgXxmpUdsh61KwGTjl
 D2z7+NzbL3DX87LigbVZQjCwF0+4dYx0ODB5P1grD5H1CEZr3XlY/GLnwkwfUMrw68A0
 LJ3JcCqNrD7hCKxlqxw3VFHCviTQrWS7FBHc+Hu7p+5A6156ay81HKtNPu/yomsQBoI9
 LiIoS/52eCjtOjQvUrI8JWXP2KN26Ya0k8H4VISECWAOmPZNUtUIfpyJn+QaPBrOo+iK
 mo5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796163938; x=1796768738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Vm424wVucdoa/he3KHTGlDvVd/UUB4ZnlBBRdGcGbM=;
 b=0Pv5R3wrgpbEXi5xUvEoxPlMTGj1JqrzCXQ65JTsin0tafeq1Wa+jgCLdrKGyV0HbI
 Xp0m8Xk8cbs9Rwwe2+F5CGc4uZAy6cmXlM2e33hU2DqxJB/3DYDY22P7V0t2w9oI5TVT
 MpOQjLfjtcl0ek3lQZwpUK0dbyuxcloOXsE6HcJ9xsjYCqol6iwxH4sJVxnHGLoNV/yz
 nMdvLIMOa1g/2sidGGEGoQpJaGQG+GliWSQ58pKIbpNPZ0ITsQCNt9ZExyvkpZwK6zc3
 LuZZKpfJZ90dJCkJ5aMb09CpIKyvQbO9s4ocdGVbir+b5cPb330RJFQq/vz9NFrxX8tr
 jPdA==
X-Gm-Message-State: APuU4Z9nggPfli5Ct8VybyGaIa8oi5lhkTCDk4ca8voVEt8sMY+f8di7
 kPGBnfTM2vEYu2CcpFyvzJ7qrb8cDKon0jHG8ODWmn01oPFxiUMJ0B37eMz2yg==
X-Gm-Gg: AZFdTZevIblA5ZuOpV4eoN5ETvfKoXkLLnZg8X2Kk7XM2RvExfzD/xobrkVuHAao/E2
 lIpFlzzkrhENSshepYbt2FiFdpttdRhecNgyAI044zDB+ETWn+GVykq01PKK8OoAmVHKdEjqtRT
 l6t0ao9/Yot9lskKomPXmjlUNZYngxnPs6DGU0qgZxL235HmHw/SNrF1xSz5LAgrKSjjm8cCQdP
 Wt/t881p7bxTjBEb+x/CUcE+5+0fDgNFFowcL6p791ioNMt2qf2sYlJziDVBBc8dOWRgkJ3b9wN
 t12dnWlHu1VR53JfaW2znXh4D18vT3gXF7FwJlAGqBc+pbO31PeK6zsgMYwqPyCp5e4kS3d8SLE
 MCaJbd7klrbx/e4LSomcRGcbQA1PdT1dy5A0Z0LgY23H/4Jox1/A/Fn6YOWD0FVt/JoJlncGI+I
 G2Rwbyv5zdHGrAJQ1PIlQSfDhIjyoh+VQuUa2DOaUr0/jm+PFI4JikyYi8S0zdjkfjVScTIkt26
 drcqzBCRwWclBd0fmuViXTtfL3QSxxwdFsDXkUpkJMTRBenHm5YLqTRJ/15NN+ErMzf6EQfNAPf
 7U1Cl4IhSS6hJ8Ik0/DUXeWdNA7BPNaVexuWZwTU/nmick/gvS0xywCv6kZ5AFiRMY1f2OLGtg=
 =
X-Received: by 2002:a05:7300:ff49:b0:36e:b05e:9a74 with SMTP id
 5a478bee46e88-38570c30013mr31405124eec.30.1796163938133; 
 Tue, 01 Dec 2026 14:25:38 -0800 (PST)
Received: from mr55p01nt-relayp02.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm138009198eec.10.2026.12.01.14.25.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:25:37 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 David Marchand <david.marchand@redhat.com>,
 Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v7 2/4] net/af_packet: RX/TX bulk free, unlikely hint
Date: Tue,  1 Dec 2026 14:24:03 -0800
Message-ID: <20261201222405.88922-3-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-1-scott.k.mitch1@gmail.com>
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

Free TX mbufs with rte_pktmbuf_free_bulk(), mark error paths unlikely,
and drop the redundant nb_pkts == 0 checks.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 171 ++++++++++++++++++++++
 drivers/net/af_packet/rte_eth_af_packet.c |  42 ++----
 2 files changed, 185 insertions(+), 28 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 3c96ee0045..93e10f4b77 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -1748,6 +1748,175 @@ test_af_packet_frame_max_size(void)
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
+	struct rte_eth_dev_info dev_info;
+	struct rte_eth_stats stats;
+	struct rte_mbuf *m[2];
+	uint8_t buf[RTE_MBUF_DEFAULT_BUF_SIZE];
+	const uint16_t tci = 0x123;
+	const size_t fit_len = LAYOUT_FRAME_LEN;
+	char devargs[256];
+	uint64_t elapsed;
+	uint32_t max_len;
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
+	snprintf(devargs, sizeof(devargs), "iface=%s,blocksz=4096,framesz=%d,framecnt=%d",
+		 TAP_DEV_NAME, LAYOUT_FRAMESZ, LAYOUT_FRAMECNT);
+	ret = create_test_port(name, devargs, RTE_ETH_TX_OFFLOAD_VLAN_INSERT, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+	tap_drain();
+
+	ret = TEST_FAILED;
+	if (rte_eth_dev_info_get(pid, &dev_info) != 0 ||
+	    rte_pktmbuf_alloc_bulk(mp, m, 2) != 0)
+		goto out;
+	max_len = dev_info.max_rx_pktlen;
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
+	struct rte_eth_dev_info dev_info;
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
+	snprintf(devargs, sizeof(devargs), "iface=%s,blocksz=4096,framesz=%d,framecnt=%d",
+		 TAP_DEV_NAME, LAYOUT_FRAMESZ, LAYOUT_FRAMECNT);
+	ret = create_test_port(name, devargs, 0, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+
+	ret = TEST_FAILED;
+	if (rte_eth_dev_info_get(pid, &dev_info) != 0)
+		goto out;
+
+	in_use = rte_mempool_in_use_count(mp);
+	if (rte_pktmbuf_alloc_bulk(mp, bufs, 16) != 0)
+		goto out;
+	/* 12 frames that fit and 4 that are one byte too long */
+	for (i = 0; i < 16; i++) {
+		size_t flen = i < 12 ? TEST_FRAME_LEN : dev_info.max_rx_pktlen + 1;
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
@@ -1773,6 +1942,8 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_frame_config),
 		TEST_CASE(test_af_packet_frame_layout),
 		TEST_CASE(test_af_packet_frame_max_size),
+		TEST_CASE(test_af_packet_tx_vlan_oversize),
+		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 22788eaf1c..72d0dbdd60 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -217,9 +217,6 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	unsigned int framecount, framenum;
 	uint32_t pkt_len;
 
-	if (unlikely(nb_pkts == 0))
-		return 0;
-
 	/*
 	 * Reads the given number of packets from the AF_PACKET socket one by
 	 * one and copies the packet data into a newly allocated mbuf.
@@ -356,9 +353,6 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	uint32_t num_tx_bytes = 0;
 	uint16_t i;
 
-	if (unlikely(nb_pkts == 0))
-		return 0;
-
 	memset(&pfd, 0, sizeof(pfd));
 	pfd.fd = pkt_q->sockfd;
 	pfd.events = POLLOUT;
@@ -366,24 +360,16 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 	framecount = pkt_q->framecount;
 	framenum = pkt_q->framenum;
-	ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
 	for (i = 0; i < nb_pkts; i++) {
-		mbuf = *bufs++;
-
-		/* insert vlan info if necessary */
-		if (mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) {
-			if (rte_vlan_insert(&mbuf)) {
-				rte_pktmbuf_free(mbuf);
-				continue;
-			}
-		}
+		mbuf = bufs[i];
 
-		/* drop oversized packets */
-		if (mbuf->pkt_len > pkt_q->frame_data_size) {
-			rte_pktmbuf_free(mbuf);
+		/* Insert VLAN if necessary, then drop oversized packets */
+		if (unlikely(((mbuf->ol_flags & RTE_MBUF_F_TX_VLAN) != 0 &&
+			      rte_vlan_insert(&mbuf) != 0) ||
+			     mbuf->pkt_len > pkt_q->frame_data_size))
 			continue;
-		}
 
+		ppd = (struct tpacket2_hdr *)pkt_q->rd[framenum].iov_base;
 		/*
 		 * poll() will almost always return POLLOUT, even if there
 		 * are no extra buffers available
@@ -407,6 +393,9 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 		pbuf = (uint8_t *)ppd + ETH_AF_PACKET_FRAME_OVERHEAD;
 
+		ppd->tp_len = mbuf->pkt_len;
+		ppd->tp_snaplen = mbuf->pkt_len;
+
 		struct rte_mbuf *tmp_mbuf = mbuf;
 		do {
 			uint16_t data_len = rte_pktmbuf_data_len(tmp_mbuf);
@@ -415,23 +404,20 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			tmp_mbuf = tmp_mbuf->next;
 		} while (tmp_mbuf);
 
-		ppd->tp_len = mbuf->pkt_len;
-		ppd->tp_snaplen = mbuf->pkt_len;
-
 		/* release incoming frame and advance ring buffer */
 		tpacket_write_status(&ppd->tp_status, TP_STATUS_SEND_REQUEST);
 		if (++framenum >= framecount)
 			framenum = 0;
-		ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
-
 		num_tx++;
 		num_tx_bytes += mbuf->pkt_len;
-		rte_pktmbuf_free(mbuf);
 	}
 
+	rte_pktmbuf_free_bulk(&bufs[0], i);
+
 	/* kick-off transmits */
-	if (sendto(pkt_q->sockfd, NULL, 0, MSG_DONTWAIT, NULL, 0) == -1 &&
-			errno != ENOBUFS && errno != EAGAIN) {
+	if (unlikely(num_tx > 0 &&
+		     sendto(pkt_q->sockfd, NULL, 0, MSG_DONTWAIT, NULL, 0) == -1 &&
+		     errno != ENOBUFS && errno != EAGAIN)) {
 		/*
 		 * In case of a ENOBUFS/EAGAIN error all of the enqueued
 		 * packets will be considered successful even though only some
-- 
2.54.0 (Apple Git-157)


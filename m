Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BFD606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1nKTvQU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 000CD40A67;
	Wed,  2 Dec 2026 18:19:33 +0100 (CET)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 3D47140698
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:31 +0100 (CET)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-14394530ec6so9200988c88.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231970; x=1796836770; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i/+ZydlsV0F68Aaly+b5b2vOsPYPoct1J6IbpOjQjTg=;
 b=H1nKTvQUnwreznACITOUZZU1Ha0k7+Ik3CYId5QUEyEIvD/CmNvCG/P3bwaMDZTjV7
 JPQpbH27ot9uhNRxgTaVlnkQSwQWOE1SEjpvOS2LwJ8uewEs7mVen+I4tt70SwqrvMcB
 pvSSF60W+ZNvCNix/j/+8p8iXyHdGno+B7mg4cPI+jGWYpUAcYVp88xUIFMo5xqWjxxF
 8LRrWd1oNDcbbpSwgZkZU4vHEVrPfmr4o+JRPA4lwH0FBy2wNdYEEmehUie8eVre77jN
 R1dJ7uhVWi4SjhewP71Ia71bl+vSAqhtR9hhqyLSf7jvzJ3Iyc3mYbcJb25832/4f5C7
 tjIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231970; x=1796836770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i/+ZydlsV0F68Aaly+b5b2vOsPYPoct1J6IbpOjQjTg=;
 b=JbLqU8ZjEipIRW5KpjjF+ng4akcsOW0G9T9HSl0yhdtzVUzLb9M1pfRmEWFXvYNcB+
 j50CDk9sXJN/9z4lliIV/zYp4/AQg3NOzjA4X76JDuPHTnrSqYQ1hWqcalMOLh32ucUR
 szqFUpm4RH9U0TCZn6YGk4lJHltX9HilbmbmS3QmCSp1vckt3py7yQx3wFjKcQyYT8gd
 rAXYmGS1WMa4RSDqhaTc2QuaRO2uqwJdH8l/g70gErb9GeEOExWZcBYb+Ad29RVe4MLE
 gzNo7jsyRuuxm+vNyPugL15NjmjPeIAT+x2T4y8MUpN/sg+NiyXXMnOZ43yeScjzGmhi
 OB2g==
X-Gm-Message-State: APuU4Z9yOCt7OQcGpWWwZ/T5x24YjULc8eFevWEIvD8r3TYJksbsfPjA
 33qtabe0E+ETOOafo+VSz5fp/xguyQWkrD0PLDG+MSfl6KNhyDZq3w9gkqA4Tg==
X-Gm-Gg: AZFdTZc/KzTSVtxHgMbPzqozp+P6BQtbv9BXV1RUAiaOAbwmyBe8/H5Weg7qntPVse8
 3Iu0liTMyakDAfm3JAt+/EHGi6ExOHgaJqQ/T1jq4+oNp5VrHw75DzszznLxq3X970muyPJU8Xb
 0cF3lCISxJ7cP0WFnW+hm8CQjnGAYUa3cRWv/GGLWT2YzoWyNQ+gBy3obOyAYKuZb7dWLjBbMUt
 XHqsf1XuPE9rfdfpoZXFryAoOnHIP7EX+j6qYGjNuJgmkmqUvPShQzUCooLR2bMJCYuvPDHcP5d
 8z1pL22dYk978SJBtX/2XPfRYKiXQuLTNUaykd/QROBvPXpHq2hc0Vj84HTXO7k7FLqcjxkniMu
 kG4sIE8CCbfGLlzod8F1mt2LDm4f4KlpMgdk/usg76CZa2ezMg1z1DeNtt3LlJdZ09UspX1bsnp
 1R6Kh6WC2CeqLpza4D6Jk9lQW+FfVAR2Mta9u6sKKyHxkY1YSBugdjZz3aAKxL8H7UEc1nwDao3
 opnnXWZZX2D/ipMn5ePE4ybFvWo0rqR1wG7zrnBW5UTUOfUAkZIzLPLxka8+1CSNBCye/72WFBF
 fRy84+JCuuWGNL3AfxpA/VSgUmS9b8Iv5B/h7DKQ8AsIbo5HROpkmzlCIRB1r99h/xYjchOKYg=
 =
X-Received: by 2002:a05:7022:b0c8:b0:185:8c9f:de82 with SMTP id
 a92af1059eb24-1b5568fa1b1mr35915471c88.33.1796231969459; 
 Wed, 02 Dec 2026 09:19:29 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:28 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v8 7/8] net/af_packet: do not block in Tx when the ring is full
Date: Wed,  2 Dec 2026 09:18:03 -0800
Message-ID: <20261202171804.50287-8-scott.k.mitch1@gmail.com>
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

When the TX ring was full, tx_burst called poll() with no timeout and
could block the lcore indefinitely. Return the number of packets queued
instead, as other ethdev drivers do, and let the caller retry the rest.

The kick on every non-empty burst keeps the kernel processing frames
left in SEND_REQUEST, so a full ring drains on later bursts once the
kernel can send again.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 108 ++++++++++++++++++++++
 drivers/net/af_packet/rte_eth_af_packet.c |  32 +------
 2 files changed, 109 insertions(+), 31 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index bddc61b074..e2c1eb1161 100644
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
@@ -1968,6 +1972,109 @@ test_af_packet_tx_mbuf_accounting(void)
 	return ret;
 }
 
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
+ * Test: TX never blocks. With the link down the kernel leaves frames in
+ * SEND_REQUEST, so the ring fills and TX returns short. Once the link is
+ * back, bursts into the full ring must still kick the kernel to drain it.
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
@@ -1996,6 +2103,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_frame_max_size),
 		TEST_CASE(test_af_packet_tx_vlan_oversize),
 		TEST_CASE(test_af_packet_tx_mbuf_accounting),
+		TEST_CASE(test_af_packet_tx_ring_full),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index a0403276fe..1535a93dca 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -31,7 +31,6 @@
 #include <string.h>
 #include <sys/mman.h>
 #include <unistd.h>
-#include <poll.h>
 
 /* Added in Linux 4.20. Older kernels reject it with ENOPROTOOPT. */
 #ifndef PACKET_IGNORE_OUTGOING
@@ -342,7 +341,6 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	struct rte_mbuf *mbuf;
 	uint8_t *pbuf;
 	unsigned int framecount, framenum;
-	struct pollfd pfd;
 	struct pkt_tx_queue *pkt_q = queue;
 	uint16_t num_tx = 0;
 	unsigned long num_tx_bytes = 0;
@@ -351,11 +349,6 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	if (unlikely(nb_pkts == 0))
 		return 0;
 
-	memset(&pfd, 0, sizeof(pfd));
-	pfd.fd = pkt_q->sockfd;
-	pfd.events = POLLOUT;
-	pfd.revents = 0;
-
 	framecount = pkt_q->framecount;
 	framenum = pkt_q->framenum;
 	ppd = (struct tpacket2_hdr *) pkt_q->rd[framenum].iov_base;
@@ -368,30 +361,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			     mbuf->pkt_len > pkt_q->frame_data_size))
 			continue;
 
-		/* point at the next incoming frame */
-		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd)))) {
-			if (poll(&pfd, 1, -1) < 0)
-				break;
-
-			/* poll() can return POLLERR if the interface is down */
-			if (pfd.revents & POLLERR)
-				break;
-		}
-
-		/*
-		 * poll() will almost always return POLLOUT, even if there
-		 * are no extra buffers available
-		 *
-		 * This happens, because packet_poll() calls datagram_poll()
-		 * which checks the space left in the socket buffer and,
-		 * in the case of packet_mmap, the default socket buffer length
-		 * doesn't match the requested size for the tx_ring.
-		 * As such, there is almost always space left in socket buffer,
-		 * which doesn't seem to be correlated to the requested size
-		 * for the tx_ring in packet_mmap.
-		 *
-		 * This results in poll() returning POLLOUT.
-		 */
+		/* ring full: return short, the caller retries the rest */
 		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd))))
 			break;
 
-- 
2.54.0 (Apple Git-157)


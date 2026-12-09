Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF971606A32F
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tP3t7rk0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0C80B4026D;
	Wed,  9 Dec 2026 08:50:46 +0100 (CET)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 2B8454013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 08:50:44 +0100 (CET)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so227832a12.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 23:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796802642; x=1797407442; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bJoq0QpumcTj5d777AGDDN0XL0UQ0TW16kBF5HrZFIA=;
 b=tP3t7rk0jwT+vdanoaE0PYXWnj8jIAFCZXiIsWevt+omDvcVo9sAbi+OPENQmYt1JS
 Udfr9z7zg5GNr3Y5fL0Opjog8PRsAHmIHMYxMa9qYSksXeSHUueZemvEQlMmwOc5pM2y
 LzI0/Qx+7t92GS2qXfaRN48uC3XUb1S7ROxDhO1pno22V2l5RomgT940v+Z4NXvWeIH5
 n91JRSXKonBh2jjn2cVBSXmBeQl2ik2D30h2C8lID0jF0bJ1ocKGOnB4abtZo6XkeG1W
 SeohrD6Hc/twR57TlHlPD3XQh/0CGUQxLHddmJzH6j7buLtHTGxQgQ6VGXm4M7mBSwmQ
 yolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796802642; x=1797407442;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bJoq0QpumcTj5d777AGDDN0XL0UQ0TW16kBF5HrZFIA=;
 b=jyxwVuB14pcehnQxpVyYyJnkDkdBA5m3SYw00KZw1Gem/pSRIp5/AZJThdlDzAX58R
 czcClYEu32IQMlN/SXgp/NY+MoIom3Lit3Jpv5sOmQRFcbv+pTFBbd/socPZHyWlIQSK
 ff5vEwxpGgLv14VQQs7nSwbEESyrmcH44u7dzQ3024VnVcXohQiIBS/djHP2V02B0SUS
 qmAtVeuNYKrBHx0JfFYANTFlbBmDJUs81FZeduKc/YQZcBUfYqzTR9sfI+GZIYL9A0HA
 wuECgyNS8XdOsupR0gdalqu3a0UQAb0fZeGvUCXd4Ebu7YGvcmeyQFSzIAUCB7WdrMsP
 RFuw==
X-Gm-Message-State: AB4q+uECOZS7shtpIu985pt36jLPsBoheBmhnT4D9D/9F8HDxc7206IQ
 hyUM6z9uAoRfl7B+rtl/IFwaTjMVutYJBpuIPDDRbfsQuXVaMcCo83eBA7BhUA==
X-Gm-Gg: AZFdTZc45fsSXSGDSyEHphpou+/qy4FTJn80ElB7ztHqjEzIB0R21lNhNEDuzOG2KqJ
 enEY9uUBY+yEAuN+B7+cRIif/NVkE75R3QiiWpRHbag8BIHshe5uLiu5FvyzluwfrwAH+BBjdyM
 eKFeaYgMv+fXv2L2QI/5EK69P8/Nnpcqn5wW25nfkvEF5aOEObz7KMbnz71d9Z7WNEGA7PV9b3M
 2pLmP7MpP+ClyajFAxnJIzBq9MimKwd+71eJZEFhGLWLK8P1SWvVU0+0VYVsrxMFxAhFN10WJr0
 XWL8Tkwmv7PdzBKdOwFnP8PiZnne3o6O4F/X9B7FQHsxCb08JZqiQolii3q8F0kYJ65UQeTGV3r
 8OiBp9l0YB6FvrolMOXl5Hkqe55WsF1jrz3pynjFlHPBkKT/lrr5lBnMEciPW4Ud0KSla4uXBpn
 a584iFIgsmWFYtyGDm95kWoSJUDA9ZpCLs8vm11Lgh/iEvMXwttim80UWLl7SauxQBsmK2UwALR
 Ym4oVVraOIMZbcmoTFAqUs2e4ZVg+EXUcgxeso+KJT6sNbAmopOtQ8CqQQBPdi+pDahLlKeJMMY
 ZE9XyQJzjHFq9amot1MMC3gQGF6y++ppJ5KYVNVLnPfa0kDB3c1sKAycSCO1iIV1BlgzGOb7vRg
 MmFjNJ07ca8R0l06fhxv9Tmn9MYOAfsN/+VxRGnEjDMvJYpkTY+pUInzOf4v5
X-Received: by 2002:a17:90b:5201:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b86f35ba4dmr2244882a91.46.1796802642278; 
 Tue, 08 Dec 2026 23:50:42 -0800 (PST)
Received: from mr41p01nt-relayp03.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce173b7fe56sm991238a12.2.2026.12.08.23.50.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 23:50:41 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH] net/af_packet: report Rx checksum status
Date: Tue,  8 Dec 2026 23:50:39 -0800
Message-ID: <20261209075039.26587-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The kernel reports in tp_status whether a received packet's L4 checksum
was verified by the NIC or kernel (TP_STATUS_CSUM_VALID), or is partial
because the packet comes from the local stack (TP_STATUS_CSUMNOTREADY).
When Rx UDP or TCP checksum offload is enabled, report these as
RTE_MBUF_F_RX_L4_CKSUM_GOOD and RTE_MBUF_F_RX_L4_CKSUM_NONE.

Applications on veth, for example, then no longer see packets from the
local stack as having bad checksums.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
Depends-on: series-40289 ("net/af_packet ring and Tx fixes")

RTE_MBUF_F_RX_L4_CKSUM_GOOD was verified with testpmd (rxonly) on a
virtio-net interface. The unit test covers NONE and UNKNOWN only: TAP
ignores VIRTIO_NET_HDR_F_DATA_VALID, so it cannot inject verified packets.

 app/test/test_pmd_af_packet.c             | 143 ++++++++++++++++++++--
 doc/guides/nics/af_packet.rst             |   5 +
 doc/guides/nics/features/af_packet.ini    |   1 +
 doc/guides/rel_notes/release_27_03.rst    |   4 +
 drivers/net/af_packet/rte_eth_af_packet.c |  17 ++-
 5 files changed, 160 insertions(+), 10 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index ad481dfa2a..190de2f4d5 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -7,9 +7,11 @@
 #include <inttypes.h>
 #include <sys/ioctl.h>
 #include <sys/socket.h>
+#include <sys/uio.h>
 #include <linux/if.h>
 #include <linux/if_packet.h>
 #include <linux/if_tun.h>
+#include <linux/virtio_net.h>
 #include <linux/sockios.h>
 #include <pthread.h>
 #include <stdbool.h>
@@ -78,6 +80,7 @@ struct tag_count {
 /* Test device names */
 #define AF_PACKET_DEV_NAME "net_af_packet_test"
 #define TAP_DEV_NAME "dpdkafptest"
+#define TAP_VNET_DEV_NAME "dpdkafpvnet"
 
 /* Frames built by fill_seq_frame(), with an IEEE local experimental EtherType */
 #define TEST_ETHER_TYPE 0x88B5
@@ -103,11 +106,11 @@ static bool port_created;
 static bool port_started;
 
 /*
- * Create a TAP interface for testing.
+ * Create a TAP interface for testing, with extra TUNSETIFF flags.
  * Returns fd on success, -1 on failure.
  */
 static int
-create_tap_interface(const char *name)
+create_tap_interface(const char *name, short flags)
 {
 	struct ifreq ifr;
 	int fd, ret;
@@ -120,7 +123,7 @@ create_tap_interface(const char *name)
 	}
 
 	memset(&ifr, 0, sizeof(ifr));
-	ifr.ifr_flags = IFF_TAP | IFF_NO_PI;
+	ifr.ifr_flags = IFF_TAP | IFF_NO_PI | flags;
 	snprintf(ifr.ifr_name, IFNAMSIZ, "%s", name);
 
 	ret = ioctl(fd, TUNSETIFF, &ifr);
@@ -425,19 +428,18 @@ layout_devargs(char *buf, size_t size, const char *extra)
 	return framecnt;
 }
 
-/* Helper: Create, configure and start an extra af_packet port on the TAP. */
+/* Helper: Create, configure and start an extra af_packet port with conf. */
 static int
-create_test_port(const char *name, const char *args, uint64_t tx_offloads,
-		 uint16_t *pid)
+create_test_port_conf(const char *name, const char *args,
+		      const struct rte_eth_conf *conf, uint16_t *pid)
 {
-	struct rte_eth_conf conf = { .txmode.offloads = tx_offloads };
 	int ret;
 
 	ret = create_af_packet_port(name, args, pid);
 	if (ret != 0)
 		return ret;
 
-	ret = rte_eth_dev_configure(*pid, 1, 1, &conf);
+	ret = rte_eth_dev_configure(*pid, 1, 1, conf);
 	if (ret == 0)
 		ret = rte_eth_rx_queue_setup(*pid, 0, RING_SIZE,
 					     rte_eth_dev_socket_id(*pid), NULL, mp);
@@ -453,6 +455,16 @@ create_test_port(const char *name, const char *args, uint64_t tx_offloads,
 	return ret;
 }
 
+/* Helper: Create, configure and start an extra af_packet port on the TAP. */
+static int
+create_test_port(const char *name, const char *args, uint64_t tx_offloads,
+		 uint16_t *pid)
+{
+	struct rte_eth_conf conf = { .txmode.offloads = tx_offloads };
+
+	return create_test_port_conf(name, args, &conf, pid);
+}
+
 /*
  * Helper: Build a TEST_ETHER_TYPE frame of len bytes carrying seq and a
  * payload pattern derived from it.
@@ -680,7 +692,7 @@ test_af_packet_setup(void)
 	}
 
 	/* Create TAP interface for testing */
-	tap_fd = create_tap_interface(TAP_DEV_NAME);
+	tap_fd = create_tap_interface(TAP_DEV_NAME, 0);
 	if (tap_fd >= 0)
 		tap_created = true;
 	else {
@@ -2117,6 +2129,118 @@ test_af_packet_tx_ring_full(void)
 	return ret;
 }
 
+/*
+ * Helper: Inject one frame per virtio_net_hdr flag through fd and check the
+ * L4 checksum flags the port reports for each.
+ */
+static int
+check_rx_cksum_flags(int fd, uint16_t pid, const uint64_t *expect)
+{
+	static const uint8_t hdr_flags[] = { VIRTIO_NET_HDR_F_NEEDS_CSUM, 0 };
+	const unsigned int n = RTE_DIM(hdr_flags);
+	uint8_t frame[TEST_FRAME_LEN];
+	struct virtio_net_hdr vh;
+	struct iovec iov[2] = {
+		{ .iov_base = &vh, .iov_len = sizeof(vh) },
+		{ .iov_base = frame, .iov_len = sizeof(frame) },
+	};
+	struct rte_mbuf *bufs[BURST_SIZE];
+	unsigned int i, nb_seen = 0;
+	uint64_t elapsed, flags;
+	uint16_t j, nb_rx;
+	int64_t seq;
+	int ret = TEST_SUCCESS;
+
+	for (i = 0; i < n; i++) {
+		memset(&vh, 0, sizeof(vh));
+		vh.flags = hdr_flags[i];
+		/* the kernel only needs csum_start past a minimum IP header */
+		vh.csum_start = sizeof(struct rte_ether_hdr) + 20;
+		fill_seq_frame(frame, sizeof(frame), &FD_MAC_TAG, i);
+		if (writev(fd, iov, RTE_DIM(iov)) != (ssize_t)(sizeof(vh) + sizeof(frame))) {
+			printf("TAP write failed: %s\n", strerror(errno));
+			return TEST_FAILED;
+		}
+	}
+
+	for (elapsed = 0; nb_seen < n && elapsed < TAP_READ_TIMEOUT_US;
+	     elapsed += STATS_POLL_INTERVAL_US) {
+		nb_rx = rte_eth_rx_burst(pid, 0, bufs, BURST_SIZE);
+		for (j = 0; j < nb_rx; j++) {
+			seq = check_seq_frame(rte_pktmbuf_mtod(bufs[j], uint8_t *),
+					      rte_pktmbuf_data_len(bufs[j]), &FD_MAC_TAG,
+					      TEST_FRAME_LEN);
+			if (seq < 0 || seq >= n)
+				continue;
+			nb_seen++;
+			flags = bufs[j]->ol_flags & RTE_MBUF_F_RX_L4_CKSUM_MASK;
+			if (flags != expect[seq]) {
+				printf("Frame %" PRId64 ": L4 cksum flags 0x%" PRIx64
+				       ", expected 0x%" PRIx64 "\n", seq, flags, expect[seq]);
+				ret = TEST_FAILED;
+			}
+		}
+		rte_pktmbuf_free_bulk(bufs, nb_rx);
+		if (nb_rx == 0)
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+	}
+	if (nb_seen < n) {
+		printf("RX: %u of %u frames arrived\n", nb_seen, n);
+		return TEST_FAILED;
+	}
+	return ret;
+}
+
+/*
+ * Test: Rx checksum status. A frame the kernel marks partial (NEEDS_CSUM) is
+ * reported as L4 checksum none when the offload is enabled, and no flags are
+ * reported when it is not. Verified frames only come from NIC drivers; TAP
+ * ignores DATA_VALID, so L4 checksum good is not tested.
+ */
+static int
+test_af_packet_rx_cksum(void)
+{
+	static const uint64_t enabled[] = {
+		RTE_MBUF_F_RX_L4_CKSUM_NONE, RTE_MBUF_F_RX_L4_CKSUM_UNKNOWN
+	};
+	static const uint64_t disabled[] = {
+		RTE_MBUF_F_RX_L4_CKSUM_UNKNOWN, RTE_MBUF_F_RX_L4_CKSUM_UNKNOWN
+	};
+	const char *name = "net_af_packet_rx_cksum";
+	struct rte_eth_conf conf = {
+		.rxmode.offloads = RTE_ETH_RX_OFFLOAD_UDP_CKSUM | RTE_ETH_RX_OFFLOAD_TCP_CKSUM,
+	};
+	uint16_t pid;
+	int fd, ret;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	fd = create_tap_interface(TAP_VNET_DEV_NAME, IFF_VNET_HDR);
+	if (fd < 0) {
+		printf("SKIPPED: TAP interface with IFF_VNET_HDR not available\n");
+		return TEST_SKIPPED;
+	}
+
+	ret = create_test_port_conf(name, "iface=" TAP_VNET_DEV_NAME, &conf, &pid);
+	if (ret == 0) {
+		ret = check_rx_cksum_flags(fd, pid, enabled);
+		destroy_test_port(name, pid);
+	}
+	if (ret == 0) {
+		conf.rxmode.offloads = 0;
+		ret = create_test_port_conf(name, "iface=" TAP_VNET_DEV_NAME, &conf, &pid);
+		if (ret == 0) {
+			ret = check_rx_cksum_flags(fd, pid, disabled);
+			destroy_test_port(name, pid);
+		}
+	}
+	destroy_tap_interface(fd);
+	return ret == 0 ? TEST_SUCCESS : TEST_FAILED;
+}
+
 static struct unit_test_suite af_packet_test_suite = {
 	.suite_name = "AF_PACKET PMD Unit Test Suite",
 	.setup = test_af_packet_setup,
@@ -2146,6 +2270,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_tx_vlan_oversize),
 		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_tx_ring_full),
+		TEST_CASE(test_af_packet_rx_cksum),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/doc/guides/nics/af_packet.rst b/doc/guides/nics/af_packet.rst
index 153296236d..0217a3d15b 100644
--- a/doc/guides/nics/af_packet.rst
+++ b/doc/guides/nics/af_packet.rst
@@ -93,5 +93,10 @@ Features and Limitations
 *  The PMD will re-insert the VLAN tag transparently to the packet if the kernel
    strips it, as long as the ``RTE_ETH_RX_OFFLOAD_VLAN_STRIP`` is not enabled by the
    application.
+*  With ``RTE_ETH_RX_OFFLOAD_UDP_CKSUM`` or ``RTE_ETH_RX_OFFLOAD_TCP_CKSUM``
+   enabled, the PMD reports the checksum status the kernel passes up:
+   ``RTE_MBUF_F_RX_L4_CKSUM_GOOD`` when the NIC or kernel verified the outermost
+   L4 checksum, ``RTE_MBUF_F_RX_L4_CKSUM_NONE`` for packets from the local stack
+   whose checksum is not yet filled in, and unknown otherwise.
 *  The PMD will add the kernel packet timestamp with nanoseconds resolution and
    UNIX origo, i.e. time since 1-JAN-1970 UTC, if ``RTE_ETH_RX_OFFLOAD_TIMESTAMP`` is enabled.
diff --git a/doc/guides/nics/features/af_packet.ini b/doc/guides/nics/features/af_packet.ini
index b1cbc54aca..032ac012f0 100644
--- a/doc/guides/nics/features/af_packet.ini
+++ b/doc/guides/nics/features/af_packet.ini
@@ -6,4 +6,5 @@
 [Features]
 Promiscuous mode     = Y
 MTU update           = Y
+L4 checksum offload  = P
 Stats per queue      = Y
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..98aff51d65 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,10 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated af_packet net driver.**
+
+  * Added Rx L4 checksum status reported by the kernel.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 03545cc155..a2aa3079f7 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -77,6 +77,7 @@ struct __rte_cache_aligned pkt_rx_queue {
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
 	uint8_t scatter_enabled;
+	uint8_t rx_cksum;
 	uint8_t ignore_outgoing;
 
 	volatile unsigned long rx_pkts;
@@ -113,6 +114,7 @@ struct pmd_internals {
 	struct pkt_tx_queue *tx_queue;
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
+	uint8_t rx_cksum;
 };
 
 static const char *valid_arguments[] = {
@@ -289,6 +291,14 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 		}
 
+		/* L4 checksum verified by the NIC or kernel, or partial from the local stack */
+		if (pkt_q->rx_cksum) {
+			if (tp_status & TP_STATUS_CSUM_VALID)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+			else if (tp_status & TP_STATUS_CSUMNOTREADY)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_NONE;
+		}
+
 		/* add kernel provided timestamp when offloading is enabled */
 		if (pkt_q->timestamp_offloading) {
 			/* since TPACKET_V2 timestamps are provided in nanoseconds resolution */
@@ -469,6 +479,8 @@ eth_dev_configure(struct rte_eth_dev *dev)
 
 	internals->vlan_strip = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP);
 	internals->timestamp_offloading = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP);
+	internals->rx_cksum = !!(rxmode->offloads &
+		(RTE_ETH_RX_OFFLOAD_UDP_CKSUM | RTE_ETH_RX_OFFLOAD_TCP_CKSUM));
 	return 0;
 }
 
@@ -490,7 +502,9 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 		RTE_ETH_TX_OFFLOAD_VLAN_INSERT;
 	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
 		RTE_ETH_RX_OFFLOAD_TIMESTAMP |
-		RTE_ETH_RX_OFFLOAD_SCATTER;
+		RTE_ETH_RX_OFFLOAD_SCATTER |
+		RTE_ETH_RX_OFFLOAD_UDP_CKSUM |
+		RTE_ETH_RX_OFFLOAD_TCP_CKSUM;
 
 	return 0;
 }
@@ -684,6 +698,7 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 	pkt_q->in_port = dev->data->port_id;
 	pkt_q->vlan_strip = internals->vlan_strip;
 	pkt_q->timestamp_offloading = internals->timestamp_offloading;
+	pkt_q->rx_cksum = internals->rx_cksum;
 	pkt_q->scatter_enabled = scatter_enabled;
 
 	return 0;
-- 
2.54.0 (Apple Git-157)


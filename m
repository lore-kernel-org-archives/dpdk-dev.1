Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5324606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 03:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtX0/Vm1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CAB4D402D0;
	Sat, 12 Dec 2026 04:27:40 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 0BF27402A2
 for <dev@dpdk.org>; Sat, 12 Dec 2026 04:27:40 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so1056311b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797046058; x=1797650858; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YxCbfSsm54tkMFrss1L+TAK/xL21ZYfr7efWoUvgA2Q=;
 b=gtX0/Vm16Iqb9IiNLjpEhTJLudXH0BaMOi0777z6jR4NwfbddZwEnyO4Tk9BTd+j00
 Zcn4wG2I1xWyuqxQbW/ZyR8mayVXyC1BFgKHD5jQcrV9MQYdK2ljjtrn3VQp5uSmVOLf
 cwRwKvBUFyhyNB+wXDH78RXnf52b+ojMpwH4tBtoQeqRWkXLOJlQhdgUpWAzAM2vzMwD
 hFvlQLa28ZMsrCTSH3PunA0WfeBbM3qftK6DYqtscllQvG3DsaR63u8nyAePBAlkM0ML
 kPLFVN6zDMIv+eOQEkUO5vIuP4N9HS45QBq9k92sEs/+xP8ZcuOxvY1J0f6wDmKH0K/p
 5pbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797046058; x=1797650858;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YxCbfSsm54tkMFrss1L+TAK/xL21ZYfr7efWoUvgA2Q=;
 b=a4d3PHnFbO7fCzzXOOhGMtXqqLFg7i3B1GDMIb783mgxPzFkayRDoEMaIjTEUK0NtX
 KAZNojFB7Gk8Q5bcofQQBG4TCU8/M5onLMePfEXrq71C00dOyyxW6zxZ1xDDCQ2aMYS9
 CMl99sLNIJQ4l3xLK8aemaxQ4hryfoDrEgq/HRfN81r7Y3AX2nesD79RE0w92CY+s3tD
 7bXexLMd4D6xZn6r4u115ymqMZBMmBPmQzfSN5dQnmDCBIs9t5H0stZr9I+/elHJ8noH
 qJe/CgR7r2YMYbnh0kLdwilf9v2LFxI3RcIpDzKDV2MH6iHFjZjbSYHjgzbFhBmXkcl1
 J44w==
X-Gm-Message-State: AB4q+uF+RQxp9YPe8TW9CBtE+igiLZdHMjsmyfHw55Rb2rTPu5/0XwBY
 tT0o9lJdEIIvP9tABvfJJPZMihrdZunM/x0LK3owcOvYNU8FYkVIgAQ7IPJPNw==
X-Gm-Gg: AZFdTZe2312Uzf3LyKsHNHiksy1Rv/dgLFClIP88ZvUvedficP7OumpyuX0t8WDT44Q
 7y7bzC4DKMHEruRtDVr95wijx4tm3XHQqZn9c/MxB844QBPbh70RUyNxTX4fgWBU6EeFwBsPqRo
 8S3UM4IYNuqugY7tC9JSfnsnWzZUlH5mAPbV0ybKDcSm1HRJHQxYhyzXB9tyNgplaKYSUjQoeTr
 /FZ33KxqIe1ZS2zYj+D5nwOzAKvbaGbTxEtc5ehg2jY1njnP0Odw0YZgfAi5I2dwzhII4jTe21z
 AoA/H6yGWO6J7cYaWruWVfAcVc16ZZq0SBqgsc+F4u9m9NtDDh8HMg/WvCw5j9F2tHW1/y3vf09
 cycRWfbuDywqTE17Vh/W8BBRbZKdPOzyZijngpZ2zOBk8a25vz7n6j2MYRiL28nRvoLMiH4F01x
 cXBqEshruTAsGV4g3E4lxq6AptiBmR9SfG11zcIIaEHukx8Uv36chesJvXKjmuRiPOaQekJnKn7
 aRadoK+KbFJ886e3LMf0ztU7Fv8trhS6x7UhPj5Fysktzv8u0ll6mGvgSTz/B2aGTh/yiUB1rcj
 a8zpcLRNpw4LuFeabcOgzYoasKu1mYcL8F5+ZMxOqaWElIQRdp+PWMyeQqFXhqmADbwouJW3OcF
 z+gkx0XdghqRV0+J4PUJ3dkhwG4p4wZDPqcDaalBsGv0zkeYMXKEuLNkuPxxp0+7/pVIw
X-Received: by 2002:a05:6a00:8018:b0:8e1:bab1:bca with SMTP id
 d2e1a72fcca58-8e7c9a03067mr4468435b3a.58.1797046058105; 
 Fri, 11 Dec 2026 19:27:38 -0800 (PST)
Received: from mr55p01nt-relayp01.apple.com
 ([2600:100f:b21d:55f3:415:ab3b:6684:4723])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f206dd2fsm2960061b3a.31.2026.12.11.19.27.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 19:27:37 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v3] net/af_packet: report Rx checksum status
Date: Fri, 11 Dec 2026 19:27:35 -0800
Message-ID: <20261212032735.34033-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210081227.74083-1-scott.k.mitch1@gmail.com>
References: <20261210081227.74083-1-scott.k.mitch1@gmail.com>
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

The kernel passes the Rx checksum status in the virtio_net_hdr ahead of
each frame: VIRTIO_NET_HDR_F_DATA_VALID when the NIC or kernel verified
the L4 checksum (CHECKSUM_UNNECESSARY), and VIRTIO_NET_HDR_F_NEEDS_CSUM
when the packet comes from the local stack with a partial checksum. When
Rx UDP or TCP checksum offload is enabled, report these as
RTE_MBUF_F_RX_L4_CKSUM_GOOD and RTE_MBUF_F_RX_L4_CKSUM_NONE.
TP_STATUS_CSUM_VALID is not used: before Linux 6.1 it is also set for
CHECKSUM_COMPLETE, whose L4 checksum nothing has checked.

The kernel does not report the IPv4 header checksum, so with Rx IPv4
checksum offload enabled the PMD verifies it in software.

Applications on veth, for example, then no longer see packets from the
local stack as having bad checksums.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
v3:
* Rebased on next-net, which now has the Tx checksum patch.

v2:
* Take the L4 status from the Rx virtio_net_hdr, not TP_STATUS_CSUM_VALID,
  which before Linux 6.1 is also set for CHECKSUM_COMPLETE.
* Verify the Rx IPv4 header checksum in software.
* Test L4_CKSUM_GOOD through a TAP with IFF_NAPI, where GRO verifies the
  TCP checksum, and IPv4 good and bad.
* Depend on the Tx checksum patch, which sets PACKET_VNET_HDR.

 app/test/test_pmd_af_packet.c             | 208 +++++++++++++++++++++-
 doc/guides/nics/af_packet.rst             |   8 +
 doc/guides/rel_notes/release_27_03.rst    |   2 +
 drivers/net/af_packet/rte_eth_af_packet.c |  61 ++++++-
 4 files changed, 269 insertions(+), 10 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 459971e38c..56b20d5091 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -7,6 +7,7 @@
 #include <inttypes.h>
 #include <sys/ioctl.h>
 #include <sys/socket.h>
+#include <sys/uio.h>
 #include <linux/if.h>
 #include <linux/if_packet.h>
 #include <linux/if_tun.h>
@@ -82,6 +83,7 @@ struct tag_count {
 /* Test device names */
 #define AF_PACKET_DEV_NAME "net_af_packet_test"
 #define TAP_DEV_NAME "dpdkafptest"
+#define TAP_VNET_DEV_NAME "dpdkafpvnet"
 
 /* Frames built by fill_seq_frame(), with an IEEE local experimental EtherType */
 #define TEST_ETHER_TYPE 0x88B5
@@ -114,11 +116,11 @@ static bool port_created;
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
@@ -131,7 +133,7 @@ create_tap_interface(const char *name)
 	}
 
 	memset(&ifr, 0, sizeof(ifr));
-	ifr.ifr_flags = IFF_TAP | IFF_NO_PI;
+	ifr.ifr_flags = IFF_TAP | IFF_NO_PI | flags;
 	snprintf(ifr.ifr_name, IFNAMSIZ, "%s", name);
 
 	ret = ioctl(fd, TUNSETIFF, &ifr);
@@ -436,19 +438,18 @@ layout_devargs(char *buf, size_t size, const char *extra)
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
@@ -464,6 +465,16 @@ create_test_port(const char *name, const char *args, uint64_t tx_offloads,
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
@@ -691,7 +702,7 @@ test_af_packet_setup(void)
 	}
 
 	/* Create TAP interface for testing */
-	tap_fd = create_tap_interface(TAP_DEV_NAME);
+	tap_fd = create_tap_interface(TAP_DEV_NAME, 0);
 	if (tap_fd >= 0)
 		tap_created = true;
 	else {
@@ -2465,6 +2476,184 @@ test_af_packet_tx_cksum(void)
 	return ret;
 }
 
+/* Rx checksum test frames: two seq frames, then IPv4 TCP frames with id as source port */
+enum { RXCK_PARTIAL, RXCK_PLAIN, RXCK_TCP, RXCK_BAD_IP, RXCK_NB };
+#define RXCK_TCP_DST_PORT 0x4321
+#define RXCK_FLAGS_MASK (RTE_MBUF_F_RX_L4_CKSUM_MASK | RTE_MBUF_F_RX_IP_CKSUM_MASK)
+
+/* Helper: Build Rx checksum test frame id and its virtio_net_hdr. Returns its length. */
+static size_t
+build_rx_cksum_frame(uint8_t *frame, unsigned int id, struct virtio_net_hdr *vh)
+{
+	struct rte_ether_hdr *eth = (struct rte_ether_hdr *)frame;
+	struct rte_ipv4_hdr *ip = (struct rte_ipv4_hdr *)(eth + 1);
+	struct rte_tcp_hdr *tcp = (struct rte_tcp_hdr *)(ip + 1);
+
+	memset(vh, 0, sizeof(*vh));
+	if (id < RXCK_TCP) {
+		/* partial: the kernel only needs csum_start past a minimum IP header */
+		if (id == RXCK_PARTIAL) {
+			vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+			vh->csum_start = sizeof(*eth) + sizeof(*ip);
+		}
+		fill_seq_frame(frame, TEST_FRAME_LEN, &FD_MAC_TAG, id);
+		return TEST_FRAME_LEN;
+	}
+
+	/* exact IP length, ID 0 and DF so GRO checks the TCP checksum */
+	memset(frame, 0, sizeof(*eth) + sizeof(*ip) + sizeof(*tcp));
+	memset(&eth->dst_addr, 0xFF, RTE_ETHER_ADDR_LEN);
+	rte_ether_addr_copy(&FD_MAC_TAG, &eth->src_addr);
+	eth->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
+	ip->version_ihl = RTE_IPV4_VHL_DEF;
+	ip->total_length = rte_cpu_to_be_16(sizeof(*ip) + sizeof(*tcp));
+	ip->fragment_offset = rte_cpu_to_be_16(RTE_IPV4_HDR_DF_FLAG);
+	ip->time_to_live = 64;
+	ip->next_proto_id = IPPROTO_TCP;
+	ip->src_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 1));
+	ip->dst_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 2));
+	tcp->src_port = rte_cpu_to_be_16(id);
+	tcp->dst_port = rte_cpu_to_be_16(RXCK_TCP_DST_PORT);
+	tcp->data_off = (sizeof(*tcp) / 4) << 4;
+	tcp->tcp_flags = RTE_TCP_ACK_FLAG;
+	tcp->cksum = rte_ipv4_udptcp_cksum(ip, tcp);
+	ip->hdr_checksum = rte_ipv4_cksum(ip);
+	if (id == RXCK_BAD_IP)
+		ip->hdr_checksum ^= 0xffff;
+	return sizeof(*eth) + sizeof(*ip) + sizeof(*tcp);
+}
+
+/* Helper: Return the id of a frame from build_rx_cksum_frame(), or -1. */
+static int
+rx_cksum_frame_id(const uint8_t *frame, size_t len)
+{
+	const struct rte_ether_hdr *eth = (const struct rte_ether_hdr *)frame;
+	const struct rte_tcp_hdr *tcp;
+	int64_t seq;
+	uint16_t id;
+
+	seq = check_seq_frame(frame, len, &FD_MAC_TAG, TEST_FRAME_LEN);
+	if (seq >= 0 && seq < RXCK_TCP)
+		return seq;
+	if (len < sizeof(*eth) + sizeof(struct rte_ipv4_hdr) + sizeof(*tcp) ||
+	    eth->ether_type != rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4) ||
+	    !rte_is_same_ether_addr(&eth->src_addr, &FD_MAC_TAG))
+		return -1;
+	tcp = (const struct rte_tcp_hdr *)(frame + sizeof(*eth) + sizeof(struct rte_ipv4_hdr));
+	id = rte_be_to_cpu_16(tcp->src_port);
+	if (tcp->dst_port != rte_cpu_to_be_16(RXCK_TCP_DST_PORT) || id < RXCK_TCP || id >= RXCK_NB)
+		return -1;
+	return id;
+}
+
+/*
+ * Helper: Inject the Rx checksum test frames through fd and check the L4 and
+ * IP checksum flags the port reports for each.
+ */
+static int
+check_rx_cksum_flags(int fd, uint16_t pid, const uint64_t *expect)
+{
+	uint8_t frame[TEST_FRAME_LEN];
+	struct virtio_net_hdr vh;
+	struct iovec iov[2] = {
+		{ .iov_base = &vh, .iov_len = sizeof(vh) },
+		{ .iov_base = frame },
+	};
+	struct rte_mbuf *bufs[BURST_SIZE];
+	bool seen[RXCK_NB] = { false };
+	unsigned int i, nb_seen = 0;
+	uint64_t elapsed, flags;
+	uint16_t j, nb_rx;
+	int id, ret = TEST_SUCCESS;
+
+	for (i = 0; i < RXCK_NB; i++) {
+		iov[1].iov_len = build_rx_cksum_frame(frame, i, &vh);
+		if (writev(fd, iov, RTE_DIM(iov)) != (ssize_t)(sizeof(vh) + iov[1].iov_len)) {
+			printf("TAP write failed: %s\n", strerror(errno));
+			return TEST_FAILED;
+		}
+	}
+
+	for (elapsed = 0; nb_seen < RXCK_NB && elapsed < TAP_READ_TIMEOUT_US;
+	     elapsed += STATS_POLL_INTERVAL_US) {
+		nb_rx = rte_eth_rx_burst(pid, 0, bufs, BURST_SIZE);
+		for (j = 0; j < nb_rx; j++) {
+			id = rx_cksum_frame_id(rte_pktmbuf_mtod(bufs[j], uint8_t *),
+					       rte_pktmbuf_data_len(bufs[j]));
+			if (id < 0 || seen[id])
+				continue;
+			seen[id] = true;
+			nb_seen++;
+			flags = bufs[j]->ol_flags & RXCK_FLAGS_MASK;
+			if (flags != expect[id]) {
+				printf("Frame %d: cksum flags 0x%" PRIx64 ", expected 0x%" PRIx64 "\n",
+				       id, flags, expect[id]);
+				ret = TEST_FAILED;
+			}
+		}
+		rte_pktmbuf_free_bulk(bufs, nb_rx);
+		if (nb_rx == 0)
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+	}
+	if (nb_seen < RXCK_NB) {
+		printf("RX: %u of %u frames arrived\n", nb_seen, RXCK_NB);
+		return TEST_FAILED;
+	}
+	return ret;
+}
+
+/*
+ * Test: Rx checksum status, through a TAP with IFF_NAPI so GRO checks TCP
+ * checksums. A partial frame (NEEDS_CSUM) is reported as L4 checksum none, a
+ * TCP frame GRO verified as L4 checksum good, and IPv4 headers as IP checksum
+ * good or bad. With the offloads disabled no flags are reported.
+ */
+static int
+test_af_packet_rx_cksum(void)
+{
+	static const uint64_t enabled[RXCK_NB] = {
+		[RXCK_PARTIAL] = RTE_MBUF_F_RX_L4_CKSUM_NONE,
+		[RXCK_PLAIN] = 0,
+		[RXCK_TCP] = RTE_MBUF_F_RX_L4_CKSUM_GOOD | RTE_MBUF_F_RX_IP_CKSUM_GOOD,
+		[RXCK_BAD_IP] = RTE_MBUF_F_RX_IP_CKSUM_BAD,
+	};
+	static const uint64_t disabled[RXCK_NB] = { 0 };
+	const char *name = "net_af_packet_rx_cksum";
+	struct rte_eth_conf conf = {
+		.rxmode.offloads = RTE_ETH_RX_OFFLOAD_IPV4_CKSUM |
+			RTE_ETH_RX_OFFLOAD_UDP_CKSUM | RTE_ETH_RX_OFFLOAD_TCP_CKSUM,
+	};
+	uint16_t pid;
+	int fd, ret;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	fd = create_tap_interface(TAP_VNET_DEV_NAME, IFF_VNET_HDR | IFF_NAPI);
+	if (fd < 0) {
+		printf("SKIPPED: TAP interface with IFF_VNET_HDR and IFF_NAPI not available\n");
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
@@ -2495,6 +2684,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_tx_ring_full),
 		TEST_CASE(test_af_packet_tx_cksum),
+		TEST_CASE(test_af_packet_rx_cksum),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/doc/guides/nics/af_packet.rst b/doc/guides/nics/af_packet.rst
index 1403c56b00..dc2c762654 100644
--- a/doc/guides/nics/af_packet.rst
+++ b/doc/guides/nics/af_packet.rst
@@ -102,5 +102,13 @@ Features and Limitations
    checksum, in the NIC when it supports it. Tunnel offloads are not supported;
    packets that request checksums with tunnel offload flags, or with IPv6
    extension headers other than Hop-by-Hop and Destination Options, are dropped.
+*  With ``RTE_ETH_RX_OFFLOAD_UDP_CKSUM`` or ``RTE_ETH_RX_OFFLOAD_TCP_CKSUM``
+   enabled, the PMD reports the checksum status from the Rx ``virtio_net_hdr``:
+   ``RTE_MBUF_F_RX_L4_CKSUM_GOOD`` when the NIC or kernel verified the L4
+   checksum (``CHECKSUM_UNNECESSARY``), ``RTE_MBUF_F_RX_L4_CKSUM_NONE`` for
+   packets from the local stack whose checksum is not yet filled in, and
+   unknown otherwise.
+   With ``RTE_ETH_RX_OFFLOAD_IPV4_CKSUM`` enabled, the PMD verifies the IPv4
+   header checksum, which the kernel does not report.
 *  The PMD will add the kernel packet timestamp with nanoseconds resolution and
    UNIX origo, i.e. time since 1-JAN-1970 UTC, if ``RTE_ETH_RX_OFFLOAD_TIMESTAMP`` is enabled.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index cd7395ea88..ed342b8308 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -60,6 +60,8 @@ New Features
   * Added Tx checksum offload for IPv4, UDP and TCP, completed by the kernel
     through ``PACKET_VNET_HDR``. The header takes 10 bytes from every Rx and Tx
     frame, so the largest packet for a given ``framesz`` is 10 bytes smaller.
+  * Added Rx L4 checksum status reported by the kernel, and Rx IPv4 header
+    checksum verification.
 
 * **Updated Huawei hinic3 ethernet driver.**
 
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 920c7293ee..93d23f6712 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -85,6 +85,8 @@ struct __rte_cache_aligned pkt_rx_queue {
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
 	uint8_t scatter_enabled;
+	uint8_t rx_cksum;
+	uint8_t rx_ip_cksum;
 	uint8_t ignore_outgoing;
 
 	volatile unsigned long rx_pkts;
@@ -121,6 +123,8 @@ struct pmd_internals {
 	struct pkt_tx_queue *tx_queue;
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
+	uint8_t rx_cksum;
+	uint8_t rx_ip_cksum;
 };
 
 static const char *valid_arguments[] = {
@@ -205,6 +209,37 @@ tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
 			rte_memory_order_release);
 }
 
+/* Verify the IPv4 header checksum, which the kernel does not report, in the frame */
+static inline uint64_t
+af_packet_rx_ip_cksum(const uint8_t *data, uint32_t len)
+{
+	const struct rte_ether_hdr *eth = (const struct rte_ether_hdr *)data;
+	const struct rte_ipv4_hdr *ip;
+	uint32_t l2_len = sizeof(*eth);
+	uint16_t type;
+	int i;
+
+	if (unlikely(len < l2_len))
+		return RTE_MBUF_F_RX_IP_CKSUM_UNKNOWN;
+	type = eth->ether_type;
+	/* the kernel usually strips the outer tag; skip up to two left in the data */
+	for (i = 0; i < 2 && (type == RTE_BE16(RTE_ETHER_TYPE_VLAN) ||
+			      type == RTE_BE16(RTE_ETHER_TYPE_QINQ)); i++) {
+		if (unlikely(len < l2_len + sizeof(struct rte_vlan_hdr)))
+			return RTE_MBUF_F_RX_IP_CKSUM_UNKNOWN;
+		type = ((const struct rte_vlan_hdr *)(data + l2_len))->eth_proto;
+		l2_len += sizeof(struct rte_vlan_hdr);
+	}
+	if (type != RTE_BE16(RTE_ETHER_TYPE_IPV4))
+		return RTE_MBUF_F_RX_IP_CKSUM_UNKNOWN;
+
+	ip = (const struct rte_ipv4_hdr *)(data + l2_len);
+	if (unlikely(len < l2_len + sizeof(*ip) || rte_ipv4_hdr_len(ip) < sizeof(*ip) ||
+		     len < l2_len + rte_ipv4_hdr_len(ip)))
+		return RTE_MBUF_F_RX_IP_CKSUM_BAD;
+	return rte_ipv4_cksum(ip) == 0 ? RTE_MBUF_F_RX_IP_CKSUM_GOOD : RTE_MBUF_F_RX_IP_CKSUM_BAD;
+}
+
 static uint16_t
 eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
@@ -297,6 +332,22 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 		}
 
+		/*
+		 * The kernel sets DATA_VALID only for CHECKSUM_UNNECESSARY; before Linux 6.1
+		 * TP_STATUS_CSUM_VALID also covers unchecked CHECKSUM_COMPLETE, so it isn't used.
+		 */
+		if (pkt_q->rx_cksum) {
+			const struct virtio_net_hdr *vh = (const struct virtio_net_hdr *)
+				((uint8_t *)ppd + ppd->tp_mac - sizeof(*vh));
+
+			if (vh->flags & VIRTIO_NET_HDR_F_DATA_VALID)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+			else if (vh->flags & VIRTIO_NET_HDR_F_NEEDS_CSUM)
+				mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_NONE;
+		}
+		if (pkt_q->rx_ip_cksum)
+			mbuf->ol_flags |= af_packet_rx_ip_cksum(pbuf, pkt_len);
+
 		/* add kernel provided timestamp when offloading is enabled */
 		if (pkt_q->timestamp_offloading) {
 			/* since TPACKET_V2 timestamps are provided in nanoseconds resolution */
@@ -600,6 +651,9 @@ eth_dev_configure(struct rte_eth_dev *dev)
 
 	internals->vlan_strip = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP);
 	internals->timestamp_offloading = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP);
+	internals->rx_cksum = !!(rxmode->offloads &
+		(RTE_ETH_RX_OFFLOAD_UDP_CKSUM | RTE_ETH_RX_OFFLOAD_TCP_CKSUM));
+	internals->rx_ip_cksum = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_IPV4_CKSUM);
 	return 0;
 }
 
@@ -624,7 +678,10 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 		RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
 	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
 		RTE_ETH_RX_OFFLOAD_TIMESTAMP |
-		RTE_ETH_RX_OFFLOAD_SCATTER;
+		RTE_ETH_RX_OFFLOAD_SCATTER |
+		RTE_ETH_RX_OFFLOAD_IPV4_CKSUM |
+		RTE_ETH_RX_OFFLOAD_UDP_CKSUM |
+		RTE_ETH_RX_OFFLOAD_TCP_CKSUM;
 
 	return 0;
 }
@@ -818,6 +875,8 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 	pkt_q->in_port = dev->data->port_id;
 	pkt_q->vlan_strip = internals->vlan_strip;
 	pkt_q->timestamp_offloading = internals->timestamp_offloading;
+	pkt_q->rx_cksum = internals->rx_cksum;
+	pkt_q->rx_ip_cksum = internals->rx_ip_cksum;
 	pkt_q->scatter_enabled = scatter_enabled;
 
 	return 0;
-- 
2.54.0 (Apple Git-157)


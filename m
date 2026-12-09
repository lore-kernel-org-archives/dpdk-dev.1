Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2058F606A334
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B14GdiA7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 79E604026D;
	Wed,  9 Dec 2026 08:30:05 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id DBD724013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 08:30:03 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so327558b3a.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 23:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801402; x=1797406202; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nrMleHFKbgVa1dF5VF9GmuAXGOnPvZFLMV4QD0KEzTw=;
 b=B14GdiA7TRjb16zFpRxsIDE3gOMG5XdnvvoAnnvvRrwwBC+L81fIyC48mAfI/W46Qh
 YMnigJqWTzRrXU89HF+/EUaChGQrdrYeyndrzehnD4fkaaquy4a7ztH7P2kGTy6FHQQU
 NagZSRELhS3KWa76HTLMG7MCkSfXIZJ9kUxcKG/nfwjvvwHb5nAvOGyU+stsZYiWL5qE
 hfep8OOa8hSpKm1ZDecwdvcoQFGot6tPYs2wPpN5gbTWDh7GwwYMe0Maz/2N2dHkiKz1
 KPqcqD9UiWS9UkCQDdcgv12FxugezpbLnH+Sy2qDrj9zWte2W7KSFUZkwBj9NdAcol65
 CAXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801402; x=1797406202;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nrMleHFKbgVa1dF5VF9GmuAXGOnPvZFLMV4QD0KEzTw=;
 b=OzG21J4KFJGnSsCeV4pQY6seaEt6GPFkQ863yvxyZhNts8tx1Zb8hw9VE8iVIzqD1e
 iIWczmPBHRpPD1juPIfg9uuDo8qi6DsRe10N7vJtbJYb/WXWSxOREBFE+LwJmOCMUQFI
 5BPLyyQM1rpxHbeH81ZE+CUnmJmxzkO10IuXRv2VV5wEcLU/V8jaHgMor54WkFMmrOtY
 yokt8sFsk07FeZ37kLvSpgR3gVVxPB6zQdQZeKMQcmIdPm55ZdgRhqOgbMmtkkrfexEK
 I8FQvyuxaHd3QnNNxWrJfPeDNqU65CIRHzOfrV9vqV5VxanC/it03XlvpRuzlhjWox7s
 c2IA==
X-Gm-Message-State: AB4q+uGp6fSl4WmZxdKmOzFx2OXSiYKV0nHpUJt6Bk5ZSq9lWGq1IIUd
 4EfEHvBnH4RoNaC1MsD8PdMladmY+VM7fg+nP+e3cJinKn8/Xd5STIjSzHP+dw==
X-Gm-Gg: AZFdTZcg8J2jqzijgy0l5HEShxbp+KqHlGMT+rItQwktJyQVj+7ec064jn4jw9lzytD
 sc/kI9hxrZ2w7EO8lkOVKAj/cN9VrrGD9ifcispQ0UVfwz2K3M3BECJ8xfqd/Tu8bhK2JSLdSA8
 lt31UHbF5lg5f7dGHVB6CZ/PCXlJ1kyhqUcEzDVTy5FRfhedVDW70/saB6bdcx3D+dR5VEGdYDU
 7jYc1o19Uk90v/4mPR/pfchR6mXYzgqKI+j8aj0BC9uMz1R0MfMW6/KixCINEVqCO4EbIsLQgew
 b6E37RLkoSfS2nRNmspPIMHSAlXTKgMoINmLjupRUHsZTFAiyKBL2jmYQ4CpQ1uDw/m+qI1T3f+
 FkCKMDczH9rhQN9GklNXYA+FkvYMwfK6BpOUcFuj1vpSagEnJTdCQ4KajbeL8srCDZa1kiPb05k
 E7YIpwxwhGzETTG5WZgc5SI3AdJShCNwMnJoKDI4I3XCh2H4pzPPZVgfTUfXry3UUc5lxF6NLB3
 kS6rDL3Ds4JRI2+bUMbpdw5RhDuZoL6u3UHaIwgIcC8cVe0fe/17oJMiQ2oQrDel8jajo9V1YCp
 +9qewHWr6d6TFwNLPKgZkIK0X1PKCqXrfh9kzDzQQJ3kIwUTwHmkLon7pjiFR4YolYiBgdld0j3
 Fdnog/2Qk1DHM0raMdZOtBo/TVChoWvQMJmhCFDtnwAIiHaYyYQPFZf9xsqqJ
X-Received: by 2002:a05:6a00:9286:b0:8dc:7ad2:b925 with SMTP id
 d2e1a72fcca58-8e4ff3eef2fmr1980623b3a.30.1796801401842; 
 Tue, 08 Dec 2026 23:30:01 -0800 (PST)
Received: from mr41p01nt-relayp03.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc95fe64sm1109383b3a.51.2026.12.08.23.30.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 23:30:01 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH] net/af_packet: add Tx checksum offload
Date: Tue,  8 Dec 2026 23:29:57 -0800
Message-ID: <20261209072957.4430-1-scott.k.mitch1@gmail.com>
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

Set PACKET_VNET_HDR so each frame carries a virtio_net_hdr, and use it
for IPv4, UDP and TCP Tx checksum offload. The PMD writes the IPv4 header
checksum and the L4 pseudo-header in the ring frame after the copy and
sets VIRTIO_NET_HDR_F_NEEDS_CSUM; the kernel completes the L4 checksum,
in the NIC when the device supports it. The mbuf is not written.

The header takes 10 bytes from each Rx and Tx frame. It is enabled by
default; vnet_hdr=0 disables it and the checksum offloads.

Tunnel offloads are not advertised: af_packet cannot mark an skb as
encapsulated, so NICs that parse headers would checksum the outer L4
header, not the inner one. A packet that requests checksums with tunnel
offload flags is dropped and counted in oerrors. An IPv6 Routing header
is not supported, as in lib/net.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
Depends-on: series-40289 ("net/af_packet ring and Tx fixes")

 app/test/test_pmd_af_packet.c             | 375 +++++++++++++++++++++-
 doc/guides/nics/af_packet.rst             |  12 +
 doc/guides/nics/features/af_packet.ini    |   2 +
 doc/guides/rel_notes/release_27_03.rst    |   5 +
 drivers/net/af_packet/rte_eth_af_packet.c | 178 +++++++++-
 5 files changed, 545 insertions(+), 27 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index ad481dfa2a..2ec73c2a4d 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -10,6 +10,7 @@
 #include <linux/if.h>
 #include <linux/if_packet.h>
 #include <linux/if_tun.h>
+#include <linux/virtio_net.h>
 #include <linux/sockios.h>
 #include <pthread.h>
 #include <stdbool.h>
@@ -24,10 +25,13 @@
 #include <rte_cycles.h>
 #include <rte_ethdev.h>
 #include <rte_ether.h>
+#include <rte_ip.h>
 #include <rte_lcore.h>
 #include <rte_mbuf.h>
 #include <rte_mempool.h>
 #include <rte_stdatomic.h>
+#include <rte_tcp.h>
+#include <rte_udp.h>
 
 #include "test.h"
 
@@ -88,13 +92,20 @@ struct tag_count {
 #define LAYOUT_FRAMESZ 1536
 #define LAYOUT_MIN_FRAMECNT 32
 #define LAYOUT_FRAME_LEN 1400
-/* Largest packet a LAYOUT_FRAMESZ frame holds on Tx */
-#define LAYOUT_TX_MAX_LEN (LAYOUT_FRAMESZ - (TPACKET2_HDRLEN - sizeof(struct sockaddr_ll)))
+/* Largest packet a LAYOUT_FRAMESZ frame holds on Tx, without and with the virtio_net_hdr */
+#define LAYOUT_TX_MAX_LEN_NO_VNET (LAYOUT_FRAMESZ - (TPACKET2_HDRLEN - sizeof(struct sockaddr_ll)))
+#define LAYOUT_TX_MAX_LEN (LAYOUT_TX_MAX_LEN_NO_VNET - sizeof(struct virtio_net_hdr))
 
 /* Tx ring size for the ring full test: at least this, and at least one page */
 #define TX_FULL_MIN_FRAMECNT 16u
 #define TX_FULL_MAX_FRAMECNT 64u
 
+/* Frames built by build_cksum_frame() */
+#define CKSUM_DST_PORT 0x5678
+#define CKSUM_PAYLOAD_LEN 32
+#define CKSUM_BAD 0xdead
+#define CKSUM_TCI 0x123
+
 static struct rte_mempool *mp;
 static uint16_t port_id = RTE_MAX_ETHPORTS;
 static int tap_fd = -1;
@@ -1782,12 +1793,12 @@ test_af_packet_frame_layout(void)
 }
 
 /*
- * Test: The largest frame that fits a ring slot is sent intact and one byte
+ * Helper: The largest frame that fits a ring slot is sent intact and one byte
  * more is dropped and counted as an error. A frame of max_rx_pktlen is
  * received intact and one byte more, which the kernel truncates, is dropped.
  */
 static int
-test_af_packet_frame_max_size(void)
+check_frame_max_size(const char *extra, uint32_t max_len)
 {
 	const char *name = "net_af_packet_maxsize";
 	struct rte_eth_dev_info dev_info;
@@ -1795,17 +1806,11 @@ test_af_packet_frame_max_size(void)
 	struct rte_mbuf *m;
 	char devargs[256];
 	uint8_t *data;
-	const uint32_t max_len = LAYOUT_TX_MAX_LEN;
 	uint16_t pid;
 	int flags, ret;
 
-	if (!tap_created) {
-		printf("SKIPPED: TAP interface not available (need root)\n");
-		return TEST_SKIPPED;
-	}
-
 	/* Keep the slot below the TAP MTU so the kernel accepts the largest frame */
-	layout_devargs(devargs, sizeof(devargs), "");
+	layout_devargs(devargs, sizeof(devargs), extra);
 	ret = create_test_port(name, devargs, 0, &pid);
 	TEST_ASSERT(ret == 0, "Failed to create port");
 
@@ -1816,8 +1821,8 @@ test_af_packet_frame_max_size(void)
 	ret = TEST_FAILED;
 	if (rte_eth_dev_info_get(pid, &dev_info) != 0)
 		goto out;
-	printf("framesz=%d max frame length: Tx %u Rx %u\n", LAYOUT_FRAMESZ, max_len,
-	       dev_info.max_rx_pktlen);
+	printf("framesz=%d%s max frame length: Tx %u Rx %u\n", LAYOUT_FRAMESZ, extra,
+	       max_len, dev_info.max_rx_pktlen);
 
 	if (check_tx_seq(pid, 1, max_len) != TEST_SUCCESS ||
 	    check_rx_seq(pid, 1, dev_info.max_rx_pktlen) != TEST_SUCCESS)
@@ -1852,6 +1857,20 @@ test_af_packet_frame_max_size(void)
 	return ret;
 }
 
+/* Test: Maximum frame sizes, with the default virtio_net_hdr and without it. */
+static int
+test_af_packet_frame_max_size(void)
+{
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	if (check_frame_max_size("", LAYOUT_TX_MAX_LEN) != TEST_SUCCESS)
+		return TEST_FAILED;
+	return check_frame_max_size(",vnet_hdr=0", LAYOUT_TX_MAX_LEN_NO_VNET);
+}
+
 /*
  * Test: VLAN insertion happens before the size check. A frame that only
  * exceeds the slot after its tag is inserted is dropped; one that fits is
@@ -2117,6 +2136,335 @@ test_af_packet_tx_ring_full(void)
 	return ret;
 }
 
+/*
+ * Helper: Build an IPv4 or IPv6 UDP/TCP frame that asks for software
+ * checksums, with garbage in the checksum fields and id as L4 source port.
+ */
+static struct rte_mbuf *
+build_cksum_frame(uint8_t proto, bool ipv6, uint16_t id)
+{
+	const size_t l3_len = ipv6 ? sizeof(struct rte_ipv6_hdr) :
+			      sizeof(struct rte_ipv4_hdr);
+	const size_t l4_len = proto == IPPROTO_UDP ? sizeof(struct rte_udp_hdr) :
+			      sizeof(struct rte_tcp_hdr);
+	const size_t len = sizeof(struct rte_ether_hdr) + l3_len + l4_len +
+			   CKSUM_PAYLOAD_LEN;
+	struct rte_ether_hdr *eth;
+	struct rte_mbuf *m;
+	uint8_t *l3, *l4;
+
+	m = rte_pktmbuf_alloc(mp);
+	if (m == NULL)
+		return NULL;
+	eth = (struct rte_ether_hdr *)rte_pktmbuf_append(m, len);
+	if (eth == NULL) {
+		rte_pktmbuf_free(m);
+		return NULL;
+	}
+	memset(eth, 0xa5, len);
+	memset(&eth->dst_addr, 0xFF, RTE_ETHER_ADDR_LEN);
+	rte_ether_addr_copy(&DEV_MAC_TAG, &eth->src_addr);
+	l3 = (uint8_t *)(eth + 1);
+	l4 = l3 + l3_len;
+
+	if (ipv6) {
+		struct rte_ipv6_hdr *ip6 = (struct rte_ipv6_hdr *)l3;
+
+		eth->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV6);
+		memset(ip6, 0, sizeof(*ip6));
+		ip6->vtc_flow = rte_cpu_to_be_32(6u << 28);
+		ip6->payload_len = rte_cpu_to_be_16(l4_len + CKSUM_PAYLOAD_LEN);
+		ip6->proto = proto;
+		ip6->hop_limits = 64;
+		ip6->src_addr = (struct rte_ipv6_addr)RTE_IPV6(0xfd00, 0, 0, 0, 0, 0, 0, 1);
+		ip6->dst_addr = (struct rte_ipv6_addr)RTE_IPV6(0xfd00, 0, 0, 0, 0, 0, 0, 2);
+		m->ol_flags = RTE_MBUF_F_TX_IPV6;
+	} else {
+		struct rte_ipv4_hdr *ip = (struct rte_ipv4_hdr *)l3;
+
+		eth->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
+		memset(ip, 0, sizeof(*ip));
+		ip->version_ihl = RTE_IPV4_VHL_DEF;
+		ip->total_length = rte_cpu_to_be_16(l3_len + l4_len + CKSUM_PAYLOAD_LEN);
+		ip->time_to_live = 64;
+		ip->next_proto_id = proto;
+		ip->hdr_checksum = CKSUM_BAD;
+		ip->src_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 1));
+		ip->dst_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 2));
+		m->ol_flags = RTE_MBUF_F_TX_IPV4 | RTE_MBUF_F_TX_IP_CKSUM;
+	}
+
+	if (proto == IPPROTO_UDP) {
+		struct rte_udp_hdr *udp = (struct rte_udp_hdr *)l4;
+
+		udp->src_port = rte_cpu_to_be_16(id);
+		udp->dst_port = rte_cpu_to_be_16(CKSUM_DST_PORT);
+		udp->dgram_len = rte_cpu_to_be_16(l4_len + CKSUM_PAYLOAD_LEN);
+		udp->dgram_cksum = CKSUM_BAD;
+		m->ol_flags |= RTE_MBUF_F_TX_UDP_CKSUM;
+	} else {
+		struct rte_tcp_hdr *tcp = (struct rte_tcp_hdr *)l4;
+
+		memset(tcp, 0, sizeof(*tcp));
+		tcp->src_port = rte_cpu_to_be_16(id);
+		tcp->dst_port = rte_cpu_to_be_16(CKSUM_DST_PORT);
+		tcp->data_off = (sizeof(*tcp) / 4) << 4;
+		tcp->tcp_flags = RTE_TCP_ACK_FLAG;
+		tcp->cksum = CKSUM_BAD;
+		m->ol_flags |= RTE_MBUF_F_TX_TCP_CKSUM;
+	}
+	m->l2_len = sizeof(*eth);
+	m->l3_len = l3_len;
+	return m;
+}
+
+/* Helper: Move the bytes of single-segment m from offset at into a second segment. */
+static int
+split_mbuf(struct rte_mbuf *m, uint16_t at)
+{
+	uint16_t n = rte_pktmbuf_data_len(m) - at;
+	struct rte_mbuf *tail;
+	void *dst;
+
+	tail = rte_pktmbuf_alloc(mp);
+	if (tail == NULL)
+		return -1;
+	dst = rte_pktmbuf_append(tail, n);
+	if (dst == NULL) {
+		rte_pktmbuf_free(tail);
+		return -1;
+	}
+	memcpy(dst, rte_pktmbuf_mtod_offset(m, void *, at), n);
+	rte_pktmbuf_trim(m, n);
+	if (rte_pktmbuf_chain(m, tail) != 0) {
+		rte_pktmbuf_free(tail);
+		return -1;
+	}
+	return 0;
+}
+
+/* Helper: Insert an 8-byte Hop-by-Hop header after the IPv6 header of single-segment m. */
+static int
+add_ipv6_hopopts(struct rte_mbuf *m)
+{
+	const uint16_t l4_len = rte_pktmbuf_data_len(m) - m->l2_len - m->l3_len;
+	struct rte_ipv6_hdr *ip6;
+	uint8_t *ext;
+
+	if (rte_pktmbuf_append(m, 8) == NULL)
+		return -1;
+	ip6 = rte_pktmbuf_mtod_offset(m, struct rte_ipv6_hdr *, m->l2_len);
+	ext = (uint8_t *)(ip6 + 1);
+	memmove(ext + 8, ext, l4_len);
+	/* next header, length 0 (8 bytes), then a 4-byte PadN option */
+	ext[0] = ip6->proto;
+	ext[1] = 0;
+	ext[2] = 1;
+	ext[3] = 4;
+	memset(ext + 4, 0, 4);
+	ip6->proto = IPPROTO_HOPOPTS;
+	ip6->payload_len = rte_cpu_to_be_16(rte_be_to_cpu_16(ip6->payload_len) + 8);
+	m->l3_len += 8;
+	return 0;
+}
+
+/*
+ * Helper: Check a frame from build_cksum_frame(), which may carry a VLAN tag.
+ * Returns its id, -1 if it is some other frame, -2 if a checksum is wrong.
+ */
+static int
+check_cksum_frame(const uint8_t *frame, size_t len)
+{
+	const struct rte_ether_hdr *eth = (const struct rte_ether_hdr *)frame;
+	size_t off = sizeof(*eth);
+	uint16_t type = eth->ether_type;
+	const struct rte_udp_hdr *l4;
+	const void *l3;
+	int bad;
+
+	if (len < off || !rte_is_same_ether_addr(&eth->src_addr, &DEV_MAC_TAG))
+		return -1;
+	if (type == rte_cpu_to_be_16(RTE_ETHER_TYPE_VLAN)) {
+		const struct rte_vlan_hdr *vh = (const struct rte_vlan_hdr *)(frame + off);
+
+		off += sizeof(*vh);
+		if (len < off || rte_be_to_cpu_16(vh->vlan_tci) != CKSUM_TCI)
+			return -1;
+		type = vh->eth_proto;
+	}
+	l3 = frame + off;
+	if (type == rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4)) {
+		off += sizeof(struct rte_ipv4_hdr);
+	} else if (type == rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV6)) {
+		off += sizeof(struct rte_ipv6_hdr);
+		if (len < off + 2)
+			return -1;
+		/* Hop-by-Hop header from add_ipv6_hopopts() */
+		if (((const struct rte_ipv6_hdr *)l3)->proto == IPPROTO_HOPOPTS)
+			off += 8 * (frame[off + 1] + 1);
+	} else {
+		return -1;
+	}
+	l4 = (const struct rte_udp_hdr *)(frame + off);
+	if (len < off + sizeof(*l4) || l4->dst_port != rte_cpu_to_be_16(CKSUM_DST_PORT))
+		return -1;
+
+	if (type == rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4)) {
+		bad = rte_ipv4_cksum(l3) != 0 || rte_ipv4_udptcp_cksum_verify(l3, l4) != 0;
+	} else {
+		/* verify with the L4 length and protocol, past any extension header */
+		struct rte_ipv6_hdr ph = *(const struct rte_ipv6_hdr *)l3;
+		const size_t ext_len = (const uint8_t *)l4 - (const uint8_t *)l3 - sizeof(ph);
+
+		if (ext_len != 0)
+			ph.proto = ((const uint8_t *)l3)[sizeof(ph)];
+		ph.payload_len = rte_cpu_to_be_16(rte_be_to_cpu_16(ph.payload_len) - ext_len);
+		bad = rte_ipv6_udptcp_cksum_verify(&ph, l4) != 0;
+	}
+	if (bad) {
+		printf("Bad checksum in frame %u\n", rte_be_to_cpu_16(l4->src_port));
+		return -2;
+	}
+	return rte_be_to_cpu_16(l4->src_port);
+}
+
+/*
+ * Test: TX checksum offload through the virtio_net_hdr. Checksums are filled
+ * in for IPv4 and IPv6, UDP and TCP, with an IPv6 extension header, with a
+ * VLAN inserted, with headers split across segments, with bytes past the IP
+ * length and for a clone whose data must not change. Frames whose IP length
+ * doesn't fit the packet, or with tunnel offload flags, are dropped. Without
+ * the virtio_net_hdr the offloads are not available.
+ */
+static int
+test_af_packet_tx_cksum(void)
+{
+	const uint64_t offloads = RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+		RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD_TCP_CKSUM |
+		RTE_ETH_TX_OFFLOAD_VLAN_INSERT | RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
+	enum {
+		V4_UDP, V4_TCP, V6_UDP, V6_TCP, V6_EXT, V4_VLAN, V4_SPLIT, V4_PAD,
+		V6_CLONE, V4_BAD, V4_TUNNEL, NB_CASES /* frames from V4_BAD on are dropped */
+	};
+	const char *name = "net_af_packet_cksum";
+	struct rte_eth_dev_info dev_info;
+	struct rte_eth_stats stats;
+	struct rte_mbuf *m[NB_CASES] = { NULL };
+	struct rte_mbuf *orig = NULL;
+	const struct rte_tcp_hdr *orig_tcp;
+	uint8_t buf[RTE_MBUF_DEFAULT_BUF_SIZE];
+	char *pad;
+	unsigned int seen = 0, i;
+	const unsigned int want = (1u << V4_BAD) - 1;
+	uint64_t elapsed;
+	uint16_t pid;
+	ssize_t len;
+	int flags, ret, id;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	ret = create_test_port(name, "iface=" TAP_DEV_NAME ",vnet_hdr=0", offloads, &pid);
+	TEST_ASSERT(ret != 0, "Checksum offloads accepted with vnet_hdr=0");
+
+	ret = create_test_port(name, "iface=" TAP_DEV_NAME, offloads, &pid);
+	TEST_ASSERT(ret == 0, "Failed to create port");
+
+	flags = fcntl(tap_fd, F_GETFL, 0);
+	fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
+	tap_drain();
+
+	ret = TEST_FAILED;
+	if (rte_eth_dev_info_get(pid, &dev_info) != 0 ||
+	    (dev_info.tx_offload_capa & offloads) != offloads) {
+		printf("Checksum offloads not advertised\n");
+		goto out;
+	}
+
+	m[V4_UDP] = build_cksum_frame(IPPROTO_UDP, false, V4_UDP);
+	m[V4_TCP] = build_cksum_frame(IPPROTO_TCP, false, V4_TCP);
+	m[V6_UDP] = build_cksum_frame(IPPROTO_UDP, true, V6_UDP);
+	m[V6_TCP] = build_cksum_frame(IPPROTO_TCP, true, V6_TCP);
+	m[V6_EXT] = build_cksum_frame(IPPROTO_UDP, true, V6_EXT);
+	m[V4_VLAN] = build_cksum_frame(IPPROTO_TCP, false, V4_VLAN);
+	m[V4_SPLIT] = build_cksum_frame(IPPROTO_UDP, false, V4_SPLIT);
+	m[V4_PAD] = build_cksum_frame(IPPROTO_TCP, false, V4_PAD);
+	orig = build_cksum_frame(IPPROTO_TCP, true, V6_CLONE);
+	m[V4_BAD] = build_cksum_frame(IPPROTO_UDP, false, V4_BAD);
+	m[V4_TUNNEL] = build_cksum_frame(IPPROTO_UDP, false, V4_TUNNEL);
+	if (orig != NULL)
+		m[V6_CLONE] = rte_pktmbuf_clone(orig, mp);
+	for (i = 0; i < NB_CASES; i++)
+		if (m[i] == NULL)
+			break;
+	if (i < NB_CASES) {
+		rte_pktmbuf_free_bulk(m, NB_CASES);
+		goto out;
+	}
+
+	m[V4_VLAN]->ol_flags |= RTE_MBUF_F_TX_VLAN;
+	m[V4_VLAN]->vlan_tci = CKSUM_TCI;
+	m[V4_TUNNEL]->ol_flags |= RTE_MBUF_F_TX_TUNNEL_VXLAN;
+	/* V4_SPLIT is split inside the IPv4 header, V4_PAD has nonzero bytes past it */
+	pad = rte_pktmbuf_append(m[V4_PAD], 8);
+	if (pad != NULL)
+		memset(pad, 0xa5, 8);
+	if (add_ipv6_hopopts(m[V6_EXT]) != 0 ||
+	    split_mbuf(m[V4_SPLIT], m[V4_SPLIT]->l2_len + 10) != 0 || pad == NULL) {
+		rte_pktmbuf_free_bulk(m, NB_CASES);
+		goto out;
+	}
+	rte_pktmbuf_mtod_offset(m[V4_BAD], struct rte_ipv4_hdr *,
+				m[V4_BAD]->l2_len)->total_length = rte_cpu_to_be_16(1500);
+
+	rte_eth_stats_reset(pid);
+	if (do_tx_burst(pid, 0, m, NB_CASES) != NB_CASES) {
+		printf("TX burst was short\n");
+		goto out;
+	}
+
+	orig_tcp = rte_pktmbuf_mtod_offset(orig, const struct rte_tcp_hdr *,
+					   orig->l2_len + orig->l3_len);
+	if (orig_tcp->cksum != CKSUM_BAD) {
+		printf("TX modified the data of a cloned mbuf\n");
+		goto out;
+	}
+
+	for (elapsed = 0; seen != want && elapsed < TAP_READ_TIMEOUT_US;) {
+		len = read(tap_fd, buf, sizeof(buf));
+		if (len <= 0) {
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+			elapsed += STATS_POLL_INTERVAL_US;
+			continue;
+		}
+		id = check_cksum_frame(buf, len);
+		if (id == -2 || id >= V4_BAD) {
+			if (id >= V4_BAD)
+				printf("Frame %d should have been dropped\n", id);
+			goto out;
+		}
+		if (id >= 0 && id < NB_CASES)
+			seen |= 1u << id;
+	}
+	if (seen != want) {
+		printf("Missing frames: seen 0x%x, want 0x%x\n", seen, want);
+		goto out;
+	}
+	if (rte_eth_stats_get(pid, &stats) != 0 || stats.oerrors != NB_CASES - V4_BAD) {
+		printf("oerrors=%" PRIu64 ", expected %d\n", stats.oerrors, NB_CASES - V4_BAD);
+		goto out;
+	}
+	ret = TEST_SUCCESS;
+out:
+	rte_pktmbuf_free(orig);
+	tap_drain();
+	fcntl(tap_fd, F_SETFL, flags);
+	destroy_test_port(name, pid);
+	return ret;
+}
+
 static struct unit_test_suite af_packet_test_suite = {
 	.suite_name = "AF_PACKET PMD Unit Test Suite",
 	.setup = test_af_packet_setup,
@@ -2146,6 +2494,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_tx_vlan_oversize),
 		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_tx_ring_full),
+		TEST_CASE(test_af_packet_tx_cksum),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/doc/guides/nics/af_packet.rst b/doc/guides/nics/af_packet.rst
index 153296236d..e32bd999b7 100644
--- a/doc/guides/nics/af_packet.rst
+++ b/doc/guides/nics/af_packet.rst
@@ -27,6 +27,8 @@ Some of these, in turn, will be used to configure the PACKET_MMAP settings.
     Possible choices: hash, lb, cpu, rollover, rnd, qm (optional, default hash);
 *   ``ignore_outgoing`` - ``rte_eth_rx_burst()`` returns only incoming packets
     (optional, disabled by default);
+*   ``vnet_hdr`` - set PACKET_VNET_HDR option in AF_PACKET, which passes offload
+    metadata with each packet (optional, enabled by default);
 *   ``blocksz`` - PACKET_MMAP block size (optional, default page size; Note:
     multiple of page size, less than 2GB);
 *   ``framesz`` - PACKET_MMAP frame size (optional, default 2048B; Note: multiple
@@ -53,6 +55,10 @@ For multi-queue ports ``PACKET_FANOUT_FLAG_IGNORE_OUTGOING`` is set
 to achieve the same but this only works from Linux 6.2.
 For earlier Linux versions, the PMD does the filtering for multi-queue ports.
 
+When ``vnet_hdr`` is set, a 10B ``struct virtio_net_hdr`` precedes the packet
+in each Rx and Tx "frame", so the largest packet is 10B smaller.
+It enables the Tx checksum offloads, which the PMD passes to the kernel.
+
 Because this implementation is based on PACKET_MMAP, and PACKET_MMAP has its
 own pre-requisites, it should be noted that the inner workings of PACKET_MMAP
 should be carefully considered before modifying some of these options (namely,
@@ -93,5 +99,11 @@ Features and Limitations
 *  The PMD will re-insert the VLAN tag transparently to the packet if the kernel
    strips it, as long as the ``RTE_ETH_RX_OFFLOAD_VLAN_STRIP`` is not enabled by the
    application.
+*  With ``vnet_hdr`` set, the PMD supports ``RTE_ETH_TX_OFFLOAD_IPV4_CKSUM``,
+   ``RTE_ETH_TX_OFFLOAD_UDP_CKSUM`` and ``RTE_ETH_TX_OFFLOAD_TCP_CKSUM``.
+   The PMD computes the IPv4 header checksum and the kernel completes the L4
+   checksum, in the NIC when it supports it. Tunnel offloads are not supported;
+   packets that request checksums with tunnel offload flags are dropped.
+   An IPv6 Routing header is not supported.
 *  The PMD will add the kernel packet timestamp with nanoseconds resolution and
    UNIX origo, i.e. time since 1-JAN-1970 UTC, if ``RTE_ETH_RX_OFFLOAD_TIMESTAMP`` is enabled.
diff --git a/doc/guides/nics/features/af_packet.ini b/doc/guides/nics/features/af_packet.ini
index b1cbc54aca..6e2a4b61f1 100644
--- a/doc/guides/nics/features/af_packet.ini
+++ b/doc/guides/nics/features/af_packet.ini
@@ -6,4 +6,6 @@
 [Features]
 Promiscuous mode     = Y
 MTU update           = Y
+L3 checksum offload  = P
+L4 checksum offload  = P
 Stats per queue      = Y
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..9ddab67270 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,11 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Updated af_packet net driver.**
+
+  * Added Tx checksum offload for IPv4, UDP and TCP, completed by the kernel
+    through ``PACKET_VNET_HDR``.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 03545cc155..66b8d0fdab 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -9,6 +9,9 @@
 #include <rte_common.h>
 #include <rte_string_fns.h>
 #include <rte_mbuf.h>
+#include <rte_ip.h>
+#include <rte_tcp.h>
+#include <rte_udp.h>
 #include <rte_stdatomic.h>
 #include <ethdev_driver.h>
 #include <ethdev_vdev.h>
@@ -21,6 +24,7 @@
 #include <limits.h>
 #include <linux/if_ether.h>
 #include <linux/if_packet.h>
+#include <linux/virtio_net.h>
 #include <arpa/inet.h>
 #include <net/if.h>
 #include <net/if_arp.h>
@@ -50,11 +54,15 @@
 #define ETH_AF_PACKET_QDISC_BYPASS_ARG	"qdisc_bypass"
 #define ETH_AF_PACKET_FANOUT_MODE_ARG	"fanout_mode"
 #define ETH_AF_PACKET_IGNORE_OUTGOING_ARG	"ignore_outgoing"
+#define ETH_AF_PACKET_VNET_HDR_ARG	"vnet_hdr"
 
 #define DFLT_FRAME_SIZE		(1 << 11)
 #define DFLT_FRAME_COUNT	(1 << 9)
 
-/* Rx data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
+/*
+ * Rx data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv().
+ * With PACKET_VNET_HDR a virtio_net_hdr precedes the data in Rx and Tx frames.
+ */
 #define ETH_AF_PACKET_RX_FRAME_OVERHEAD \
 	(TPACKET_ALIGN(TPACKET2_HDRLEN + 16) - RTE_ETHER_HDR_LEN)
 
@@ -89,6 +97,7 @@ struct __rte_cache_aligned pkt_rx_queue {
 struct __rte_cache_aligned pkt_tx_queue {
 	int sockfd;
 	unsigned int frame_data_size;
+	uint8_t vnet_hdr_len;
 
 	struct iovec *rd;
 	uint8_t *map;
@@ -113,6 +122,7 @@ struct pmd_internals {
 	struct pkt_tx_queue *tx_queue;
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
+	uint8_t vnet_hdr_len;
 };
 
 static const char *valid_arguments[] = {
@@ -124,6 +134,7 @@ static const char *valid_arguments[] = {
 	ETH_AF_PACKET_QDISC_BYPASS_ARG,
 	ETH_AF_PACKET_FANOUT_MODE_ARG,
 	ETH_AF_PACKET_IGNORE_OUTGOING_ARG,
+	ETH_AF_PACKET_VNET_HDR_ARG,
 	NULL
 };
 
@@ -338,6 +349,105 @@ tx_ring_status_available(uint32_t tp_status)
 	return tp_status == TP_STATUS_AVAILABLE;
 }
 
+#define AF_PACKET_TX_CKSUM_FLAGS (RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4_MASK)
+
+/*
+ * Fill vh for the copy of m at data: the IPv4 header checksum and the L4
+ * pseudo-header are written in data, the kernel completes the L4 checksum.
+ * The mbuf is not written. Returns false if m's offload fields don't match.
+ */
+static inline bool
+af_packet_tx_vnet_hdr(struct virtio_net_hdr *vh, uint8_t *data, const struct rte_mbuf *m)
+{
+	const uint64_t ol_flags = m->ol_flags;
+	const uint32_t l4_off = m->l2_len + m->l3_len;
+	const struct rte_ipv6_hdr *ip6 = NULL;
+	struct rte_ipv6_hdr ph;
+	struct rte_ipv4_hdr *ip = NULL;
+	unaligned_uint16_t *l4_cksum;
+	uint32_t l4_hdr_len, l4_end;
+	uint16_t csum_offset;
+	uint8_t l4_proto;
+
+	memset(vh, 0, sizeof(*vh));
+	if (likely((ol_flags & AF_PACKET_TX_CKSUM_FLAGS) == 0))
+		return true;
+
+	/* l2_len/l3_len describe inner headers for tunnels, which aren't supported */
+	if (unlikely(ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK))
+		return false;
+
+	switch (ol_flags & RTE_MBUF_F_TX_L4_MASK) {
+	case RTE_MBUF_F_TX_UDP_CKSUM:
+		csum_offset = offsetof(struct rte_udp_hdr, dgram_cksum);
+		l4_hdr_len = sizeof(struct rte_udp_hdr);
+		l4_proto = IPPROTO_UDP;
+		break;
+	case RTE_MBUF_F_TX_TCP_CKSUM:
+		csum_offset = offsetof(struct rte_tcp_hdr, cksum);
+		l4_hdr_len = sizeof(struct rte_tcp_hdr);
+		l4_proto = IPPROTO_TCP;
+		break;
+	case RTE_MBUF_F_TX_L4_NO_CKSUM:
+		csum_offset = 0;
+		l4_hdr_len = 0;
+		l4_proto = 0;
+		break;
+	default:
+		return false;
+	}
+
+	/* the L4 length comes from the IP header, which must fit in the packet */
+	if (ol_flags & RTE_MBUF_F_TX_IPV4) {
+		ip = (struct rte_ipv4_hdr *)(data + m->l2_len);
+		if (unlikely(m->l3_len < sizeof(*ip) || l4_off + l4_hdr_len > m->pkt_len ||
+			     rte_ipv4_hdr_len(ip) != m->l3_len))
+			return false;
+		l4_end = m->l2_len + rte_be_to_cpu_16(ip->total_length);
+		if (ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
+			ip->hdr_checksum = 0;
+			ip->hdr_checksum = rte_ipv4_cksum(ip);
+		}
+	} else if ((ol_flags & (RTE_MBUF_F_TX_IPV6 | RTE_MBUF_F_TX_IP_CKSUM)) ==
+		   RTE_MBUF_F_TX_IPV6) {
+		ip6 = (const struct rte_ipv6_hdr *)(data + m->l2_len);
+		/* l3_len includes any extension headers */
+		if (unlikely(m->l3_len < sizeof(*ip6) || l4_off + l4_hdr_len > m->pkt_len))
+			return false;
+		l4_end = m->l2_len + sizeof(*ip6) + rte_be_to_cpu_16(ip6->payload_len);
+	} else {
+		return false;
+	}
+
+	if (l4_hdr_len == 0)
+		return true;
+	if (unlikely(l4_end < l4_off + l4_hdr_len || l4_end > m->pkt_len))
+		return false;
+
+	/* after extension headers: pseudo-header of the L4 length and protocol */
+	if (ip == NULL && unlikely(m->l3_len != sizeof(ph))) {
+		ph = *ip6;
+		ph.payload_len = rte_cpu_to_be_16(l4_end - l4_off);
+		ph.proto = l4_proto;
+		ip6 = &ph;
+	}
+
+	l4_cksum = (unaligned_uint16_t *)(data + l4_off + csum_offset);
+	if (unlikely(l4_end != m->pkt_len)) {
+		/* padding or a trailer follows; the kernel would sum it too, so sum here */
+		*l4_cksum = 0;
+		*l4_cksum = ip != NULL ? rte_ipv4_udptcp_cksum(ip, data + l4_off) :
+			rte_ipv6_udptcp_cksum(ip6, data + l4_off);
+		return true;
+	}
+	*l4_cksum = ip != NULL ? rte_ipv4_phdr_cksum(ip, 0) : rte_ipv6_phdr_cksum(ip6, 0);
+	vh->flags = VIRTIO_NET_HDR_F_NEEDS_CSUM;
+	vh->hdr_len = l4_off + l4_hdr_len;
+	vh->csum_start = l4_off;
+	vh->csum_offset = csum_offset;
+	return true;
+}
+
 /*
  * Callback to handle sending packets through a real NIC.
  */
@@ -346,7 +456,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
 	struct tpacket2_hdr *ppd;
 	struct rte_mbuf *mbuf;
-	uint8_t *pbuf;
+	uint8_t *data, *pbuf;
 	unsigned int framecount, framenum;
 	struct pkt_tx_queue *pkt_q = queue;
 	uint16_t num_tx = 0;
@@ -372,8 +482,9 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		if (unlikely(!tx_ring_status_available(tpacket_read_status(ppd))))
 			break;
 
-		/* copy the tx frame data */
-		pbuf = (uint8_t *)ppd + ETH_AF_PACKET_TX_FRAME_OVERHEAD;
+		/* copy the tx frame data, after the virtio_net_hdr if enabled */
+		data = (uint8_t *)ppd + ETH_AF_PACKET_TX_FRAME_OVERHEAD + pkt_q->vnet_hdr_len;
+		pbuf = data;
 
 		struct rte_mbuf *tmp_mbuf = mbuf;
 		while (tmp_mbuf) {
@@ -383,8 +494,14 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			tmp_mbuf = tmp_mbuf->next;
 		}
 
-		ppd->tp_len = mbuf->pkt_len;
-		ppd->tp_snaplen = mbuf->pkt_len;
+		/* drop if the offload fields don't match the packet; the frame is reused */
+		if (pkt_q->vnet_hdr_len != 0 &&
+		    unlikely(!af_packet_tx_vnet_hdr((struct virtio_net_hdr *)(data -
+				sizeof(struct virtio_net_hdr)), data, mbuf)))
+			continue;
+
+		ppd->tp_len = mbuf->pkt_len + pkt_q->vnet_hdr_len;
+		ppd->tp_snaplen = ppd->tp_len;
 
 		/* release incoming frame and advance ring buffer */
 		tpacket_write_status(ppd, TP_STATUS_SEND_REQUEST);
@@ -480,7 +597,7 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->if_index = internals->if_index;
 	dev_info->max_mac_addrs = 1;
 	dev_info->max_rx_pktlen = internals->req.tp_frame_size -
-		ETH_AF_PACKET_RX_FRAME_OVERHEAD;
+		ETH_AF_PACKET_RX_FRAME_OVERHEAD - internals->vnet_hdr_len;
 	dev_info->max_mtu = dev_info->max_rx_pktlen -
 		RTE_ETHER_HDR_LEN - RTE_ETHER_CRC_LEN;
 	dev_info->max_rx_queues = (uint16_t)internals->nb_queues;
@@ -488,6 +605,10 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->min_rx_bufsize = 0;
 	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_MULTI_SEGS |
 		RTE_ETH_TX_OFFLOAD_VLAN_INSERT;
+	/* the kernel completes L4 checksums described in the virtio_net_hdr */
+	if (internals->vnet_hdr_len != 0)
+		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+			RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
 	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
 		RTE_ETH_RX_OFFLOAD_TIMESTAMP |
 		RTE_ETH_RX_OFFLOAD_SCATTER;
@@ -669,7 +790,8 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 
 	buf_size = rte_pktmbuf_data_room_size(pkt_q->mb_pool) -
 		RTE_PKTMBUF_HEADROOM;
-	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD;
+	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD -
+		internals->vnet_hdr_len;
 
 	scatter_enabled = !!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
 
@@ -711,7 +833,7 @@ eth_dev_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
 	int ret;
 	int s;
 	unsigned int data_size = internals->req.tp_frame_size -
-				 ETH_AF_PACKET_RX_FRAME_OVERHEAD;
+				 ETH_AF_PACKET_RX_FRAME_OVERHEAD - internals->vnet_hdr_len;
 
 	/* ethdev layer validates mtu <= max_mtu before calling this */
 	RTE_ASSERT(mtu <= data_size);
@@ -906,6 +1028,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 		       unsigned int qdisc_bypass,
 		       const char *fanout_mode,
 		       unsigned int ignore_outgoing,
+		       unsigned int vnet_hdr_len,
 		       struct pmd_internals **internals,
 		       struct rte_eth_dev **eth_dev,
 		       struct rte_kvargs *kvlist)
@@ -921,7 +1044,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 	struct tpacket_req *req;
 	struct pkt_rx_queue *rx_queue;
 	struct pkt_tx_queue *tx_queue;
-	int rc, tpver, discard;
+	int rc, tpver, discard, vnet_hdr;
 	int qsockfd = -1;
 	unsigned int i, q, rdsize;
 	int fanout_arg;
@@ -1081,6 +1204,19 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 			}
 		}
 
+		/* must be set before the rings are created */
+		if (vnet_hdr_len != 0) {
+			vnet_hdr = 1;
+			rc = setsockopt(qsockfd, SOL_PACKET, PACKET_VNET_HDR,
+					&vnet_hdr, sizeof(vnet_hdr));
+			if (rc == -1) {
+				PMD_LOG_ERRNO(ERR,
+					"%s: could not set PACKET_VNET_HDR on AF_PACKET socket for %s",
+					name, pair->value);
+				goto error;
+			}
+		}
+
 		rc = setsockopt(qsockfd, SOL_PACKET, PACKET_RX_RING, req, sizeof(*req));
 		if (rc == -1) {
 			PMD_LOG_ERRNO(ERR,
@@ -1125,7 +1261,9 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 
 		tx_queue = &((*internals)->tx_queue[q]);
 		tx_queue->framecount = req->tp_frame_nr;
-		tx_queue->frame_data_size = req->tp_frame_size - ETH_AF_PACKET_TX_FRAME_OVERHEAD;
+		tx_queue->frame_data_size = req->tp_frame_size - ETH_AF_PACKET_TX_FRAME_OVERHEAD -
+			vnet_hdr_len;
+		tx_queue->vnet_hdr_len = vnet_hdr_len;
 
 		tx_queue->map = rx_queue->map + req->tp_block_size * req->tp_block_nr;
 
@@ -1173,6 +1311,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 	 */
 
 	(*internals)->nb_queues = nb_queues;
+	(*internals)->vnet_hdr_len = vnet_hdr_len;
 
 	data = (*eth_dev)->data;
 	data->dev_private = *internals;
@@ -1263,6 +1402,8 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	unsigned int qdisc_bypass = 1;
 	const char *fanout_mode = NULL;
 	unsigned int ignore_outgoing = 0;
+	unsigned int vnet_hdr = 1;
+	unsigned int vnet_hdr_len;
 
 	/* do some parameter checking */
 	if (*sockfd < 0)
@@ -1334,7 +1475,13 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 				return -1;
 			continue;
 		}
+		if (strstr(pair->key, ETH_AF_PACKET_VNET_HDR_ARG) != NULL) {
+			if (parse_uint(pair->key, pair->value, &vnet_hdr, 1) < 0)
+				return -1;
+			continue;
+		}
 	}
+	vnet_hdr_len = vnet_hdr ? sizeof(struct virtio_net_hdr) : 0;
 
 	if (framesize > blocksize) {
 		PMD_LOG(ERR,
@@ -1352,11 +1499,11 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 			name, blocksize);
 		return -1;
 	}
-	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN ||
+	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + vnet_hdr_len + RTE_ETHER_MIN_LEN ||
 	    framesize % TPACKET_ALIGNMENT != 0) {
 		PMD_LOG(ERR, "%s: framesz %u must be a multiple of %d, at least %zu",
 			name, framesize, TPACKET_ALIGNMENT,
-			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
+			ETH_AF_PACKET_RX_FRAME_OVERHEAD + vnet_hdr_len + RTE_ETHER_MIN_LEN);
 		return -1;
 	}
 	frames_per_block = blocksize / framesize;
@@ -1379,6 +1526,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	else
 		PMD_LOG(DEBUG, "%s:\tfanout mode %s", name, "default PACKET_FANOUT_HASH");
 	PMD_LOG(DEBUG, "%s:\tignore outgoing %u", name, ignore_outgoing);
+	PMD_LOG(DEBUG, "%s:\tvnet hdr %u", name, vnet_hdr);
 
 	if (rte_pmd_init_internals(dev, *sockfd, qpairs,
 				   blocksize, blockcount,
@@ -1386,6 +1534,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 				   qdisc_bypass,
 				   fanout_mode,
 				   ignore_outgoing,
+				   vnet_hdr_len,
 				   &internals, &eth_dev,
 				   kvlist) < 0)
 		return -1;
@@ -1484,4 +1633,5 @@ RTE_PMD_REGISTER_PARAM_STRING(net_af_packet,
 	"framecnt=<int> "
 	"qdisc_bypass=<0|1> "
 	"fanout_mode=<hash|lb|cpu|rollover|rnd|qm> "
-	"ignore_outgoing=<0|1>");
+	"ignore_outgoing=<0|1> "
+	"vnet_hdr=<0|1>");
-- 
2.54.0 (Apple Git-157)


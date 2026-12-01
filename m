Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95AC606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1sf7ugX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4DCAA40663;
	Tue,  1 Dec 2026 23:25:44 +0100 (CET)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by mails.dpdk.org (Postfix) with ESMTPS id A91AB40613
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:25:42 +0100 (CET)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-386b8f2f671so7466804eec.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796163941; x=1796768741; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Nwkql5p6ibiwZUDBKN+bPitl+9ejgjTeXD7hODAGf68=;
 b=y1sf7ugXp55LlRDpaVtH+8X9d5PZdqzjY5T1w7mHOTt+ugo8wmYGEyamjWiVSkeeeD
 FxB1d77RLy4I/T0zat5RqYLeFp38Bh3mCr3qozot6WqA6itdel32C8cO3UoUjhUBHVAD
 9kqXXHOsgENN/7gG18E5gI7zxe5ypv6MruvvNfwpT1HlcnlA5Gg5bciMBvxMafqRBCYD
 3RR22D4OQSv00w6br2iAEX7i8wmfDKsqdfI0gFqU0cguZAW1qJacuif72PFC8MZzsL9j
 E6CJIvvbavGMgFDpRvQUvkz9/wm8CVmWNq3RdZMu3b086FoNCUO3YhymIJYevQp9wuJf
 zT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796163941; x=1796768741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Nwkql5p6ibiwZUDBKN+bPitl+9ejgjTeXD7hODAGf68=;
 b=ksoKXWIDZwoShaFDgLpWQwlGK3oN9YGX29n5NFGnurvHbjl5OgKlqRNC2uuwRVgOPs
 995ezaFiRUE73/6Z4ajNvrkgOVeg8gRywaEyFnPvrmnuzaV/cNuZHLguo3MhaVhSVeFE
 XSggl8bJnxUXpH+ohFLkoEp+R4KfYUJMlSRVpd5Dwf9GOxJc79McjbbkyFbrGOvVsvkn
 cmMYIdII1AkVPOyz/fY/hKI6SXkCBo39LpZWDDLAs71gfY3orUXGUApQ419EmqiyCjjz
 YFnkYnnCBpFCwmM0d3Y3l9ZmOgpQXdwGsmTT2qpmenrFJuHbJVtTxUgypnFXBs5y+ve1
 eR5A==
X-Gm-Message-State: APuU4Z+KPWSZzdSX5gvbycnUvO+CyhXq1ZNAJtfhbmWGwS6FwtjBfU4U
 e9ebi+6Dmyc6k9pcj5JM9XCT9N9k0DTiP0Uz2kmK/WUYvWteQmYWLbNziroaIg==
X-Gm-Gg: AZFdTZeDOmJuVIbmf5cja8hhQnFuvlGRMsGcgpWXPu2++KSzDxGMmfTHMOQUtwSE4Mt
 S13Ex+oK1URbkPhqWytI0TOg1HYwFG9j5orzjYlV2QruFjPzn3+O08vZXbJYc5TXUcHuDQImJHc
 wa1TjOyrCJJbyoiHlpoL1ZVWWlKs8pFOg9NJRZaPaoY8rNkIHfxEdadFD7xo4uU3qIVhyRf5Jn6
 EETPEisBRKLO1IiCE22Hb3TdUH+Z8LaJK6FBefiLeeZoUOg0viou9GgiOhqxqvZLBh5dX19j9+q
 bqhx1oneYkFGa+eeILv+K/Ha1aw4PqBGcXAk1qBnr6A5z7WyQqzWjxMMH0ToEZeaiqmy2Q+Q6y7
 oR/iCxAdm18/eDJZltol37s2K+0HYWjTk6kyidcMrxzlVTp1DQhDEfD29/hqrvvHWKHiZkxF2QO
 7neQydo+L/l2ujBBwWC0bzTvC0lAa/9zhV/lH2m9N9Fikci5l+JWjhB7ghUoW1C53ldrvFiTqRD
 G6ME/gJ9nMy8xAM31IzBXmiDuCLGulZRHXW//pdZl7GUFG0IeCoNfsIu6/ofGFvyhue8o9guehJ
 2H2VYTSQ5p2RXc1OApAslt8zFyEq/X4PJFwcYeDqSsf/cYY22io5slvg58Swg1uZBmNCP0OE+g=
 =
X-Received: by 2002:a05:7300:c00d:10b0:386:fb5e:f660 with SMTP id
 5a478bee46e88-386fb5ef7e8mr12444276eec.40.1796163940915; 
 Tue, 01 Dec 2026 14:25:40 -0800 (PST)
Received: from mr55p01nt-relayp02.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm138009198eec.10.2026.12.01.14.25.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:25:40 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 David Marchand <david.marchand@redhat.com>,
 Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v7 4/4] net/af_packet: add software checksum offload support
Date: Tue,  1 Dec 2026 14:24:05 -0800
Message-ID: <20261201222405.88922-5-scott.k.mitch1@gmail.com>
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

Add software IPv4, UDP and TCP TX checksum offload to af_packet. Move
the tap driver's implementation to rte_net_ip_udptcp_cksum_mbuf() so
both drivers share it.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_cksum.c                     | 231 ++++++++++++++++++++++
 app/test/test_pmd_af_packet.c             | 166 ++++++++++++++++
 doc/guides/nics/features/af_packet.ini    |   2 +
 doc/guides/rel_notes/release_27_03.rst    |   2 +
 drivers/net/af_packet/rte_eth_af_packet.c |  38 +++-
 drivers/net/tap/rte_eth_tap.c             |  70 +------
 lib/net/rte_net.c                         |  70 +++++++
 lib/net/rte_net.h                         |  25 +++
 8 files changed, 530 insertions(+), 74 deletions(-)

diff --git a/app/test/test_cksum.c b/app/test/test_cksum.c
index 7eba82fe16..964eb4f048 100644
--- a/app/test/test_cksum.c
+++ b/app/test/test_cksum.c
@@ -5,11 +5,15 @@
 #include <string.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <stdbool.h>
+#include <stddef.h>
 #include <stdint.h>
 
 #include <rte_net.h>
 #include <rte_mbuf.h>
 #include <rte_ip.h>
+#include <rte_tcp.h>
+#include <rte_udp.h>
 
 #include "test.h"
 
@@ -325,6 +329,210 @@ test_l4_cksum_mbuf_chain(struct rte_mempool *pktmbuf_pool, const char *pktdata,
 	return -1;
 }
 
+/*
+ * Fill a new mbuf with pktdata and set the TX offload fields for it.
+ * l4_flag is RTE_MBUF_F_TX_{TCP,UDP,SCTP}_CKSUM or 0.
+ */
+static struct rte_mbuf *
+cksum_offload_mbuf(struct rte_mempool *pool, const char *pktdata, size_t len,
+		   uint64_t l4_flag, bool ip_cksum)
+{
+	struct rte_net_hdr_lens hdr_lens;
+	struct rte_mbuf *m;
+	uint32_t ptype;
+	char *data;
+
+	m = rte_pktmbuf_alloc(pool);
+	if (m == NULL)
+		return NULL;
+	data = rte_pktmbuf_append(m, len);
+	if (data == NULL) {
+		rte_pktmbuf_free(m);
+		return NULL;
+	}
+	memcpy(data, pktdata, len);
+
+	ptype = rte_net_get_ptype(m, &hdr_lens, RTE_PTYPE_ALL_MASK);
+	m->l2_len = hdr_lens.l2_len;
+	m->l3_len = hdr_lens.l3_len;
+	m->ol_flags = l4_flag;
+	if (RTE_ETH_IS_IPV4_HDR(ptype)) {
+		m->ol_flags |= RTE_MBUF_F_TX_IPV4;
+		if (ip_cksum)
+			m->ol_flags |= RTE_MBUF_F_TX_IP_CKSUM;
+	} else {
+		m->ol_flags |= RTE_MBUF_F_TX_IPV6;
+	}
+	return m;
+}
+
+/* Offset of the L4 checksum field in m, or 0 if l4_flag has none */
+static size_t
+cksum_offload_l4_off(const struct rte_mbuf *m, uint64_t l4_flag)
+{
+	size_t off = m->l2_len + m->l3_len;
+
+	if (l4_flag == RTE_MBUF_F_TX_TCP_CKSUM)
+		return off + offsetof(struct rte_tcp_hdr, cksum);
+	if (l4_flag == RTE_MBUF_F_TX_UDP_CKSUM)
+		return off + offsetof(struct rte_udp_hdr, dgram_cksum);
+	return 0;
+}
+
+/* Overwrite the checksums the offload flags ask for with garbage */
+static void
+cksum_offload_corrupt(struct rte_mbuf *m, uint64_t l4_flag)
+{
+	size_t off = cksum_offload_l4_off(m, l4_flag);
+	uint16_t bad = 0xdead;
+
+	if (m->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
+		struct rte_ipv4_hdr *ip = rte_pktmbuf_mtod_offset(m,
+				struct rte_ipv4_hdr *, m->l2_len);
+
+		ip->hdr_checksum = bad;
+	}
+	if (off != 0)
+		memcpy(rte_pktmbuf_mtod_offset(m, void *, off), &bad, sizeof(bad));
+}
+
+/* Compare the whole packet in m with expect */
+static int
+cksum_offload_equal(const struct rte_mbuf *m, const char *expect, size_t len)
+{
+	char buf[MBUF_DATA_SIZE];
+	const void *data;
+
+	if (rte_pktmbuf_pkt_len(m) != len || len > sizeof(buf))
+		return -1;
+	data = rte_pktmbuf_read(m, 0, len, buf);
+	return data != NULL && memcmp(data, expect, len) == 0 ? 0 : -1;
+}
+
+/*
+ * rte_net_ip_udptcp_cksum_mbuf() restores the original checksums of a
+ * packet whose checksums were corrupted, in place for a direct mbuf.
+ */
+static int
+test_cksum_offload(struct rte_mempool *pool, const char *pktdata, size_t len,
+		   uint64_t l4_flag)
+{
+	struct rte_mbuf *m, *r;
+
+	m = cksum_offload_mbuf(pool, pktdata, len, l4_flag, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	cksum_offload_corrupt(m, l4_flag);
+
+	r = rte_net_ip_udptcp_cksum_mbuf(m);
+	if (r != m)
+		GOTO_FAIL("Expected in-place update of a direct mbuf");
+	if (cksum_offload_equal(r, pktdata, len) != 0)
+		GOTO_FAIL("Checksums not restored");
+
+	rte_pktmbuf_free(m);
+	return 0;
+fail:
+	rte_pktmbuf_free(m);
+	return -1;
+}
+
+/* Edge cases of rte_net_ip_udptcp_cksum_mbuf(), using the IPv4/TCP packet */
+static int
+test_cksum_offload_cases(struct rte_mempool *pool)
+{
+	const char *pkt = test_cksum_ipv4_tcp;
+	const size_t len = sizeof(test_cksum_ipv4_tcp);
+	struct rte_mbuf *m = NULL, *clone = NULL, *r, *seg2;
+	size_t l4_off;
+	char *data;
+
+	/* No offload flags: nothing changes */
+	m = cksum_offload_mbuf(pool, pkt, len, 0, false);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	m->ol_flags = 0;
+	if (rte_net_ip_udptcp_cksum_mbuf(m) != m || cksum_offload_equal(m, pkt, len) != 0)
+		GOTO_FAIL("Packet changed without offload flags");
+	rte_pktmbuf_free(m);
+
+	/* IPv4 checksum only: the L4 checksum is left alone */
+	m = cksum_offload_mbuf(pool, pkt, len, 0, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	l4_off = cksum_offload_l4_off(m, RTE_MBUF_F_TX_TCP_CKSUM);
+	cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
+	if (rte_net_ip_udptcp_cksum_mbuf(m) != m ||
+	    rte_ipv4_cksum(rte_pktmbuf_mtod_offset(m, void *, m->l2_len)) != 0 ||
+	    *rte_pktmbuf_mtod_offset(m, uint16_t *, l4_off) != 0xdead)
+		GOTO_FAIL("IP-only offload touched the L4 checksum or missed the IP one");
+	rte_pktmbuf_free(m);
+
+	/* SCTP checksum offload is not supported */
+	m = cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_SCTP_CKSUM, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	if (rte_net_ip_udptcp_cksum_mbuf(m) != NULL)
+		GOTO_FAIL("Expected NULL for SCTP checksum offload");
+	rte_pktmbuf_free(m);
+
+	/* Headers shorter than L2 + L3 */
+	m = cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	rte_pktmbuf_trim(m, len - (m->l2_len + m->l3_len - 1));
+	if (rte_net_ip_udptcp_cksum_mbuf(m) != NULL)
+		GOTO_FAIL("Expected NULL for truncated headers");
+	rte_pktmbuf_free(m);
+
+	/* Shared (indirect) mbuf: headers are copied, the original is untouched */
+	m = cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
+	clone = rte_pktmbuf_clone(m, pool);
+	if (clone == NULL)
+		GOTO_FAIL("Cannot clone mbuf");
+	clone->l2_len = m->l2_len;
+	clone->l3_len = m->l3_len;
+	clone->ol_flags |= m->ol_flags;
+	r = rte_net_ip_udptcp_cksum_mbuf(clone);
+	if (r == NULL || r == clone || cksum_offload_equal(r, pkt, len) != 0)
+		GOTO_FAIL("Shared mbuf: checksums not restored in a new header segment");
+	rte_pktmbuf_free(r);
+	clone = NULL;
+	if (cksum_offload_equal(m, pkt, len) == 0)
+		GOTO_FAIL("Shared mbuf: original data was modified");
+	rte_pktmbuf_free(m);
+
+	/* L4 header split across segments: linearized, then updated */
+	m = cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM, true);
+	if (m == NULL)
+		GOTO_FAIL("Cannot build mbuf");
+	cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
+	seg2 = rte_pktmbuf_alloc(pool);
+	if (seg2 == NULL)
+		GOTO_FAIL("Cannot allocate mbuf");
+	data = rte_pktmbuf_append(seg2, len - (m->l2_len + m->l3_len + 4));
+	memcpy(data, rte_pktmbuf_mtod_offset(m, char *, m->l2_len + m->l3_len + 4),
+	       rte_pktmbuf_data_len(seg2));
+	rte_pktmbuf_trim(m, rte_pktmbuf_data_len(seg2));
+	if (rte_pktmbuf_chain(m, seg2) != 0) {
+		rte_pktmbuf_free(seg2);
+		GOTO_FAIL("Cannot chain mbuf");
+	}
+	r = rte_net_ip_udptcp_cksum_mbuf(m);
+	if (r != m || !rte_pktmbuf_is_contiguous(r) || cksum_offload_equal(r, pkt, len) != 0)
+		GOTO_FAIL("Split headers: not linearized or checksums not restored");
+	rte_pktmbuf_free(m);
+
+	return 0;
+fail:
+	rte_pktmbuf_free(clone);
+	rte_pktmbuf_free(m);
+	return -1;
+}
+
 static int
 test_cksum(void)
 {
@@ -364,6 +572,29 @@ test_cksum(void)
 			  sizeof(test_cksum_ipv4_tcp_multi_segs_len)) < 0)
 		GOTO_FAIL("checksum error on mbuf chain check");
 
+	if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_tcp,
+			       sizeof(test_cksum_ipv4_tcp), RTE_MBUF_F_TX_TCP_CKSUM) < 0)
+		GOTO_FAIL("checksum offload error on ipv4_tcp");
+
+	if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv6_tcp,
+			       sizeof(test_cksum_ipv6_tcp), RTE_MBUF_F_TX_TCP_CKSUM) < 0)
+		GOTO_FAIL("checksum offload error on ipv6_tcp");
+
+	if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_udp,
+			       sizeof(test_cksum_ipv4_udp), RTE_MBUF_F_TX_UDP_CKSUM) < 0)
+		GOTO_FAIL("checksum offload error on ipv4_udp");
+
+	if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv6_udp,
+			       sizeof(test_cksum_ipv6_udp), RTE_MBUF_F_TX_UDP_CKSUM) < 0)
+		GOTO_FAIL("checksum offload error on ipv6_udp");
+
+	if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_opts_udp,
+			       sizeof(test_cksum_ipv4_opts_udp), RTE_MBUF_F_TX_UDP_CKSUM) < 0)
+		GOTO_FAIL("checksum offload error on ipv4_opts_udp");
+
+	if (test_cksum_offload_cases(pktmbuf_pool) < 0)
+		GOTO_FAIL("checksum offload edge cases");
+
 	rte_mempool_free(pktmbuf_pool);
 
 	return 0;
diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 59a5353cba..7193d7505f 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -23,10 +23,13 @@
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
 
@@ -92,6 +95,10 @@ struct tag_count {
 /* TX ring size for the txpollnotrdy test */
 #define TXPOLL_FRAMECNT 16
 
+/* Frames built by build_cksum_frame() */
+#define CKSUM_DST_PORT 0x5678
+#define CKSUM_PAYLOAD_LEN 32
+
 static struct rte_mempool *mp;
 static uint16_t port_id = RTE_MAX_ETHPORTS;
 static int tap_fd = -1;
@@ -2023,6 +2030,164 @@ test_af_packet_txpollnotrdy_nonblocking(void)
 	return ret;
 }
 
+/*
+ * Test: Software TX checksum offload. Frames sent with zeroed IPv4 and
+ * bogus L4 checksums arrive on the TAP with valid checksums.
+ */
+static struct rte_mbuf *
+build_cksum_frame(uint8_t proto)
+{
+	const size_t l4_len = proto == IPPROTO_UDP ? sizeof(struct rte_udp_hdr) :
+			      sizeof(struct rte_tcp_hdr);
+	const size_t len = sizeof(struct rte_ether_hdr) + sizeof(struct rte_ipv4_hdr) +
+			   l4_len + CKSUM_PAYLOAD_LEN;
+	struct rte_ether_hdr *eth;
+	struct rte_ipv4_hdr *ip;
+	struct rte_mbuf *m;
+	uint8_t *l4;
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
+	eth->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
+
+	ip = (struct rte_ipv4_hdr *)(eth + 1);
+	memset(ip, 0, sizeof(*ip));
+	ip->version_ihl = RTE_IPV4_VHL_DEF;
+	ip->total_length = rte_cpu_to_be_16(len - sizeof(*eth));
+	ip->time_to_live = 64;
+	ip->next_proto_id = proto;
+	ip->src_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 1));
+	ip->dst_addr = rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 2));
+
+	l4 = (uint8_t *)(ip + 1);
+	if (proto == IPPROTO_UDP) {
+		struct rte_udp_hdr *udp = (struct rte_udp_hdr *)l4;
+
+		udp->src_port = rte_cpu_to_be_16(0x1234);
+		udp->dst_port = rte_cpu_to_be_16(CKSUM_DST_PORT);
+		udp->dgram_len = rte_cpu_to_be_16(l4_len + CKSUM_PAYLOAD_LEN);
+		udp->dgram_cksum = 0xdead;
+		m->ol_flags = RTE_MBUF_F_TX_UDP_CKSUM;
+	} else {
+		struct rte_tcp_hdr *tcp = (struct rte_tcp_hdr *)l4;
+
+		memset(tcp, 0, sizeof(*tcp));
+		tcp->src_port = rte_cpu_to_be_16(0x1234);
+		tcp->dst_port = rte_cpu_to_be_16(CKSUM_DST_PORT);
+		tcp->data_off = (sizeof(*tcp) / 4) << 4;
+		tcp->tcp_flags = RTE_TCP_ACK_FLAG;
+		tcp->cksum = 0xdead;
+		m->ol_flags = RTE_MBUF_F_TX_TCP_CKSUM;
+	}
+	m->ol_flags |= RTE_MBUF_F_TX_IPV4 | RTE_MBUF_F_TX_IP_CKSUM;
+	m->l2_len = sizeof(*eth);
+	m->l3_len = sizeof(*ip);
+	return m;
+}
+
+/* Returns the IP protocol of a frame from build_cksum_frame() with valid checksums */
+static int
+check_cksum_frame(const uint8_t *frame, size_t len)
+{
+	const struct rte_ether_hdr *eth = (const struct rte_ether_hdr *)frame;
+	const struct rte_ipv4_hdr *ip = (const struct rte_ipv4_hdr *)(eth + 1);
+	const struct rte_udp_hdr *l4 = (const struct rte_udp_hdr *)(ip + 1);
+
+	if (len < sizeof(*eth) + sizeof(*ip) + sizeof(*l4) ||
+	    eth->ether_type != rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4) ||
+	    !rte_is_same_ether_addr(&eth->src_addr, &DEV_MAC_TAG) ||
+	    l4->dst_port != rte_cpu_to_be_16(CKSUM_DST_PORT))
+		return -1;
+	if (rte_ipv4_cksum(ip) != 0) {
+		printf("Bad IPv4 header checksum\n");
+		return -2;
+	}
+	if (rte_ipv4_udptcp_cksum_verify(ip, l4) != 0) {
+		printf("Bad L4 checksum (proto %u)\n", ip->next_proto_id);
+		return -2;
+	}
+	return ip->next_proto_id;
+}
+
+static int
+test_af_packet_tx_cksum(void)
+{
+	const uint64_t offloads = RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+		RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
+	const char *name = "net_af_packet_cksum";
+	struct rte_eth_dev_info dev_info;
+	struct rte_mbuf *m[2];
+	uint8_t buf[RTE_MBUF_DEFAULT_BUF_SIZE];
+	bool got_udp = false, got_tcp = false;
+	uint64_t elapsed;
+	uint16_t pid;
+	ssize_t len;
+	int flags, ret, proto;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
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
+	m[0] = build_cksum_frame(IPPROTO_UDP);
+	m[1] = build_cksum_frame(IPPROTO_TCP);
+	if (m[0] == NULL || m[1] == NULL) {
+		rte_pktmbuf_free(m[0]);
+		rte_pktmbuf_free(m[1]);
+		goto out;
+	}
+	if (do_tx_burst(pid, 0, m, 2) != 2) {
+		printf("TX burst was short\n");
+		goto out;
+	}
+
+	for (elapsed = 0; !(got_udp && got_tcp) && elapsed < TAP_READ_TIMEOUT_US;) {
+		len = read(tap_fd, buf, sizeof(buf));
+		if (len <= 0) {
+			rte_delay_us_block(STATS_POLL_INTERVAL_US);
+			elapsed += STATS_POLL_INTERVAL_US;
+			continue;
+		}
+		proto = check_cksum_frame(buf, len);
+		if (proto == -2)
+			goto out;
+		got_udp |= proto == IPPROTO_UDP;
+		got_tcp |= proto == IPPROTO_TCP;
+	}
+	if (!got_udp || !got_tcp) {
+		printf("Missing frames: udp=%d tcp=%d\n", got_udp, got_tcp);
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
@@ -2052,6 +2217,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_tx_mbuf_accounting),
 		TEST_CASE(test_af_packet_invalid_txpollnotrdy),
 		TEST_CASE(test_af_packet_txpollnotrdy_nonblocking),
+		TEST_CASE(test_af_packet_tx_cksum),
 		TEST_CASE(test_af_packet_qdisc_bypass),
 		TEST_CASE(test_af_packet_multi_queue),
 		TEST_CASE(test_af_packet_fanout_modes),
diff --git a/doc/guides/nics/features/af_packet.ini b/doc/guides/nics/features/af_packet.ini
index b1cbc54aca..275a120f0f 100644
--- a/doc/guides/nics/features/af_packet.ini
+++ b/doc/guides/nics/features/af_packet.ini
@@ -6,4 +6,6 @@
 [Features]
 Promiscuous mode     = Y
 MTU update           = Y
+L3 checksum offload  = Y
+L4 checksum offload  = Y
 Stats per queue      = Y
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 01940f9ac6..c2b25c1387 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -58,6 +58,8 @@ New Features
 * **Updated af_packet net driver.**
 
   * Added ``txpollnotrdy`` devarg to avoid ``poll()`` blocking calls.
+  * Added software checksum offload support for ``IPV4_CKSUM``, ``UDP_CKSUM``
+    and ``TCP_CKSUM``.
 
 
 Removed Items
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 5ed0bd73ba..f21be21009 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -10,6 +10,8 @@
 #include <rte_string_fns.h>
 #include <rte_mbuf.h>
 #include <rte_atomic.h>
+#include <rte_ip.h>
+#include <rte_net.h>
 #include <rte_bitops.h>
 #include <ethdev_driver.h>
 #include <ethdev_vdev.h>
@@ -114,6 +116,7 @@ struct pmd_internals {
 	struct pkt_tx_queue *tx_queue;
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
+	bool tx_sw_cksum;
 };
 
 static const char *valid_arguments[] = {
@@ -351,6 +354,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 {
 	struct tpacket2_hdr *ppd;
 	struct rte_mbuf *mbuf;
+	struct rte_mbuf *seg;
 	uint8_t *pbuf;
 	unsigned int framecount, framenum;
 	struct pollfd pfd;
@@ -402,23 +406,32 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 
 		pbuf = (uint8_t *)ppd + ETH_AF_PACKET_FRAME_OVERHEAD;
 
-		ppd->tp_len = mbuf->pkt_len;
-		ppd->tp_snaplen = mbuf->pkt_len;
+		if (pkt_q->sw_cksum) {
+			seg = rte_net_ip_udptcp_cksum_mbuf(mbuf);
+			if (!seg)
+				continue;
 
-		struct rte_mbuf *tmp_mbuf = mbuf;
+			mbuf = seg;
+			bufs[i] = seg;
+		}
+
+		ppd->tp_len = rte_pktmbuf_pkt_len(mbuf);
+		ppd->tp_snaplen = rte_pktmbuf_pkt_len(mbuf);
+
+		seg = mbuf;
 		do {
-			uint16_t data_len = rte_pktmbuf_data_len(tmp_mbuf);
-			memcpy(pbuf, rte_pktmbuf_mtod(tmp_mbuf, void*), data_len);
+			uint16_t data_len = rte_pktmbuf_data_len(seg);
+			memcpy(pbuf, rte_pktmbuf_mtod(seg, void*), data_len);
 			pbuf += data_len;
-			tmp_mbuf = tmp_mbuf->next;
-		} while (tmp_mbuf);
+			seg = seg->next;
+		} while (seg);
 
 		/* release incoming frame and advance ring buffer */
 		tpacket_write_status(&ppd->tp_status, TP_STATUS_SEND_REQUEST);
 		if (++framenum >= framecount)
 			framenum = 0;
 		num_tx++;
-		num_tx_bytes += mbuf->pkt_len;
+		num_tx_bytes += rte_pktmbuf_pkt_len(mbuf);
 	}
 
 	rte_pktmbuf_free_bulk(&bufs[0], i);
@@ -490,10 +503,13 @@ eth_dev_configure(struct rte_eth_dev *dev)
 {
 	struct rte_eth_conf *dev_conf = &dev->data->dev_conf;
 	const struct rte_eth_rxmode *rxmode = &dev_conf->rxmode;
+	const struct rte_eth_txmode *txmode = &dev_conf->txmode;
 	struct pmd_internals *internals = dev->data->dev_private;
 
 	internals->vlan_strip = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_VLAN_STRIP);
 	internals->timestamp_offloading = !!(rxmode->offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP);
+	internals->tx_sw_cksum = !!(txmode->offloads & (RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+			RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD_TCP_CKSUM));
 	return 0;
 }
 
@@ -512,7 +528,10 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->max_tx_queues = (uint16_t)internals->nb_queues;
 	dev_info->min_rx_bufsize = 0;
 	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_MULTI_SEGS |
-		RTE_ETH_TX_OFFLOAD_VLAN_INSERT;
+		RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
+		RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+		RTE_ETH_TX_OFFLOAD_UDP_CKSUM |
+		RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
 	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
 		RTE_ETH_RX_OFFLOAD_TIMESTAMP |
 		RTE_ETH_RX_OFFLOAD_SCATTER;
@@ -720,6 +739,7 @@ eth_tx_queue_setup(struct rte_eth_dev *dev,
 {
 
 	struct pmd_internals *internals = dev->data->dev_private;
+	internals->tx_queue[tx_queue_id].sw_cksum = internals->tx_sw_cksum;
 
 	dev->data->tx_queues[tx_queue_id] = &internals->tx_queue[tx_queue_id];
 	return 0;
diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 0476a327a1..047e0dc1e4 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -591,7 +591,6 @@ tap_write_mbufs(struct tx_queue *txq, uint16_t num_mbufs,
 		struct rte_mbuf *mbuf = pmbufs[i];
 		struct tun_pi pi = { .flags = 0, .proto = 0x00 };
 		struct rte_mbuf *seg = mbuf;
-		uint64_t l4_ol_flags;
 		int proto;
 		int n;
 		int j;
@@ -622,74 +621,15 @@ tap_write_mbufs(struct tx_queue *txq, uint16_t num_mbufs,
 		iovecs[k].iov_len = sizeof(pi);
 		k++;
 
-		l4_ol_flags = mbuf->ol_flags & RTE_MBUF_F_TX_L4_MASK;
-		if (txq->csum && (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM ||
-				l4_ol_flags == RTE_MBUF_F_TX_UDP_CKSUM ||
-				l4_ol_flags == RTE_MBUF_F_TX_TCP_CKSUM)) {
-			unsigned int hdrlens = mbuf->l2_len + mbuf->l3_len;
-			uint16_t *l4_cksum;
-			void *l3_hdr;
-
-			if (l4_ol_flags == RTE_MBUF_F_TX_UDP_CKSUM)
-				hdrlens += sizeof(struct rte_udp_hdr);
-			else if (l4_ol_flags == RTE_MBUF_F_TX_TCP_CKSUM)
-				hdrlens += sizeof(struct rte_tcp_hdr);
-			else if (l4_ol_flags != RTE_MBUF_F_TX_L4_NO_CKSUM)
+		if (txq->csum) {
+			seg = rte_net_ip_udptcp_cksum_mbuf(mbuf);
+			if (!seg)
 				return -1;
 
-			/* Support only packets with at least layer 4
-			 * header included in the first segment
-			 */
-			if (rte_pktmbuf_data_len(mbuf) < hdrlens)
-				return -1;
-
-			/* To change checksums (considering that a mbuf can be
-			 * indirect, for example), copy l2, l3 and l4 headers
-			 * in a new segment and chain it to existing data
-			 */
-			seg = rte_pktmbuf_copy(mbuf, mbuf->pool, 0, hdrlens);
-			if (seg == NULL)
-				return -1;
-			rte_pktmbuf_adj(mbuf, hdrlens);
-			rte_pktmbuf_chain(seg, mbuf);
-			pmbufs[i] = mbuf = seg;
-
-			l3_hdr = rte_pktmbuf_mtod_offset(mbuf, void *, mbuf->l2_len);
-			if (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
-				struct rte_ipv4_hdr *iph = l3_hdr;
-
-				iph->hdr_checksum = 0;
-				iph->hdr_checksum = rte_ipv4_cksum(iph);
-			}
-
-			if (l4_ol_flags == RTE_MBUF_F_TX_L4_NO_CKSUM)
-				goto skip_l4_cksum;
-
-			if (l4_ol_flags == RTE_MBUF_F_TX_UDP_CKSUM) {
-				struct rte_udp_hdr *udp_hdr;
-
-				udp_hdr = rte_pktmbuf_mtod_offset(mbuf, struct rte_udp_hdr *,
-					mbuf->l2_len + mbuf->l3_len);
-				l4_cksum = &udp_hdr->dgram_cksum;
-			} else {
-				struct rte_tcp_hdr *tcp_hdr;
-
-				tcp_hdr = rte_pktmbuf_mtod_offset(mbuf, struct rte_tcp_hdr *,
-					mbuf->l2_len + mbuf->l3_len);
-				l4_cksum = &tcp_hdr->cksum;
-			}
-
-			*l4_cksum = 0;
-			if (mbuf->ol_flags & RTE_MBUF_F_TX_IPV4) {
-				*l4_cksum = rte_ipv4_udptcp_cksum_mbuf(mbuf, l3_hdr,
-					mbuf->l2_len + mbuf->l3_len);
-			} else {
-				*l4_cksum = rte_ipv6_udptcp_cksum_mbuf(mbuf, l3_hdr,
-					mbuf->l2_len + mbuf->l3_len);
-			}
+			mbuf = seg;
+			pmbufs[i] = seg;
 		}
 
-skip_l4_cksum:
 		/* tun_pi header + packet segments must fit in iovecs */
 		if (unlikely(mbuf->nb_segs > TAP_MAX_TX_SEGS))
 			return -1;
diff --git a/lib/net/rte_net.c b/lib/net/rte_net.c
index 343eb88835..92c853a25b 100644
--- a/lib/net/rte_net.c
+++ b/lib/net/rte_net.c
@@ -2,6 +2,7 @@
  * Copyright 2016 6WIND S.A.
  */
 
+#include <stddef.h>
 #include <stdint.h>
 
 #include <eal_export.h>
@@ -632,3 +633,72 @@ uint32_t rte_net_get_ptype(const struct rte_mbuf *m,
 
 	return pkt_type;
 }
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_net_ip_udptcp_cksum_mbuf, 27.03)
+struct rte_mbuf *
+rte_net_ip_udptcp_cksum_mbuf(struct rte_mbuf *mbuf)
+{
+	const uint64_t l4_ol_flags = mbuf->ol_flags & RTE_MBUF_F_TX_L4_MASK;
+	const uint32_t l4_offset = mbuf->l2_len + mbuf->l3_len;
+	uint32_t hdrlens = l4_offset;
+	unaligned_uint16_t *l4_cksum = NULL;
+	void *l3_hdr;
+
+	/* Quick check - nothing to do if no checksum offloads requested */
+	if (!(mbuf->ol_flags & (RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4_MASK)))
+		return mbuf;
+
+	/* Determine total header length needed */
+	if (l4_ol_flags == RTE_MBUF_F_TX_UDP_CKSUM)
+		hdrlens += sizeof(struct rte_udp_hdr);
+	else if (l4_ol_flags == RTE_MBUF_F_TX_TCP_CKSUM)
+		hdrlens += sizeof(struct rte_tcp_hdr);
+	else if (l4_ol_flags != RTE_MBUF_F_TX_L4_NO_CKSUM)
+		return NULL; /* Unsupported L4 checksum type */
+
+	/* Validate we at least have L2+L3 headers */
+	if (unlikely(rte_pktmbuf_data_len(mbuf) < l4_offset))
+		return NULL;
+
+	if (!RTE_MBUF_DIRECT(mbuf) || rte_mbuf_refcnt_read(mbuf) > 1) {
+		/* Indirect or shared - must copy, cannot modify in-place */
+		struct rte_mbuf *seg = rte_pktmbuf_copy(mbuf, mbuf->pool, 0, hdrlens);
+		if (!seg)
+			return NULL;
+
+		rte_pktmbuf_adj(mbuf, hdrlens);
+		rte_pktmbuf_chain(seg, mbuf);
+		mbuf = seg;
+	} else if (rte_pktmbuf_data_len(mbuf) < hdrlens &&
+		(rte_pktmbuf_linearize(mbuf) < 0 || rte_pktmbuf_data_len(mbuf) < hdrlens)) {
+		/* failed: direct, non-shared, but segmented headers linearize in-place */
+		return NULL;
+	}
+	/* else: Direct, non-shared, contiguous - can modify in-place, nothing to do */
+
+	l3_hdr = rte_pktmbuf_mtod_offset(mbuf, void *, mbuf->l2_len);
+
+	/* IPv4 header checksum */
+	if (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
+		struct rte_ipv4_hdr *iph = (struct rte_ipv4_hdr *)l3_hdr;
+		iph->hdr_checksum = 0;
+		iph->hdr_checksum = rte_ipv4_cksum(iph);
+	}
+
+	/* L4 checksum */
+	if (l4_ol_flags == RTE_MBUF_F_TX_UDP_CKSUM)
+		l4_cksum = rte_pktmbuf_mtod_offset(mbuf, unaligned_uint16_t *,
+				l4_offset + offsetof(struct rte_udp_hdr, dgram_cksum));
+	else if (l4_ol_flags == RTE_MBUF_F_TX_TCP_CKSUM)
+		l4_cksum = rte_pktmbuf_mtod_offset(mbuf, unaligned_uint16_t *,
+				l4_offset + offsetof(struct rte_tcp_hdr, cksum));
+
+	if (l4_cksum) {
+		*l4_cksum = 0;
+		*l4_cksum = (mbuf->ol_flags & RTE_MBUF_F_TX_IPV4) ?
+				rte_ipv4_udptcp_cksum_mbuf(mbuf, l3_hdr, l4_offset) :
+				rte_ipv6_udptcp_cksum_mbuf(mbuf, l3_hdr, l4_offset);
+	}
+
+	return mbuf;
+}
diff --git a/lib/net/rte_net.h b/lib/net/rte_net.h
index 65d724b84b..82fa277919 100644
--- a/lib/net/rte_net.h
+++ b/lib/net/rte_net.h
@@ -246,6 +246,31 @@ rte_net_intel_cksum_prepare(struct rte_mbuf *m)
 	return rte_net_intel_cksum_flags_prepare(m, m->ol_flags);
 }
 
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change, or be removed, without prior notice
+ *
+ * Compute IP and L4 checksums in software for mbufs with
+ * RTE_MBUF_F_TX_IP_CKSUM, RTE_MBUF_F_TX_UDP_CKSUM, or
+ * RTE_MBUF_F_TX_TCP_CKSUM offload flags set.
+ *
+ * On success, this function takes ownership of the input mbuf. The mbuf may be
+ * modified in-place (for direct, non-shared mbufs) or a new mbuf chain may be
+ * created (for indirect/shared mbufs) with the original becoming part of the chain.
+ *
+ * @param mbuf
+ *   The packet mbuf to checksum.
+ * @return
+ *   - On success: pointer to mbuf with checksums computed (may be same as input
+ *     or a new mbuf chain). Caller must free only this returned pointer; the input
+ *     mbuf pointer should not be freed separately as it may be part of the returned
+ *     chain or may be the same as the returned pointer.
+ *   - On error: NULL. Original mbuf remains valid and owned by caller.
+ */
+__rte_experimental
+struct rte_mbuf *
+rte_net_ip_udptcp_cksum_mbuf(struct rte_mbuf *mbuf);
+
 #ifdef __cplusplus
 }
 #endif
-- 
2.54.0 (Apple Git-157)


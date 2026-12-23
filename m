Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C8C606A699
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 31484400D7;
	Wed, 23 Dec 2026 13:21:29 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id 31F824003C
 for <dev@dpdk.org>; Wed, 23 Dec 2026 13:21:27 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jvWLs6dSjzb7P3;
 Wed, 23 Dec 2026 20:21:25 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jvWLs4g5szb7P3;
 Wed, 23 Dec 2026 20:21:25 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id DEFA9F580;
 Wed, 23 Dec 2026 20:21:18 +0800 (CST)
Received: from kk5.hygon.cn (172.19.22.47) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Wed, 23 Dec
 2026 20:21:25 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: <aman.deep.singh@intel.com>, <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Liangxing Wang <wangliangxing@hygon.cn>
Subject: [PATCH v3] app/testpmd: use Tx port and peer MAC addresses in flowgen
Date: Wed, 23 Dec 2026 20:22:06 +0800
Message-ID: <20261223122206.3664924-1-wangliangxing@hygon.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217092133.3261928-1-wangliangxing@hygon.cn>
References: <20261217092133.3261928-1-wangliangxing@hygon.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The flowgen forwarding engine uses fixed MAC addresses and ignores
the peer MAC address configured with --eth-peer.

Use the Tx port MAC address as the source and the peer MAC address
as the destination, as in txonly mode.

The source MAC address is no longer hard-coded to 00:01:02:03:04:00.
If no peer is configured, the destination MAC address changes from
00:01:02:03:04:01 to 02:00:00:00:00:XX, where XX is the low byte
of the Tx port ID.

Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
---
 app/test-pmd/flowgen.c                      | 10 ++++------
 doc/guides/testpmd_app_ug/testpmd_funcs.rst |  3 +++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/app/test-pmd/flowgen.c b/app/test-pmd/flowgen.c
index 8dac7b9209..91f8ec0ef3 100644
--- a/app/test-pmd/flowgen.c
+++ b/app/test-pmd/flowgen.c
@@ -42,10 +42,6 @@ static uint32_t cfg_ip_src	= RTE_IPV4(10, 254, 0, 0);
 static uint32_t cfg_ip_dst	= RTE_IPV4(10, 253, 0, 0);
 static uint16_t cfg_udp_src	= 1000;
 static uint16_t cfg_udp_dst	= 1001;
-static struct rte_ether_addr cfg_ether_src =
-	{{ 0x00, 0x01, 0x02, 0x03, 0x04, 0x00 }};
-static struct rte_ether_addr cfg_ether_dst =
-	{{ 0x00, 0x01, 0x02, 0x03, 0x04, 0x01 }};
 
 #define IP_DEFTTL  64   /* from RFC 1340. */
 
@@ -111,8 +107,10 @@ pkt_burst_flow_gen(struct fwd_stream *fs)
 
 			/* Initialize Ethernet header. */
 			eth_hdr = rte_pktmbuf_mtod(pkt, struct rte_ether_hdr *);
-			rte_ether_addr_copy(&cfg_ether_dst, &eth_hdr->dst_addr);
-			rte_ether_addr_copy(&cfg_ether_src, &eth_hdr->src_addr);
+			rte_ether_addr_copy(&peer_eth_addrs[fs->peer_addr],
+					    &eth_hdr->dst_addr);
+			rte_ether_addr_copy(&ports[fs->tx_port].eth_addr,
+					    &eth_hdr->src_addr);
 			eth_hdr->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
 
 			/* Initialize IP header. */
diff --git a/doc/guides/testpmd_app_ug/testpmd_funcs.rst b/doc/guides/testpmd_app_ug/testpmd_funcs.rst
index 79b6b7e045..ebb2e6e71b 100644
--- a/doc/guides/testpmd_app_ug/testpmd_funcs.rst
+++ b/doc/guides/testpmd_app_ug/testpmd_funcs.rst
@@ -365,6 +365,9 @@ The available information categories are:
 
 * ``flowgen``: Multi-flow generation mode.
   Originates a number of flows (with varying destination IP addresses), and terminate receive traffic.
+  The source Ethernet address is that of the transmitting interface.
+  The destination Ethernet address can be set with the ``--eth-peer`` or ``--eth-peers-configfile``
+  command-line options, or the ``set eth-peer`` command.
 
 * ``rxonly``: Receives packets but doesn't transmit them.
 
-- 
2.43.0



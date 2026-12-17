Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3852606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 09:21:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 006A6402C0;
	Thu, 17 Dec 2026 10:21:29 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id 63747402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 10:21:28 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jqldx2S90zTTKr;
 Thu, 17 Dec 2026 17:21:25 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jqldw5GYvzVbqZ;
 Thu, 17 Dec 2026 17:21:24 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id 863DE16D7;
 Thu, 17 Dec 2026 17:21:17 +0800 (CST)
Received: from kk5.hygon.cn (172.19.22.47) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Thu, 17 Dec
 2026 17:21:25 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: <aman.deep.singh@intel.com>
CC: <stephen@networkplumber.org>, <dev@dpdk.org>, Liangxing Wang
 <wangliangxing@hygon.cn>
Subject: [PATCH] app/testpmd: support peer MAC configuration in flowgen
Date: Thu, 17 Dec 2026 17:21:33 +0800
Message-ID: <20261217092133.3261928-1-wangliangxing@hygon.cn>
X-Mailer: git-send-email 2.43.0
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

The flowgen forwarding engine uses a hard-coded destination MAC
address, ignoring the peer MAC address configured via --eth-peer.

Use the configured peer MAC address as the destination MAC
address, as in txonly mode.

When no peer MAC address is configured, the default destination
MAC address changes from 00:01:02:03:04:01 to 02:00:00:00:00:XX,
where XX is the low byte of the Tx port ID.

Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
---
 app/test-pmd/flowgen.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/app/test-pmd/flowgen.c b/app/test-pmd/flowgen.c
index 8dac7b9209..3ff9fc8e06 100644
--- a/app/test-pmd/flowgen.c
+++ b/app/test-pmd/flowgen.c
@@ -44,8 +44,6 @@ static uint16_t cfg_udp_src	= 1000;
 static uint16_t cfg_udp_dst	= 1001;
 static struct rte_ether_addr cfg_ether_src =
 	{{ 0x00, 0x01, 0x02, 0x03, 0x04, 0x00 }};
-static struct rte_ether_addr cfg_ether_dst =
-	{{ 0x00, 0x01, 0x02, 0x03, 0x04, 0x01 }};
 
 #define IP_DEFTTL  64   /* from RFC 1340. */
 
@@ -111,7 +109,8 @@ pkt_burst_flow_gen(struct fwd_stream *fs)
 
 			/* Initialize Ethernet header. */
 			eth_hdr = rte_pktmbuf_mtod(pkt, struct rte_ether_hdr *);
-			rte_ether_addr_copy(&cfg_ether_dst, &eth_hdr->dst_addr);
+			rte_ether_addr_copy(&peer_eth_addrs[fs->peer_addr],
+					    &eth_hdr->dst_addr);
 			rte_ether_addr_copy(&cfg_ether_src, &eth_hdr->src_addr);
 			eth_hdr->ether_type = rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
 
-- 
2.43.0



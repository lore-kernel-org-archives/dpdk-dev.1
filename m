Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D816606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=WCWM5XrB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BBBA242DFA;
	Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 138AB40FB5
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:59 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id E60836000496;
 Thu, 10 Dec 2026 13:29:58 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4pRBW8lJBILQ; Thu, 10 Dec 2026 13:29:56 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 1307E6000480;
 Thu, 10 Dec 2026 13:29:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 1307E6000480
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905796;
 bh=d64GX12PFZZ7CKNxQFH4MPpi31KB6ZwZqsyCyRMM++Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=WCWM5XrBdBPSjgiV2/USB3JZ4/FwhnZQX5hcYlg530JVMHgxhfWnF7Xryv0dEdlX7
 Be7MYLs6croBwxifPrHJ7Ynp+1e2wLnPs403bwibsgQyd6Kdggk90PsSltvRk4xj5H
 YoaAyVtRCqhD2esWAcpCVqYCeJImcjSBBqTcYPCnHOcCU9P5vsU5MulBsOh3IiEwA3
 IExx8/6hOlCHYJ3bPn4zAfJ83tYpmKX9rRwi4Y+vGy+q9+gJ3XjxgiFxkq2kFVunYo
 tck2jYBw4uGTfkM5/hC3rrXo+pzz0NHy5GhiqlplHPMDq8p7roghDeGl2xvn1uqJ9h
 XOBdart9mV22A==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7DF881800230;
 Thu, 10 Dec 2026 20:29:55 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 21/60] net/dpaa2: remove software Tx VLAN insertion
Date: Thu, 10 Dec 2026 17:59:02 +0530
Message-ID: <20261210122942.1609436-22-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

The DPAA2 Tx path does not support hardware VLAN insertion. Instead,
the PMD advertises the offload and inserts VLAN headers in software.

This provides no hardware acceleration and adds a per-packet VLAN
flag check to the Tx hot paths, including for packets that do not
require VLAN insertion. Packets requesting insertion also incur
software header manipulation in the driver.

Leave VLAN insertion to applications so they can perform it only
where needed, without imposing the check on all transmitted packets.

Remove RTE_ETH_TX_OFFLOAD_VLAN_INSERT from the advertised capabilities
and remove software VLAN insertion from the ordinary and ordered Tx
paths, including multi-queue ordered Tx.

Applications must insert VLAN headers before transmission and stop
requesting the VLAN insertion offload. Keep Rx VLAN filtering unchanged.

Update the driver guide, feature matrix and release notes to describe
the capability change and application migration.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              | 17 +++++++++++++++++
 doc/guides/nics/features/dpaa2.ini     |  1 -
 doc/guides/rel_notes/release_27_03.rst |  8 ++++++++
 drivers/net/dpaa2/dpaa2_ethdev.c       |  1 -
 drivers/net/dpaa2/dpaa2_rxtx.c         | 23 -----------------------
 5 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index fe0c06ae4d..190388bf7d 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -423,6 +423,23 @@ Stop the port before changing pools, and keep each pool alive while any
 configured Rx queue uses it. Tx copies from non-DPAA2 pools use the first
 configured Rx queue's pool and reject packets that do not fit its buffers.
 
+Tx VLAN insertion
+^^^^^^^^^^^^^^^^
+
+The DPAA2 Tx path does not support hardware VLAN insertion.
+The former PMD implementation inserted VLAN headers in software, providing
+no hardware acceleration while adding a per-packet VLAN flag check to the
+Tx hot paths, even for packets that did not require insertion.
+Moving insertion to applications removes this driver-side check and lets
+applications perform the software work only where needed.
+
+The PMD does not advertise ``RTE_ETH_TX_OFFLOAD_VLAN_INSERT`` and does not
+insert VLAN tags on transmit. Applications must insert VLAN headers into
+packet data before transmission, for example with ``rte_vlan_insert()``,
+and handle any insertion failure. Do not enable the VLAN insertion offload
+or submit packets with ``RTE_MBUF_F_TX_VLAN`` set.
+Rx VLAN filtering remains supported.
+
 Tx scatter-gather pool
 ^^^^^^^^^^^^^^^^^^^^^
 
diff --git a/doc/guides/nics/features/dpaa2.ini b/doc/guides/nics/features/dpaa2.ini
index 9a8dfef37c..0afc8d197b 100644
--- a/doc/guides/nics/features/dpaa2.ini
+++ b/doc/guides/nics/features/dpaa2.ini
@@ -19,7 +19,6 @@ RSS reta update      = Y
 VLAN filter          = Y
 Flow control         = Y
 Traffic manager      = Y
-VLAN offload         = Y
 L3 checksum offload  = Y
 L4 checksum offload  = Y
 Packet type parsing  = Y
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 46562851cc..ca487cee0a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -66,6 +66,14 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Removed the advertised ``RTE_ETH_TX_OFFLOAD_VLAN_INSERT`` capability
+  and software VLAN insertion from the Tx paths.
+  The implementation provided no hardware acceleration and added
+  per-packet VLAN flag checks even for packets not requiring insertion.
+  Removing it avoids this driver-side overhead. Applications must
+  insert VLAN headers before transmission and stop requesting this offload.
+  Rx VLAN filtering is unchanged.
+
   Added ``drv_rx_rss_hash`` to control RSS hash reporting in mbufs.
   It defaults to enabled on LX2160A and disabled on other platforms;
   zero disables reporting and a nonzero integer enables it.
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 546243d1bf..5054ca7113 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -88,7 +88,6 @@ dpaa2_dev_rx_offloads_nodis(const struct dpaa2_dev_priv *priv)
 
 /* Supported Tx offloads */
 static uint64_t dev_tx_offloads_sup =
-		RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
 		RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
 		RTE_ETH_TX_OFFLOAD_UDP_CKSUM |
 		RTE_ETH_TX_OFFLOAD_TCP_CKSUM |
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 6b64cf1128..74d935aa90 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1769,12 +1769,6 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				    priv->mem_ops_index &&
 				    (*bufs)->nb_segs == 1 &&
 				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
-					if (unlikely((*bufs)->ol_flags
-						& RTE_MBUF_F_TX_VLAN)) {
-						ret = rte_vlan_insert(bufs);
-						if (ret)
-							goto send_n_return;
-					}
 					DPAA2_MBUF_TO_CONTIG_FD((*bufs),
 					&fd_arr[loop], mempool_to_bpid(mp));
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
@@ -1824,11 +1818,6 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				goto send_n_return;
 			}
 
-			if (unlikely((*bufs)->ol_flags & RTE_MBUF_F_TX_VLAN)) {
-				int ret = rte_vlan_insert(bufs);
-				if (ret)
-					goto send_n_return;
-			}
 			if (mp->ops_index != priv->mem_ops_index) {
 				DPAA2_PMD_WARN("Non DPAA2 buffer pool");
 				if (unlikely((*bufs)->nb_segs > 1)) {
@@ -2091,12 +2080,6 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 				priv->mem_ops_index &&
 				(*bufs)->nb_segs == 1 &&
 				rte_mbuf_refcnt_read((*bufs)) == 1)) {
-				if (unlikely((*bufs)->ol_flags
-					& RTE_MBUF_F_TX_VLAN)) {
-					ret = rte_vlan_insert(bufs);
-					if (ret)
-						goto send_frames;
-				}
 				DPAA2_MBUF_TO_CONTIG_FD((*bufs),
 					&fd_arr[loop],
 					mempool_to_bpid(mp));
@@ -2264,12 +2247,6 @@ dpaa2_dev_tx_ordered(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				    priv->mem_ops_index &&
 				    (*bufs)->nb_segs == 1 &&
 				    rte_mbuf_refcnt_read((*bufs)) == 1)) {
-					if (unlikely((*bufs)->ol_flags
-						& RTE_MBUF_F_TX_VLAN)) {
-					  ret = rte_vlan_insert(bufs);
-					  if (ret)
-						goto send_n_return;
-					}
 					DPAA2_MBUF_TO_CONTIG_FD((*bufs),
 						&fd_arr[loop],
 						mempool_to_bpid(mp));
-- 
2.43.0


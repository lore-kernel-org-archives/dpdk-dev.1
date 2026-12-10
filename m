Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13845606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=E7ap7X8J
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DDDE042FB7;
	Thu, 10 Dec 2026 13:30:47 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id AC8AE40E26
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:11 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 7E89C6000498;
 Thu, 10 Dec 2026 13:30:11 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUy0PBps82Vr; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 00F78600048C;
 Thu, 10 Dec 2026 13:30:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 00F78600048C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905809;
 bh=nEzr6SMFcC/ziw3p5UJp6Dff9UaZ1cq88ZaH0rXmfQg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=E7ap7X8JOwUd62UODrWR4juK4/DwBjh8ityqlRELF7+WlCtVViRsUmpUToeMhTyMV
 3L3KDFs0qE1iy1+UP4acQ+tHzl7eRZJry50ry+kZdL1rpJBNmZvf/nO3Vtb+aNH+UC
 5+C7mv18OcOM++7Nd5ywmITqbfiIebf6SzpxlZ0oT4i7o2vG8zfuNz/Xq2s/NX97zq
 1YwY+Km3QaLAkEE/xhSzozIVWhdSLIVxy9KFP8hDbWB2gx8T6V5GeFIC3KwNKri+oy
 CcqFlnCjmW0NtlxxIhQV8hvlk1ggkx4gHgrgBxY13da8pIKAGnVEPSdQMyGmhupsfx
 gy3OjTWOFE5Gw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 80C37180022C;
 Thu, 10 Dec 2026 20:30:08 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 60/60] drivers: support DPAA2 runtime PTP timestamping
Date: Thu, 10 Dec 2026 17:59:41 +0530
Message-ID: <20261210122942.1609436-61-prashant.gupta_3@nxp.com>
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

Replace compile-time IEEE1588 gating with runtime timesync control.
Require absolute or dynamic Tx confirmations for timestamp requests
instead of forcing absolute confirmations at device initialization.

Configure one-step correction offsets and UDP checksum updates according
to the packet encapsulation. In the primary process, apply hardware
configuration changes after draining outstanding Tx confirmations.

Allow Tx timestamp reads to poll confirmations without another Tx burst.
Serialize timestamp reads and confirmation processing across lcores, and
track timestamp validity separately from its value so zero is valid.
Consume cached timestamps on successful reads.

Keep per-packet Rx timestamp extraction separate from the cached PTP
timestamp used by the timesync API. Enable Rx extraction through either
timesync control or the timestamp offload.

Drain confirmations during mode transitions and integrate PTP control
with port start, stop and close. Preserve cleanup state when enable
rollback fails and reject enable while worker teardown is incomplete.

Replace legacy experimental one-step APIs
(`rte_pmd_dpaa2_set_one_step_ts()` and `rte_pmd_dpaa2_get_one_step_ts()`)
with `rte_pmd_dpaa2_timesync_one_step_set()`, aligned with runtime
timesync control, and document application-visible requirements and
limitations.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  45 +-
 doc/guides/rel_notes/release_27_03.rst |   9 +
 drivers/common/dpaax/dpaax_ptp.h       | 144 +++---
 drivers/net/dpaa2/dpaa2_ethdev.c       | 129 ++----
 drivers/net/dpaa2/dpaa2_ethdev.h       |  85 ++--
 drivers/net/dpaa2/dpaa2_ptp.c          | 217 ++++++++-
 drivers/net/dpaa2/dpaa2_rxtx.c         | 592 ++++++++++++++++---------
 drivers/net/dpaa2/rte_pmd_dpaa2.h      |  23 +-
 8 files changed, 837 insertions(+), 407 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 7a8522554a..3f1040ec3a 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -582,6 +582,14 @@ so the last valid value takes precedence.
   causes initialization to fail. Setting either option to zero disables
   only that option, not the other confirmation mode.
 
+  PTP timesync requires either ``drv_tx_conf=1`` or ``drv_tx_dyn_conf=1``.
+  Without either mode, ``rte_eth_timesync_enable()`` returns ``-ENOTSUP``.
+  In dynamic confirmation mode, timestamp-requested packets also use
+  Tx confirmations so the driver can retrieve their timestamps.
+
+  While Tx timesync is enabled, packets requesting
+  ``RTE_MBUF_F_TX_IEEE1588_TMST`` are accepted on the normal Tx data path.
+
   Copy fallback retains the original buffers until enqueue accepts the
   corresponding frames. A short Tx return leaves the unsent packets owned
   by the caller and releases their temporary copies and S/G tables.
@@ -600,6 +608,42 @@ so the last valid value takes precedence.
   Close and device removal also check confirmations before resetting
   the device and releasing queue storage.
 
+  Tx timestamp reads do not require another Tx burst after a timestamped
+  packet is successfully enqueued. Reads and confirmation consumers may run
+  on different lcores while Tx timesync is enabled.
+  With Tx timesync disabled, packets are sent without requesting timestamps.
+  Enabling Tx timesync drains outstanding confirmations first.
+  If this drain fails, enabling returns the drain error and Tx timesync remains
+  disabled; resolve the outstanding traffic before retrying.
+  If no timestamp is available and no other error is reported,
+  ``rte_eth_timesync_read_tx_timestamp()`` returns ``-EINVAL``;
+  applications may retry while waiting for a requested timestamp.
+  Timestamp polling requires a registered EAL lcore.
+  The port exposes one Tx timestamp slot, not a per-packet timestamp FIFO;
+  applications should read each requested timestamp before requesting the next.
+  Stop timestamp readers as well as workers before stopping, closing, or
+  reconfiguring the port.
+
+  Tx timesync enable and disable operations require the primary process.
+  Before enabling or disabling Tx timesync, quiesce all Rx, Tx, loopback,
+  confirmation consumers and timestamp readers for the port.
+  Resume those port accesses only after the mode-change call returns.
+  Concurrent mode changes and data-path calls are not supported.
+  Disable drains outstanding confirmations before disabling hardware timestamping.
+  A drain or hardware-disable failure leaves Tx timesync enabled;
+  resolve the error and retry disable before resuming timestamped Tx.
+  A successful disable clears the recorded timestamp queue and cached Tx timestamp.
+  Repeated enable while already enabled and repeated disable after successful
+  disable are no-ops.
+  A successful ``rte_eth_timesync_enable()`` also registers the Rx timestamp
+  dynamic field and flag and enables Rx timestamp extraction, even without
+  ``RTE_ETH_RX_OFFLOAD_TIMESTAMP``. A successful disable turns off Rx timestamp
+  extraction and clears the cached Rx timestamp unless that offload is configured.
+  When the offload is configured, Rx timestamp extraction remains enabled.
+  ``rte_eth_timesync_read_rx_timestamp()`` now consumes the cached PTP timestamp
+  on a successful read. If no unread timestamp is available, it returns
+  ``-EINVAL`` instead of returning a zero or previously read value as success.
+
 * Use dev arg option ``drv_rx_parse_drop=1`` to configure the system
   to start dropping the error packets in hardware (parse errors).
   e.g. ``fslmc:dpni.1,drv_rx_parse_drop=1``
@@ -633,7 +677,6 @@ The presence of the legacy environment variables ``DPAA2_DATA_STASHING_OFF``,
 ``DPAA2_PRINT_RX_PARSER_RESULT`` and ``DPAA2_STRICT_ORDERING_ENABLE``
 overrides the corresponding device
 arguments, including an explicit zero.
-Builds with IEEE1588 support force Tx confirmation on even with ``drv_tx_conf=0``.
 
 ``drv_rx_intr_dpio_mode``
    Select the Rx interrupt portal allocation mode for this DPNI:
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 20790f2b78..48f43c553e 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -93,6 +93,11 @@ New Features
   with a shared one-second timeout and return ``-ETIMEDOUT`` if drain cannot
   complete.
 
+  Added runtime PTP timesync control with absolute or dynamic Tx confirmation.
+  Tx timestamps can be polled without another Tx burst.
+  Timesync transitions drain outstanding confirmations and report failures
+  for application retry.
+
   Aligned Tx queue mapping with the DPNI channel/traffic-class topology,
   exposing one sender-flow-zero queue per pair, up to 16 channels and
   128 queues while retaining complete TC sets.
@@ -162,6 +167,10 @@ Removed Items
    Also, make sure to start the actual text at the margin.
    =======================================================
 
+* net/dpaa2: Removed the experimental one-step PTP APIs
+  ``rte_pmd_dpaa2_set_one_step_ts()`` and ``rte_pmd_dpaa2_get_one_step_ts()``.
+  Use ``rte_pmd_dpaa2_timesync_one_step_set()`` instead.
+
 
 API Changes
 -----------
diff --git a/drivers/common/dpaax/dpaax_ptp.h b/drivers/common/dpaax/dpaax_ptp.h
index b73c16c986..7356aef8bc 100644
--- a/drivers/common/dpaax/dpaax_ptp.h
+++ b/drivers/common/dpaax/dpaax_ptp.h
@@ -1,12 +1,14 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2025 NXP
+ * Copyright 2025-2026 NXP
  */
 
 #ifndef _DPAAX_PTP_H_
 #define _DPAAX_PTP_H_
 #include <stdlib.h>
+#include <stdbool.h>
 #include <rte_ether.h>
 #include <rte_ip.h>
+#include <rte_mbuf.h>
 #include <rte_udp.h>
 
 #define UDP_PTP_EVENT_DST_PORT 319
@@ -23,73 +25,101 @@ struct __rte_packed_begin rte_dpaax_ptp_header {
 	uint8_t unused[];
 } __rte_packed_end;
 
-static inline struct rte_dpaax_ptp_header *
-dpaax_timesync_ptp_parse_header(struct rte_mbuf *buf,
-	uint16_t *ts_offset, int *is_udp)
+static inline bool
+dpaax_timesync_ptp_parse(struct rte_mbuf *buf, uint16_t *ptp_offset,
+	uint16_t *ts_offset, bool *is_udp)
 {
-	struct rte_ether_hdr *eth = rte_pktmbuf_mtod(buf, void *);
-	void *next_hdr;
+	struct rte_ether_hdr eth_buf;
+	const struct rte_ether_hdr *eth;
 	rte_be16_t ether_type;
-	struct rte_vlan_hdr *vlan;
-	struct rte_ipv4_hdr *ipv4;
-	struct rte_ipv6_hdr *ipv6;
-	struct rte_udp_hdr *udp;
-	struct rte_dpaax_ptp_header *ptp = NULL;
-	uint16_t offset = offsetof(struct rte_dpaax_ptp_header, correction);
+	struct rte_vlan_hdr vlan_buf;
+	const struct rte_vlan_hdr *vlan;
+	struct rte_ipv4_hdr ipv4_buf;
+	const struct rte_ipv4_hdr *ipv4;
+	struct rte_ipv6_hdr ipv6_buf;
+	const struct rte_ipv6_hdr *ipv6;
+	struct rte_udp_hdr udp_buf;
+	const struct rte_udp_hdr *udp;
+	struct rte_dpaax_ptp_header ptp_hdr_buf;
+	uint32_t offset = sizeof(struct rte_ether_hdr), ihl;
+	bool udp_ptp = false;
 
 	if (is_udp)
 		*is_udp = false;
-
-	offset += sizeof(struct rte_ether_hdr);
-	if (eth->ether_type == htons(RTE_ETHER_TYPE_1588)) {
-		ptp = (void *)(eth + 1);
-		goto quit;
-	}
-
-	if (eth->ether_type == htons(RTE_ETHER_TYPE_VLAN)) {
-		vlan = (void *)(eth + 1);
+	eth = rte_pktmbuf_read(buf, 0, sizeof(*eth), &eth_buf);
+	if (!eth)
+		return false;
+	ether_type = eth->ether_type;
+	while (ether_type == rte_cpu_to_be_16(RTE_ETHER_TYPE_VLAN) ||
+		ether_type == rte_cpu_to_be_16(RTE_ETHER_TYPE_QINQ)) {
+		vlan = rte_pktmbuf_read(buf, offset, sizeof(*vlan), &vlan_buf);
+		if (!vlan)
+			return false;
 		ether_type = vlan->eth_proto;
-		next_hdr = (void *)(vlan + 1);
-		offset += sizeof(struct rte_vlan_hdr);
-		if (ether_type == htons(RTE_ETHER_TYPE_1588)) {
-			ptp = next_hdr;
-			goto quit;
-		}
-	} else {
-		ether_type = eth->ether_type;
-		next_hdr = (void *)(eth + 1);
+		offset += sizeof(*vlan);
 	}
-
-	if (ether_type == htons(RTE_ETHER_TYPE_IPV4)) {
-		ipv4 = next_hdr;
-		offset += sizeof(struct rte_ipv4_hdr);
-		if (ipv4->next_proto_id != IPPROTO_UDP)
-			return NULL;
-		udp = (void *)(ipv4 + 1);
-		goto parse_udp;
-	} else if (ether_type == htons(RTE_ETHER_TYPE_IPV6)) {
-		ipv6 = next_hdr;
-		offset += sizeof(struct rte_ipv6_hdr);
-		if (ipv6->proto != IPPROTO_UDP)
-			return NULL;
-		udp = (void *)(ipv6 + 1);
-		goto parse_udp;
+	if (ether_type == rte_cpu_to_be_16(RTE_ETHER_TYPE_1588))
+		goto ptp;
+	if (ether_type == rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4)) {
+		ipv4 = rte_pktmbuf_read(buf, offset, sizeof(*ipv4), &ipv4_buf);
+		if (!ipv4)
+			return false;
+		ihl = (ipv4->version_ihl & 0xf) * 4;
+		if ((ipv4->version_ihl >> 4) != 4 || ihl < sizeof(*ipv4) ||
+			(offset + ihl) > rte_pktmbuf_pkt_len(buf) ||
+			ipv4->next_proto_id != IPPROTO_UDP ||
+			(rte_be_to_cpu_16(ipv4->fragment_offset) &
+			(RTE_IPV4_HDR_MF_FLAG | RTE_IPV4_HDR_OFFSET_MASK)))
+			return false;
+		offset += ihl;
+	} else if (ether_type == rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV6)) {
+		ipv6 = rte_pktmbuf_read(buf, offset, sizeof(*ipv6), &ipv6_buf);
+		if (!ipv6)
+			return false;
+		if ((rte_be_to_cpu_32(ipv6->vtc_flow) >> 28) != 6 ||
+			ipv6->proto != IPPROTO_UDP)
+			return false;
+		offset += sizeof(*ipv6);
 	} else {
-		return NULL;
+		return false;
 	}
-parse_udp:
-	offset += sizeof(struct rte_udp_hdr);
-	if (udp->dst_port != UDP_PTP_EVENT_DST_PORT &&
-		udp->dst_port != UDP_PTP_GENERAL_DST_PORT)
-		return NULL;
-	ptp = (void *)(udp + 1);
-	if (is_udp)
-		*is_udp = true;
-quit:
+	udp = rte_pktmbuf_read(buf, offset, sizeof(*udp), &udp_buf);
+	if (!udp)
+		return false;
+	if (udp->dst_port != rte_cpu_to_be_16(UDP_PTP_EVENT_DST_PORT) &&
+		udp->dst_port != rte_cpu_to_be_16(UDP_PTP_GENERAL_DST_PORT))
+		return false;
+	offset += sizeof(*udp);
+	udp_ptp = true;
+ptp:
+	if (!rte_pktmbuf_read(buf, offset, sizeof(struct rte_dpaax_ptp_header),
+		&ptp_hdr_buf))
+		return false;
+	if (ptp_offset)
+		*ptp_offset = offset;
 	if (ts_offset)
-		*ts_offset = offset;
+		*ts_offset = offset + offsetof(struct rte_dpaax_ptp_header, correction);
+	if (is_udp)
+		*is_udp = udp_ptp;
 
-	return ptp;
+	return true;
 }
 
+static inline struct rte_dpaax_ptp_header *
+dpaax_timesync_ptp_parse_header(struct rte_mbuf *buf,
+	uint16_t *ts_offset, int *is_udp)
+{
+	uint16_t ptp_offset;
+	bool udp_ptp;
+
+	if (!dpaax_timesync_ptp_parse(buf, &ptp_offset, ts_offset, &udp_ptp))
+		return NULL;
+	if (is_udp)
+		*is_udp = udp_ptp;
+	if (ptp_offset + sizeof(struct rte_dpaax_ptp_header) >
+		rte_pktmbuf_data_len(buf))
+		return NULL;
+
+	return rte_pktmbuf_mtod_offset(buf, struct rte_dpaax_ptp_header *, ptp_offset);
+}
 #endif /* _DPAAX_PTP_H_ */
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 0e45d0aca9..719caabd75 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -36,6 +36,7 @@
 #include "dpaa2_ethdev.h"
 #include <fsl_qbman_debug.h>
 #include <dpaax_devarg.h>
+#include <dpaax_ptp.h>
 
 static __rte_atomic dpaa2_eth_eventq_cleanup_t dpaa2_event_cleanup_cb;
 
@@ -150,11 +151,6 @@ static uint64_t dev_tx_offloads_nodis = RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
 #define DPAA2_SP_PTYPE_COUNT \
 	(sizeof((const uint32_t[]){ DPAA2_SP_PTYPES }) / sizeof(uint32_t))
 
-/* enable timestamp in mbuf */
-bool dpaa2_enable_ts[RTE_MAX_ETHPORTS];
-uint64_t dpaa2_timestamp_rx_dynflag;
-int dpaa2_timestamp_dynfield_offset = -1;
-
 /* Rx descriptor limit when DPNI loads PFDRs in PEB */
 #define MAX_NB_RX_DESC_IN_PEB	11264
 static int total_nb_rx_desc;
@@ -655,6 +651,7 @@ dpaa2_alloc_rx_tx_queues(struct rte_eth_dev *dev)
 			mc_q->fqid = DPAA2_INVALID_FQ_ID;
 			priv->tx_conf_vq[i] = mc_q++;
 			dpaa2_q = priv->tx_conf_vq[i];
+			rte_spinlock_init(&priv->tm_sync.tx_conf_lock[i]);
 			ret = dpaa2_queue_storage_alloc(dpaa2_q,
 					RTE_MAX_LCORE);
 			if (ret) {
@@ -905,6 +902,10 @@ dpaa2_free_rx_tx_queues(struct rte_eth_dev *dev)
 
 	PMD_INIT_FUNC_TRACE();
 
+	rte_atomic_store_explicit(&priv->tm_sync.txq, NULL, rte_memory_order_release);
+	rte_atomic_store_explicit(&priv->tm_sync.tx_timestamp_valid, false,
+		rte_memory_order_relaxed);
+
 	/* Queue allocation base */
 	if (priv->q_base) {
 		/* cleaning up queue storage */
@@ -971,9 +972,7 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 	int tx_l4_csum_offload = false;
 	int ret, tc_index;
 	uint32_t max_rx_pktlen;
-#if defined(RTE_LIBRTE_IEEE1588)
-	uint16_t ptp_correction_offset;
-#endif
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -1059,25 +1058,19 @@ dpaa2_eth_dev_configure(struct rte_eth_dev *dev)
 		return ret;
 	}
 
-#if !defined(RTE_LIBRTE_IEEE1588)
-	if (rx_offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)
-#endif
-	{
-		ret = rte_mbuf_dyn_rx_timestamp_register(
-				&dpaa2_timestamp_dynfield_offset,
-				&dpaa2_timestamp_rx_dynflag);
-		if (ret != 0) {
-			DPAA2_PMD_ERR("Error to register timestamp field/flag");
-			return -rte_errno;
+	if ((rx_offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP) || tm_sync->tx_tm_en) {
+		ret = rte_mbuf_dyn_rx_timestamp_register(&tm_sync->rx_ts_offset,
+			&tm_sync->rx_ts_flag);
+		if (ret) {
+			ret = -rte_errno;
+			DPAA2_PMD_ERR("Error to register timestamp field/flag: %d", ret);
+			return ret;
 		}
-		dpaa2_enable_ts[priv->port_id] = true;
+		tm_sync->rx_tm_en = true;
+	} else {
+		tm_sync->rx_tm_en = false;
+		tm_sync->rx_timestamp_valid = false;
 	}
-
-#if defined(RTE_LIBRTE_IEEE1588)
-	/* By default setting ptp correction offset for Ethernet SYNC packets */
-	ptp_correction_offset = RTE_ETHER_HDR_LEN + 8;
-	rte_pmd_dpaa2_set_one_step_ts(priv->port_id, ptp_correction_offset, 0);
-#endif
 	if (tx_offloads & RTE_ETH_TX_OFFLOAD_IPV4_CKSUM)
 		tx_l3_csum_offload = true;
 
@@ -2238,6 +2231,10 @@ dpaa2_dev_stop(struct rte_eth_dev *dev)
 	for (i = 0; i < dev->data->nb_tx_queues; i++)
 		dev->data->tx_queue_state[i] = RTE_ETH_QUEUE_STATE_STOPPED;
 
+	rte_atomic_store_explicit(&priv->tm_sync.txq, NULL, rte_memory_order_release);
+	rte_atomic_store_explicit(&priv->tm_sync.tx_timestamp_valid, false,
+		rte_memory_order_relaxed);
+
 	return 0;
 }
 
@@ -4106,7 +4103,6 @@ static struct eth_dev_ops dpaa2_ethdev_ops = {
 	.rxq_info_get	      = dpaa2_rxq_info_get,
 	.txq_info_get	      = dpaa2_txq_info_get,
 	.tm_ops_get	      = dpaa2_tm_ops_get,
-#if defined(RTE_LIBRTE_IEEE1588)
 	.timesync_enable      = dpaa2_timesync_enable,
 	.timesync_disable     = dpaa2_timesync_disable,
 	.timesync_read_time   = dpaa2_timesync_read_time,
@@ -4114,7 +4110,6 @@ static struct eth_dev_ops dpaa2_ethdev_ops = {
 	.timesync_adjust_time = dpaa2_timesync_adjust_time,
 	.timesync_read_rx_timestamp = dpaa2_timesync_read_rx_timestamp,
 	.timesync_read_tx_timestamp = dpaa2_timesync_read_tx_timestamp,
-#endif
 };
 
 /* Populate the mac address from physically available (u-boot/firmware) and/or
@@ -4281,6 +4276,22 @@ dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 	return 0;
 }
 
+static void
+dpaa2_dev_time_sync_init(struct dpaa2_dev_tm_sync *tm_sync)
+{
+	rte_spinlock_init(&tm_sync->rx_timestamp_lock);
+	rte_spinlock_init(&tm_sync->tx_timestamp_lock);
+	tm_sync->rx_timestamp_valid = false;
+	rte_atomic_store_explicit(&tm_sync->tx_tm_offset, RTE_ETHER_HDR_LEN +
+		offsetof(struct rte_dpaax_ptp_header, correction),
+		rte_memory_order_relaxed);
+	rte_atomic_store_explicit(&tm_sync->tx_tm_udp, false, rte_memory_order_relaxed);
+	tm_sync->tx_tm_mismatch_warned = false;
+	rte_atomic_store_explicit(&tm_sync->txq, NULL, rte_memory_order_relaxed);
+	rte_atomic_store_explicit(&tm_sync->tx_timestamp_valid, false,
+		rte_memory_order_relaxed);
+}
+
 static int
 dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 {
@@ -4445,14 +4456,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	priv->max_mac_filters = attr.mac_filter_entries;
 	priv->max_vlan_filters = attr.vlan_filter_entries;
 	rte_atomic_store_explicit(&priv->tx_conf_pending, 0, rte_memory_order_relaxed);
-#if defined(RTE_LIBRTE_IEEE1588)
-	DPAA2_PMD_INFO("DPDK IEEE1588 is enabled");
-	priv->tx_conf_requested = true;
-	priv->tx_dyn_conf_requested = false;
-	priv->tx_conf_type = DPAA2_TX_ABSOLUTE_CONF;
-	priv->flags &= ~DPAA2_TX_DYNAMIC_CONF_ENABLE;
-	priv->flags |= DPAA2_TX_CONF_ENABLE;
-#endif
+	dpaa2_dev_time_sync_init(&priv->tm_sync);
 	/* Allocate memory for hardware structure for queues */
 	ret = dpaa2_alloc_rx_tx_queues(eth_dev);
 	if (ret) {
@@ -4609,61 +4613,6 @@ rte_pmd_dpaa2_ep_name(uint32_t eth_id)
 	return priv->ep_name;
 }
 
-#if defined(RTE_LIBRTE_IEEE1588)
-RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_pmd_dpaa2_get_one_step_ts, 24.11)
-int
-rte_pmd_dpaa2_get_one_step_ts(uint16_t port_id, bool mc_query)
-{
-	struct rte_eth_dev *dev = &rte_eth_devices[port_id];
-	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	struct fsl_mc_io *dpni = dev->process_private;
-	struct dpni_single_step_cfg ptp_cfg;
-	int err;
-
-	if (!mc_query)
-		return priv->ptp_correction_offset;
-
-	err = dpni_get_single_step_cfg(dpni, CMD_PRI_LOW, priv->token, &ptp_cfg);
-	if (err) {
-		DPAA2_PMD_ERR("Failed to retrieve onestep configuration");
-		return err;
-	}
-
-	if (!ptp_cfg.ptp_onestep_reg_base) {
-		DPAA2_PMD_ERR("1588 onestep reg not available");
-		return -1;
-	}
-
-	priv->ptp_correction_offset = ptp_cfg.offset;
-
-	return priv->ptp_correction_offset;
-}
-
-RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_pmd_dpaa2_set_one_step_ts, 24.11)
-int
-rte_pmd_dpaa2_set_one_step_ts(uint16_t port_id, uint16_t offset, uint8_t ch_update)
-{
-	struct rte_eth_dev *dev = &rte_eth_devices[port_id];
-	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	struct fsl_mc_io *dpni = dev->process_private;
-	struct dpni_single_step_cfg cfg;
-	int err;
-
-	cfg.en = 1;
-	cfg.ch_update = ch_update;
-	cfg.offset = offset;
-	cfg.peer_delay = 0;
-
-	err = dpni_set_single_step_cfg(dpni, CMD_PRI_LOW, priv->token, &cfg);
-	if (err)
-		return err;
-
-	priv->ptp_correction_offset = offset;
-
-	return 0;
-}
-#endif
-
 static_assert(DPAA2_RX_MIN_FD_OFFSET <= RTE_PKTMBUF_HEADROOM);
 
 static int
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 29df6c2255..ff0a2dd657 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -10,6 +10,8 @@
 
 #include <rte_compat.h>
 #include <rte_stdatomic.h>
+#include <rte_spinlock.h>
+#include <rte_time.h>
 #include <rte_event_eth_rx_adapter.h>
 #include <rte_pmd_dpaa2.h>
 
@@ -231,11 +233,6 @@ dpaa2_napi_sub_dpio_set(struct dpaa2_queue_napi *napi, struct dpaa2_dpio_dev *dp
 /* SG pool cache size */
 #define DPAA2_POOL_CACHE_SIZE 256
 
-/* enable timestamp in mbuf*/
-extern bool dpaa2_enable_ts[];
-extern uint64_t dpaa2_timestamp_rx_dynflag;
-extern int dpaa2_timestamp_dynfield_offset;
-
 /* Externally defined */
 extern const struct rte_flow_ops dpaa2_flow_ops;
 
@@ -465,6 +462,29 @@ enum dpaa2_tx_conf_type {
 	DPAA2_TX_DYNAMIC_CONF
 };
 
+struct dpaa2_dev_tm_sync {
+	bool rx_tm_en;
+	bool tx_tm_en;
+	bool debug_en;
+	bool tx_tm_mismatch_warned;
+	int rx_ts_offset;
+	uint64_t rx_ts_flag;
+	/* Stores correction offset for one step timestamping */
+	RTE_ATOMIC(uint16_t) tx_tm_offset;
+	RTE_ATOMIC(bool) tx_tm_udp;
+	/* Latest unread PTP Rx timestamp; the lock also protects validity. */
+	rte_spinlock_t rx_timestamp_lock;
+	uint64_t rx_timestamp;
+	bool rx_timestamp_valid;
+	/* Pollers inspect validity only; publication and consumption take the lock. */
+	rte_spinlock_t tx_timestamp_lock;
+	uint64_t tx_timestamp;
+
+	RTE_ATOMIC(bool) tx_timestamp_valid;
+	RTE_ATOMIC(struct dpaa2_queue *) txq;
+	rte_spinlock_t tx_conf_lock[MAX_TX_QUEUES];
+};
+
 struct dpaa2_dev_priv {
 	void *hw;
 	int32_t hw_id;
@@ -519,15 +539,7 @@ struct dpaa2_dev_priv {
 	char ep_name[RTE_DEV_NAME_MAX_LEN];
 
 	struct extract_s extract;
-
-	/*stores timestamp of last received packet on dev*/
-	uint64_t rx_timestamp;
-	/*stores timestamp of last received tx confirmation packet on dev*/
-	uint64_t tx_timestamp;
-	/* stores next tx queue to be confirmed that should be processed,
-	 * it corresponds to last packet transmitted
-	 */
-	struct dpaa2_queue *next_txq_to_cnf;
+	struct dpaa2_dev_tm_sync tm_sync;
 
 	rte_spinlock_t lpbk_qp_lock;
 
@@ -538,8 +550,6 @@ struct dpaa2_dev_priv {
 	uint8_t intr_mode;
 	uint8_t intr_mode_set;
 	enum dpaa2_rx_intr_dpio_mode rx_intr_dpio_mode;
-	/* Stores correction offset for one step timestamping */
-	uint16_t ptp_correction_offset;
 	/* for mac counters */
 	uint32_t *cnt_idx_dma_mem;
 	uint64_t *cnt_values_dma_mem;
@@ -615,6 +625,20 @@ dpaa2_dev_rx_print_mbuf_result(const struct dpaa2_dev_priv *priv,
 		rxq->tc_index, rxq->flow_id, i);
 }
 
+static inline void
+dpaa2_timestamp_debug(const struct dpaa2_dev_tm_sync *tm_sync,
+	const char *prefix, uint64_t timestamp)
+{
+	struct timespec ts;
+
+	if (likely(!tm_sync->debug_en))
+		return;
+
+	ts = rte_ns_to_timespec(timestamp);
+	dpaa2_dump_print("DPAA2 TS DBG: %s: ns(%" PRIu64 ")->%" PRId64
+		" seconds/%" PRId64 " nanoseconds",
+		prefix, timestamp, (int64_t)ts.tv_sec, (int64_t)ts.tv_nsec);
+}
 
 int dpaa2_distset_to_dpkg_profile_cfg(uint64_t req_dist_set,
 				      struct dpkg_profile_cfg *kg_cfg);
@@ -722,19 +746,24 @@ struct rte_mbuf *dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *dpaa2_q);
 void dpaa2_flow_clean(struct rte_eth_dev *dev);
 uint16_t dpaa2_dev_tx_conf(void *txq, int drain);
 int dpaa2_dev_tx_conf_drain(struct rte_eth_dev *dev);
+int dpaa2_dev_tx_timestamp_poll(struct rte_eth_dev *dev);
 
-int dpaa2_timesync_enable(struct rte_eth_dev *dev);
-int dpaa2_timesync_disable(struct rte_eth_dev *dev);
-int dpaa2_timesync_read_time(struct rte_eth_dev *dev,
-					struct timespec *timestamp);
-int dpaa2_timesync_write_time(struct rte_eth_dev *dev,
-					const struct timespec *timestamp);
-int dpaa2_timesync_adjust_time(struct rte_eth_dev *dev, int64_t delta);
-int dpaa2_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
-						struct timespec *timestamp,
-						uint32_t flags __rte_unused);
-int dpaa2_timesync_read_tx_timestamp(struct rte_eth_dev *dev,
-					  struct timespec *timestamp);
+int
+dpaa2_timesync_enable(struct rte_eth_dev *dev);
+int
+dpaa2_timesync_disable(struct rte_eth_dev *dev);
+int
+dpaa2_timesync_read_time(struct rte_eth_dev *dev, struct timespec *timestamp);
+int
+dpaa2_timesync_write_time(struct rte_eth_dev *dev, const struct timespec *timestamp);
+int
+dpaa2_timesync_adjust_time(struct rte_eth_dev *dev, int64_t delta);
+int
+dpaa2_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
+	struct timespec *timestamp, uint32_t flags __rte_unused);
+int
+dpaa2_timesync_read_tx_timestamp(struct rte_eth_dev *dev,
+	struct timespec *timestamp);
 
 int dpaa2_dev_recycle_config(struct rte_eth_dev *eth_dev);
 int dpaa2_dev_recycle_deconfig(struct rte_eth_dev *eth_dev);
diff --git a/drivers/net/dpaa2/dpaa2_ptp.c b/drivers/net/dpaa2/dpaa2_ptp.c
index 1774e187dc..19eacb66d7 100644
--- a/drivers/net/dpaa2/dpaa2_ptp.c
+++ b/drivers/net/dpaa2/dpaa2_ptp.c
@@ -7,27 +7,149 @@
 #include <errno.h>
 #include <stdint.h>
 #include <string.h>
-#include <unistd.h>
 #include <stdarg.h>
 
+#include <eal_export.h>
 #include <ethdev_driver.h>
+#include <rte_eal.h>
+#include <rte_errno.h>
 #include <rte_log.h>
 #include <rte_eth_ctrl.h>
 #include <rte_malloc.h>
+#include <rte_mbuf_dyn.h>
 #include <rte_time.h>
-
-#include <bus_fslmc_driver.h>
+#include <rte_stdatomic.h>
 
 #include <dpaa2_ethdev.h>
 #include <dpaa2_pmd_logs.h>
+#include <dpaax_ptp.h>
+
+static int
+dpaa2_timesync_one_step_set(struct rte_eth_dev *dev, uint16_t offset, bool udp,
+	bool enable, bool force_hw)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct fsl_mc_io *dpni = dev->process_private;
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	struct dpni_single_step_cfg cfg;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_PMD_ERR("Tx timesync control requires the primary process");
+		return -ENOTSUP;
+	}
+	if (enable && !tm_sync->tx_tm_en && !force_hw) {
+		rte_atomic_store_explicit(&tm_sync->tx_tm_offset, offset,
+			rte_memory_order_release);
+		rte_atomic_store_explicit(&tm_sync->tx_tm_udp, udp,
+			rte_memory_order_release);
+		tm_sync->tx_tm_mismatch_warned = false;
+		return 0;
+	}
+	if (force_hw || tm_sync->tx_tm_en) {
+		ret = dpaa2_dev_tx_conf_drain(dev);
+		if (ret)
+			return ret;
+	}
+
+	memset(&cfg, 0, sizeof(struct dpni_single_step_cfg));
+	cfg.en = enable;
+	cfg.ch_update = udp;
+	cfg.offset = offset;
+	cfg.peer_delay = 0;
+
+	ret = dpni_set_single_step_cfg(dpni, CMD_PRI_LOW, priv->token, &cfg);
+	if (ret) {
+		DPAA2_PMD_ERR("%s one step timesync set failed(%d)", dev->data->name, ret);
+		return ret;
+	}
+
+	if (enable) {
+		rte_atomic_store_explicit(&tm_sync->tx_tm_offset, offset,
+			rte_memory_order_release);
+		rte_atomic_store_explicit(&tm_sync->tx_tm_udp, udp,
+			rte_memory_order_release);
+		tm_sync->tx_tm_mismatch_warned = false;
+	}
 
-int dpaa2_timesync_enable(struct rte_eth_dev *dev __rte_unused)
+	return 0;
+}
+
+int dpaa2_timesync_enable(struct rte_eth_dev *dev)
 {
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	int ret;
+	uint16_t offset;
+	bool udp;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_PMD_ERR("Tx timesync control requires the primary process");
+		return -ENOTSUP;
+	}
+	if (tm_sync->tx_tm_en)
+		return 0;
+
+	if (priv->tx_conf_type == DPAA2_TX_NO_CONF) {
+		DPAA2_PMD_ERR("%s Unable to read TX timestamp", dev->data->name);
+		return -ENOTSUP;
+	}
+
+	ret = rte_mbuf_dyn_rx_timestamp_register(&tm_sync->rx_ts_offset,
+		&tm_sync->rx_ts_flag);
+	if (ret) {
+		ret = -rte_errno;
+		DPAA2_PMD_ERR("Error to register timestamp field/flag: %d", ret);
+		return ret;
+	}
+
+	offset = rte_atomic_load_explicit(&tm_sync->tx_tm_offset,
+		rte_memory_order_acquire);
+	udp = rte_atomic_load_explicit(&tm_sync->tx_tm_udp,
+		rte_memory_order_acquire);
+	ret = dpaa2_timesync_one_step_set(dev, offset, udp, true, true);
+	if (ret)
+		return ret;
+	tm_sync->tx_tm_mismatch_warned = false;
+	rte_atomic_store_explicit(&tm_sync->txq, NULL, rte_memory_order_relaxed);
+	rte_atomic_store_explicit(&tm_sync->tx_timestamp_valid, false, rte_memory_order_relaxed);
+	if (!tm_sync->rx_tm_en)
+		tm_sync->rx_timestamp_valid = false;
+	tm_sync->rx_tm_en = true;
+	tm_sync->tx_tm_en = true;
+
+	if (rte_log_get_level(dpaa2_logtype_pmd) == RTE_LOG_DEBUG)
+		tm_sync->debug_en = true;
+
 	return 0;
 }
 
-int dpaa2_timesync_disable(struct rte_eth_dev *dev __rte_unused)
+int dpaa2_timesync_disable(struct rte_eth_dev *dev)
 {
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	int ret;
+
+	if (tm_sync->tx_tm_en && rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		DPAA2_PMD_ERR("Tx timesync disable requires the primary process");
+		return -ENOTSUP;
+	}
+	if (!tm_sync->tx_tm_en)
+		return 0;
+
+	ret = dpaa2_timesync_one_step_set(dev, 0, false, false, true);
+	if (ret)
+		return ret;
+
+	tm_sync->tx_tm_en = false;
+	tm_sync->tx_tm_mismatch_warned = false;
+	tm_sync->rx_tm_en = !!(dev->data->dev_conf.rxmode.offloads &
+		RTE_ETH_RX_OFFLOAD_TIMESTAMP);
+	if (!tm_sync->rx_tm_en)
+		tm_sync->rx_timestamp_valid = false;
+	rte_atomic_store_explicit(&tm_sync->txq, NULL, rte_memory_order_relaxed);
+	rte_atomic_store_explicit(&tm_sync->tx_timestamp_valid, false, rte_memory_order_relaxed);
+
 	return 0;
 }
 
@@ -48,6 +170,7 @@ int dpaa2_timesync_read_time(struct rte_eth_dev *dev,
 	}
 
 	*timestamp = rte_ns_to_timespec(ns);
+	dpaa2_timestamp_debug(&priv->tm_sync, __func__, ns);
 
 	return 0;
 }
@@ -94,31 +217,93 @@ int dpaa2_timesync_adjust_time(struct rte_eth_dev *dev, int64_t delta)
 		DPAA2_PMD_ERR("Failed(%d) to set rtc", ret);
 		return ret;
 	}
+	dpaa2_timestamp_debug(&priv->tm_sync, "adjust delata", delta);
+	dpaa2_timestamp_debug(&priv->tm_sync, "adjust absolute", ns);
 
 	return 0;
 }
 
-int dpaa2_timesync_read_tx_timestamp(struct rte_eth_dev *dev,
-						struct timespec *timestamp)
+static bool
+dpaa2_timesync_take_tx_timestamp(struct dpaa2_dev_tm_sync *tm_sync, uint64_t *ts)
+{
+	bool valid;
+
+	rte_spinlock_lock(&tm_sync->tx_timestamp_lock);
+	valid = rte_atomic_load_explicit(&tm_sync->tx_timestamp_valid,
+		rte_memory_order_relaxed);
+	if (valid) {
+		*ts = tm_sync->tx_timestamp;
+		rte_atomic_store_explicit(&tm_sync->tx_timestamp_valid, false,
+			rte_memory_order_relaxed);
+	}
+	rte_spinlock_unlock(&tm_sync->tx_timestamp_lock);
+
+	return valid;
+}
+
+int
+dpaa2_timesync_read_tx_timestamp(struct rte_eth_dev *dev,
+	struct timespec *timestamp)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	uint64_t ts;
+	int ret;
 
-	if (priv->next_txq_to_cnf) {
-		while (!priv->tx_timestamp)
-			dpaa2_dev_tx_conf(priv->next_txq_to_cnf, 1);
-	} else {
-		return -1;
+	if (!tm_sync->tx_tm_en)
+		return -EINVAL;
+
+	if (!dpaa2_timesync_take_tx_timestamp(tm_sync, &ts)) {
+		ret = dpaa2_dev_tx_timestamp_poll(dev);
+		if (ret && ret != -EAGAIN)
+			return ret;
+		if (!dpaa2_timesync_take_tx_timestamp(tm_sync, &ts))
+			return -EINVAL;
 	}
-	*timestamp = rte_ns_to_timespec(priv->tx_timestamp);
+
+	*timestamp = rte_ns_to_timespec(ts);
+	dpaa2_timestamp_debug(tm_sync, __func__, ts);
 
 	return 0;
 }
 
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_pmd_dpaa2_timesync_one_step_set, 27.03)
+int
+rte_pmd_dpaa2_timesync_one_step_set(uint16_t port_id, uint16_t offset, int udp)
+{
+	struct rte_eth_dev *dev;
+
+	if (!rte_eth_dev_is_valid_port(port_id))
+		return -ENODEV;
+
+	dev = &rte_eth_devices[port_id];
+	if (!rte_pmd_dpaa2_dev_is_dpaa2(port_id))
+		return -ENODEV;
+
+	return dpaa2_timesync_one_step_set(dev, offset, udp, true, false);
+}
+
 int dpaa2_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
-						struct timespec *timestamp,
-						uint32_t flags __rte_unused)
+	struct timespec *timestamp, uint32_t flags __rte_unused)
 {
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
-	*timestamp = rte_ns_to_timespec(priv->rx_timestamp);
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	uint64_t ts;
+
+	if (!tm_sync->rx_tm_en)
+		return -EINVAL;
+
+	rte_spinlock_lock(&tm_sync->rx_timestamp_lock);
+	if (!tm_sync->rx_timestamp_valid) {
+		rte_spinlock_unlock(&tm_sync->rx_timestamp_lock);
+		return -EINVAL;
+	}
+	ts = tm_sync->rx_timestamp;
+	tm_sync->rx_timestamp_valid = false;
+	rte_spinlock_unlock(&tm_sync->rx_timestamp_lock);
+
+	*timestamp = rte_ns_to_timespec(ts);
+	dpaa2_timestamp_debug(tm_sync, __func__, ts);
+
 	return 0;
 }
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 41053c2442..699c6f79b2 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -17,6 +17,7 @@
 #include <rte_memcpy.h>
 #include <rte_pause.h>
 #include <rte_cycles.h>
+#include <rte_io.h>
 #include <rte_string_fns.h>
 #include <dev_driver.h>
 
@@ -25,6 +26,7 @@
 #include <dpaa2_hw_pvt.h>
 #include <dpaa2_hw_dpio.h>
 #include <dpaa2_hw_mempool.h>
+#include <dpaax_ptp.h>
 
 #include "dpaa2_pmd_logs.h"
 #include "dpaa2_ethdev.h"
@@ -98,15 +100,6 @@ dpaa2_dev_rxtx_dpio(struct dpaa2_queue *rxq, bool ethrx)
 	return DPAA2_PER_LCORE_DPIO;
 }
 
-static void enable_tx_tstamp(struct qbman_fd *fd) __rte_unused;
-
-static inline rte_mbuf_timestamp_t *
-dpaa2_timestamp_dynfield(struct rte_mbuf *mbuf)
-{
-	return RTE_MBUF_DYNFIELD(mbuf,
-		dpaa2_timestamp_dynfield_offset, rte_mbuf_timestamp_t *);
-}
-
 #define DPAA2_MBUF_TO_CONTIG_FD(_mbuf, _fd, _bpid)  do { \
 	DPAA2_SET_FD_ADDR(_fd, DPAA2_MBUF_VADDR_TO_IOVA(_mbuf)); \
 	DPAA2_SET_FD_LEN(_fd, _mbuf->data_len); \
@@ -296,9 +289,7 @@ dpaa2_dev_rx_parse_detailed(const void *fd_frc, struct rte_mbuf *m,
 			packet_type |= RTE_PTYPE_L4_SCTP;
 		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_PTP) {
 			packet_type |= RTE_PTYPE_L4_UDP;
-#if defined(RTE_LIBRTE_IEEE1588)
 			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
-#endif
 		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_UDP_ESP_IKE) {
 			packet_type |= RTE_PTYPE_L4_UDP;
 		} else if (sum_l->l4.l4 == DPAA2_PSR_SUMMARY_GTPU) {
@@ -331,9 +322,7 @@ dpaa2_dev_rx_parse_detailed(const void *fd_frc, struct rte_mbuf *m,
 		} else if (sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_NONIP_PTP) {
 			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
 				RTE_PTYPE_L2_ETHER_TIMESYNC;
-#if defined(RTE_LIBRTE_IEEE1588)
 			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
-#endif
 		} else if (sum_l->non_ip.l2 == DPAA2_PSR_SUMMARY_MPLS) {
 			packet_type = (packet_type & ~RTE_PTYPE_L2_MASK) |
 				RTE_PTYPE_L2_ETHER_MPLS;
@@ -415,6 +404,30 @@ dpaa2_dev_rx_mbuf_flc_offload(struct rte_mbuf *m,
 	}
 }
 
+static __rte_always_inline void
+dpaa2_dev_rx_read_timestamp(struct dpaa2_dev_priv *priv,
+	struct rte_mbuf *m, const struct dpaa2_annot_hdr *annotation)
+{
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	rte_mbuf_timestamp_t *ts;
+
+	if (!tm_sync->rx_tm_en)
+		return;
+
+	ts = RTE_MBUF_DYNFIELD(m, tm_sync->rx_ts_offset, void *);
+	*ts = annotation->word2;
+	m->ol_flags |= tm_sync->rx_ts_flag;
+	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_PTP)) {
+		m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+		m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+		rte_spinlock_lock(&tm_sync->rx_timestamp_lock);
+		tm_sync->rx_timestamp = *ts;
+		tm_sync->rx_timestamp_valid = true;
+		rte_spinlock_unlock(&tm_sync->rx_timestamp_lock);
+	}
+	dpaa2_timestamp_debug(tm_sync, __func__, *ts);
+}
+
 static __rte_always_inline void __rte_hot
 dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
 	struct rte_mbuf *m, const struct qbman_fd *fd,
@@ -510,23 +523,11 @@ dpaa2_dev_rx_parse_new(const struct dpaa2_dev_priv *priv,
 		dpaa2_dev_rx_parse_checksum(m, annotation);
 	}
 
-#if defined(RTE_LIBRTE_IEEE1588)
 	if ((default_parsed ||
 		frc_u.u16 == DPAA2_PKT_TYPE_IPV4_EXT ||
 		frc_u.u16 == DPAA2_PKT_TYPE_IPV6_EXT) &&
 		BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_PTP))
 		m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
-#endif
-
-	if (dpaa2_enable_ts[m->port]) {
-		*dpaa2_timestamp_dynfield(m) = annotation->word2;
-		m->ol_flags |= dpaa2_timestamp_rx_dynflag;
-#if defined(RTE_LIBRTE_IEEE1588)
-		if (m->ol_flags & RTE_MBUF_F_RX_IEEE1588_PTP)
-			m->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
-#endif
-		DPAA2_PMD_DP_DEBUG("pkt timestamp: 0x%lx", annotation->word2);
-	}
 
 	DPAA2_PMD_DP_DEBUG("HW frc = 0x%x packet type = 0x%x ol_flags = 0x%" PRIx64,
 		frc_u.u16, m->packet_type, m->ol_flags);
@@ -542,13 +543,6 @@ dpaa2_dev_rx_parse_slow(struct rte_mbuf *mbuf,
 			"(4)=0x%" PRIx64 "\t",
 			annotation->word3, annotation->word4);
 
-#if defined(RTE_LIBRTE_IEEE1588)
-	if (BIT_ISSET_AT_POS(annotation->word1, DPAA2_ETH_FAS_PTP)) {
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
-		mbuf->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
-	}
-#endif
-
 	if (BIT_ISSET_AT_POS(annotation->word3, L2_VLAN_1_PRESENT |
 		L2_VLAN_N_PRESENT)) {
 		dpaa2_dev_rx_parse_vlan(mbuf, &pkt_type, annotation,
@@ -620,13 +614,6 @@ dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
 
 	dpaa2_dev_rx_parse_checksum(mbuf, annotation);
 
-	if (dpaa2_enable_ts[mbuf->port]) {
-		*dpaa2_timestamp_dynfield(mbuf) = annotation->word2;
-		mbuf->ol_flags |= dpaa2_timestamp_rx_dynflag;
-		DPAA2_PMD_DP_DEBUG("pkt timestamp: 0x%" PRIx64 "",
-				*dpaa2_timestamp_dynfield(mbuf));
-	}
-
 	/* Only ordinary Ethernet flags are handled by the fast path. */
 	if (unlikely(!(annotation->word3 & L2_ETH_MAC_PRESENT) ||
 		(annotation->word3 & DPAA2_ANNOT_WORD3_SLOW_PARSE_MASK)))
@@ -699,7 +686,7 @@ dpaa2_dev_rx_build_sg_chain(const struct qbman_fd *fd, uint8_t *v_addr, bool is_
 }
 
 static __rte_always_inline struct rte_mbuf *__rte_hot
-dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
+dpaa2_dev_fd_to_mbuf(struct dpaa2_dev_priv *priv,
 	const struct qbman_fd *fd)
 {
 	uint8_t *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
@@ -750,6 +737,7 @@ dpaa2_dev_fd_to_mbuf(const struct dpaa2_dev_priv *priv,
 		mbuf->packet_type = dpaa2_dev_rx_parse(priv, mbuf, hw_annot_addr);
 
 	dpaa2_dev_rx_mbuf_flc_offload(mbuf, fd, !!(priv->flags & DPAA2_RX_RSS_HASH_FLAG));
+	dpaa2_dev_rx_read_timestamp(priv, mbuf, hw_annot_addr);
 
 	/* The SG table buffer holds the annotation used above. */
 	if (unlikely(sg_table)) {
@@ -786,20 +774,14 @@ dpaa2_dev_rx_mbuf_slow_cb(struct dpaa2_queue *rxq, const struct qbman_fd *fd,
 
 	dpaa2_dev_rx_print_parser_result(priv, fd);
 	dpaa2_dev_rx_mbuf_cb(rxq, fd, out_fd, mbuf);
-#if defined(RTE_LIBRTE_IEEE1588)
-	if ((*mbuf)->ol_flags & RTE_MBUF_F_RX_IEEE1588_TMST)
-		priv->rx_timestamp = *dpaa2_timestamp_dynfield(*mbuf);
-#endif
 	dpaa2_dev_rx_print_mbuf_result(priv, *mbuf, rxq);
 }
 
 static __rte_always_inline bool
 dpaa2_dev_rx_needs_slow_cb(const struct dpaa2_dev_priv *priv)
 {
-#if defined(RTE_LIBRTE_IEEE1588)
-	if (dpaa2_enable_ts[priv->port_id])
+	if (priv->tm_sync.rx_tm_en)
 		return true;
-#endif
 	return !!(priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG);
 }
 
@@ -992,7 +974,7 @@ static void
 dpaa2_dev_err_rx_cb(struct dpaa2_queue *dpaa2_q, const struct qbman_fd *fd,
 	struct qbman_fd *out_fd __rte_unused, struct rte_mbuf **out_mbuf)
 {
-	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	void *v_addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	void *hw_annot_addr = (char *)v_addr + DPAA2_FD_PTA_SIZE;
 	struct dpaa2_fas *fas = hw_annot_addr;
@@ -1300,7 +1282,7 @@ dpaa2_dev_process_parallel_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct dpaa2_event_ctx *ev_ctx = ctx;
 	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
-	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	if (priv->svr_family != SVR_LX2160A)
@@ -1322,7 +1304,7 @@ dpaa2_dev_process_atomic_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct dpaa2_event_ctx *ev_ctx = ctx;
 	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
-	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 
 	if (priv->svr_family != SVR_LX2160A)
 		dpaa2_annotation_prefetch(fd);
@@ -1344,7 +1326,7 @@ dpaa2_dev_process_ordered_event(struct dpaa2_dpio_dev *dpio_dev,
 	const struct qbman_fd *fd = qbman_result_DQ_fd(dq);
 	struct dpaa2_event_ctx *ev_ctx = ctx;
 	struct dpaa2_queue *rxq = container_of(ev_ctx, struct dpaa2_queue, event_ctx);
-	const struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
+	struct dpaa2_dev_priv *priv = rxq->eth_data->dev_private;
 	struct qbman_swp *swp = dpio_dev->sw_portal;
 
 	if (priv->svr_family != SVR_LX2160A)
@@ -1395,25 +1377,35 @@ dpaa2_dev_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	return num_rx;
 }
 
-static int
-dpaa2_dev_tx_conf_free_sgt(const struct qbman_fd *fd,
+static __rte_always_inline struct rte_mbuf *
+dpaa2_dev_tx_conf_buf(const struct qbman_fd *fd,
 	struct rte_mbuf *mbuf, const struct dpaa2_dev_priv *priv)
 {
-	struct rte_mbuf *sg_mbuf;
 	void *addr;
 	size_t metadata_size;
 
 	if (DPAA2_FD_GET_FORMAT(fd) != qbman_fd_sg ||
 		DPAA2_GET_FD_ADDR(fd) == DPAA2_MBUF_VADDR_TO_IOVA(mbuf))
-		return 0;
+		return mbuf;
 	addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	if (!addr || !priv->tx_sg_pool) {
 		DPAA2_PMD_ERR("Missing Tx S/G table or its pool");
-		return -EINVAL;
+		return NULL;
 	}
 	metadata_size = sizeof(struct rte_mbuf) + rte_pktmbuf_priv_size(priv->tx_sg_pool);
-	sg_mbuf = DPAA2_INLINE_MBUF_FROM_BUF(addr, metadata_size);
-	rte_pktmbuf_free_seg(sg_mbuf);
+	return DPAA2_INLINE_MBUF_FROM_BUF(addr, metadata_size);
+}
+
+static int
+dpaa2_dev_tx_conf_free_sgt(const struct qbman_fd *fd,
+	struct rte_mbuf *mbuf, const struct dpaa2_dev_priv *priv)
+{
+	struct rte_mbuf *sg_mbuf = dpaa2_dev_tx_conf_buf(fd, mbuf, priv);
+
+	if (!sg_mbuf)
+		return -EINVAL;
+	if (sg_mbuf != mbuf)
+		rte_pktmbuf_free_seg(sg_mbuf);
 	return 0;
 }
 
@@ -1512,6 +1504,44 @@ dpaa2_dev_tx_conf_counted(const struct dpaa2_dev_priv *priv, const struct qbman_
 		 DPAA2_GET_FD_IVP(fd) && DPAA2_GET_FD_FLC(fd));
 }
 
+static int
+dpaa2_dev_tx_conf_timestamp(const struct qbman_fd *fd,
+	struct dpaa2_dev_priv *priv, struct rte_mbuf *mbuf)
+{
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	struct rte_mbuf *timestamp_mbuf = NULL;
+	const struct dpaa2_annot_hdr *annotation;
+	uint8_t *addr;
+
+	if (!tm_sync->tx_tm_en)
+		return 0;
+	if (mbuf) {
+		timestamp_mbuf = dpaa2_dev_tx_conf_buf(fd, mbuf, priv);
+		if (!timestamp_mbuf)
+			return -EINVAL;
+		if (!(timestamp_mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST))
+			return 0;
+	} else if (!(fd->simple.frc & DPAA2_FD_FRC_FASV)) {
+		return 0;
+	}
+	addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
+	if (!addr) {
+		DPAA2_PMD_ERR("Invalid Tx timestamp annotation address");
+		return -EINVAL;
+	}
+	annotation = (const void *)(addr + DPAA2_FD_PTA_SIZE);
+	rte_spinlock_lock(&tm_sync->tx_timestamp_lock);
+	tm_sync->tx_timestamp = annotation->word2;
+	rte_atomic_store_explicit(&tm_sync->tx_timestamp_valid, true,
+		rte_memory_order_relaxed);
+	rte_spinlock_unlock(&tm_sync->tx_timestamp_lock);
+	dpaa2_timestamp_debug(tm_sync, __func__, annotation->word2);
+	/* Peeking and reclaiming share a latch in the FD buffer's metadata. */
+	if (timestamp_mbuf)
+		timestamp_mbuf->ol_flags &= ~RTE_MBUF_F_TX_IEEE1588_TMST;
+	return 0;
+}
+
 static int
 dpaa2_dev_tx_conf_mbuf(const struct qbman_fd *fd, struct dpaa2_dev_priv *priv,
 	struct rte_mbuf **mbuf_out)
@@ -1527,20 +1557,9 @@ dpaa2_dev_tx_conf_mbuf(const struct qbman_fd *fd, struct dpaa2_dev_priv *priv,
 			return -EINVAL;
 		}
 	}
-#if defined(RTE_LIBRTE_IEEE1588)
-	if ((fd->simple.frc & DPAA2_FD_FRC_FASV) ||
-		(mbuf && (mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST))) {
-		uint8_t *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
-		struct dpaa2_annot_hdr *annotation;
-
-		if (!addr) {
-			DPAA2_PMD_ERR("Invalid Tx timestamp annotation address");
-			return -EINVAL;
-		}
-		annotation = (void *)(addr + DPAA2_FD_PTA_SIZE);
-		priv->tx_timestamp = annotation->word2;
-	}
-#endif
+	ret = dpaa2_dev_tx_conf_timestamp(fd, priv, mbuf);
+	if (ret)
+		return ret;
 	if (!mbuf)
 		return dpaa2_dev_free_tx_fd(fd, priv);
 	ret = dpaa2_dev_tx_conf_free_sgt(fd, mbuf, priv);
@@ -1550,8 +1569,18 @@ dpaa2_dev_tx_conf_mbuf(const struct qbman_fd *fd, struct dpaa2_dev_priv *priv,
 	return 0;
 }
 
-uint16_t
-dpaa2_dev_tx_conf(void *queue, int drain)
+static __rte_always_inline rte_spinlock_t *
+dpaa2_tx_conf_lock(struct dpaa2_queue *q)
+{
+	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
+	struct dpaa2_queue *base = priv->tx_conf_vq[0];
+
+	/* Confirmation queues are allocated consecutively in q_base. */
+	return &priv->tm_sync.tx_conf_lock[q - base];
+}
+
+static uint16_t
+dpaa2_dev_tx_conf_common(void *queue, int drain)
 {
 	struct dpaa2_queue *q = queue;
 	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
@@ -1595,27 +1624,61 @@ dpaa2_dev_tx_conf(void *queue, int drain)
 	return total;
 }
 
+uint16_t
+dpaa2_dev_tx_conf(void *queue, int drain)
+{
+	struct dpaa2_queue *q = queue;
+	struct dpaa2_queue *conf_q = q->tx_conf_queue ? q->tx_conf_queue : q;
+	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
+	uint16_t count;
+
+	if (!priv->tm_sync.tx_tm_en)
+		return dpaa2_dev_tx_conf_common(conf_q, drain);
+	if (!rte_spinlock_trylock(dpaa2_tx_conf_lock(conf_q)))
+		return 0;
+	count = dpaa2_dev_tx_conf_common(conf_q, drain);
+	rte_spinlock_unlock(dpaa2_tx_conf_lock(conf_q));
+	return count;
+}
+
 static bool
 dpaa2_tx_conf_drain_expired(uint64_t start)
 {
 	return rte_get_timer_cycles() - start >= rte_get_timer_hz();
 }
 
+static int
+dpaa2_tx_conf_drain_lock(struct dpaa2_queue *q, uint64_t start)
+{
+	while (!rte_spinlock_trylock(dpaa2_tx_conf_lock(q))) {
+		if (dpaa2_tx_conf_drain_expired(start))
+			return -ETIMEDOUT;
+		rte_pause();
+	}
+	return 0;
+}
+
 static int
 dpaa2_tx_conf_drain_storage(struct dpaa2_queue *q,
-	struct queue_storage_info_t *qs, uint64_t start)
+	struct queue_storage_info_t *qs, uint64_t start, uint64_t timeout, bool wait)
 {
 	struct dpaa2_dev_priv *priv = q->eth_data->dev_private;
 	struct qbman_result *dq = qs->active_dqs;
+	struct rte_mbuf *mbufs[DPAA2_MAX_PULL_SIZE];
 	struct rte_mbuf *mbuf;
 	uint32_t i, count;
+	uint16_t mbuf_count = 0, pending_count = 0;
 	int ret;
 
 	if (!dq)
 		return 0;
+	if (rte_get_timer_cycles() - start >= timeout)
+		return -ETIMEDOUT;
 	for (i = 0; i < qs->last_num_pkts; i++) {
 		while (!qbman_check_command_complete(&dq[i])) {
-			if (dpaa2_tx_conf_drain_expired(start))
+			if (!wait)
+				return -EAGAIN;
+			if (rte_get_timer_cycles() - start >= timeout)
 				return -ETIMEDOUT;
 			rte_pause();
 		}
@@ -1634,20 +1697,26 @@ dpaa2_tx_conf_drain_storage(struct dpaa2_queue *q,
 		if (ret) {
 			qs->active_dqs = &dq[i];
 			qs->last_num_pkts = count - i;
-			return ret;
+			goto out;
 		}
 		if (mbuf)
-			rte_pktmbuf_free(mbuf);
-		if (dpaa2_dev_tx_conf_counted(priv, qbman_result_DQ_fd(&dq[i]))) {
-			rte_atomic_fetch_sub_explicit(&priv->tx_conf_pending, 1,
-				rte_memory_order_relaxed);
-		}
+			mbufs[mbuf_count++] = mbuf;
+		if (dpaa2_dev_tx_conf_counted(priv, qbman_result_DQ_fd(&dq[i])))
+			pending_count++;
 		q->rx_pkts++;
 		(void)qbman_check_new_result(&dq[i]);
 	}
 	qs->active_dqs = NULL;
 	qs->active_dpio = NULL;
-	return 0;
+	ret = 0;
+out:
+	if (mbuf_count)
+		rte_pktmbuf_free_bulk(mbufs, mbuf_count);
+	if (pending_count) {
+		rte_atomic_fetch_sub_explicit(&priv->tx_conf_pending, pending_count,
+			rte_memory_order_relaxed);
+	}
+	return ret;
 }
 
 static int
@@ -1664,15 +1733,20 @@ dpaa2_tx_conf_drain_prefetched(struct dpaa2_dev_priv *priv, uint64_t start)
 		q = txq->tx_conf_queue;
 		if (q->fqid == DPAA2_INVALID_FQ_ID)
 			continue;
+		ret = dpaa2_tx_conf_drain_lock(q, start);
+		if (ret)
+			return ret;
 		for (lcore = 0; lcore < RTE_MAX_LCORE; lcore++) {
-			if (dpaa2_tx_conf_drain_expired(start))
-				return -ETIMEDOUT;
 			if (!q->q_storage[lcore])
 				continue;
-			ret = dpaa2_tx_conf_drain_storage(q, q->q_storage[lcore], start);
+			ret = dpaa2_tx_conf_drain_storage(q, q->q_storage[lcore], start,
+				rte_get_timer_hz(), true);
 			if (ret)
-				return ret;
+				break;
 		}
+		rte_spinlock_unlock(dpaa2_tx_conf_lock(q));
+		if (ret)
+			return ret;
 	}
 	return 0;
 }
@@ -1699,18 +1773,21 @@ dpaa2_tx_conf_drain_eqresp(struct dpaa2_dev_priv *priv, uint64_t start, bool *pe
 
 static int
 dpaa2_tx_conf_drain_pull(struct dpaa2_queue *q, struct dpaa2_dpio_dev *dpio,
-	uint64_t start)
+	struct queue_storage_info_t *qs, uint64_t start, uint64_t timeout, bool wait)
 {
-	struct queue_storage_info_t *qs = q->q_storage[0];
 	struct qbman_pull_desc pull;
 	struct qbman_result *rst;
 	int ret;
 
 	if (!qs)
 		return -EINVAL;
+	if (rte_get_timer_cycles() - start >= timeout)
+		return -ETIMEDOUT;
 	rst = get_swp_active_dqs(dpio);
 	while (rst && !qbman_check_command_complete(rst)) {
-		if (dpaa2_tx_conf_drain_expired(start))
+		if (!wait)
+			return -EAGAIN;
+		if (rte_get_timer_cycles() - start >= timeout)
 			return -ETIMEDOUT;
 		rte_pause();
 	}
@@ -1723,14 +1800,16 @@ dpaa2_tx_conf_drain_pull(struct dpaa2_queue *q, struct dpaa2_dpio_dev *dpio,
 	while ((ret = qbman_swp_pull(dpio->sw_portal, &pull))) {
 		if (ret != -EBUSY)
 			return ret;
-		if (dpaa2_tx_conf_drain_expired(start))
+		if (!wait)
+			return -EAGAIN;
+		if (rte_get_timer_cycles() - start >= timeout)
 			return -ETIMEDOUT;
 		rte_pause();
 	}
 	qs->active_dqs = rst;
 	qs->active_dpio = dpio;
 	set_swp_active_dqs(dpio, rst);
-	return dpaa2_tx_conf_drain_storage(q, qs, start);
+	return dpaa2_tx_conf_drain_storage(q, qs, start, timeout, wait);
 }
 
 int
@@ -1775,7 +1854,13 @@ dpaa2_dev_tx_conf_drain(struct rte_eth_dev *dev)
 				if (!txq || !txq->tx_conf_queue ||
 					txq->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)
 					continue;
-				ret = dpaa2_tx_conf_drain_pull(txq->tx_conf_queue, dpio, start);
+				ret = dpaa2_tx_conf_drain_lock(txq->tx_conf_queue, start);
+				if (ret)
+					goto error;
+				ret = dpaa2_tx_conf_drain_pull(txq->tx_conf_queue, dpio,
+					txq->tx_conf_queue->q_storage[0], start,
+					rte_get_timer_hz(), true);
+				rte_spinlock_unlock(dpaa2_tx_conf_lock(txq->tx_conf_queue));
 				if (ret)
 					goto error;
 			}
@@ -1787,6 +1872,144 @@ dpaa2_dev_tx_conf_drain(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static int
+dpaa2_tx_timestamp_prefetched(struct dpaa2_queue *q,
+	struct dpaa2_dev_priv *priv, uint64_t start, uint64_t timeout)
+{
+	struct queue_storage_info_t *qs;
+	struct qbman_result result;
+	const struct qbman_fd *fd;
+	struct rte_mbuf *mbuf, *timestamp_mbuf;
+	uint32_t lcore, i;
+
+	for (lcore = 0; lcore < RTE_MAX_LCORE; lcore++) {
+		if (rte_get_timer_cycles() - start >= timeout)
+			return -ETIMEDOUT;
+		qs = q->q_storage[lcore];
+		if (!qs || !qs->active_dqs)
+			continue;
+		for (i = 0; i < qs->last_num_pkts; i++) {
+			if (rte_get_timer_cycles() - start >= timeout)
+				return -ETIMEDOUT;
+			memcpy(&result, &qs->active_dqs[i], sizeof(result));
+			if (!qbman_check_new_result(&result))
+				break;
+			rte_io_rmb();
+			if (qbman_result_DQ_flags(&qs->active_dqs[i]) & QBMAN_DQ_STAT_VALIDFRAME) {
+				fd = qbman_result_DQ_fd(&qs->active_dqs[i]);
+				if (DPAA2_GET_FD_IVP(fd) && DPAA2_GET_FD_FLC(fd)) {
+					mbuf = (void *)(uintptr_t)DPAA2_GET_FD_FLC(fd);
+					timestamp_mbuf = dpaa2_dev_tx_conf_buf(fd, mbuf, priv);
+					if (!timestamp_mbuf)
+						return -EINVAL;
+					if (timestamp_mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST)
+						return dpaa2_dev_tx_conf_timestamp(fd, priv, mbuf);
+				}
+			}
+			if (qbman_result_DQ_is_pull_complete(&qs->active_dqs[i]))
+				break;
+		}
+	}
+	return 0;
+}
+
+int
+dpaa2_dev_tx_timestamp_poll(struct rte_eth_dev *dev)
+{
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+	struct dpaa2_queue *txq, *q;
+	struct queue_storage_info_t *qs;
+	struct dpaa2_dpio_dev *dpio;
+	uint64_t start, timeout = RTE_MAX(rte_get_timer_hz() / 10000, UINT64_C(1));
+	uint32_t lcore = rte_lcore_id();
+	int ret;
+
+	if (lcore >= RTE_MAX_LCORE) {
+		DPAA2_PMD_ERR("Tx timestamp polling requires a registered lcore");
+		return -ENOTSUP;
+	}
+	txq = rte_atomic_load_explicit(&priv->tm_sync.txq, rte_memory_order_acquire);
+	if (!txq)
+		return -EAGAIN;
+	q = txq->tx_conf_queue;
+	if (!q || !q->q_storage[lcore]) {
+		DPAA2_PMD_ERR("Tx timestamp confirmation queue is not configured");
+		return -EINVAL;
+	}
+	if (!rte_spinlock_trylock(dpaa2_tx_conf_lock(q)))
+		return -EAGAIN;
+
+	start = rte_get_timer_cycles();
+	qs = q->q_storage[lcore];
+	ret = dpaa2_tx_timestamp_prefetched(q, priv, start, timeout);
+	if (rte_atomic_load_explicit(&priv->tm_sync.tx_timestamp_valid,
+		rte_memory_order_relaxed)) {
+		ret = 0;
+		goto out;
+	}
+	if (ret)
+		goto out;
+	if (!DPAA2_PER_LCORE_ETHRX_DPIO) {
+		rte_spinlock_unlock(dpaa2_tx_conf_lock(q));
+		ret = dpaa2_affine_qbman_ethrx_swp();
+		if (ret) {
+			DPAA2_PMD_ERR("Failed to allocate Tx timestamp polling portal: %d", ret);
+			return ret;
+		}
+		return -EAGAIN;
+	}
+	dpio = DPAA2_PER_LCORE_ETHRX_DPIO;
+	ret = dpaa2_tx_conf_drain_storage(q, qs, start, timeout, false);
+	if (!ret && !rte_atomic_load_explicit(&priv->tm_sync.tx_timestamp_valid,
+		rte_memory_order_relaxed))
+		ret = dpaa2_tx_conf_drain_pull(q, dpio, qs, start, timeout, false);
+out:
+	rte_spinlock_unlock(dpaa2_tx_conf_lock(q));
+	return ret == -ETIMEDOUT ? -EAGAIN : ret;
+}
+
+static __rte_always_inline void
+dpaa2_tx_timestamp_queue(struct dpaa2_queue *txq, const bool *tstamp, uint32_t count)
+{
+	struct dpaa2_dev_priv *priv = txq->eth_data->dev_private;
+	uint32_t i;
+
+	for (i = 0; i < count; i++) {
+		if (tstamp[i]) {
+			rte_atomic_store_explicit(&priv->tm_sync.txq, txq,
+				rte_memory_order_release);
+			break;
+		}
+	}
+}
+
+static void
+dpaa2_dev_tx_ptp_one_step_warn(struct dpaa2_dev_priv *priv, struct rte_mbuf *mbuf)
+{
+	struct dpaa2_dev_tm_sync *tm_sync = &priv->tm_sync;
+	uint16_t ts_offset, cfg_offset;
+	bool is_udp, cfg_udp;
+
+	if (!dpaax_timesync_ptp_parse(mbuf, NULL, &ts_offset, &is_udp))
+		return;
+	cfg_offset = rte_atomic_load_explicit(&tm_sync->tx_tm_offset,
+		rte_memory_order_acquire);
+	cfg_udp = rte_atomic_load_explicit(&tm_sync->tx_tm_udp,
+		rte_memory_order_acquire);
+	if (ts_offset == cfg_offset && is_udp == cfg_udp)
+		return;
+	rte_spinlock_lock(&tm_sync->tx_timestamp_lock);
+	if (tm_sync->tx_tm_mismatch_warned) {
+		rte_spinlock_unlock(&tm_sync->tx_timestamp_lock);
+		return;
+	}
+	tm_sync->tx_tm_mismatch_warned = true;
+	rte_spinlock_unlock(&tm_sync->tx_timestamp_lock);
+	DPAA2_PMD_WARN("dpni.%d PTP one-step packet format mismatch", priv->hw_id);
+	DPAA2_PMD_WARN("Packet ts offset=%d, UDP=%d, Configure ts offset=%d UDP=%d",
+		ts_offset, is_udp, cfg_offset, cfg_udp);
+}
+
 static __rte_always_inline void
 dpaa2_dev_tx_conf_account(struct dpaa2_dev_priv *priv, const struct qbman_fd *fds,
 	uint32_t count)
@@ -1803,12 +2026,6 @@ dpaa2_dev_tx_conf_account(struct dpaa2_dev_priv *priv, const struct qbman_fd *fd
 	}
 }
 
-static __rte_always_inline bool
-dpaa2_tx_timestamp_conf_supported(const struct dpaa2_dev_priv *priv)
-{
-	return priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
-}
-
 static __rte_always_inline bool
 dpaa2_tx_dynamic_need_conf(const struct dpaa2_dev_priv *priv, const struct rte_mbuf *m)
 {
@@ -1826,7 +2043,7 @@ dpaa2_tx_dynamic_need_conf(const struct dpaa2_dev_priv *priv, const struct rte_m
 }
 
 static __rte_always_inline int
-dpaa2_tx_config_dynamic_conf(struct qbman_fd *fd, struct dpaa2_queue *txq)
+dpaa2_tx_config_dynamic_conf(struct qbman_fd *fd, struct dpaa2_queue *txq, bool tstamp)
 {
 	uint8_t *addr = DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd));
 	struct dpaa2_faead *faead;
@@ -1840,6 +2057,12 @@ dpaa2_tx_config_dynamic_conf(struct qbman_fd *fd, struct dpaa2_queue *txq)
 	DPAA2_SET_FD_FRC(fd, DPAA2_GET_FD_FRC(fd) | DPAA2_FD_FRC_FAEADV);
 	faead->fqid = txq->tx_conf_queue->fqid;
 	faead->ctrl = DPAA2_TX_CONFIRM_ENABLE;
+	if (tstamp) {
+		DPAA2_SET_FD_FRC(fd, DPAA2_GET_FD_FRC(fd) | DPAA2_FD_FRC_FASV);
+		fd->simple.ctrl |= DPAA2_FD_CTRL_ASAL;
+		faead->ctrl |= DPAA2_ANNOT_FAEAD_A2V |
+			DPAA2_ANNOT_FAEAD_UPDV | DPAA2_ANNOT_FAEAD_UPD;
+	}
 	return 0;
 }
 
@@ -1975,13 +2198,13 @@ dpaa2_dev_tx_finish_batch(const struct dpaa2_tx_packet *packets,
 static int __rte_noinline __rte_hot
 dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
 	struct qbman_fd *fd, struct dpaa2_queue *txq,
-	struct dpaa2_tx_pending *pending, struct dpaa2_tx_packet *packet)
+	struct dpaa2_tx_pending *pending, struct dpaa2_tx_packet *packet, bool tstamp)
 {
 	struct dpaa2_dev_priv *priv = txq->eth_data->dev_private;
 	struct rte_mbuf *seg, *sg_mbuf, *data_seg;
 	struct qbman_sge *sgt, *sge;
 	bool dynamic = dpaa2_tx_dynamic_need_conf(priv, mbuf);
-	bool confirm = dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
+	bool confirm = tstamp || dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
 	uint16_t i, offset = 0, nb_segs = mbuf->nb_segs;
 	uint32_t sg_size = (uint32_t)nb_segs * sizeof(*sgt);
 	int ret;
@@ -2000,9 +2223,6 @@ dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
 		DPAA2_PMD_ERR("Tx segment chain exceeds nb_segs");
 		return -EINVAL;
 	}
-#ifdef RTE_LIBRTE_IEEE1588
-	offset = 0x64;
-#endif
 	if (confirm)
 		offset = RTE_MAX(offset, DPAA2_DYN_TX_FD_MIN_HEADROOM);
 	if ((confirm || mbuf->pool->ops_index == priv->mem_ops_index) &&
@@ -2025,6 +2245,8 @@ dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
 		return -ENOSPC;
 	}
 	sgt = (void *)((char *)sg_mbuf->buf_addr + offset);
+	if (tstamp)
+		sg_mbuf->ol_flags |= RTE_MBUF_F_TX_IEEE1588_TMST;
 	DPAA2_SET_FD_ADDR(fd, DPAA2_MBUF_VADDR_TO_IOVA(sg_mbuf));
 	DPAA2_SET_FD_LEN(fd, mbuf->pkt_len);
 	DPAA2_SET_ONLY_FD_BPID(fd, confirm ? MAX_BPID : mempool_to_bpid(sg_mbuf->pool));
@@ -2063,8 +2285,8 @@ dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
 			DPAA2_SG_SET_FORMAT(sge, qbman_fd_list);
 	}
 	DPAA2_SG_SET_FINAL(&sgt[nb_segs - 1], true);
-	if (dynamic)
-		return dpaa2_tx_config_dynamic_conf(fd, txq);
+	if (dynamic || tstamp)
+		return dpaa2_tx_config_dynamic_conf(fd, txq, tstamp);
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
 	if (!confirm) {
 		packet->cookie_sgt = sgt;
@@ -2079,16 +2301,17 @@ dpaa2_dev_tx_mbuf_to_sg_fd(struct rte_mempool *hw_mp, struct rte_mbuf *mbuf,
 
 static __rte_always_inline int
 dpaa2_dev_tx_build_packet(struct dpaa2_queue *txq, struct rte_mbuf *mbuf,
-	struct qbman_fd *fd, struct dpaa2_tx_pending *pending, struct dpaa2_tx_packet *packet)
+	struct qbman_fd *fd, struct dpaa2_tx_pending *pending,
+	struct dpaa2_tx_packet *packet, bool tstamp)
 {
 	struct dpaa2_dev_priv *priv = txq->eth_data->dev_private;
 	struct rte_mempool *hw_mp = dpaa2_dev_tx_copy_pool(txq->eth_data);
 	struct rte_mbuf *m = mbuf;
 	bool dynamic = dpaa2_tx_dynamic_need_conf(priv, mbuf);
-	bool confirm = dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
+	bool confirm = tstamp || dynamic || priv->tx_conf_type == DPAA2_TX_ABSOLUTE_CONF;
 	int ret;
 
-	if (priv->tx_conf_type != DPAA2_TX_NO_CONF &&
+	if (confirm &&
 		(!txq->tx_conf_queue || txq->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)) {
 		DPAA2_PMD_ERR("Missing configured Tx confirmation queue");
 		return -EINVAL;
@@ -2096,7 +2319,7 @@ dpaa2_dev_tx_build_packet(struct dpaa2_queue *txq, struct rte_mbuf *mbuf,
 	if (mbuf->nb_segs != 1 || (confirm &&
 		(!dpaa2_dev_tx_headroom_private(mbuf) ||
 		 mbuf->data_off < DPAA2_DYN_TX_FD_MIN_HEADROOM))) {
-		ret = dpaa2_dev_tx_mbuf_to_sg_fd(hw_mp, mbuf, fd, txq, pending, packet);
+		ret = dpaa2_dev_tx_mbuf_to_sg_fd(hw_mp, mbuf, fd, txq, pending, packet, tstamp);
 		packet->last = pending->count;
 		return ret;
 	}
@@ -2106,7 +2329,7 @@ dpaa2_dev_tx_build_packet(struct dpaa2_queue *txq, struct rte_mbuf *mbuf,
 	}
 	if (confirm) {
 		DPAA2_MBUF_TO_CONF_CONTIG_FD(mbuf, fd);
-		return dynamic ? dpaa2_tx_config_dynamic_conf(fd, txq) : 0;
+		return dynamic || tstamp ? dpaa2_tx_config_dynamic_conf(fd, txq, tstamp) : 0;
 	}
 	if (!RTE_MBUF_DIRECT(mbuf) || mbuf->pool->ops_index != priv->mem_ops_index ||
 		rte_mbuf_refcnt_read(mbuf) > 1) {
@@ -2124,33 +2347,6 @@ dpaa2_dev_tx_build_packet(struct dpaa2_queue *txq, struct rte_mbuf *mbuf,
 	return 0;
 }
 
-/* Configure the egress frame annotation for timestamp update */
-static void enable_tx_tstamp(struct qbman_fd *fd)
-{
-	struct dpaa2_faead *fd_faead;
-	uint32_t ctrl = 0;
-
-	fd_faead = (struct dpaa2_faead *)((size_t)
-			DPAA2_IOVA_TO_VADDR(DPAA2_GET_FD_ADDR(fd)) +
-			DPAA2_TX_FD_FAEAD_OFFSET);
-	/* Preserve control bits only when the existing FAEAD is valid. */
-	if (fd->simple.frc & DPAA2_FD_FRC_FAEADV)
-		ctrl = fd_faead->ctrl;
-
-	/* Set frame annotation status field as valid */
-	(fd)->simple.frc |= DPAA2_FD_FRC_FASV;
-
-	/* Set frame annotation egress action descriptor as valid */
-	(fd)->simple.frc |= DPAA2_FD_FRC_FAEADV;
-
-	/* Set Annotation Length as 128B */
-	(fd)->simple.ctrl |= DPAA2_FD_CTRL_ASAL;
-
-	/* enable update of confirmation frame annotation */
-	fd_faead->ctrl = ctrl | DPAA2_ANNOT_FAEAD_A2V | DPAA2_ANNOT_FAEAD_UPDV |
-				DPAA2_ANNOT_FAEAD_UPD;
-}
-
 struct rte_mbuf *
 dpaa2_dev_eqresp_cb(const struct qbman_fd *fd, void *queue)
 {
@@ -2199,9 +2395,7 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 	struct dpaa2_seq_t saved[MAX_TX_RING_SLOTS];
 	uint32_t dca_flags[MAX_TX_RING_SLOTS];
 	uint16_t response_slot[MAX_TX_RING_SLOTS];
-#ifdef RTE_LIBRTE_IEEE1588
-	struct dpaa2_queue *timestamp_queue[MAX_TX_RING_SLOTS];
-#endif
+	bool tstamp[MAX_TX_RING_SLOTS];
 
 	if (!nb_pkts)
 		return 0;
@@ -2236,35 +2430,22 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 		if (dpaa2_set_enqueue_desc(dpaa2_q[loop], *dpaa2_seqn(bufs[loop]), &eqdesc[loop],
 			dca_flags[loop], &response_slot[loop]))
 			goto send_frames;
-#ifdef RTE_LIBRTE_IEEE1588
 		priv = dpaa2_q[loop]->eth_data->dev_private;
-		timestamp_queue[loop] = NULL;
-		if (bufs[loop]->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST) {
-			if (!dpaa2_tx_timestamp_conf_supported(priv)) {
-				DPAA2_PMD_ERR("Tx timestamp requires absolute Tx confirm");
-				goto send_frames;
-			}
-			if (!dpaa2_q[loop]->tx_conf_queue) {
-				DPAA2_PMD_ERR("No Tx confirmation queue for timestamp");
-				goto send_frames;
-			}
-			timestamp_queue[loop] = dpaa2_q[loop]->tx_conf_queue;
-		}
-#endif
+		tstamp[loop] = priv->tm_sync.tx_tm_en &&
+			(bufs[loop]->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST);
+		if (tstamp[loop])
+			dpaa2_dev_tx_ptp_one_step_warn(priv, bufs[loop]);
 		packets[loop] = (struct dpaa2_tx_packet) {
 			.first = pending.count,
 			.last = pending.count,
 			.index = loop,
 		};
 		ret = dpaa2_dev_tx_build_packet(dpaa2_q[loop], bufs[loop],
-			&fd_arr[loop], &pending, &packets[loop]);
+			&fd_arr[loop], &pending, &packets[loop], tstamp[loop]);
 		if (ret) {
 			dpaa2_dev_tx_finish_packet(&packets[loop], &pending, false);
 			goto send_frames;
 		}
-#ifdef RTE_LIBRTE_IEEE1588
-		enable_tx_tstamp(&fd_arr[loop]);
-#endif
 	}
 
 send_frames:
@@ -2283,12 +2464,9 @@ dpaa2_dev_tx_multi_txq_ordered(void **queue,
 			for (finish = loop; finish < loop + (uint32_t)ret; finish++) {
 				priv = dpaa2_q[finish]->eth_data->dev_private;
 				dpaa2_dev_tx_conf_account(priv, &fd_arr[finish], 1);
-#ifdef RTE_LIBRTE_IEEE1588
-				if (timestamp_queue[finish]) {
-					priv->next_txq_to_cnf = timestamp_queue[finish];
-					priv->tx_timestamp = 0;
-				}
-#endif
+				if (!tstamp[finish])
+					continue;
+				dpaa2_tx_timestamp_queue(dpaa2_q[finish], &tstamp[finish], 1);
 			}
 			loop += ret;
 			retry_count = 0;
@@ -2376,11 +2554,9 @@ dpaa2_dev_tx_enqueue_range(struct qbman_swp *swp,
 	return sent;
 }
 
-/*
- * Callback to handle sending packets through WRIOP based interface
- */
-uint16_t
-dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
+static __rte_always_inline uint16_t
+dpaa2_dev_tx_common(struct dpaa2_queue *dpaa2_q, struct rte_mbuf **bufs,
+	uint16_t nb_pkts, bool conf_enabled)
 {
 	uint32_t loop, retry_count, sent;
 	int32_t ret;
@@ -2388,18 +2564,15 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	struct dpaa2_tx_packet packets[MAX_TX_RING_SLOTS];
 	struct dpaa2_tx_pending pending;
 	struct qbman_eq_desc eqdesc;
-	struct dpaa2_queue *dpaa2_q = queue;
 	struct dpaa2_dpio_dev *dpio;
 	struct qbman_swp *swp;
 	struct rte_mbuf *mbuf;
 	uint16_t num_tx = 0, packet_count, frames_to_send;
 	struct rte_eth_dev_data *eth_data = dpaa2_q->eth_data;
 	struct dpaa2_dev_priv *priv = eth_data->dev_private;
-	bool ordered, quit_sending, native_pool;
-#ifdef RTE_LIBRTE_IEEE1588
+	enum dpaa2_tx_conf_type conf = conf_enabled ? priv->tx_conf_type : DPAA2_TX_NO_CONF;
+	bool ordered, quit_sending, native_pool, ptp_requested;
 	bool timestamp_requested[MAX_TX_RING_SLOTS];
-	uint32_t i;
-#endif
 
 	if (!nb_pkts)
 		return 0;
@@ -2409,13 +2582,13 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		return 0;
 	}
 	swp = dpio->sw_portal;
-	if (priv->tx_conf_type != DPAA2_TX_NO_CONF &&
+	if (conf_enabled &&
 		(!dpaa2_q->tx_conf_queue ||
-		dpaa2_q->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)) {
+		 dpaa2_q->tx_conf_queue->fqid == DPAA2_INVALID_FQ_ID)) {
 		DPAA2_PMD_ERR("Missing configured Tx confirmation queue");
 		return 0;
 	}
-	if (dpaa2_q->tx_conf_queue)
+	if (conf_enabled)
 		dpaa2_dev_tx_conf(dpaa2_q->tx_conf_queue, 0);
 	qbman_eq_desc_clear(&eqdesc);
 	qbman_eq_desc_set_no_orp(&eqdesc, DPAA2_EQ_RESP_ERR_FQ);
@@ -2432,6 +2605,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		packet_count = 0;
 		ordered = false;
 		quit_sending = false;
+		ptp_requested = false;
 		for (loop = 0; loop < frames_to_send; loop++) {
 			mbuf = bufs[loop];
 			if (unlikely(!mbuf->pool)) {
@@ -2446,23 +2620,22 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			}
 			if (pending.count && mbuf->nb_segs > DPAA2_MAX_SGS - pending.count)
 				break;
-#ifdef RTE_LIBRTE_IEEE1588
-			timestamp_requested[loop] =
-				!!(mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST);
-			if (timestamp_requested[loop] && !dpaa2_tx_timestamp_conf_supported(priv)) {
-				DPAA2_PMD_ERR("Tx timestamp requires absolute Tx confirm");
-				quit_sending = true;
-				break;
+			if (conf_enabled) {
+				timestamp_requested[loop] = priv->tm_sync.tx_tm_en &&
+					(mbuf->ol_flags & RTE_MBUF_F_TX_IEEE1588_TMST);
+				if (timestamp_requested[loop]) {
+					dpaa2_dev_tx_ptp_one_step_warn(priv, mbuf);
+					ptp_requested = true;
+				}
 			}
-#endif
 			ret = -EAGAIN;
-			if (likely(RTE_MBUF_DIRECT(mbuf) && mbuf->nb_segs == 1 &&
-				rte_mbuf_refcnt_read(mbuf) == 1 &&
-				mbuf->data_off <= DPAA2_SG_OFFSET_MASK)) {
+			if ((!conf_enabled || !timestamp_requested[loop]) &&
+				likely(RTE_MBUF_DIRECT(mbuf) && mbuf->nb_segs == 1 &&
+				       rte_mbuf_refcnt_read(mbuf) == 1 &&
+				       mbuf->data_off <= DPAA2_SG_OFFSET_MASK)) {
 				native_pool = mbuf->pool->ops_index == priv->mem_ops_index;
-				if (likely(priv->tx_conf_type == DPAA2_TX_NO_CONF) ||
-					(priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF &&
-					 native_pool)) {
+				if (likely(conf == DPAA2_TX_NO_CONF) ||
+					(conf == DPAA2_TX_DYNAMIC_CONF && native_pool)) {
 					if (native_pool) {
 						DPAA2_MBUF_TO_CONTIG_FD(mbuf, &fd_arr[loop],
 							mempool_to_bpid(mbuf->pool));
@@ -2471,10 +2644,9 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				} else if (mbuf->data_off >= DPAA2_DYN_TX_FD_MIN_HEADROOM) {
 					DPAA2_MBUF_TO_CONF_CONTIG_FD(mbuf, &fd_arr[loop]);
 					ret = 0;
-					if (priv->tx_conf_type == DPAA2_TX_DYNAMIC_CONF) {
+					if (conf == DPAA2_TX_DYNAMIC_CONF)
 						ret = dpaa2_tx_config_dynamic_conf(&fd_arr[loop],
-							dpaa2_q);
-					}
+							dpaa2_q, false);
 				}
 			}
 #ifdef RTE_LIBRTE_MEMPOOL_DEBUG
@@ -2495,7 +2667,8 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 					.index = loop,
 				};
 				ret = dpaa2_dev_tx_build_packet(dpaa2_q, mbuf,
-					&fd_arr[loop], &pending, &packets[packet_count]);
+					&fd_arr[loop], &pending, &packets[packet_count],
+					conf_enabled && timestamp_requested[loop]);
 				if (ret) {
 					dpaa2_dev_tx_finish_packet(&packets[packet_count],
 						&pending, false);
@@ -2507,21 +2680,12 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 				quit_sending = true;
 				break;
 			}
-#ifdef RTE_LIBRTE_IEEE1588
-			enable_tx_tstamp(&fd_arr[loop]);
-#endif
 		}
 
 		sent = dpaa2_dev_tx_enqueue_range(swp, &eqdesc, fd_arr, loop);
 		dpaa2_dev_tx_conf_account(priv, fd_arr, sent);
-#ifdef RTE_LIBRTE_IEEE1588
-		for (i = 0; i < sent; i++) {
-			if (timestamp_requested[i]) {
-				priv->next_txq_to_cnf = dpaa2_q->tx_conf_queue;
-				priv->tx_timestamp = 0;
-			}
-		}
-#endif
+		if (conf_enabled && ptp_requested)
+			dpaa2_tx_timestamp_queue(dpaa2_q, timestamp_requested, sent);
 		dpaa2_dev_tx_finish_batch(packets, &pending, packet_count, sent);
 		num_tx += sent;
 		bufs += sent;
@@ -2530,7 +2694,7 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			break;
 		if (ordered) {
 			dpaa2_q->tx_pkts += num_tx;
-			return num_tx + dpaa2_dev_tx_ordered(queue, bufs, nb_pkts);
+			return num_tx + dpaa2_dev_tx_ordered(dpaa2_q, bufs, nb_pkts);
 		}
 	}
 skip_tx:
@@ -2538,6 +2702,16 @@ dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 	return num_tx;
 }
 
+uint16_t
+dpaa2_dev_tx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
+{
+	struct dpaa2_queue *txq = queue;
+
+	if (txq->tx_conf_queue)
+		return dpaa2_dev_tx_common(txq, bufs, nb_pkts, true);
+	return dpaa2_dev_tx_common(txq, bufs, nb_pkts, false);
+}
+
 /* This function loopbacks all the received packets.*/
 uint16_t
 dpaa2_dev_loopback_rx(void *queue,
diff --git a/drivers/net/dpaa2/rte_pmd_dpaa2.h b/drivers/net/dpaa2/rte_pmd_dpaa2.h
index d33e3ba691..7e3f13bd5f 100644
--- a/drivers/net/dpaa2/rte_pmd_dpaa2.h
+++ b/drivers/net/dpaa2/rte_pmd_dpaa2.h
@@ -256,13 +256,24 @@ __rte_experimental
 const char *
 rte_pmd_dpaa2_ep_name(uint32_t eth_id);
 
-#if defined(RTE_LIBRTE_IEEE1588)
+/**
+ * Configure DPAA2 one-step TX timestamp parsing parameters.
+ *
+ * When timesync is disabled, this only updates the parameters used by the
+ * next rte_eth_timesync_enable() call. When timesync is enabled, the new
+ * parameters are applied immediately.
+ *
+ * @param port_id
+ *   The port identifier of the Ethernet device.
+ * @param offset
+ *   Offset of the PTP correction field from the frame start.
+ * @param udp
+ *   Nonzero for UDP-encapsulated PTP, zero for Ethernet PTP.
+ * @return
+ *   0 on success, negative error code on failure.
+ */
 __rte_experimental
 int
-rte_pmd_dpaa2_set_one_step_ts(uint16_t port_id, uint16_t offset, uint8_t ch_update);
+rte_pmd_dpaa2_timesync_one_step_set(uint16_t port_id, uint16_t offset, int udp);
 
-__rte_experimental
-int
-rte_pmd_dpaa2_get_one_step_ts(uint16_t port_id, bool mc_query);
-#endif
 #endif /* _RTE_PMD_DPAA2_H */
-- 
2.43.0


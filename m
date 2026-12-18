Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8495D606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HnfR8dcO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DAE1F40B4B;
	Fri, 18 Dec 2026 14:56:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id E45B34063E
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602185; x=1829138185;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Y/6S3YrIFLp6wp4mKu2lk/hLSUhSAHvzPomD+SyZdZ4=;
 b=HnfR8dcOKi+/MjY+i20IWCGinw9HnWb1gFlr0FvWB4kbiUqQI3PEmwOD
 hc+ReDaikXd4pXoqonBv/z+CpQVFGj3gbq6T7lqnT2RPZw8aiAawEnlE9
 2DDRKVLyh6rHeS10Jm1AH4ocqy7o5zPRVvGd5M+gaiTUqJJwftNAOAHnC
 TLA4s/27S0Fk+S76ouKHI6Nbc5WvjAbW4MFcYGTaTbYmlXnkm8WYEyO1L
 iUopHeAMdLIFQ8k+lwVQLhMH6rFZMt+/7KJWVoSPX8pZKlelxeVyYYfSx
 M9VR0o1rs40VgPdlvJD82vniEUf+vy9bTllecseVbHVL16lpWprvOD6DG Q==;
X-CSE-ConnectionGUID: qISOyGNtSbCTw0QL+yMtJQ==
X-CSE-MsgGUID: jkP5j5y/SNWbjjf0kBhfzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521238"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521238"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:16 -0800
X-CSE-ConnectionGUID: Xr1LY8wETieqioL7tzyivg==
X-CSE-MsgGUID: 9krZ4/PUSYmbfyUOGegGxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926685"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:15 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 7/9] net/iavf: reimplement hash parser
Date: Fri, 18 Dec 2026 13:56:00 +0000
Message-ID: <ce18794bde0aebc853115c56da72bda65183b831.1797602094.git.anatoly.burakov@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1797602093.git.anatoly.burakov@intel.com>
References: 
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move RSS flow parsing to the common flow graph. The parser combines
the header sequence with the RSS action types to select hash fields.

The PF may replace an installed profile when another rule uses the
same or overlapping headers. Use the parsed headers to detect those
conflicts before installation.

RAW patterns differ on both counts: the byte mask selects the hash
fields, and the profile is opaque to the VF, so conflicts cannot be
detected. Handle them in a separate engine that ignores the action
types and allows only one RAW rule at a time, sharing action parsing
and installation with the protocol engine.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf.h              |    1 -
 drivers/net/intel/iavf/iavf_flow_hash.c    | 2654 ++++++++++++++++++++
 drivers/net/intel/iavf/iavf_generic_flow.c |   22 +-
 drivers/net/intel/iavf/iavf_generic_flow.h |    6 +-
 drivers/net/intel/iavf/iavf_hash.c         | 1510 +----------
 drivers/net/intel/iavf/meson.build         |    1 +
 6 files changed, 2667 insertions(+), 1527 deletions(-)
 create mode 100644 drivers/net/intel/iavf/iavf_flow_hash.c

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 88d781aeeb..48325a8534 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -281,7 +281,6 @@ struct iavf_info {
 	struct iavf_flow_list flow_list;
 	rte_spinlock_t flow_ops_lock;
 	rte_spinlock_t aq_lock;
-	struct iavf_parser_list rss_parser_list;
 	struct iavf_parser_list dist_parser_list;
 
 	/* indicate large VF support enabled or not */
diff --git a/drivers/net/intel/iavf/iavf_flow_hash.c b/drivers/net/intel/iavf/iavf_flow_hash.c
new file mode 100644
index 0000000000..85a87b9d0c
--- /dev/null
+++ b/drivers/net/intel/iavf/iavf_flow_hash.c
@@ -0,0 +1,2654 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Intel Corporation
+ */
+
+#include "iavf.h"
+#include "iavf_generic_flow.h"
+
+#include "../common/flow_engine.h"
+#include "../common/flow_check.h"
+#include "../common/flow_util.h"
+
+#define VALID_RSS_IPV4_L4	(RTE_ETH_RSS_NONFRAG_IPV4_UDP	| \
+				 RTE_ETH_RSS_NONFRAG_IPV4_TCP	| \
+				 RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
+
+#define VALID_RSS_IPV6_L4	(RTE_ETH_RSS_NONFRAG_IPV6_UDP	| \
+				 RTE_ETH_RSS_NONFRAG_IPV6_TCP	| \
+				 RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
+
+#define VALID_RSS_IPV4		(RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 | \
+				 VALID_RSS_IPV4_L4)
+#define VALID_RSS_IPV6		(RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 | \
+				 VALID_RSS_IPV6_L4)
+#define VALID_RSS_L3_L4		(VALID_RSS_IPV4 | VALID_RSS_IPV6)
+#define VALID_RSS_L4		(VALID_RSS_IPV4_L4 | VALID_RSS_IPV6_L4)
+
+struct hash_hdr {
+	/* type of header */
+	enum rte_flow_item_type type;
+	/* header-specific data */
+	union {
+		bool ip_frag;
+		bool l2tpv2_len;
+		enum {
+			GTPU_TYPE_IP = 0,
+			GTPU_TYPE_EH,
+			GTPU_TYPE_UP,
+			GTPU_TYPE_DOWN
+		} gtpu_type;
+	};
+	/* position in the protocol buffer header list */
+	size_t idx;
+};
+
+struct hash_hdr_list {
+	size_t count;
+	struct hash_hdr hdrs[VIRTCHNL_MAX_NUM_PROTO_HDRS];
+};
+
+struct iavf_hash_ctx {
+	struct ci_flow_engine_ctx base;
+	uint64_t rss_type;
+	enum virtchnl_rss_algorithm rss_algorithm;
+	/* pattern contains a VLAN item */
+	bool vlan;
+	/* how many headers there are across all lists */
+	size_t n_headers;
+	/* tunnels */
+	struct hash_hdr_list tunnel;
+	/* ip headers */
+	struct hash_hdr_list ip;
+	/* technically non-IP non-tunnel, but we call them payload */
+	struct hash_hdr_list payload;
+};
+
+struct iavf_hash_raw_ctx {
+	struct ci_flow_engine_ctx base;
+	enum virtchnl_rss_algorithm rss_algorithm;
+	struct virtchnl_proto_hdrs hdrs;
+};
+
+/*
+ * Two RSS configurations that end up with the same headers in their innermost
+ * segment (and the same outer context) occupy the same slot in the PF, so
+ * installing the second one silently replaces the first. In addition, adding a
+ * broad configuration (e.g. plain IP) makes the PF drop narrower ones (IP with
+ * L4, GTP-U variants). The PF cannot be asked about this, so we reduce every
+ * flow to a signature and refuse to register flows that would clobber an
+ * existing one.
+ */
+struct iavf_hash_sig {
+	/* one bit per virtchnl header type found after the last tunnel marker */
+	uint64_t hdrs;
+	/* IP version (4 or 6) in front of the tunnel marker, 0 if none */
+	uint8_t outer_ip;
+	/* the outer headers were themselves carried over GRE */
+	bool outer_gre;
+	bool tunneled;
+};
+
+/* set in `hdrs` if a fragment header selects the packet ID */
+#define IAVF_HASH_SIG_FRAG_ID	RTE_BIT64(63)
+
+struct iavf_hash_flow {
+	struct ci_flow base;
+	struct virtchnl_rss_cfg rss_cfg;
+	/* used by non-raw flows only */
+	TAILQ_ENTRY(iavf_hash_flow) next;
+	struct iavf_hash_sig sig;
+};
+
+struct iavf_hash_priv {
+	/* registered flows */
+	TAILQ_HEAD(, iavf_hash_flow) flows;
+};
+
+struct iavf_hash_raw_priv {
+	/* we cannot tell raw configurations apart, so allow only one at a time */
+	bool registered;
+};
+
+/* store header info into per-type list for later processing */
+static struct hash_hdr *
+iavf_store_hash_hdr(struct iavf_hash_ctx *hash_ctx, struct hash_hdr_list *hdr_list,
+		const struct rte_flow_item *item)
+{
+	struct hash_hdr *hdr = &hdr_list->hdrs[hdr_list->count];
+
+	hdr->type = item->type;
+
+	hdr_list->count++;
+	hdr->idx = hash_ctx->n_headers++;
+
+	return hdr;
+}
+
+/* find last IP header that comes after last tunnel header (or first in no-tunnel case) */
+static const struct hash_hdr *
+iavf_hash_find_hashed_ip_hdr(const struct iavf_hash_ctx *hash_ctx)
+{
+	const struct hash_hdr *ip_hdr;
+	const struct hash_hdr *last_tunnel;
+
+	/* IP may not be present at all */
+	if (hash_ctx->ip.count == 0)
+		return NULL;
+
+	/* take last header */
+	ip_hdr = &hash_ctx->ip.hdrs[hash_ctx->ip.count - 1];
+
+	/* we found an IP header but it may be outer IP not inner IP */
+	last_tunnel = hash_ctx->tunnel.count == 0 ? NULL :
+		&hash_ctx->tunnel.hdrs[hash_ctx->tunnel.count - 1];
+	if (last_tunnel != NULL && ip_hdr->idx < last_tunnel->idx)
+		return NULL;
+
+	return ip_hdr;
+}
+
+/* find previous payload header that directly precedes the given one */
+static const struct hash_hdr *
+iavf_hash_find_prev_payload_hdr(const struct iavf_hash_ctx *hash_ctx,
+		const struct hash_hdr *hash_hdr)
+{
+	/*
+	 * we need to make sure that previous header 1) exists, and 2) is directly
+	 * preceding the current header/
+	 */
+	const struct hash_hdr *prev;
+	size_t p_idx = hash_hdr - hash_ctx->payload.hdrs;
+	/* idx increases monotonically so earlier headers have strictly smaller idx */
+	size_t diff;
+
+	/* no previous payload found */
+	if (p_idx == 0)
+		return NULL;
+	prev = &hash_ctx->payload.hdrs[p_idx - 1];
+
+	/* check if idx differs by 1 */
+	diff = hash_hdr->idx - prev->idx;
+	if (diff != 1)
+		return NULL;
+	return prev;
+}
+
+/* find payload header that comes after last IP header (or first in no-IP case) */
+static const struct hash_hdr *
+iavf_hash_find_hashed_payload(const struct iavf_hash_ctx *hash_ctx)
+{
+	const struct hash_hdr *hashed_ip = iavf_hash_find_hashed_ip_hdr(hash_ctx);
+
+	/*
+	 * we may not have a payload header (raw IP pattern case), or we may not
+	 * have an IP header (ECPRI over ETH, tunnel endpoint).
+	 *
+	 * to complicate things, presence of payload headers does not necessarily
+	 * indicate inner payload, because e.g. GTP-U tunnel is over UDP, which
+	 * means UDP will be present in the payload but not be part of hashed part.
+	 *
+	 * to further complicate things, for non-tunnel cases, there may be
+	 * multiple payload headers (e.g. L2TPV2 over UDP).
+	 *
+	 * so, we want to find payload headers that come after inner IP header
+	 * using stored idx values, as these are global and monotonic, *and* we
+	 * want that to be the *last* header so that we can then go backwards.
+	 */
+
+	/* no payload found */
+	if (hash_ctx->payload.count == 0)
+		return NULL;
+
+	/* no IP layer found, and this is a tunnel */
+	if (hashed_ip == NULL && hash_ctx->tunnel.count > 0)
+		return NULL;
+
+	/* no IP layer found, but there's payload anyway, e.g. ECPRI over ETH */
+	if (hashed_ip == NULL)
+		return &hash_ctx->payload.hdrs[0];
+
+	/* find last payload header that comes after hashed IP */
+	for (ssize_t i = hash_ctx->payload.count - 1; i >= 0; i--) {
+		const struct hash_hdr *hdr = &hash_ctx->payload.hdrs[i];
+		if (hdr->idx > hashed_ip->idx)
+			return hdr;
+	}
+	/* if we reached here, this is a tunnel without IP or payload */
+	return NULL;
+}
+
+/* L4 RSS type that applies to the hashed IP/L4 pair, or 0 if pattern has no such pair */
+static uint64_t
+iavf_hash_l4_rss_type(const struct iavf_hash_ctx *hash_ctx)
+{
+	const struct hash_hdr *hashed_ip = iavf_hash_find_hashed_ip_hdr(hash_ctx);
+	const struct hash_hdr *payload = iavf_hash_find_hashed_payload(hash_ctx);
+	bool ipv4;
+
+	if (hashed_ip == NULL || payload == NULL)
+		return 0;
+	ipv4 = hashed_ip->type == RTE_FLOW_ITEM_TYPE_IPV4;
+
+	switch (payload->type) {
+	case RTE_FLOW_ITEM_TYPE_TCP:
+		return ipv4 ? RTE_ETH_RSS_NONFRAG_IPV4_TCP : RTE_ETH_RSS_NONFRAG_IPV6_TCP;
+	case RTE_FLOW_ITEM_TYPE_UDP:
+		return ipv4 ? RTE_ETH_RSS_NONFRAG_IPV4_UDP : RTE_ETH_RSS_NONFRAG_IPV6_UDP;
+	case RTE_FLOW_ITEM_TYPE_SCTP:
+		return ipv4 ? RTE_ETH_RSS_NONFRAG_IPV4_SCTP : RTE_ETH_RSS_NONFRAG_IPV6_SCTP;
+	default:
+		return 0;
+	}
+}
+
+enum iavf_hash_node_id {
+	IAVF_HASH_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_HASH_NODE_ETH,
+	IAVF_HASH_NODE_VLAN,
+	IAVF_HASH_NODE_IPV4,
+	IAVF_HASH_NODE_IPV6,
+	IAVF_HASH_NODE_IPV6_FRAG_EXT,
+	IAVF_HASH_NODE_UDP,
+	IAVF_HASH_NODE_TCP,
+	IAVF_HASH_NODE_SCTP,
+	IAVF_HASH_NODE_GRE,
+	IAVF_HASH_NODE_TUNNEL_IPV4,
+	IAVF_HASH_NODE_TUNNEL_IPV6,
+	/*
+	 * technically, we could've just connected TUNNEL_IP nodes to UDP directly,
+	 * but that would've allowed tunnels that weren't previously supported,
+	 * e.g. GRE -> PPP, so we're adding a separate UDP node that can only be
+	 * connected to GTP-U (as GRE -> GTP-U tunnels are allowed) or END.
+	 */
+	IAVF_HASH_NODE_TUNNEL_UDP,
+	IAVF_HASH_NODE_GTPC,
+	IAVF_HASH_NODE_GTPU,
+	IAVF_HASH_NODE_GTP_PSC,
+	IAVF_HASH_NODE_L2TPV2,
+	IAVF_HASH_NODE_L2TPV3OIP,
+	IAVF_HASH_NODE_PPP,
+	IAVF_HASH_NODE_ESP,
+	IAVF_HASH_NODE_AH,
+	IAVF_HASH_NODE_ECPRI,
+	IAVF_HASH_NODE_PFCP,
+	IAVF_HASH_NODE_INNER_IPV4,
+	IAVF_HASH_NODE_INNER_IPV6,
+	IAVF_HASH_NODE_INNER_UDP,
+	IAVF_HASH_NODE_END,
+	IAVF_HASH_NODE_MAX,
+};
+
+static int
+iavf_hash_node_vlan(void *ctx, const struct rte_flow_item *item __rte_unused,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_ctx *hash_ctx = ctx;
+
+	hash_ctx->vlan = true;
+
+	return 0;
+}
+
+static int
+iavf_hash_node_store_ip(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_ctx *hash_ctx = ctx;
+
+	/*
+	 * special case: for IPv6 fragmentation comes as a separate header, but
+	 * storing a separate header does not give us any additional information
+	 * a flag wouldn't, so if this is IPv6 frag node, modify in place.
+	 */
+	if (item->type == RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT) {
+		/* tunneled IPv6 won't see frag ext node */
+		struct hash_hdr *ip_hdr = &hash_ctx->ip.hdrs[0];
+		ip_hdr->ip_frag = true;
+	} else {
+		iavf_store_hash_hdr(hash_ctx, &hash_ctx->ip, item);
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_node_store_payload(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused) {
+	struct iavf_hash_ctx *hash_ctx = ctx;
+
+	iavf_store_hash_hdr(hash_ctx, &hash_ctx->payload, item);
+	return 0;
+}
+
+static int
+iavf_hash_node_store_tunnel(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused) {
+	struct iavf_hash_ctx *hash_ctx = ctx;
+
+	iavf_store_hash_hdr(hash_ctx, &hash_ctx->tunnel, item);
+
+	return 0;
+}
+
+static int
+iavf_hash_node_gtp_psc_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_ctx *hash_ctx = ctx;
+	const struct rte_flow_item_gtp_psc *spec = item->spec;
+	struct hash_hdr *hdr;
+
+	hdr = &hash_ctx->tunnel.hdrs[hash_ctx->tunnel.count - 1];
+
+	/* default GTP-U EH type */
+	hdr->gtpu_type = GTPU_TYPE_EH;
+
+	/* spec is optional */
+	if (spec == NULL)
+		return 0;
+
+	if (spec->hdr.type == IAVF_GTPU_EH_UPLINK)
+		hdr->gtpu_type = GTPU_TYPE_UP;
+	else if (spec->hdr.type == IAVF_GTPU_EH_DWLINK)
+		hdr->gtpu_type = GTPU_TYPE_DOWN;
+	return 0;
+}
+
+static int
+iavf_hash_node_l2tpv2_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_ctx *hash_ctx = ctx;
+	const struct rte_flow_item_l2tpv2 *l2tpv2 = item->spec;
+	uint16_t flags_version;
+	struct hash_hdr *hdr;
+
+	/*
+	 * technically, L2TPv2 is a tunnel, but all our patterns are either
+	 * L2TPv2 endpoint, or PPP endpoint, or tunneled endpoints over PPP - we
+	 * do not have tunneled patterns over L2TPv2 directly. so, in order to
+	 * disambiguate between L2TPv2 endpoint, and PPP/<thing>-over-PPP, we
+	 * consider L2TPv2 as payload, not as tunnel.
+	 */
+	hdr = iavf_store_hash_hdr(hash_ctx, &hash_ctx->payload, item);
+
+	/* spec is optional */
+	if (l2tpv2 == NULL)
+		return 0;
+
+	flags_version = rte_be_to_cpu_16(l2tpv2->hdr.common.flags_version);
+	if (flags_version & IAVF_L2TPV2_FLAGS_LEN)
+		hdr->l2tpv2_len = true;
+
+	return 0;
+}
+
+static int
+iavf_hash_node_ecpri_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ecpri *ecpri = item->spec;
+	struct rte_ecpri_common_hdr ecpri_common;
+
+	/* spec is optional */
+	if (ecpri == NULL)
+		return 0;
+
+	ecpri_common.u32 = rte_be_to_cpu_32(ecpri->hdr.common.u32);
+
+	if (ecpri_common.type != RTE_ECPRI_MSG_TYPE_IQ_DATA) {
+		return rte_flow_error_set(error, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ITEM, item,
+			"Unsupported common type.");
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_node_end_validate(const void *ctx, const struct rte_flow_item *item __rte_unused,
+		struct rte_flow_error *error __rte_unused) {
+	const struct iavf_hash_ctx *hash_ctx = ctx;
+
+	/*
+	 * fragmented IPv4 cannot match any payload or be tunneled
+	 * (for IPv6 graph structure prevents this from happening)
+	 */
+	if ((hash_ctx->rss_type & RTE_ETH_RSS_FRAG_IPV4) &&
+	    (hash_ctx->payload.count > 0 || hash_ctx->tunnel.count > 0)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Fragmented IPv4 cannot match payload or be tunneled");
+	}
+
+	/*
+	 * The virtchnl protocol does support tunnel endpoints, but does not
+	 * support *tunneled* tunnel endpoints. However, for some tunnels (e.g.
+	 * GTP-U), we cannot catch this condition during graph traversal as we
+	 * have no way of knowing whether anything follows a tunnel node.
+	 *
+	 * So instead, we check here. If we have two tunnel headers, we know we
+	 * have to have *three* IP headers (outer, mid, inner) for it to be a
+	 * valid double-tunnel flow.
+	 */
+	if (hash_ctx->tunnel.count == 2 && hash_ctx->ip.count < 3) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Tunnel endpoints over other tunnels are not supported");
+	}
+
+	/* ECPRI over UDP is only supported with IPv4 */
+	if (hash_ctx->ip.count == 1) {
+		const struct hash_hdr *ip_hdr = &hash_ctx->ip.hdrs[0];
+		const struct hash_hdr *payload_hdr = iavf_hash_find_hashed_payload(hash_ctx);
+
+		if (payload_hdr != NULL &&
+		    payload_hdr->type == RTE_FLOW_ITEM_TYPE_ECPRI &&
+		    ip_hdr->type != RTE_FLOW_ITEM_TYPE_IPV4) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"ECPRI over UDP is only supported with IPv4");
+		}
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_node_end_process(void *ctx,
+		const struct rte_flow_item *item __rte_unused,
+		struct rte_flow_error *error __rte_unused) {
+	struct iavf_hash_ctx *hash_ctx = ctx;
+
+	/* validate ensured fragmented IPv4 comes with a single IP header and nothing else */
+	if ((hash_ctx->rss_type & RTE_ETH_RSS_FRAG_IPV4) &&
+	    hash_ctx->ip.hdrs[0].type == RTE_FLOW_ITEM_TYPE_IPV4)
+		hash_ctx->ip.hdrs[0].ip_frag = true;
+
+	return 0;
+}
+
+static const struct flow_graph iavf_hash_graph = {
+	.nodes = (struct flow_graph_node[]){
+		[IAVF_HASH_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_HASH_NODE_ETH] = {
+			.name = "ETH",
+			.type = RTE_FLOW_ITEM_TYPE_ETH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+		},
+		[IAVF_HASH_NODE_VLAN] = {
+			.name = "VLAN",
+			.type = RTE_FLOW_ITEM_TYPE_VLAN,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_vlan,
+		},
+		[IAVF_HASH_NODE_IPV4] = {
+			.name = "IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_IPV6] = {
+			.name = "IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_IPV6_FRAG_EXT] = {
+			.name = "IPV6_FRAG_EXT",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_TUNNEL_IPV4] = {
+			.name = "TUNNEL_IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_TUNNEL_IPV6] = {
+			.name = "TUNNEL_IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_TUNNEL_UDP] = {
+			.name = "TUNNEL_UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_UDP] = {
+			.name = "UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_TCP] = {
+			.name = "TCP",
+			.type = RTE_FLOW_ITEM_TYPE_TCP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_SCTP] = {
+			.name = "SCTP",
+			.type = RTE_FLOW_ITEM_TYPE_SCTP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_GRE] = {
+			.name = "GRE",
+			.type = RTE_FLOW_ITEM_TYPE_GRE,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_tunnel,
+		},
+		[IAVF_HASH_NODE_GTPC] = {
+			.name = "GTPC",
+			.type = RTE_FLOW_ITEM_TYPE_GTPC,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_GTPU] = {
+			.name = "GTPU",
+			.type = RTE_FLOW_ITEM_TYPE_GTPU,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_tunnel,
+		},
+		[IAVF_HASH_NODE_GTP_PSC] = {
+			.name = "GTP_PSC",
+			.type = RTE_FLOW_ITEM_TYPE_GTP_PSC,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			/*
+			 * the original parser did not check mask at all, but
+			 * testpmd may set up masks anyway, so we allow them as
+			 * long as spec is present, but do not check them.
+			 */
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.process = iavf_hash_node_gtp_psc_process,
+		},
+		[IAVF_HASH_NODE_L2TPV2] = {
+			.name = "L2TPV2",
+			.type = RTE_FLOW_ITEM_TYPE_L2TPV2,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			/*
+			 * the original parser did not check mask at all, but
+			 * testpmd may set up masks anyway, so we allow them as
+			 * long as spec is present, but do not check them.
+			 */
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.process = iavf_hash_node_l2tpv2_process,
+		},
+		[IAVF_HASH_NODE_PPP] = {
+			.name = "PPP",
+			.type = RTE_FLOW_ITEM_TYPE_PPP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_tunnel,
+		},
+		[IAVF_HASH_NODE_L2TPV3OIP] = {
+			.name = "L2TPV3OIP",
+			.type = RTE_FLOW_ITEM_TYPE_L2TPV3OIP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_ESP] = {
+			.name = "ESP",
+			.type = RTE_FLOW_ITEM_TYPE_ESP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_AH] = {
+			.name = "AH",
+			.type = RTE_FLOW_ITEM_TYPE_AH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_ECPRI] = {
+			.name = "ECPRI",
+			.type = RTE_FLOW_ITEM_TYPE_ECPRI,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			/*
+			 * the original parser did not check mask at all, but
+			 * testpmd may set up masks anyway, so we allow them as
+			 * long as spec is present, but do not check them.
+			 */
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_hash_node_ecpri_validate,
+			.process =  iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_PFCP] = {
+			.name = "PFCP",
+			.type = RTE_FLOW_ITEM_TYPE_PFCP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_INNER_IPV4] = {
+			.name = "INNER_IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_INNER_IPV6] = {
+			.name = "INNER_IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_ip,
+		},
+		[IAVF_HASH_NODE_INNER_UDP] = {
+			.name = "INNER_UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY,
+			.process = iavf_hash_node_store_payload,
+		},
+		[IAVF_HASH_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+			.validate = iavf_hash_node_end_validate,
+			.process = iavf_hash_node_end_process,
+		},
+	},
+	.edges = (struct flow_graph_edge[]){
+		[IAVF_HASH_NODE_START] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_ETH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_ETH] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_VLAN,
+				IAVF_HASH_NODE_IPV4,
+				IAVF_HASH_NODE_IPV6,
+				IAVF_HASH_NODE_ECPRI,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_VLAN] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_IPV4,
+				IAVF_HASH_NODE_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_IPV4] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_SCTP,
+				IAVF_HASH_NODE_GRE,
+				IAVF_HASH_NODE_ESP,
+				IAVF_HASH_NODE_AH,
+				IAVF_HASH_NODE_L2TPV3OIP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_IPV6] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_IPV6_FRAG_EXT,
+				IAVF_HASH_NODE_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_SCTP,
+				IAVF_HASH_NODE_GRE,
+				IAVF_HASH_NODE_ESP,
+				IAVF_HASH_NODE_AH,
+				IAVF_HASH_NODE_L2TPV3OIP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_IPV6_FRAG_EXT] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_UDP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_GTPC,
+				IAVF_HASH_NODE_GTPU,
+				IAVF_HASH_NODE_L2TPV2,
+				IAVF_HASH_NODE_ECPRI,
+				IAVF_HASH_NODE_ESP,
+				IAVF_HASH_NODE_PFCP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_TCP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_SCTP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_GRE] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_TUNNEL_IPV4,
+				IAVF_HASH_NODE_TUNNEL_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_TUNNEL_IPV4] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_TUNNEL_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_TUNNEL_IPV6] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_TUNNEL_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_TUNNEL_UDP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_GTPU,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_GTPC] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_GTPU] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_GTP_PSC,
+				IAVF_HASH_NODE_INNER_IPV4,
+				IAVF_HASH_NODE_INNER_IPV6,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_GTP_PSC] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_INNER_IPV4,
+				IAVF_HASH_NODE_INNER_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_L2TPV2] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_PPP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_PPP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_INNER_IPV4,
+				IAVF_HASH_NODE_INNER_IPV6,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_L2TPV3OIP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_ESP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_AH] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_ECPRI] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_PFCP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_INNER_IPV4] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_INNER_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_INNER_IPV6] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_INNER_UDP,
+				IAVF_HASH_NODE_TCP,
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_NODE_INNER_UDP] = {
+			.next = (size_t[]){
+				IAVF_HASH_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+	},
+};
+
+static int
+iavf_hash_node_raw_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_raw *raw_spec = item->spec;
+	const struct rte_flow_item_raw *raw_mask = item->mask;
+	size_t data_len;
+	int i;
+
+	if (raw_mask == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW item requires an explicit mask");
+	}
+
+	if (raw_spec->pattern == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid RAW spec");
+	}
+
+	if (raw_mask->pattern == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid RAW mask");
+	}
+
+	if (raw_mask->length != raw_spec->length &&
+			raw_mask->length != 0xffff) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid RAW mask");
+	}
+
+	if (raw_mask->relative || raw_mask->search ||
+	    raw_mask->reserved || raw_mask->offset || raw_mask->limit) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW mask control fields are not supported");
+	}
+
+	if (raw_spec->relative || raw_spec->search ||
+	    raw_spec->reserved || raw_spec->offset || raw_spec->limit) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW control fields are not supported");
+	}
+
+	/* Length must be even */
+	if (raw_spec->length % 2 != 0) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW spec and mask length must be even");
+	}
+	data_len = raw_spec->length / 2;
+
+	if (data_len == 0) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW pattern must not be empty");
+	}
+
+	/* Check max RAW length limit */
+	if (data_len > VIRTCHNL_MAX_SIZE_RAW_PACKET) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW pattern length exceeds maximum");
+	}
+
+	/* Validate all characters are valid hex digits in both spec and mask */
+	for (i = 0; i < raw_spec->length; i++) {
+		if (!ci_is_hex_char(raw_spec->pattern[i])) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"RAW spec contains invalid characters");
+		}
+
+		if (!ci_is_hex_char(raw_mask->pattern[i])) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"RAW mask contains invalid characters");
+		}
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_node_raw_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_raw_ctx *hash_ctx = ctx;
+	const struct rte_flow_item_raw *raw_spec = item->spec;
+	const struct rte_flow_item_raw *raw_mask = item->mask;
+	size_t i, j;
+
+	for (i = 0, j = 0; i < raw_spec->length; i += 2, j++) {
+		uint8_t spec_byte = (ci_hex_char_to_nibble(raw_spec->pattern[i]) << 4) |
+				     ci_hex_char_to_nibble(raw_spec->pattern[i + 1]);
+		uint8_t mask_byte = (ci_hex_char_to_nibble(raw_mask->pattern[i]) << 4) |
+				     ci_hex_char_to_nibble(raw_mask->pattern[i + 1]);
+
+		hash_ctx->hdrs.raw.spec[j] = spec_byte;
+		hash_ctx->hdrs.raw.mask[j] = mask_byte;
+	}
+	hash_ctx->hdrs.raw.pkt_len = raw_spec->length / 2;
+
+	return 0;
+}
+
+enum iavf_hash_raw_node_id {
+	IAVF_HASH_RAW_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_HASH_RAW_NODE_RAW,
+	IAVF_HASH_RAW_NODE_END,
+	IAVF_HASH_RAW_NODE_MAX,
+};
+
+static const struct flow_graph iavf_hash_raw_graph = {
+	.nodes = (struct flow_graph_node[]){
+		[IAVF_HASH_RAW_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_HASH_RAW_NODE_RAW] = {
+			.name = "RAW",
+			.type = RTE_FLOW_ITEM_TYPE_RAW,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_hash_node_raw_validate,
+			.process = iavf_hash_node_raw_process,
+		},
+		[IAVF_HASH_RAW_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+		},
+	},
+	.edges = (struct flow_graph_edge[]){
+		[IAVF_HASH_RAW_NODE_START] = {
+			.next = (size_t[]){
+				IAVF_HASH_RAW_NODE_RAW,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_HASH_RAW_NODE_RAW] = {
+			.next = (size_t[]){
+				IAVF_HASH_RAW_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+	},
+};
+
+static struct virtchnl_proto_hdr *
+iavf_hash_proto_add_hdr(struct virtchnl_proto_hdrs *hdrs)
+{
+	struct virtchnl_proto_hdr *hdr = &hdrs->proto_hdr[hdrs->count++];
+
+	hdr->field_selector = 0;
+
+	return hdr;
+}
+
+static void
+iavf_hash_process_eth_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	const uint64_t eth_msk = RTE_ETH_RSS_ETH;
+	const uint64_t src_only_msk = RTE_ETH_RSS_L2_SRC_ONLY;
+	const uint64_t dst_only_msk = RTE_ETH_RSS_L2_DST_ONLY;
+	bool src_only = rss_type & src_only_msk;
+	bool dst_only = rss_type & dst_only_msk;
+	bool need_src, need_dst, need_eth;
+
+	*processed_rss_type |= rss_type & eth_msk;
+
+	/*
+	 * we need src/dst in field selector if they are specifically selected
+	 * or if none of them are but we have the base ETH selected.
+	 */
+	need_eth = rss_type & eth_msk;
+	need_src = need_eth && (src_only || !dst_only);
+	need_dst = need_eth && (dst_only || !src_only);
+
+	if (need_src) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_ETH_SRC);
+		*processed_rss_type |= rss_type & src_only_msk;
+	}
+	if (need_dst) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_ETH_DST);
+		*processed_rss_type |= rss_type & dst_only_msk;
+	}
+}
+
+static void
+iavf_hash_process_ecpri_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	if (rss_type & RTE_ETH_RSS_ECPRI) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_ECPRI_PC_RTC_ID);
+		*processed_rss_type |= RTE_ETH_RSS_ECPRI;
+	}
+}
+
+static void
+iavf_hash_process_vlan_hdr(struct virtchnl_proto_hdr *hdr, bool inner, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	if (inner) {
+		if (rss_type & RTE_ETH_RSS_C_VLAN) {
+			VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_C_VLAN_ID);
+			*processed_rss_type |= RTE_ETH_RSS_C_VLAN;
+		}
+	} else {
+		if (rss_type & RTE_ETH_RSS_S_VLAN) {
+			VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_S_VLAN_ID);
+			*processed_rss_type |= RTE_ETH_RSS_S_VLAN;
+		}
+	}
+}
+
+static void
+iavf_hash_process_ip_hdr(struct virtchnl_proto_hdr *hdr, bool need_prot,
+		const uint64_t addr_msk, const uint64_t chksum_msk,
+		enum virtchnl_proto_hdr_field src_fld, enum virtchnl_proto_hdr_field dst_fld,
+		enum virtchnl_proto_hdr_field chksum_fld, enum virtchnl_proto_hdr_field prot_fld,
+		const uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	const uint64_t src_only_msk = RTE_ETH_RSS_L3_SRC_ONLY;
+	const uint64_t dst_only_msk = RTE_ETH_RSS_L3_DST_ONLY;
+	const uint64_t l4_only_msk = RTE_ETH_RSS_L4_DST_ONLY | RTE_ETH_RSS_L4_SRC_ONLY;
+	bool src_only, dst_only, l4_only, need_src, need_dst, need_l3;
+	bool need_chksum;
+
+	need_l3 = rss_type & addr_msk;
+	src_only = rss_type & src_only_msk;
+	dst_only = rss_type & dst_only_msk;
+	l4_only = rss_type & l4_only_msk;
+	need_chksum = rss_type & chksum_msk;
+
+	*processed_rss_type |= rss_type & addr_msk;
+
+	/*
+	 * Cross-layer suppression is subordinate: L4_*_ONLY suppresses IP
+	 * only when no L3 own-layer modifier (L3_SRC/DST_ONLY) is present.
+	 */
+	need_src = need_l3 && (src_only || (!dst_only && !l4_only));
+	need_dst = need_l3 && (dst_only || (!src_only && !l4_only));
+
+
+	if (need_src) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, src_fld);
+		*processed_rss_type |= rss_type & src_only_msk;
+	}
+	if (need_dst) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, dst_fld);
+		*processed_rss_type |= rss_type & dst_only_msk;
+	}
+
+	/* did user ask for chksum? */
+	if (need_chksum) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, chksum_fld);
+		*processed_rss_type |= chksum_msk;
+	}
+
+	if (need_prot)
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, prot_fld);
+}
+
+static void
+iavf_hash_process_ipv4_hdr(struct virtchnl_proto_hdr *hdr, bool need_prot,
+		uint64_t l4_msk, uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	/*
+	 * the following RSS types enable address matching:
+	 *
+	 * - raw IPv4 (fragmented and non-fragmented)
+	 * - L4 type matching the L4 header in the pattern, if any
+	 */
+	const uint64_t addr_msk = RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 | l4_msk;
+
+	iavf_hash_process_ip_hdr(hdr, need_prot, addr_msk,
+			RTE_ETH_RSS_IPV4_CHKSUM,
+			VIRTCHNL_PROTO_HDR_IPV4_SRC,
+			VIRTCHNL_PROTO_HDR_IPV4_DST,
+			VIRTCHNL_PROTO_HDR_IPV4_CHKSUM,
+			VIRTCHNL_PROTO_HDR_IPV4_PROT,
+			rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_process_ipv4_frag_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	*processed_rss_type |= RTE_ETH_RSS_FRAG_IPV4;
+
+	/* enable packet ID matching */
+	VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV4_FRAG_PKID);
+
+	/* did user ask for chksum? */
+	if (rss_type & RTE_ETH_RSS_IPV4_CHKSUM) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV4_CHKSUM);
+		*processed_rss_type |= RTE_ETH_RSS_IPV4_CHKSUM;
+	}
+	/*
+	 * old parser also copied a bunch of bits in the field selector from
+	 * IPv4 header as an artifact of how it was implemented, but these bits
+	 * don't appear to look meaningful and in fact should be invalid in
+	 * context of an IPv4 frag header, but no one bothers to check this on
+	 * the other side of the virtchnl, so it worked. we're not going to
+	 * duplicate that and instead stay semantically correct.
+	 */
+}
+
+static void
+iavf_hash_process_ipv6_hdr(struct virtchnl_proto_hdr *hdr, bool need_prot,
+		bool frag, uint64_t l4_msk, uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	/*
+	 * the following RSS types enable address matching:
+	 *
+	 * - raw IPv6, and fragmented IPv6 if the pattern has a fragment header
+	 * - L4 type matching the L4 header in the pattern, if any
+	 */
+	const uint64_t addr_msk = RTE_ETH_RSS_IPV6 |
+			(frag ? RTE_ETH_RSS_FRAG_IPV6 : 0) | l4_msk;
+	enum virtchnl_proto_hdr_field src_fld = VIRTCHNL_PROTO_HDR_IPV6_SRC;
+	enum virtchnl_proto_hdr_field dst_fld = VIRTCHNL_PROTO_HDR_IPV6_DST;
+	const uint64_t prefix64_msk = RTE_ETH_RSS_L3_PRE64;
+
+	if (rss_type & prefix64_msk) {
+		src_fld = VIRTCHNL_PROTO_HDR_IPV6_PREFIX64_SRC;
+		dst_fld = VIRTCHNL_PROTO_HDR_IPV6_PREFIX64_DST;
+	}
+
+	iavf_hash_process_ip_hdr(hdr, need_prot, addr_msk,
+			0, /* no checksum for IPv6 */
+			src_fld,
+			dst_fld,
+			0, /* no checksum for IPv6 */
+			VIRTCHNL_PROTO_HDR_IPV6_PROT,
+			rss_type, processed_rss_type);
+
+	/* if src/dst fields were set, mark prefix flag as processed */
+	if (VIRTCHNL_TEST_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV6_PREFIX64_SRC) ||
+	    VIRTCHNL_TEST_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV6_PREFIX64_DST)) {
+		*processed_rss_type |= prefix64_msk;
+	}
+}
+
+static void
+iavf_hash_process_ipv6_frag_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	/* enable packet ID matching */
+	if (rss_type & RTE_ETH_RSS_FRAG_IPV6) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG_PKID);
+		*processed_rss_type |= RTE_ETH_RSS_FRAG_IPV6;
+	}
+}
+
+static void
+iavf_hash_process_l4_hdr(struct virtchnl_proto_hdr *hdr, const uint64_t l4_msk,
+		enum virtchnl_proto_hdr_field src_fld,
+		enum virtchnl_proto_hdr_field dst_fld,
+		enum virtchnl_proto_hdr_field chksum_fld,
+		const uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	const uint64_t chksum_msk = RTE_ETH_RSS_L4_CHKSUM;
+	const uint64_t src_only_msk = RTE_ETH_RSS_L4_SRC_ONLY;
+	const uint64_t dst_only_msk = RTE_ETH_RSS_L4_DST_ONLY;
+	const uint64_t l3_only_msk = RTE_ETH_RSS_L3_SRC_ONLY | RTE_ETH_RSS_L3_DST_ONLY;
+	bool l3_only, src_only, dst_only, need_l4, need_src, need_dst;
+
+	need_l4 = rss_type & l4_msk;
+	src_only = rss_type & src_only_msk;
+	dst_only = rss_type & dst_only_msk;
+	l3_only = rss_type & l3_only_msk;
+
+	*processed_rss_type |= rss_type & l4_msk;
+
+	/*
+	 * Cross-layer suppression is subordinate: L3_*_ONLY suppresses ports
+	 * only when no L4 own-layer modifier (L4_SRC/DST_ONLY) is present.
+	 */
+	need_src = need_l4 && (src_only || (!dst_only && !l3_only));
+	need_dst = need_l4 && (dst_only || (!src_only && !l3_only));
+
+	if (need_src) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, src_fld);
+		*processed_rss_type |= rss_type & src_only_msk;
+	}
+	if (need_dst) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, dst_fld);
+		*processed_rss_type |= rss_type & dst_only_msk;
+	}
+
+	/* did user ask for chksum? */
+	if (rss_type & chksum_msk) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, chksum_fld);
+		*processed_rss_type |= chksum_msk;
+	}
+}
+
+static void
+iavf_hash_process_tcp_hdr(struct virtchnl_proto_hdr *hdr, uint64_t l4_msk,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	iavf_hash_process_l4_hdr(hdr, l4_msk,
+			VIRTCHNL_PROTO_HDR_TCP_SRC_PORT,
+			VIRTCHNL_PROTO_HDR_TCP_DST_PORT,
+			VIRTCHNL_PROTO_HDR_TCP_CHKSUM,
+			rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_process_udp_hdr(struct virtchnl_proto_hdr *hdr, uint64_t l4_msk,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	iavf_hash_process_l4_hdr(hdr, l4_msk,
+			VIRTCHNL_PROTO_HDR_UDP_SRC_PORT,
+			VIRTCHNL_PROTO_HDR_UDP_DST_PORT,
+			VIRTCHNL_PROTO_HDR_UDP_CHKSUM,
+			rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_process_sctp_hdr(struct virtchnl_proto_hdr *hdr, uint64_t l4_msk,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	iavf_hash_process_l4_hdr(hdr, l4_msk,
+			VIRTCHNL_PROTO_HDR_SCTP_SRC_PORT,
+			VIRTCHNL_PROTO_HDR_SCTP_DST_PORT,
+			VIRTCHNL_PROTO_HDR_SCTP_CHKSUM,
+			rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_process_esp_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	if (rss_type & RTE_ETH_RSS_ESP) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_ESP_SPI);
+		*processed_rss_type |= RTE_ETH_RSS_ESP;
+	}
+}
+
+static void
+iavf_hash_process_ah_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	if (rss_type & RTE_ETH_RSS_AH) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_AH_SPI);
+		*processed_rss_type |= RTE_ETH_RSS_AH;
+	}
+}
+
+static void
+iavf_hash_process_l2tpv2_hdr(struct virtchnl_proto_hdr *hdr, bool need_len,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	if (rss_type & RTE_ETH_RSS_L2TPV2) {
+		if (need_len)
+			VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_L2TPV2_LEN_SESS_ID);
+		else
+			VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_L2TPV2_SESS_ID);
+		*processed_rss_type |= RTE_ETH_RSS_L2TPV2;
+	}
+}
+
+static void
+iavf_hash_process_l2tpv3oip_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	/* check RSS hash types to see which fields we should select, if any */
+	if (rss_type & RTE_ETH_RSS_L2TPV3) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_L2TPV3_SESS_ID);
+		*processed_rss_type |= RTE_ETH_RSS_L2TPV3;
+	}
+}
+
+static void
+iavf_hash_process_pfcp_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	/* check RSS hash types to see which fields we should select, if any */
+	if (rss_type & RTE_ETH_RSS_PFCP) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_PFCP_SEID);
+		*processed_rss_type |= RTE_ETH_RSS_PFCP;
+	}
+}
+
+static void
+iavf_hash_process_gtpu_hdr(struct virtchnl_proto_hdr *hdr, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	/* check RSS hash types to see which fields we should select, if any */
+	if (rss_type & RTE_ETH_RSS_GTPU) {
+		VIRTCHNL_ADD_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_GTPU_IP_TEID);
+		*processed_rss_type |= RTE_ETH_RSS_GTPU;
+	}
+}
+
+static void
+iavf_hash_proto_add_eth(struct virtchnl_proto_hdrs *proto_hdrs, bool process,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	struct virtchnl_proto_hdr *eth;
+
+	/* add ETH */
+	eth = iavf_hash_proto_add_hdr(proto_hdrs);
+	VIRTCHNL_SET_PROTO_HDR_TYPE(eth, ETH);
+
+	if (process)
+		iavf_hash_process_eth_hdr(eth, rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_proto_add_vlan(struct virtchnl_proto_hdrs *proto_hdrs, bool process,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	struct virtchnl_proto_hdr *svlan, *cvlan;
+
+	/* add S-VLAN */
+	svlan = iavf_hash_proto_add_hdr(proto_hdrs);
+	VIRTCHNL_SET_PROTO_HDR_TYPE(svlan, S_VLAN);
+	if (process)
+		iavf_hash_process_vlan_hdr(svlan, false, rss_type, processed_rss_type);
+
+	/* add C-VLAN */
+	cvlan = iavf_hash_proto_add_hdr(proto_hdrs);
+	VIRTCHNL_SET_PROTO_HDR_TYPE(cvlan, C_VLAN);
+	if (process)
+		iavf_hash_process_vlan_hdr(cvlan, true, rss_type, processed_rss_type);
+}
+
+static void
+iavf_hash_proto_add_ip(const struct iavf_hash_ctx *hash_ctx,
+		struct virtchnl_proto_hdrs *proto_hdrs,
+		const struct hash_hdr *ip_hdr, bool process,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	struct virtchnl_proto_hdr *hdr;
+	const struct hash_hdr *payload_hdr = iavf_hash_find_hashed_payload(hash_ctx);
+	const uint64_t l4_msk = iavf_hash_l4_rss_type(hash_ctx);
+	bool need_prot;
+
+	hdr = iavf_hash_proto_add_hdr(proto_hdrs);
+
+	/* TCP/UDP traffic needs hashing on PROT only if L3/L4 RSS types are requested. */
+	need_prot = (payload_hdr != NULL) &&
+		(payload_hdr->type == RTE_FLOW_ITEM_TYPE_TCP ||
+		 payload_hdr->type == RTE_FLOW_ITEM_TYPE_UDP) &&
+		(rss_type & (VALID_RSS_IPV4 | VALID_RSS_IPV6));
+
+	/*
+	 * GTP-U endpoint also needs hashing on PROT because it is implemented as UDP.
+	 * GTP-U endpoint is always the first tunnel with no inner IP.
+	 */
+	if (payload_hdr == NULL &&
+	    (rss_type & (VALID_RSS_L3_L4 | RTE_ETH_RSS_IPV4_CHKSUM))) {
+		const struct hash_hdr *hashed_ip = iavf_hash_find_hashed_ip_hdr(hash_ctx);
+		const struct hash_hdr *first_tunnel =
+			hash_ctx->tunnel.count == 0 ? NULL :
+			&hash_ctx->tunnel.hdrs[0];
+		if (hashed_ip == NULL && first_tunnel != NULL &&
+		    first_tunnel->type == RTE_FLOW_ITEM_TYPE_GTPU) {
+			need_prot = true;
+		}
+	}
+
+	/* IP nodes only ever store IPv4 or IPv6 */
+	if (ip_hdr->type == RTE_FLOW_ITEM_TYPE_IPV4) {
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV4);
+		if (process)
+			iavf_hash_process_ipv4_hdr(hdr, need_prot, l4_msk, rss_type,
+					processed_rss_type);
+		/* check if we need to add frag header */
+		if (ip_hdr->ip_frag && process) {
+			hdr = iavf_hash_proto_add_hdr(proto_hdrs);
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV4_FRAG);
+			iavf_hash_process_ipv4_frag_hdr(hdr, rss_type, processed_rss_type);
+		}
+	} else {
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6);
+		if (process)
+			iavf_hash_process_ipv6_hdr(hdr, need_prot, ip_hdr->ip_frag, l4_msk,
+					rss_type, processed_rss_type);
+		/* check if we need to add frag header */
+		if (ip_hdr->ip_frag && process) {
+			hdr = iavf_hash_proto_add_hdr(proto_hdrs);
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6_EH_FRAG);
+			iavf_hash_process_ipv6_frag_hdr(hdr, rss_type, processed_rss_type);
+		}
+	}
+}
+
+static void
+iavf_hash_proto_add_hash_hdr(const struct iavf_hash_ctx *hash_ctx,
+		struct virtchnl_proto_hdrs *proto_hdrs,
+		const struct hash_hdr *hdr_info, bool process,
+		uint64_t rss_type, uint64_t *processed_rss_type)
+{
+	const uint64_t l4_msk = iavf_hash_l4_rss_type(hash_ctx);
+	struct virtchnl_proto_hdr *hdr;
+
+	hdr = iavf_hash_proto_add_hdr(proto_hdrs);
+
+	switch (hdr_info->type) {
+	/* we do not change flow item type to GTP_PSC when seeing extension header */
+	case RTE_FLOW_ITEM_TYPE_GTPU:
+		if (hdr_info->gtpu_type == GTPU_TYPE_IP) {
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_IP);
+			if (process)
+				iavf_hash_process_gtpu_hdr(hdr, rss_type, processed_rss_type);
+		/* GTP-U extension header subtypes carry EH fields only, not TEID.
+		 * The old parser silently consumed RTE_ETH_RSS_GTPU without setting
+		 * TEID for EH subtypes; preserve that behavior to stay compatible. */
+		} else if (hdr_info->gtpu_type == GTPU_TYPE_EH) {
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH);
+			if (process)
+				*processed_rss_type |= rss_type & RTE_ETH_RSS_GTPU;
+		} else if (hdr_info->gtpu_type == GTPU_TYPE_UP) {
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH_PDU_UP);
+			if (process)
+				*processed_rss_type |= rss_type & RTE_ETH_RSS_GTPU;
+		} else if (hdr_info->gtpu_type == GTPU_TYPE_DOWN) {
+			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH_PDU_DWN);
+			if (process)
+				*processed_rss_type |= rss_type & RTE_ETH_RSS_GTPU;
+		}
+		break;
+	case RTE_FLOW_ITEM_TYPE_TCP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, TCP);
+		if (process)
+			iavf_hash_process_tcp_hdr(hdr, l4_msk, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_UDP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, UDP);
+		if (process)
+			iavf_hash_process_udp_hdr(hdr, l4_msk, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_SCTP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, SCTP);
+		if (process)
+			iavf_hash_process_sctp_hdr(hdr, l4_msk, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_L2TPV2:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, L2TPV2);
+		if (process)
+			iavf_hash_process_l2tpv2_hdr(hdr, hdr_info->l2tpv2_len, rss_type,
+					processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_L2TPV3OIP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, L2TPV3);
+		if (process)
+			iavf_hash_process_l2tpv3oip_hdr(hdr, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_PPP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, PPP);
+		/* PPP headers are always empty */
+		break;
+	case RTE_FLOW_ITEM_TYPE_ESP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, ESP);
+		if (process)
+			iavf_hash_process_esp_hdr(hdr, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_AH:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, AH);
+		if (process)
+			iavf_hash_process_ah_hdr(hdr, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_PFCP:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, PFCP);
+		if (process)
+			iavf_hash_process_pfcp_hdr(hdr, rss_type, processed_rss_type);
+		break;
+	case RTE_FLOW_ITEM_TYPE_GTPC:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPC);
+		/* GTP-C is always empty */
+		break;
+	case RTE_FLOW_ITEM_TYPE_GRE:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GRE);
+		/* GRE is always empty */
+		break;
+	case RTE_FLOW_ITEM_TYPE_ECPRI:
+		VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, ECPRI);
+		if (process)
+			iavf_hash_process_ecpri_hdr(hdr, rss_type, processed_rss_type);
+		break;
+	default:
+		/* templates only reference the header types handled above */
+		break;
+	}
+}
+
+static int
+iavf_hash_build_proto_hdrs(const struct iavf_hash_ctx *hash_ctx,
+		struct virtchnl_rss_cfg *rss_cfg, uint64_t rss_type,
+		uint64_t *processed_rss_type)
+{
+	const struct hash_hdr *hashed_payload, *hashed_ip;
+	size_t tunnel_level, p_idx;
+	/*
+	 * this is the ugliest part of this entire implementation.
+	 *
+	 * there does not seem to be any rhyme or reason for how patterns are
+	 * built, so instead we'll just hardcode what we support. however,
+	 * defining all combinations would be too long, so instead we'll derive
+	 * what we reasonably can, and group combinations by type.
+	 *
+	 * because we want to group patterns by type, there have to be some implicit
+	 * rules to how we specify patterns, because otherwise we end up not being
+	 * able to group them because we can't match groups of patterns against
+	 * explicitly specified header types.
+	 *
+	 * the rules will therefore be as follows:
+	 *
+	 * - IP is handled the same way across all patterns, so we will agree
+	 *   that IPv4 stands for "any IP header" (in both payload and in
+	 *   protocol header buffer template)
+	 * - VOID stands for "any matched payload header" (in templates only)
+	 * - some payloads will have an "over UDP" flag to indicate that they
+	 *   will be preceded by UDP header
+	 * - tunnel endpoints are considered tunnels without IP or payload
+	 *
+	 * "process" stands for "fill in fields based on RSS hash types"
+	 */
+	struct proto_tmplt {
+		enum rte_flow_item_type type;
+		bool process;
+	};
+	struct proto_hdr_expect {
+		/* tunnel list, ends with END */
+		enum rte_flow_item_type expect_tunnel[3];
+		/* expect one of these payloads (including IP), ends with END */
+		enum rte_flow_item_type expect_payload[VIRTCHNL_MAX_NUM_PROTO_HDRS];
+		/* some protocols can have over-UDP versions */
+		bool over_udp;
+		/* resulting virtchnl pattern and whether the header should be empty */
+		struct proto_tmplt tmplt[VIRTCHNL_MAX_NUM_PROTO_HDRS];
+	};
+
+	const struct proto_hdr_expect templates[] = {
+#define TUNNEL_NONE {RTE_FLOW_ITEM_TYPE_END}
+#define TUNNEL_GRE {RTE_FLOW_ITEM_TYPE_GRE, RTE_FLOW_ITEM_TYPE_END}
+#define TUNNEL_GTPU {RTE_FLOW_ITEM_TYPE_GTPU, RTE_FLOW_ITEM_TYPE_END}
+#define TUNNEL_PPP {RTE_FLOW_ITEM_TYPE_PPP, RTE_FLOW_ITEM_TYPE_END}
+#define TUNNEL_GRE_GTPU {RTE_FLOW_ITEM_TYPE_GRE, RTE_FLOW_ITEM_TYPE_GTPU, RTE_FLOW_ITEM_TYPE_END}
+#define PAYLOAD_NONE {RTE_FLOW_ITEM_TYPE_END}
+#define PAYLOAD_IP {RTE_FLOW_ITEM_TYPE_IPV4, RTE_FLOW_ITEM_TYPE_END}
+#define PAYLOAD_HDR RTE_FLOW_ITEM_TYPE_VOID
+		// IP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = PAYLOAD_IP,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, true},
+				{RTE_FLOW_ITEM_TYPE_VLAN, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{0}
+			},
+		},
+		// ECPRI over ETH
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_ECPRI, RTE_FLOW_ITEM_TYPE_END},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, false},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// ECPRI over UDP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_ECPRI, RTE_FLOW_ITEM_TYPE_END},
+			.over_udp = true,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{PAYLOAD_HDR, true},
+				{0},
+			},
+		},
+		// TCP/UDP/SCTP over non-tunnel IP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_TCP,
+				RTE_FLOW_ITEM_TYPE_UDP,
+				RTE_FLOW_ITEM_TYPE_SCTP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, true},
+				{RTE_FLOW_ITEM_TYPE_VLAN, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// L2TPV2 over UDP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_L2TPV2, RTE_FLOW_ITEM_TYPE_END},
+			.over_udp = true,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// ESP/AH/L2TPV3 over IP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_ESP,
+				RTE_FLOW_ITEM_TYPE_AH,
+				RTE_FLOW_ITEM_TYPE_L2TPV3OIP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// PFCP over UDP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_PFCP, RTE_FLOW_ITEM_TYPE_END},
+			.over_udp = true,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				// we do not add UDP header
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// ESP over UDP
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_ESP, RTE_FLOW_ITEM_TYPE_END},
+			.over_udp = true,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// GTPC
+		{
+			.expect_tunnel = TUNNEL_NONE,
+			.expect_payload = {RTE_FLOW_ITEM_TYPE_GTPC, RTE_FLOW_ITEM_TYPE_END},
+			.over_udp = true,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{PAYLOAD_HDR, true},
+				{0}
+			},
+		},
+		// PPP endpoint
+		{
+			.expect_tunnel = TUNNEL_PPP,
+			.expect_payload = PAYLOAD_NONE,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{RTE_FLOW_ITEM_TYPE_L2TPV2, true},
+				{RTE_FLOW_ITEM_TYPE_PPP, false},
+				{0}
+			}
+		},
+		// GTP-U endpoint
+		{
+			.expect_tunnel = TUNNEL_GTPU,
+			.expect_payload = PAYLOAD_NONE,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_ETH, false},
+				{RTE_FLOW_ITEM_TYPE_VLAN, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{RTE_FLOW_ITEM_TYPE_UDP, false},
+				{0}
+			}
+		},
+		// IP over GRE
+		{
+			.expect_tunnel = TUNNEL_GRE,
+			.expect_payload = PAYLOAD_IP,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GRE, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{0}
+			}
+		},
+		// TCP/UDP over GRE
+		{
+			.expect_tunnel = TUNNEL_GRE,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_TCP,
+				RTE_FLOW_ITEM_TYPE_UDP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GRE, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		/*
+		 * L2TPv2 session ID cannot be combined with inner headers: PF only
+		 * switches to inner headers at L2TPv2 when no outer field is set.
+		 */
+		// IP over PPP
+		{
+			.expect_tunnel = TUNNEL_PPP,
+			.expect_payload = PAYLOAD_IP,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_L2TPV2, false},
+				{RTE_FLOW_ITEM_TYPE_PPP, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{0}
+			}
+		},
+		// TCP/UDP over PPP
+		{
+			.expect_tunnel = TUNNEL_PPP,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_TCP,
+				RTE_FLOW_ITEM_TYPE_UDP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_L2TPV2, false},
+				{RTE_FLOW_ITEM_TYPE_PPP, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// IP over GTP-U
+		{
+			.expect_tunnel = TUNNEL_GTPU,
+			.expect_payload = PAYLOAD_IP,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GTPU, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{0}
+			}
+		},
+		// TCP/UDP over GTP-U
+		{
+			.expect_tunnel = TUNNEL_GTPU,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_TCP,
+				RTE_FLOW_ITEM_TYPE_UDP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GTPU, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		},
+		// IP over GTP-U over GRE
+		{
+			.expect_tunnel = TUNNEL_GRE_GTPU,
+			.expect_payload = PAYLOAD_IP,
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GRE, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GTPU, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{0}
+			}
+		},
+		// TCP/UDP over GTP-U over GRE
+		{
+			.expect_tunnel = TUNNEL_GRE_GTPU,
+			.expect_payload = {
+				RTE_FLOW_ITEM_TYPE_TCP,
+				RTE_FLOW_ITEM_TYPE_UDP,
+				RTE_FLOW_ITEM_TYPE_END
+			},
+			.tmplt = {
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GRE, false},
+				{RTE_FLOW_ITEM_TYPE_IPV4, false},
+				{RTE_FLOW_ITEM_TYPE_GTPU, true},
+				{RTE_FLOW_ITEM_TYPE_IPV4, true},
+				{PAYLOAD_HDR, true},
+				{0}
+			}
+		}
+	};
+	const struct proto_hdr_expect *cur = NULL;
+	size_t i;
+
+	/* find matching template */
+	for (i = 0; i < RTE_DIM(templates); i++) {
+		bool expects_payload, expects_ip_only;
+		size_t n_tunnels, ti, pi;
+
+		cur = &templates[i];
+
+		/* how many tunnel levels? */
+		for (n_tunnels = 0; n_tunnels < RTE_DIM(cur->expect_tunnel); n_tunnels++) {
+			if (cur->expect_tunnel[n_tunnels] == RTE_FLOW_ITEM_TYPE_END)
+				break;
+		}
+
+		/* do we have the right tunnel level? */
+		if (n_tunnels != hash_ctx->tunnel.count)
+			goto next_template;
+
+		/* do tunnels match? */
+		for (ti = 0; ti < n_tunnels; ti++) {
+			if (cur->expect_tunnel[ti] != hash_ctx->tunnel.hdrs[ti].type)
+				goto next_template;
+		}
+
+		/* do we have a matching IP and payload? */
+		hashed_payload = iavf_hash_find_hashed_payload(hash_ctx);
+		hashed_ip = iavf_hash_find_hashed_ip_hdr(hash_ctx);
+
+		expects_payload = (cur->expect_payload[0] != RTE_FLOW_ITEM_TYPE_END &&
+				cur->expect_payload[0] != RTE_FLOW_ITEM_TYPE_IPV4);
+		expects_ip_only = cur->expect_payload[0] == RTE_FLOW_ITEM_TYPE_IPV4;
+
+		/* check if we expect payload */
+		if ((hashed_payload != NULL) != expects_payload)
+			goto next_template;
+
+		/* if we don't expect payload, check if we expect IP */
+		if (!expects_payload && (hashed_ip != NULL) != expects_ip_only)
+			goto next_template;
+
+		/* if there is a payload, make sure we expect it */
+		if (hashed_payload != NULL) {
+			const struct hash_hdr *prev_hdr;
+			bool match = false;
+			bool is_over_udp;
+
+			for (pi = 0; cur->expect_payload[pi] != RTE_FLOW_ITEM_TYPE_END; pi++) {
+				if (cur->expect_payload[pi] == hashed_payload->type) {
+					match = true;
+					break;
+				}
+			}
+			if (!match)
+				goto next_template;
+
+			/* check "over UDP" status */
+			prev_hdr = iavf_hash_find_prev_payload_hdr(hash_ctx,
+					hashed_payload);
+			is_over_udp = (prev_hdr != NULL && prev_hdr->type == RTE_FLOW_ITEM_TYPE_UDP);
+			if (is_over_udp != cur->over_udp)
+				goto next_template;
+		}
+
+		/* we have a match, build the pattern */
+		break;
+next_template:
+		continue;
+	}
+
+	if (i == RTE_DIM(templates)) {
+		/* no matching template found */
+		return -1;
+	}
+
+	tunnel_level = 0;
+	for (i = 0; cur->tmplt[i].type != RTE_FLOW_ITEM_TYPE_END; i++) {
+		const struct proto_tmplt *tmplt = &cur->tmplt[i];
+		enum rte_flow_item_type hdr_type_to_create = tmplt->type;
+		struct hash_hdr hdr_info = {.type = hdr_type_to_create};
+
+		/* VOID type indicates payload header */
+		if (hdr_type_to_create == RTE_FLOW_ITEM_TYPE_VOID) {
+			hdr_type_to_create = hashed_payload->type;
+			hdr_info.type = hdr_type_to_create;
+		}
+
+		/*
+		 * for most headers, we don't actually need any information
+		 * stored in the header context, so we can just add them blindly.
+		 *
+		 * Some headers do have information we need:
+		 * - IP headers: need to know if frag header is needed
+		 * - GTP-U headers: need to know GTP-U type
+		 * - L2TPV2 headers: need to know if length field is needed
+		 *
+		 * GTP-U and L2TPV2 headers appear only once, so we can just look
+		 * for them by type and be done with it.
+		 *
+		 * The difficulty with IP headers is that tunnel patterns contain
+		 * multiple IP headers, so we need to find the correct IP header
+		 * first. To do that, we will keep track of how many tunnel
+		 * headers we've seen.
+		 */
+		if (hdr_type_to_create == RTE_FLOW_ITEM_TYPE_IPV4) {
+			/* copy IP data */
+			hdr_info = hash_ctx->ip.hdrs[tunnel_level];
+		} else if (hdr_type_to_create == RTE_FLOW_ITEM_TYPE_L2TPV2) {
+			/* find header by type */
+			for (p_idx = 0; p_idx < hash_ctx->payload.count; p_idx++) {
+				if (hash_ctx->payload.hdrs[p_idx].type == hdr_type_to_create) {
+					/* copy header data */
+					hdr_info = hash_ctx->payload.hdrs[p_idx];
+					break;
+				}
+			}
+		} else if (hdr_type_to_create == RTE_FLOW_ITEM_TYPE_GTPU) {
+			/* find header by type */
+			for (p_idx = 0; p_idx < hash_ctx->tunnel.count; p_idx++) {
+				if (hash_ctx->tunnel.hdrs[p_idx].type == hdr_type_to_create) {
+					/* copy header data */
+					hdr_info = hash_ctx->tunnel.hdrs[p_idx];
+					break;
+				}
+			}
+		}
+		/* make sure to pick correct IP header next time we see one */
+		if (hdr_type_to_create == RTE_FLOW_ITEM_TYPE_GTPU ||
+		    hdr_type_to_create == RTE_FLOW_ITEM_TYPE_PPP ||
+		    hdr_type_to_create == RTE_FLOW_ITEM_TYPE_GRE) {
+			tunnel_level++;
+		}
+
+		switch (hdr_type_to_create) {
+		case RTE_FLOW_ITEM_TYPE_ETH:
+			iavf_hash_proto_add_eth(&rss_cfg->proto_hdrs,
+					tmplt->process, rss_type, processed_rss_type);
+			break;
+		case RTE_FLOW_ITEM_TYPE_VLAN:
+			iavf_hash_proto_add_vlan(&rss_cfg->proto_hdrs,
+					tmplt->process && hash_ctx->vlan,
+					rss_type, processed_rss_type);
+			break;
+		case RTE_FLOW_ITEM_TYPE_IPV4:
+			iavf_hash_proto_add_ip(hash_ctx,
+					&rss_cfg->proto_hdrs, &hdr_info,
+					tmplt->process, rss_type, processed_rss_type);
+			break;
+		default:
+			/* other headers */
+			iavf_hash_proto_add_hash_hdr(hash_ctx, &rss_cfg->proto_hdrs,
+					&hdr_info, tmplt->process,
+					rss_type, processed_rss_type);
+			break;
+		}
+	}
+
+	return 0;
+}
+
+/* bit for a header type; the two VLAN types are interchangeable for the PF */
+static uint64_t
+iavf_hash_sig_bit(int32_t type)
+{
+	if (type == VIRTCHNL_PROTO_HDR_C_VLAN)
+		type = VIRTCHNL_PROTO_HDR_S_VLAN;
+	return RTE_BIT64(type);
+}
+
+static int
+iavf_hash_sig_ip_ver(const struct iavf_hash_sig *sig)
+{
+	if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_IPV4))
+		return 4;
+	if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_IPV6))
+		return 6;
+	return 0;
+}
+
+/*
+ * Classify the innermost segment as an IP header with optional L2 headers (true, *ext == 0), or
+ * an IP header with exactly one extra header from a known set (true, *ext == its bits).
+ * Anything else is neither evicting nor evictable.
+ */
+static bool
+iavf_hash_sig_ip_ext(const struct iavf_hash_sig *sig, uint64_t *ext)
+{
+	static const uint64_t known_ext[] = {
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_UDP),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_TCP),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_SCTP),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_ESP),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_AH),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_L2TPV3),
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_PFCP),
+		/* NAT-T ESP */
+		RTE_BIT64(VIRTCHNL_PROTO_HDR_UDP) | RTE_BIT64(VIRTCHNL_PROTO_HDR_ESP),
+	};
+	const uint64_t l2 = RTE_BIT64(VIRTCHNL_PROTO_HDR_ETH) |
+			RTE_BIT64(VIRTCHNL_PROTO_HDR_S_VLAN);
+	const uint64_t ip4 = RTE_BIT64(VIRTCHNL_PROTO_HDR_IPV4);
+	const uint64_t ip6 = RTE_BIT64(VIRTCHNL_PROTO_HDR_IPV6);
+	const uint64_t ip = sig->hdrs & (ip4 | ip6);
+	uint64_t rest;
+	size_t i;
+
+	if (ip != ip4 && ip != ip6)
+		return false;
+
+	rest = sig->hdrs & ~(l2 | ip);
+	*ext = rest;
+	if (rest == 0)
+		return true;
+	for (i = 0; i < RTE_DIM(known_ext); i++) {
+		if (rest == known_ext[i])
+			return true;
+	}
+	return false;
+}
+
+/*
+ * GTP-U signatures are grouped by their extension header flavour (0 = any, 1 = uplink,
+ * 2 = downlink) and by inner L4 (0 = none, 1 = UDP, 2 = TCP). Returns false for non-GTP-U.
+ */
+static bool
+iavf_hash_sig_gtpu_class(const struct iavf_hash_sig *sig, int *flavour, int *l4)
+{
+	if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_GTPU_EH))
+		*flavour = 0;
+	else if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_UP))
+		*flavour = 1;
+	else if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_DWN))
+		*flavour = 2;
+	else
+		return false;
+
+	if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_UDP))
+		*l4 = 1;
+	else if (sig->hdrs & RTE_BIT64(VIRTCHNL_PROTO_HDR_TCP))
+		*l4 = 2;
+	else
+		*l4 = 0;
+	return true;
+}
+
+/*
+ * Build a signature from a virtchnl header list. A tunnel marker (GTP-U, or GRE/L2TPv2 when
+ * no field was selected up to that point) discards everything collected so far.
+ */
+static void
+iavf_hash_sig_init(const struct virtchnl_proto_hdrs *proto_hdrs, struct iavf_hash_sig *sig)
+{
+	bool ipv4_seen = false, ipv6_seen = false, gre_seen = false, selected = false;
+	int i;
+
+	memset(sig, 0, sizeof(*sig));
+
+	for (i = 0; i < proto_hdrs->count; i++) {
+		const struct virtchnl_proto_hdr *hdr = &proto_hdrs->proto_hdr[i];
+		bool marker = false;
+
+		if (hdr->field_selector != 0)
+			selected = true;
+
+		switch (hdr->type) {
+		case VIRTCHNL_PROTO_HDR_IPV4:
+			ipv4_seen |= !sig->tunneled;
+			break;
+		case VIRTCHNL_PROTO_HDR_IPV6:
+			ipv6_seen |= !sig->tunneled;
+			break;
+		case VIRTCHNL_PROTO_HDR_GTPU_IP:
+		case VIRTCHNL_PROTO_HDR_GTPU_EH:
+		case VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_DWN:
+		case VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_UP:
+			marker = true;
+			break;
+		case VIRTCHNL_PROTO_HDR_L2TPV2:
+		case VIRTCHNL_PROTO_HDR_GRE:
+			marker = !selected;
+			break;
+		default:
+			break;
+		}
+
+		if (marker) {
+			sig->tunneled = true;
+			sig->hdrs = 0;
+			sig->outer_ip = ipv4_seen ? 4 : (ipv6_seen ? 6 : 0);
+			sig->outer_gre = gre_seen && sig->outer_ip != 0;
+			gre_seen |= hdr->type == VIRTCHNL_PROTO_HDR_GRE;
+		}
+
+		sig->hdrs |= iavf_hash_sig_bit(hdr->type);
+
+		if (hdr->type == VIRTCHNL_PROTO_HDR_IPV4_FRAG &&
+				VIRTCHNL_TEST_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV4_FRAG_PKID))
+			sig->hdrs |= IAVF_HASH_SIG_FRAG_ID;
+		if (hdr->type == VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG &&
+				VIRTCHNL_TEST_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG_PKID))
+			sig->hdrs |= IAVF_HASH_SIG_FRAG_ID;
+	}
+}
+
+/* would registering `add` make the PF replace or evict the already registered `cur`? */
+static bool
+iavf_hash_sig_clash(const struct iavf_hash_sig *add, const struct iavf_hash_sig *cur)
+{
+	uint64_t add_ext, cur_ext;
+	int add_flavour, add_l4, cur_flavour, cur_l4;
+	int ip_ver = iavf_hash_sig_ip_ver(add);
+
+	if (add->hdrs == cur->hdrs && add->tunneled == cur->tunneled &&
+			add->outer_ip == cur->outer_ip && add->outer_gre == cur->outer_gre)
+		return true;
+
+	/* eviction only happens between configurations over the same IP version */
+	if (ip_ver == 0 || ip_ver != iavf_hash_sig_ip_ver(cur))
+		return false;
+
+	/* plain IP evicts IP combined with anything else */
+	if (iavf_hash_sig_ip_ext(add, &add_ext) && add_ext == 0 &&
+			iavf_hash_sig_ip_ext(cur, &cur_ext) && cur_ext != 0)
+		return true;
+
+	/* GTP-U: a "less specific" configuration evicts more specific ones */
+	if (iavf_hash_sig_gtpu_class(add, &add_flavour, &add_l4) &&
+			iavf_hash_sig_gtpu_class(cur, &cur_flavour, &cur_l4) &&
+			(add_flavour != cur_flavour || add_l4 != cur_l4) &&
+			(add_flavour == 0 || add_flavour == cur_flavour) &&
+			(add_l4 == 0 || add_l4 == cur_l4))
+		return true;
+
+	return false;
+}
+
+static int
+iavf_hash_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error)
+{
+	const struct iavf_hash_ctx *hash_ctx = (const struct iavf_hash_ctx *)ctx;
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+	struct virtchnl_rss_cfg *rss_cfg = &hash_flow->rss_cfg;
+	int ret;
+	uint64_t rss_type = hash_ctx->rss_type;
+	uint64_t processed_rss_type = 0;
+
+	rss_cfg->rss_algorithm = hash_ctx->rss_algorithm;
+
+	/* build protocol header buffer from what we matched */
+	ret = iavf_hash_build_proto_hdrs(hash_ctx, rss_cfg, rss_type, &processed_rss_type);
+	if (ret < 0) {
+		return rte_flow_error_set(error, EINVAL,
+			RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			"Unsupported pattern for RSS hash fields");
+	}
+
+	/*
+	 * we've populated the virtchnl buffer, now check if we have any RSS
+	 * flags left unprocessed
+	 */
+	if (processed_rss_type != rss_type) {
+		return rte_flow_error_set(error, EINVAL,
+			RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			"Unsupported RSS hash fields for given pattern");
+	}
+
+	iavf_hash_sig_init(&rss_cfg->proto_hdrs, &hash_flow->sig);
+
+	return 0;
+}
+
+static int
+iavf_hash_raw_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct iavf_hash_raw_ctx *raw_ctx = (const struct iavf_hash_raw_ctx *)ctx;
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+	struct virtchnl_rss_cfg *rss_cfg = &hash_flow->rss_cfg;
+
+	rss_cfg->rss_algorithm = raw_ctx->rss_algorithm;
+
+	/* raw patterns are opaque to us, so just directly copy the buffer */
+	rss_cfg->proto_hdrs.raw = raw_ctx->hdrs.raw;
+
+	return 0;
+}
+
+static bool
+iavf_rss_type_is_valid(enum rte_eth_hash_function rss_func, uint64_t rss_type)
+{
+	/*
+	 * There are several types of invalid RSS hash types:
+	 *
+	 * - Conflicting RSS hash types
+	 *
+	 * For example, specifying both generic IPv4 and specific TCP-over-IPv4
+	 * is invalid, because the two types cannot be matched at the same time.
+	 *
+	 * - Missing base types for modifier flags
+	 *
+	 * For example, modifier flags like SRC_ONLY must be accompanied by at
+	 * least one base type that makes sense with the modifier.
+	 *
+	 * - RSS hash types that are incompatible with selected RSS function
+	 *
+	 * For example, specifying L3/L4 SRC/DST_ONLY with SYMMETRIC_TOEPLITZ
+	 * is invalid, because the notion of "symmetric" hashing implies that
+	 * both SRC and DST are always used together.
+	 *
+	 * - RSS hash types that are not supported by the engine
+	 *
+	 * These are types that the hardware/driver simply does not support.
+	 *
+	 * - RSS hash attributes that mismatch the pattern
+	 *
+	 * For example, specifying L4 hash types when the pattern only
+	 * includes L3 headers is invalid.
+	 *
+	 * However, we do not need to check for *all* of these conditions here,
+	 * in fact we can limit ourselves to fairly small selection of invalid
+	 * combinations, as the rest of them will be implicitly checked later.
+	 *
+	 * For example, if the driver does not support a particular RSS type, or
+	 * if the user has requested something that wasn't in the pattern, the
+	 * processed RSS flags will simply not include those types, and the
+	 * mismatch will be detected when we compare requested vs processed
+	 * RSS types, rendering those invalid by definition.
+	 */
+	const uint64_t invalid_rss_combinations[] = {
+		/* can't match generic IP and specific IP */
+		RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_TCP,
+		RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_UDP,
+		RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_SCTP,
+		RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_NONFRAG_IPV6_TCP,
+		RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_NONFRAG_IPV6_UDP,
+		RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_NONFRAG_IPV6_SCTP,
+	};
+	/* if any of the left flags are present, one of flags on the right must also match */
+	const struct rss_type_requirement {
+		uint64_t requested;
+		uint64_t required;
+	} rss_type_requirements[] = {
+		{RTE_ETH_RSS_L2_SRC_ONLY | RTE_ETH_RSS_L2_DST_ONLY,	RTE_ETH_RSS_ETH},
+		{RTE_ETH_RSS_L3_SRC_ONLY | RTE_ETH_RSS_L3_DST_ONLY,	VALID_RSS_L3_L4},
+		{RTE_ETH_RSS_L4_SRC_ONLY | RTE_ETH_RSS_L4_DST_ONLY,	VALID_RSS_L4},
+		/* current ipv6 prefix only supports prefix 64 bits*/
+		{RTE_ETH_RSS_L3_PRE64,				VALID_RSS_IPV6},
+	};
+	/* symmetric toeplitz can't have these flags */
+	const uint64_t symmetric_toeplitz_invalid =
+		RTE_ETH_RSS_L3_SRC_ONLY | RTE_ETH_RSS_L3_DST_ONLY |
+		RTE_ETH_RSS_L4_SRC_ONLY | RTE_ETH_RSS_L4_DST_ONLY;
+	/* symmetric toeplitz is only valid for these flags */
+	const uint64_t symmetric_toeplitz_required =
+		RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_IPV6 |
+		RTE_ETH_RSS_FRAG_IPV4 | RTE_ETH_RSS_FRAG_IPV6 |
+		RTE_ETH_RSS_NONFRAG_IPV4_UDP | RTE_ETH_RSS_NONFRAG_IPV6_UDP |
+		RTE_ETH_RSS_NONFRAG_IPV4_TCP | RTE_ETH_RSS_NONFRAG_IPV6_TCP |
+		RTE_ETH_RSS_NONFRAG_IPV4_SCTP | RTE_ETH_RSS_NONFRAG_IPV6_SCTP;
+	size_t i;
+
+	for (i = 0; i < RTE_DIM(invalid_rss_combinations); i++) {
+		uint64_t combo = invalid_rss_combinations[i];
+		if ((rss_type & combo) == combo)
+			return false;
+	}
+
+	/* check requirements */
+	for (i = 0; i < RTE_DIM(rss_type_requirements); i++) {
+		const struct rss_type_requirement *req = &rss_type_requirements[i];
+
+		if ((rss_type & req->requested) && !(rss_type &req->required))
+			return false;
+	}
+
+	/**
+	 * Check if l3/l4 SRC/DST_ONLY is set for SYMMETRIC_TOEPLITZ
+	 * hash function.
+	 */
+	if (rss_func == RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ) {
+		if (rss_type & symmetric_toeplitz_invalid)
+			return false;
+
+		/* symmetric can only match on fields that have src/dst counterparts */
+		if (!(rss_type & symmetric_toeplitz_required))
+			return false;
+	}
+
+	return true;
+}
+
+static int
+iavf_hash_parse_action_check(const struct ci_flow_actions *actions,
+		const struct ci_flow_actions_check_param *param __rte_unused,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_action_rss *rss = actions->actions[0]->conf;
+
+	/* filter out unsupported RSS functions */
+	switch (rss->func) {
+	case RTE_ETH_HASH_FUNCTION_DEFAULT:
+	case RTE_ETH_HASH_FUNCTION_TOEPLITZ:
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ:
+		break;
+	default:
+		return rte_flow_error_set(error, ENOTSUP,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"Selected RSS hash function not supported");
+	}
+
+	if (rss->level != 0) {
+		return rte_flow_error_set(error, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+			"Nonzero RSS encapsulation level is not supported");
+	}
+
+	if (rss->key_len != 0) {
+		return rte_flow_error_set(error, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+			"RSS key is not supported");
+	}
+
+	if (rss->queue_num != 0) {
+		return rte_flow_error_set(error, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+			"RSS queue region is not supported");
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_parse_rss_action(const struct rte_flow_action *actions,
+		const struct rte_flow_attr *attr,
+		const struct rte_flow_action_rss **rss,
+		struct rte_flow_error *error)
+{
+	struct ci_flow_actions parsed_actions = {0};
+	struct ci_flow_actions_check_param param = {
+		.allowed_types = (enum rte_flow_action_type[]){
+			RTE_FLOW_ACTION_TYPE_RSS,
+			RTE_FLOW_ACTION_TYPE_END
+		},
+		.max_actions = 1,
+		.check = iavf_hash_parse_action_check,
+	};
+	int ret;
+
+	ret = ci_flow_check_attr(attr, NULL, error);
+	if (ret)
+		return ret;
+
+	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
+	if (ret)
+		return ret;
+
+	*rss = parsed_actions.actions[0]->conf;
+
+	return 0;
+}
+
+static enum virtchnl_rss_algorithm
+iavf_hash_rss_algorithm(const struct rte_flow_action_rss *rss)
+{
+	return rss->func == RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ ?
+		VIRTCHNL_RSS_ALG_TOEPLITZ_SYMMETRIC :
+		VIRTCHNL_RSS_ALG_TOEPLITZ_ASYMMETRIC;
+}
+
+static int
+iavf_hash_ctx_init(const struct rte_flow_action *actions,
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_hash_ctx *hash_ctx = (struct iavf_hash_ctx *)ctx;
+	const struct rte_flow_action_rss *rss;
+	int ret;
+
+	ret = iavf_hash_parse_rss_action(actions, attr, &rss, error);
+	if (ret)
+		return ret;
+
+	/*
+	 * Normalize RSS types: if both SRC_ONLY and DST_ONLY of the same level
+	 * are set simultaneously, cancel them out (treat as "use both ends").
+	 */
+	hash_ctx->rss_type = rte_eth_rss_hf_refine(rss->types);
+	hash_ctx->rss_algorithm = iavf_hash_rss_algorithm(rss);
+
+	if (!iavf_rss_type_is_valid(rss->func, hash_ctx->rss_type)) {
+		return rte_flow_error_set(error, ENOTSUP,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"Invalid RSS type");
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_raw_ctx_init(const struct rte_flow_action *actions,
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_hash_raw_ctx *raw_ctx = (struct iavf_hash_raw_ctx *)ctx;
+	const struct rte_flow_action_rss *rss;
+	int ret;
+
+	ret = iavf_hash_parse_rss_action(actions, attr, &rss, error);
+	if (ret)
+		return ret;
+
+	/* testpmd populates RSS types by default, so ignore rather than reject them */
+	if (rss->types != 0)
+		PMD_DRV_LOG(DEBUG, "Ignoring RSS types 0x%" PRIx64 " for raw pattern", rss->types);
+
+	raw_ctx->rss_algorithm = iavf_hash_rss_algorithm(rss);
+
+	return 0;
+}
+
+static int
+iavf_hash_flow_register(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_hash_priv *priv = flow->engine_priv;
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+	struct iavf_hash_flow *cur;
+
+	TAILQ_FOREACH(cur, &priv->flows, next) {
+		if (iavf_hash_sig_clash(&hash_flow->sig, &cur->sig)) {
+			return rte_flow_error_set(error, EEXIST,
+					RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+					"RSS configuration conflicts with an existing one");
+		}
+	}
+	TAILQ_INSERT_TAIL(&priv->flows, hash_flow, next);
+
+	return 0;
+}
+
+static int
+iavf_hash_flow_unregister(struct ci_flow *flow, struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_priv *priv = flow->engine_priv;
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+
+	TAILQ_REMOVE(&priv->flows, hash_flow, next);
+
+	return 0;
+}
+
+static int
+iavf_hash_raw_flow_register(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_hash_raw_priv *priv = flow->engine_priv;
+
+	if (priv->registered) {
+		return rte_flow_error_set(error, EEXIST,
+				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+				"Raw RSS configuration already exists");
+	}
+	priv->registered = true;
+
+	return 0;
+}
+
+static int
+iavf_hash_raw_flow_unregister(struct ci_flow *flow, struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_hash_raw_priv *priv = flow->engine_priv;
+
+	priv->registered = false;
+
+	return 0;
+}
+
+static int
+iavf_hash_flow_install(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+	struct virtchnl_rss_cfg *rss_cfg = &hash_flow->rss_cfg;
+	int ret;
+
+	ret = iavf_add_del_rss_cfg(adapter, rss_cfg, true);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Failed to add RSS configuration to hardware");
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_flow_uninstall(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_hash_flow *hash_flow = (struct iavf_hash_flow *)flow;
+	struct virtchnl_rss_cfg *rss_cfg = &hash_flow->rss_cfg;
+	int ret;
+
+	ret = iavf_add_del_rss_cfg(adapter, rss_cfg, false);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Failed to remove RSS configuration from hardware");
+	}
+
+	return 0;
+}
+
+static int
+iavf_hash_engine_init(const struct ci_flow_engine *engine __rte_unused,
+		struct rte_eth_dev_data *dev_data,
+		void *priv)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev_data->dev_private);
+	struct iavf_hash_priv *hash_priv = priv;
+
+	if ((adapter->vf.vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_ADV_RSS_PF) == 0)
+		return -ENOTSUP;
+
+	TAILQ_INIT(&hash_priv->flows);
+
+	return 0;
+}
+
+static int
+iavf_hash_raw_engine_init(const struct ci_flow_engine *engine __rte_unused,
+		struct rte_eth_dev_data *dev_data,
+		void *priv)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev_data->dev_private);
+	struct iavf_hash_raw_priv *raw_priv = priv;
+
+	if ((adapter->vf.vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_ADV_RSS_PF) == 0)
+		return -ENOTSUP;
+
+	raw_priv->registered = false;
+
+	return 0;
+}
+
+/*
+ * Symmetric hashing is configured per profile by the PF, so mixing symmetric
+ * and asymmetric flows is fine as long as they do not share a profile, which
+ * flow registration already prevents.
+ */
+static const struct ci_flow_engine_ops iavf_hash_ops = {
+	.engine_init = iavf_hash_engine_init,
+	.ctx_init = iavf_hash_ctx_init,
+	.ctx_to_flow = iavf_hash_ctx_to_flow,
+	.flow_register = iavf_hash_flow_register,
+	.flow_unregister = iavf_hash_flow_unregister,
+	.flow_install = iavf_hash_flow_install,
+	.flow_uninstall = iavf_hash_flow_uninstall,
+};
+
+const struct ci_flow_engine iavf_hash_engine = {
+	.name = "iavf_hash",
+	.ctx_size = sizeof(struct iavf_hash_ctx),
+	.flow_size = sizeof(struct iavf_hash_flow),
+	.priv_size = sizeof(struct iavf_hash_priv),
+	.ops = &iavf_hash_ops,
+	.graph = &iavf_hash_graph,
+};
+
+static const struct ci_flow_engine_ops iavf_hash_raw_ops = {
+	.engine_init = iavf_hash_raw_engine_init,
+	.ctx_init = iavf_hash_raw_ctx_init,
+	.ctx_to_flow = iavf_hash_raw_ctx_to_flow,
+	.flow_register = iavf_hash_raw_flow_register,
+	.flow_unregister = iavf_hash_raw_flow_unregister,
+	.flow_install = iavf_hash_flow_install,
+	.flow_uninstall = iavf_hash_flow_uninstall,
+};
+
+const struct ci_flow_engine iavf_hash_raw_engine = {
+	.name = "iavf_hash_raw",
+	.ctx_size = sizeof(struct iavf_hash_raw_ctx),
+	.flow_size = sizeof(struct iavf_hash_flow),
+	.priv_size = sizeof(struct iavf_hash_raw_priv),
+	.ops = &iavf_hash_raw_ops,
+	.graph = &iavf_hash_raw_graph,
+};
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 5e20a4d3af..2f16932a09 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -23,6 +23,8 @@
 
 const struct ci_flow_engine_list iavf_flow_engine_list = {
 	{
+		&iavf_hash_engine,
+		&iavf_hash_raw_engine,
 		&iavf_fsub_engine,
 		&iavf_crypto_sa_engine,
 		&iavf_crypto_sa_pattern_engine,
@@ -1833,7 +1835,6 @@ iavf_flow_init(struct iavf_adapter *ad)
 		return -ENOTSUP;
 
 	TAILQ_INIT(&vf->flow_list);
-	TAILQ_INIT(&vf->rss_parser_list);
 	TAILQ_INIT(&vf->dist_parser_list);
 	rte_spinlock_init(&vf->flow_ops_lock);
 
@@ -1883,11 +1884,6 @@ iavf_flow_uninit(struct iavf_adapter *ad)
 	}
 
 	/* Cleanup parser list */
-	while ((p_parser = TAILQ_FIRST(&vf->rss_parser_list))) {
-		TAILQ_REMOVE(&vf->rss_parser_list, p_parser, node);
-		rte_free(p_parser);
-	}
-
 	while ((p_parser = TAILQ_FIRST(&vf->dist_parser_list))) {
 		TAILQ_REMOVE(&vf->dist_parser_list, p_parser, node);
 		rte_free(p_parser);
@@ -1909,10 +1905,7 @@ iavf_register_parser(struct iavf_flow_parser *parser,
 	}
 	parser_node->parser = parser;
 
-	if (parser->engine->type == IAVF_FLOW_ENGINE_HASH) {
-		list = &vf->rss_parser_list;
-		TAILQ_INSERT_TAIL(list, parser_node, node);
-	} else if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR) {
+	if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR) {
 		list = &vf->dist_parser_list;
 		TAILQ_INSERT_HEAD(list, parser_node, node);
 	} else {
@@ -1931,9 +1924,7 @@ iavf_unregister_parser(struct iavf_flow_parser *parser,
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 	void *temp;
 
-	if (parser->engine->type == IAVF_FLOW_ENGINE_HASH)
-		list = &vf->rss_parser_list;
-	else if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR)
+	if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR)
 		list = &vf->dist_parser_list;
 
 	if (list == NULL)
@@ -2172,11 +2163,6 @@ iavf_flow_process_filter(struct rte_eth_dev *dev,
 		return -rte_errno;
 	}
 
-	*engine = iavf_parse_engine(ad, flow, &vf->rss_parser_list,
-				    attr, pattern, actions, error);
-	if (*engine)
-		return 0;
-
 	*engine = iavf_parse_engine(ad, flow, &vf->dist_parser_list,
 				    attr, pattern, actions, error);
 	if (*engine)
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index 13acba4ab4..89ee538e24 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -9,6 +9,9 @@
 
 #include "../common/flow_engine.h"
 
+#define IAVF_GTPU_EH_DWLINK 0
+#define IAVF_GTPU_EH_UPLINK 1
+
 /* protocol */
 
 #define IAVF_PROT_MAC_INNER         (1ULL << 1)
@@ -186,6 +189,8 @@ extern const struct ci_flow_engine iavf_crypto_sa_engine;
 extern const struct ci_flow_engine iavf_crypto_sa_pattern_engine;
 extern const struct ci_flow_engine iavf_crypto_sp_engine;
 extern const struct ci_flow_engine iavf_fsub_engine;
+extern const struct ci_flow_engine iavf_hash_engine;
+extern const struct ci_flow_engine iavf_hash_raw_engine;
 
 /* raw pattern */
 extern enum rte_flow_item_type iavf_pattern_raw[];
@@ -485,7 +490,6 @@ typedef int (*parse_pattern_action_t)(struct iavf_adapter *ad,
 enum iavf_flow_engine_type {
 	IAVF_FLOW_ENGINE_NONE = 0,
 	IAVF_FLOW_ENGINE_FDIR,
-	IAVF_FLOW_ENGINE_HASH,
 	IAVF_FLOW_ENGINE_MAX,
 };
 
diff --git a/drivers/net/intel/iavf/iavf_hash.c b/drivers/net/intel/iavf/iavf_hash.c
index c079511898..4417e7e656 100644
--- a/drivers/net/intel/iavf/iavf_hash.c
+++ b/drivers/net/intel/iavf/iavf_hash.c
@@ -21,85 +21,15 @@
 
 #include "iavf_log.h"
 #include "iavf.h"
-#include "iavf_generic_flow.h"
 #include "../common/flow_check.h"
 
-#define IAVF_PHINT_NONE				0
-#define IAVF_PHINT_GTPU				BIT_ULL(0)
-#define IAVF_PHINT_GTPU_EH			BIT_ULL(1)
-#define	IAVF_PHINT_GTPU_EH_DWN			BIT_ULL(2)
-#define	IAVF_PHINT_GTPU_EH_UP			BIT_ULL(3)
-#define IAVF_PHINT_OUTER_IPV4			BIT_ULL(4)
-#define IAVF_PHINT_OUTER_IPV6			BIT_ULL(5)
-#define IAVF_PHINT_GRE				BIT_ULL(6)
-/* the second IP header of GTPoGRE */
-#define IAVF_PHINT_MID_IPV4			BIT_ULL(7)
-#define IAVF_PHINT_MID_IPV6			BIT_ULL(8)
-/* L2TPv2 */
-#define IAVF_PHINT_L2TPV2			BIT_ULL(9)
-#define IAVF_PHINT_L2TPV2_LEN			BIT_ULL(10)
-/* Raw */
-#define IAVF_PHINT_RAW				BIT_ULL(11)
-
-#define IAVF_PHINT_GTPU_MSK	(IAVF_PHINT_GTPU	| \
-				 IAVF_PHINT_GTPU_EH	| \
-				 IAVF_PHINT_GTPU_EH_DWN	| \
-				 IAVF_PHINT_GTPU_EH_UP)
-
-#define IAVF_PHINT_LAYERS_MSK	(IAVF_PHINT_OUTER_IPV4	| \
-				 IAVF_PHINT_OUTER_IPV6)
-
-#define IAVF_GTPU_EH_DWNLINK	0
-#define IAVF_GTPU_EH_UPLINK	1
-
-struct iavf_hash_match_type {
-	uint64_t hash_type;
-	struct virtchnl_proto_hdrs *proto_hdrs;
-	uint64_t pattern_hint;
-};
-
-struct iavf_hash_flow_cfg {
-	struct virtchnl_rss_cfg *rss_cfg;
-	bool simple_xor;
-};
-
-static int
-iavf_hash_init(struct iavf_adapter *ad);
-static int
-iavf_hash_create(struct iavf_adapter *ad, struct rte_flow *flow, void *meta,
-		 struct rte_flow_error *error);
-static int
-iavf_hash_destroy(struct iavf_adapter *ad, struct rte_flow *flow,
-		  struct rte_flow_error *error);
-static void
-iavf_hash_uninit_parser(struct iavf_adapter *ad);
-static int
-iavf_hash_parse_pattern_action(struct iavf_adapter *ad,
-			       struct iavf_pattern_match_item *array,
-			       uint32_t array_len,
-			       const struct rte_flow_item pattern[],
-			       const struct rte_flow_action actions[],
-			       const struct rte_flow_attr *attr,
-			       void **meta,
-			       struct rte_flow_error *error);
-
 #define FIELD_SELECTOR(proto_hdr_field) \
 		(1UL << ((proto_hdr_field) & PROTO_HDR_FIELD_MASK))
 #define BUFF_NOUSED			0
 
-#define proto_hdr_eth { \
-	VIRTCHNL_PROTO_HDR_ETH, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_ETH_SRC) | \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_ETH_DST), {BUFF_NOUSED} }
-
-#define proto_hdr_svlan { \
-	VIRTCHNL_PROTO_HDR_S_VLAN, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_S_VLAN_ID), {BUFF_NOUSED} }
-
-#define proto_hdr_cvlan { \
-	VIRTCHNL_PROTO_HDR_C_VLAN, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_C_VLAN_ID), {BUFF_NOUSED} }
-
+/*
+ * Templates for default RSS functions
+ */
 #define proto_hdr_ipv4 { \
 	VIRTCHNL_PROTO_HDR_IPV4, \
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_IPV4_SRC) | \
@@ -116,10 +46,6 @@ iavf_hash_parse_pattern_action(struct iavf_adapter *ad,
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_IPV6_SRC) | \
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_IPV6_DST), {BUFF_NOUSED} }
 
-#define proto_hdr_ipv6_frag { \
-	VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG_PKID), {BUFF_NOUSED} }
-
 #define proto_hdr_ipv6_with_prot { \
 	VIRTCHNL_PROTO_HDR_IPV6, \
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_IPV6_SRC) | \
@@ -141,97 +67,9 @@ iavf_hash_parse_pattern_action(struct iavf_adapter *ad,
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_SCTP_SRC_PORT) | \
 	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_SCTP_DST_PORT), {BUFF_NOUSED} }
 
-#define proto_hdr_esp { \
-	VIRTCHNL_PROTO_HDR_ESP, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_ESP_SPI), {BUFF_NOUSED} }
-
-#define proto_hdr_ah { \
-	VIRTCHNL_PROTO_HDR_AH, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_AH_SPI), {BUFF_NOUSED} }
-
-#define proto_hdr_l2tpv3 { \
-	VIRTCHNL_PROTO_HDR_L2TPV3, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_L2TPV3_SESS_ID), {BUFF_NOUSED} }
-
-#define proto_hdr_pfcp { \
-	VIRTCHNL_PROTO_HDR_PFCP, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_PFCP_SEID), {BUFF_NOUSED} }
-
-#define proto_hdr_gtpc { \
-	VIRTCHNL_PROTO_HDR_GTPC, 0, {BUFF_NOUSED} }
-
-#define proto_hdr_ecpri { \
-	VIRTCHNL_PROTO_HDR_ECPRI, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_ECPRI_PC_RTC_ID), {BUFF_NOUSED} }
-
-#define proto_hdr_l2tpv2 { \
-	VIRTCHNL_PROTO_HDR_L2TPV2, \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_L2TPV2_SESS_ID) | \
-	FIELD_SELECTOR(VIRTCHNL_PROTO_HDR_L2TPV2_LEN_SESS_ID), {BUFF_NOUSED} }
-
-#define proto_hdr_ppp { \
-	VIRTCHNL_PROTO_HDR_PPP, 0, {BUFF_NOUSED} }
-
 #define TUNNEL_LEVEL_OUTER		0
 #define TUNNEL_LEVEL_INNER		1
 
-/* proto_hdrs template */
-struct virtchnl_proto_hdrs outer_ipv4_tmplt = {
-	TUNNEL_LEVEL_OUTER, 4,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan, proto_hdr_ipv4}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv4_udp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan,
-	  proto_hdr_ipv4_with_prot,
-	  proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv4_tcp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan,
-	  proto_hdr_ipv4_with_prot,
-	  proto_hdr_tcp}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv4_sctp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan, proto_hdr_ipv4,
-	  proto_hdr_sctp}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv6_tmplt = {
-	TUNNEL_LEVEL_OUTER, 4,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan, proto_hdr_ipv6}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv6_frag_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan,
-	  proto_hdr_ipv6, proto_hdr_ipv6_frag}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv6_udp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan,
-	  proto_hdr_ipv6_with_prot,
-	  proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv6_tcp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan,
-	  proto_hdr_ipv6_with_prot,
-	  proto_hdr_tcp}}
-};
-
-struct virtchnl_proto_hdrs outer_ipv6_sctp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth, proto_hdr_svlan, proto_hdr_cvlan, proto_hdr_ipv6,
-	  proto_hdr_sctp}}
-};
-
 struct virtchnl_proto_hdrs inner_ipv4_tmplt = {
 	TUNNEL_LEVEL_INNER, 1, {{proto_hdr_ipv4}}
 };
@@ -244,30 +82,6 @@ struct virtchnl_proto_hdrs inner_ipv4_tcp_tmplt = {
 	TUNNEL_LEVEL_INNER, 2, {{proto_hdr_ipv4_with_prot, proto_hdr_tcp}}
 };
 
-struct virtchnl_proto_hdrs second_inner_ipv4_tmplt = {
-	2, 1, {{proto_hdr_ipv4}}
-};
-
-struct virtchnl_proto_hdrs second_inner_ipv4_udp_tmplt = {
-	2, 2, {{proto_hdr_ipv4_with_prot, proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs second_inner_ipv4_tcp_tmplt = {
-	2, 2, {{proto_hdr_ipv4_with_prot, proto_hdr_tcp}}
-};
-
-struct virtchnl_proto_hdrs second_inner_ipv6_tmplt = {
-	2, 1, {{proto_hdr_ipv6}}
-};
-
-struct virtchnl_proto_hdrs second_inner_ipv6_udp_tmplt = {
-	2, 2, {{proto_hdr_ipv6_with_prot, proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs second_inner_ipv6_tcp_tmplt = {
-	2, 2, {{proto_hdr_ipv6_with_prot, proto_hdr_tcp}}
-};
-
 struct virtchnl_proto_hdrs inner_ipv4_sctp_tmplt = {
 	TUNNEL_LEVEL_INNER, 2, {{proto_hdr_ipv4, proto_hdr_sctp}}
 };
@@ -288,405 +102,6 @@ struct virtchnl_proto_hdrs inner_ipv6_sctp_tmplt = {
 	TUNNEL_LEVEL_INNER, 2, {{proto_hdr_ipv6, proto_hdr_sctp}}
 };
 
-struct virtchnl_proto_hdrs ipv4_esp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv4, proto_hdr_esp}}
-};
-
-struct virtchnl_proto_hdrs ipv4_udp_esp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 3,
-	{{proto_hdr_ipv4, proto_hdr_udp, proto_hdr_esp}}
-};
-
-struct virtchnl_proto_hdrs ipv4_ah_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv4, proto_hdr_ah}}
-};
-
-struct virtchnl_proto_hdrs ipv6_esp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv6, proto_hdr_esp}}
-};
-
-struct virtchnl_proto_hdrs ipv6_udp_esp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 3,
-	{{proto_hdr_ipv6, proto_hdr_udp, proto_hdr_esp}}
-};
-
-struct virtchnl_proto_hdrs ipv6_ah_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv6, proto_hdr_ah}}
-};
-
-struct virtchnl_proto_hdrs ipv4_l2tpv3_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv4, proto_hdr_l2tpv3}}
-};
-
-struct virtchnl_proto_hdrs ipv6_l2tpv3_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv6, proto_hdr_l2tpv3}}
-};
-
-struct virtchnl_proto_hdrs ipv4_pfcp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv4, proto_hdr_pfcp}}
-};
-
-struct virtchnl_proto_hdrs ipv6_pfcp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_ipv6, proto_hdr_pfcp}}
-};
-
-struct virtchnl_proto_hdrs ipv4_udp_gtpc_tmplt = {
-	TUNNEL_LEVEL_OUTER, 3,
-	{{proto_hdr_ipv4, proto_hdr_udp, proto_hdr_gtpc}}
-};
-
-struct virtchnl_proto_hdrs ipv6_udp_gtpc_tmplt = {
-	TUNNEL_LEVEL_OUTER, 3,
-	{{proto_hdr_ipv6, proto_hdr_udp, proto_hdr_gtpc}}
-};
-
-struct virtchnl_proto_hdrs eth_ecpri_tmplt = {
-	TUNNEL_LEVEL_OUTER, 2, {{proto_hdr_eth, proto_hdr_ecpri}}
-};
-
-struct virtchnl_proto_hdrs ipv4_ecpri_tmplt = {
-	TUNNEL_LEVEL_OUTER, 3,
-	{{proto_hdr_ipv4, proto_hdr_udp, proto_hdr_ecpri}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv4_tmplt = {
-	TUNNEL_LEVEL_INNER, 3,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv4}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv6_tmplt = {
-	TUNNEL_LEVEL_INNER, 3,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv6}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv4_udp_tmplt = {
-	TUNNEL_LEVEL_INNER, 4,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv4_with_prot,
-	  proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv4_tcp_tmplt = {
-	TUNNEL_LEVEL_INNER, 4,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv4_with_prot,
-	  proto_hdr_tcp}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv6_udp_tmplt = {
-	TUNNEL_LEVEL_INNER, 4,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv6_with_prot,
-	  proto_hdr_udp}}
-};
-
-struct virtchnl_proto_hdrs udp_l2tpv2_ppp_ipv6_tcp_tmplt = {
-	TUNNEL_LEVEL_INNER, 4,
-	{{proto_hdr_l2tpv2,
-	  proto_hdr_ppp,
-	  proto_hdr_ipv6_with_prot,
-	  proto_hdr_tcp}}
-
-};
-
-struct virtchnl_proto_hdrs ipv4_l2tpv2_tmplt = {
-	TUNNEL_LEVEL_OUTER, 4,
-	{{proto_hdr_eth,
-	  proto_hdr_ipv4,
-	  proto_hdr_udp,
-	  proto_hdr_l2tpv2}}
-};
-
-struct virtchnl_proto_hdrs ipv6_l2tpv2_tmplt = {
-	TUNNEL_LEVEL_OUTER, 4,
-	{{proto_hdr_eth,
-	  proto_hdr_ipv6,
-	  proto_hdr_udp,
-	  proto_hdr_l2tpv2}}
-};
-
-struct virtchnl_proto_hdrs ipv4_l2tpv2_ppp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth,
-	  proto_hdr_ipv4,
-	  proto_hdr_udp,
-	  proto_hdr_l2tpv2,
-	  proto_hdr_ppp}}
-};
-
-struct virtchnl_proto_hdrs ipv6_l2tpv2_ppp_tmplt = {
-	TUNNEL_LEVEL_OUTER, 5,
-	{{proto_hdr_eth,
-	  proto_hdr_ipv6,
-	  proto_hdr_udp,
-	  proto_hdr_l2tpv2,
-	  proto_hdr_ppp}}
-};
-
-/* rss type super set */
-
-/* IPv4 outer */
-#define IAVF_RSS_TYPE_OUTER_IPV4	(RTE_ETH_RSS_ETH | RTE_ETH_RSS_IPV4 | \
-					 RTE_ETH_RSS_FRAG_IPV4 | \
-					 RTE_ETH_RSS_IPV4_CHKSUM)
-#define IAVF_RSS_TYPE_OUTER_IPV4_UDP	(IAVF_RSS_TYPE_OUTER_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_UDP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-#define IAVF_RSS_TYPE_OUTER_IPV4_TCP	(IAVF_RSS_TYPE_OUTER_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_TCP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-#define IAVF_RSS_TYPE_OUTER_IPV4_SCTP	(IAVF_RSS_TYPE_OUTER_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_SCTP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-/* IPv6 outer */
-#define IAVF_RSS_TYPE_OUTER_IPV6	(RTE_ETH_RSS_ETH | RTE_ETH_RSS_IPV6)
-#define IAVF_RSS_TYPE_OUTER_IPV6_FRAG	(IAVF_RSS_TYPE_OUTER_IPV6 | \
-					 RTE_ETH_RSS_FRAG_IPV6)
-#define IAVF_RSS_TYPE_OUTER_IPV6_UDP	(IAVF_RSS_TYPE_OUTER_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_UDP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-#define IAVF_RSS_TYPE_OUTER_IPV6_TCP	(IAVF_RSS_TYPE_OUTER_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_TCP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-#define IAVF_RSS_TYPE_OUTER_IPV6_SCTP	(IAVF_RSS_TYPE_OUTER_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_SCTP | \
-					 RTE_ETH_RSS_L4_CHKSUM)
-/* VLAN IPV4 */
-#define IAVF_RSS_TYPE_VLAN_IPV4		(IAVF_RSS_TYPE_OUTER_IPV4 | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV4_UDP	(IAVF_RSS_TYPE_OUTER_IPV4_UDP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV4_TCP	(IAVF_RSS_TYPE_OUTER_IPV4_TCP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV4_SCTP	(IAVF_RSS_TYPE_OUTER_IPV4_SCTP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-/* VLAN IPv6 */
-#define IAVF_RSS_TYPE_VLAN_IPV6		(IAVF_RSS_TYPE_OUTER_IPV6 | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV6_FRAG	(IAVF_RSS_TYPE_OUTER_IPV6_FRAG | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV6_UDP	(IAVF_RSS_TYPE_OUTER_IPV6_UDP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV6_TCP	(IAVF_RSS_TYPE_OUTER_IPV6_TCP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-#define IAVF_RSS_TYPE_VLAN_IPV6_SCTP	(IAVF_RSS_TYPE_OUTER_IPV6_SCTP | \
-					 RTE_ETH_RSS_S_VLAN | RTE_ETH_RSS_C_VLAN)
-/* IPv4 inner */
-#define IAVF_RSS_TYPE_INNER_IPV4	RTE_ETH_RSS_IPV4
-#define IAVF_RSS_TYPE_INNER_IPV4_UDP	(RTE_ETH_RSS_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_UDP)
-#define IAVF_RSS_TYPE_INNER_IPV4_TCP	(RTE_ETH_RSS_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_TCP)
-#define IAVF_RSS_TYPE_INNER_IPV4_SCTP	(RTE_ETH_RSS_IPV4 | \
-					 RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
-/* IPv6 inner */
-#define IAVF_RSS_TYPE_INNER_IPV6	RTE_ETH_RSS_IPV6
-#define IAVF_RSS_TYPE_INNER_IPV6_UDP	(RTE_ETH_RSS_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_UDP)
-#define IAVF_RSS_TYPE_INNER_IPV6_TCP	(RTE_ETH_RSS_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_TCP)
-#define IAVF_RSS_TYPE_INNER_IPV6_SCTP	(RTE_ETH_RSS_IPV6 | \
-					 RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
-/* GTPU IPv4 */
-#define IAVF_RSS_TYPE_GTPU_IPV4		(IAVF_RSS_TYPE_INNER_IPV4 | \
-					 RTE_ETH_RSS_GTPU)
-#define IAVF_RSS_TYPE_GTPU_IPV4_UDP	(IAVF_RSS_TYPE_INNER_IPV4_UDP | \
-					 RTE_ETH_RSS_GTPU)
-#define IAVF_RSS_TYPE_GTPU_IPV4_TCP	(IAVF_RSS_TYPE_INNER_IPV4_TCP | \
-					 RTE_ETH_RSS_GTPU)
-/* GTPU IPv6 */
-#define IAVF_RSS_TYPE_GTPU_IPV6		(IAVF_RSS_TYPE_INNER_IPV6 | \
-					 RTE_ETH_RSS_GTPU)
-#define IAVF_RSS_TYPE_GTPU_IPV6_UDP	(IAVF_RSS_TYPE_INNER_IPV6_UDP | \
-					 RTE_ETH_RSS_GTPU)
-#define IAVF_RSS_TYPE_GTPU_IPV6_TCP	(IAVF_RSS_TYPE_INNER_IPV6_TCP | \
-					 RTE_ETH_RSS_GTPU)
-/* ESP, AH, L2TPV3 and PFCP */
-#define IAVF_RSS_TYPE_IPV4_ESP		(RTE_ETH_RSS_ESP | RTE_ETH_RSS_IPV4)
-#define IAVF_RSS_TYPE_IPV4_AH		(RTE_ETH_RSS_AH | RTE_ETH_RSS_IPV4)
-#define IAVF_RSS_TYPE_IPV6_ESP		(RTE_ETH_RSS_ESP | RTE_ETH_RSS_IPV6)
-#define IAVF_RSS_TYPE_IPV6_AH		(RTE_ETH_RSS_AH | RTE_ETH_RSS_IPV6)
-#define IAVF_RSS_TYPE_IPV4_L2TPV3	(RTE_ETH_RSS_L2TPV3 | RTE_ETH_RSS_IPV4)
-#define IAVF_RSS_TYPE_IPV6_L2TPV3	(RTE_ETH_RSS_L2TPV3 | RTE_ETH_RSS_IPV6)
-#define IAVF_RSS_TYPE_IPV4_PFCP		(RTE_ETH_RSS_PFCP | RTE_ETH_RSS_IPV4)
-#define IAVF_RSS_TYPE_IPV6_PFCP		(RTE_ETH_RSS_PFCP | RTE_ETH_RSS_IPV6)
-
-/* L2TPv2 */
-#define IAVF_RSS_TYPE_ETH_L2TPV2	(RTE_ETH_RSS_ETH | RTE_ETH_RSS_L2TPV2)
-
-/**
- * Supported pattern for hash.
- * The first member is pattern item type,
- * the second member is input set mask,
- * the third member is virtchnl_proto_hdrs template
- */
-static struct iavf_pattern_match_item iavf_hash_pattern_list[] = {
-	/* IPv4 */
-	{iavf_pattern_raw,				IAVF_INSET_NONE,		NULL},
-	{iavf_pattern_eth_ipv4,				IAVF_RSS_TYPE_OUTER_IPV4,	&outer_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_udp,			IAVF_RSS_TYPE_OUTER_IPV4_UDP,	&outer_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_tcp,			IAVF_RSS_TYPE_OUTER_IPV4_TCP,	&outer_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_sctp,			IAVF_RSS_TYPE_OUTER_IPV4_SCTP,	&outer_ipv4_sctp_tmplt},
-	{iavf_pattern_eth_vlan_ipv4,			IAVF_RSS_TYPE_VLAN_IPV4,	&outer_ipv4_tmplt},
-	{iavf_pattern_eth_vlan_ipv4_udp,		IAVF_RSS_TYPE_VLAN_IPV4_UDP,	&outer_ipv4_udp_tmplt},
-	{iavf_pattern_eth_vlan_ipv4_tcp,		IAVF_RSS_TYPE_VLAN_IPV4_TCP,	&outer_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_vlan_ipv4_sctp,		IAVF_RSS_TYPE_VLAN_IPV4_SCTP,	&outer_ipv4_sctp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu,			RTE_ETH_RSS_IPV4,			&outer_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_udp,		IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_tcp,		IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4,		IAVF_RSS_TYPE_GTPU_IPV4,	&second_inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_udp,	IAVF_RSS_TYPE_GTPU_IPV4_UDP,	&second_inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_tcp,	IAVF_RSS_TYPE_GTPU_IPV4_TCP,	&second_inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_esp,			IAVF_RSS_TYPE_IPV4_ESP,		&ipv4_esp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_esp,			IAVF_RSS_TYPE_IPV4_ESP,		&ipv4_udp_esp_tmplt},
-	{iavf_pattern_eth_ipv4_ah,			IAVF_RSS_TYPE_IPV4_AH,		&ipv4_ah_tmplt},
-	{iavf_pattern_eth_ipv4_l2tpv3,			IAVF_RSS_TYPE_IPV4_L2TPV3,	&ipv4_l2tpv3_tmplt},
-	{iavf_pattern_eth_ipv4_pfcp,			IAVF_RSS_TYPE_IPV4_PFCP,	&ipv4_pfcp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpc,			RTE_ETH_RSS_IPV4,			&ipv4_udp_gtpc_tmplt},
-	{iavf_pattern_eth_ecpri,			RTE_ETH_RSS_ECPRI,			&eth_ecpri_tmplt},
-	{iavf_pattern_eth_ipv4_ecpri,			RTE_ETH_RSS_ECPRI,			&ipv4_ecpri_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4,		IAVF_RSS_TYPE_INNER_IPV4,	&inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4,		IAVF_RSS_TYPE_INNER_IPV4, &inner_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_tcp,	IAVF_RSS_TYPE_INNER_IPV4_TCP, &inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_tcp,	IAVF_RSS_TYPE_INNER_IPV4_TCP, &inner_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_udp,	IAVF_RSS_TYPE_INNER_IPV4_UDP, &inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_udp,	IAVF_RSS_TYPE_INNER_IPV4_UDP, &inner_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2,		IAVF_RSS_TYPE_ETH_L2TPV2,	&ipv4_l2tpv2_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp,		IAVF_RSS_TYPE_ETH_L2TPV2,	&ipv4_l2tpv2_ppp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4,	IAVF_RSS_TYPE_INNER_IPV4,	&udp_l2tpv2_ppp_ipv4_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_udp,	IAVF_RSS_TYPE_INNER_IPV4_UDP,	&udp_l2tpv2_ppp_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_tcp,	IAVF_RSS_TYPE_INNER_IPV4_TCP,	&udp_l2tpv2_ppp_ipv4_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4,	IAVF_RSS_TYPE_INNER_IPV4,	&udp_l2tpv2_ppp_ipv4_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_udp,	IAVF_RSS_TYPE_INNER_IPV4_UDP,	&udp_l2tpv2_ppp_ipv4_udp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_tcp,	IAVF_RSS_TYPE_INNER_IPV4_TCP,	&udp_l2tpv2_ppp_ipv4_tcp_tmplt},
-
-	/* IPv6 */
-	{iavf_pattern_eth_ipv6,				IAVF_RSS_TYPE_OUTER_IPV6,	&outer_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_frag_ext,		IAVF_RSS_TYPE_OUTER_IPV6_FRAG,	&outer_ipv6_frag_tmplt},
-	{iavf_pattern_eth_ipv6_udp,			IAVF_RSS_TYPE_OUTER_IPV6_UDP,	&outer_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_tcp,			IAVF_RSS_TYPE_OUTER_IPV6_TCP,	&outer_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_sctp,			IAVF_RSS_TYPE_OUTER_IPV6_SCTP,	&outer_ipv6_sctp_tmplt},
-	{iavf_pattern_eth_vlan_ipv6,			IAVF_RSS_TYPE_VLAN_IPV6,	&outer_ipv6_tmplt},
-	{iavf_pattern_eth_vlan_ipv6_frag_ext,		IAVF_RSS_TYPE_OUTER_IPV6_FRAG,	&outer_ipv6_frag_tmplt},
-	{iavf_pattern_eth_vlan_ipv6_udp,		IAVF_RSS_TYPE_VLAN_IPV6_UDP,	&outer_ipv6_udp_tmplt},
-	{iavf_pattern_eth_vlan_ipv6_tcp,		IAVF_RSS_TYPE_VLAN_IPV6_TCP,	&outer_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_vlan_ipv6_sctp,		IAVF_RSS_TYPE_VLAN_IPV6_SCTP,	&outer_ipv6_sctp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu,			RTE_ETH_RSS_IPV6,			&outer_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_udp,		IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_tcp,		IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6,		IAVF_RSS_TYPE_GTPU_IPV6,	&second_inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_udp,	IAVF_RSS_TYPE_GTPU_IPV6_UDP,	&second_inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_tcp,	IAVF_RSS_TYPE_GTPU_IPV6_TCP,	&second_inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_esp,			IAVF_RSS_TYPE_IPV6_ESP,		&ipv6_esp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_esp,			IAVF_RSS_TYPE_IPV6_ESP,		&ipv6_udp_esp_tmplt},
-	{iavf_pattern_eth_ipv6_ah,			IAVF_RSS_TYPE_IPV6_AH,		&ipv6_ah_tmplt},
-	{iavf_pattern_eth_ipv6_l2tpv3,			IAVF_RSS_TYPE_IPV6_L2TPV3,	&ipv6_l2tpv3_tmplt},
-	{iavf_pattern_eth_ipv6_pfcp,			IAVF_RSS_TYPE_IPV6_PFCP,	&ipv6_pfcp_tmplt},
-	{iavf_pattern_eth_ipv6_gtpc,			RTE_ETH_RSS_IPV6,			&ipv6_udp_gtpc_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6,		IAVF_RSS_TYPE_INNER_IPV6,	&inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6,		IAVF_RSS_TYPE_INNER_IPV6, &inner_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_tcp,	IAVF_RSS_TYPE_INNER_IPV6_TCP, &inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_tcp,	IAVF_RSS_TYPE_INNER_IPV6_TCP, &inner_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv4_gre_ipv6_udp,	IAVF_RSS_TYPE_INNER_IPV6_UDP, &inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_gre_ipv6_udp,	IAVF_RSS_TYPE_INNER_IPV6_UDP, &inner_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2,		IAVF_RSS_TYPE_ETH_L2TPV2,	&ipv6_l2tpv2_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp,		IAVF_RSS_TYPE_ETH_L2TPV2,	&ipv6_l2tpv2_ppp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6,	IAVF_RSS_TYPE_INNER_IPV6,	&udp_l2tpv2_ppp_ipv6_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_udp,	IAVF_RSS_TYPE_INNER_IPV6_UDP,	&udp_l2tpv2_ppp_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_tcp,	IAVF_RSS_TYPE_INNER_IPV6_TCP,	&udp_l2tpv2_ppp_ipv6_tcp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6,	IAVF_RSS_TYPE_INNER_IPV6,	&udp_l2tpv2_ppp_ipv6_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_udp,	IAVF_RSS_TYPE_INNER_IPV6_UDP,	&udp_l2tpv2_ppp_ipv6_udp_tmplt},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_tcp,	IAVF_RSS_TYPE_INNER_IPV6_TCP,	&udp_l2tpv2_ppp_ipv6_tcp_tmplt},
-
-};
-
-static struct iavf_flow_engine iavf_hash_engine = {
-	.init = iavf_hash_init,
-	.create = iavf_hash_create,
-	.destroy = iavf_hash_destroy,
-	.uninit = iavf_hash_uninit_parser,
-	.name = "hash",
-	.type = IAVF_FLOW_ENGINE_HASH,
-	.rule_size = sizeof(struct virtchnl_rss_cfg),
-};
-
-/* Register parser for comms package. */
-static struct iavf_flow_parser iavf_hash_parser = {
-	.engine = &iavf_hash_engine,
-	.array = iavf_hash_pattern_list,
-	.array_len = RTE_DIM(iavf_hash_pattern_list),
-	.parse_pattern_action = iavf_hash_parse_pattern_action,
-};
-
 int
 iavf_rss_hash_set(struct iavf_adapter *ad, uint64_t rss_hf, bool add)
 {
@@ -748,925 +163,6 @@ iavf_rss_hash_set(struct iavf_adapter *ad, uint64_t rss_hf, bool add)
 	return 0;
 }
 
-RTE_INIT(iavf_hash_engine_init)
-{
-	struct iavf_flow_engine *engine = &iavf_hash_engine;
-
-	iavf_register_flow_engine(engine);
-}
-
-static int
-iavf_hash_init(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_parser *parser;
-	int ret;
-
-	if (!vf->vf_res)
-		return -EINVAL;
-
-	if (!(vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_ADV_RSS_PF))
-		return -ENOTSUP;
-
-	parser = &iavf_hash_parser;
-
-	ret = iavf_register_parser(parser, ad);
-	if (ret) {
-		PMD_DRV_LOG(ERR, "fail to register hash parser");
-		return ret;
-	}
-
-	return ret;
-}
-
-static int
-iavf_hash_parse_pattern(const struct rte_flow_item pattern[], uint64_t *phint,
-			struct rte_flow_error *error)
-{
-	const struct rte_flow_item *item = pattern;
-	const struct rte_flow_item_gtp_psc *psc;
-	const struct rte_flow_item_ecpri *ecpri;
-	struct rte_ecpri_common_hdr ecpri_common;
-	const struct rte_flow_item_l2tpv2 *l2tpv2;
-	uint16_t flags_version;
-
-	for (item = pattern; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
-		if (item->last) {
-			rte_flow_error_set(error, EINVAL,
-					   RTE_FLOW_ERROR_TYPE_ITEM, item,
-					   "Not support range");
-			return -rte_errno;
-		}
-
-		switch (item->type) {
-		case RTE_FLOW_ITEM_TYPE_RAW:
-			*phint |= IAVF_PHINT_RAW;
-			break;
-		case RTE_FLOW_ITEM_TYPE_IPV4:
-			if (!(*phint & IAVF_PHINT_GTPU_MSK) &&
-			    !(*phint & IAVF_PHINT_GRE) &&
-			    !(*phint & IAVF_PHINT_L2TPV2))
-				*phint |= IAVF_PHINT_OUTER_IPV4;
-			if ((*phint & IAVF_PHINT_GRE) && !(*phint & IAVF_PHINT_GTPU_MSK))
-				*phint |= IAVF_PHINT_MID_IPV4;
-			break;
-		case RTE_FLOW_ITEM_TYPE_IPV6:
-			if (!(*phint & IAVF_PHINT_GTPU_MSK) &&
-			    !(*phint & IAVF_PHINT_GRE) &&
-			    !(*phint & IAVF_PHINT_L2TPV2))
-				*phint |= IAVF_PHINT_OUTER_IPV6;
-			if ((*phint & IAVF_PHINT_GRE) && !(*phint & IAVF_PHINT_GTPU_MSK))
-				*phint |= IAVF_PHINT_MID_IPV6;
-			break;
-		case RTE_FLOW_ITEM_TYPE_GTPU:
-			*phint |= IAVF_PHINT_GTPU;
-			break;
-		case RTE_FLOW_ITEM_TYPE_GTP_PSC:
-			*phint |= IAVF_PHINT_GTPU_EH;
-			psc = item->spec;
-			if (!psc)
-				break;
-			else if (psc->hdr.type == IAVF_GTPU_EH_UPLINK)
-				*phint |= IAVF_PHINT_GTPU_EH_UP;
-			else if (psc->hdr.type == IAVF_GTPU_EH_DWNLINK)
-				*phint |= IAVF_PHINT_GTPU_EH_DWN;
-			break;
-		case RTE_FLOW_ITEM_TYPE_ECPRI:
-			ecpri = item->spec;
-			if (!ecpri)
-				break;
-
-			ecpri_common.u32 = rte_be_to_cpu_32(ecpri->hdr.common.u32);
-
-			if (ecpri_common.type !=
-				 RTE_ECPRI_MSG_TYPE_IQ_DATA) {
-				rte_flow_error_set(error, EINVAL,
-					RTE_FLOW_ERROR_TYPE_ITEM, item,
-					"Unsupported common type.");
-				return -rte_errno;
-			}
-			break;
-		case RTE_FLOW_ITEM_TYPE_GRE:
-			*phint |= IAVF_PHINT_GRE;
-			break;
-		case RTE_FLOW_ITEM_TYPE_L2TPV2:
-			l2tpv2 = item->spec;
-
-			if (l2tpv2) {
-				flags_version =
-					rte_be_to_cpu_16(l2tpv2->hdr.common.flags_version);
-				if (flags_version & IAVF_L2TPV2_FLAGS_LEN)
-					*phint |= IAVF_PHINT_L2TPV2_LEN;
-				else
-					*phint |= IAVF_PHINT_L2TPV2;
-			} else {
-				*phint |= IAVF_PHINT_L2TPV2;
-			}
-			break;
-		default:
-			break;
-		}
-	}
-
-	return 0;
-}
-
-static int
-iavf_hash_parse_raw_pattern(const struct rte_flow_item *item,
-			struct rte_flow_error *error,
-			struct virtchnl_rss_cfg *rss_cfg)
-{
-	const struct rte_flow_item_raw *raw_spec, *raw_mask;
-	uint16_t spec_len, pkt_len;
-	uint8_t *pkt_buf, *msk_buf;
-	uint8_t tmp_val = 0;
-	uint8_t tmp_c = 0;
-	int i, j;
-
-	raw_spec = item->spec;
-	raw_mask = item->mask;
-
-	if (!raw_spec || !raw_mask) {
-		PMD_DRV_LOG(ERR, "NULL RAW spec/mask");
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM,
-				item, "NULL RAW spec/mask");
-		return -rte_errno;
-	}
-
-	spec_len = strlen((char *)(uintptr_t)raw_spec->pattern);
-	if (strlen((char *)(uintptr_t)raw_mask->pattern) !=
-		spec_len)
-		return -rte_errno;
-
-	pkt_len = spec_len / 2;
-
-	pkt_buf = rte_zmalloc(NULL, pkt_len, 0);
-	if (!pkt_buf)
-		return -ENOMEM;
-
-	msk_buf = rte_zmalloc(NULL, pkt_len, 0);
-	if (!msk_buf) {
-		rte_free(pkt_buf);
-		return -ENOMEM;
-	}
-
-	/* convert string to int array */
-	for (i = 0, j = 0; i < spec_len; i += 2, j++) {
-		tmp_c = raw_spec->pattern[i];
-		if (tmp_c >= 'a' && tmp_c <= 'f')
-			tmp_val = tmp_c - 'a' + 10;
-		if (tmp_c >= 'A' && tmp_c <= 'F')
-			tmp_val = tmp_c - 'A' + 10;
-		if (tmp_c >= '0' && tmp_c <= '9')
-			tmp_val = tmp_c - '0';
-
-		tmp_c = raw_spec->pattern[i + 1];
-		if (tmp_c >= 'a' && tmp_c <= 'f')
-			pkt_buf[j] = tmp_val * 16 + tmp_c - 'a' + 10;
-		if (tmp_c >= 'A' && tmp_c <= 'F')
-			pkt_buf[j] = tmp_val * 16 + tmp_c - 'A' + 10;
-		if (tmp_c >= '0' && tmp_c <= '9')
-			pkt_buf[j] = tmp_val * 16 + tmp_c - '0';
-
-		tmp_c = raw_mask->pattern[i];
-		if (tmp_c >= 'a' && tmp_c <= 'f')
-			tmp_val = tmp_c - 0x57;
-		if (tmp_c >= 'A' && tmp_c <= 'F')
-			tmp_val = tmp_c - 0x37;
-		if (tmp_c >= '0' && tmp_c <= '9')
-			tmp_val = tmp_c - '0';
-
-		tmp_c = raw_mask->pattern[i + 1];
-		if (tmp_c >= 'a' && tmp_c <= 'f')
-			msk_buf[j] = tmp_val * 16 + tmp_c - 'a' + 10;
-		if (tmp_c >= 'A' && tmp_c <= 'F')
-			msk_buf[j] = tmp_val * 16 + tmp_c - 'A' + 10;
-		if (tmp_c >= '0' && tmp_c <= '9')
-			msk_buf[j] = tmp_val * 16 + tmp_c - '0';
-	}
-
-	memcpy(rss_cfg->proto_hdrs.raw.spec, pkt_buf, pkt_len);
-	memcpy(rss_cfg->proto_hdrs.raw.mask, msk_buf, pkt_len);
-	rss_cfg->proto_hdrs.raw.pkt_len = pkt_len;
-
-	rte_free(pkt_buf);
-	rte_free(msk_buf);
-
-	return 0;
-}
-
-#define REFINE_PROTO_FLD(op, fld) \
-	VIRTCHNL_##op##_PROTO_HDR_FIELD(hdr, VIRTCHNL_PROTO_HDR_##fld)
-#define REPALCE_PROTO_FLD(fld_1, fld_2) \
-do { \
-	REFINE_PROTO_FLD(DEL, fld_1);	\
-	REFINE_PROTO_FLD(ADD, fld_2);	\
-} while (0)
-
-static void
-iavf_hash_add_fragment_hdr(struct virtchnl_proto_hdrs *hdrs, int layer)
-{
-	struct virtchnl_proto_hdr *hdr1;
-	struct virtchnl_proto_hdr *hdr2;
-	int i;
-
-	if (layer < 0 || layer > hdrs->count)
-		return;
-
-	/* shift headers layer */
-	for (i = hdrs->count; i >= layer; i--) {
-		hdr1 = &hdrs->proto_hdr[i];
-		hdr2 = &hdrs->proto_hdr[i - 1];
-		*hdr1 = *hdr2;
-	}
-
-	/* adding dummy fragment header */
-	hdr1 = &hdrs->proto_hdr[layer];
-	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, IPV4_FRAG);
-	hdrs->count = ++layer;
-}
-
-/* refine proto hdrs base on l2, l3, l4 rss type */
-static void
-iavf_refine_proto_hdrs_l234(struct virtchnl_proto_hdrs *proto_hdrs,
-			    uint64_t rss_type)
-{
-	struct virtchnl_proto_hdr *hdr;
-	int i;
-
-	for (i = 0; i < proto_hdrs->count; i++) {
-		hdr = &proto_hdrs->proto_hdr[i];
-		switch (hdr->type) {
-		case VIRTCHNL_PROTO_HDR_ETH:
-			if (!(rss_type & RTE_ETH_RSS_ETH))
-				hdr->field_selector = 0;
-			else if (rss_type & RTE_ETH_RSS_L2_SRC_ONLY)
-				REFINE_PROTO_FLD(DEL, ETH_DST);
-			else if (rss_type & RTE_ETH_RSS_L2_DST_ONLY)
-				REFINE_PROTO_FLD(DEL, ETH_SRC);
-			break;
-		case VIRTCHNL_PROTO_HDR_IPV4:
-			if (rss_type &
-			    (RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 |
-			     RTE_ETH_RSS_NONFRAG_IPV4_UDP |
-			     RTE_ETH_RSS_NONFRAG_IPV4_TCP |
-			     RTE_ETH_RSS_NONFRAG_IPV4_SCTP)) {
-				if (rss_type & RTE_ETH_RSS_FRAG_IPV4) {
-					iavf_hash_add_fragment_hdr(proto_hdrs, i + 1);
-				} else if (rss_type & RTE_ETH_RSS_L3_SRC_ONLY) {
-					REFINE_PROTO_FLD(DEL, IPV4_DST);
-				} else if (rss_type & RTE_ETH_RSS_L3_DST_ONLY) {
-					REFINE_PROTO_FLD(DEL, IPV4_SRC);
-				} else if (rss_type &
-					   (RTE_ETH_RSS_L4_SRC_ONLY |
-					    RTE_ETH_RSS_L4_DST_ONLY)) {
-					REFINE_PROTO_FLD(DEL, IPV4_DST);
-					REFINE_PROTO_FLD(DEL, IPV4_SRC);
-				}
-			} else {
-				hdr->field_selector = 0;
-			}
-
-			if (rss_type & RTE_ETH_RSS_IPV4_CHKSUM)
-				REFINE_PROTO_FLD(ADD, IPV4_CHKSUM);
-
-			break;
-		case VIRTCHNL_PROTO_HDR_IPV4_FRAG:
-			if (rss_type &
-			    (RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 |
-			     RTE_ETH_RSS_NONFRAG_IPV4_UDP |
-			     RTE_ETH_RSS_NONFRAG_IPV4_TCP |
-			     RTE_ETH_RSS_NONFRAG_IPV4_SCTP)) {
-				if (rss_type & RTE_ETH_RSS_FRAG_IPV4)
-					REFINE_PROTO_FLD(ADD, IPV4_FRAG_PKID);
-			} else {
-				hdr->field_selector = 0;
-			}
-
-			if (rss_type & RTE_ETH_RSS_IPV4_CHKSUM)
-				REFINE_PROTO_FLD(ADD, IPV4_CHKSUM);
-
-			break;
-		case VIRTCHNL_PROTO_HDR_IPV6:
-			if (rss_type &
-			    (RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 |
-			     RTE_ETH_RSS_NONFRAG_IPV6_UDP |
-			     RTE_ETH_RSS_NONFRAG_IPV6_TCP |
-			     RTE_ETH_RSS_NONFRAG_IPV6_SCTP)) {
-				if (rss_type & RTE_ETH_RSS_L3_SRC_ONLY) {
-					REFINE_PROTO_FLD(DEL, IPV6_DST);
-				} else if (rss_type & RTE_ETH_RSS_L3_DST_ONLY) {
-					REFINE_PROTO_FLD(DEL, IPV6_SRC);
-				} else if (rss_type &
-					   (RTE_ETH_RSS_L4_SRC_ONLY |
-					    RTE_ETH_RSS_L4_DST_ONLY)) {
-					REFINE_PROTO_FLD(DEL, IPV6_DST);
-					REFINE_PROTO_FLD(DEL, IPV6_SRC);
-				}
-			} else {
-				hdr->field_selector = 0;
-			}
-			if (rss_type & RTE_ETH_RSS_L3_PRE64) {
-				if (REFINE_PROTO_FLD(TEST, IPV6_SRC))
-					REPALCE_PROTO_FLD(IPV6_SRC,
-							  IPV6_PREFIX64_SRC);
-				if (REFINE_PROTO_FLD(TEST, IPV6_DST))
-					REPALCE_PROTO_FLD(IPV6_DST,
-							  IPV6_PREFIX64_DST);
-			}
-			break;
-		case VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG:
-			if (rss_type & RTE_ETH_RSS_FRAG_IPV6)
-				REFINE_PROTO_FLD(ADD, IPV6_EH_FRAG_PKID);
-			else
-				hdr->field_selector = 0;
-
-			break;
-		case VIRTCHNL_PROTO_HDR_UDP:
-			if (rss_type &
-			    (RTE_ETH_RSS_NONFRAG_IPV4_UDP |
-			     RTE_ETH_RSS_NONFRAG_IPV6_UDP)) {
-				if (rss_type & RTE_ETH_RSS_L4_SRC_ONLY)
-					REFINE_PROTO_FLD(DEL, UDP_DST_PORT);
-				else if (rss_type & RTE_ETH_RSS_L4_DST_ONLY)
-					REFINE_PROTO_FLD(DEL, UDP_SRC_PORT);
-				else if (rss_type &
-					 (RTE_ETH_RSS_L3_SRC_ONLY |
-					  RTE_ETH_RSS_L3_DST_ONLY))
-					hdr->field_selector = 0;
-			} else {
-				hdr->field_selector = 0;
-			}
-
-			if (rss_type & RTE_ETH_RSS_L4_CHKSUM)
-				REFINE_PROTO_FLD(ADD, UDP_CHKSUM);
-			break;
-		case VIRTCHNL_PROTO_HDR_TCP:
-			if (rss_type &
-			    (RTE_ETH_RSS_NONFRAG_IPV4_TCP |
-			     RTE_ETH_RSS_NONFRAG_IPV6_TCP)) {
-				if (rss_type & RTE_ETH_RSS_L4_SRC_ONLY)
-					REFINE_PROTO_FLD(DEL, TCP_DST_PORT);
-				else if (rss_type & RTE_ETH_RSS_L4_DST_ONLY)
-					REFINE_PROTO_FLD(DEL, TCP_SRC_PORT);
-				else if (rss_type &
-					 (RTE_ETH_RSS_L3_SRC_ONLY |
-					  RTE_ETH_RSS_L3_DST_ONLY))
-					hdr->field_selector = 0;
-			} else {
-				hdr->field_selector = 0;
-			}
-
-			if (rss_type & RTE_ETH_RSS_L4_CHKSUM)
-				REFINE_PROTO_FLD(ADD, TCP_CHKSUM);
-			break;
-		case VIRTCHNL_PROTO_HDR_SCTP:
-			if (rss_type &
-			    (RTE_ETH_RSS_NONFRAG_IPV4_SCTP |
-			     RTE_ETH_RSS_NONFRAG_IPV6_SCTP)) {
-				if (rss_type & RTE_ETH_RSS_L4_SRC_ONLY)
-					REFINE_PROTO_FLD(DEL, SCTP_DST_PORT);
-				else if (rss_type & RTE_ETH_RSS_L4_DST_ONLY)
-					REFINE_PROTO_FLD(DEL, SCTP_SRC_PORT);
-				else if (rss_type &
-					 (RTE_ETH_RSS_L3_SRC_ONLY |
-					  RTE_ETH_RSS_L3_DST_ONLY))
-					hdr->field_selector = 0;
-			} else {
-				hdr->field_selector = 0;
-			}
-
-			if (rss_type & RTE_ETH_RSS_L4_CHKSUM)
-				REFINE_PROTO_FLD(ADD, SCTP_CHKSUM);
-			break;
-		case VIRTCHNL_PROTO_HDR_S_VLAN:
-			if (!(rss_type & RTE_ETH_RSS_S_VLAN))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_C_VLAN:
-			if (!(rss_type & RTE_ETH_RSS_C_VLAN))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_L2TPV3:
-			if (!(rss_type & RTE_ETH_RSS_L2TPV3))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_ESP:
-			if (!(rss_type & RTE_ETH_RSS_ESP))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_AH:
-			if (!(rss_type & RTE_ETH_RSS_AH))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_PFCP:
-			if (!(rss_type & RTE_ETH_RSS_PFCP))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_ECPRI:
-			if (!(rss_type & RTE_ETH_RSS_ECPRI))
-				hdr->field_selector = 0;
-			break;
-		case VIRTCHNL_PROTO_HDR_L2TPV2:
-			if (!(rss_type & RTE_ETH_RSS_L2TPV2))
-				hdr->field_selector = 0;
-			break;
-		default:
-			break;
-		}
-	}
-}
-
-/* refine proto hdrs base on gtpu rss type */
-static void
-iavf_refine_proto_hdrs_gtpu(struct virtchnl_proto_hdrs *proto_hdrs,
-			    uint64_t rss_type)
-{
-	struct virtchnl_proto_hdr *hdr;
-	int i;
-
-	if (!(rss_type & RTE_ETH_RSS_GTPU))
-		return;
-
-	for (i = 0; i < proto_hdrs->count; i++) {
-		hdr = &proto_hdrs->proto_hdr[i];
-		switch (hdr->type) {
-		case VIRTCHNL_PROTO_HDR_GTPU_IP:
-			REFINE_PROTO_FLD(ADD, GTPU_IP_TEID);
-			break;
-		default:
-			break;
-		}
-	}
-}
-
-static void
-iavf_refine_proto_hdrs_by_pattern(struct virtchnl_proto_hdrs *proto_hdrs,
-				  uint64_t phint)
-{
-	struct virtchnl_proto_hdr *hdr1;
-	struct virtchnl_proto_hdr *hdr2;
-	int i, shift_count = 1;
-	int tun_lvl = proto_hdrs->tunnel_level;
-
-	if (!(phint & IAVF_PHINT_GTPU_MSK) && !(phint & IAVF_PHINT_GRE))
-		return;
-
-	while (tun_lvl) {
-		if (phint & IAVF_PHINT_LAYERS_MSK)
-			shift_count = 2;
-
-		/* shift headers layer */
-		for (i = proto_hdrs->count - 1 + shift_count;
-		     i > shift_count - 1; i--) {
-			hdr1 = &proto_hdrs->proto_hdr[i];
-			hdr2 = &proto_hdrs->proto_hdr[i - shift_count];
-			*hdr1 = *hdr2;
-		}
-
-		if (shift_count == 1) {
-			/* adding tunnel header at layer 0 */
-			hdr1 = &proto_hdrs->proto_hdr[0];
-		} else {
-			/* adding tunnel header and outer ip header */
-			hdr1 = &proto_hdrs->proto_hdr[1];
-			hdr2 = &proto_hdrs->proto_hdr[0];
-			hdr2->field_selector = 0;
-			proto_hdrs->count++;
-			tun_lvl--;
-
-			if (tun_lvl == TUNNEL_LEVEL_OUTER) {
-				if (phint & IAVF_PHINT_OUTER_IPV4)
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr2, IPV4);
-				else if (phint & IAVF_PHINT_OUTER_IPV6)
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr2, IPV6);
-			} else if (tun_lvl == TUNNEL_LEVEL_INNER) {
-				if (phint & IAVF_PHINT_MID_IPV4)
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr2, IPV4);
-				else if (phint & IAVF_PHINT_MID_IPV6)
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr2, IPV6);
-			}
-		}
-
-		hdr1->field_selector = 0;
-		proto_hdrs->count++;
-
-		if (phint & IAVF_PHINT_GTPU_EH_DWN)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GTPU_EH_PDU_DWN);
-		else if (phint & IAVF_PHINT_GTPU_EH_UP)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GTPU_EH_PDU_UP);
-		else if (phint & IAVF_PHINT_GTPU_EH)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GTPU_EH);
-		else if (phint & IAVF_PHINT_GTPU)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GTPU_IP);
-
-		if (phint & IAVF_PHINT_GRE) {
-			if (phint & IAVF_PHINT_GTPU) {
-				/* if GTPoGRE, add GRE header at the outer tunnel  */
-				if (tun_lvl == TUNNEL_LEVEL_OUTER)
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GRE);
-			} else {
-					VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, GRE);
-			}
-		}
-	}
-	proto_hdrs->tunnel_level = tun_lvl;
-}
-
-static void
-iavf_refine_proto_hdrs_l2tpv2(struct virtchnl_proto_hdrs *proto_hdrs,
-			      uint64_t phint)
-{
-	struct virtchnl_proto_hdr *hdr, *hdr1;
-	int i;
-
-	if (!(phint & IAVF_PHINT_L2TPV2) && !(phint & IAVF_PHINT_L2TPV2_LEN))
-		return;
-
-	if (proto_hdrs->tunnel_level == TUNNEL_LEVEL_INNER) {
-		/* shift headers layer */
-		for (i = proto_hdrs->count; i > 0; i--)
-			proto_hdrs->proto_hdr[i] = proto_hdrs->proto_hdr[i - 1];
-
-		/* adding outer ip header at layer 0 */
-		hdr1 = &proto_hdrs->proto_hdr[0];
-		hdr1->field_selector = 0;
-		proto_hdrs->count++;
-		proto_hdrs->tunnel_level = TUNNEL_LEVEL_OUTER;
-		if (phint & IAVF_PHINT_OUTER_IPV4)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, IPV4);
-		else if (phint & IAVF_PHINT_OUTER_IPV6)
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, IPV6);
-	} else {
-		for (i = 0; i < proto_hdrs->count; i++) {
-			hdr = &proto_hdrs->proto_hdr[i];
-			if (hdr->type == VIRTCHNL_PROTO_HDR_L2TPV2) {
-				if (phint & IAVF_PHINT_L2TPV2) {
-					REFINE_PROTO_FLD(DEL, L2TPV2_LEN_SESS_ID);
-				} else if (phint & IAVF_PHINT_L2TPV2_LEN) {
-					REFINE_PROTO_FLD(DEL, L2TPV2_SESS_ID);
-				}
-			}
-		}
-	}
-}
-
-static void iavf_refine_proto_hdrs(struct virtchnl_proto_hdrs *proto_hdrs,
-				   uint64_t rss_type, uint64_t phint)
-{
-	iavf_refine_proto_hdrs_l234(proto_hdrs, rss_type);
-	iavf_refine_proto_hdrs_by_pattern(proto_hdrs, phint);
-	iavf_refine_proto_hdrs_gtpu(proto_hdrs, rss_type);
-	iavf_refine_proto_hdrs_l2tpv2(proto_hdrs, phint);
-}
-
-static uint64_t invalid_rss_comb[] = {
-	RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_UDP,
-	RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_TCP,
-	RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_NONFRAG_IPV6_UDP,
-	RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_NONFRAG_IPV6_TCP,
-	RTE_ETH_RSS_L3_PRE32 | RTE_ETH_RSS_L3_PRE40 |
-	RTE_ETH_RSS_L3_PRE48 | RTE_ETH_RSS_L3_PRE56 |
-	RTE_ETH_RSS_L3_PRE96
-};
-
-struct rss_attr_type {
-	uint64_t attr;
-	uint64_t type;
-};
-
-#define VALID_RSS_IPV4_L4	(RTE_ETH_RSS_NONFRAG_IPV4_UDP	| \
-				 RTE_ETH_RSS_NONFRAG_IPV4_TCP	| \
-				 RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
-
-#define VALID_RSS_IPV6_L4	(RTE_ETH_RSS_NONFRAG_IPV6_UDP	| \
-				 RTE_ETH_RSS_NONFRAG_IPV6_TCP	| \
-				 RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
-
-#define VALID_RSS_IPV4		(RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 | \
-				 VALID_RSS_IPV4_L4)
-#define VALID_RSS_IPV6		(RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 | \
-				 VALID_RSS_IPV6_L4)
-#define VALID_RSS_L3		(VALID_RSS_IPV4 | VALID_RSS_IPV6)
-#define VALID_RSS_L4		(VALID_RSS_IPV4_L4 | VALID_RSS_IPV6_L4)
-
-#define VALID_RSS_ATTR		(RTE_ETH_RSS_L3_SRC_ONLY	| \
-				 RTE_ETH_RSS_L3_DST_ONLY	| \
-				 RTE_ETH_RSS_L4_SRC_ONLY	| \
-				 RTE_ETH_RSS_L4_DST_ONLY	| \
-				 RTE_ETH_RSS_L2_SRC_ONLY	| \
-				 RTE_ETH_RSS_L2_DST_ONLY	| \
-				 RTE_ETH_RSS_L3_PRE64)
-
-#define INVALID_RSS_ATTR	(RTE_ETH_RSS_L3_PRE32	| \
-				 RTE_ETH_RSS_L3_PRE40	| \
-				 RTE_ETH_RSS_L3_PRE48	| \
-				 RTE_ETH_RSS_L3_PRE56	| \
-				 RTE_ETH_RSS_L3_PRE96)
-
-static struct rss_attr_type rss_attr_to_valid_type[] = {
-	{RTE_ETH_RSS_L2_SRC_ONLY | RTE_ETH_RSS_L2_DST_ONLY,	RTE_ETH_RSS_ETH},
-	{RTE_ETH_RSS_L3_SRC_ONLY | RTE_ETH_RSS_L3_DST_ONLY,	VALID_RSS_L3},
-	{RTE_ETH_RSS_L4_SRC_ONLY | RTE_ETH_RSS_L4_DST_ONLY,	VALID_RSS_L4},
-	/* current ipv6 prefix only supports prefix 64 bits*/
-	{RTE_ETH_RSS_L3_PRE64,				VALID_RSS_IPV6},
-	{INVALID_RSS_ATTR,				0}
-};
-
-static bool
-iavf_any_invalid_rss_type(enum rte_eth_hash_function rss_func,
-			  uint64_t rss_type, uint64_t allow_rss_type)
-{
-	uint32_t i;
-
-	/**
-	 * Check if l3/l4 SRC/DST_ONLY is set for SYMMETRIC_TOEPLITZ
-	 * hash function.
-	 */
-	if (rss_func == RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ) {
-		if (rss_type & (RTE_ETH_RSS_L3_SRC_ONLY | RTE_ETH_RSS_L3_DST_ONLY |
-		    RTE_ETH_RSS_L4_SRC_ONLY | RTE_ETH_RSS_L4_DST_ONLY))
-			return true;
-
-		if (!(rss_type &
-		   (RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_IPV6 |
-		    RTE_ETH_RSS_FRAG_IPV4 | RTE_ETH_RSS_FRAG_IPV6 |
-		    RTE_ETH_RSS_NONFRAG_IPV4_UDP | RTE_ETH_RSS_NONFRAG_IPV6_UDP |
-		    RTE_ETH_RSS_NONFRAG_IPV4_TCP | RTE_ETH_RSS_NONFRAG_IPV6_TCP |
-		    RTE_ETH_RSS_NONFRAG_IPV4_SCTP | RTE_ETH_RSS_NONFRAG_IPV6_SCTP)))
-			return true;
-	}
-
-	/* check invalid combination */
-	for (i = 0; i < RTE_DIM(invalid_rss_comb); i++) {
-		if (rte_popcount64(rss_type & invalid_rss_comb[i]) > 1)
-			return true;
-	}
-
-	/* check invalid RSS attribute */
-	for (i = 0; i < RTE_DIM(rss_attr_to_valid_type); i++) {
-		struct rss_attr_type *rat = &rss_attr_to_valid_type[i];
-
-		if (rat->attr & rss_type && !(rat->type & rss_type))
-			return true;
-	}
-
-	/* check not allowed RSS type */
-	rss_type &= ~VALID_RSS_ATTR;
-
-	return ((rss_type & allow_rss_type) != rss_type);
-}
-
-static int
-iavf_hash_parse_rss_type(struct iavf_pattern_match_item *match_item,
-		const struct rte_flow_action_rss *rss,
-		uint64_t pattern_hint, struct virtchnl_rss_cfg *rss_cfg,
-		struct rte_flow_error *error)
-{
-	uint64_t rss_type;
-
-	rss_cfg->rss_algorithm = rss->func == RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ ?
-		VIRTCHNL_RSS_ALG_TOEPLITZ_SYMMETRIC :
-		VIRTCHNL_RSS_ALG_TOEPLITZ_ASYMMETRIC;
-
-	/* If pattern type is raw, no need to refine rss type */
-	if (pattern_hint == IAVF_PHINT_RAW)
-		return 0;
-
-	/**
-	 * Check simultaneous use of SRC_ONLY and DST_ONLY
-	 * of the same level.
-	 */
-	rss_type = rte_eth_rss_hf_refine(rss->types);
-
-	if (iavf_any_invalid_rss_type(rss->func, rss_type, match_item->input_set_mask)) {
-		return rte_flow_error_set(error, ENOTSUP,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"RSS type not supported");
-	}
-
-	memcpy(&rss_cfg->proto_hdrs, match_item->meta, sizeof(rss_cfg->proto_hdrs));
-
-	iavf_refine_proto_hdrs(&rss_cfg->proto_hdrs, rss_type, pattern_hint);
-
-	return 0;
-}
-
-static int
-iavf_hash_parse_action_check(const struct ci_flow_actions *actions,
-		const struct ci_flow_actions_check_param *param __rte_unused,
-		struct rte_flow_error *error)
-{
-	const struct rte_flow_action_rss *rss = actions->actions[0]->conf;
-
-	/* filter out unsupported RSS functions */
-	switch (rss->func) {
-	case RTE_ETH_HASH_FUNCTION_SIMPLE_XOR:
-	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ_SORT:
-		return rte_flow_error_set(error, ENOTSUP,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"Selected RSS hash function not supported");
-	default:
-		break;
-	}
-
-	if (rss->level != 0) {
-		return rte_flow_error_set(error, ENOTSUP,
-			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-			"Nonzero RSS encapsulation level is not supported");
-	}
-
-	if (rss->key_len != 0) {
-		return rte_flow_error_set(error, ENOTSUP,
-			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-			"RSS key is not supported");
-	}
-
-	if (rss->queue_num != 0) {
-		return rte_flow_error_set(error, ENOTSUP,
-			RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-			"RSS queue region is not supported");
-	}
-
-	return 0;
-}
-
-static int
-iavf_hash_parse_pattern_action(struct iavf_adapter *ad,
-			       struct iavf_pattern_match_item *array,
-			       uint32_t array_len,
-			       const struct rte_flow_item pattern[],
-			       const struct rte_flow_action actions[],
-			       const struct rte_flow_attr *attr,
-			       void **meta,
-			       struct rte_flow_error *error)
-{
-	struct ci_flow_actions parsed_actions = {0};
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]){
-			RTE_FLOW_ACTION_TYPE_RSS,
-			RTE_FLOW_ACTION_TYPE_END
-		},
-		.max_actions = 1,
-		.driver_ctx = ad,
-		.check = iavf_hash_parse_action_check,
-	};
-	const struct rte_flow_action_rss *rss;
-	struct iavf_pattern_match_item *pattern_match_item;
-	struct virtchnl_rss_cfg *rss_cfg;
-	uint64_t phint = IAVF_PHINT_NONE;
-	int ret = 0;
-
-	ret = ci_flow_check_attr(attr, NULL, error);
-	if (ret)
-		return ret;
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret)
-		return ret;
-
-	rss_cfg = rte_zmalloc("iavf_rss_rule", sizeof(*rss_cfg), 0);
-	if (rss_cfg == NULL) {
-		rte_flow_error_set(error, ENOMEM,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "No memory for RSS rule.");
-		return -rte_errno;
-	}
-
-	/* Check rss supported pattern and find matched pattern. */
-	pattern_match_item =
-		iavf_search_pattern_match_item(pattern, array, array_len,
-					       error);
-	if (!pattern_match_item) {
-		ret = -rte_errno;
-		goto error;
-	}
-
-	ret = iavf_hash_parse_pattern(pattern, &phint, error);
-	if (ret)
-		goto error;
-
-	if (phint == IAVF_PHINT_RAW) {
-		ret = iavf_hash_parse_raw_pattern(pattern, error, rss_cfg);
-		if (ret) {
-			rte_flow_error_set(error, EINVAL,
-					   RTE_FLOW_ERROR_TYPE_ITEM, NULL,
-					   "Parse raw pattern failed");
-			goto error;
-		}
-	}
-
-	rss = parsed_actions.actions[0]->conf;
-	ret = iavf_hash_parse_rss_type(pattern_match_item, rss, phint, rss_cfg, error);
-
-error:
-	if (!ret && meta)
-		*meta = rss_cfg;
-	else
-		rte_free(rss_cfg);
-
-	rte_free(pattern_match_item);
-
-	return ret;
-}
-
-/* Check duplicate packet type RSS rule in same VSI */
-static bool
-iavf_hash_ptype_in_use(struct iavf_adapter *ad,
-		       const struct virtchnl_proto_hdrs *hdrs)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	const struct virtchnl_rss_cfg *cfg;
-	struct rte_flow *flow;
-	bool found = false;
-	int i;
-
-	/* the packet type of a raw pattern is only known by the PF parser */
-	if (hdrs->count == 0)
-		return false;
-
-	rte_spinlock_lock(&vf->flow_ops_lock);
-	TAILQ_FOREACH(flow, &vf->flow_list, node) {
-		cfg = flow->rule;
-		if (flow->engine != &iavf_hash_engine || cfg == NULL ||
-		    cfg->proto_hdrs.tunnel_level != hdrs->tunnel_level ||
-		    cfg->proto_hdrs.count != hdrs->count)
-			continue;
-
-		for (i = 0; i < hdrs->count; i++) {
-			if (cfg->proto_hdrs.proto_hdr[i].type != hdrs->proto_hdr[i].type)
-				break;
-		}
-
-		if (i == hdrs->count) {
-			found = true;
-			break;
-		}
-	}
-	rte_spinlock_unlock(&vf->flow_ops_lock);
-
-	return found;
-}
-
-static int
-iavf_hash_create(struct iavf_adapter *ad,
-		 struct rte_flow *flow, void *meta,
-		 struct rte_flow_error *error)
-{
-	struct virtchnl_rss_cfg *rss_cfg = meta;
-	int ret = 0;
-
-	/* Reject duplicate packet type rule in same VSI */
-	if (iavf_hash_ptype_in_use(ad, &rss_cfg->proto_hdrs)) {
-		PMD_DRV_LOG(ERR, "RSS rule for this packet type already exists");
-		rte_flow_error_set(error, EEXIST,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "RSS rule for this packet type already exists");
-		return -rte_errno;
-	}
-
-	ret = iavf_add_del_rss_cfg(ad, rss_cfg, true);
-	if (!ret) {
-		flow->rule = rss_cfg;
-	} else {
-		PMD_DRV_LOG(ERR, "fail to add RSS configure");
-		rte_flow_error_set(error, -ret,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to add rss rule.");
-		return -rte_errno;
-	}
-
-	return ret;
-}
-
-static int
-iavf_hash_destroy(__rte_unused struct iavf_adapter *ad,
-		  struct rte_flow *flow,
-		  __rte_unused struct rte_flow_error *error)
-{
-	struct virtchnl_rss_cfg *rss_cfg;
-	int ret = 0;
-
-	rss_cfg = (struct virtchnl_rss_cfg *)flow->rule;
-
-	ret = iavf_add_del_rss_cfg(ad, rss_cfg, false);
-	if (ret) {
-		PMD_DRV_LOG(ERR, "fail to del RSS configure");
-		rte_flow_error_set(error, -ret,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to delete rss rule.");
-		return -rte_errno;
-	}
-	return ret;
-}
-
-static void
-iavf_hash_uninit_parser(struct iavf_adapter *ad)
-{
-	iavf_unregister_parser(&iavf_hash_parser, ad);
-}
-
 void
 iavf_hash_uninit(struct iavf_adapter *ad)
 {
diff --git a/drivers/net/intel/iavf/meson.build b/drivers/net/intel/iavf/meson.build
index 3f5d89e3ab..964c7a2033 100644
--- a/drivers/net/intel/iavf/meson.build
+++ b/drivers/net/intel/iavf/meson.build
@@ -19,6 +19,7 @@ sources = files(
         'iavf_fdir.c',
         'iavf_flow_security.c',
         'iavf_flow_fsub.c',
+        'iavf_flow_hash.c',
         'iavf_hash.c',
         'iavf_osdep.c',
         'iavf_tm.c',
-- 
2.52.0


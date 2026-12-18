Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860DC606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxT610Ld
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 277C1406AF;
	Fri, 18 Dec 2026 14:56:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id B526C406A8
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602184; x=1829138184;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=OHBgYzcSgqzyEwBq2a+jy3rRgSx6pYxmRU1PVzGwoPM=;
 b=VxT610LdgcUfVjLXSoafW/p3gW1vG3yEcfA8BJ4QStNZ7Yy5m9UitW+Y
 Aybv9BtB38TjbjsN+GgaNPvBK90eQEMoxI5cpudFq4QwuaxOVkTvLtyPZ
 tWnWSrN1a0Bd0hQNwqq2q4qskeQVOTIjOgR7nggHsPikfNPCydsAQYfMp
 nL6ElFCATzh5QKiVUIqoMeKjxFOGbgsBswcXOovnLVHMJA5ZbqMbX05g1
 vYwZZ2sIGEt5327FkevfhD6bl6szckQkmD+mNbgBx1WIo+nm9hEoAtlVG
 ZwPDeMGDUGr80kQqYXz0VE2gqg/7YSnFfFxlbe1pza1AKSqAn2eOTxmln Q==;
X-CSE-ConnectionGUID: GQlOknCPRy6o5PRCV6M07g==
X-CSE-MsgGUID: 80+IokwNSjGgLyEtFQrsXg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521225"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521225"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:13 -0800
X-CSE-ConnectionGUID: 9jSU7L5RQdGicL213XE11Q==
X-CSE-MsgGUID: H6WrpfDfR8WH4XRY3L5HUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926638"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:12 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 5/9] net/iavf: reimplement ingress security parser
Date: Fri, 18 Dec 2026 13:55:58 +0000
Message-ID: <3b119b86e8250dd0532c9cb593036f10f9090f16.1797602094.git.anatoly.burakov@intel.com>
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

An inbound policy is installed using the SPI in its ESP or AH pattern,
while the SECURITY action identifies the session the flow holds.
Require those SPIs to match so the policy and the flow refer to the
same SA.

Move ingress policy parsing to the common flow graph. It checks which
headers and masks can be used to build the PF policy request before
the rule is installed.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf.h               |   1 -
 drivers/net/intel/iavf/iavf_flow_security.c | 482 +++++++++++++++++++-
 drivers/net/intel/iavf/iavf_generic_flow.c  |  17 +-
 drivers/net/intel/iavf/iavf_generic_flow.h  |   2 +-
 drivers/net/intel/iavf/iavf_ipsec_crypto.c  | 367 ---------------
 drivers/net/intel/iavf/iavf_ipsec_crypto.h  |   7 -
 6 files changed, 478 insertions(+), 398 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index a88d7d9871..297380fe4e 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -284,7 +284,6 @@ struct iavf_info {
 	rte_spinlock_t aq_lock;
 	struct iavf_parser_list rss_parser_list;
 	struct iavf_parser_list dist_parser_list;
-	struct iavf_parser_list ipsec_crypto_parser_list;
 
 	/* indicate large VF support enabled or not */
 	bool lv_enabled;
diff --git a/drivers/net/intel/iavf/iavf_flow_security.c b/drivers/net/intel/iavf/iavf_flow_security.c
index 4666e78d68..fd85980828 100644
--- a/drivers/net/intel/iavf/iavf_flow_security.c
+++ b/drivers/net/intel/iavf/iavf_flow_security.c
@@ -12,9 +12,10 @@
 
 #include "../common/flow_engine.h"
 #include "../common/flow_check.h"
+#include "../common/flow_util.h"
 
 /*
- * Flows do not program the SA themselves - that is done when the security
+ * Flows do not program the SA/SP themselves - that is done when the security
  * session is created. A flow only binds itself to the session, so that the
  * session cannot be destroyed while flows still reference it.
  */
@@ -28,6 +29,29 @@ struct iavf_crypto_flow {
 	struct rte_security_session *session;
 };
 
+struct iavf_ipsec_flow_item {
+	uint32_t id;
+	uint8_t is_ipv4;
+	uint32_t spi;
+	struct rte_ether_hdr eth_hdr;
+	union {
+		struct rte_ipv4_hdr ipv4_hdr;
+		struct rte_ipv6_hdr ipv6_hdr;
+	};
+	struct rte_udp_hdr udp_hdr;
+	uint8_t is_udp;
+};
+
+struct iavf_crypto_sp_ctx {
+	struct iavf_crypto_ctx base;
+	struct iavf_ipsec_flow_item data;
+};
+
+struct iavf_crypto_sp_flow {
+	struct iavf_crypto_flow base;
+	struct iavf_ipsec_flow_item data;
+};
+
 enum iavf_security_node {
 	IAVF_SECURITY_NODE_START = FLOW_GRAPH_NODE_FIRST,
 	IAVF_SECURITY_NODE_ETH,
@@ -188,6 +212,408 @@ iavf_flow_security_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
 	return 0;
 }
 
+enum iavf_crypto_sp_node_id {
+	IAVF_CRYPTO_SP_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_CRYPTO_SP_NODE_ETH,
+	IAVF_CRYPTO_SP_NODE_IPV4,
+	IAVF_CRYPTO_SP_NODE_IPV6,
+	IAVF_CRYPTO_SP_NODE_UDP,
+	IAVF_CRYPTO_SP_NODE_ESP,
+	IAVF_CRYPTO_SP_NODE_AH,
+	IAVF_CRYPTO_SP_NODE_END,
+	IAVF_CRYPTO_SP_NODE_MAX
+};
+
+static int
+iavf_crypto_sp_validate_eth(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_eth *mask = ci_flow_item_mask(item);
+
+	if (item->spec == NULL)
+		return 0;
+
+	if (!CI_FIELD_IS_ZERO(&mask->hdr.dst_addr) ||
+			!CI_FIELD_IS_ZERO(&mask->hdr.src_addr) ||
+			mask->hdr.ether_type != 0 ||
+			mask->has_vlan != 0 ||
+			mask->reserved != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported Ethernet security flow mask");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_validate_ipv4(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ipv4 *mask = ci_flow_item_mask(item);
+
+	if (!CI_FIELD_IS_MASKED(&mask->hdr.dst_addr) ||
+			!CI_FIELD_IS_ZERO_OR_MASKED(&mask->hdr.src_addr) ||
+			mask->hdr.version_ihl != 0 ||
+			mask->hdr.type_of_service != 0 ||
+			mask->hdr.total_length != 0 ||
+			mask->hdr.packet_id != 0 ||
+			mask->hdr.fragment_offset != 0 ||
+			mask->hdr.time_to_live != 0 ||
+			mask->hdr.next_proto_id != 0 ||
+			mask->hdr.hdr_checksum != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported or incomplete IPv4 security flow mask");
+
+	if (!CI_FIELD_IS_ZERO(&mask->hdr.src_addr))
+		PMD_DRV_LOG(DEBUG, "Ignoring IPv4 source address mask for security flow");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_process_ipv4(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct rte_flow_item_ipv4 *ipv4_spec = (const struct rte_flow_item_ipv4 *)item->spec;
+	struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+	struct rte_ipv4_hdr *ipv4 = &sp_ctx->data.ipv4_hdr;
+
+	sp_ctx->data.is_ipv4 = 1;
+	ipv4->dst_addr = ipv4_spec->hdr.dst_addr;
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_validate_ipv6(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ipv6 *mask = ci_flow_item_mask(item);
+
+	if (!CI_FIELD_IS_MASKED(&mask->hdr.dst_addr) ||
+			!CI_FIELD_IS_ZERO_OR_MASKED(&mask->hdr.src_addr) ||
+			mask->hdr.vtc_flow != 0 ||
+			mask->hdr.payload_len != 0 ||
+			mask->hdr.proto != 0 ||
+			mask->hdr.hop_limits != 0 ||
+			mask->has_hop_ext != 0 ||
+			mask->has_route_ext != 0 ||
+			mask->has_frag_ext != 0 ||
+			mask->has_auth_ext != 0 ||
+			mask->has_esp_ext != 0 ||
+			mask->has_dest_ext != 0 ||
+			mask->has_mobil_ext != 0 ||
+			mask->has_hip_ext != 0 ||
+			mask->has_shim6_ext != 0 ||
+			mask->reserved != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported or incomplete IPv6 security flow mask");
+
+	if (!CI_FIELD_IS_ZERO(&mask->hdr.src_addr))
+		PMD_DRV_LOG(DEBUG, "Ignoring IPv6 source address mask for security flow");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_process_ipv6(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct rte_flow_item_ipv6 *ipv6_spec = (const struct rte_flow_item_ipv6 *)item->spec;
+	struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+	struct rte_ipv6_hdr *ipv6 = &sp_ctx->data.ipv6_hdr;
+
+	sp_ctx->data.is_ipv4 = 0;
+	ipv6->dst_addr = ipv6_spec->hdr.dst_addr;
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_validate_udp(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_udp *mask = ci_flow_item_mask(item);
+
+	if (!CI_FIELD_IS_MASKED(&mask->hdr.dst_port) ||
+			!CI_FIELD_IS_ZERO_OR_MASKED(&mask->hdr.src_port) ||
+			mask->hdr.dgram_len != 0 ||
+			mask->hdr.dgram_cksum != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported or incomplete UDP security flow mask");
+
+	if (!CI_FIELD_IS_ZERO(&mask->hdr.src_port))
+		PMD_DRV_LOG(DEBUG, "Ignoring UDP source port mask for security flow");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_process_udp(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct rte_flow_item_udp *udp_spec = (const struct rte_flow_item_udp *)item->spec;
+	struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+
+	sp_ctx->data.is_udp = 1;
+	sp_ctx->data.udp_hdr.dst_port = udp_spec->hdr.dst_port;
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_validate_esp(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_esp *mask = ci_flow_item_mask(item);
+
+	if (!CI_FIELD_IS_MASKED(&mask->hdr.spi) ||
+			mask->hdr.seq != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported or incomplete ESP security flow mask");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_process_esp(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct rte_flow_item_esp *esp_spec = (const struct rte_flow_item_esp *)item->spec;
+	struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+
+	sp_ctx->data.spi = esp_spec->hdr.spi;
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_validate_ah(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ah *mask = ci_flow_item_mask(item);
+
+	if (!CI_FIELD_IS_MASKED(&mask->spi) ||
+			mask->next_hdr != 0 ||
+			mask->payload_len != 0 ||
+			mask->reserved != 0 ||
+			mask->seq_num != 0)
+		return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_MASK,
+				item, "Unsupported or incomplete AH security flow mask");
+
+	return 0;
+}
+
+static int
+iavf_crypto_sp_process_ah(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct rte_flow_item_ah *ah_spec = (const struct rte_flow_item_ah *)item->spec;
+	struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+
+	sp_ctx->data.spi = ah_spec->spi;
+
+	return 0;
+}
+
+static const struct flow_graph iavf_crypto_sp_flow_graph = {
+	.nodes = (struct flow_graph_node[]) {
+		[IAVF_CRYPTO_SP_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_CRYPTO_SP_NODE_ETH] = {
+			.name = "ETH",
+			.type = RTE_FLOW_ITEM_TYPE_ETH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_eth,
+		},
+		[IAVF_CRYPTO_SP_NODE_IPV4] = {
+			.name = "IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_ipv4,
+			.process = iavf_crypto_sp_process_ipv4,
+		},
+		[IAVF_CRYPTO_SP_NODE_IPV6] = {
+			.name = "IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_ipv6,
+			.process = iavf_crypto_sp_process_ipv6,
+		},
+		[IAVF_CRYPTO_SP_NODE_UDP] = {
+			.name = "UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_udp,
+			.process = iavf_crypto_sp_process_udp,
+		},
+		[IAVF_CRYPTO_SP_NODE_ESP] = {
+			.name = "ESP",
+			.type = RTE_FLOW_ITEM_TYPE_ESP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_esp,
+			.process = iavf_crypto_sp_process_esp,
+		},
+		[IAVF_CRYPTO_SP_NODE_AH] = {
+			.name = "AH",
+			.type = RTE_FLOW_ITEM_TYPE_AH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_crypto_sp_validate_ah,
+			.process = iavf_crypto_sp_process_ah,
+		},
+		[IAVF_CRYPTO_SP_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+		},
+	},
+	.edges = (struct flow_graph_edge[]) {
+		[IAVF_CRYPTO_SP_NODE_START] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_ETH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_ETH] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_IPV4,
+				IAVF_CRYPTO_SP_NODE_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_IPV4] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_UDP,
+				IAVF_CRYPTO_SP_NODE_ESP,
+				IAVF_CRYPTO_SP_NODE_AH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_IPV6] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_UDP,
+				IAVF_CRYPTO_SP_NODE_ESP,
+				IAVF_CRYPTO_SP_NODE_AH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_UDP] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_ESP,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_ESP] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_CRYPTO_SP_NODE_AH] = {
+			.next = (size_t[]) {
+				IAVF_CRYPTO_SP_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+	}
+};
+
+static int
+iavf_flow_crypto_sp_flow_install(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter = IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_crypto_sp_flow *sp_flow = (struct iavf_crypto_sp_flow *)flow;
+	struct iavf_ipsec_flow_item *flow_item = &sp_flow->data;
+	/* the rule id is assigned by the PF, so it is only known after the request */
+	int rule_id = iavf_ipsec_crypto_inbound_security_policy_add(adapter,
+			flow_item->spi,
+			flow_item->is_ipv4,
+			flow_item->is_ipv4 ?
+				flow_item->ipv4_hdr.dst_addr : 0,
+			!flow_item->is_ipv4 ?
+				flow_item->ipv6_hdr.dst_addr.a : NULL,
+			0,
+			flow_item->is_udp,
+			flow_item->udp_hdr.dst_port);
+
+	if (rule_id < 1) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Failed to add IPsec security policy.");
+	}
+	flow_item->id = rule_id;
+
+	return 0;
+}
+
+static int
+iavf_flow_crypto_sp_flow_uninstall(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter = IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_crypto_sp_flow *sp_flow = (struct iavf_crypto_sp_flow *)flow;
+	struct iavf_ipsec_flow_item *flow_item = &sp_flow->data;
+	int ret;
+
+	ret = iavf_ipsec_crypto_security_policy_delete(adapter, flow_item->is_ipv4,
+			flow_item->id);
+	if (ret != 0) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_HANDLE, flow,
+				"Failed to remove IPsec security policy.");
+	}
+
+	return 0;
+}
+
+static int
+iavf_flow_crypto_sp_ctx_finalize(struct ci_flow_engine_ctx *ctx, struct rte_flow_error *error)
+{
+	const struct iavf_crypto_sp_ctx *sp_ctx = (struct iavf_crypto_sp_ctx *)ctx;
+	const struct iavf_security_session *sess = SECURITY_GET_SESS_PRIV(sp_ctx->base.session);
+	uint32_t flow_spi, sess_spi;
+
+	flow_spi = sp_ctx->data.spi;
+	sess_spi = rte_cpu_to_be_32(sess->sa.spi);
+
+	/* SPI value must be non-zero and must match flow SPI */
+	if (flow_spi == 0 || flow_spi != sess_spi) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
+				"Security session SPI does not match flow SPI");
+	}
+	return 0;
+}
+
+static int
+iavf_flow_crypto_sp_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error)
+{
+	const struct iavf_crypto_sp_ctx *sp_ctx = (const struct iavf_crypto_sp_ctx *)ctx;
+	struct iavf_crypto_sp_flow *sp_flow = (struct iavf_crypto_sp_flow *)flow;
+	int ret;
+
+	ret = iavf_flow_security_ctx_to_flow(ctx, flow, error);
+	if (ret != 0)
+		return ret;
+
+	/* copy parsed data from context to flow */
+	sp_flow->data = sp_ctx->data;
+
+	return 0;
+}
+
 static int
 iavf_flow_security_flow_register(struct ci_flow *flow, struct rte_flow_error *error)
 {
@@ -221,16 +647,17 @@ iavf_flow_security_flow_unregister(struct ci_flow *flow, struct rte_flow_error *
 }
 
 static int
-iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
+iavf_flow_security_ctx_init_common(const struct rte_flow_action actions[],
 		const struct rte_flow_attr *attr,
 		struct ci_flow_engine_ctx *ctx,
-		struct rte_flow_error *error)
+		struct rte_flow_error *error,
+		bool require_egress)
 {
 	struct iavf_adapter *adapter =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(ctx->dev_data->dev_private);
 	struct iavf_crypto_ctx *crypto_ctx = (struct iavf_crypto_ctx *)ctx;
 	struct ci_flow_attr_check_param attr_param = {
-		.require_egress = true
+		.require_egress = require_egress,
 	};
 	struct ci_flow_actions_check_param action_param = {
 		.allowed_types = (enum rte_flow_action_type[]){
@@ -240,6 +667,9 @@ iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
 		.max_actions = 1,
 	};
 	struct ci_flow_actions parsed_actions = {0};
+	enum rte_security_ipsec_sa_direction expected_dir = require_egress ?
+		RTE_SECURITY_IPSEC_SA_DIR_EGRESS :
+		RTE_SECURITY_IPSEC_SA_DIR_INGRESS;
 	struct rte_security_session *session;
 	const struct iavf_security_session *iavf_session;
 	int ret;
@@ -279,10 +709,12 @@ iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
 	}
 
 	/* validate session direction matches flow direction */
-	if (iavf_session->direction != RTE_SECURITY_IPSEC_SA_DIR_EGRESS) {
+	if (iavf_session->direction != expected_dir) {
 		return rte_flow_error_set(error, EINVAL,
 				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
-				"Security session direction must be EGRESS for egress flows");
+				require_egress ?
+				"Security session direction must be EGRESS for egress flows" :
+				"Security session direction must be INGRESS for ingress flows");
 	}
 
 	crypto_ctx->session = session;
@@ -290,6 +722,24 @@ iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
 	return 0;
 }
 
+static int
+iavf_flow_crypto_sp_ctx_init(const struct rte_flow_action actions[],
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	return iavf_flow_security_ctx_init_common(actions, attr, ctx, error, false);
+}
+
+static int
+iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	return iavf_flow_security_ctx_init_common(actions, attr, ctx, error, true);
+}
+
 static const struct ci_flow_engine_ops iavf_crypto_sa_ops = {
 	.engine_init = iavf_flow_crypto_engine_init,
 	.ctx_init = iavf_flow_crypto_sa_ctx_init,
@@ -298,6 +748,18 @@ static const struct ci_flow_engine_ops iavf_crypto_sa_ops = {
 	.flow_unregister = iavf_flow_security_flow_unregister,
 };
 
+static const struct ci_flow_engine_ops iavf_crypto_sp_ops = {
+	/* depends on IPsec crypto capability */
+	.engine_init = iavf_flow_crypto_engine_init,
+	.ctx_init = iavf_flow_crypto_sp_ctx_init,
+	.ctx_finalize = iavf_flow_crypto_sp_ctx_finalize,
+	.ctx_to_flow = iavf_flow_crypto_sp_ctx_to_flow,
+	.flow_register = iavf_flow_security_flow_register,
+	.flow_unregister = iavf_flow_security_flow_unregister,
+	.flow_install = iavf_flow_crypto_sp_flow_install,
+	.flow_uninstall = iavf_flow_crypto_sp_flow_uninstall,
+};
+
 const struct ci_flow_engine iavf_crypto_sa_engine = {
 	.name = "iavf_crypto_sa",
 	.ctx_size = sizeof(struct iavf_crypto_ctx),
@@ -318,3 +780,11 @@ const struct ci_flow_engine iavf_crypto_sa_pattern_engine = {
 	.ops = &iavf_crypto_sa_ops,
 	.graph = &iavf_security_graph,
 };
+
+const struct ci_flow_engine iavf_crypto_sp_engine = {
+	.name = "iavf_crypto_sp",
+	.ctx_size = sizeof(struct iavf_crypto_sp_ctx),
+	.flow_size = sizeof(struct iavf_crypto_sp_flow),
+	.graph = &iavf_crypto_sp_flow_graph,
+	.ops = &iavf_crypto_sp_ops,
+};
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 5d3cf6f22b..18b428746b 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -25,6 +25,7 @@ const struct ci_flow_engine_list iavf_flow_engine_list = {
 	{
 		&iavf_crypto_sa_engine,
 		&iavf_crypto_sa_pattern_engine,
+		&iavf_crypto_sp_engine,
 	}
 };
 
@@ -1833,7 +1834,6 @@ iavf_flow_init(struct iavf_adapter *ad)
 	TAILQ_INIT(&vf->flow_list);
 	TAILQ_INIT(&vf->rss_parser_list);
 	TAILQ_INIT(&vf->dist_parser_list);
-	TAILQ_INIT(&vf->ipsec_crypto_parser_list);
 	rte_spinlock_init(&vf->flow_ops_lock);
 
 	RTE_TAILQ_FOREACH_SAFE(engine, &engine_list, node, temp) {
@@ -1891,11 +1891,6 @@ iavf_flow_uninit(struct iavf_adapter *ad)
 		TAILQ_REMOVE(&vf->dist_parser_list, p_parser, node);
 		rte_free(p_parser);
 	}
-
-	while ((p_parser = TAILQ_FIRST(&vf->ipsec_crypto_parser_list))) {
-		TAILQ_REMOVE(&vf->ipsec_crypto_parser_list, p_parser, node);
-		rte_free(p_parser);
-	}
 }
 
 int
@@ -1929,9 +1924,6 @@ iavf_register_parser(struct iavf_flow_parser *parser,
 			}
 		}
 		TAILQ_INSERT_HEAD(list, parser_node, node);
-	} else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO) {
-		list = &vf->ipsec_crypto_parser_list;
-		TAILQ_INSERT_HEAD(list, parser_node, node);
 	} else if (parser->engine->type == IAVF_FLOW_ENGINE_FSUB) {
 		list = &vf->dist_parser_list;
 		TAILQ_INSERT_HEAD(list, parser_node, node);
@@ -1958,8 +1950,6 @@ iavf_unregister_parser(struct iavf_flow_parser *parser,
 	else if ((parser->engine->type == IAVF_FLOW_ENGINE_FDIR) ||
 		 (parser->engine->type == IAVF_FLOW_ENGINE_FSUB))
 		list = &vf->dist_parser_list;
-	else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO)
-		list = &vf->ipsec_crypto_parser_list;
 
 	if (list == NULL)
 		return;
@@ -2207,11 +2197,6 @@ iavf_flow_process_filter(struct rte_eth_dev *dev,
 	if (*engine)
 		return 0;
 
-	*engine = iavf_parse_engine(ad, flow, &vf->ipsec_crypto_parser_list,
-				    attr, pattern, actions, error);
-	if (*engine)
-		return 0;
-
 	rte_flow_error_set(error, EINVAL,
 			   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
 			   "Failed to create parser engine.");
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index ae5f6d9cb0..14a7fa03fa 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -184,6 +184,7 @@
 
 extern const struct ci_flow_engine iavf_crypto_sa_engine;
 extern const struct ci_flow_engine iavf_crypto_sa_pattern_engine;
+extern const struct ci_flow_engine iavf_crypto_sp_engine;
 
 /* raw pattern */
 extern enum rte_flow_item_type iavf_pattern_raw[];
@@ -482,7 +483,6 @@ typedef int (*parse_pattern_action_t)(struct iavf_adapter *ad,
 /* engine types. */
 enum iavf_flow_engine_type {
 	IAVF_FLOW_ENGINE_NONE = 0,
-	IAVF_FLOW_ENGINE_IPSEC_CRYPTO,
 	IAVF_FLOW_ENGINE_FDIR,
 	IAVF_FLOW_ENGINE_HASH,
 	IAVF_FLOW_ENGINE_FSUB,
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.c b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
index ffdd497f92..7ffd199133 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.c
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
@@ -13,7 +13,6 @@
 #include "iavf.h"
 #include "iavf_rxtx.h"
 #include "iavf_log.h"
-#include "iavf_generic_flow.h"
 #include "../common/flow_check.h"
 
 #include "iavf_ipsec_crypto.h"
@@ -651,31 +650,6 @@ iavf_ipsec_crypto_session_create(void *device,
 	return 0;
 }
 
-/**
- * Check if valid ipsec crypto action.
- * SPI must be non-zero and SPI in session must match SPI value
- * passed into function.
- *
- * returns: 0 if invalid session or SPI value equal zero
- * returns: 1 if valid
- */
-uint32_t
-iavf_ipsec_crypto_action_valid(struct iavf_adapter *adapter,
-	const struct rte_security_session *session, uint32_t spi)
-{
-	const struct iavf_security_session *sess = (const void *)session->driver_priv_data;
-
-	/* verify we have a valid session and that it belong to this adapter */
-	if (unlikely(sess == NULL || sess->adapter != adapter))
-		return false;
-
-	/* SPI value must be non-zero and must match flow SPI*/
-	if (spi == 0 || (htonl(sess->sa.spi) != spi))
-		return false;
-
-	return true;
-}
-
 /**
  * Send virtual channel security policy add request to IES driver.
  *
@@ -1676,344 +1650,3 @@ iavf_ipsec_crypto_supported(struct iavf_adapter *adapter)
 
 	return crypto_supported;
 }
-
-#define IAVF_IPSEC_INSET_ESP (\
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_IPSEC_INSET_AH (\
-	IAVF_INSET_AH_SPI)
-
-#define IAVF_IPSEC_INSET_IPV4_NATT_ESP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_IPSEC_INSET_IPV6_NATT_ESP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_ESP_SPI)
-
-enum iavf_ipsec_flow_pt_type {
-	IAVF_PATTERN_ESP = 1,
-	IAVF_PATTERN_AH,
-	IAVF_PATTERN_UDP_ESP,
-};
-enum iavf_ipsec_flow_pt_ip_ver {
-	IAVF_PATTERN_IPV4 = 1,
-	IAVF_PATTERN_IPV6,
-};
-
-#define IAVF_PATTERN(t, ipt) ((void *)((t) | ((ipt) << 4)))
-#define IAVF_PATTERN_TYPE(pt) ((pt) & 0x0F)
-#define IAVF_PATTERN_IP_V(pt) ((pt) >> 4)
-
-static struct iavf_pattern_match_item iavf_ipsec_flow_pattern[] = {
-	{iavf_pattern_eth_ipv4_esp,	IAVF_IPSEC_INSET_ESP,
-			IAVF_PATTERN(IAVF_PATTERN_ESP, IAVF_PATTERN_IPV4)},
-	{iavf_pattern_eth_ipv6_esp,	IAVF_IPSEC_INSET_ESP,
-			IAVF_PATTERN(IAVF_PATTERN_ESP, IAVF_PATTERN_IPV6)},
-	{iavf_pattern_eth_ipv4_ah,	IAVF_IPSEC_INSET_AH,
-			IAVF_PATTERN(IAVF_PATTERN_AH, IAVF_PATTERN_IPV4)},
-	{iavf_pattern_eth_ipv6_ah,	IAVF_IPSEC_INSET_AH,
-			IAVF_PATTERN(IAVF_PATTERN_AH, IAVF_PATTERN_IPV6)},
-	{iavf_pattern_eth_ipv4_udp_esp,	IAVF_IPSEC_INSET_IPV4_NATT_ESP,
-			IAVF_PATTERN(IAVF_PATTERN_UDP_ESP, IAVF_PATTERN_IPV4)},
-	{iavf_pattern_eth_ipv6_udp_esp,	IAVF_IPSEC_INSET_IPV6_NATT_ESP,
-			IAVF_PATTERN(IAVF_PATTERN_UDP_ESP, IAVF_PATTERN_IPV6)},
-};
-
-struct iavf_ipsec_flow_item {
-	uint64_t id;
-	uint8_t is_ipv4;
-	uint32_t spi;
-	struct rte_ether_hdr eth_hdr;
-	union {
-		struct rte_ipv4_hdr ipv4_hdr;
-		struct rte_ipv6_hdr ipv6_hdr;
-	};
-	struct rte_udp_hdr udp_hdr;
-	uint8_t is_udp;
-};
-
-static void
-parse_eth_item(const struct rte_flow_item_eth *item,
-		struct rte_ether_hdr *eth)
-{
-	memcpy(eth->src_addr.addr_bytes,
-			item->hdr.src_addr.addr_bytes, sizeof(eth->src_addr));
-	memcpy(eth->dst_addr.addr_bytes,
-			item->hdr.dst_addr.addr_bytes, sizeof(eth->dst_addr));
-}
-
-static void
-parse_ipv4_item(const struct rte_flow_item_ipv4 *item,
-		struct rte_ipv4_hdr *ipv4)
-{
-	ipv4->src_addr = item->hdr.src_addr;
-	ipv4->dst_addr = item->hdr.dst_addr;
-}
-
-static void
-parse_ipv6_item(const struct rte_flow_item_ipv6 *item,
-		struct rte_ipv6_hdr *ipv6)
-{
-	ipv6->src_addr = item->hdr.src_addr;
-	ipv6->dst_addr = item->hdr.dst_addr;
-}
-
-static void
-parse_udp_item(const struct rte_flow_item_udp *item, struct rte_udp_hdr *udp)
-{
-	udp->dst_port = item->hdr.dst_port;
-	udp->src_port = item->hdr.src_port;
-}
-
-static struct iavf_ipsec_flow_item *
-iavf_ipsec_flow_item_parse(struct iavf_adapter *adapter,
-		const struct rte_flow_item pattern[],
-		const struct rte_security_session *session,
-		uint32_t type)
-{
-	struct iavf_ipsec_flow_item
-		*ipsec_flow = rte_malloc("security-flow-rule",
-		sizeof(struct iavf_ipsec_flow_item), 0);
-	enum iavf_ipsec_flow_pt_type p_type = IAVF_PATTERN_TYPE(type);
-	enum iavf_ipsec_flow_pt_ip_ver p_ip_type = IAVF_PATTERN_IP_V(type);
-
-	if (ipsec_flow == NULL)
-		return NULL;
-
-	ipsec_flow->is_ipv4 = (p_ip_type == IAVF_PATTERN_IPV4);
-
-	if (pattern[0].spec)
-		parse_eth_item((const struct rte_flow_item_eth *)
-				pattern[0].spec, &ipsec_flow->eth_hdr);
-
-	switch (p_type) {
-	case IAVF_PATTERN_ESP:
-		if (ipsec_flow->is_ipv4) {
-			parse_ipv4_item((const struct rte_flow_item_ipv4 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv4_hdr);
-		} else {
-			parse_ipv6_item((const struct rte_flow_item_ipv6 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv6_hdr);
-		}
-		ipsec_flow->spi =
-			((const struct rte_flow_item_esp *)
-					pattern[2].spec)->hdr.spi;
-		break;
-	case IAVF_PATTERN_AH:
-		if (ipsec_flow->is_ipv4) {
-			parse_ipv4_item((const struct rte_flow_item_ipv4 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv4_hdr);
-		} else {
-			parse_ipv6_item((const struct rte_flow_item_ipv6 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv6_hdr);
-		}
-		ipsec_flow->spi =
-			((const struct rte_flow_item_ah *)
-					pattern[2].spec)->spi;
-		break;
-	case IAVF_PATTERN_UDP_ESP:
-		if (ipsec_flow->is_ipv4) {
-			parse_ipv4_item((const struct rte_flow_item_ipv4 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv4_hdr);
-		} else {
-			parse_ipv6_item((const struct rte_flow_item_ipv6 *)
-					pattern[1].spec,
-					&ipsec_flow->ipv6_hdr);
-		}
-		parse_udp_item((const struct rte_flow_item_udp *)
-				pattern[2].spec,
-			&ipsec_flow->udp_hdr);
-		ipsec_flow->is_udp = true;
-		ipsec_flow->spi =
-			((const struct rte_flow_item_esp *)
-					pattern[3].spec)->hdr.spi;
-		break;
-	default:
-		goto flow_cleanup;
-	}
-
-	if (!iavf_ipsec_crypto_action_valid(adapter, session,
-			ipsec_flow->spi))
-		goto flow_cleanup;
-
-	return ipsec_flow;
-
-flow_cleanup:
-	rte_free(ipsec_flow);
-	return NULL;
-}
-
-
-static struct iavf_flow_parser iavf_ipsec_flow_parser;
-
-static int
-iavf_ipsec_flow_init(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_parser *parser;
-
-	if (!vf->vf_res)
-		return -EINVAL;
-
-	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_INLINE_IPSEC_CRYPTO)
-		parser = &iavf_ipsec_flow_parser;
-	else
-		return -ENOTSUP;
-
-	return iavf_register_parser(parser, ad);
-}
-
-static void
-iavf_ipsec_flow_uninit(struct iavf_adapter *ad)
-{
-	iavf_unregister_parser(&iavf_ipsec_flow_parser, ad);
-}
-
-static int
-iavf_ipsec_flow_create(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		void *meta,
-		struct rte_flow_error *error)
-{
-	struct iavf_ipsec_flow_item *ipsec_flow = meta;
-	int flow_id = -1;
-	if (!ipsec_flow) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				"NULL rule.");
-		return -rte_errno;
-	}
-
-	if (ipsec_flow->is_ipv4) {
-		flow_id = iavf_ipsec_crypto_inbound_security_policy_add(ad,
-			ipsec_flow->spi,
-			1,
-			ipsec_flow->ipv4_hdr.dst_addr,
-			NULL,
-			0,
-			ipsec_flow->is_udp,
-			ipsec_flow->udp_hdr.dst_port);
-	} else {
-		flow_id = iavf_ipsec_crypto_inbound_security_policy_add(ad,
-			ipsec_flow->spi,
-			0,
-			0,
-			ipsec_flow->ipv6_hdr.dst_addr.a,
-			0,
-			ipsec_flow->is_udp,
-			ipsec_flow->udp_hdr.dst_port);
-	}
-
-	if (flow_id < 1) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
-				"Failed to add SA.");
-		return -rte_errno;
-	}
-
-	ipsec_flow->id = flow_id;
-	flow->rule = ipsec_flow;
-
-	return 0;
-}
-
-static int
-iavf_ipsec_flow_destroy(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct rte_flow_error *error)
-{
-	struct iavf_ipsec_flow_item *ipsec_flow = flow->rule;
-	if (!ipsec_flow) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				"NULL rule.");
-		return -rte_errno;
-	}
-
-	iavf_ipsec_crypto_security_policy_delete(ad,
-			ipsec_flow->is_ipv4, ipsec_flow->id);
-	return 0;
-}
-
-static int
-iavf_ipsec_flow_parse(struct iavf_adapter *ad,
-		      struct iavf_pattern_match_item *array,
-		      uint32_t array_len,
-		      const struct rte_flow_item pattern[],
-		      const struct rte_flow_action actions[],
-		      const struct rte_flow_attr *attr,
-		      void **meta,
-		      struct rte_flow_error *error)
-{
-	struct ci_flow_actions parsed_actions = {0};
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]){
-			RTE_FLOW_ACTION_TYPE_SECURITY,
-			RTE_FLOW_ACTION_TYPE_END,
-		},
-		.max_actions = 1,
-	};
-	struct iavf_pattern_match_item *item = NULL;
-	struct iavf_ipsec_flow_item *fi = NULL;
-	int ret = -1;
-
-	ret = ci_flow_check_attr(attr, NULL, error);
-	if (ret)
-		return ret;
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret < 0)
-		return ret;
-
-	item = iavf_search_pattern_match_item(pattern, array, array_len, error);
-	if (item == NULL)
-		return -rte_errno;
-
-	if (item->meta != NULL) {
-		const struct rte_security_session *session = parsed_actions.actions[0]->conf;
-		uint32_t type = (uint64_t)(item->meta);
-
-		fi = iavf_ipsec_flow_item_parse(ad, pattern, session, type);
-	}
-	rte_free(item);
-
-	if (fi == NULL)
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION, NULL,
-				"Invalid IPsec flow.");
-
-	if (meta != NULL)
-		*meta = fi;
-	else
-		rte_free(fi);
-
-	return 0;
-}
-
-static struct iavf_flow_engine iavf_ipsec_flow_engine = {
-	.init = iavf_ipsec_flow_init,
-	.uninit = iavf_ipsec_flow_uninit,
-	.create = iavf_ipsec_flow_create,
-	.destroy = iavf_ipsec_flow_destroy,
-	.name = "ipsec_crypto",
-	.type = IAVF_FLOW_ENGINE_IPSEC_CRYPTO,
-	.rule_size = sizeof(struct iavf_ipsec_flow_item),
-};
-
-static struct iavf_flow_parser iavf_ipsec_flow_parser = {
-	.engine = &iavf_ipsec_flow_engine,
-	.array = iavf_ipsec_flow_pattern,
-	.array_len = RTE_DIM(iavf_ipsec_flow_pattern),
-	.parse_pattern_action = iavf_ipsec_flow_parse,
-};
-
-RTE_INIT(iavf_ipsec_flow_engine_register)
-{
-	iavf_register_flow_engine(&iavf_ipsec_flow_engine);
-}
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.h b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
index 2d190504d5..461e89292f 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.h
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
@@ -169,13 +169,6 @@ int iavf_security_get_pkt_md_offset(struct iavf_adapter *adapter);
  */
 int iavf_security_ctx_destroy(struct iavf_adapter *adapter);
 
-/**
- * Verify that the inline IPsec Crypto action is valid for this device
- */
-uint32_t
-iavf_ipsec_crypto_action_valid(struct iavf_adapter *adapter,
-	const struct rte_security_session *session, uint32_t spi);
-
 /**
  * Add inbound security policy rule to hardware
  */
-- 
2.52.0


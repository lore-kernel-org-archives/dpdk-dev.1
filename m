Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F61606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CzM4AdVq
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4340740645;
	Fri, 18 Dec 2026 14:56:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 1B59E40696
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602183; x=1829138183;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=SiwTPospt9uRKeN6fChgEI13aCECyFZmIFVFY4rBRKo=;
 b=CzM4AdVqpcPbfNO/Xze1+dLuHEgYgj7weLSj0LfziADmbsZo+sdybc4a
 JiHz890V3vJUvkxRCQVzjUhcFvz0Dzc7TKNQ7phm2GdF0K537msTqKgaW
 gTPrgy9O6QPOrohcZdkFjyXieDI73kO//xW6WFbsXo8GIzEQytgZYhHl2
 dzIWUwIlRX6MHj4aae5lznaoMZpSUMZZpjU+DzGtpbnNjNm+gil+VwtE1
 mftmR8WNPhHjiBvWq2uvYfZzAuIccWU1KhNZ7Qe81Yk3OoDc4StHV/pGH
 Bt7kha7wlIUUisOqE08rlYYbXvUB/lpU7//soRI1hjjb3DmWtOkRYFTdz g==;
X-CSE-ConnectionGUID: rlRR5Pq1QAyca9rCif1C0Q==
X-CSE-MsgGUID: xrA+zRwZTimKqPV2v+9GqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521222"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521222"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:11 -0800
X-CSE-ConnectionGUID: /pRC/WPeSJqVjyMNI+AMWg==
X-CSE-MsgGUID: JxOlRwfZSO2nquJClno5jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926622"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:10 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 4/9] net/iavf: reimplement egress security parser
Date: Fri, 18 Dec 2026 13:55:57 +0000
Message-ID: <93d35370f39dbf2b853d3e87d9c636a94f255cf4.1797602094.git.anatoly.burakov@intel.com>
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

Move egress security flows to the common flow engine. The device
programs the SA when the session is created, so the flow only needs
to bind to an egress session on the same device and hold a reference
to it until the flow is removed.

The legacy parser ignored the pattern entirely, but the common engine
has to match it against something. For compatibility, accept the
Ethernet/IP/[UDP]/ESP sequences that ipsec-secgw produces, as well as
an empty pattern. Item contents are not used, since the SECURITY
action alone selects the SA.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf_flow_security.c | 320 ++++++++++++++++++++
 drivers/net/intel/iavf/iavf_generic_flow.c  |  13 +-
 drivers/net/intel/iavf/iavf_generic_flow.h  |   4 +-
 drivers/net/intel/iavf/iavf_ipsec_crypto.c  | 140 ---------
 drivers/net/intel/iavf/iavf_ipsec_crypto.h  |  40 +++
 drivers/net/intel/iavf/meson.build          |   1 +
 6 files changed, 372 insertions(+), 146 deletions(-)
 create mode 100644 drivers/net/intel/iavf/iavf_flow_security.c

diff --git a/drivers/net/intel/iavf/iavf_flow_security.c b/drivers/net/intel/iavf/iavf_flow_security.c
new file mode 100644
index 0000000000..4666e78d68
--- /dev/null
+++ b/drivers/net/intel/iavf/iavf_flow_security.c
@@ -0,0 +1,320 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Intel Corporation
+ */
+
+#include <string.h>
+
+#include <rte_security_driver.h>
+
+#include "iavf.h"
+#include "iavf_generic_flow.h"
+#include "iavf_ipsec_crypto.h"
+
+#include "../common/flow_engine.h"
+#include "../common/flow_check.h"
+
+/*
+ * Flows do not program the SA themselves - that is done when the security
+ * session is created. A flow only binds itself to the session, so that the
+ * session cannot be destroyed while flows still reference it.
+ */
+struct iavf_crypto_ctx {
+	struct ci_flow_engine_ctx base;
+	struct rte_security_session *session;
+};
+
+struct iavf_crypto_flow {
+	struct rte_flow base;
+	struct rte_security_session *session;
+};
+
+enum iavf_security_node {
+	IAVF_SECURITY_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_SECURITY_NODE_ETH,
+	IAVF_SECURITY_NODE_IPV4,
+	IAVF_SECURITY_NODE_IPV6,
+	IAVF_SECURITY_NODE_UDP,
+	IAVF_SECURITY_NODE_ESP,
+	IAVF_SECURITY_NODE_END,
+};
+
+static int
+iavf_flow_security_validate_item(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	static const union {
+		struct rte_flow_item_eth eth;
+		struct rte_flow_item_ipv4 ipv4;
+		struct rte_flow_item_ipv6 ipv6;
+		struct rte_flow_item_udp udp;
+		struct rte_flow_item_esp esp;
+	} zero;
+	size_t size;
+	int ret;
+
+	ret = rte_flow_conv(RTE_FLOW_CONV_OP_ITEM_SIZE, &size, sizeof(size),
+			(const void *)(uintptr_t)item->type, error);
+	if (ret < 0)
+		return ret;
+	if (size > sizeof(zero))
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item, "Unexpected security flow item");
+
+	if ((item->spec != NULL && memcmp(item->spec, &zero, size) != 0) ||
+			(item->mask != NULL && memcmp(item->mask, &zero, size) != 0))
+		PMD_DRV_LOG(DEBUG, "Ignoring nonzero spec/mask contents for security flow item %d",
+				item->type);
+
+	return 0;
+}
+
+/* secgw supplies these headers; egress selection uses packet metadata instead. */
+static const struct flow_graph iavf_security_graph = {
+	.nodes = (struct flow_graph_node[]) {
+		[IAVF_SECURITY_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_SECURITY_NODE_ETH] = {
+			.name = "ETH",
+			.type = RTE_FLOW_ITEM_TYPE_ETH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_flow_security_validate_item,
+		},
+		[IAVF_SECURITY_NODE_IPV4] = {
+			.name = "IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_flow_security_validate_item,
+		},
+		[IAVF_SECURITY_NODE_IPV6] = {
+			.name = "IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_flow_security_validate_item,
+		},
+		[IAVF_SECURITY_NODE_UDP] = {
+			.name = "UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_flow_security_validate_item,
+		},
+		[IAVF_SECURITY_NODE_ESP] = {
+			.name = "ESP",
+			.type = RTE_FLOW_ITEM_TYPE_ESP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+				       FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_flow_security_validate_item,
+		},
+		[IAVF_SECURITY_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+		},
+	},
+	.edges = (struct flow_graph_edge[]) {
+		[IAVF_SECURITY_NODE_START] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_ETH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_SECURITY_NODE_ETH] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_IPV4,
+				IAVF_SECURITY_NODE_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_SECURITY_NODE_IPV4] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_UDP,
+				IAVF_SECURITY_NODE_ESP,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_SECURITY_NODE_IPV6] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_UDP,
+				IAVF_SECURITY_NODE_ESP,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_SECURITY_NODE_UDP] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_ESP,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_SECURITY_NODE_ESP] = {
+			.next = (size_t[]) {
+				IAVF_SECURITY_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+	},
+};
+
+static int
+iavf_flow_crypto_engine_init(const struct ci_flow_engine *engine __rte_unused,
+		struct rte_eth_dev_data *dev_data,
+		void *priv __rte_unused)
+{
+	struct iavf_adapter *ad =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev_data->dev_private);
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
+
+	/* depends on IPsec crypto capability */
+	if ((vf->vf_res->vf_cap_flags &
+			VIRTCHNL_VF_OFFLOAD_INLINE_IPSEC_CRYPTO) == 0)
+		return -ENOTSUP;
+
+	return 0;
+}
+
+static int
+iavf_flow_security_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct iavf_crypto_ctx *crypto_ctx = (const struct iavf_crypto_ctx *)ctx;
+	struct iavf_crypto_flow *crypto_flow = (struct iavf_crypto_flow *)flow;
+
+	crypto_flow->session = crypto_ctx->session;
+
+	return 0;
+}
+
+static int
+iavf_flow_security_flow_register(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_crypto_flow *crypto_flow = (struct iavf_crypto_flow *)flow;
+	int ret;
+
+	ret = iavf_ipsec_crypto_session_acquire(crypto_flow->session);
+	if (ret != 0) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+				"Failed to acquire security session");
+	}
+
+	return 0;
+}
+
+static int
+iavf_flow_security_flow_unregister(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_crypto_flow *crypto_flow = (struct iavf_crypto_flow *)flow;
+	int ret;
+
+	ret = iavf_ipsec_crypto_session_release(crypto_flow->session);
+	if (ret != 0) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_HANDLE, flow,
+				"Failed to release security session");
+	}
+
+	return 0;
+}
+
+static int
+iavf_flow_crypto_sa_ctx_init(const struct rte_flow_action actions[],
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(ctx->dev_data->dev_private);
+	struct iavf_crypto_ctx *crypto_ctx = (struct iavf_crypto_ctx *)ctx;
+	struct ci_flow_attr_check_param attr_param = {
+		.require_egress = true
+	};
+	struct ci_flow_actions_check_param action_param = {
+		.allowed_types = (enum rte_flow_action_type[]){
+			RTE_FLOW_ACTION_TYPE_SECURITY,
+			RTE_FLOW_ACTION_TYPE_END,
+		},
+		.max_actions = 1,
+	};
+	struct ci_flow_actions parsed_actions = {0};
+	struct rte_security_session *session;
+	const struct iavf_security_session *iavf_session;
+	int ret;
+
+	/* check if any unsupported attributes are set */
+	ret = ci_flow_check_attr(attr, &attr_param, error);
+	if (ret)
+		return ret;
+
+	/* check if any unsupported actions are present */
+	ret = ci_flow_check_actions(actions, &action_param, &parsed_actions, error);
+	if (ret)
+		return ret;
+
+	/* cast away constness as the session is refcounted at register time */
+	session = RTE_CAST_PTR(struct rte_security_session *,
+			parsed_actions.actions[0]->conf);
+	if (session == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
+				"NULL security session");
+	}
+
+	/* validate the security session */
+	iavf_session = SECURITY_GET_SESS_PRIV(session);
+	if (iavf_session == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
+				"Invalid security session");
+	}
+
+	/* verify session belongs to this adapter */
+	if (iavf_session->adapter != adapter) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
+				"Security session does not belong to this device");
+	}
+
+	/* validate session direction matches flow direction */
+	if (iavf_session->direction != RTE_SECURITY_IPSEC_SA_DIR_EGRESS) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, NULL,
+				"Security session direction must be EGRESS for egress flows");
+	}
+
+	crypto_ctx->session = session;
+
+	return 0;
+}
+
+static const struct ci_flow_engine_ops iavf_crypto_sa_ops = {
+	.engine_init = iavf_flow_crypto_engine_init,
+	.ctx_init = iavf_flow_crypto_sa_ctx_init,
+	.ctx_to_flow = iavf_flow_security_ctx_to_flow,
+	.flow_register = iavf_flow_security_flow_register,
+	.flow_unregister = iavf_flow_security_flow_unregister,
+};
+
+const struct ci_flow_engine iavf_crypto_sa_engine = {
+	.name = "iavf_crypto_sa",
+	.ctx_size = sizeof(struct iavf_crypto_ctx),
+	.flow_size = sizeof(struct iavf_crypto_flow),
+	/* doesn't match patterns */
+	.ops = &iavf_crypto_sa_ops,
+};
+
+/*
+ * legacy engine completely ignored patterns, but we can't do that here, so we
+ * implement pattern matching for the crypto SA engine based on what ipsec-secgw
+ * app produces.
+ */
+const struct ci_flow_engine iavf_crypto_sa_pattern_engine = {
+	.name = "iavf_crypto_sa_pattern",
+	.ctx_size = sizeof(struct iavf_crypto_ctx),
+	.flow_size = sizeof(struct iavf_crypto_flow),
+	.ops = &iavf_crypto_sa_ops,
+	.graph = &iavf_security_graph,
+};
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 1681b0ece2..5d3cf6f22b 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -21,7 +21,12 @@
 #include "../common/flow_check.h"
 #include "../common/flow_engine.h"
 
-const struct ci_flow_engine_list iavf_flow_engine_list = {0};
+const struct ci_flow_engine_list iavf_flow_engine_list = {
+	{
+		&iavf_crypto_sa_engine,
+		&iavf_crypto_sa_pattern_engine,
+	}
+};
 
 static struct iavf_engine_list engine_list =
 		TAILQ_HEAD_INITIALIZER(engine_list);
@@ -1924,8 +1929,7 @@ iavf_register_parser(struct iavf_flow_parser *parser,
 			}
 		}
 		TAILQ_INSERT_HEAD(list, parser_node, node);
-	} else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO ||
-		   parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_EGRESS) {
+	} else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO) {
 		list = &vf->ipsec_crypto_parser_list;
 		TAILQ_INSERT_HEAD(list, parser_node, node);
 	} else if (parser->engine->type == IAVF_FLOW_ENGINE_FSUB) {
@@ -1954,8 +1958,7 @@ iavf_unregister_parser(struct iavf_flow_parser *parser,
 	else if ((parser->engine->type == IAVF_FLOW_ENGINE_FDIR) ||
 		 (parser->engine->type == IAVF_FLOW_ENGINE_FSUB))
 		list = &vf->dist_parser_list;
-	else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO ||
-		 parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_EGRESS)
+	else if (parser->engine->type == IAVF_FLOW_ENGINE_IPSEC_CRYPTO)
 		list = &vf->ipsec_crypto_parser_list;
 
 	if (list == NULL)
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index 5be775fb1d..ae5f6d9cb0 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -182,6 +182,9 @@
 #define IAVF_INSET_L2TPV2 \
 	(IAVF_PROT_L2TPV2 | IAVF_L2TPV2_SESSION_ID)
 
+extern const struct ci_flow_engine iavf_crypto_sa_engine;
+extern const struct ci_flow_engine iavf_crypto_sa_pattern_engine;
+
 /* raw pattern */
 extern enum rte_flow_item_type iavf_pattern_raw[];
 
@@ -483,7 +486,6 @@ enum iavf_flow_engine_type {
 	IAVF_FLOW_ENGINE_FDIR,
 	IAVF_FLOW_ENGINE_HASH,
 	IAVF_FLOW_ENGINE_FSUB,
-	IAVF_FLOW_ENGINE_IPSEC_EGRESS,
 	IAVF_FLOW_ENGINE_MAX,
 };
 
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.c b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
index 576cbaf52c..ffdd497f92 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.c
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
@@ -28,46 +28,6 @@ struct iavf_security_ctx {
 	struct rte_cryptodev_capabilities *crypto_capabilities;
 };
 
-/**
- * iAVF IPsec Crypto Security Session Parameters
- */
-struct iavf_security_session {
-	struct iavf_adapter *adapter;
-
-	/* number of flow rules referencing this session */
-	RTE_ATOMIC(uint16_t) refcnt;
-
-	enum rte_security_ipsec_sa_mode mode;
-	enum rte_security_ipsec_tunnel_type type;
-	enum rte_security_ipsec_sa_direction direction;
-
-	struct {
-		uint32_t spi; /* Security Parameter Index */
-		uint32_t hw_idx; /* SA Index in hardware table */
-	} sa;
-
-	struct {
-		uint8_t enabled :1;
-		union {
-			uint64_t value;
-			struct {
-				uint32_t hi;
-				uint32_t low;
-			};
-		};
-	} esn;
-
-	struct {
-		uint8_t enabled :1;
-	} udp_encap;
-
-	size_t iv_sz;
-	size_t icv_sz;
-	size_t block_sz;
-
-	struct iavf_ipsec_crypto_pkt_metadata pkt_metadata_template;
-};
-
 #define IAVF_SECURITY_SESSION_UNBOUND		0
 #define IAVF_SECURITY_SESSION_REFCNT_MAX	(UINT16_MAX - 1)
 #define IAVF_SECURITY_SESSION_DESTROYING	UINT16_MAX
@@ -1891,7 +1851,6 @@ iavf_ipsec_flow_item_parse(struct iavf_adapter *adapter,
 
 
 static struct iavf_flow_parser iavf_ipsec_flow_parser;
-static struct iavf_flow_parser iavf_ipsec_egress_flow_parser;
 
 static int
 iavf_ipsec_flow_init(struct iavf_adapter *ad)
@@ -2037,86 +1996,6 @@ iavf_ipsec_flow_parse(struct iavf_adapter *ad,
 	return 0;
 }
 
-/*
- * Inline crypto egress flows only associate Tx traffic with a security
- * session; nothing is programmed in hardware, so the engine owns no rule.
- */
-static int
-iavf_ipsec_egress_flow_init(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-
-	if (!vf->vf_res)
-		return -EINVAL;
-
-	if (!(vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_INLINE_IPSEC_CRYPTO))
-		return -ENOTSUP;
-
-	return iavf_register_parser(&iavf_ipsec_egress_flow_parser, ad);
-}
-
-static void
-iavf_ipsec_egress_flow_uninit(struct iavf_adapter *ad)
-{
-	iavf_unregister_parser(&iavf_ipsec_egress_flow_parser, ad);
-}
-
-static int
-iavf_ipsec_egress_flow_create(__rte_unused struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		__rte_unused void *meta,
-		__rte_unused struct rte_flow_error *error)
-{
-	flow->rule = NULL;
-	return 0;
-}
-
-static int
-iavf_ipsec_egress_flow_destroy(__rte_unused struct iavf_adapter *ad,
-		__rte_unused struct rte_flow *flow,
-		__rte_unused struct rte_flow_error *error)
-{
-	return 0;
-}
-
-/* The pattern is not used, as there is nothing to match in hardware. */
-static int
-iavf_ipsec_egress_flow_parse(__rte_unused struct iavf_adapter *ad,
-		__rte_unused struct iavf_pattern_match_item *array,
-		__rte_unused uint32_t array_len,
-		__rte_unused const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		const struct rte_flow_attr *attr,
-		void **meta,
-		struct rte_flow_error *error)
-{
-	struct ci_flow_actions parsed_actions = {0};
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]){
-			RTE_FLOW_ACTION_TYPE_SECURITY,
-			RTE_FLOW_ACTION_TYPE_END,
-		},
-		.max_actions = 1,
-	};
-	struct ci_flow_attr_check_param attr_param = {
-		.require_egress = true,
-	};
-	int ret;
-
-	ret = ci_flow_check_attr(attr, &attr_param, error);
-	if (ret)
-		return ret;
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret < 0)
-		return ret;
-
-	if (meta != NULL)
-		*meta = NULL;
-
-	return 0;
-}
-
 static struct iavf_flow_engine iavf_ipsec_flow_engine = {
 	.init = iavf_ipsec_flow_init,
 	.uninit = iavf_ipsec_flow_uninit,
@@ -2127,15 +2006,6 @@ static struct iavf_flow_engine iavf_ipsec_flow_engine = {
 	.rule_size = sizeof(struct iavf_ipsec_flow_item),
 };
 
-static struct iavf_flow_engine iavf_ipsec_egress_flow_engine = {
-	.init = iavf_ipsec_egress_flow_init,
-	.uninit = iavf_ipsec_egress_flow_uninit,
-	.create = iavf_ipsec_egress_flow_create,
-	.destroy = iavf_ipsec_egress_flow_destroy,
-	.name = "ipsec_egress",
-	.type = IAVF_FLOW_ENGINE_IPSEC_EGRESS,
-};
-
 static struct iavf_flow_parser iavf_ipsec_flow_parser = {
 	.engine = &iavf_ipsec_flow_engine,
 	.array = iavf_ipsec_flow_pattern,
@@ -2143,17 +2013,7 @@ static struct iavf_flow_parser iavf_ipsec_flow_parser = {
 	.parse_pattern_action = iavf_ipsec_flow_parse,
 };
 
-static struct iavf_flow_parser iavf_ipsec_egress_flow_parser = {
-	.engine = &iavf_ipsec_egress_flow_engine,
-	.parse_pattern_action = iavf_ipsec_egress_flow_parse,
-};
-
 RTE_INIT(iavf_ipsec_flow_engine_register)
 {
 	iavf_register_flow_engine(&iavf_ipsec_flow_engine);
 }
-
-RTE_INIT(iavf_ipsec_egress_flow_engine_register)
-{
-	iavf_register_flow_engine(&iavf_ipsec_egress_flow_engine);
-}
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.h b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
index f8eb9f66c8..2d190504d5 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.h
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
@@ -99,6 +99,46 @@ struct iavf_ipsec_crypto_pkt_metadata {
 	uint32_t esn;		        /* Extended Sequence Number (32b/4B) */
 };
 
+/**
+ * iAVF IPsec Crypto Security Session Parameters
+ */
+struct iavf_security_session {
+	struct iavf_adapter *adapter;
+
+	/* number of flow rules referencing this session */
+	RTE_ATOMIC(uint16_t) refcnt;
+
+	enum rte_security_ipsec_sa_mode mode;
+	enum rte_security_ipsec_tunnel_type type;
+	enum rte_security_ipsec_sa_direction direction;
+
+	struct {
+		uint32_t spi; /* Security Parameter Index */
+		uint32_t hw_idx; /* SA Index in hardware table */
+	} sa;
+
+	struct {
+		uint8_t enabled :1;
+		union {
+			uint64_t value;
+			struct {
+				uint32_t hi;
+				uint32_t low;
+			};
+		};
+	} esn;
+
+	struct {
+		uint8_t enabled :1;
+	} udp_encap;
+
+	size_t iv_sz;
+	size_t icv_sz;
+	size_t block_sz;
+
+	struct iavf_ipsec_crypto_pkt_metadata pkt_metadata_template;
+};
+
 /**
  * Inline IPsec Crypto offload is supported
  */
diff --git a/drivers/net/intel/iavf/meson.build b/drivers/net/intel/iavf/meson.build
index 3884043ae6..aec6432454 100644
--- a/drivers/net/intel/iavf/meson.build
+++ b/drivers/net/intel/iavf/meson.build
@@ -17,6 +17,7 @@ sources = files(
         'iavf_vchnl.c',
         'iavf_generic_flow.c',
         'iavf_fdir.c',
+        'iavf_flow_security.c',
         'iavf_hash.c',
         'iavf_osdep.c',
         'iavf_tm.c',
-- 
2.52.0


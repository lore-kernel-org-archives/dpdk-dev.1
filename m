Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E417F606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WXWw/tqL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F10D9406B8;
	Fri, 18 Dec 2026 14:56:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id B204D40646
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602185; x=1829138185;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=D0aqR2fDL7riodFr/fBlKakgV2sZV7yHK7HROsngUUY=;
 b=WXWw/tqL9jiKy2mSX3hxaQt8+PlEVZrzt/UjsPZ4K3TOsr0MW+xoAy7i
 fNO7WzoT0mJN+OekEB2VcLu6XC80IRN77Qs+vETj7Yxnjj+mVa6/x+/ZI
 BYVXDKE4Hqlb4q7TTqpZRdocrD1Oa74ZNwdVhEbBJibXOmWmB0BfX/kfi
 ZRkl2sLkFhrtySERVl8LG9UTrWP+4ku4QeqUJj71Bf9JyQ2u5L39a/9zu
 8YyX1NlnpNCNNMaZ5ag0DjU3yrex55CHaa7P6T4RGpXL4kMA7bUqdiBk0
 4t1jWG4WxSDVsWOKanmy/tCBJ0o8j2J7DlE3NU3t4S+rQv6jRDNVhhEf0 g==;
X-CSE-ConnectionGUID: jEgOpcaFR4+UspFnuDdAAg==
X-CSE-MsgGUID: H/F2TsDxQY+1UYs8GqblrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521232"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521232"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:14 -0800
X-CSE-ConnectionGUID: +bAoalZ2T/CM1N8Sq4tmPQ==
X-CSE-MsgGUID: EjhG+43HSZaQpQ47aifmlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926658"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:13 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 6/9] net/iavf: reimplement flow subscription parser
Date: Fri, 18 Dec 2026 13:55:59 +0000
Message-ID: <16e7263f2e59827656ba4353e72ec0b459335512.1797602094.git.anatoly.burakov@intel.com>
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

Use the common flow graph to translate subscription patterns into
virtchnl's masked-header format. Since the parser now checks locally
which fields and masks the PF request can represent, drop the separate
validate-only request. The PF still checks the rule when the VF sends
the subscription at creation time.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf.h              |   3 -
 drivers/net/intel/iavf/iavf_flow_fsub.c    | 903 +++++++++++++++++++++
 drivers/net/intel/iavf/iavf_fsub.c         | 704 ----------------
 drivers/net/intel/iavf/iavf_generic_flow.c |  19 +-
 drivers/net/intel/iavf/iavf_generic_flow.h |   2 +-
 drivers/net/intel/iavf/iavf_vchnl.c        |  43 -
 drivers/net/intel/iavf/meson.build         |   2 +-
 7 files changed, 907 insertions(+), 769 deletions(-)
 create mode 100644 drivers/net/intel/iavf/iavf_flow_fsub.c
 delete mode 100644 drivers/net/intel/iavf/iavf_fsub.c

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 297380fe4e..88d781aeeb 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -160,7 +160,6 @@ struct iavf_fdir_conf {
 struct iavf_fsub_conf {
 	struct virtchnl_flow_sub sub_fltr;
 	struct virtchnl_flow_unsub unsub_fltr;
-	uint64_t input_set;
 	uint32_t flow_id;
 };
 
@@ -536,8 +535,6 @@ int iavf_flow_sub(struct iavf_adapter *adapter,
 		  struct iavf_fsub_conf *filter);
 int iavf_flow_unsub(struct iavf_adapter *adapter,
 		    struct iavf_fsub_conf *filter);
-int iavf_flow_sub_check(struct iavf_adapter *adapter,
-			struct iavf_fsub_conf *filter);
 void iavf_dev_watchdog_enable(struct iavf_adapter *adapter);
 void iavf_dev_watchdog_disable(struct iavf_adapter *adapter);
 int iavf_handle_hw_reset(struct rte_eth_dev *dev, bool vf_initiated_reset);
diff --git a/drivers/net/intel/iavf/iavf_flow_fsub.c b/drivers/net/intel/iavf/iavf_flow_fsub.c
new file mode 100644
index 0000000000..7b0858085b
--- /dev/null
+++ b/drivers/net/intel/iavf/iavf_flow_fsub.c
@@ -0,0 +1,903 @@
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
+#define IAVF_IPV6_ADDR_LENGTH  16
+#define MAX_INPUT_SET_BYTE     32
+
+#define IAVF_SW_INSET_ETHER ( \
+	IAVF_INSET_DMAC | IAVF_INSET_SMAC | IAVF_INSET_ETHERTYPE)
+#define IAVF_SW_INSET_MAC_IPV4 ( \
+	IAVF_INSET_DMAC | IAVF_INSET_IPV4_DST | IAVF_INSET_IPV4_SRC | \
+	IAVF_INSET_IPV4_PROTO | IAVF_INSET_IPV4_TTL | IAVF_INSET_IPV4_TOS)
+#define IAVF_SW_INSET_MAC_IPV6 ( \
+	IAVF_INSET_DMAC | IAVF_INSET_IPV6_DST | IAVF_INSET_IPV6_SRC | \
+	IAVF_INSET_IPV6_TC | IAVF_INSET_IPV6_HOP_LIMIT | \
+	IAVF_INSET_IPV6_NEXT_HDR)
+
+enum iavf_fsub_action_type {
+	IAVF_FSUB_ACTION_PORT_REPRESENTOR,
+	IAVF_FSUB_ACTION_QUEUE,
+	IAVF_FSUB_ACTION_Q_REGION,
+};
+
+/* Engine context structure extending ci_flow_engine_ctx */
+struct iavf_fsub_ctx {
+	struct ci_flow_engine_ctx base;
+	enum iavf_fsub_action_type action_type;
+	uint8_t priority;
+	union {
+		uint16_t queue_id;
+		struct {
+			uint16_t base_queue;
+			uint16_t queue_region;
+		} q_region;
+	} action_conf;
+	struct virtchnl_flow_sub sub_fltr;
+	uint16_t input_set_bytes;
+	uint64_t input_set;
+	size_t cur_hdr_idx;
+};
+
+/* Engine flow structure extending ci_flow */
+struct iavf_fsub_flow {
+	struct rte_flow base;
+	struct iavf_fsub_conf conf;
+};
+
+enum iavf_fsub_node_id {
+	IAVF_FSUB_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_FSUB_NODE_ETH,
+	IAVF_FSUB_NODE_IPV4,
+	IAVF_FSUB_NODE_IPV6,
+	IAVF_FSUB_NODE_TCP,
+	IAVF_FSUB_NODE_UDP,
+	IAVF_FSUB_NODE_VLAN,
+	IAVF_FSUB_NODE_END,
+	IAVF_FSUB_NODE_MAX,
+};
+
+static int
+iavf_fsub_node_eth_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_eth *eth_spec = item->spec;
+	const struct rte_flow_item_eth *eth_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, ETH);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* Subscription always matches a destination MAC, even without an explicit mask. */
+	fsub_ctx->input_set_bytes += RTE_ETHER_ADDR_LEN;
+	if (eth_spec == NULL && eth_mask == NULL)
+		return 0;
+
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.dst_addr))
+		fsub_ctx->input_set |= IAVF_INSET_DMAC;
+
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.src_addr)) {
+		fsub_ctx->input_set |= IAVF_INSET_SMAC;
+		fsub_ctx->input_set_bytes += RTE_ETHER_ADDR_LEN;
+	}
+
+	if (eth_mask->hdr.ether_type) {
+		fsub_ctx->input_set |= IAVF_INSET_ETHERTYPE;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	memcpy(hdr->buffer_spec, &eth_spec->hdr, sizeof(eth_spec->hdr));
+	memcpy(hdr->buffer_mask, &eth_mask->hdr, sizeof(eth_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_vlan_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_vlan *vlan_spec = item->spec;
+	const struct rte_flow_item_vlan *vlan_mask = ci_flow_item_mask(item);
+
+	/* spec/mask are optional */
+	if (vlan_spec == NULL && vlan_mask == NULL)
+		return 0;
+
+	/* cannot mask eth_proto */
+	if (vlan_mask->hdr.eth_proto) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid VLAN mask");
+	}
+	return 0;
+}
+
+static int
+iavf_fsub_node_vlan_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_vlan *vlan_spec = item->spec;
+	const struct rte_flow_item_vlan *vlan_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, S_VLAN);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* spec/mask are optional */
+	if (vlan_spec == NULL && vlan_mask == NULL)
+		return 0;
+
+	/* if vlan_tci is masked, add it to input set */
+	if (vlan_mask->hdr.vlan_tci) {
+		fsub_ctx->input_set |= IAVF_INSET_VLAN_OUTER;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	/* copy spec/mask */
+	memcpy(hdr->buffer_spec, &vlan_spec->hdr, sizeof(vlan_spec->hdr));
+	memcpy(hdr->buffer_mask, &vlan_mask->hdr, sizeof(vlan_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_ipv4_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ipv4 *ipv4_spec = item->spec;
+	const struct rte_flow_item_ipv4 *ipv4_mask = ci_flow_item_mask(item);
+
+	/* spec/mask are optional */
+	if (ipv4_spec == NULL && ipv4_mask == NULL)
+		return 0;
+
+	/* unsupported fields must not be masked */
+	if (ipv4_mask->hdr.version_ihl ||
+	    ipv4_mask->hdr.total_length ||
+	    ipv4_mask->hdr.packet_id ||
+	    ipv4_mask->hdr.fragment_offset ||
+	    ipv4_mask->hdr.hdr_checksum) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv4 mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_ipv4_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_ipv4 *ipv4_spec = item->spec;
+	const struct rte_flow_item_ipv4 *ipv4_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV4);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* spec/mask are optional */
+	if (ipv4_spec == NULL && ipv4_mask == NULL)
+		return 0;
+
+	/* if src addr is masked, add it to input set */
+	if (!CI_FIELD_IS_ZERO(&ipv4_mask->hdr.src_addr)) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV4_SRC;
+		fsub_ctx->input_set_bytes += 4;
+	}
+
+	/* if dst addr is masked, add it to input set */
+	if (!CI_FIELD_IS_ZERO(&ipv4_mask->hdr.dst_addr)) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV4_DST;
+		fsub_ctx->input_set_bytes += 4;
+	}
+
+	/* if ttl is masked, add it to input set */
+	if (ipv4_mask->hdr.time_to_live) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV4_TTL;
+		fsub_ctx->input_set_bytes += 1;
+	}
+
+	/* if proto is masked, add it to input set */
+	if (ipv4_mask->hdr.next_proto_id) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV4_PROTO;
+		fsub_ctx->input_set_bytes += 1;
+	}
+
+	/* if tos is masked, add it to input set */
+	if (ipv4_mask->hdr.type_of_service) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV4_TOS;
+		fsub_ctx->input_set_bytes += 1;
+	}
+
+	/* copy spec/mask */
+	memcpy(hdr->buffer_spec, &ipv4_spec->hdr, sizeof(ipv4_spec->hdr));
+	memcpy(hdr->buffer_mask, &ipv4_mask->hdr, sizeof(ipv4_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_ipv6_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ipv6 *ipv6_spec = item->spec;
+	const struct rte_flow_item_ipv6 *ipv6_mask = ci_flow_item_mask(item);
+
+	/* spec/mask are optional */
+	if (ipv6_spec == NULL && ipv6_mask == NULL)
+		return 0;
+
+	/* unsupported fields (incl. version and flow label) must not be masked */
+	if (ipv6_mask->hdr.payload_len ||
+	    (rte_be_to_cpu_32(ipv6_mask->hdr.vtc_flow) & ~RTE_IPV6_HDR_TC_MASK)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_ipv6_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_ipv6 *ipv6_spec = item->spec;
+	const struct rte_flow_item_ipv6 *ipv6_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+	size_t i;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* spec/mask are optional */
+	if (ipv6_spec == NULL && ipv6_mask == NULL)
+		return 0;
+
+	/* check if any bytes of src addr are masked */
+	for (i = 0; i < IAVF_IPV6_ADDR_LENGTH; i++) {
+		if (ipv6_mask->hdr.src_addr.a[i] != 0x00) {
+			fsub_ctx->input_set |= IAVF_INSET_IPV6_SRC;
+			fsub_ctx->input_set_bytes++;
+		}
+		if (ipv6_mask->hdr.dst_addr.a[i] != 0x00) {
+			fsub_ctx->input_set |= IAVF_INSET_IPV6_DST;
+			fsub_ctx->input_set_bytes++;
+		}
+	}
+
+	/* if hop limit is masked, add it to input set */
+	if (ipv6_mask->hdr.hop_limits) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV6_HOP_LIMIT;
+		fsub_ctx->input_set_bytes += 1;
+	}
+
+	/* if next header is masked, add it to input set */
+	if (ipv6_mask->hdr.proto) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV6_NEXT_HDR;
+		fsub_ctx->input_set_bytes += 1;
+	}
+
+	/* if traffic class is masked, add it to input set */
+	if (rte_be_to_cpu_32(ipv6_mask->hdr.vtc_flow) & RTE_IPV6_HDR_TC_MASK) {
+		fsub_ctx->input_set |= IAVF_INSET_IPV6_TC;
+		fsub_ctx->input_set_bytes += 4;
+	}
+
+	/* copy spec/mask */
+	memcpy(hdr->buffer_spec, &ipv6_spec->hdr, sizeof(ipv6_spec->hdr));
+	memcpy(hdr->buffer_mask, &ipv6_mask->hdr, sizeof(ipv6_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_tcp_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_tcp *tcp_spec = item->spec;
+	const struct rte_flow_item_tcp *tcp_mask = ci_flow_item_mask(item);
+
+	/* spec/mask are optional */
+	if (tcp_spec == NULL && tcp_mask == NULL)
+		return 0;
+
+	/* unsupported fields must not be masked */
+	if (tcp_mask->hdr.sent_seq ||
+	    tcp_mask->hdr.recv_ack ||
+	    tcp_mask->hdr.data_off ||
+	    tcp_mask->hdr.tcp_flags ||
+	    tcp_mask->hdr.rx_win ||
+	    tcp_mask->hdr.cksum ||
+	    tcp_mask->hdr.tcp_urp) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid TCP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_tcp_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_tcp *tcp_spec = item->spec;
+	const struct rte_flow_item_tcp *tcp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, TCP);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* spec/mask are optional */
+	if (tcp_spec == NULL && tcp_mask == NULL)
+		return 0;
+
+	/* if src port is masked, add it to input set */
+	if (tcp_mask->hdr.src_port) {
+		fsub_ctx->input_set |= IAVF_INSET_TCP_SRC_PORT;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	/* if dst port is masked, add it to input set */
+	if (tcp_mask->hdr.dst_port) {
+		fsub_ctx->input_set |= IAVF_INSET_TCP_DST_PORT;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	/* copy spec/mask */
+	memcpy(hdr->buffer_spec, &tcp_spec->hdr, sizeof(tcp_spec->hdr));
+	memcpy(hdr->buffer_mask, &tcp_mask->hdr, sizeof(tcp_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_udp_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_udp *udp_spec = item->spec;
+	const struct rte_flow_item_udp *udp_mask = ci_flow_item_mask(item);
+
+	/* spec/mask are optional */
+	if (udp_spec == NULL && udp_mask == NULL)
+		return 0;
+
+	/* unsupported fields must not be masked */
+	if (udp_mask->hdr.dgram_len ||
+	    udp_mask->hdr.dgram_cksum) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid UDP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_udp_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct rte_flow_item_udp *udp_spec = item->spec;
+	const struct rte_flow_item_udp *udp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	struct virtchnl_proto_hdr_w_msk *hdr;
+
+	hdr = &hdrs->proto_hdr_w_msk[fsub_ctx->cur_hdr_idx++];
+
+	VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, UDP);
+
+	hdrs->count = fsub_ctx->cur_hdr_idx;
+
+	/* spec/mask are optional */
+	if (udp_spec == NULL && udp_mask == NULL)
+		return 0;
+
+	/* if src port is masked, add it to input set */
+	if (udp_mask->hdr.src_port) {
+		fsub_ctx->input_set |= IAVF_INSET_UDP_SRC_PORT;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	/* if dst port is masked, add it to input set */
+	if (udp_mask->hdr.dst_port) {
+		fsub_ctx->input_set |= IAVF_INSET_UDP_DST_PORT;
+		fsub_ctx->input_set_bytes += 2;
+	}
+
+	/* copy spec/mask */
+	memcpy(hdr->buffer_spec, &udp_spec->hdr, sizeof(udp_spec->hdr));
+	memcpy(hdr->buffer_mask, &udp_mask->hdr, sizeof(udp_mask->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_end_validate(const void *ctx,
+		__rte_unused const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct iavf_fsub_ctx *fsub_ctx = (const struct iavf_fsub_ctx *)ctx;
+
+	/* check max length */
+	if (fsub_ctx->input_set_bytes > MAX_INPUT_SET_BYTE) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Input set size exceeds maximum");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_node_end_process(void *ctx,
+		__rte_unused const struct rte_flow_item *item,
+		__rte_unused struct rte_flow_error *error)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+
+	/* The count offset selects virtchnl's masked-header format. */
+	fsub_ctx->sub_fltr.proto_hdrs.count += VIRTCHNL_MAX_NUM_PROTO_HDRS;
+
+	return 0;
+}
+
+const struct flow_graph iavf_fsub_graph = {
+	.nodes = (struct flow_graph_node[]){
+		[IAVF_FSUB_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_FSUB_NODE_ETH] = {
+			.name = "ETH",
+			.type = RTE_FLOW_ITEM_TYPE_ETH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.process = iavf_fsub_node_eth_process,
+		},
+		[IAVF_FSUB_NODE_VLAN] = {
+			.name = "VLAN",
+			.type = RTE_FLOW_ITEM_TYPE_VLAN,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fsub_node_vlan_validate,
+			.process = iavf_fsub_node_vlan_process,
+		},
+		[IAVF_FSUB_NODE_IPV4] = {
+			.name = "IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fsub_node_ipv4_validate,
+			.process = iavf_fsub_node_ipv4_process,
+		},
+		[IAVF_FSUB_NODE_IPV6] = {
+			.name = "IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fsub_node_ipv6_validate,
+			.process = iavf_fsub_node_ipv6_process,
+		},
+		[IAVF_FSUB_NODE_TCP] = {
+			.name = "TCP",
+			.type = RTE_FLOW_ITEM_TYPE_TCP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fsub_node_tcp_validate,
+			.process = iavf_fsub_node_tcp_process,
+		},
+		[IAVF_FSUB_NODE_UDP] = {
+			.name = "UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fsub_node_udp_validate,
+			.process = iavf_fsub_node_udp_process,
+		},
+		[IAVF_FSUB_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+			.validate = iavf_fsub_node_end_validate,
+			.process = iavf_fsub_node_end_process,
+		},
+	},
+	.edges = (struct flow_graph_edge[]){
+		[IAVF_FSUB_NODE_START] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_ETH,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FSUB_NODE_ETH] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_VLAN,
+				IAVF_FSUB_NODE_IPV4,
+				IAVF_FSUB_NODE_IPV6,
+				IAVF_FSUB_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FSUB_NODE_VLAN] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_IPV4,
+				IAVF_FSUB_NODE_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FSUB_NODE_IPV4] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_TCP,
+				IAVF_FSUB_NODE_UDP,
+				IAVF_FSUB_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FSUB_NODE_IPV6] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_TCP,
+				IAVF_FSUB_NODE_UDP,
+				IAVF_FSUB_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_FSUB_NODE_TCP] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+		[IAVF_FSUB_NODE_UDP] = {
+			.next = (size_t[]){
+				IAVF_FSUB_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			}
+		},
+	},
+};
+
+static int
+iavf_fsub_action_check(const struct ci_flow_actions *actions,
+		       const struct ci_flow_actions_check_param *param,
+		       struct rte_flow_error *error)
+{
+	const struct iavf_adapter *adapter = param->driver_ctx;
+	bool vf = false;
+	size_t i;
+
+	/*
+	 * allowed action types:
+	 * 1. PORT_REPRESENTOR only
+	 * 2. PORT_REPRESENTOR + QUEUE/RSS
+	 */
+
+	for (i = 0; i < actions->count; i++) {
+		const struct rte_flow_action *action = actions->actions[i];
+		switch (action->type) {
+		case RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR:
+		{
+			const struct rte_flow_action_ethdev *act_ethdev = action->conf;
+
+			if (act_ethdev->port_id != adapter->dev_data->port_id) {
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_ethdev,
+						"Invalid port id");
+			}
+			vf = true;
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_RSS:
+		{
+			const struct rte_flow_action_rss *act_qgrp = action->conf;
+
+			/* must be between 2 and 128 and be a power of 2 */
+			if (act_qgrp->queue_num < 2 || act_qgrp->queue_num > 128 ||
+					!rte_is_power_of_2(act_qgrp->queue_num)) {
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_qgrp,
+						"Invalid number of queues in RSS queue group");
+			}
+			/* last queue must not exceed total number of queues */
+			if (act_qgrp->queue[0] + act_qgrp->queue_num > adapter->dev_data->nb_rx_queues) {
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_qgrp,
+						"Invalid queue index in RSS queue group");
+			}
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_QUEUE:
+		{
+			const struct rte_flow_action_queue *act_q = action->conf;
+
+			if (act_q->index >= adapter->dev_data->nb_rx_queues) {
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_q,
+						"Invalid queue index");
+			}
+			break;
+		}
+		default:
+			/* shouldn't happen */
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ACTION, action,
+					"Invalid action type");
+		}
+	}
+	/* QUEUE/RSS must be accompanied by PORT_REPRESENTOR */
+	if (!vf) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION, actions,
+				"Invalid action combination");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_ctx_init(const struct rte_flow_action actions[],
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(ctx->dev_data->dev_private);
+	struct ci_flow_actions parsed_actions = {0};
+	struct ci_flow_actions_check_param param = {
+		.allowed_types = (enum rte_flow_action_type[]){
+			RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR,
+			RTE_FLOW_ACTION_TYPE_RSS,
+			RTE_FLOW_ACTION_TYPE_QUEUE,
+			RTE_FLOW_ACTION_TYPE_END
+		},
+		.max_actions = 2,
+		.check = iavf_fsub_action_check,
+		.driver_ctx = adapter,
+		.rss_queues_contig = true,
+	};
+	struct ci_flow_attr_check_param attr_param = {
+		.allow_priority = true,
+	};
+	int ret = 0;
+	size_t i;
+
+	ret = ci_flow_check_attr(attr, &attr_param, error);
+	if (ret)
+		return ret;
+
+	if (attr->priority > 1) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY, attr,
+				"Only support priority 0 and 1.");
+	}
+
+	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
+	if (ret)
+		return ret;
+
+	fsub_ctx->priority = attr->priority;
+
+	/* port representor action is default */
+	fsub_ctx->action_type = IAVF_FSUB_ACTION_PORT_REPRESENTOR;
+
+	for (i = 0; i < parsed_actions.count; i++) {
+		const struct rte_flow_action *action = parsed_actions.actions[i];
+		switch (action->type) {
+		case RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR:
+			/* nothing to be done */
+			break;
+		case RTE_FLOW_ACTION_TYPE_QUEUE: {
+			const struct rte_flow_action_queue *act_q = action->conf;
+			fsub_ctx->action_type = IAVF_FSUB_ACTION_QUEUE;
+			fsub_ctx->action_conf.queue_id = act_q->index;
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_RSS: {
+			const struct rte_flow_action_rss *act_qgrp = action->conf;
+			fsub_ctx->action_type = IAVF_FSUB_ACTION_Q_REGION;
+			fsub_ctx->action_conf.q_region.base_queue = act_qgrp->queue[0];
+			fsub_ctx->action_conf.q_region.queue_region = act_qgrp->queue_num;
+			break;
+		}
+		default:
+			/* shouldn't happen */
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ACTION, action,
+					"Invalid action type");
+		}
+	}
+
+	return 0;
+}
+
+static int
+iavf_fsub_ctx_finalize(struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_fsub_ctx *fsub_ctx = (struct iavf_fsub_ctx *)ctx;
+	const struct virtchnl_proto_hdrs *hdrs = &fsub_ctx->sub_fltr.proto_hdrs;
+	uint64_t allowed_fields = IAVF_SW_INSET_ETHER;
+	bool vlan = false;
+	size_t i;
+
+	if (fsub_ctx->input_set == IAVF_INSET_NONE) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Invalid pattern");
+	}
+
+	/* The graph guarantees Ethernet, optional VLAN, then IP and optional transport. */
+	for (i = 0; i < fsub_ctx->cur_hdr_idx; i++) {
+		switch (hdrs->proto_hdr_w_msk[i].type) {
+		case VIRTCHNL_PROTO_HDR_S_VLAN:
+			vlan = true;
+			break;
+		case VIRTCHNL_PROTO_HDR_IPV4:
+			allowed_fields = IAVF_SW_INSET_MAC_IPV4;
+			break;
+		case VIRTCHNL_PROTO_HDR_IPV6:
+			allowed_fields = IAVF_SW_INSET_MAC_IPV6;
+			break;
+		case VIRTCHNL_PROTO_HDR_TCP:
+			/* With transport matching, the IP protocol field cannot be masked. */
+			allowed_fields &= ~IAVF_IP_PROTO;
+			allowed_fields |= IAVF_INSET_TCP_SRC_PORT | IAVF_INSET_TCP_DST_PORT;
+			break;
+		case VIRTCHNL_PROTO_HDR_UDP:
+			allowed_fields &= ~IAVF_IP_PROTO;
+			allowed_fields |= IAVF_INSET_UDP_SRC_PORT | IAVF_INSET_UDP_DST_PORT;
+			break;
+		default:
+			break;
+		}
+	}
+
+	if (vlan)
+		allowed_fields |= IAVF_INSET_VLAN_OUTER;
+
+	if (fsub_ctx->input_set & ~allowed_fields) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Invalid input set for pattern");
+	}
+	return 0;
+}
+
+static int
+iavf_fsub_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error)
+{
+	const struct iavf_fsub_ctx *fsub_ctx = (const struct iavf_fsub_ctx *)ctx;
+	struct iavf_fsub_flow *fsub_flow = (struct iavf_fsub_flow *)flow;
+	struct virtchnl_flow_sub *rule = &fsub_flow->conf.sub_fltr;
+	struct virtchnl_filter_action *action = &rule->actions.actions[0];
+
+	memcpy(rule, &fsub_ctx->sub_fltr, sizeof(*rule));
+	rule->priority = fsub_ctx->priority;
+
+	switch (fsub_ctx->action_type) {
+	case IAVF_FSUB_ACTION_PORT_REPRESENTOR:
+		/* An empty action set selects the port representor. */
+		return 0;
+	case IAVF_FSUB_ACTION_QUEUE:
+		action->type = VIRTCHNL_ACTION_QUEUE;
+		action->act_conf.queue.index = fsub_ctx->action_conf.queue_id;
+		break;
+	case IAVF_FSUB_ACTION_Q_REGION:
+		action->type = VIRTCHNL_ACTION_Q_REGION;
+		action->act_conf.queue.index = fsub_ctx->action_conf.q_region.base_queue;
+		action->act_conf.queue.region = fsub_ctx->action_conf.q_region.queue_region;
+		break;
+	default:
+		/* shouldn't happen */
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+				"Invalid action type.");
+	}
+
+	rule->actions.count = 1;
+	return 0;
+}
+
+static int
+iavf_fsub_flow_install(struct ci_flow *flow,
+		struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_fsub_flow *fsub_flow = (struct iavf_fsub_flow *)flow;
+	struct iavf_fsub_conf *filter = &fsub_flow->conf;
+	int ret;
+
+	ret = iavf_flow_sub(adapter, filter);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Failed to add flow subscribe filter");
+	}
+	return 0;
+}
+
+static int
+iavf_fsub_flow_uninstall(struct ci_flow *flow,
+		struct rte_flow_error *error)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_fsub_flow *fsub_flow = (struct iavf_fsub_flow *)flow;
+	struct iavf_fsub_conf *filter = &fsub_flow->conf;
+	int ret;
+
+	ret = iavf_flow_unsub(adapter, filter);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				"Failed to remove flow subscribe filter");
+	}
+	return 0;
+}
+
+static int
+iavf_fsub_engine_init(const struct ci_flow_engine *engine __rte_unused,
+		struct rte_eth_dev_data *dev_data,
+		void *priv __rte_unused)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev_data->dev_private);
+
+	if ((adapter->vf.vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_FSUB_PF) == 0)
+		return -ENOTSUP;
+
+	return 0;
+}
+
+static const struct ci_flow_engine_ops iavf_fsub_ops = {
+	.engine_init = iavf_fsub_engine_init,
+	.ctx_init = iavf_fsub_ctx_init,
+	.ctx_finalize = iavf_fsub_ctx_finalize,
+	.ctx_to_flow = iavf_fsub_ctx_to_flow,
+	.flow_install = iavf_fsub_flow_install,
+	.flow_uninstall = iavf_fsub_flow_uninstall,
+};
+
+const struct ci_flow_engine iavf_fsub_engine = {
+	.name = "iavf_fsub",
+	.ctx_size = sizeof(struct iavf_fsub_ctx),
+	.flow_size = sizeof(struct iavf_fsub_flow),
+	.ops = &iavf_fsub_ops,
+	.graph = &iavf_fsub_graph,
+};
diff --git a/drivers/net/intel/iavf/iavf_fsub.c b/drivers/net/intel/iavf/iavf_fsub.c
deleted file mode 100644
index e4e0e20c4f..0000000000
--- a/drivers/net/intel/iavf/iavf_fsub.c
+++ /dev/null
@@ -1,704 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(c) 2022 Intel Corporation
- */
-
-#include <sys/queue.h>
-#include <stdio.h>
-#include <errno.h>
-#include <stdint.h>
-#include <string.h>
-#include <unistd.h>
-#include <stdarg.h>
-#include <rte_debug.h>
-#include <rte_ether.h>
-#include <rte_ethdev.h>
-#include <rte_log.h>
-#include <rte_malloc.h>
-#include <rte_eth_ctrl.h>
-#include <rte_tailq.h>
-#include <rte_flow_driver.h>
-#include <rte_flow.h>
-#include <iavf.h>
-#include "iavf_generic_flow.h"
-#include "../common/flow_check.h"
-
-#define MAX_QGRP_NUM_TYPE      7
-#define IAVF_IPV6_ADDR_LENGTH  16
-#define MAX_INPUT_SET_BYTE     32
-
-#define IAVF_SW_INSET_ETHER ( \
-	IAVF_INSET_DMAC | IAVF_INSET_SMAC | IAVF_INSET_ETHERTYPE)
-#define IAVF_SW_INSET_MAC_IPV4 ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV4_DST | IAVF_INSET_IPV4_SRC | \
-	IAVF_INSET_IPV4_PROTO | IAVF_INSET_IPV4_TTL | IAVF_INSET_IPV4_TOS)
-#define IAVF_SW_INSET_MAC_VLAN_IPV4 ( \
-	IAVF_SW_INSET_MAC_IPV4 | IAVF_INSET_VLAN_OUTER)
-#define IAVF_SW_INSET_MAC_IPV4_TCP ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV4_DST | IAVF_INSET_IPV4_SRC | \
-	IAVF_INSET_IPV4_TTL | IAVF_INSET_IPV4_TOS | \
-	IAVF_INSET_TCP_DST_PORT | IAVF_INSET_TCP_SRC_PORT)
-#define IAVF_SW_INSET_MAC_IPV4_UDP ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV4_DST | IAVF_INSET_IPV4_SRC | \
-	IAVF_INSET_IPV4_TTL | IAVF_INSET_IPV4_TOS | \
-	IAVF_INSET_UDP_DST_PORT | IAVF_INSET_UDP_SRC_PORT)
-#define IAVF_SW_INSET_MAC_IPV6 ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV6_DST | IAVF_INSET_IPV6_SRC | \
-	IAVF_INSET_IPV6_TC | IAVF_INSET_IPV6_HOP_LIMIT | \
-	IAVF_INSET_IPV6_NEXT_HDR)
-#define IAVF_SW_INSET_MAC_IPV6_TCP ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV6_DST | IAVF_INSET_IPV6_SRC | \
-	IAVF_INSET_IPV6_HOP_LIMIT | IAVF_INSET_IPV6_TC | \
-	IAVF_INSET_TCP_DST_PORT | IAVF_INSET_TCP_SRC_PORT)
-#define IAVF_SW_INSET_MAC_IPV6_UDP ( \
-	IAVF_INSET_DMAC | IAVF_INSET_IPV6_DST | IAVF_INSET_IPV6_SRC | \
-	IAVF_INSET_IPV6_HOP_LIMIT | IAVF_INSET_IPV6_TC | \
-	IAVF_INSET_UDP_DST_PORT | IAVF_INSET_UDP_SRC_PORT)
-
-static struct iavf_flow_parser iavf_fsub_parser;
-
-static struct
-iavf_pattern_match_item iavf_fsub_pattern_list[] = {
-	{iavf_pattern_ethertype,			IAVF_SW_INSET_ETHER,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4,				IAVF_SW_INSET_MAC_IPV4,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_vlan_ipv4,			IAVF_SW_INSET_MAC_VLAN_IPV4,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp,			IAVF_SW_INSET_MAC_IPV4_UDP,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_tcp,			IAVF_SW_INSET_MAC_IPV4_TCP,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6,				IAVF_SW_INSET_MAC_IPV6,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp,			IAVF_SW_INSET_MAC_IPV6_UDP,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_tcp,			IAVF_SW_INSET_MAC_IPV6_TCP,		IAVF_INSET_NONE},
-};
-
-static int
-iavf_fsub_create(struct iavf_adapter *ad, struct rte_flow *flow,
-		 void *meta, struct rte_flow_error *error)
-{
-	struct iavf_fsub_conf *filter = meta;
-	int ret;
-
-	ret = iavf_flow_sub(ad, filter);
-	if (ret) {
-		rte_flow_error_set(error, -ret,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to subscribe flow rule.");
-		return -rte_errno;
-	}
-
-	flow->rule = filter;
-	return ret;
-}
-
-static int
-iavf_fsub_destroy(struct iavf_adapter *ad, struct rte_flow *flow,
-		  struct rte_flow_error *error)
-{
-	struct iavf_fsub_conf *filter;
-	int ret;
-
-	filter = (struct iavf_fsub_conf *)flow->rule;
-
-	ret = iavf_flow_unsub(ad, filter);
-	if (ret) {
-		rte_flow_error_set(error, -ret,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to unsubscribe flow rule.");
-		return -rte_errno;
-	}
-
-	return ret;
-}
-
-static int
-iavf_fsub_validation(struct iavf_adapter *ad,
-		     __rte_unused struct rte_flow *flow,
-		     void *meta,
-		     struct rte_flow_error *error)
-{
-	struct iavf_fsub_conf *filter = meta;
-	int ret;
-
-	ret = iavf_flow_sub_check(ad, filter);
-	if (ret) {
-		rte_flow_error_set(error, -ret,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to validate filter rule.");
-		return -rte_errno;
-	}
-
-	return ret;
-};
-
-static int
-iavf_fsub_parse_pattern(const struct rte_flow_item pattern[],
-			const uint64_t input_set_mask,
-			struct rte_flow_error *error,
-			struct iavf_fsub_conf *filter)
-{
-	struct virtchnl_proto_hdrs *hdrs = &filter->sub_fltr.proto_hdrs;
-	enum rte_flow_item_type item_type;
-	const struct rte_flow_item_eth *eth_spec, *eth_mask;
-	const struct rte_flow_item_ipv4 *ipv4_spec, *ipv4_mask;
-	const struct rte_flow_item_ipv6 *ipv6_spec, *ipv6_mask;
-	const struct rte_flow_item_tcp *tcp_spec, *tcp_mask;
-	const struct rte_flow_item_udp *udp_spec, *udp_mask;
-	const struct rte_flow_item_vlan *vlan_spec, *vlan_mask;
-	const struct rte_flow_item *item = pattern;
-	struct virtchnl_proto_hdr_w_msk *hdr, *hdr1 = NULL;
-	uint64_t outer_input_set = IAVF_INSET_NONE;
-	uint64_t *input = NULL;
-	uint16_t input_set_byte = 0;
-	uint32_t layer = 0;
-
-	for (item = pattern; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
-		if (item->last) {
-			rte_flow_error_set(error, EINVAL,
-					   RTE_FLOW_ERROR_TYPE_ITEM,
-					   item, "Not support range");
-			return -rte_errno;
-		}
-
-		item_type = item->type;
-		switch (item_type) {
-		case RTE_FLOW_ITEM_TYPE_ETH:
-			eth_spec = item->spec;
-			eth_mask = item->mask;
-
-			hdr1 = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, ETH);
-
-			if (eth_spec && eth_mask) {
-				input = &outer_input_set;
-
-				if (!rte_is_zero_ether_addr(&eth_mask->hdr.dst_addr)) {
-					*input |= IAVF_INSET_DMAC;
-					input_set_byte += 6;
-				} else {
-					/* flow subscribe filter will add dst mac in kernel */
-					input_set_byte += 6;
-				}
-
-				if (!rte_is_zero_ether_addr(&eth_mask->hdr.src_addr)) {
-					*input |= IAVF_INSET_SMAC;
-					input_set_byte += 6;
-				}
-
-				if (eth_mask->hdr.ether_type) {
-					*input |= IAVF_INSET_ETHERTYPE;
-					input_set_byte += 2;
-				}
-
-				memcpy(hdr1->buffer_spec, eth_spec,
-					   sizeof(struct rte_ether_hdr));
-				memcpy(hdr1->buffer_mask, eth_mask,
-					   sizeof(struct rte_ether_hdr));
-			} else {
-				/* flow subscribe filter will add dst mac in kernel */
-				input_set_byte += 6;
-			}
-
-			hdrs->count = ++layer;
-			break;
-		case RTE_FLOW_ITEM_TYPE_IPV4:
-			ipv4_spec = item->spec;
-			ipv4_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV4);
-
-			if (ipv4_spec && ipv4_mask) {
-				input = &outer_input_set;
-				/* Check IPv4 mask and update input set */
-				if (ipv4_mask->hdr.version_ihl ||
-					ipv4_mask->hdr.total_length ||
-					ipv4_mask->hdr.packet_id ||
-					ipv4_mask->hdr.hdr_checksum) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "Invalid IPv4 mask.");
-					return -rte_errno;
-				}
-
-				if (ipv4_mask->hdr.src_addr) {
-					*input |= IAVF_INSET_IPV4_SRC;
-					input_set_byte += 4;
-				}
-				if (ipv4_mask->hdr.dst_addr) {
-					*input |= IAVF_INSET_IPV4_DST;
-					input_set_byte += 4;
-				}
-				if (ipv4_mask->hdr.time_to_live) {
-					*input |= IAVF_INSET_IPV4_TTL;
-					input_set_byte++;
-				}
-				if (ipv4_mask->hdr.next_proto_id) {
-					*input |= IAVF_INSET_IPV4_PROTO;
-					input_set_byte++;
-				}
-				if (ipv4_mask->hdr.type_of_service) {
-					*input |= IAVF_INSET_IPV4_TOS;
-					input_set_byte++;
-				}
-
-				memcpy(hdr->buffer_spec, &ipv4_spec->hdr,
-					   sizeof(ipv4_spec->hdr));
-				memcpy(hdr->buffer_mask, &ipv4_mask->hdr,
-					   sizeof(ipv4_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-		case RTE_FLOW_ITEM_TYPE_IPV6: {
-			int j;
-
-			ipv6_spec = item->spec;
-			ipv6_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6);
-
-			if (ipv6_spec && ipv6_mask) {
-				input = &outer_input_set;
-
-				if (ipv6_mask->hdr.payload_len) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "Invalid IPv6 mask");
-					return -rte_errno;
-				}
-
-				for (j = 0; j < IAVF_IPV6_ADDR_LENGTH; j++) {
-					if (ipv6_mask->hdr.src_addr.a[j]) {
-						*input |= IAVF_INSET_IPV6_SRC;
-						break;
-					}
-				}
-				for (j = 0; j < IAVF_IPV6_ADDR_LENGTH; j++) {
-					if (ipv6_mask->hdr.dst_addr.a[j]) {
-						*input |= IAVF_INSET_IPV6_DST;
-						break;
-					}
-				}
-
-				for (j = 0; j < IAVF_IPV6_ADDR_LENGTH; j++) {
-					if (ipv6_mask->hdr.src_addr.a[j])
-						input_set_byte++;
-
-					if (ipv6_mask->hdr.dst_addr.a[j])
-						input_set_byte++;
-				}
-
-				if (ipv6_mask->hdr.proto) {
-					*input |= IAVF_INSET_IPV6_NEXT_HDR;
-					input_set_byte++;
-				}
-				if (ipv6_mask->hdr.hop_limits) {
-					*input |= IAVF_INSET_IPV6_HOP_LIMIT;
-					input_set_byte++;
-				}
-				if (ipv6_mask->hdr.vtc_flow &
-				    rte_cpu_to_be_32(RTE_IPV6_HDR_TC_MASK)) {
-					*input |= IAVF_INSET_IPV6_TC;
-					input_set_byte += 4;
-				}
-
-				memcpy(hdr->buffer_spec, &ipv6_spec->hdr,
-					   sizeof(ipv6_spec->hdr));
-				memcpy(hdr->buffer_mask, &ipv6_mask->hdr,
-					   sizeof(ipv6_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-		}
-		case RTE_FLOW_ITEM_TYPE_UDP:
-			udp_spec = item->spec;
-			udp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, UDP);
-
-			if (udp_spec && udp_mask) {
-				input = &outer_input_set;
-				/* Check UDP mask and update input set*/
-				if (udp_mask->hdr.dgram_len ||
-				    udp_mask->hdr.dgram_cksum) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "Invalid UDP mask");
-					return -rte_errno;
-				}
-
-				if (udp_mask->hdr.src_port) {
-					*input |= IAVF_INSET_UDP_SRC_PORT;
-					input_set_byte += 2;
-				}
-				if (udp_mask->hdr.dst_port) {
-					*input |= IAVF_INSET_UDP_DST_PORT;
-					input_set_byte += 2;
-				}
-
-				memcpy(hdr->buffer_spec, &udp_spec->hdr,
-					   sizeof(udp_spec->hdr));
-				memcpy(hdr->buffer_mask, &udp_mask->hdr,
-					   sizeof(udp_mask->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-		case RTE_FLOW_ITEM_TYPE_TCP:
-			tcp_spec = item->spec;
-			tcp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, TCP);
-
-			if (tcp_spec && tcp_mask) {
-				input = &outer_input_set;
-				/* Check TCP mask and update input set */
-				if (tcp_mask->hdr.sent_seq ||
-					tcp_mask->hdr.recv_ack ||
-					tcp_mask->hdr.data_off ||
-					tcp_mask->hdr.tcp_flags ||
-					tcp_mask->hdr.rx_win ||
-					tcp_mask->hdr.cksum ||
-					tcp_mask->hdr.tcp_urp) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "Invalid TCP mask");
-					return -rte_errno;
-				}
-
-				if (tcp_mask->hdr.src_port) {
-					*input |= IAVF_INSET_TCP_SRC_PORT;
-					input_set_byte += 2;
-				}
-				if (tcp_mask->hdr.dst_port) {
-					*input |= IAVF_INSET_TCP_DST_PORT;
-					input_set_byte += 2;
-				}
-
-				memcpy(hdr->buffer_spec, &tcp_spec->hdr,
-					   sizeof(tcp_spec->hdr));
-				memcpy(hdr->buffer_mask, &tcp_mask->hdr,
-					   sizeof(tcp_mask->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-		case RTE_FLOW_ITEM_TYPE_VLAN:
-			vlan_spec = item->spec;
-			vlan_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr_w_msk[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, S_VLAN);
-
-			if (vlan_spec && vlan_mask) {
-				input = &outer_input_set;
-
-				*input |= IAVF_INSET_VLAN_OUTER;
-
-				if (vlan_mask->hdr.vlan_tci)
-					input_set_byte += 2;
-
-				if (vlan_mask->hdr.eth_proto) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item,
-						"Invalid VLAN input set.");
-					return -rte_errno;
-				}
-
-				memcpy(hdr->buffer_spec, &vlan_spec->hdr,
-					   sizeof(vlan_spec->hdr));
-				memcpy(hdr->buffer_mask, &vlan_mask->hdr,
-					   sizeof(vlan_mask->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-		case RTE_FLOW_ITEM_TYPE_VOID:
-			break;
-		default:
-			rte_flow_error_set(error, EINVAL,
-					   RTE_FLOW_ERROR_TYPE_ITEM, pattern,
-					   "Invalid pattern item.");
-			return -rte_errno;
-		}
-	}
-
-	hdrs->count += VIRTCHNL_MAX_NUM_PROTO_HDRS;
-
-	if (input_set_byte > MAX_INPUT_SET_BYTE) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM,
-				   item, "too much input set");
-		return -rte_errno;
-	}
-
-	if (!outer_input_set || (outer_input_set & ~input_set_mask))
-		return -rte_errno;
-
-	return 0;
-}
-
-static int
-iavf_fsub_parse_action(const struct ci_flow_actions *actions,
-		       uint32_t priority,
-		       struct rte_flow_error *error,
-		       struct iavf_fsub_conf *filter)
-{
-	uint16_t num_actions = 0;
-	size_t i;
-
-	for (i = 0; i < actions->count; i++) {
-		const struct rte_flow_action *action = actions->actions[i];
-		struct virtchnl_filter_action *filter_action =
-				&filter->sub_fltr.actions.actions[num_actions];
-
-		switch (action->type) {
-		case RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR:
-			/* nothing to be done, but skip the action */
-			continue;
-		case RTE_FLOW_ACTION_TYPE_QUEUE:
-		{
-			const struct rte_flow_action_queue *act_q = action->conf;
-			filter_action->type = VIRTCHNL_ACTION_QUEUE;
-			filter_action->act_conf.queue.index = act_q->index;
-			break;
-		}
-		case RTE_FLOW_ACTION_TYPE_RSS:
-		{
-			const struct rte_flow_action_rss *act_qgrp = action->conf;
-
-			filter_action->type = VIRTCHNL_ACTION_Q_REGION;
-			filter_action->act_conf.queue.index = act_qgrp->queue[0];
-			filter_action->act_conf.queue.region = act_qgrp->queue_num;
-			break;
-		}
-		default:
-			/* cannot happen */
-			return rte_flow_error_set(error, EINVAL,
-					RTE_FLOW_ERROR_TYPE_ACTION, action,
-					"Invalid action type.");
-		}
-		filter->sub_fltr.actions.count = ++num_actions;
-	}
-
-	/* 0 denotes lowest priority of recipe and highest priority
-	 * of rte_flow. Change rte_flow priority into recipe priority.
-	 */
-	filter->sub_fltr.priority = priority;
-
-	return 0;
-}
-
-static int
-iavf_fsub_action_check(const struct ci_flow_actions *actions,
-		       const struct ci_flow_actions_check_param *param,
-		       struct rte_flow_error *error)
-{
-	const struct iavf_adapter *ad = param->driver_ctx;
-	bool vf = false;
-	size_t i;
-
-	/*
-	 * allowed action types:
-	 * 1. PORT_REPRESENTOR only
-	 * 2. PORT_REPRESENTOR + QUEUE/RSS
-	 */
-
-	for (i = 0; i < actions->count; i++) {
-		const struct rte_flow_action *action = actions->actions[i];
-		switch (action->type) {
-		case RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR:
-		{
-			const struct rte_flow_action_ethdev *act_ethdev = action->conf;
-
-			if (act_ethdev->port_id != ad->dev_data->port_id) {
-				return rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_ethdev,
-						"Invalid port id");
-			}
-			vf = true;
-			break;
-		}
-		case RTE_FLOW_ACTION_TYPE_RSS:
-		{
-			const struct rte_flow_action_rss *act_qgrp = action->conf;
-
-			/* must be between 2 and 128 and be a power of 2 */
-			if (act_qgrp->queue_num < 2 || act_qgrp->queue_num > 128 ||
-					!rte_is_power_of_2(act_qgrp->queue_num)) {
-				return rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_qgrp,
-						"Invalid number of queues in RSS queue group");
-			}
-			/* last queue must not exceed total number of queues */
-			if (act_qgrp->queue[0] + act_qgrp->queue_num > ad->dev_data->nb_rx_queues) {
-				return rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_qgrp,
-						"Invalid queue index in RSS queue group");
-			}
-			break;
-		}
-		case RTE_FLOW_ACTION_TYPE_QUEUE:
-		{
-			const struct rte_flow_action_queue *act_q = action->conf;
-
-			if (act_q->index >= ad->dev_data->nb_rx_queues) {
-				return rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ACTION_CONF, act_q,
-						"Invalid queue index");
-			}
-			break;
-		}
-		default:
-			/* shouldn't happen */
-			return rte_flow_error_set(error, EINVAL,
-					RTE_FLOW_ERROR_TYPE_ACTION, action,
-					"Invalid action type");
-		}
-	}
-	/* QUEUE/RSS must be accompanied by PORT_REPRESENTOR */
-	if (!vf) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION, actions,
-				"Invalid action combination");
-	}
-
-	return 0;
-}
-
-static int
-iavf_fsub_parse(struct iavf_adapter *ad,
-		struct iavf_pattern_match_item *array,
-		uint32_t array_len,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		const struct rte_flow_attr *attr,
-		void **meta,
-		struct rte_flow_error *error)
-{
-	struct ci_flow_actions parsed_actions = {0};
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]){
-			RTE_FLOW_ACTION_TYPE_PORT_REPRESENTOR,
-			RTE_FLOW_ACTION_TYPE_RSS,
-			RTE_FLOW_ACTION_TYPE_QUEUE,
-			RTE_FLOW_ACTION_TYPE_END
-		},
-		.max_actions = 2,
-		.check = iavf_fsub_action_check,
-		.driver_ctx = ad,
-		.rss_queues_contig = true,
-	};
-	struct iavf_fsub_conf *filter;
-	struct iavf_pattern_match_item *pattern_match_item = NULL;
-	struct ci_flow_attr_check_param attr_param = {
-		.allow_priority = true,
-	};
-	int ret = 0;
-
-	filter = rte_zmalloc(NULL, sizeof(*filter), 0);
-	if (!filter) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "No memory for iavf_fsub_conf_ptr");
-		return -ENOMEM;
-	}
-
-	ret = ci_flow_check_attr(attr, &attr_param, error);
-	if (ret)
-		goto error;
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret)
-		goto error;
-
-	if (attr->priority > 1) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
-				   attr, "Only support priority 0 and 1.");
-		ret = -rte_errno;
-		goto error;
-	}
-
-	/* search flow subscribe pattern */
-	pattern_match_item = iavf_search_pattern_match_item(pattern, array,
-							    array_len, error);
-	if (!pattern_match_item) {
-		ret = -rte_errno;
-		goto error;
-	}
-
-	/* parse flow subscribe pattern */
-	ret = iavf_fsub_parse_pattern(pattern,
-				      pattern_match_item->input_set_mask,
-				      error, filter);
-	if (ret)
-		goto error;
-
-	/* parse flow subscribe pattern action */
-	ret = iavf_fsub_parse_action(&parsed_actions, attr->priority, error, filter);
-
-error:
-	if (!ret && meta)
-		*meta = filter;
-	else
-		rte_free(filter);
-
-	rte_free(pattern_match_item);
-	return ret;
-}
-
-static int
-iavf_fsub_init(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_parser *parser;
-
-	if (!vf->vf_res)
-		return -EINVAL;
-
-	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_FSUB_PF)
-		parser = &iavf_fsub_parser;
-	else
-		return -ENOTSUP;
-
-	return iavf_register_parser(parser, ad);
-}
-
-static void
-iavf_fsub_uninit(struct iavf_adapter *ad)
-{
-	iavf_unregister_parser(&iavf_fsub_parser, ad);
-}
-
-static struct
-iavf_flow_engine iavf_fsub_engine = {
-	.init = iavf_fsub_init,
-	.uninit = iavf_fsub_uninit,
-	.create = iavf_fsub_create,
-	.destroy = iavf_fsub_destroy,
-	.validation = iavf_fsub_validation,
-	.name = "fsub",
-	.type = IAVF_FLOW_ENGINE_FSUB,
-	.rule_size = sizeof(struct iavf_fsub_conf),
-};
-
-static struct
-iavf_flow_parser iavf_fsub_parser = {
-	.engine = &iavf_fsub_engine,
-	.array = iavf_fsub_pattern_list,
-	.array_len = RTE_DIM(iavf_fsub_pattern_list),
-	.parse_pattern_action = iavf_fsub_parse,
-};
-
-RTE_INIT(iavf_fsub_engine_init)
-{
-	iavf_register_flow_engine(&iavf_fsub_engine);
-}
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 18b428746b..5e20a4d3af 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -23,6 +23,7 @@
 
 const struct ci_flow_engine_list iavf_flow_engine_list = {
 	{
+		&iavf_fsub_engine,
 		&iavf_crypto_sa_engine,
 		&iavf_crypto_sa_pattern_engine,
 		&iavf_crypto_sp_engine,
@@ -1899,8 +1900,6 @@ iavf_register_parser(struct iavf_flow_parser *parser,
 {
 	struct iavf_parser_list *list = NULL;
 	struct iavf_flow_parser_node *parser_node;
-	struct iavf_flow_parser_node *existing_node;
-	void *temp;
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 
 	parser_node = rte_zmalloc("iavf_parser", sizeof(*parser_node), 0);
@@ -1914,25 +1913,12 @@ iavf_register_parser(struct iavf_flow_parser *parser,
 		list = &vf->rss_parser_list;
 		TAILQ_INSERT_TAIL(list, parser_node, node);
 	} else if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR) {
-		list = &vf->dist_parser_list;
-		RTE_TAILQ_FOREACH_SAFE(existing_node, list, node, temp) {
-			if (existing_node->parser->engine->type ==
-			    IAVF_FLOW_ENGINE_FSUB) {
-				TAILQ_INSERT_AFTER(list, existing_node,
-						   parser_node, node);
-				goto DONE;
-			}
-		}
-		TAILQ_INSERT_HEAD(list, parser_node, node);
-	} else if (parser->engine->type == IAVF_FLOW_ENGINE_FSUB) {
 		list = &vf->dist_parser_list;
 		TAILQ_INSERT_HEAD(list, parser_node, node);
 	} else {
 		rte_free(parser_node);
 		return -EINVAL;
 	}
-
-DONE:
 	return 0;
 }
 
@@ -1947,8 +1933,7 @@ iavf_unregister_parser(struct iavf_flow_parser *parser,
 
 	if (parser->engine->type == IAVF_FLOW_ENGINE_HASH)
 		list = &vf->rss_parser_list;
-	else if ((parser->engine->type == IAVF_FLOW_ENGINE_FDIR) ||
-		 (parser->engine->type == IAVF_FLOW_ENGINE_FSUB))
+	else if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR)
 		list = &vf->dist_parser_list;
 
 	if (list == NULL)
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index 14a7fa03fa..13acba4ab4 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -185,6 +185,7 @@
 extern const struct ci_flow_engine iavf_crypto_sa_engine;
 extern const struct ci_flow_engine iavf_crypto_sa_pattern_engine;
 extern const struct ci_flow_engine iavf_crypto_sp_engine;
+extern const struct ci_flow_engine iavf_fsub_engine;
 
 /* raw pattern */
 extern enum rte_flow_item_type iavf_pattern_raw[];
@@ -485,7 +486,6 @@ enum iavf_flow_engine_type {
 	IAVF_FLOW_ENGINE_NONE = 0,
 	IAVF_FLOW_ENGINE_FDIR,
 	IAVF_FLOW_ENGINE_HASH,
-	IAVF_FLOW_ENGINE_FSUB,
 	IAVF_FLOW_ENGINE_MAX,
 };
 
diff --git a/drivers/net/intel/iavf/iavf_vchnl.c b/drivers/net/intel/iavf/iavf_vchnl.c
index cc724b1fb7..b37c813a6b 100644
--- a/drivers/net/intel/iavf/iavf_vchnl.c
+++ b/drivers/net/intel/iavf/iavf_vchnl.c
@@ -2171,49 +2171,6 @@ iavf_flow_unsub(struct iavf_adapter *adapter, struct iavf_fsub_conf *filter)
 	return err;
 }
 
-int
-iavf_flow_sub_check(struct iavf_adapter *adapter,
-		    struct iavf_fsub_conf *filter)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
-	struct virtchnl_flow_sub *fsub_cfg;
-	uint8_t msg_buf[IAVF_AQ_BUF_SZ] = {0};
-	struct iavf_cmd_info args;
-	int err;
-
-	filter->sub_fltr.vsi_id = vf->vsi_res->vsi_id;
-	filter->sub_fltr.validate_only = 1;
-
-	args.ops = VIRTCHNL_OP_FLOW_SUBSCRIBE;
-	args.in_args = (uint8_t *)(&filter->sub_fltr);
-	args.in_args_size = sizeof(*(&filter->sub_fltr));
-	args.out_buffer = msg_buf;
-	args.out_size = IAVF_AQ_BUF_SZ;
-
-	err = iavf_execute_vf_cmd_safe(adapter, &args);
-	if (err) {
-		PMD_DRV_LOG(ERR, "Failed to check flow subscription rule");
-		return err;
-	}
-
-	fsub_cfg = (struct virtchnl_flow_sub *)args.out_buffer;
-
-	if (fsub_cfg->status == VIRTCHNL_FSUB_SUCCESS) {
-		PMD_DRV_LOG(INFO, "Succeed in checking rule request by PF");
-	} else if (fsub_cfg->status == VIRTCHNL_FSUB_FAILURE_RULE_INVALID) {
-		PMD_DRV_LOG(ERR, "Failed to check rule request due to "
-				 "parameters validation or HW doesn't "
-				 "support");
-		err = -1;
-	} else {
-		PMD_DRV_LOG(ERR, "Failed to check rule request due to other "
-				 "reasons");
-		err = -1;
-	}
-
-	return err;
-}
-
 int
 iavf_add_del_rss_cfg(struct iavf_adapter *adapter,
 		     struct virtchnl_rss_cfg *rss_cfg, bool add)
diff --git a/drivers/net/intel/iavf/meson.build b/drivers/net/intel/iavf/meson.build
index aec6432454..3f5d89e3ab 100644
--- a/drivers/net/intel/iavf/meson.build
+++ b/drivers/net/intel/iavf/meson.build
@@ -18,11 +18,11 @@ sources = files(
         'iavf_generic_flow.c',
         'iavf_fdir.c',
         'iavf_flow_security.c',
+        'iavf_flow_fsub.c',
         'iavf_hash.c',
         'iavf_osdep.c',
         'iavf_tm.c',
         'iavf_ipsec_crypto.c',
-        'iavf_fsub.c',
 )
 
 if arch_subdir == 'x86'
-- 
2.52.0


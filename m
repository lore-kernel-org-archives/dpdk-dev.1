Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5339606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NnikfGlU
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A227740B99;
	Fri, 18 Dec 2026 14:56:32 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E80B40696
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602185; x=1829138185;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=tBiJJhNdsOm8w/LFDSYomq00VP5IPIrkRXwjXS5+HgY=;
 b=NnikfGlULjUY3zijRcmBrtnv5xke8roirevbjnmnWAQmd6Zhha70EQGd
 aEUlFStM/9v17YjAPGffe7H3wJTB21QtraytvTWe0p9cZwipIJR7XHxAt
 UTzpaT4pfP0WTnDkJWn4pJkusC1ElWB0crwKt8sq/o+phQqc/tkaiD/UH
 c+F4gc8OMB/KA+Km+wvF5xagYuBVB/kQklNp9KsCMf2rB/nvo+gmG/ryF
 Lfmc6qi6ERx5YwawneB5/EbsbAln/C8apgxF1lYxzakc7Q2V1kVKvLvce
 +Lxa5ggnUDSY044V25CpriaNunsZq6yaos5zdWHAI0qOVvQv8hKXxE8En A==;
X-CSE-ConnectionGUID: uFq7mFe9Tn2GLIzg/OijxA==
X-CSE-MsgGUID: xgS/P+0cTmyf/PQiBB8umA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521240"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521240"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:18 -0800
X-CSE-ConnectionGUID: Lz0V7fDBQZC8iiaQKQrDFQ==
X-CSE-MsgGUID: sDCtPffDSESuSEI/zCAXdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926712"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:16 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org, Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v1 8/9] net/iavf: reimplement FDIR parser
Date: Fri, 18 Dec 2026 13:56:01 +0000
Message-ID: <565ea391f37ffd0504c45365fd10dcdef89305e1.1797602094.git.anatoly.burakov@intel.com>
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

Move Flow Director to the common flow graph. The PF's choice of
matchable fields depends on the full header sequence, so validate
the input set after the parser has seen the entire pattern. RAW
patterns bypass this check because their byte mask supplies the
input set directly.

Have the engine track MARK rules as they are registered and removed.
Rx only needs to change how it processes marks when the first such
rule appears or the last one goes away.

With the last parser migrated, remove the legacy dispatcher.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 doc/guides/nics/intel_vf.rst               |   17 +
 drivers/net/intel/iavf/iavf.h              |   16 +-
 drivers/net/intel/iavf/iavf_ethdev.c       |   19 +-
 drivers/net/intel/iavf/iavf_fdir.c         | 1618 ------------
 drivers/net/intel/iavf/iavf_flow_fdir.c    | 2572 ++++++++++++++++++++
 drivers/net/intel/iavf/iavf_generic_flow.c | 2345 +-----------------
 drivers/net/intel/iavf/iavf_generic_flow.h |  347 +--
 drivers/net/intel/iavf/iavf_hash.c         |   17 -
 drivers/net/intel/iavf/iavf_rxtx.c         |    1 +
 drivers/net/intel/iavf/iavf_rxtx.h         |   35 +-
 drivers/net/intel/iavf/iavf_vchnl.c        |   44 -
 drivers/net/intel/iavf/meson.build         |    2 +-
 12 files changed, 2626 insertions(+), 4407 deletions(-)
 delete mode 100644 drivers/net/intel/iavf/iavf_fdir.c
 create mode 100644 drivers/net/intel/iavf/iavf_flow_fdir.c

diff --git a/doc/guides/nics/intel_vf.rst b/doc/guides/nics/intel_vf.rst
index 51e1f49607..eeb5482473 100644
--- a/doc/guides/nics/intel_vf.rst
+++ b/doc/guides/nics/intel_vf.rst
@@ -127,6 +127,23 @@ IAVF PMD parameters
     * ``offload``: Check for use of an unsupported offload flag.
 
 
+IAVF Flow Director actions
+^^^^^^^^^^^^^^^^^^^^^^^^^
+
+Flow Director supports one destination action (``PASSTHRU``, ``DROP``,
+``QUEUE`` or ``RSS``), optionally combined with ``MARK``.
+A standalone ``MARK`` action implies ``PASSTHRU``.
+Mark IDs range from 0 to ``0xfffffffe``; ``0xffffffff`` is reserved for
+packets without a Flow Director match.
+
+The Flow Director ``RSS`` action only selects a queue region using the port's
+RSS configuration. It requires contiguous queue indices and a power-of-two
+queue count from 2 to 128, limited by the PF's queue-region capability and
+the configured Rx queues.
+The hash function must be ``RTE_ETH_HASH_FUNCTION_DEFAULT``;
+``level``, ``types`` and ``key_len`` must be zero and ``key`` must be NULL.
+Explicit per-rule RSS hash settings are not supported.
+
 HW-Specific Notes For IAVF
 ^^^^^^^^^^^^^^^^^^^^^^^^^^
 
diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 48325a8534..d2723a33b0 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -19,6 +19,7 @@
 #include "rte_pmd_iavf.h"
 
 #include "../common/flow_engine.h"
+#include "../common/flow_util.h"
 
 #define IAVF_AQ_LEN               32
 #define IAVF_AQ_BUF_SZ            4096
@@ -143,16 +144,9 @@ struct iavf_vsi {
 	struct iavf_eth_xstats eth_stats_offset;
 };
 
-struct rte_flow;
-TAILQ_HEAD(iavf_flow_list, rte_flow);
-
-struct iavf_flow_parser_node;
-TAILQ_HEAD(iavf_parser_list, iavf_flow_parser_node);
-
 struct iavf_fdir_conf {
 	struct virtchnl_fdir_add add_fltr;
 	struct virtchnl_fdir_del del_fltr;
-	uint64_t input_set;
 	uint32_t flow_id;
 	uint32_t mark_flag;
 };
@@ -278,10 +272,7 @@ struct iavf_info {
 	uint16_t max_rss_qregion; /* max RSS queue region supported by PF */
 	struct iavf_qv_map *qv_map; /* queue vector mapping */
 	struct ci_flow_engine_conf flow_engine_conf;
-	struct iavf_flow_list flow_list;
-	rte_spinlock_t flow_ops_lock;
 	rte_spinlock_t aq_lock;
-	struct iavf_parser_list dist_parser_list;
 
 	/* indicate large VF support enabled or not */
 	bool lv_enabled;
@@ -395,7 +386,7 @@ struct iavf_adapter {
 	RTE_ATOMIC(bool) no_poll;
 	enum iavf_rx_func_type rx_func_type;
 	enum iavf_tx_func_type tx_func_type;
-	uint16_t fdir_ref_cnt;
+	ci_usage_count_t fdir_mark_use_count;
 	rte_spinlock_t phc_sync_lock;
 	uint8_t phc_sync_ticks;
 	bool phc_sync_paused;
@@ -502,8 +493,6 @@ int iavf_add_del_eth_addr(struct iavf_adapter *adapter,
 int iavf_add_del_vlan(struct iavf_adapter *adapter, uint16_t vlanid, bool add);
 int iavf_fdir_add(struct iavf_adapter *adapter, struct iavf_fdir_conf *filter);
 int iavf_fdir_del(struct iavf_adapter *adapter, struct iavf_fdir_conf *filter);
-int iavf_fdir_check(struct iavf_adapter *adapter,
-		struct iavf_fdir_conf *filter);
 int iavf_add_del_rss_cfg(struct iavf_adapter *adapter,
 			 struct virtchnl_rss_cfg *rss_cfg, bool add);
 int iavf_get_hena_caps(struct iavf_adapter *adapter, uint64_t *caps);
@@ -539,7 +528,6 @@ void iavf_dev_watchdog_disable(struct iavf_adapter *adapter);
 int iavf_handle_hw_reset(struct rte_eth_dev *dev, bool vf_initiated_reset);
 void iavf_set_no_poll(struct iavf_adapter *adapter, bool link_change);
 bool is_iavf_supported(struct rte_eth_dev *dev);
-void iavf_hash_uninit(struct iavf_adapter *ad);
 void iavf_resume_pending_start(struct rte_eth_dev *dev);
 int iavf_phc_get_time(struct iavf_adapter *adapter, uint64_t *time);
 
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 2c1146175e..55a7b4dffe 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -3131,9 +3131,10 @@ iavf_dev_init(struct rte_eth_dev *eth_dev)
 	iavf_enable_irq0(hw);
 	vf->aq_intr_enabled = true;
 
-	ret = iavf_flow_init(adapter);
+	ret = ci_flow_engine_conf_init(&vf->flow_engine_conf,
+			&iavf_flow_engine_list, eth_dev->data);
 	if (ret) {
-		PMD_INIT_LOG(ERR, "Failed to initialize flow");
+		PMD_INIT_LOG(ERR, "Failed to initialize flow engines");
 		goto flow_init_err;
 	}
 
@@ -3175,8 +3176,8 @@ iavf_dev_init(struct rte_eth_dev *eth_dev)
 
 security_init_err:
 	iavf_security_ctx_destroy(adapter);
-	iavf_flow_uninit(adapter);
-
+	ci_flow_engine_conf_cleanup(&vf->flow_engine_conf);
+	ci_flow_engine_conf_reset(&vf->flow_engine_conf);
 flow_init_err:
 	vf->aq_intr_enabled = false;
 	iavf_disable_irq0(hw);
@@ -3255,12 +3256,10 @@ iavf_dev_close(struct rte_eth_dev *dev)
 	dev->data->mac_addrs = NULL;
 
 	/* Skip the virtchnl-emitting teardown on a PF-initiated reset */
-	if (!vf->pf_reset_in_progress) {
-		/* remove RSS configuration */
-		iavf_hash_uninit(adapter);
-		iavf_flow_flush(dev, NULL);
-	}
-	iavf_flow_uninit(adapter);
+	if (!vf->pf_reset_in_progress)
+		ci_flow_flush(&vf->flow_engine_conf, NULL);
+	ci_flow_engine_conf_cleanup(&vf->flow_engine_conf);
+	ci_flow_engine_conf_reset(&vf->flow_engine_conf);
 
 	/* flows hold references on security sessions, so tear them down first */
 	iavf_security_ctx_destroy(adapter);
diff --git a/drivers/net/intel/iavf/iavf_fdir.c b/drivers/net/intel/iavf/iavf_fdir.c
deleted file mode 100644
index 7b9d3aac7f..0000000000
--- a/drivers/net/intel/iavf/iavf_fdir.c
+++ /dev/null
@@ -1,1618 +0,0 @@
-/* SPDX-License-Identifier: BSD-3-Clause
- * Copyright(c) 2020 Intel Corporation
- */
-
-#include <sys/queue.h>
-#include <stdio.h>
-#include <errno.h>
-#include <stdint.h>
-#include <string.h>
-#include <unistd.h>
-#include <stdarg.h>
-
-#include <rte_ether.h>
-#include <ethdev_driver.h>
-#include <rte_malloc.h>
-#include <rte_tailq.h>
-
-#include "iavf.h"
-#include "iavf_generic_flow.h"
-#include "../common/flow_check.h"
-#include "virtchnl.h"
-#include "iavf_rxtx.h"
-
-#define IAVF_FDIR_MAX_QREGION_SIZE 128
-
-#define IAVF_FDIR_IPV6_TC_OFFSET 20
-#define IAVF_IPV6_TC_MASK  (0xFF << IAVF_FDIR_IPV6_TC_OFFSET)
-
-#define IAVF_GTPU_EH_DWLINK 0
-#define IAVF_GTPU_EH_UPLINK 1
-
-#define IAVF_FDIR_INSET_ETH (\
-	IAVF_INSET_DMAC | IAVF_INSET_SMAC | IAVF_INSET_ETHERTYPE)
-
-#define IAVF_FDIR_INSET_ETH_IPV4 (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_IPV4_PROTO | IAVF_INSET_IPV4_TOS | \
-	IAVF_INSET_IPV4_TTL | IAVF_INSET_IPV4_ID)
-
-#define IAVF_FDIR_INSET_ETH_IPV4_UDP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_IPV4_TOS | IAVF_INSET_IPV4_TTL | \
-	IAVF_INSET_UDP_SRC_PORT | IAVF_INSET_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_ETH_IPV4_TCP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_IPV4_TOS | IAVF_INSET_IPV4_TTL | \
-	IAVF_INSET_TCP_SRC_PORT | IAVF_INSET_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_ETH_IPV4_SCTP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_IPV4_TOS | IAVF_INSET_IPV4_TTL | \
-	IAVF_INSET_SCTP_SRC_PORT | IAVF_INSET_SCTP_DST_PORT)
-
-#define IAVF_FDIR_INSET_ETH_IPV6 (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_IPV6_NEXT_HDR | IAVF_INSET_IPV6_TC | \
-	IAVF_INSET_IPV6_HOP_LIMIT)
-
-#define IAVF_FDIR_INSET_ETH_IPV6_FRAG_EXT (\
-	IAVF_FDIR_INSET_ETH_IPV6 | IAVF_INSET_IPV6_ID)
-
-#define IAVF_FDIR_INSET_ETH_IPV6_UDP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_IPV6_TC | IAVF_INSET_IPV6_HOP_LIMIT | \
-	IAVF_INSET_UDP_SRC_PORT | IAVF_INSET_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_ETH_IPV6_TCP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_IPV6_TC | IAVF_INSET_IPV6_HOP_LIMIT | \
-	IAVF_INSET_TCP_SRC_PORT | IAVF_INSET_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_ETH_IPV6_SCTP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_IPV6_TC | IAVF_INSET_IPV6_HOP_LIMIT | \
-	IAVF_INSET_SCTP_SRC_PORT | IAVF_INSET_SCTP_DST_PORT)
-
-#define IAVF_FDIR_INSET_IPV4_GTPU (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_GTPU_TEID)
-
-#define IAVF_FDIR_INSET_GTPU_IPV4 (\
-	IAVF_INSET_TUN_IPV4_SRC | IAVF_INSET_TUN_IPV4_DST | \
-	IAVF_INSET_TUN_IPV4_PROTO | IAVF_INSET_TUN_IPV4_TOS | \
-	IAVF_INSET_TUN_IPV4_TTL)
-
-#define IAVF_FDIR_INSET_GTPU_IPV4_UDP (\
-	IAVF_FDIR_INSET_GTPU_IPV4 | \
-	IAVF_INSET_TUN_UDP_SRC_PORT | IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_GTPU_IPV4_TCP (\
-	IAVF_FDIR_INSET_GTPU_IPV4 | \
-	IAVF_INSET_TUN_TCP_SRC_PORT | IAVF_INSET_TUN_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_IPV4_GTPU_EH (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_GTPU_TEID | IAVF_INSET_GTPU_QFI)
-
-#define IAVF_FDIR_INSET_IPV6_GTPU (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_GTPU_TEID)
-
-#define IAVF_FDIR_INSET_GTPU_IPV6 (\
-	IAVF_INSET_TUN_IPV6_SRC | IAVF_INSET_TUN_IPV6_DST | \
-	IAVF_INSET_TUN_IPV6_NEXT_HDR | IAVF_INSET_TUN_IPV6_TC | \
-	IAVF_INSET_TUN_IPV6_HOP_LIMIT)
-
-#define IAVF_FDIR_INSET_GTPU_IPV6_UDP (\
-	IAVF_FDIR_INSET_GTPU_IPV6 | \
-	IAVF_INSET_TUN_UDP_SRC_PORT | IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_GTPU_IPV6_TCP (\
-	IAVF_FDIR_INSET_GTPU_IPV6 | \
-	IAVF_INSET_TUN_TCP_SRC_PORT | IAVF_INSET_TUN_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_IPV6_GTPU_EH (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_GTPU_TEID | IAVF_INSET_GTPU_QFI)
-
-#define IAVF_FDIR_INSET_L2TPV3OIP (\
-	IAVF_L2TPV3OIP_SESSION_ID)
-
-#define IAVF_FDIR_INSET_IPV4_ESP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_FDIR_INSET_IPV6_ESP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_FDIR_INSET_AH (\
-	IAVF_INSET_AH_SPI)
-
-#define IAVF_FDIR_INSET_IPV4_NATT_ESP (\
-	IAVF_INSET_IPV4_SRC | IAVF_INSET_IPV4_DST | \
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_FDIR_INSET_IPV6_NATT_ESP (\
-	IAVF_INSET_IPV6_SRC | IAVF_INSET_IPV6_DST | \
-	IAVF_INSET_ESP_SPI)
-
-#define IAVF_FDIR_INSET_PFCP (\
-	IAVF_INSET_PFCP_S_FIELD)
-
-#define IAVF_FDIR_INSET_ECPRI (\
-	IAVF_INSET_ECPRI)
-
-#define IAVF_FDIR_INSET_GRE_IPV4 (\
-	IAVF_INSET_TUN_IPV4_SRC | IAVF_INSET_TUN_IPV4_DST | \
-	IAVF_INSET_TUN_IPV4_TOS | IAVF_INSET_TUN_IPV4_PROTO)
-
-#define IAVF_FDIR_INSET_GRE_IPV4_TCP (\
-	IAVF_FDIR_INSET_GRE_IPV4 | IAVF_INSET_TUN_TCP_SRC_PORT | \
-	IAVF_INSET_TUN_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_GRE_IPV4_UDP (\
-	IAVF_FDIR_INSET_GRE_IPV4 | IAVF_INSET_TUN_UDP_SRC_PORT | \
-	IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_GRE_IPV6 (\
-	IAVF_INSET_TUN_IPV6_SRC | IAVF_INSET_TUN_IPV6_DST | \
-	IAVF_INSET_TUN_IPV6_TC | IAVF_INSET_TUN_IPV6_NEXT_HDR)
-
-#define IAVF_FDIR_INSET_GRE_IPV6_TCP (\
-	IAVF_FDIR_INSET_GRE_IPV6 | IAVF_INSET_TUN_TCP_SRC_PORT | \
-	IAVF_INSET_TUN_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_GRE_IPV6_UDP (\
-	IAVF_FDIR_INSET_GRE_IPV6 | IAVF_INSET_TUN_UDP_SRC_PORT | \
-	IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_L2TPV2 (\
-	IAVF_INSET_SMAC | IAVF_INSET_DMAC | IAVF_INSET_L2TPV2)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV4 (\
-	IAVF_INSET_TUN_IPV4_SRC | IAVF_INSET_TUN_IPV4_DST)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_UDP (\
-	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4 | IAVF_INSET_TUN_UDP_SRC_PORT | \
-	IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_TCP (\
-	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4 | IAVF_INSET_TUN_TCP_SRC_PORT | \
-	IAVF_INSET_TUN_TCP_DST_PORT)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV6 (\
-	IAVF_INSET_TUN_IPV6_SRC | IAVF_INSET_TUN_IPV6_DST)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_UDP (\
-	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6 | IAVF_INSET_TUN_UDP_SRC_PORT | \
-	IAVF_INSET_TUN_UDP_DST_PORT)
-
-#define IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_TCP (\
-	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6 | IAVF_INSET_TUN_TCP_SRC_PORT | \
-	IAVF_INSET_TUN_TCP_DST_PORT)
-
-static struct iavf_pattern_match_item iavf_fdir_pattern[] = {
-	{iavf_pattern_raw,			 IAVF_INSET_NONE,		IAVF_INSET_NONE},
-	{iavf_pattern_ethertype,		 IAVF_FDIR_INSET_ETH,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4,			 IAVF_FDIR_INSET_ETH_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp,		 IAVF_FDIR_INSET_ETH_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_tcp,		 IAVF_FDIR_INSET_ETH_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_sctp,		 IAVF_FDIR_INSET_ETH_IPV4_SCTP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6,			 IAVF_FDIR_INSET_ETH_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_frag_ext,	IAVF_FDIR_INSET_ETH_IPV6_FRAG_EXT,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp,		 IAVF_FDIR_INSET_ETH_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_tcp,		 IAVF_FDIR_INSET_ETH_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_sctp,		 IAVF_FDIR_INSET_ETH_IPV6_SCTP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu,		 IAVF_FDIR_INSET_IPV4_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh,		 IAVF_FDIR_INSET_IPV4_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4_udp, IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv4_tcp, IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6_udp, IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gtpu_eh_ipv6_tcp, IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu,		 IAVF_FDIR_INSET_IPV4_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu,		 IAVF_FDIR_INSET_IPV4_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu,		 IAVF_FDIR_INSET_IPV6_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu,		 IAVF_FDIR_INSET_IPV6_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4,	 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6,	 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh,		 IAVF_FDIR_INSET_IPV4_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4,		 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6,		 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh,		 IAVF_FDIR_INSET_IPV4_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4,		 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6,		 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh,		 IAVF_FDIR_INSET_IPV6_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4,		 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6,		 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh,		 IAVF_FDIR_INSET_IPV6_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4,		 IAVF_FDIR_INSET_GTPU_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_udp,	 IAVF_FDIR_INSET_GTPU_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_tcp,	 IAVF_FDIR_INSET_GTPU_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6,		 IAVF_FDIR_INSET_GTPU_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_udp,	 IAVF_FDIR_INSET_GTPU_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_tcp,	 IAVF_FDIR_INSET_GTPU_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gtpu,		 IAVF_FDIR_INSET_IPV6_GTPU,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gtpu_eh,		 IAVF_FDIR_INSET_IPV6_GTPU_EH,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_l2tpv3,		 IAVF_FDIR_INSET_L2TPV3OIP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_l2tpv3,		 IAVF_FDIR_INSET_L2TPV3OIP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_esp,		 IAVF_FDIR_INSET_IPV4_ESP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_esp,		 IAVF_FDIR_INSET_IPV6_ESP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_ah,		 IAVF_FDIR_INSET_AH,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_ah,		 IAVF_FDIR_INSET_AH,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_esp,		 IAVF_FDIR_INSET_IPV4_NATT_ESP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_esp,		 IAVF_FDIR_INSET_IPV6_NATT_ESP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_pfcp,		 IAVF_FDIR_INSET_PFCP,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_pfcp,		 IAVF_FDIR_INSET_PFCP,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ecpri,		 IAVF_FDIR_INSET_ECPRI,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_ecpri,		 IAVF_FDIR_INSET_ECPRI,		IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4,	IAVF_FDIR_INSET_GRE_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_tcp,	IAVF_FDIR_INSET_GRE_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv4_udp,	IAVF_FDIR_INSET_GRE_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6,	IAVF_FDIR_INSET_GRE_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_tcp,	IAVF_FDIR_INSET_GRE_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_gre_ipv6_udp,	IAVF_FDIR_INSET_GRE_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4,	IAVF_FDIR_INSET_GRE_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_tcp,	IAVF_FDIR_INSET_GRE_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv4_udp,	IAVF_FDIR_INSET_GRE_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6,	IAVF_FDIR_INSET_GRE_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_tcp,	IAVF_FDIR_INSET_GRE_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_gre_ipv6_udp,	IAVF_FDIR_INSET_GRE_IPV6_UDP,	IAVF_INSET_NONE},
-
-	{iavf_pattern_eth_ipv4_udp_l2tpv2,		IAVF_FDIR_INSET_L2TPV2,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp,		IAVF_FDIR_INSET_L2TPV2,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2,		IAVF_FDIR_INSET_L2TPV2,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp,		IAVF_FDIR_INSET_L2TPV2,			IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_udp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_tcp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_udp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_tcp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV4_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_udp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_tcp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_TCP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_udp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_UDP,	IAVF_INSET_NONE},
-	{iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_tcp,	IAVF_FDIR_INSET_L2TPV2_PPP_IPV6_TCP,	IAVF_INSET_NONE},
-};
-
-static struct iavf_flow_parser iavf_fdir_parser;
-
-static int
-iavf_fdir_init(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_parser *parser;
-
-	if (!vf->vf_res)
-		return -EINVAL;
-
-	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_FDIR_PF)
-		parser = &iavf_fdir_parser;
-	else
-		return -ENOTSUP;
-
-	return iavf_register_parser(parser, ad);
-}
-
-static void
-iavf_fdir_uninit(struct iavf_adapter *ad)
-{
-	iavf_unregister_parser(&iavf_fdir_parser, ad);
-}
-
-static int
-iavf_fdir_create(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		void *meta,
-		struct rte_flow_error *error)
-{
-	struct iavf_fdir_conf *filter = meta;
-	int ret;
-
-	ret = iavf_fdir_add(ad, filter);
-	if (ret) {
-		return rte_flow_error_set(error, -ret,
-				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				"Failed to add filter rule.");
-	}
-
-	if (filter->mark_flag == 1)
-		iavf_fdir_rx_proc_enable(ad, 1);
-
-	flow->rule = filter;
-	return 0;
-}
-
-static int
-iavf_fdir_destroy(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct rte_flow_error *error)
-{
-	struct iavf_fdir_conf *filter;
-	int ret;
-
-	filter = (struct iavf_fdir_conf *)flow->rule;
-
-	ret = iavf_fdir_del(ad, filter);
-	if (ret) {
-		rte_flow_error_set(error, -ret,
-				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				"Failed to delete filter rule.");
-		return -rte_errno;
-	}
-
-	if (filter->mark_flag == 1)
-		iavf_fdir_rx_proc_enable(ad, 0);
-
-	return 0;
-}
-
-static int
-iavf_fdir_validation(struct iavf_adapter *ad,
-		__rte_unused struct rte_flow *flow,
-		void *meta,
-		struct rte_flow_error *error)
-{
-	struct iavf_fdir_conf *filter = meta;
-	int ret;
-
-	ret = iavf_fdir_check(ad, filter);
-	if (ret) {
-		rte_flow_error_set(error, -ret,
-				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				"Failed to validate filter rule.");
-		return -rte_errno;
-	}
-
-	return 0;
-};
-
-static struct iavf_flow_engine iavf_fdir_engine = {
-	.init = iavf_fdir_init,
-	.uninit = iavf_fdir_uninit,
-	.create = iavf_fdir_create,
-	.destroy = iavf_fdir_destroy,
-	.validation = iavf_fdir_validation,
-	.name = "fdir",
-	.type = IAVF_FLOW_ENGINE_FDIR,
-	.rule_size = sizeof(struct iavf_fdir_conf),
-};
-
-static bool
-iavf_fdir_refine_input_set(const uint64_t input_set,
-			   const uint64_t input_set_mask,
-			   struct iavf_fdir_conf *filter)
-{
-	struct virtchnl_proto_hdr *hdr, *hdr_last;
-	struct rte_flow_item_ipv4 ipv4_spec;
-	struct rte_flow_item_ipv6 ipv6_spec;
-	int last_layer;
-	uint8_t proto_id;
-
-	if (input_set & ~input_set_mask)
-		return false;
-	else if (input_set)
-		return true;
-
-	last_layer = filter->add_fltr.rule_cfg.proto_hdrs.count - 1;
-	/* Last layer of TCP/UDP pattern isn't less than 2. */
-	if (last_layer < 2)
-		return false;
-	hdr_last = &filter->add_fltr.rule_cfg.proto_hdrs.proto_hdr[last_layer];
-	if (hdr_last->type == VIRTCHNL_PROTO_HDR_TCP)
-		proto_id = 6;
-	else if (hdr_last->type == VIRTCHNL_PROTO_HDR_UDP)
-		proto_id = 17;
-	else
-		return false;
-
-	hdr = &filter->add_fltr.rule_cfg.proto_hdrs.proto_hdr[last_layer - 1];
-	switch (hdr->type) {
-	case VIRTCHNL_PROTO_HDR_IPV4:
-		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4, PROT);
-		memset(&ipv4_spec, 0, sizeof(ipv4_spec));
-		ipv4_spec.hdr.next_proto_id = proto_id;
-		memcpy(hdr->buffer, &ipv4_spec.hdr,
-			   sizeof(ipv4_spec.hdr));
-		return true;
-	case VIRTCHNL_PROTO_HDR_IPV6:
-		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6, PROT);
-		memset(&ipv6_spec, 0, sizeof(ipv6_spec));
-		ipv6_spec.hdr.proto = proto_id;
-		memcpy(hdr->buffer, &ipv6_spec.hdr,
-			   sizeof(ipv6_spec.hdr));
-		return true;
-	default:
-		return false;
-	}
-}
-
-static void
-iavf_fdir_add_fragment_hdr(struct virtchnl_proto_hdrs *hdrs, int layer)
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
-	hdr1->field_selector = 0;
-	hdrs->count = ++layer;
-}
-
-static int
-iavf_fdir_parse_pattern(__rte_unused struct iavf_adapter *ad,
-			const struct rte_flow_item pattern[],
-			const uint64_t input_set_mask,
-			struct rte_flow_error *error,
-			struct iavf_fdir_conf *filter)
-{
-	struct virtchnl_proto_hdrs *hdrs =
-			&filter->add_fltr.rule_cfg.proto_hdrs;
-	enum rte_flow_item_type l3 = RTE_FLOW_ITEM_TYPE_END;
-	const struct rte_flow_item_raw *raw_spec, *raw_mask;
-	const struct rte_flow_item_eth *eth_spec, *eth_mask;
-	const struct rte_flow_item_ipv4 *ipv4_spec, *ipv4_last, *ipv4_mask;
-	const struct rte_flow_item_ipv6 *ipv6_spec, *ipv6_mask;
-	const struct rte_flow_item_ipv6_frag_ext *ipv6_frag_spec;
-	const struct rte_flow_item_ipv6_frag_ext *ipv6_frag_mask;
-	const struct rte_flow_item_udp *udp_spec, *udp_mask;
-	const struct rte_flow_item_tcp *tcp_spec, *tcp_mask;
-	const struct rte_flow_item_sctp *sctp_spec, *sctp_mask;
-	const struct rte_flow_item_gtp *gtp_spec, *gtp_mask;
-	const struct rte_flow_item_gtp_psc *gtp_psc_spec, *gtp_psc_mask;
-	const struct rte_flow_item_l2tpv3oip *l2tpv3oip_spec, *l2tpv3oip_mask;
-	const struct rte_flow_item_esp *esp_spec, *esp_mask;
-	const struct rte_flow_item_ah *ah_spec, *ah_mask;
-	const struct rte_flow_item_pfcp *pfcp_spec, *pfcp_mask;
-	const struct rte_flow_item_ecpri *ecpri_spec, *ecpri_mask;
-	const struct rte_flow_item_gre *gre_spec, *gre_mask;
-	const struct rte_flow_item_l2tpv2 *l2tpv2_spec, *l2tpv2_mask;
-	const struct rte_flow_item_ppp *ppp_spec, *ppp_mask;
-	const struct rte_flow_item *item = pattern;
-	struct virtchnl_proto_hdr *hdr, *hdr1 = NULL;
-	struct rte_ecpri_common_hdr ecpri_common;
-	uint64_t input_set = IAVF_INSET_NONE;
-	enum rte_flow_item_type item_type;
-	enum rte_flow_item_type next_type;
-	uint8_t tun_inner = 0;
-	uint16_t ether_type, flags_version;
-	uint8_t item_num = 0;
-	int layer = 0;
-
-	uint8_t  ipv6_addr_mask[16] = {
-		0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
-		0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF
-	};
-
-	for (item = pattern; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
-		item_type = item->type;
-
-		if (item->last && !(item_type == RTE_FLOW_ITEM_TYPE_IPV4 ||
-				    item_type ==
-				    RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT)) {
-			rte_flow_error_set(error, EINVAL,
-					   RTE_FLOW_ERROR_TYPE_ITEM, item,
-					   "Not support range");
-		}
-		item_num++;
-
-		switch (item_type) {
-		case RTE_FLOW_ITEM_TYPE_RAW: {
-			raw_spec = item->spec;
-			raw_mask = item->mask;
-
-			if (!raw_spec || !raw_mask) {
-				PMD_DRV_LOG(ERR, "NULL RAW spec/mask");
-				rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item,
-						"NULL RAW spec/mask");
-				return -rte_errno;
-			}
-
-			if (item_num != 1)
-				return -rte_errno;
-
-			if (raw_spec->length != raw_mask->length)
-				return -rte_errno;
-
-			uint16_t pkt_len = 0;
-			uint16_t tmp_val = 0;
-			uint8_t tmp = 0;
-			int i, j;
-
-			pkt_len = raw_spec->length;
-
-			for (i = 0, j = 0; i < pkt_len; i += 2, j++) {
-				tmp = raw_spec->pattern[i];
-				if (tmp >= 'a' && tmp <= 'f')
-					tmp_val = tmp - 'a' + 10;
-				if (tmp >= 'A' && tmp <= 'F')
-					tmp_val = tmp - 'A' + 10;
-				if (tmp >= '0' && tmp <= '9')
-					tmp_val = tmp - '0';
-
-				tmp_val *= 16;
-				tmp = raw_spec->pattern[i + 1];
-				if (tmp >= 'a' && tmp <= 'f')
-					tmp_val += (tmp - 'a' + 10);
-				if (tmp >= 'A' && tmp <= 'F')
-					tmp_val += (tmp - 'A' + 10);
-				if (tmp >= '0' && tmp <= '9')
-					tmp_val += (tmp - '0');
-
-				hdrs->raw.spec[j] = tmp_val;
-
-				tmp = raw_mask->pattern[i];
-				if (tmp >= 'a' && tmp <= 'f')
-					tmp_val = tmp - 'a' + 10;
-				if (tmp >= 'A' && tmp <= 'F')
-					tmp_val = tmp - 'A' + 10;
-				if (tmp >= '0' && tmp <= '9')
-					tmp_val = tmp - '0';
-
-				tmp_val *= 16;
-				tmp = raw_mask->pattern[i + 1];
-				if (tmp >= 'a' && tmp <= 'f')
-					tmp_val += (tmp - 'a' + 10);
-				if (tmp >= 'A' && tmp <= 'F')
-					tmp_val += (tmp - 'A' + 10);
-				if (tmp >= '0' && tmp <= '9')
-					tmp_val += (tmp - '0');
-
-				hdrs->raw.mask[j] = tmp_val;
-			}
-
-			hdrs->raw.pkt_len = pkt_len / 2;
-			hdrs->tunnel_level = 0;
-			hdrs->count = 0;
-			return 0;
-		}
-
-		case RTE_FLOW_ITEM_TYPE_ETH:
-			eth_spec = item->spec;
-			eth_mask = item->mask;
-			next_type = (item + 1)->type;
-
-			hdr1 = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr1, ETH);
-
-			if (next_type == RTE_FLOW_ITEM_TYPE_END &&
-			    (!eth_spec || !eth_mask)) {
-				rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "NULL eth spec/mask.");
-				return -rte_errno;
-			}
-
-			if (eth_spec && eth_mask) {
-				if (!rte_is_zero_ether_addr(&eth_mask->hdr.dst_addr)) {
-					input_set |= IAVF_INSET_DMAC;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr1,
-									ETH,
-									DST);
-				} else if (!rte_is_zero_ether_addr(&eth_mask->hdr.src_addr)) {
-					input_set |= IAVF_INSET_SMAC;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr1,
-									ETH,
-									SRC);
-				}
-
-				if (eth_mask->hdr.ether_type) {
-					if (eth_mask->hdr.ether_type != RTE_BE16(0xffff)) {
-						rte_flow_error_set(error, EINVAL,
-							RTE_FLOW_ERROR_TYPE_ITEM,
-							item, "Invalid type mask.");
-						return -rte_errno;
-					}
-
-					ether_type = rte_be_to_cpu_16(eth_spec->hdr.ether_type);
-					if (ether_type == RTE_ETHER_TYPE_IPV4 ||
-						ether_type == RTE_ETHER_TYPE_IPV6) {
-						rte_flow_error_set(error, EINVAL,
-							RTE_FLOW_ERROR_TYPE_ITEM,
-							item,
-							"Unsupported ether_type.");
-						return -rte_errno;
-					}
-
-					input_set |= IAVF_INSET_ETHERTYPE;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr1, ETH,
-									ETHERTYPE);
-				}
-
-				memcpy(hdr1->buffer, eth_spec,
-					   sizeof(struct rte_ether_hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_IPV4:
-			l3 = RTE_FLOW_ITEM_TYPE_IPV4;
-			ipv4_spec = item->spec;
-			ipv4_last = item->last;
-			ipv4_mask = item->mask;
-			next_type = (item + 1)->type;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV4);
-
-			if (!(ipv4_spec && ipv4_mask)) {
-				hdrs->count = ++layer;
-				break;
-			}
-
-			if (ipv4_mask->hdr.version_ihl ||
-			    ipv4_mask->hdr.total_length ||
-			    ipv4_mask->hdr.hdr_checksum) {
-				rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item, "Invalid IPv4 mask.");
-				return -rte_errno;
-			}
-
-			if (ipv4_last &&
-			    (ipv4_last->hdr.version_ihl ||
-			     ipv4_last->hdr.type_of_service ||
-			     ipv4_last->hdr.time_to_live ||
-			     ipv4_last->hdr.total_length |
-			     ipv4_last->hdr.next_proto_id ||
-			     ipv4_last->hdr.hdr_checksum ||
-			     ipv4_last->hdr.src_addr ||
-			     ipv4_last->hdr.dst_addr)) {
-				rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item, "Invalid IPv4 last.");
-				return -rte_errno;
-			}
-
-			/* Mask for IPv4 src/dst addrs not supported */
-			if (ipv4_mask->hdr.src_addr &&
-				ipv4_mask->hdr.src_addr != UINT32_MAX)
-				return -rte_errno;
-			if (ipv4_mask->hdr.dst_addr &&
-				ipv4_mask->hdr.dst_addr != UINT32_MAX)
-				return -rte_errno;
-
-			if (ipv4_mask->hdr.type_of_service ==
-			    UINT8_MAX) {
-				input_set |= IAVF_INSET_IPV4_TOS;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4,
-								 DSCP);
-			}
-
-			if (ipv4_mask->hdr.next_proto_id == UINT8_MAX) {
-				input_set |= IAVF_INSET_IPV4_PROTO;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4,
-								 PROT);
-			}
-
-			if (ipv4_mask->hdr.time_to_live == UINT8_MAX) {
-				input_set |= IAVF_INSET_IPV4_TTL;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4,
-								 TTL);
-			}
-
-			if (ipv4_mask->hdr.src_addr == UINT32_MAX) {
-				input_set |= IAVF_INSET_IPV4_SRC;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4,
-								 SRC);
-			}
-
-			if (ipv4_mask->hdr.dst_addr == UINT32_MAX) {
-				input_set |= IAVF_INSET_IPV4_DST;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV4,
-								 DST);
-			}
-
-			if (tun_inner) {
-				input_set &= ~IAVF_PROT_IPV4_OUTER;
-				input_set |= IAVF_PROT_IPV4_INNER;
-			}
-
-			memcpy(hdr->buffer, &ipv4_spec->hdr,
-				   sizeof(ipv4_spec->hdr));
-
-			hdrs->count = ++layer;
-
-			/* fragment Ipv4:
-			 * spec is 0x2000, mask is 0x2000
-			 */
-			if (ipv4_spec->hdr.fragment_offset ==
-			    rte_cpu_to_be_16(RTE_IPV4_HDR_MF_FLAG) &&
-			    ipv4_mask->hdr.fragment_offset ==
-			    rte_cpu_to_be_16(RTE_IPV4_HDR_MF_FLAG)) {
-				/* all IPv4 fragment packet has the same
-				 * ethertype, if the spec and mask is valid,
-				 * set ethertype into input set.
-				 */
-				/* ETH should be present via pattern pre-validation. */
-				if (hdr1 == NULL) {
-					rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item,
-						   "Missing ETH header before IPv4 fragment.");
-					return -rte_errno;
-				}
-				input_set |= IAVF_INSET_ETHERTYPE;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr1, ETH,
-								 ETHERTYPE);
-
-				/* add dummy header for IPv4 Fragment */
-				iavf_fdir_add_fragment_hdr(hdrs, layer);
-			} else if (ipv4_mask->hdr.packet_id == UINT16_MAX) {
-				rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item, "Invalid IPv4 mask.");
-				return -rte_errno;
-			}
-
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_IPV6:
-			l3 = RTE_FLOW_ITEM_TYPE_IPV6;
-			ipv6_spec = item->spec;
-			ipv6_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6);
-
-			if (!(ipv6_spec && ipv6_mask)) {
-				hdrs->count = ++layer;
-				break;
-			}
-
-			if (ipv6_mask->hdr.payload_len) {
-				rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item, "Invalid IPv6 mask");
-				return -rte_errno;
-			}
-
-			if ((ipv6_mask->hdr.vtc_flow &
-			      rte_cpu_to_be_32(IAVF_IPV6_TC_MASK))
-			     == rte_cpu_to_be_32(IAVF_IPV6_TC_MASK)) {
-				input_set |= IAVF_INSET_IPV6_TC;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6,
-								 TC);
-			}
-
-			if (ipv6_mask->hdr.proto == UINT8_MAX) {
-				input_set |= IAVF_INSET_IPV6_NEXT_HDR;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6,
-								 PROT);
-			}
-
-			if (ipv6_mask->hdr.hop_limits == UINT8_MAX) {
-				input_set |= IAVF_INSET_IPV6_HOP_LIMIT;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6,
-								 HOP_LIMIT);
-			}
-
-			if (!memcmp(&ipv6_mask->hdr.src_addr, ipv6_addr_mask,
-				    sizeof(ipv6_mask->hdr.src_addr))) {
-				input_set |= IAVF_INSET_IPV6_SRC;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6,
-								 SRC);
-			}
-			if (!memcmp(&ipv6_mask->hdr.dst_addr, ipv6_addr_mask,
-				    sizeof(ipv6_mask->hdr.dst_addr))) {
-				input_set |= IAVF_INSET_IPV6_DST;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, IPV6,
-								 DST);
-			}
-
-			if (tun_inner) {
-				input_set &= ~IAVF_PROT_IPV6_OUTER;
-				input_set |= IAVF_PROT_IPV6_INNER;
-			}
-
-			memcpy(hdr->buffer, &ipv6_spec->hdr,
-				   sizeof(ipv6_spec->hdr));
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT:
-			ipv6_frag_spec = item->spec;
-			ipv6_frag_mask = item->mask;
-			next_type = (item + 1)->type;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, IPV6_EH_FRAG);
-
-			if (!(ipv6_frag_spec && ipv6_frag_mask)) {
-				hdrs->count = ++layer;
-				break;
-			}
-
-			/* fragment Ipv6:
-			 * spec is 0x1, mask is 0x1
-			 */
-			if (ipv6_frag_spec->hdr.frag_data ==
-			    rte_cpu_to_be_16(1) &&
-			    ipv6_frag_mask->hdr.frag_data ==
-			    rte_cpu_to_be_16(1)) {
-				/* all IPv6 fragment packet has the same
-				 * ethertype, if the spec and mask is valid,
-				 * set ethertype into input set.
-				 */
-				/* ETH should be present via pattern pre-validation. */
-				if (hdr1 == NULL) {
-					rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item,
-						   "Missing ETH header before IPv6 fragment.");
-					return -rte_errno;
-				}
-				input_set |= IAVF_INSET_ETHERTYPE;
-				VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr1, ETH,
-								 ETHERTYPE);
-
-				memcpy(hdr->buffer, &ipv6_frag_spec->hdr,
-					   sizeof(ipv6_frag_spec->hdr));
-			} else if (ipv6_frag_mask->hdr.id == UINT32_MAX) {
-				rte_flow_error_set(error, EINVAL,
-						   RTE_FLOW_ERROR_TYPE_ITEM,
-						   item, "Invalid IPv6 mask.");
-				return -rte_errno;
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_UDP:
-			udp_spec = item->spec;
-			udp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, UDP);
-
-			if (udp_spec && udp_mask) {
-				if (udp_mask->hdr.dgram_len ||
-					udp_mask->hdr.dgram_cksum) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM, item,
-						"Invalid UDP mask");
-					return -rte_errno;
-				}
-
-				/* Mask for UDP src/dst ports not supported */
-				if (udp_mask->hdr.src_port &&
-					udp_mask->hdr.src_port != UINT16_MAX)
-					return -rte_errno;
-				if (udp_mask->hdr.dst_port &&
-					udp_mask->hdr.dst_port != UINT16_MAX)
-					return -rte_errno;
-
-				if (udp_mask->hdr.src_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_UDP_SRC_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, UDP, SRC_PORT);
-				}
-				if (udp_mask->hdr.dst_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_UDP_DST_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, UDP, DST_PORT);
-				}
-
-				if (tun_inner) {
-					input_set &= ~IAVF_PROT_UDP_OUTER;
-					input_set |= IAVF_PROT_UDP_INNER;
-				}
-
-				if (l3 == RTE_FLOW_ITEM_TYPE_IPV4)
-					memcpy(hdr->buffer,
-						&udp_spec->hdr,
-						sizeof(udp_spec->hdr));
-				else if (l3 == RTE_FLOW_ITEM_TYPE_IPV6)
-					memcpy(hdr->buffer,
-						&udp_spec->hdr,
-						sizeof(udp_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_TCP:
-			tcp_spec = item->spec;
-			tcp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, TCP);
-
-			if (tcp_spec && tcp_mask) {
-				if (tcp_mask->hdr.sent_seq ||
-					tcp_mask->hdr.recv_ack ||
-					tcp_mask->hdr.data_off ||
-					tcp_mask->hdr.tcp_flags ||
-					tcp_mask->hdr.rx_win ||
-					tcp_mask->hdr.cksum ||
-					tcp_mask->hdr.tcp_urp) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM, item,
-						"Invalid TCP mask");
-					return -rte_errno;
-				}
-
-				/* Mask for TCP src/dst ports not supported */
-				if (tcp_mask->hdr.src_port &&
-					tcp_mask->hdr.src_port != UINT16_MAX)
-					return -rte_errno;
-				if (tcp_mask->hdr.dst_port &&
-					tcp_mask->hdr.dst_port != UINT16_MAX)
-					return -rte_errno;
-
-				if (tcp_mask->hdr.src_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_TCP_SRC_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, TCP, SRC_PORT);
-				}
-				if (tcp_mask->hdr.dst_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_TCP_DST_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, TCP, DST_PORT);
-				}
-
-				if (tun_inner) {
-					input_set &= ~IAVF_PROT_TCP_OUTER;
-					input_set |= IAVF_PROT_TCP_INNER;
-				}
-
-				if (l3 == RTE_FLOW_ITEM_TYPE_IPV4)
-					memcpy(hdr->buffer,
-						&tcp_spec->hdr,
-						sizeof(tcp_spec->hdr));
-				else if (l3 == RTE_FLOW_ITEM_TYPE_IPV6)
-					memcpy(hdr->buffer,
-						&tcp_spec->hdr,
-						sizeof(tcp_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_SCTP:
-			sctp_spec = item->spec;
-			sctp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, SCTP);
-
-			if (sctp_spec && sctp_mask) {
-				if (sctp_mask->hdr.cksum) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM, item,
-						"Invalid UDP mask");
-					return -rte_errno;
-				}
-
-				/* Mask for SCTP src/dst ports not supported */
-				if (sctp_mask->hdr.src_port &&
-					sctp_mask->hdr.src_port != UINT16_MAX)
-					return -rte_errno;
-				if (sctp_mask->hdr.dst_port &&
-					sctp_mask->hdr.dst_port != UINT16_MAX)
-					return -rte_errno;
-
-				if (sctp_mask->hdr.src_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_SCTP_SRC_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, SCTP, SRC_PORT);
-				}
-				if (sctp_mask->hdr.dst_port == UINT16_MAX) {
-					input_set |= IAVF_INSET_SCTP_DST_PORT;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, SCTP, DST_PORT);
-				}
-
-				if (l3 == RTE_FLOW_ITEM_TYPE_IPV4)
-					memcpy(hdr->buffer,
-						&sctp_spec->hdr,
-						sizeof(sctp_spec->hdr));
-				else if (l3 == RTE_FLOW_ITEM_TYPE_IPV6)
-					memcpy(hdr->buffer,
-						&sctp_spec->hdr,
-						sizeof(sctp_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_GTPU:
-			gtp_spec = item->spec;
-			gtp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_IP);
-
-			if (gtp_spec && gtp_mask) {
-				if (gtp_mask->hdr.gtp_hdr_info ||
-					gtp_mask->hdr.msg_type ||
-					gtp_mask->hdr.plen) {
-					rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ITEM,
-						item, "Invalid GTP mask");
-					return -rte_errno;
-				}
-
-				if (gtp_mask->hdr.teid == UINT32_MAX) {
-					input_set |= IAVF_INSET_GTPU_TEID;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, GTPU_IP, TEID);
-				}
-
-				memcpy(hdr->buffer,
-					gtp_spec, sizeof(*gtp_spec));
-			}
-
-			tun_inner = 1;
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_GTP_PSC:
-			gtp_psc_spec = item->spec;
-			gtp_psc_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			if (!gtp_psc_spec)
-				VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH);
-			else if ((gtp_psc_mask->hdr.qfi) &&
-				!(gtp_psc_mask->hdr.type))
-				VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH);
-			else if (gtp_psc_spec->hdr.type == IAVF_GTPU_EH_UPLINK)
-				VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH_PDU_UP);
-			else if (gtp_psc_spec->hdr.type == IAVF_GTPU_EH_DWLINK)
-				VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GTPU_EH_PDU_DWN);
-
-			if (gtp_psc_spec && gtp_psc_mask) {
-				if (gtp_psc_mask->hdr.qfi == 0x3F) {
-					input_set |= IAVF_INSET_GTPU_QFI;
-					if (!gtp_psc_mask->hdr.type)
-						VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr,
-										 GTPU_EH, QFI);
-					else if (gtp_psc_spec->hdr.type ==
-								IAVF_GTPU_EH_UPLINK)
-						VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr,
-										 GTPU_UP, QFI);
-					else if (gtp_psc_spec->hdr.type ==
-								IAVF_GTPU_EH_DWLINK)
-						VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr,
-										 GTPU_DWN, QFI);
-				}
-
-				/*
-				 * New structure to fix gap between kernel driver and
-				 * rte_gtp_psc_generic_hdr.
-				 */
-				struct iavf_gtp_psc_spec_hdr {
-					uint8_t len;
-					uint8_t qfi:6;
-					uint8_t type:4;
-					uint8_t next;
-				} psc;
-				psc.len = gtp_psc_spec->hdr.ext_hdr_len;
-				psc.qfi = gtp_psc_spec->hdr.qfi;
-				psc.type = gtp_psc_spec->hdr.type;
-				psc.next = 0;
-				memcpy(hdr->buffer, &psc,
-					sizeof(struct iavf_gtp_psc_spec_hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_L2TPV3OIP:
-			l2tpv3oip_spec = item->spec;
-			l2tpv3oip_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, L2TPV3);
-
-			if (l2tpv3oip_spec && l2tpv3oip_mask) {
-				if (l2tpv3oip_mask->session_id == UINT32_MAX) {
-					input_set |= IAVF_L2TPV3OIP_SESSION_ID;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, L2TPV3, SESS_ID);
-				}
-
-				memcpy(hdr->buffer, l2tpv3oip_spec,
-					sizeof(*l2tpv3oip_spec));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_ESP:
-			esp_spec = item->spec;
-			esp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, ESP);
-
-			if (esp_spec && esp_mask) {
-				if (esp_mask->hdr.spi == UINT32_MAX) {
-					input_set |= IAVF_INSET_ESP_SPI;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, ESP, SPI);
-				}
-
-				memcpy(hdr->buffer, &esp_spec->hdr,
-					sizeof(esp_spec->hdr));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_AH:
-			ah_spec = item->spec;
-			ah_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, AH);
-
-			if (ah_spec && ah_mask) {
-				if (ah_mask->spi == UINT32_MAX) {
-					input_set |= IAVF_INSET_AH_SPI;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, AH, SPI);
-				}
-
-				memcpy(hdr->buffer, ah_spec,
-					sizeof(*ah_spec));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_PFCP:
-			pfcp_spec = item->spec;
-			pfcp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, PFCP);
-
-			if (pfcp_spec && pfcp_mask) {
-				if (pfcp_mask->s_field == UINT8_MAX) {
-					input_set |= IAVF_INSET_PFCP_S_FIELD;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, PFCP, S_FIELD);
-				}
-
-				memcpy(hdr->buffer, pfcp_spec,
-					sizeof(*pfcp_spec));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_ECPRI:
-			ecpri_spec = item->spec;
-			ecpri_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, ECPRI);
-
-			if (ecpri_spec && ecpri_mask) {
-				ecpri_common.u32 = rte_be_to_cpu_32(ecpri_spec->hdr.common.u32);
-
-				if (ecpri_common.type == RTE_ECPRI_MSG_TYPE_IQ_DATA &&
-						ecpri_mask->hdr.type0.pc_id == UINT16_MAX) {
-					input_set |= IAVF_ECPRI_PC_RTC_ID;
-					VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr, ECPRI,
-									 PC_RTC_ID);
-				}
-
-				memcpy(hdr->buffer, ecpri_spec,
-					sizeof(*ecpri_spec));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_GRE:
-			gre_spec = item->spec;
-			gre_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, GRE);
-
-			if (gre_spec && gre_mask) {
-				memcpy(hdr->buffer, gre_spec,
-					   sizeof(*gre_spec));
-			}
-
-			tun_inner = 1;
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_L2TPV2:
-			l2tpv2_spec = item->spec;
-			l2tpv2_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, L2TPV2);
-
-			if (l2tpv2_spec && l2tpv2_mask) {
-				flags_version =
-					rte_be_to_cpu_16(l2tpv2_spec->hdr.common.flags_version);
-				if ((flags_version == RTE_L2TPV2_MSG_TYPE_CONTROL &&
-				     l2tpv2_mask->hdr.type3.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA &&
-				     l2tpv2_mask->hdr.type7.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_L &&
-				     l2tpv2_mask->hdr.type6.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_S &&
-				     l2tpv2_mask->hdr.type5.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_O &&
-				     l2tpv2_mask->hdr.type4.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_L_S &&
-				     l2tpv2_mask->hdr.type3.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_L_O &&
-				     l2tpv2_mask->hdr.type2.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_S_O &&
-				     l2tpv2_mask->hdr.type1.session_id == UINT16_MAX) ||
-				    (flags_version == RTE_L2TPV2_MSG_TYPE_DATA_L_S_O &&
-				     l2tpv2_mask->hdr.type0.session_id == UINT16_MAX)) {
-					input_set |= IAVF_L2TPV2_SESSION_ID;
-					if (flags_version & IAVF_L2TPV2_FLAGS_LEN)
-						VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr,
-								L2TPV2,
-								LEN_SESS_ID);
-					else
-						VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(hdr,
-								L2TPV2,
-								SESS_ID);
-				}
-
-				memcpy(hdr->buffer, l2tpv2_spec,
-					   sizeof(*l2tpv2_spec));
-			}
-
-			tun_inner = 1;
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_PPP:
-			ppp_spec = item->spec;
-			ppp_mask = item->mask;
-
-			hdr = &hdrs->proto_hdr[layer];
-
-			VIRTCHNL_SET_PROTO_HDR_TYPE(hdr, PPP);
-
-			if (ppp_spec && ppp_mask) {
-				memcpy(hdr->buffer, ppp_spec,
-					   sizeof(*ppp_spec));
-			}
-
-			hdrs->count = ++layer;
-			break;
-
-		case RTE_FLOW_ITEM_TYPE_VOID:
-			break;
-
-		default:
-			rte_flow_error_set(error, EINVAL,
-					RTE_FLOW_ERROR_TYPE_ITEM, item,
-					"Invalid pattern item.");
-			return -rte_errno;
-		}
-	}
-
-	if (layer > VIRTCHNL_MAX_NUM_PROTO_HDRS) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM, item,
-			"Protocol header layers exceed the maximum value");
-		return -rte_errno;
-	}
-
-	if (!iavf_fdir_refine_input_set(input_set,
-					input_set_mask | IAVF_INSET_ETHERTYPE,
-					filter)) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_SPEC, pattern,
-				   "Invalid input set");
-		return -rte_errno;
-	}
-
-	filter->input_set = input_set;
-
-	return 0;
-}
-
-static int
-iavf_fdir_action_check_qregion(struct iavf_adapter *ad,
-		const struct rte_flow_action_rss *rss,
-		struct rte_flow_error *error)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-
-	if (rss->queue_num <= 1) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"Queue region size can't be 0 or 1.");
-	}
-
-	if (rss->queue[rss->queue_num - 1] >= ad->dev_data->nb_rx_queues) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"Invalid queue region indexes.");
-	}
-
-	if (!(rte_is_power_of_2(rss->queue_num) &&
-		rss->queue_num <= IAVF_FDIR_MAX_QREGION_SIZE)) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"The region size should be any of the following values:"
-				"1, 2, 4, 8, 16, 32, 64, 128 as long as the total number "
-				"of queues do not exceed the VSI allocation.");
-	}
-
-	if (rss->queue_num > vf->max_rss_qregion) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
-				"The region size cannot be large than the supported max RSS queue region");
-	}
-
-	return 0;
-}
-
-struct iavf_fdir_parse_ctx {
-	struct iavf_adapter *ad;
-	struct iavf_fdir_conf *filter;
-};
-
-static int
-iavf_fdir_parse_action_check(const struct ci_flow_actions *actions,
-		const struct ci_flow_actions_check_param *param,
-		struct rte_flow_error *error)
-{
-	struct iavf_fdir_parse_ctx *ctx = param->driver_ctx;
-	struct iavf_adapter *ad = ctx->ad;
-	struct iavf_fdir_conf *filter = ctx->filter;
-	uint32_t dest_num = 0, mark_num = 0;
-	size_t i, number = 0;
-	bool has_drop = false;
-	int ret;
-
-	for (i = 0; i < actions->count; i++) {
-		const struct rte_flow_action *act = actions->actions[i];
-		struct virtchnl_filter_action *filter_action =
-				&filter->add_fltr.rule_cfg.action_set.actions[number];
-
-		switch (act->type) {
-		case RTE_FLOW_ACTION_TYPE_PASSTHRU:
-			dest_num++;
-
-			filter_action->type = VIRTCHNL_ACTION_PASSTHRU;
-			break;
-		case RTE_FLOW_ACTION_TYPE_DROP:
-			dest_num++;
-			has_drop = true;
-
-			filter_action->type = VIRTCHNL_ACTION_DROP;
-			break;
-		case RTE_FLOW_ACTION_TYPE_QUEUE:
-		{
-			const struct rte_flow_action_queue *act_q;
-			dest_num++;
-
-			act_q = act->conf;
-
-			filter_action->type = VIRTCHNL_ACTION_QUEUE;
-
-			if (act_q->index >= ad->dev_data->nb_rx_queues) {
-				return rte_flow_error_set(error, EINVAL,
-						RTE_FLOW_ERROR_TYPE_ACTION, actions,
-						"Invalid queue index.");
-			}
-			filter_action->act_conf.queue.index = act_q->index;
-
-			break;
-		}
-		case RTE_FLOW_ACTION_TYPE_RSS:
-		{
-			const struct rte_flow_action_rss *rss = act->conf;
-			dest_num++;
-
-			filter_action->type = VIRTCHNL_ACTION_Q_REGION;
-
-			ret = iavf_fdir_action_check_qregion(ad, rss, error);
-			if (ret)
-				return ret;
-
-			filter_action->act_conf.queue.index = rss->queue[0];
-			filter_action->act_conf.queue.region = rte_fls_u32(rss->queue_num) - 1;
-			break;
-		}
-		case RTE_FLOW_ACTION_TYPE_MARK:
-		{
-			const struct rte_flow_action_mark *mark_spec;
-			mark_num++;
-
-			filter->mark_flag = 1;
-			mark_spec = act->conf;
-
-			filter_action->type = VIRTCHNL_ACTION_MARK;
-			filter_action->act_conf.mark_id = mark_spec->id;
-
-			break;
-		}
-		default:
-			/* cannot happen */
-			return rte_flow_error_set(error, EINVAL,
-					RTE_FLOW_ERROR_TYPE_ACTION, actions,
-					"Invalid action.");
-		}
-		filter->add_fltr.rule_cfg.action_set.count = ++number;
-	}
-
-	if (dest_num > 1 || mark_num > 1 || (has_drop && mark_num > 1)) {
-		return rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ACTION, actions,
-			"Unsupported action combination");
-	}
-
-	/* Mark only is equal to mark + passthru. */
-	if (dest_num == 0) {
-		struct virtchnl_filter_action *filter_action =
-				&filter->add_fltr.rule_cfg.action_set.actions[number];
-		filter_action->type = VIRTCHNL_ACTION_PASSTHRU;
-		filter->add_fltr.rule_cfg.action_set.count = ++number;
-	}
-
-	return 0;
-}
-
-static int
-iavf_fdir_parse(struct iavf_adapter *ad,
-		struct iavf_pattern_match_item *array,
-		uint32_t array_len,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		const struct rte_flow_attr *attr,
-		void **meta,
-		struct rte_flow_error *error)
-{
-	struct ci_flow_actions parsed_actions = {0};
-	struct iavf_fdir_conf *filter;
-	struct iavf_fdir_parse_ctx ctx;
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]){
-			RTE_FLOW_ACTION_TYPE_PASSTHRU,
-			RTE_FLOW_ACTION_TYPE_DROP,
-			RTE_FLOW_ACTION_TYPE_QUEUE,
-			RTE_FLOW_ACTION_TYPE_RSS,
-			RTE_FLOW_ACTION_TYPE_MARK,
-			RTE_FLOW_ACTION_TYPE_END
-		},
-		.max_actions = 2,
-		.check = iavf_fdir_parse_action_check,
-		.rss_queues_contig = true,
-	};
-	struct iavf_pattern_match_item *item = NULL;
-	int ret;
-
-	filter = rte_zmalloc("iavf_fdir_meta", sizeof(*filter), 0);
-	if (filter == NULL) {
-		rte_flow_error_set(error, ENOMEM,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to allocate FDIR metadata.");
-		return -rte_errno;
-	}
-
-	ctx.ad = ad;
-	ctx.filter = filter;
-	param.driver_ctx = &ctx;
-
-	ret = ci_flow_check_attr(attr, NULL, error);
-	if (ret)
-		goto error;
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret)
-		goto error;
-
-	item = iavf_search_pattern_match_item(pattern, array, array_len, error);
-	if (item == NULL) {
-		ret = -rte_errno;
-		goto error;
-	}
-
-	ret = iavf_fdir_parse_pattern(ad, pattern, item->input_set_mask,
-				      error, filter);
-	if (ret)
-		goto error;
-
-	rte_free(item);
-	if (meta != NULL)
-		*meta = filter;
-	else
-		rte_free(filter);
-	return ret;
-
-error:
-	rte_free(item);
-	rte_free(filter);
-	return ret;
-}
-
-static struct iavf_flow_parser iavf_fdir_parser = {
-	.engine = &iavf_fdir_engine,
-	.array = iavf_fdir_pattern,
-	.array_len = RTE_DIM(iavf_fdir_pattern),
-	.parse_pattern_action = iavf_fdir_parse,
-};
-
-RTE_INIT(iavf_fdir_engine_register)
-{
-	iavf_register_flow_engine(&iavf_fdir_engine);
-}
diff --git a/drivers/net/intel/iavf/iavf_flow_fdir.c b/drivers/net/intel/iavf/iavf_flow_fdir.c
new file mode 100644
index 0000000000..630efbfc67
--- /dev/null
+++ b/drivers/net/intel/iavf/iavf_flow_fdir.c
@@ -0,0 +1,2572 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Intel Corporation
+ */
+
+#include <rte_os_shim.h>
+
+#include "iavf.h"
+#include "iavf_generic_flow.h"
+#include "iavf_rxtx.h"
+
+#include "../common/flow_engine.h"
+#include "../common/flow_check.h"
+#include "../common/flow_util.h"
+
+#define IAVF_FDIR_MAX_QREGION_SIZE 128
+#define IAVF_FDIR_MAX_MARK_ID (UINT32_MAX - 1)
+
+#define IAVF_FDIR_IPV6_TC_OFFSET 20
+#define IAVF_IPV6_TC_MASK  (0xFF << IAVF_FDIR_IPV6_TC_OFFSET)
+#define IAVF_GTP_PSC_QFI_MASK 0x3F
+#define IAVF_GTP_PSC_TYPE_MASK 0xF
+
+#ifndef IPPROTO_L2TP
+#define IPPROTO_L2TP 115
+#endif
+
+struct iavf_fdir_ctx {
+	struct ci_flow_engine_ctx base;
+	struct virtchnl_fdir_rule rule;
+	bool is_raw;
+	/*
+	 * rule.proto_hdrs is the source of truth for what is being matched:
+	 * header sequence, header types and selected fields. Input sets below
+	 * are only summaries of which fields were matched, using IAVF_* field
+	 * bits (no IAVF_PROT_* protocol bits), for quick generic checks.
+	 */
+	/* fields matched outside of IP levels (L2, tunnel/session headers) */
+	uint64_t input_set;
+	/*
+	 * we support double tunnels but there are limitations as to what kind
+	 * of patterns we can match against (basically, we cannot match the
+	 * middle parts, only inner and outer). however, we cannot know during
+	 * graph traversal how many tunnel levels we are going to end up with
+	 * until we finish matching, so instead we store fields matched in each
+	 * IP level (IP header plus the L4 header following it) separately, and
+	 * check them at the end.
+	 */
+	struct ip_level {
+		uint64_t input_set;
+		/* index of this level's IP header in rule.proto_hdrs */
+		size_t hdr_idx;
+	} levels[3];
+	uint8_t n_levels;
+	uint32_t mark_flag;
+};
+
+struct iavf_fdir_flow {
+	struct rte_flow base;
+	struct iavf_fdir_conf conf;
+};
+
+static struct virtchnl_proto_hdr *
+iavf_add_proto_hdr(struct iavf_fdir_ctx *fdir_ctx,
+		   enum virtchnl_proto_hdr_type hdr_type)
+{
+	struct virtchnl_proto_hdrs *proto_hdrs = &fdir_ctx->rule.proto_hdrs;
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	if (proto_hdrs->count >= VIRTCHNL_MAX_NUM_PROTO_HDRS)
+		return NULL;
+
+	proto_hdr = &proto_hdrs->proto_hdr[proto_hdrs->count];
+	proto_hdr->type = hdr_type;
+
+	proto_hdrs->count++;
+	return proto_hdr;
+}
+
+static const struct virtchnl_proto_hdr *
+iavf_last_proto_hdr(const struct iavf_fdir_ctx *fdir_ctx)
+{
+	const struct virtchnl_proto_hdrs *proto_hdrs = &fdir_ctx->rule.proto_hdrs;
+
+	return &proto_hdrs->proto_hdr[proto_hdrs->count - 1];
+}
+
+/*
+ * Ethertype can only be matched explicitly when the pattern does not continue
+ * past L2 with a protocol that implies its own ethertype, so IP nodes reject
+ * it. Fragment nodes select it themselves as part of the fragment match.
+ */
+static bool
+iavf_fdir_ethertype_selected(const struct iavf_fdir_ctx *fdir_ctx)
+{
+	return (fdir_ctx->input_set & IAVF_ETHERTYPE) != 0;
+}
+
+/*
+ * Validate a header that directly follows an IP header. A fragment header
+ * ends the pattern, and if the IP protocol field is matched, its value must
+ * be the protocol number of the header being added.
+ */
+static int
+iavf_fdir_check_ip_payload(const struct iavf_fdir_ctx *fdir_ctx,
+		const struct rte_flow_item *item, uint8_t ipproto,
+		struct rte_flow_error *error)
+{
+	const struct virtchnl_proto_hdr *prev = iavf_last_proto_hdr(fdir_ctx);
+	uint8_t matched;
+
+	switch (prev->type) {
+	case VIRTCHNL_PROTO_HDR_IPV4_FRAG:
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"IPv4 fragment must be the last header");
+	case VIRTCHNL_PROTO_HDR_IPV4:
+		if (!VIRTCHNL_TEST_PROTO_HDR_FIELD(prev, VIRTCHNL_PROTO_HDR_IPV4_PROT))
+			return 0;
+		matched = ((const struct rte_ipv4_hdr *)prev->buffer)->next_proto_id;
+		break;
+	case VIRTCHNL_PROTO_HDR_IPV6:
+		if (!VIRTCHNL_TEST_PROTO_HDR_FIELD(prev, VIRTCHNL_PROTO_HDR_IPV6_PROT))
+			return 0;
+		matched = ((const struct rte_ipv6_hdr *)prev->buffer)->proto;
+		break;
+	default:
+		/* not directly after IP (e.g. UDP encapsulated), nothing to check */
+		return 0;
+	}
+
+	if (matched != ipproto)
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"IP protocol does not match the following header");
+	return 0;
+}
+
+static int
+iavf_fdir_node_eth_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_eth *eth_spec = item->spec;
+	const struct rte_flow_item_eth *eth_mask = ci_flow_item_mask(item);
+
+	/* spec and mask are optional */
+	if (eth_spec == NULL && eth_mask == NULL)
+		return 0;
+
+	/* src/dst addr and ethertype must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&eth_mask->hdr.src_addr) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&eth_mask->hdr.dst_addr) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&eth_mask->hdr.ether_type)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid ETH mask");
+	}
+	/* can specify either src or dst MAC not both */
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.src_addr) &&
+	    !CI_FIELD_IS_ZERO(&eth_mask->hdr.dst_addr)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid ETH mask");
+	}
+
+	/* if Ethertype is specified, it must not be IPv4 or IPv6 */
+	if (eth_mask->hdr.ether_type) {
+		uint16_t ethertype = rte_be_to_cpu_16(eth_spec->hdr.ether_type);
+		if (ethertype == RTE_ETHER_TYPE_IPV4 ||
+		    ethertype == RTE_ETHER_TYPE_IPV6) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"ETH type cannot match IPv4/IPv6");
+		}
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_node_eth_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_eth *eth_spec = item->spec;
+	const struct rte_flow_item_eth *eth_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	uint64_t *input_set = &fdir_ctx->input_set;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_ETH);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add ETH proto header");
+	}
+
+	/* spec and mask are optional */
+	if (eth_spec == NULL && eth_mask == NULL)
+		return 0;
+
+	memcpy(&proto_hdr->buffer[0], &eth_spec->hdr, sizeof(eth_spec->hdr));
+
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.src_addr)) {
+		*input_set |= IAVF_SMAC;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, ETH, SRC);
+	}
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.dst_addr)) {
+		*input_set |= IAVF_DMAC;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, ETH, DST);
+	}
+	if (!CI_FIELD_IS_ZERO(&eth_mask->hdr.ether_type)) {
+		*input_set |= IAVF_ETHERTYPE;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, ETH, ETHERTYPE);
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv4_validate(const void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ipv4 *ipv4_spec = item->spec;
+	const struct rte_flow_item_ipv4 *ipv4_mask = ci_flow_item_mask(item);
+
+	if (iavf_fdir_ethertype_selected(fdir_ctx))
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Ethertype cannot be matched together with IP headers");
+
+	/* spec and mask are optional */
+	if (ipv4_spec == NULL && ipv4_mask == NULL)
+		return 0;
+
+	/* version_idl, total_length, hdr_checksum, and packet id must not be masked */
+	if (!CI_FIELD_IS_ZERO(&ipv4_mask->hdr.version_ihl) ||
+	    !CI_FIELD_IS_ZERO(&ipv4_mask->hdr.total_length) ||
+	    !CI_FIELD_IS_ZERO(&ipv4_mask->hdr.hdr_checksum) ||
+	    !CI_FIELD_IS_ZERO(&ipv4_mask->hdr.packet_id)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv4 mask");
+	}
+
+	/*
+	 * Masking is supported on the following fields:
+	 *
+	 * - src/dst addr
+	 * - type of service
+	 * - next proto id
+	 * - ttl
+	 *
+	 * Partial masks unsupported
+	 */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&ipv4_mask->hdr.src_addr) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv4_mask->hdr.dst_addr) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv4_mask->hdr.type_of_service) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv4_mask->hdr.next_proto_id) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv4_mask->hdr.time_to_live)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv4 mask");
+	}
+
+	/* fragment_offset must be masked to RTE_IPV4_HDR_MF_FLAG */
+	if (!ci_is_zero_or_masked(ipv4_mask->hdr.fragment_offset,
+			rte_cpu_to_be_16(RTE_IPV4_HDR_MF_FLAG))) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv4 fragment offset mask");
+	}
+	/* if fragment_offset is masked, spec must be equal to mask */
+	if (ipv4_mask->hdr.fragment_offset &&
+	    ipv4_spec->hdr.fragment_offset != ipv4_mask->hdr.fragment_offset) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv4 fragment offset spec");
+	}
+	/* tunneled IPv4 with fragments not supported */
+	if (ipv4_mask->hdr.fragment_offset && fdir_ctx->n_levels != 0) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Tunneled IPv4 with fragmentation not supported");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv4_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ipv4 *ipv4_spec = item->spec;
+	const struct rte_flow_item_ipv4 *ipv4_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	struct ip_level *level = &fdir_ctx->levels[fdir_ctx->n_levels];
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_IPV4);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add IPv4 proto header");
+	}
+
+	/* activate the level */
+	fdir_ctx->n_levels++;
+
+	/* store index of IP header */
+	level->hdr_idx = proto_hdr - fdir_ctx->rule.proto_hdrs.proto_hdr;
+
+	/* spec and mask are optional */
+	if (ipv4_spec == NULL && ipv4_mask == NULL)
+		return 0;
+
+	if (ipv4_mask->hdr.type_of_service) {
+		level->input_set |= IAVF_IP_TOS;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV4, DSCP);
+	}
+	if (ipv4_mask->hdr.next_proto_id) {
+		level->input_set |= IAVF_IP_PROTO;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV4, PROT);
+	}
+	if (ipv4_mask->hdr.time_to_live) {
+		level->input_set |= IAVF_IP_TTL;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV4, TTL);
+	}
+	if (ipv4_mask->hdr.src_addr) {
+		level->input_set |= IAVF_IP_SRC;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV4, SRC);
+	}
+	if (ipv4_mask->hdr.dst_addr) {
+		level->input_set |= IAVF_IP_DST;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV4, DST);
+	}
+	/* a fragment match implies matching on ethertype as well */
+	if (ipv4_mask->hdr.fragment_offset) {
+		struct virtchnl_proto_hdr *frag_hdr, *eth_hdr;
+
+		/* ETH header is always first */
+		eth_hdr = &fdir_ctx->rule.proto_hdrs.proto_hdr[0];
+		if (eth_hdr->type != VIRTCHNL_PROTO_HDR_ETH) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"Unexpected first header type, ETH expected");
+		}
+
+		fdir_ctx->input_set |= IAVF_ETHERTYPE;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(eth_hdr, ETH, ETHERTYPE);
+
+		/* the fragment header carries a copy of the IPv4 header with the MF flag */
+		frag_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_IPV4_FRAG);
+		if (frag_hdr == NULL) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"Failed to add IPv4 frag proto header");
+		}
+		memcpy(&frag_hdr->buffer[0], &ipv4_spec->hdr, sizeof(ipv4_spec->hdr));
+	}
+
+	memcpy(&proto_hdr->buffer[0], &ipv4_spec->hdr, sizeof(ipv4_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv6_validate(const void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ipv6 *ipv6_spec = item->spec;
+	const struct rte_flow_item_ipv6 *ipv6_mask = ci_flow_item_mask(item);
+
+	if (iavf_fdir_ethertype_selected(ctx))
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Ethertype cannot be matched together with IP headers");
+
+	/* spec and mask are optional */
+	if (ipv6_spec == NULL && ipv6_mask == NULL)
+		return 0;
+
+	/* payload_len cannot be masked */
+	if (!CI_FIELD_IS_ZERO(&ipv6_mask->hdr.payload_len)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 mask");
+	}
+	/* proto, hop limits, src/dst addr must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&ipv6_mask->hdr.proto) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv6_mask->hdr.hop_limits) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv6_mask->hdr.src_addr) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&ipv6_mask->hdr.dst_addr)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 mask");
+	}
+	/* vtc flow must match TC bits only */
+	if (!ci_is_zero_or_masked(ipv6_mask->hdr.vtc_flow,
+			rte_cpu_to_be_32(IAVF_IPV6_TC_MASK))) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv6_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ipv6 *ipv6_spec = item->spec;
+	const struct rte_flow_item_ipv6 *ipv6_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	struct ip_level *level = &fdir_ctx->levels[fdir_ctx->n_levels];
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_IPV6);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add IPv6 proto header");
+	}
+
+	/* activate the level */
+	fdir_ctx->n_levels++;
+
+	/* store index of IP header */
+	level->hdr_idx = proto_hdr - fdir_ctx->rule.proto_hdrs.proto_hdr;
+
+	/* spec and mask are optional */
+	if (ipv6_spec == NULL && ipv6_mask == NULL)
+		return 0;
+
+	if (ipv6_mask->hdr.proto) {
+		level->input_set |= IAVF_IP_PROTO;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV6, PROT);
+	}
+	if (ipv6_mask->hdr.hop_limits) {
+		level->input_set |= IAVF_IP_TTL;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV6, HOP_LIMIT);
+	}
+	if (ipv6_mask->hdr.vtc_flow) {
+		level->input_set |= IAVF_IP_TOS;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV6, TC);
+	}
+	if (!CI_FIELD_IS_ZERO(&ipv6_mask->hdr.src_addr)) {
+		level->input_set |= IAVF_IP_SRC;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV6, SRC);
+	}
+	if (!CI_FIELD_IS_ZERO(&ipv6_mask->hdr.dst_addr)) {
+		level->input_set |= IAVF_IP_DST;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, IPV6, DST);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &ipv6_spec->hdr, sizeof(ipv6_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv6_frag_ext_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ipv6_frag_ext *frag_spec = item->spec;
+	const struct rte_flow_item_ipv6_frag_ext *frag_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(fdir_ctx, item, IPPROTO_FRAGMENT, error);
+	if (ret != 0)
+		return ret;
+
+	/* No default mask: without a mask, only match the header. */
+	if (frag_mask == NULL)
+		return 0;
+
+	/* id cannot be masked */
+	if (!CI_FIELD_IS_ZERO(&frag_mask->hdr.id)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 frag ext mask");
+	}
+
+	/* frag data must be zero or contain 1 */
+	if (!ci_is_zero_or_masked(frag_mask->hdr.frag_data, rte_cpu_to_be_16(1))) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 frag ext mask");
+	}
+	/* if frag data is masked, spec must equal mask */
+	if (frag_mask->hdr.frag_data &&
+	    frag_spec->hdr.frag_data != frag_mask->hdr.frag_data) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid IPv6 frag ext spec");
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_node_ipv6_frag_ext_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ipv6_frag_ext *frag_spec = item->spec;
+	const struct rte_flow_item_ipv6_frag_ext *frag_mask = ci_flow_item_mask(item);
+	struct rte_ipv6_fragment_ext frag_hdr = {0};
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add IPv6 frag ext proto header");
+	}
+
+	/* a fragment match always implies the more-fragments flag being set */
+	if (frag_mask != NULL)
+		frag_hdr = frag_spec->hdr;
+	frag_hdr.frag_data = rte_cpu_to_be_16(1);
+	memcpy(proto_hdr->buffer, &frag_hdr, sizeof(frag_hdr));
+
+	if (frag_mask == NULL)
+		return 0;
+
+	/* matching on fragment data implies matching on ethertype as well */
+	if (frag_mask->hdr.frag_data) {
+		struct virtchnl_proto_hdr *eth_hdr;
+
+		/* ETH header is always first */
+		eth_hdr = &fdir_ctx->rule.proto_hdrs.proto_hdr[0];
+		if (eth_hdr->type != VIRTCHNL_PROTO_HDR_ETH) {
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"Unexpected first header type, ETH expected");
+		}
+
+		fdir_ctx->input_set |= IAVF_ETHERTYPE;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(eth_hdr, ETH, ETHERTYPE);
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_udp_validate(const void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_udp *udp_spec = item->spec;
+	const struct rte_flow_item_udp *udp_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_UDP, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (udp_spec == NULL && udp_mask == NULL)
+		return 0;
+
+	/* masking for datagram len and checksum is not supported */
+	if (!CI_FIELD_IS_ZERO(&udp_mask->hdr.dgram_len) ||
+	    !CI_FIELD_IS_ZERO(&udp_mask->hdr.dgram_cksum)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid UDP mask");
+	}
+
+	/* src/dst port must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&udp_mask->hdr.src_port) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&udp_mask->hdr.dst_port)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid UDP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_udp_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_udp *udp_spec = item->spec;
+	const struct rte_flow_item_udp *udp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	/* input set for UDP is always at the same level last IP header was */
+	struct ip_level *level = &fdir_ctx->levels[fdir_ctx->n_levels - 1];
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_UDP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add UDP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (udp_spec == NULL && udp_mask == NULL)
+		return 0;
+
+	if (udp_mask->hdr.src_port) {
+		level->input_set |= IAVF_SPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, UDP, SRC_PORT);
+	}
+	if (udp_mask->hdr.dst_port) {
+		level->input_set |= IAVF_DPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, UDP, DST_PORT);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &udp_spec->hdr, sizeof(udp_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_tcp_validate(const void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_tcp *tcp_spec = item->spec;
+	const struct rte_flow_item_tcp *tcp_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_TCP, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (tcp_spec == NULL && tcp_mask == NULL)
+		return 0;
+
+	/* masking on anything but src/dst ports is not supported */
+	if (!CI_FIELD_IS_ZERO(&tcp_mask->hdr.sent_seq) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.recv_ack) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.data_off) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.tcp_flags) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.rx_win) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.cksum) ||
+	    !CI_FIELD_IS_ZERO(&tcp_mask->hdr.tcp_urp)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid TCP mask");
+	}
+
+	/* src/dst port must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&tcp_mask->hdr.src_port) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&tcp_mask->hdr.dst_port)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid TCP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_tcp_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_tcp *tcp_spec = item->spec;
+	const struct rte_flow_item_tcp *tcp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	/* input set for UDP is always at the same level last IP header was */
+	struct ip_level *level = &fdir_ctx->levels[fdir_ctx->n_levels - 1];
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_TCP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add TCP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (tcp_spec == NULL && tcp_mask == NULL)
+		return 0;
+
+	if (tcp_mask->hdr.src_port) {
+		level->input_set |= IAVF_SPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, TCP, SRC_PORT);
+	}
+	if (tcp_mask->hdr.dst_port) {
+		level->input_set |= IAVF_DPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, TCP, DST_PORT);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &tcp_spec->hdr, sizeof(tcp_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_sctp_validate(const void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_sctp *sctp_spec = item->spec;
+	const struct rte_flow_item_sctp *sctp_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_SCTP, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (sctp_spec == NULL && sctp_mask == NULL)
+		return 0;
+
+	/* masking on cksum not supported */
+	if (!CI_FIELD_IS_ZERO(&sctp_mask->hdr.cksum)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid SCTP mask");
+	}
+
+	/* src/dst port must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&sctp_mask->hdr.src_port) ||
+	    !CI_FIELD_IS_ZERO_OR_MASKED(&sctp_mask->hdr.dst_port)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid SCTP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_sctp_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_sctp *sctp_spec = item->spec;
+	const struct rte_flow_item_sctp *sctp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	/* input set for SCTP is always at the same level last IP header was */
+	struct ip_level *level = &fdir_ctx->levels[fdir_ctx->n_levels - 1];
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_SCTP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add SCTP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (sctp_spec == NULL && sctp_mask == NULL)
+		return 0;
+
+	if (sctp_mask->hdr.src_port) {
+		level->input_set |= IAVF_SPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, SCTP, SRC_PORT);
+	}
+	if (sctp_mask->hdr.dst_port) {
+		level->input_set |= IAVF_DPORT;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, SCTP, DST_PORT);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &sctp_spec->hdr, sizeof(sctp_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_gtpu_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_gtp *gtpu_spec = item->spec;
+	const struct rte_flow_item_gtp *gtpu_mask = ci_flow_item_mask(item);
+
+	/* spec and mask are optional */
+	if (gtpu_spec == NULL && gtpu_mask == NULL)
+		return 0;
+
+	/* masking on anything but teid is not supported */
+	if (!CI_FIELD_IS_ZERO(&gtpu_mask->hdr.gtp_hdr_info) ||
+	    !CI_FIELD_IS_ZERO(&gtpu_mask->hdr.msg_type) ||
+	    !CI_FIELD_IS_ZERO(&gtpu_mask->hdr.plen)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid GTPU mask");
+	}
+
+	/* teid must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&gtpu_mask->hdr.teid)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid GTPU mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_gtpu_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_gtp *gtpu_spec = item->spec;
+	const struct rte_flow_item_gtp *gtpu_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_GTPU_IP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add GTPU proto header");
+	}
+
+	/* spec and mask are optional */
+	if (gtpu_spec == NULL && gtpu_mask == NULL)
+		return 0;
+
+	if (gtpu_mask->hdr.teid) {
+		fdir_ctx->input_set |= IAVF_GTPU_TEID;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, GTPU_IP, TEID);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &gtpu_spec->hdr, sizeof(gtpu_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_gtp_psc_validate(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_gtp_psc *gtp_psc_spec = item->spec;
+	const struct rte_flow_item_gtp_psc *gtp_psc_mask = ci_flow_item_mask(item);
+
+	/* spec and mask are optional */
+	if (gtp_psc_spec == NULL && gtp_psc_mask == NULL)
+		return 0;
+
+	if (!ci_is_zero_or_masked(gtp_psc_mask->hdr.qfi, IAVF_GTP_PSC_QFI_MASK)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid GTP PSC mask");
+	}
+	if (!ci_is_zero_or_masked(gtp_psc_mask->hdr.type, IAVF_GTP_PSC_TYPE_MASK)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid GTP PSC mask");
+	}
+	/* if PDU type is matched, it must be either uplink or downlink */
+	if (gtp_psc_mask->hdr.type &&
+	    gtp_psc_spec->hdr.type != IAVF_GTPU_EH_UPLINK &&
+	    gtp_psc_spec->hdr.type != IAVF_GTPU_EH_DWLINK) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid GTP PSC PDU type");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_gtp_psc_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_gtp_psc *gtp_psc_spec = item->spec;
+	const struct rte_flow_item_gtp_psc *gtp_psc_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	/* default to generic extension header */
+	enum virtchnl_proto_hdr_type hdr_type = VIRTCHNL_PROTO_HDR_GTPU_EH;
+
+	/* PDU type, if matched, selects uplink/downlink header type */
+	if (gtp_psc_mask != NULL && gtp_psc_mask->hdr.type) {
+		if (gtp_psc_spec->hdr.type == IAVF_GTPU_EH_UPLINK)
+			hdr_type = VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_UP;
+		else
+			hdr_type = VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_DWN;
+	}
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, hdr_type);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add GTP PSC proto header");
+	}
+
+	/* spec and mask are optional */
+	if (gtp_psc_spec == NULL && gtp_psc_mask == NULL)
+		return 0;
+
+	if (gtp_psc_mask->hdr.qfi) {
+		fdir_ctx->input_set |= IAVF_GTPU_QFI;
+		if (hdr_type == VIRTCHNL_PROTO_HDR_GTPU_EH)
+			VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, GTPU_EH, QFI);
+		else if (hdr_type == VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_UP)
+			VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, GTPU_UP, QFI);
+		else if (hdr_type == VIRTCHNL_PROTO_HDR_GTPU_EH_PDU_DWN)
+			VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, GTPU_DWN, QFI);
+	}
+	/*
+	 * The extension header is transmitted as individual bytes:
+	 * [0] ext_hdr_len, [1] QFI in bits 5:0, [2] PDU type in bits 3:0,
+	 * [3] next header. This differs from rte_gtp_psc_generic_hdr and
+	 * does not depend on host bitfield ordering.
+	 */
+	proto_hdr->buffer[0] = gtp_psc_spec->hdr.ext_hdr_len;
+	proto_hdr->buffer[1] = gtp_psc_spec->hdr.qfi & IAVF_GTP_PSC_QFI_MASK;
+	proto_hdr->buffer[2] = gtp_psc_spec->hdr.type & IAVF_GTP_PSC_TYPE_MASK;
+	proto_hdr->buffer[3] = 0;
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_l2tpv3oip_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_l2tpv3oip *l2tpv3oip_spec = item->spec;
+	const struct rte_flow_item_l2tpv3oip *l2tpv3oip_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_L2TP, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (l2tpv3oip_spec == NULL && l2tpv3oip_mask == NULL)
+		return 0;
+
+	/* session_id must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&l2tpv3oip_mask->session_id)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid L2TPv3oIP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_l2tpv3oip_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_l2tpv3oip *l2tpv3oip_spec = item->spec;
+	const struct rte_flow_item_l2tpv3oip *l2tpv3oip_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_L2TPV3);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add L2TPv3oIP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (l2tpv3oip_spec == NULL && l2tpv3oip_mask == NULL)
+		return 0;
+
+	if (l2tpv3oip_mask->session_id) {
+		fdir_ctx->input_set |= IAVF_L2TPV3OIP_SESSION_ID;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, L2TPV3, SESS_ID);
+	}
+
+	memcpy(&proto_hdr->buffer[0], l2tpv3oip_spec, sizeof(*l2tpv3oip_spec));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_esp_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_esp *esp_spec = item->spec;
+	const struct rte_flow_item_esp *esp_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_ESP, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (esp_spec == NULL && esp_mask == NULL)
+		return 0;
+
+	/* spi must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&esp_mask->hdr.spi)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid ESP mask");
+	}
+
+	/* seq must not be masked */
+	if (!CI_FIELD_IS_ZERO(&esp_mask->hdr.seq)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid ESP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_esp_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_esp *esp_spec = item->spec;
+	const struct rte_flow_item_esp *esp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_ESP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add ESP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (esp_spec == NULL && esp_mask == NULL)
+		return 0;
+
+	if (esp_mask->hdr.spi) {
+		fdir_ctx->input_set |= IAVF_ESP_SPI;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, ESP, SPI);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &esp_spec->hdr, sizeof(esp_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ah_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_ah *ah_spec = item->spec;
+	const struct rte_flow_item_ah *ah_mask = ci_flow_item_mask(item);
+	int ret;
+
+	ret = iavf_fdir_check_ip_payload(ctx, item, IPPROTO_AH, error);
+	if (ret != 0)
+		return ret;
+
+	/* spec and mask are optional */
+	if (ah_spec == NULL && ah_mask == NULL)
+		return 0;
+
+	/* spi must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&ah_mask->spi)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid AH mask");
+	}
+
+	/* next_hdr, payload len, reserved, and seq num must not be masked */
+	if (ah_mask->next_hdr ||
+	    ah_mask->payload_len ||
+	    ah_mask->reserved ||
+	    ah_mask->seq_num) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid AH mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ah_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ah *ah_spec = item->spec;
+	const struct rte_flow_item_ah *ah_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_AH);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add AH proto header");
+	}
+
+	/* spec and mask are optional */
+	if (ah_spec == NULL && ah_mask == NULL)
+		return 0;
+
+	if (ah_mask->spi) {
+		fdir_ctx->input_set |= IAVF_AH_SPI;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, AH, SPI);
+	}
+
+	memcpy(&proto_hdr->buffer[0], ah_spec, sizeof(*ah_spec));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_pfcp_validate(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_pfcp *pfcp_spec = item->spec;
+	const struct rte_flow_item_pfcp *pfcp_mask = ci_flow_item_mask(item);
+
+	/* spec and mask are optional */
+	if (pfcp_spec == NULL && pfcp_mask == NULL)
+		return 0;
+
+	/* s_field must be zero or fully masked */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&pfcp_mask->s_field)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid PFCP mask");
+	}
+
+	/* all other fields must not be masked */
+	if (pfcp_mask->msg_len ||
+	    pfcp_mask->msg_type ||
+	    pfcp_mask->seid) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid PFCP mask");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_pfcp_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_pfcp *pfcp_spec = item->spec;
+	const struct rte_flow_item_pfcp *pfcp_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_PFCP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add PFCP proto header");
+	}
+
+	/* spec and mask are optional */
+	if (pfcp_spec == NULL && pfcp_mask == NULL)
+		return 0;
+
+	if (pfcp_mask->s_field) {
+		fdir_ctx->input_set |= IAVF_PFCP_S_FIELD;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, PFCP, S_FIELD);
+	}
+
+	memcpy(&proto_hdr->buffer[0], pfcp_spec, sizeof(*pfcp_spec));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ecpri_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ecpri *ecpri_spec = item->spec;
+	const struct rte_flow_item_ecpri *ecpri_mask = ci_flow_item_mask(item);
+	struct rte_ecpri_common_hdr common;
+
+	/* if ethertype is matched explicitly over L2, it must be the eCPRI one */
+	if ((fdir_ctx->input_set & IAVF_ETHERTYPE) != 0) {
+		const struct rte_ether_hdr *eth =
+			(const struct rte_ether_hdr *)fdir_ctx->rule.proto_hdrs.proto_hdr[0].buffer;
+
+		if (eth->ether_type != rte_cpu_to_be_16(RTE_ETHER_TYPE_ECPRI))
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, item,
+					"Ethertype does not match eCPRI");
+	}
+
+	/* spec and mask are optional */
+	if (ecpri_spec == NULL && ecpri_mask == NULL)
+		return 0;
+
+	/* type0.pc_id must be fully masked or zero */
+	if (!CI_FIELD_IS_ZERO_OR_MASKED(&ecpri_mask->hdr.type0.pc_id)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid eCPRI mask");
+	}
+
+	/* common header bitfields are defined in CPU order */
+	common.u32 = rte_be_to_cpu_32(ecpri_spec->hdr.common.u32);
+
+	/* pc_id is only defined for RTE_ECPRI_MSG_TYPE_IQ_DATA messages */
+	if (ecpri_mask->hdr.type0.pc_id &&
+	    common.type != RTE_ECPRI_MSG_TYPE_IQ_DATA) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid eCPRI message type");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ecpri_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ecpri *ecpri_spec = item->spec;
+	const struct rte_flow_item_ecpri *ecpri_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_ECPRI);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add eCPRI proto header");
+	}
+
+	/* spec and mask are optional */
+	if (ecpri_spec == NULL && ecpri_mask == NULL)
+		return 0;
+
+	if (ecpri_mask->hdr.type0.pc_id) {
+		fdir_ctx->input_set |= IAVF_ECPRI_PC_RTC_ID;
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, ECPRI, PC_RTC_ID);
+	}
+
+	memcpy(&proto_hdr->buffer[0], &ecpri_spec->hdr, sizeof(ecpri_spec->hdr));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_gre_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	return iavf_fdir_check_ip_payload(ctx, item, IPPROTO_GRE, error);
+}
+
+static int
+iavf_fdir_node_gre_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_gre *gre_spec = item->spec;
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_GRE);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add GRE proto header");
+	}
+
+	/* spec is optional */
+	if (gre_spec == NULL)
+		return 0;
+
+	memcpy(&proto_hdr->buffer[0], gre_spec, sizeof(*gre_spec));
+
+	return 0;
+}
+
+static int
+iavf_l2tpv2_session_id_is_masked(uint16_t version,
+		const struct rte_flow_item_l2tpv2 *l2tpv2_mask)
+{
+	/* extract session_id based on version */
+	rte_be16_t session_id = 0;
+
+	if (version == RTE_L2TPV2_MSG_TYPE_CONTROL)
+		session_id = l2tpv2_mask->hdr.type3.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA)
+		session_id = l2tpv2_mask->hdr.type7.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_L)
+		session_id = l2tpv2_mask->hdr.type6.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_S)
+		session_id = l2tpv2_mask->hdr.type5.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_O)
+		session_id = l2tpv2_mask->hdr.type4.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_L_S)
+		session_id = l2tpv2_mask->hdr.type3.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_L_O)
+		session_id = l2tpv2_mask->hdr.type2.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_S_O)
+		session_id = l2tpv2_mask->hdr.type1.session_id;
+	else if (version == RTE_L2TPV2_MSG_TYPE_DATA_L_S_O)
+		session_id = l2tpv2_mask->hdr.type0.session_id;
+	else
+		/* invalid version */
+		return -1;
+
+	/* is it non-masked? */
+	if (session_id == RTE_BE16(0))
+		return 0;
+	/* is it fully masked? */
+	if (session_id == RTE_BE16(UINT16_MAX))
+		return 1;
+	/* mask is invalid */
+	return -1;
+}
+
+static int
+iavf_fdir_node_l2tpv2_validate(const void *ctx __rte_unused,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_flow_item_l2tpv2 *l2tpv2_spec = item->spec;
+	const struct rte_flow_item_l2tpv2 *l2tpv2_mask = ci_flow_item_mask(item);
+	uint16_t version;
+
+	/* spec and mask are optional */
+	if (l2tpv2_spec == NULL && l2tpv2_mask == NULL)
+		return 0;
+
+	/* check version, must be one of the supported ones */
+	version = rte_be_to_cpu_16(l2tpv2_spec->hdr.common.flags_version);
+
+	/* can be masked or unmasked, can't be invalid */
+	if (iavf_l2tpv2_session_id_is_masked(version, l2tpv2_mask) < 0) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Invalid L2TPv2 mask or unsupported version");
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_node_l2tpv2_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_l2tpv2 *l2tpv2_spec = item->spec;
+	const struct rte_flow_item_l2tpv2 *l2tpv2_mask = ci_flow_item_mask(item);
+	struct virtchnl_proto_hdr *proto_hdr;
+	uint16_t version;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_L2TPV2);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add L2TPv2 proto header");
+	}
+
+	/* spec and mask are optional */
+	if (l2tpv2_spec == NULL && l2tpv2_mask == NULL)
+		return 0;
+
+	version = rte_be_to_cpu_16(l2tpv2_spec->hdr.common.flags_version);
+	if (iavf_l2tpv2_session_id_is_masked(version, l2tpv2_mask) == 1) {
+		fdir_ctx->input_set |= IAVF_L2TPV2_SESSION_ID;
+
+		if (version & IAVF_L2TPV2_FLAGS_LEN)
+			VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, L2TPV2, LEN_SESS_ID);
+		else
+			VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(proto_hdr, L2TPV2, SESS_ID);
+	}
+
+	memcpy(&proto_hdr->buffer[0], l2tpv2_spec, sizeof(*l2tpv2_spec));
+
+	return 0;
+}
+
+static int
+iavf_fdir_node_ppp_validate(const void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	const struct rte_l2tpv2_common_hdr *l2tpv2 =
+		(const struct rte_l2tpv2_common_hdr *)iavf_last_proto_hdr(ctx)->buffer;
+
+	/* PPP payload is only carried by L2TPv2 data messages */
+	if (l2tpv2->flags_version == rte_cpu_to_be_16(RTE_L2TPV2_MSG_TYPE_CONTROL))
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"PPP cannot follow an L2TPv2 control message");
+	return 0;
+}
+
+static int
+iavf_fdir_node_ppp_process(void *ctx,
+		const struct rte_flow_item *item,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
+	const struct rte_flow_item_ppp *ppp_spec = item->spec;
+	struct virtchnl_proto_hdr *proto_hdr;
+
+	proto_hdr = iavf_add_proto_hdr(fdir_ctx, VIRTCHNL_PROTO_HDR_PPP);
+	if (proto_hdr == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"Failed to add PPP proto header");
+	}
+
+	/* spec is optional */
+	if (ppp_spec == NULL)
+		return 0;
+
+	memcpy(&proto_hdr->buffer[0], &ppp_spec->hdr, sizeof(ppp_spec->hdr));
+
+	return 0;
+}
+
+enum iavf_fdir_node_id {
+	IAVF_FDIR_NODE_START = FLOW_GRAPH_NODE_FIRST,
+	IAVF_FDIR_NODE_RAW,
+	IAVF_FDIR_NODE_ETH,
+	IAVF_FDIR_NODE_IPV4,
+	IAVF_FDIR_NODE_IPV6,
+	IAVF_FDIR_NODE_IPV6_FRAG_EXT,
+	IAVF_FDIR_NODE_UDP,
+	/* outer IPv6 UDP: no eCPRI, and no inner headers after GTP-U */
+	IAVF_FDIR_NODE_IPV6_UDP,
+	IAVF_FDIR_NODE_IPV6_GTPU,
+	IAVF_FDIR_NODE_IPV6_GTP_PSC,
+	IAVF_FDIR_NODE_TCP,
+	IAVF_FDIR_NODE_SCTP,
+	IAVF_FDIR_NODE_GTPU,
+	IAVF_FDIR_NODE_GTP_PSC,
+	IAVF_FDIR_NODE_L2TPV3OIP,
+	IAVF_FDIR_NODE_ESP,
+	IAVF_FDIR_NODE_AH,
+	IAVF_FDIR_NODE_PFCP,
+	IAVF_FDIR_NODE_ECPRI,
+	IAVF_FDIR_NODE_GRE,
+	IAVF_FDIR_NODE_L2TPV2,
+	IAVF_FDIR_NODE_PPP,
+	/* GTP-U over GRE mid section */
+	IAVF_FDIR_NODE_TUNNEL_IPV4,
+	IAVF_FDIR_NODE_TUNNEL_IPV6,
+	IAVF_FDIR_NODE_TUNNEL_UDP,
+	/* tunnel inner headers */
+	IAVF_FDIR_NODE_INNER_IPV4,
+	IAVF_FDIR_NODE_INNER_IPV6,
+	/* need a separate endpoint UDP for tunnels to avoid loops */
+	IAVF_FDIR_NODE_INNER_UDP,
+	IAVF_FDIR_NODE_END,
+	IAVF_FDIR_NODE_MAX
+};
+
+static int
+iavf_fdir_node_raw_validate(const void *ctx __rte_unused, const struct rte_flow_item *item,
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
+				"RAW spec pattern must not be NULL");
+	}
+
+	if (raw_mask->pattern == NULL) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW mask pattern must not be NULL");
+	}
+
+	if (raw_mask->length != raw_spec->length &&
+	    raw_mask->length != 0xffff) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, item,
+				"RAW mask length must match spec length or be 0xffff");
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
+iavf_fdir_node_raw_process(void *ctx, const struct rte_flow_item *item,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fdir_ctx *fdir_ctx = ctx;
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
+		fdir_ctx->rule.proto_hdrs.raw.spec[j] = spec_byte;
+		fdir_ctx->rule.proto_hdrs.raw.mask[j] = mask_byte;
+	}
+	fdir_ctx->rule.proto_hdrs.raw.pkt_len = raw_spec->length / 2;
+	fdir_ctx->is_raw = true;
+
+	return 0;
+}
+
+static const struct flow_graph iavf_fdir_graph = {
+	.nodes = (struct flow_graph_node[]) {
+		[IAVF_FDIR_NODE_START] = {
+			.name = "START",
+		},
+		[IAVF_FDIR_NODE_RAW] = {
+			.name = "RAW",
+			.type = RTE_FLOW_ITEM_TYPE_RAW,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_raw_validate,
+			.process = iavf_fdir_node_raw_process,
+		},
+		[IAVF_FDIR_NODE_ETH] = {
+			.name = "ETH",
+			.type = RTE_FLOW_ITEM_TYPE_ETH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_eth_validate,
+			.process = iavf_fdir_node_eth_process,
+		},
+		[IAVF_FDIR_NODE_IPV4] = {
+			.name = "IPv4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv4_validate,
+			.process = iavf_fdir_node_ipv4_process,
+		},
+		[IAVF_FDIR_NODE_IPV6] = {
+			.name = "IPv6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv6_validate,
+			.process = iavf_fdir_node_ipv6_process,
+		},
+		[IAVF_FDIR_NODE_IPV6_FRAG_EXT] = {
+			.name = "IPv6_FRAG_EXT",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv6_frag_ext_validate,
+			.process = iavf_fdir_node_ipv6_frag_ext_process,
+		},
+		[IAVF_FDIR_NODE_UDP] = {
+			.name = "UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_udp_validate,
+			.process = iavf_fdir_node_udp_process,
+		},
+		[IAVF_FDIR_NODE_IPV6_UDP] = {
+			.name = "IPV6_UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_udp_validate,
+			.process = iavf_fdir_node_udp_process,
+		},
+		[IAVF_FDIR_NODE_IPV6_GTPU] = {
+			.name = "IPV6_GTPU",
+			.type = RTE_FLOW_ITEM_TYPE_GTPU,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_gtpu_validate,
+			.process = iavf_fdir_node_gtpu_process,
+		},
+		[IAVF_FDIR_NODE_IPV6_GTP_PSC] = {
+			.name = "IPV6_GTP_PSC",
+			.type = RTE_FLOW_ITEM_TYPE_GTP_PSC,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_gtp_psc_validate,
+			.process = iavf_fdir_node_gtp_psc_process,
+		},
+		[IAVF_FDIR_NODE_TCP] = {
+			.name = "TCP",
+			.type = RTE_FLOW_ITEM_TYPE_TCP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_tcp_validate,
+			.process = iavf_fdir_node_tcp_process,
+		},
+		[IAVF_FDIR_NODE_SCTP] = {
+			.name = "SCTP",
+			.type = RTE_FLOW_ITEM_TYPE_SCTP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_sctp_validate,
+			.process = iavf_fdir_node_sctp_process,
+		},
+		[IAVF_FDIR_NODE_GTPU] = {
+			.name = "GTPU",
+			.type = RTE_FLOW_ITEM_TYPE_GTPU,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_gtpu_validate,
+			.process = iavf_fdir_node_gtpu_process,
+		},
+		[IAVF_FDIR_NODE_GTP_PSC] = {
+			.name = "GTP_PSC",
+			.type = RTE_FLOW_ITEM_TYPE_GTP_PSC,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_gtp_psc_validate,
+			.process = iavf_fdir_node_gtp_psc_process,
+		},
+		[IAVF_FDIR_NODE_L2TPV3OIP] = {
+			.name = "L2TPV3OIP",
+			.type = RTE_FLOW_ITEM_TYPE_L2TPV3OIP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_l2tpv3oip_validate,
+			.process = iavf_fdir_node_l2tpv3oip_process,
+		},
+		[IAVF_FDIR_NODE_ESP] = {
+			.name = "ESP",
+			.type = RTE_FLOW_ITEM_TYPE_ESP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_esp_validate,
+			.process = iavf_fdir_node_esp_process,
+		},
+		[IAVF_FDIR_NODE_AH] = {
+			.name = "AH",
+			.type = RTE_FLOW_ITEM_TYPE_AH,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ah_validate,
+			.process = iavf_fdir_node_ah_process,
+		},
+		[IAVF_FDIR_NODE_PFCP] = {
+			.name = "PFCP",
+			.type = RTE_FLOW_ITEM_TYPE_PFCP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_pfcp_validate,
+			.process = iavf_fdir_node_pfcp_process,
+		},
+		[IAVF_FDIR_NODE_ECPRI] = {
+			.name = "ECPRI",
+			.type = RTE_FLOW_ITEM_TYPE_ECPRI,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ecpri_validate,
+			.process = iavf_fdir_node_ecpri_process,
+		},
+		[IAVF_FDIR_NODE_GRE] = {
+			.name = "GRE",
+			.type = RTE_FLOW_ITEM_TYPE_GRE,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_gre_validate,
+			.process = iavf_fdir_node_gre_process,
+		},
+		[IAVF_FDIR_NODE_L2TPV2] = {
+			.name = "L2TPV2",
+			.type = RTE_FLOW_ITEM_TYPE_L2TPV2,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_l2tpv2_validate,
+			.process = iavf_fdir_node_l2tpv2_process,
+		},
+		[IAVF_FDIR_NODE_PPP] = {
+			.name = "PPP",
+			.type = RTE_FLOW_ITEM_TYPE_PPP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ppp_validate,
+			.process = iavf_fdir_node_ppp_process,
+		},
+		[IAVF_FDIR_NODE_TUNNEL_IPV4] = {
+			.name = "TUNNEL_IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv4_validate,
+			.process = iavf_fdir_node_ipv4_process,
+		},
+		[IAVF_FDIR_NODE_TUNNEL_IPV6] = {
+			.name = "TUNNEL_IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv6_validate,
+			.process = iavf_fdir_node_ipv6_process,
+		},
+		[IAVF_FDIR_NODE_TUNNEL_UDP] = {
+			.name = "TUNNEL_UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_udp_validate,
+			.process = iavf_fdir_node_udp_process,
+		},
+		[IAVF_FDIR_NODE_INNER_IPV4] = {
+			.name = "INNER_IPV4",
+			.type = RTE_FLOW_ITEM_TYPE_IPV4,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv4_validate,
+			.process = iavf_fdir_node_ipv4_process,
+		},
+		[IAVF_FDIR_NODE_INNER_IPV6] = {
+			.name = "INNER_IPV6",
+			.type = RTE_FLOW_ITEM_TYPE_IPV6,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_ipv6_validate,
+			.process = iavf_fdir_node_ipv6_process,
+		},
+		[IAVF_FDIR_NODE_INNER_UDP] = {
+			.name = "INNER_UDP",
+			.type = RTE_FLOW_ITEM_TYPE_UDP,
+			.constraints = FLOW_GRAPH_NODE_EXPECT_EMPTY |
+			               FLOW_GRAPH_NODE_EXPECT_SPEC,
+			.validate = iavf_fdir_node_udp_validate,
+			.process = iavf_fdir_node_udp_process,
+		},
+		[IAVF_FDIR_NODE_END] = {
+			.name = "END",
+			.type = RTE_FLOW_ITEM_TYPE_END,
+		},
+	},
+	.edges = (struct flow_graph_edge[]) {
+		[IAVF_FDIR_NODE_START] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_RAW,
+				IAVF_FDIR_NODE_ETH,
+				FLOW_GRAPH_NODE_EDGE_END
+			},
+		},
+		[IAVF_FDIR_NODE_RAW] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_ETH] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_IPV4,
+				IAVF_FDIR_NODE_IPV6,
+				IAVF_FDIR_NODE_ECPRI,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END
+			},
+		},
+		[IAVF_FDIR_NODE_IPV4] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_UDP,
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_SCTP,
+				IAVF_FDIR_NODE_ESP,
+				IAVF_FDIR_NODE_AH,
+				IAVF_FDIR_NODE_L2TPV3OIP,
+				IAVF_FDIR_NODE_GRE,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_IPV6] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_IPV6_FRAG_EXT,
+				IAVF_FDIR_NODE_IPV6_UDP,
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_SCTP,
+				IAVF_FDIR_NODE_ESP,
+				IAVF_FDIR_NODE_AH,
+				IAVF_FDIR_NODE_L2TPV3OIP,
+				IAVF_FDIR_NODE_GRE,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_IPV6_FRAG_EXT] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_UDP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_ECPRI,
+				IAVF_FDIR_NODE_ESP,
+				IAVF_FDIR_NODE_PFCP,
+				IAVF_FDIR_NODE_GTPU,
+				IAVF_FDIR_NODE_L2TPV2,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_IPV6_UDP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_ESP,
+				IAVF_FDIR_NODE_PFCP,
+				IAVF_FDIR_NODE_IPV6_GTPU,
+				IAVF_FDIR_NODE_L2TPV2,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_IPV6_GTPU] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_IPV6_GTP_PSC,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_IPV6_GTP_PSC] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_TCP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_SCTP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_GTPU] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_GTP_PSC,
+				IAVF_FDIR_NODE_INNER_IPV4,
+				IAVF_FDIR_NODE_INNER_IPV6,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_GTP_PSC] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_INNER_IPV4,
+				IAVF_FDIR_NODE_INNER_IPV6,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_L2TPV3OIP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_ESP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_AH] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_PFCP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_ECPRI] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_GRE] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_TUNNEL_IPV4,
+				IAVF_FDIR_NODE_TUNNEL_IPV6,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_L2TPV2] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_PPP,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_PPP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_INNER_IPV4,
+				IAVF_FDIR_NODE_INNER_IPV6,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_TUNNEL_IPV4] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_TUNNEL_UDP,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_TUNNEL_IPV6] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_TUNNEL_UDP,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_TUNNEL_UDP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_GTPU,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_INNER_IPV4] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_INNER_UDP,
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_INNER_IPV6] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_INNER_UDP,
+				IAVF_FDIR_NODE_TCP,
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+		[IAVF_FDIR_NODE_INNER_UDP] = {
+			.next = (size_t[]){
+				IAVF_FDIR_NODE_END,
+				FLOW_GRAPH_NODE_EDGE_END,
+			},
+		},
+	}
+};
+
+static int
+iavf_fdir_action_check_qregion(struct iavf_adapter *ad,
+		const struct rte_flow_action_rss *rss,
+		struct rte_flow_error *error)
+{
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
+
+	if (rss->func != RTE_ETH_HASH_FUNCTION_DEFAULT ||
+	    rss->level != 0 || rss->types != 0 || rss->key_len != 0) {
+		return rte_flow_error_set(error, ENOTSUP,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"RSS action only supports queue region configuration.");
+	}
+
+	if (rss->queue_num <= 1) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"Queue region size must be at least 2.");
+	}
+
+	/* common infrastructure checks for monotony and continuity */
+	if (rss->queue[rss->queue_num - 1] >= ad->dev_data->nb_rx_queues) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"Invalid queue region indices.");
+	}
+
+	if (!(rte_is_power_of_2(rss->queue_num) &&
+		rss->queue_num <= IAVF_FDIR_MAX_QREGION_SIZE)) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"The region size should be any of the following values:"
+				"2, 4, 8, 16, 32, 64, 128 as long as the total number "
+				"of queues do not exceed the VSI allocation.");
+	}
+
+	if (rss->queue_num > vf->max_rss_qregion) {
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ACTION_CONF, rss,
+				"The region size cannot be larger than the supported max RSS queue region");
+	}
+
+	return 0;
+}
+
+static int
+iavf_fdir_parse_action_check(const struct ci_flow_actions *actions,
+		const struct ci_flow_actions_check_param *param,
+		struct rte_flow_error *error)
+{
+	struct iavf_adapter *ad = param->driver_ctx;
+	uint32_t dest_num = 0, mark_num = 0;
+	size_t i;
+	int ret;
+
+	for (i = 0; i < actions->count; i++) {
+		const struct rte_flow_action *act = actions->actions[i];
+
+		switch (act->type) {
+		case RTE_FLOW_ACTION_TYPE_PASSTHRU:
+			dest_num++;
+			break;
+		case RTE_FLOW_ACTION_TYPE_DROP:
+			dest_num++;
+			break;
+		case RTE_FLOW_ACTION_TYPE_QUEUE:
+		{
+			const struct rte_flow_action_queue *act_q;
+
+			dest_num++;
+			act_q = act->conf;
+
+			if (act_q->index >= ad->dev_data->nb_rx_queues) {
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION, actions,
+						"Invalid queue index.");
+			}
+
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_RSS:
+		{
+			const struct rte_flow_action_rss *rss = act->conf;
+			dest_num++;
+
+			ret = iavf_fdir_action_check_qregion(ad, rss, error);
+			if (ret)
+				return ret;
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_MARK:
+		{
+			const struct rte_flow_action_mark *mark = act->conf;
+
+			if (mark->id > IAVF_FDIR_MAX_MARK_ID)
+				return rte_flow_error_set(error, EINVAL,
+						RTE_FLOW_ERROR_TYPE_ACTION_CONF, mark,
+						"Mark ID conflicts with the FDIR miss value.");
+			mark_num++;
+			break;
+		}
+		default:
+			/* cannot happen */
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ACTION, actions,
+					"Invalid action.");
+		}
+	}
+
+	if (dest_num > 1 || mark_num > 1) {
+		return rte_flow_error_set(error, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ACTION, actions,
+			"Unsupported action combination");
+	}
+
+	return 0;
+}
+
+static void
+iavf_fdir_parse_actions(const struct ci_flow_actions *actions, struct iavf_fdir_ctx *fdir_ctx)
+{
+	size_t i, number = 0;
+	bool has_dest = false;
+
+	for (i = 0; i < actions->count; i++) {
+		const struct rte_flow_action *act = actions->actions[i];
+		struct virtchnl_filter_action *filter_action = &fdir_ctx->rule.action_set.actions[number];
+
+		switch (act->type) {
+		case RTE_FLOW_ACTION_TYPE_PASSTHRU:
+			has_dest = true;
+			filter_action->type = VIRTCHNL_ACTION_PASSTHRU;
+			break;
+		case RTE_FLOW_ACTION_TYPE_DROP:
+			has_dest = true;
+			filter_action->type = VIRTCHNL_ACTION_DROP;
+			break;
+		case RTE_FLOW_ACTION_TYPE_QUEUE:
+		{
+			const struct rte_flow_action_queue *act_q = act->conf;
+			has_dest = true;
+			filter_action->type = VIRTCHNL_ACTION_QUEUE;
+			filter_action->act_conf.queue.index = act_q->index;
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_RSS:
+		{
+			const struct rte_flow_action_rss *rss = act->conf;
+			has_dest = true;
+			filter_action->type = VIRTCHNL_ACTION_Q_REGION;
+			filter_action->act_conf.queue.index = rss->queue[0];
+			filter_action->act_conf.queue.region = rte_fls_u32(rss->queue_num) - 1;
+			break;
+		}
+		case RTE_FLOW_ACTION_TYPE_MARK:
+		{
+			const struct rte_flow_action_mark *mark_spec = act->conf;
+			fdir_ctx->mark_flag = 1;
+			filter_action->type = VIRTCHNL_ACTION_MARK;
+			filter_action->act_conf.mark_id = mark_spec->id;
+
+			break;
+		}
+		default:
+			/* cannot happen */
+			break;
+		}
+		fdir_ctx->rule.action_set.count = ++number;
+	}
+
+	/* Mark only is equal to mark + passthru. */
+	if (!has_dest) {
+		struct virtchnl_filter_action *filter_action =
+				&fdir_ctx->rule.action_set.actions[number];
+		filter_action->type = VIRTCHNL_ACTION_PASSTHRU;
+		fdir_ctx->rule.action_set.count = ++number;
+	}
+}
+
+static int
+iavf_fdir_ctx_init(const struct rte_flow_action *actions,
+		const struct rte_flow_attr *attr,
+		struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct ci_flow_actions parsed_actions = {0};
+	struct ci_flow_actions_check_param param = {
+		.allowed_types = (enum rte_flow_action_type[]){
+			RTE_FLOW_ACTION_TYPE_PASSTHRU,
+			RTE_FLOW_ACTION_TYPE_DROP,
+			RTE_FLOW_ACTION_TYPE_QUEUE,
+			RTE_FLOW_ACTION_TYPE_RSS,
+			RTE_FLOW_ACTION_TYPE_MARK,
+			RTE_FLOW_ACTION_TYPE_END
+		},
+		.max_actions = 2,
+		.check = iavf_fdir_parse_action_check,
+		.driver_ctx = IAVF_DEV_PRIVATE_TO_ADAPTER(ctx->dev_data->dev_private),
+		.rss_queues_contig = true,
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
+	iavf_fdir_parse_actions(&parsed_actions, (struct iavf_fdir_ctx *)ctx);
+
+	return 0;
+}
+
+/*
+ * The graph only guarantees a valid header sequence. Which fields may be
+ * matched for a given sequence depends on the kind of pattern, so patterns
+ * are sorted into classes and each class lists the fields it accepts.
+ */
+enum iavf_fdir_pattern_class {
+	IAVF_FDIR_PATTERN_L2,		/* eth */
+	IAVF_FDIR_PATTERN_IP,		/* eth/ip[/tcp|udp|sctp] */
+	IAVF_FDIR_PATTERN_IP_FRAG,	/* eth/ip/frag */
+	IAVF_FDIR_PATTERN_GTPU,		/* .../gtpu[/psc], no inner IP */
+	IAVF_FDIR_PATTERN_GTPU_GRE,	/* .../gre/ip/udp/gtpu[/psc], no inner IP */
+	IAVF_FDIR_PATTERN_GTPU_INNER,	/* .../gtpu[/psc]/ip[/tcp|udp] */
+	IAVF_FDIR_PATTERN_GRE_INNER,	/* .../gre/ip[/tcp|udp] */
+	IAVF_FDIR_PATTERN_L2TPV2,	/* .../l2tpv2[/ppp], no inner IP */
+	IAVF_FDIR_PATTERN_L2TPV2_INNER,	/* .../l2tpv2/ppp/ip[/tcp|udp] */
+	IAVF_FDIR_PATTERN_L2TPV3,	/* ip/l2tpv3 */
+	IAVF_FDIR_PATTERN_ESP,		/* ip[/udp]/esp */
+	IAVF_FDIR_PATTERN_AH,		/* ip/ah */
+	IAVF_FDIR_PATTERN_PFCP,		/* ip/udp/pfcp */
+	IAVF_FDIR_PATTERN_ECPRI,	/* eth[/ipv4/udp]/ecpri */
+	IAVF_FDIR_PATTERN_MAX,
+};
+
+#define IAVF_FDIR_IP_FIELDS \
+	(IAVF_IP_SRC | IAVF_IP_DST | IAVF_IP_PROTO | IAVF_IP_TOS | IAVF_IP_TTL)
+#define IAVF_FDIR_L4_FIELDS (IAVF_SPORT | IAVF_DPORT)
+
+/*
+ * Fields that may be matched by each pattern class. Everything outside of IP
+ * levels (L2, tunnel and session headers) is in "outer", fields of the
+ * innermost IP level (IP header plus the following L4 header) are in "inner".
+ */
+static const struct iavf_fdir_pattern_fields {
+	uint64_t outer;
+	uint64_t inner;
+} iavf_fdir_pattern_fields[IAVF_FDIR_PATTERN_MAX] = {
+	[IAVF_FDIR_PATTERN_L2] = {
+		.outer = IAVF_SMAC | IAVF_DMAC | IAVF_ETHERTYPE,
+	},
+	[IAVF_FDIR_PATTERN_IP] = {
+		.inner = IAVF_FDIR_IP_FIELDS | IAVF_FDIR_L4_FIELDS,
+	},
+	/* ethertype is selected implicitly by the fragment match */
+	[IAVF_FDIR_PATTERN_IP_FRAG] = {
+		.outer = IAVF_ETHERTYPE,
+		.inner = IAVF_FDIR_IP_FIELDS,
+	},
+	[IAVF_FDIR_PATTERN_GTPU] = {
+		.outer = IAVF_GTPU_TEID | IAVF_GTPU_QFI,
+		.inner = IAVF_IP_SRC | IAVF_IP_DST,
+	},
+	/* with GTP-U over GRE, neither IP level can be matched */
+	[IAVF_FDIR_PATTERN_GTPU_GRE] = {
+		.outer = IAVF_GTPU_TEID | IAVF_GTPU_QFI,
+	},
+	[IAVF_FDIR_PATTERN_GTPU_INNER] = {
+		.inner = IAVF_FDIR_IP_FIELDS | IAVF_FDIR_L4_FIELDS,
+	},
+	[IAVF_FDIR_PATTERN_GRE_INNER] = {
+		.inner = IAVF_IP_SRC | IAVF_IP_DST | IAVF_IP_PROTO |
+			 IAVF_IP_TOS | IAVF_FDIR_L4_FIELDS,
+	},
+	[IAVF_FDIR_PATTERN_L2TPV2] = {
+		.outer = IAVF_SMAC | IAVF_DMAC | IAVF_L2TPV2_SESSION_ID,
+	},
+	[IAVF_FDIR_PATTERN_L2TPV2_INNER] = {
+		.inner = IAVF_IP_SRC | IAVF_IP_DST | IAVF_IP_PROTO |
+			 IAVF_FDIR_L4_FIELDS,
+	},
+	[IAVF_FDIR_PATTERN_L2TPV3] = {
+		.outer = IAVF_L2TPV3OIP_SESSION_ID,
+	},
+	[IAVF_FDIR_PATTERN_ESP] = {
+		.outer = IAVF_ESP_SPI,
+		.inner = IAVF_IP_SRC | IAVF_IP_DST,
+	},
+	[IAVF_FDIR_PATTERN_AH] = {
+		.outer = IAVF_AH_SPI,
+	},
+	[IAVF_FDIR_PATTERN_PFCP] = {
+		.outer = IAVF_PFCP_S_FIELD,
+	},
+	[IAVF_FDIR_PATTERN_ECPRI] = {
+		.outer = IAVF_ECPRI_PC_RTC_ID | IAVF_ETHERTYPE,
+	},
+};
+
+static enum iavf_fdir_pattern_class
+iavf_fdir_pattern_class(const struct iavf_fdir_ctx *fdir_ctx)
+{
+	const struct virtchnl_proto_hdrs *hdrs = &fdir_ctx->rule.proto_hdrs;
+	bool gtpu = false, gre = false, l2tpv2 = false, inner_ip = false;
+	int i;
+
+	for (i = 0; i < hdrs->count; i++) {
+		switch (hdrs->proto_hdr[i].type) {
+		case VIRTCHNL_PROTO_HDR_ECPRI:
+			return IAVF_FDIR_PATTERN_ECPRI;
+		case VIRTCHNL_PROTO_HDR_PFCP:
+			return IAVF_FDIR_PATTERN_PFCP;
+		case VIRTCHNL_PROTO_HDR_AH:
+			return IAVF_FDIR_PATTERN_AH;
+		case VIRTCHNL_PROTO_HDR_ESP:
+			return IAVF_FDIR_PATTERN_ESP;
+		case VIRTCHNL_PROTO_HDR_L2TPV3:
+			return IAVF_FDIR_PATTERN_L2TPV3;
+		case VIRTCHNL_PROTO_HDR_IPV4_FRAG:
+		case VIRTCHNL_PROTO_HDR_IPV6_EH_FRAG:
+			return IAVF_FDIR_PATTERN_IP_FRAG;
+		case VIRTCHNL_PROTO_HDR_GTPU_IP:
+			gtpu = true;
+			break;
+		case VIRTCHNL_PROTO_HDR_GRE:
+			gre = true;
+			break;
+		case VIRTCHNL_PROTO_HDR_L2TPV2:
+			l2tpv2 = true;
+			break;
+		case VIRTCHNL_PROTO_HDR_IPV4:
+		case VIRTCHNL_PROTO_HDR_IPV6:
+			/*
+			 * IP after GRE is not counted here: it is either the GRE
+			 * payload itself or the middle of GTP-U over GRE.
+			 */
+			if (gtpu || l2tpv2)
+				inner_ip = true;
+			break;
+		default:
+			break;
+		}
+	}
+	if (l2tpv2)
+		return inner_ip ? IAVF_FDIR_PATTERN_L2TPV2_INNER : IAVF_FDIR_PATTERN_L2TPV2;
+	if (gtpu) {
+		if (inner_ip)
+			return IAVF_FDIR_PATTERN_GTPU_INNER;
+		return gre ? IAVF_FDIR_PATTERN_GTPU_GRE : IAVF_FDIR_PATTERN_GTPU;
+	}
+	if (gre)
+		return IAVF_FDIR_PATTERN_GRE_INNER;
+	return fdir_ctx->n_levels == 0 ? IAVF_FDIR_PATTERN_L2 : IAVF_FDIR_PATTERN_IP;
+}
+
+/*
+ * A pattern with no matched fields still has to match something. For IP
+ * followed by TCP or UDP, matching the IP protocol field distinguishes the
+ * two, so select it on the user's behalf. The IP header is rebuilt so that
+ * only the protocol value is populated.
+ */
+static int
+iavf_fdir_match_ip_proto(struct iavf_fdir_ctx *fdir_ctx)
+{
+	struct virtchnl_proto_hdrs *hdrs = &fdir_ctx->rule.proto_hdrs;
+	struct ip_level *level;
+	struct virtchnl_proto_hdr *ip_hdr;
+	uint8_t ipproto;
+
+	if (fdir_ctx->n_levels == 0)
+		return -ENOTSUP;
+	level = &fdir_ctx->levels[fdir_ctx->n_levels - 1];
+	ip_hdr = &hdrs->proto_hdr[level->hdr_idx];
+
+	/* the pattern must end with an L4 header right after the IP header */
+	if (level->hdr_idx + 2 != (size_t)hdrs->count)
+		return -ENOTSUP;
+
+	switch (iavf_last_proto_hdr(fdir_ctx)->type) {
+	case VIRTCHNL_PROTO_HDR_TCP:
+		ipproto = IPPROTO_TCP;
+		break;
+	case VIRTCHNL_PROTO_HDR_UDP:
+		ipproto = IPPROTO_UDP;
+		break;
+	default:
+		return -ENOTSUP;
+	}
+
+	if (ip_hdr->type == VIRTCHNL_PROTO_HDR_IPV4) {
+		struct rte_ipv4_hdr ipv4 = { .next_proto_id = ipproto };
+
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(ip_hdr, IPV4, PROT);
+		memcpy(ip_hdr->buffer, &ipv4, sizeof(ipv4));
+	} else {
+		struct rte_ipv6_hdr ipv6 = { .proto = ipproto };
+
+		VIRTCHNL_ADD_PROTO_HDR_FIELD_BIT(ip_hdr, IPV6, PROT);
+		memcpy(ip_hdr->buffer, &ipv6, sizeof(ipv6));
+	}
+	level->input_set |= IAVF_IP_PROTO;
+
+	return 0;
+}
+
+static int
+iavf_fdir_ctx_finalize(struct ci_flow_engine_ctx *ctx,
+		struct rte_flow_error *error)
+{
+	struct iavf_fdir_ctx *fdir_ctx = (struct iavf_fdir_ctx *)ctx;
+	const struct iavf_fdir_pattern_fields *allowed;
+	const uint64_t l2_fields = IAVF_SMAC | IAVF_DMAC | IAVF_ETHERTYPE;
+	uint64_t inner_fields = 0;
+	size_t i;
+
+	if (fdir_ctx->is_raw)
+		return 0;
+
+	/* only the innermost IP level can be matched */
+	for (i = 0; i < fdir_ctx->n_levels; i++) {
+		if (i + 1 == fdir_ctx->n_levels)
+			inner_fields = fdir_ctx->levels[i].input_set;
+		else if (fdir_ctx->levels[i].input_set != 0)
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ITEM, NULL,
+					"Matching on outer IP levels is not supported");
+	}
+
+	if (fdir_ctx->n_levels > 1 && (fdir_ctx->input_set & l2_fields) != 0)
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, NULL,
+				"Matching on L2 fields is not supported for tunnels");
+
+	allowed = &iavf_fdir_pattern_fields[iavf_fdir_pattern_class(fdir_ctx)];
+	if ((fdir_ctx->input_set & ~allowed->outer) != 0 ||
+	    (inner_fields & ~allowed->inner) != 0)
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, NULL,
+				"Unsupported input set for this pattern");
+
+	if (fdir_ctx->input_set == 0 && inner_fields == 0 &&
+	    iavf_fdir_match_ip_proto(fdir_ctx) != 0)
+		return rte_flow_error_set(error, EINVAL,
+				RTE_FLOW_ERROR_TYPE_ITEM, NULL,
+				"Empty input set is not supported for this pattern");
+
+	return 0;
+}
+
+static int
+iavf_fdir_ctx_to_flow(const struct ci_flow_engine_ctx *ctx,
+		struct ci_flow *flow,
+		struct rte_flow_error *error __rte_unused)
+{
+	const struct iavf_fdir_ctx *fdir_ctx = (const struct iavf_fdir_ctx *)ctx;
+	struct iavf_fdir_flow *fdir_flow = (struct iavf_fdir_flow *)flow;
+	struct iavf_fdir_conf *filter = &fdir_flow->conf;
+
+	filter->add_fltr.rule_cfg = fdir_ctx->rule;
+
+	filter->mark_flag = fdir_ctx->mark_flag;
+	/* flow ID will be populated by add rule */
+
+	return 0;
+}
+
+static int
+iavf_fdir_flow_install(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_fdir_flow *fdir_flow = (struct iavf_fdir_flow *)flow;
+	struct iavf_adapter *ad =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_fdir_conf *filter = &fdir_flow->conf;
+	int ret;
+
+	ret = iavf_fdir_add(ad, filter);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+				"Failed to add filter rule.");
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_flow_uninstall(struct ci_flow *flow, struct rte_flow_error *error)
+{
+	struct iavf_fdir_flow *fdir_flow = (struct iavf_fdir_flow *)flow;
+	struct iavf_adapter *ad =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+	struct iavf_fdir_conf *filter = &fdir_flow->conf;
+	int ret;
+
+	ret = iavf_fdir_del(ad, filter);
+	if (ret) {
+		return rte_flow_error_set(error, -ret,
+				RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+				"Failed to delete filter rule.");
+	}
+	return 0;
+}
+
+static int
+iavf_fdir_flow_register(struct ci_flow *flow,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fdir_flow *fdir_flow = (struct iavf_fdir_flow *)flow;
+	struct iavf_adapter *adapter = IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+
+	if (fdir_flow->conf.mark_flag == 1 &&
+			ci_usage_count_claim(&adapter->fdir_mark_use_count))
+		iavf_fdir_rx_proc_sync(flow->dev_data);
+
+	return 0;
+}
+
+static int
+iavf_fdir_flow_unregister(struct ci_flow *flow,
+		struct rte_flow_error *error __rte_unused)
+{
+	struct iavf_fdir_flow *fdir_flow = (struct iavf_fdir_flow *)flow;
+	struct iavf_adapter *adapter = IAVF_DEV_PRIVATE_TO_ADAPTER(flow->dev_data->dev_private);
+
+	if (fdir_flow->conf.mark_flag == 1 &&
+			ci_usage_count_release(&adapter->fdir_mark_use_count))
+		iavf_fdir_rx_proc_sync(flow->dev_data);
+
+	return 0;
+}
+
+static int
+iavf_fdir_engine_init(const struct ci_flow_engine *engine __rte_unused,
+		struct rte_eth_dev_data *dev_data,
+		void *priv __rte_unused)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev_data->dev_private);
+
+	if ((adapter->vf.vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_FDIR_PF) == 0)
+		return -ENOTSUP;
+
+	return 0;
+}
+
+static const struct ci_flow_engine_ops iavf_fdir_ops = {
+	.engine_init = iavf_fdir_engine_init,
+	.ctx_init = iavf_fdir_ctx_init,
+	.ctx_finalize = iavf_fdir_ctx_finalize,
+	.ctx_to_flow = iavf_fdir_ctx_to_flow,
+	.flow_register = iavf_fdir_flow_register,
+	.flow_unregister = iavf_fdir_flow_unregister,
+	.flow_install = iavf_fdir_flow_install,
+	.flow_uninstall = iavf_fdir_flow_uninstall,
+};
+
+const struct ci_flow_engine iavf_fdir_engine = {
+	.name = "iavf_fdir",
+	.ctx_size = sizeof(struct iavf_fdir_ctx),
+	.flow_size = sizeof(struct iavf_fdir_flow),
+	.ops = &iavf_fdir_ops,
+	.graph = &iavf_fdir_graph,
+};
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 2f16932a09..ecc7fc3049 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -2,27 +2,14 @@
  * Copyright(c) 2019 Intel Corporation
  */
 
-#include <sys/queue.h>
 #include <stdio.h>
-#include <errno.h>
-#include <stdint.h>
-#include <string.h>
-#include <unistd.h>
-#include <stdarg.h>
-
-#include <rte_ether.h>
-#include <ethdev_driver.h>
-#include <rte_malloc.h>
-#include <rte_tailq.h>
-#include <rte_hexdump.h>
 
 #include "iavf.h"
 #include "iavf_generic_flow.h"
-#include "../common/flow_check.h"
-#include "../common/flow_engine.h"
 
 const struct ci_flow_engine_list iavf_flow_engine_list = {
 	{
+		&iavf_fdir_engine,
 		&iavf_hash_engine,
 		&iavf_hash_raw_engine,
 		&iavf_fsub_engine,
@@ -32,9 +19,6 @@ const struct ci_flow_engine_list iavf_flow_engine_list = {
 	}
 };
 
-static struct iavf_engine_list engine_list =
-		TAILQ_HEAD_INITIALIZER(engine_list);
-
 static int iavf_flow_validate(struct rte_eth_dev *dev,
 		const struct rte_flow_attr *attr,
 		const struct rte_flow_item pattern[],
@@ -48,6 +32,8 @@ static struct rte_flow *iavf_flow_create(struct rte_eth_dev *dev,
 static int iavf_flow_destroy(struct rte_eth_dev *dev,
 		struct rte_flow *flow,
 		struct rte_flow_error *error);
+static int iavf_flow_flush(struct rte_eth_dev *dev,
+		struct rte_flow_error *error);
 static int iavf_flow_query(struct rte_eth_dev *dev,
 		struct rte_flow *flow,
 		const struct rte_flow_action *actions,
@@ -58,13 +44,6 @@ static int iavf_flow_dev_dump(struct rte_eth_dev *dev,
 		FILE *file,
 		struct rte_flow_error *error);
 
-static void
-iavf_flow_free(struct rte_flow *flow)
-{
-	rte_free(flow->rule);
-	rte_free(flow);
-}
-
 const struct rte_flow_ops iavf_flow_ops = {
 	.validate = iavf_flow_validate,
 	.create = iavf_flow_create,
@@ -74,2106 +53,6 @@ const struct rte_flow_ops iavf_flow_ops = {
 	.dev_dump = iavf_flow_dev_dump,
 };
 
-/* raw */
-enum rte_flow_item_type iavf_pattern_raw[] = {
-	RTE_FLOW_ITEM_TYPE_RAW,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* empty */
-enum rte_flow_item_type iavf_pattern_empty[] = {
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* L2 */
-enum rte_flow_item_type iavf_pattern_ethertype[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_ethertype_vlan[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_ethertype_qinq[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* ARP */
-enum rte_flow_item_type iavf_pattern_eth_arp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_ARP_ETH_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* non-tunnel IPv4 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* non-tunnel IPv6 */
-enum rte_flow_item_type iavf_pattern_eth_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_frag_ext[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_frag_ext[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_frag_ext[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_IPV6_FRAG_EXT,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_sctp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_SCTP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_icmp6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_icmp6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_icmp6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_VLAN,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPv4 GTPC */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpc[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GTPU (EH) */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPv6 GTPC */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpc[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GTPU (EH) */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GTPU IPv4 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv6 UDP GTPU IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv6 UDP GTPU IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv4 UDP GTPU IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv6 UDP GTPU IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv6 UDP GTPU IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU EH IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv6 UDP GTPU EH IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv6 UDP GTPU EH IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv4 UDP GTPU EH IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GRE IPv4 UDP GTPU EH IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv6 UDP GTPU EH IPv4*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GRE IPv6 UDP GTPU EH IPv6*/
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GTPU IPv6 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GTPU IPv4 */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GTPU IPv6 */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GTPU EH IPv4 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV4 GTPU EH IPv6 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GTPU EH IPv4 */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* IPV6 GTPU EH IPv6 */
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_icmp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_GTPU,
-	RTE_FLOW_ITEM_TYPE_GTP_PSC,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ICMP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* ESP */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_esp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_ESP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_esp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_ESP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_esp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_ESP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_esp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_ESP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* AH */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_ah[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_AH,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_ah[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_AH,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* L2TPV3 */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_l2tpv3[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_L2TPV3OIP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_l2tpv3[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_L2TPV3OIP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* PFCP */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_pfcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_PFCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_pfcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_PFCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* ECPRI */
-enum rte_flow_item_type iavf_pattern_eth_ecpri[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_ECPRI,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_ecpri[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_ECPRI,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* GRE */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_GRE,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-/* PPPoL2TPv2oUDP */
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV4,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_udp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_tcp[] = {
-	RTE_FLOW_ITEM_TYPE_ETH,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_UDP,
-	RTE_FLOW_ITEM_TYPE_L2TPV2,
-	RTE_FLOW_ITEM_TYPE_PPP,
-	RTE_FLOW_ITEM_TYPE_IPV6,
-	RTE_FLOW_ITEM_TYPE_TCP,
-	RTE_FLOW_ITEM_TYPE_END,
-};
-
-
-
-typedef struct iavf_flow_engine * (*parse_engine_t)(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct iavf_parser_list *parser_list,
-		const struct rte_flow_attr *attr,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		struct rte_flow_error *error);
-
-void
-iavf_register_flow_engine(struct iavf_flow_engine *engine)
-{
-	TAILQ_INSERT_TAIL(&engine_list, engine, node);
-}
-
-int
-iavf_flow_init(struct iavf_adapter *ad)
-{
-	int ret;
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	void *temp;
-	struct iavf_flow_engine *engine;
-
-	if (ci_flow_engine_conf_init(&vf->flow_engine_conf, &iavf_flow_engine_list,
-			ad->dev_data) != 0)
-		return -ENOTSUP;
-
-	TAILQ_INIT(&vf->flow_list);
-	TAILQ_INIT(&vf->dist_parser_list);
-	rte_spinlock_init(&vf->flow_ops_lock);
-
-	RTE_TAILQ_FOREACH_SAFE(engine, &engine_list, node, temp) {
-		if (engine->init == NULL) {
-			PMD_INIT_LOG(ERR, "Invalid engine type (%d)",
-				     engine->type);
-			ret = -ENOTSUP;
-			goto err;
-		}
-
-		ret = engine->init(ad);
-		if (ret && ret != -ENOTSUP) {
-			PMD_INIT_LOG(ERR, "Failed to initialize engine %d",
-				     engine->type);
-			goto err;
-		}
-	}
-	return 0;
-
-err:
-	iavf_flow_uninit(ad);
-	return ret;
-}
-
-void
-iavf_flow_uninit(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_engine *engine;
-	struct rte_flow *p_flow;
-	struct iavf_flow_parser_node *p_parser;
-	void *temp;
-
-	ci_flow_engine_conf_clear(&vf->flow_engine_conf);
-	ci_flow_engine_conf_reset(&vf->flow_engine_conf);
-
-	RTE_TAILQ_FOREACH_SAFE(engine, &engine_list, node, temp) {
-		if (engine->uninit)
-			engine->uninit(ad);
-	}
-
-	/* Remove all flows */
-	while ((p_flow = TAILQ_FIRST(&vf->flow_list))) {
-		TAILQ_REMOVE(&vf->flow_list, p_flow, node);
-		iavf_flow_free(p_flow);
-	}
-
-	/* Cleanup parser list */
-	while ((p_parser = TAILQ_FIRST(&vf->dist_parser_list))) {
-		TAILQ_REMOVE(&vf->dist_parser_list, p_parser, node);
-		rte_free(p_parser);
-	}
-}
-
-int
-iavf_register_parser(struct iavf_flow_parser *parser,
-		     struct iavf_adapter *ad)
-{
-	struct iavf_parser_list *list = NULL;
-	struct iavf_flow_parser_node *parser_node;
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-
-	parser_node = rte_zmalloc("iavf_parser", sizeof(*parser_node), 0);
-	if (parser_node == NULL) {
-		PMD_DRV_LOG(ERR, "Failed to allocate memory.");
-		return -ENOMEM;
-	}
-	parser_node->parser = parser;
-
-	if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR) {
-		list = &vf->dist_parser_list;
-		TAILQ_INSERT_HEAD(list, parser_node, node);
-	} else {
-		rte_free(parser_node);
-		return -EINVAL;
-	}
-	return 0;
-}
-
-void
-iavf_unregister_parser(struct iavf_flow_parser *parser,
-		       struct iavf_adapter *ad)
-{
-	struct iavf_parser_list *list = NULL;
-	struct iavf_flow_parser_node *p_parser;
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	void *temp;
-
-	if (parser->engine->type == IAVF_FLOW_ENGINE_FDIR)
-		list = &vf->dist_parser_list;
-
-	if (list == NULL)
-		return;
-
-	RTE_TAILQ_FOREACH_SAFE(p_parser, list, node, temp) {
-		if (p_parser->parser->engine->type == parser->engine->type) {
-			TAILQ_REMOVE(list, p_parser, node);
-			rte_free(p_parser);
-		}
-	}
-}
-
-/* Find the first VOID or non-VOID item pointer */
-static const struct rte_flow_item *
-iavf_find_first_item(const struct rte_flow_item *item, bool is_void)
-{
-	bool is_find;
-
-	while (item->type != RTE_FLOW_ITEM_TYPE_END) {
-		if (is_void)
-			is_find = item->type == RTE_FLOW_ITEM_TYPE_VOID;
-		else
-			is_find = item->type != RTE_FLOW_ITEM_TYPE_VOID;
-		if (is_find)
-			break;
-		item++;
-	}
-	return item;
-}
-
-/* Skip all VOID items of the pattern */
-static void
-iavf_pattern_skip_void_item(struct rte_flow_item *items,
-			const struct rte_flow_item *pattern)
-{
-	uint32_t cpy_count = 0;
-	const struct rte_flow_item *pb = pattern, *pe = pattern;
-
-	for (;;) {
-		/* Find a non-void item first */
-		pb = iavf_find_first_item(pb, false);
-		if (pb->type == RTE_FLOW_ITEM_TYPE_END) {
-			pe = pb;
-			break;
-		}
-
-		/* Find a void item */
-		pe = iavf_find_first_item(pb + 1, true);
-
-		cpy_count = pe - pb;
-		memcpy(items, pb, sizeof(struct rte_flow_item) * cpy_count);
-
-		items += cpy_count;
-
-		if (pe->type == RTE_FLOW_ITEM_TYPE_END)
-			break;
-
-		pb = pe + 1;
-	}
-	/* Copy the END item. */
-	memcpy(items, pe, sizeof(struct rte_flow_item));
-}
-
-/* Check if the pattern matches a supported item type array */
-static bool
-iavf_match_pattern(enum rte_flow_item_type *item_array,
-		   const struct rte_flow_item *pattern)
-{
-	const struct rte_flow_item *item = pattern;
-
-	while ((*item_array == item->type) &&
-	       (*item_array != RTE_FLOW_ITEM_TYPE_END)) {
-		item_array++;
-		item++;
-	}
-
-	return (*item_array == RTE_FLOW_ITEM_TYPE_END &&
-		item->type == RTE_FLOW_ITEM_TYPE_END);
-}
-
-struct iavf_pattern_match_item *
-iavf_search_pattern_match_item(const struct rte_flow_item pattern[],
-		struct iavf_pattern_match_item *array,
-		uint32_t array_len,
-		struct rte_flow_error *error)
-{
-	uint16_t i = 0;
-	struct iavf_pattern_match_item *pattern_match_item;
-	/* need free by each filter */
-	struct rte_flow_item *items; /* used for pattern without VOID items */
-	uint32_t item_num = 0; /* non-void item number */
-
-	/* Get the non-void item number of pattern */
-	while ((pattern + i)->type != RTE_FLOW_ITEM_TYPE_END) {
-		if ((pattern + i)->type != RTE_FLOW_ITEM_TYPE_VOID)
-			item_num++;
-		i++;
-	}
-	item_num++;
-
-	items = rte_zmalloc("iavf_pattern",
-			    item_num * sizeof(struct rte_flow_item), 0);
-	if (!items) {
-		rte_flow_error_set(error, ENOMEM, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "No memory for PMD internal items.");
-		return NULL;
-	}
-	pattern_match_item = rte_zmalloc("iavf_pattern_match_item",
-				sizeof(struct iavf_pattern_match_item), 0);
-	if (!pattern_match_item) {
-		rte_flow_error_set(error, ENOMEM, RTE_FLOW_ERROR_TYPE_HANDLE,
-				   NULL, "Failed to allocate memory.");
-		rte_free(items);
-		return NULL;
-	}
-
-	iavf_pattern_skip_void_item(items, pattern);
-
-	for (i = 0; i < array_len; i++)
-		if (iavf_match_pattern(array[i].pattern_list,
-				       items)) {
-			pattern_match_item->input_set_mask =
-				array[i].input_set_mask;
-			pattern_match_item->pattern_list =
-				array[i].pattern_list;
-			pattern_match_item->meta = array[i].meta;
-			rte_free(items);
-			return pattern_match_item;
-		}
-	rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM,
-			   pattern, "Unsupported pattern");
-
-	rte_free(items);
-	rte_free(pattern_match_item);
-	return NULL;
-}
-
-static struct iavf_flow_engine *
-iavf_parse_engine_create(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct iavf_parser_list *parser_list,
-		const struct rte_flow_attr *attr,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		struct rte_flow_error *error)
-{
-	struct iavf_flow_engine *engine = NULL;
-	struct iavf_flow_parser_node *parser_node;
-	void *temp;
-	void *meta = NULL;
-
-	RTE_TAILQ_FOREACH_SAFE(parser_node, parser_list, node, temp) {
-		meta = NULL;
-		if (parser_node->parser->parse_pattern_action(ad,
-				parser_node->parser->array,
-				parser_node->parser->array_len,
-				pattern, actions, attr, &meta, error) < 0)
-			continue;
-
-		engine = parser_node->parser->engine;
-
-		RTE_ASSERT(engine->create != NULL);
-		if (engine->create(ad, flow, meta, error) == 0) {
-			if (flow->rule != meta)
-				rte_free(meta);
-			return engine;
-		}
-
-		if (flow->rule != NULL && flow->rule != meta)
-			rte_free(flow->rule);
-		rte_free(meta);
-		flow->rule = NULL;
-		meta = NULL;
-	}
-	return NULL;
-}
-
-static struct iavf_flow_engine *
-iavf_parse_engine_validate(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct iavf_parser_list *parser_list,
-		const struct rte_flow_attr *attr,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		struct rte_flow_error *error)
-{
-	struct iavf_flow_engine *engine = NULL;
-	struct iavf_flow_parser_node *parser_node;
-	void *temp;
-	void *meta = NULL;
-	int ret = 0;
-
-	RTE_TAILQ_FOREACH_SAFE(parser_node, parser_list, node, temp) {
-		meta = NULL;
-		if (parser_node->parser->parse_pattern_action(ad,
-				parser_node->parser->array,
-				parser_node->parser->array_len,
-				pattern, actions, attr, &meta, error) < 0)
-			continue;
-
-		engine = parser_node->parser->engine;
-		if (engine->validation != NULL)
-			ret = engine->validation(ad, flow, meta, error);
-		rte_free(meta);
-		meta = NULL;
-		if (ret != 0) {
-			rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_HANDLE,
-				NULL, "Validation failed");
-			return NULL;
-		}
-		return engine;
-	}
-	return NULL;
-}
-
-
-static int
-iavf_flow_process_filter(struct rte_eth_dev *dev,
-		struct rte_flow *flow,
-		const struct rte_flow_attr *attr,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		struct iavf_flow_engine **engine,
-		parse_engine_t iavf_parse_engine,
-		struct rte_flow_error *error)
-{
-	struct iavf_adapter *ad =
-		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	*engine = iavf_parse_engine(ad, flow, &vf->dist_parser_list,
-				    attr, pattern, actions, error);
-	if (*engine)
-		return 0;
-
-	rte_flow_error_set(error, EINVAL,
-			   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-			   "Failed to create parser engine.");
-	return -rte_errno;
-}
-
 static int
 iavf_flow_validate(struct rte_eth_dev *dev,
 		const struct rte_flow_attr *attr,
@@ -2182,16 +61,8 @@ iavf_flow_validate(struct rte_eth_dev *dev,
 		struct rte_flow_error *error)
 {
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(dev->data->dev_private);
-	struct iavf_flow_engine *engine;
-	int ret;
 
-	/* try the new engines first */
-	ret = ci_flow_validate(&vf->flow_engine_conf, attr, pattern, actions, error);
-	if (ret == 0)
-		return ret;
-
-	return iavf_flow_process_filter(dev, NULL, attr, pattern, actions,
-			&engine, iavf_parse_engine_validate, error);
+	return ci_flow_validate(&vf->flow_engine_conf, attr, pattern, actions, error);
 }
 
 static struct rte_flow *
@@ -2204,56 +75,8 @@ iavf_flow_create(struct rte_eth_dev *dev,
 	struct iavf_adapter *ad =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct iavf_flow_engine *engine = NULL;
-	struct rte_flow *flow = NULL;
-	int ret;
 
-	/* try the new engines first */
-	flow = ci_flow_create(&vf->flow_engine_conf, attr, pattern, actions, error);
-	if (flow != NULL)
-		return flow;
-
-	flow = rte_zmalloc("iavf_flow", sizeof(struct rte_flow), 0);
-	if (!flow) {
-		rte_flow_error_set(error, ENOMEM,
-				   RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-				   "Failed to allocate memory");
-		return flow;
-	}
-
-	ret = iavf_flow_process_filter(dev, flow, attr, pattern, actions,
-			&engine, iavf_parse_engine_create, error);
-	if (ret < 0) {
-		PMD_DRV_LOG(ERR, "Failed to create flow");
-		iavf_flow_free(flow);
-		flow = NULL;
-		goto free_flow;
-	}
-
-	flow->engine = engine;
-	rte_spinlock_lock(&vf->flow_ops_lock);
-	TAILQ_INSERT_TAIL(&vf->flow_list, flow, node);
-	rte_spinlock_unlock(&vf->flow_ops_lock);
-	PMD_DRV_LOG(INFO, "Succeeded to create (%d) flow", engine->type);
-
-free_flow:
-	return flow;
-}
-
-static bool
-iavf_flow_is_valid(struct rte_flow *flow)
-{
-	struct iavf_flow_engine *engine;
-	void *temp;
-
-	if (flow != NULL && flow->engine != NULL) {
-		RTE_TAILQ_FOREACH_SAFE(engine, &engine_list, node, temp) {
-			if (engine == flow->engine)
-				return true;
-		}
-	}
-
-	return false;
+	return ci_flow_create(&vf->flow_engine_conf, attr, pattern, actions, error);
 }
 
 static int
@@ -2264,60 +87,19 @@ iavf_flow_destroy(struct rte_eth_dev *dev,
 	struct iavf_adapter *ad =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	int ret = 0;
 
-	/* try new engines first */
-	ret = ci_flow_destroy(&vf->flow_engine_conf, flow, error);
-	if (ret == 0)
-		return ret;
-
-	if (!iavf_flow_is_valid(flow)) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_HANDLE,
-				   NULL, "Invalid flow destroy");
-		return -rte_errno;
-	}
-
-	rte_spinlock_lock(&vf->flow_ops_lock);
-	ret = flow->engine->destroy(ad, flow, error);
-
-	if (!ret) {
-		TAILQ_REMOVE(&vf->flow_list, flow, node);
-		iavf_flow_free(flow);
-	} else {
-		PMD_DRV_LOG(ERR, "Failed to destroy flow");
-	}
-
-	rte_spinlock_unlock(&vf->flow_ops_lock);
-
-	return ret;
+	return ci_flow_destroy(&vf->flow_engine_conf, flow, error);
 }
 
-int
+static int
 iavf_flow_flush(struct rte_eth_dev *dev,
 		struct rte_flow_error *error)
 {
 	struct iavf_adapter *ad =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct rte_flow *p_flow;
-	void *temp;
-	int ret = 0;
 
-	/* flush new engines first */
-	ret = ci_flow_flush(&vf->flow_engine_conf, error);
-	if (ret != 0)
-		return ret;
-
-	RTE_TAILQ_FOREACH_SAFE(p_flow, &vf->flow_list, node, temp) {
-		ret = iavf_flow_destroy(dev, p_flow, error);
-		if (ret) {
-			PMD_DRV_LOG(ERR, "Failed to flush flows");
-			return -EINVAL;
-		}
-	}
-
-	return ret;
+	return ci_flow_flush(&vf->flow_engine_conf, error);
 }
 
 static int
@@ -2327,64 +109,10 @@ iavf_flow_query(struct rte_eth_dev *dev,
 		void *data,
 		struct rte_flow_error *error)
 {
-	struct ci_flow_actions parsed_actions = {0};
-	struct ci_flow_actions_check_param param = {
-		.allowed_types = (enum rte_flow_action_type[]) {
-			RTE_FLOW_ACTION_TYPE_COUNT,
-			RTE_FLOW_ACTION_TYPE_END
-		},
-		.max_actions = 1
-	};
 	struct iavf_adapter *ad =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
-	struct rte_flow_query_count *count = data;
-	int ret;
 
-	/* try new engines first */
-	ret = ci_flow_query(&ad->vf.flow_engine_conf, flow, actions, data, error);
-	if (ret == 0)
-		return ret;
-
-	if (!iavf_flow_is_valid(flow) || !flow->engine->query_count) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_HANDLE,
-				   NULL, "Invalid flow query");
-		return -rte_errno;
-	}
-
-	ret = ci_flow_check_actions(actions, &param, &parsed_actions, error);
-	if (ret < 0)
-		return ret;
-
-	return flow->engine->query_count(ad, flow, count, error);
-}
-
-#define IAVF_FLOW_DUMP_CHUNK_BYTES 32
-
-static void
-iavf_flow_dump_blob(FILE *file, const char *engine,
-		    const void *data, size_t data_len)
-{
-	const uint8_t *raw = (const uint8_t *)data;
-	const size_t nchunks =
-		(data_len + IAVF_FLOW_DUMP_CHUNK_BYTES - 1) /
-		IAVF_FLOW_DUMP_CHUNK_BYTES;
-	char title[64];
-	size_t ci;
-
-	fprintf(file, "FLOW DUMP: driver=iavf engine=%s\n", engine);
-	fprintf(file, "FLOW DUMP: DATA size=%zu chunks=%zu chunk_bytes=%d\n",
-		data_len, nchunks, IAVF_FLOW_DUMP_CHUNK_BYTES);
-
-	for (ci = 0; ci < nchunks; ci++) {
-		const size_t off = ci * IAVF_FLOW_DUMP_CHUNK_BYTES;
-		const size_t clen =
-			RTE_MIN((size_t)IAVF_FLOW_DUMP_CHUNK_BYTES,
-				data_len - off);
-		snprintf(title, sizeof(title), "FLOW DUMP: chunk %03zu/%03zu",
-			 ci + 1, nchunks);
-		rte_memdump(file, title, raw + off, clen);
-	}
+	return ci_flow_query(&ad->vf.flow_engine_conf, flow, actions, data, error);
 }
 
 static int
@@ -2396,59 +124,6 @@ iavf_flow_dev_dump(struct rte_eth_dev *dev,
 	struct iavf_adapter *ad =
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct rte_flow *f;
-	bool found = false;
-	int ret;
 
-	/* try the new flow engine first */
-	ret = ci_flow_dump(&vf->flow_engine_conf, flow, file, error);
-
-	/*
-	 * There are multiple possible situations here:
-	 *
-	 * - User requested to dump all flows
-	 * - User requested to dump a specific flow
-	 *
-	 * For the first case, we keep going because legacy engines might still
-	 * have flows we want to dump.
-	 *
-	 * For the second case, we only keep going if the flow we were asked to
-	 * dump was not found in the new engines.
-	 */
-	if (flow != NULL && ret == 0)
-		return 0;
-
-	rte_spinlock_lock(&vf->flow_ops_lock);
-	TAILQ_FOREACH(f, &vf->flow_list, node) {
-		size_t rule_size = 0;
-		const void *rule_data = NULL;
-
-		if (flow != NULL && f != flow)
-			continue;
-
-		if (!iavf_flow_is_valid(f)) {
-			PMD_DRV_LOG(DEBUG, "Invalid flow");
-			continue;
-		}
-
-		found = true;
-
-		if (f->rule != NULL) {
-			rule_size = f->engine->rule_size;
-			rule_data = f->rule;
-		}
-
-		iavf_flow_dump_blob(file,
-			f->engine->name != NULL ?
-				f->engine->name : "unknown",
-			rule_data, rule_size);
-	}
-	rte_spinlock_unlock(&vf->flow_ops_lock);
-
-	if (flow != NULL && !found)
-		return rte_flow_error_set(error, ENOENT,
-			RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
-			"Flow not found");
-
-	return 0;
+	return ci_flow_dump(&vf->flow_engine_conf, flow, file, error);
 }
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index 89ee538e24..26aa8c0426 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -191,357 +191,14 @@ extern const struct ci_flow_engine iavf_crypto_sp_engine;
 extern const struct ci_flow_engine iavf_fsub_engine;
 extern const struct ci_flow_engine iavf_hash_engine;
 extern const struct ci_flow_engine iavf_hash_raw_engine;
+extern const struct ci_flow_engine iavf_fdir_engine;
 
-/* raw pattern */
-extern enum rte_flow_item_type iavf_pattern_raw[];
-
-/* empty pattern */
-extern enum rte_flow_item_type iavf_pattern_empty[];
-
-/* L2 */
-extern enum rte_flow_item_type iavf_pattern_ethertype[];
-extern enum rte_flow_item_type iavf_pattern_ethertype_vlan[];
-extern enum rte_flow_item_type iavf_pattern_ethertype_qinq[];
-
-/* ARP */
-extern enum rte_flow_item_type iavf_pattern_eth_arp[];
-
-/* non-tunnel IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_icmp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv4_icmp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv4_icmp[];
-
-/* non-tunnel IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_frag_ext[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_frag_ext[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_frag_ext[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_sctp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_icmp6[];
-extern enum rte_flow_item_type iavf_pattern_eth_vlan_ipv6_icmp6[];
-extern enum rte_flow_item_type iavf_pattern_eth_qinq_ipv6_icmp6[];
-
-/* IPv4 GTPC */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpc[];
-
-/* IPv4 GTPU (EH) */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh[];
-
-/* IPv6 GTPC */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpc[];
-
-/* IPv6 GTPU (EH) */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh[];
-
-/* IPv4 GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv4_icmp[];
-
-/* IPv4 GRE IPv4 UDP GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv4_tcp[];
-
-/* IPv4 GRE IPv4 UDP GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_ipv6_tcp[];
-
-/* IPv4 GRE IPv6 UDP GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv4_tcp[];
-
-/* IPv4 GRE IPv6 UDP GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_ipv6_tcp[];
-
-/* IPv6 GRE IPv4 UDP GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv4_tcp[];
-
-/* IPv6 GRE IPv4 UDP GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_ipv6_tcp[];
-
-/* IPv6 GRE IPv6 UDP GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv4_tcp[];
-
-/* IPv6 GRE IPv6 UDP GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_ipv6_tcp[];
-
-/* IPv4 GRE IPv4 UDP GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv4_tcp[];
-
-/* IPv4 GRE IPv4 UDP GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_gtpu_eh_ipv6_tcp[];
-
-/* IPv4 GRE IPv6 UDP GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv4_tcp[];
-
-/* IPv4 GRE IPv6 UDP GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_gtpu_eh_ipv6_tcp[];
-
-/* IPv6 GRE IPv4 UDP GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv4_tcp[];
-
-/* IPv6 GRE IPv4 UDP GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_gtpu_eh_ipv6_tcp[];
-
-/* IPv6 GRE IPv6 UDP GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv4_tcp[];
-
-/* IPv6 GRE IPv6 UDP GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_gtpu_eh_ipv6_tcp[];
-
-/* IPv4 GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_ipv6_icmp[];
-
-/* IPv6 GTPU IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv4_icmp[];
-
-/* IPv6 GTPU IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_ipv6_icmp[];
-
-/* IPv4 GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv4_icmp[];
-
-/* IPv4 GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gtpu_eh_ipv6_icmp[];
-
-/* IPv6 GTPU EH IPv4 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv4_icmp[];
-
-/* IPv6 GTPU EH IPv6 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gtpu_eh_ipv6_icmp[];
-
-/* ESP */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_esp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_esp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_esp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_esp[];
-
-/* AH */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_ah[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_ah[];
-
-/* L2TPV3 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_l2tpv3[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_l2tpv3[];
-
-/* PFCP */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_pfcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_pfcp[];
-
-/* ECPRI */
-extern enum rte_flow_item_type iavf_pattern_eth_ecpri[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_ecpri[];
-
-/* GRE */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_gre_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_gre_ipv6_udp[];
-
-/* L2TPv2 */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp[];
-
-/* PPPoL2TPv2oUDP */
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv4_udp_l2tpv2_ppp_ipv6_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv4_tcp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_udp[];
-extern enum rte_flow_item_type iavf_pattern_eth_ipv6_udp_l2tpv2_ppp_ipv6_tcp[];
-
-
+extern const struct ci_flow_engine_list iavf_flow_engine_list;
 extern const struct rte_flow_ops iavf_flow_ops;
 
-/* pattern structure */
-struct iavf_pattern_match_item {
-	enum rte_flow_item_type *pattern_list;
-	/* pattern_list must end with RTE_FLOW_ITEM_TYPE_END */
-	uint64_t input_set_mask;
-	void *meta;
-};
-
-typedef int (*engine_init_t)(struct iavf_adapter *ad);
-typedef void (*engine_uninit_t)(struct iavf_adapter *ad);
-typedef int (*engine_validation_t)(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		void *meta,
-		struct rte_flow_error *error);
-typedef int (*engine_create_t)(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		void *meta,
-		struct rte_flow_error *error);
-typedef int (*engine_destroy_t)(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct rte_flow_error *error);
-typedef int (*engine_query_t)(struct iavf_adapter *ad,
-		struct rte_flow *flow,
-		struct rte_flow_query_count *count,
-		struct rte_flow_error *error);
-typedef int (*parse_pattern_action_t)(struct iavf_adapter *ad,
-		struct iavf_pattern_match_item *array,
-		uint32_t array_len,
-		const struct rte_flow_item pattern[],
-		const struct rte_flow_action actions[],
-		const struct rte_flow_attr *attr,
-		void **meta,
-		struct rte_flow_error *error);
-
-/* engine types. */
-enum iavf_flow_engine_type {
-	IAVF_FLOW_ENGINE_NONE = 0,
-	IAVF_FLOW_ENGINE_FDIR,
-	IAVF_FLOW_ENGINE_MAX,
-};
-
-/* Struct to store engine created. */
-struct iavf_flow_engine {
-	TAILQ_ENTRY(iavf_flow_engine) node;
-	engine_init_t init;
-	engine_uninit_t uninit;
-	engine_validation_t validation;
-	engine_create_t create;
-	engine_destroy_t destroy;
-	engine_query_t query_count;
-	const char *name;
-	enum iavf_flow_engine_type type;
-	size_t rule_size;
-};
-
-TAILQ_HEAD(iavf_engine_list, iavf_flow_engine);
-
 /* Struct to store flow created. */
 struct rte_flow {
 	struct ci_flow base;
-	TAILQ_ENTRY(rte_flow) node;
-	struct iavf_flow_engine *engine;
-	void *rule;
 };
 
-struct iavf_flow_parser {
-	struct iavf_flow_engine *engine;
-	struct iavf_pattern_match_item *array;
-	uint32_t array_len;
-	parse_pattern_action_t parse_pattern_action;
-};
-
-/* Struct to store parser created. */
-struct iavf_flow_parser_node {
-	TAILQ_ENTRY(iavf_flow_parser_node) node;
-	struct iavf_flow_parser *parser;
-};
-
-void iavf_register_flow_engine(struct iavf_flow_engine *engine);
-int iavf_flow_init(struct iavf_adapter *ad);
-void iavf_flow_uninit(struct iavf_adapter *ad);
-int iavf_flow_flush(struct rte_eth_dev *dev,
-		struct rte_flow_error *error);
-int iavf_register_parser(struct iavf_flow_parser *parser,
-			 struct iavf_adapter *ad);
-void iavf_unregister_parser(struct iavf_flow_parser *parser,
-			    struct iavf_adapter *ad);
-struct iavf_pattern_match_item *
-iavf_search_pattern_match_item(const struct rte_flow_item pattern[],
-		struct iavf_pattern_match_item *array,
-		uint32_t array_len,
-		struct rte_flow_error *error);
 #endif
diff --git a/drivers/net/intel/iavf/iavf_hash.c b/drivers/net/intel/iavf/iavf_hash.c
index 4417e7e656..24e4687247 100644
--- a/drivers/net/intel/iavf/iavf_hash.c
+++ b/drivers/net/intel/iavf/iavf_hash.c
@@ -162,20 +162,3 @@ iavf_rss_hash_set(struct iavf_adapter *ad, uint64_t rss_hf, bool add)
 	vf->rss_hf = rss_hf & IAVF_RSS_HF_ALL;
 	return 0;
 }
-
-void
-iavf_hash_uninit(struct iavf_adapter *ad)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
-	struct rte_eth_rss_conf *rss_conf;
-
-	if (!vf->vf_res)
-		return;
-
-	if (!(vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_ADV_RSS_PF))
-		return;
-
-	rss_conf = &ad->dev_data->dev_conf.rx_adv_conf.rss_conf;
-	if (iavf_rss_hash_set(ad, rss_conf->rss_hf, false))
-		PMD_DRV_LOG(ERR, "fail to delete default RSS");
-}
diff --git a/drivers/net/intel/iavf/iavf_rxtx.c b/drivers/net/intel/iavf/iavf_rxtx.c
index 8c84991b86..c924ada247 100644
--- a/drivers/net/intel/iavf/iavf_rxtx.c
+++ b/drivers/net/intel/iavf/iavf_rxtx.c
@@ -649,6 +649,7 @@ iavf_dev_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_idx,
 	rxq->rx_hdr_len = 0;
 	rxq->iavf_vsi = vsi;
 	rxq->offloads = offloads;
+	rxq->fdir_enabled = ad->fdir_mark_use_count != 0;
 
 	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_KEEP_CRC)
 		rxq->crc_len = RTE_ETHER_CRC_LEN;
diff --git a/drivers/net/intel/iavf/iavf_rxtx.h b/drivers/net/intel/iavf/iavf_rxtx.h
index 812d7e23ee..0f122021f7 100644
--- a/drivers/net/intel/iavf/iavf_rxtx.h
+++ b/drivers/net/intel/iavf/iavf_rxtx.h
@@ -634,33 +634,22 @@ void iavf_dump_tx_descriptor(const struct ci_tx_queue *txq,
 		tx_desc->cmd_type_offset_bsz);
 }
 
-#define FDIR_PROC_ENABLE_PER_QUEUE(ad, on) do { \
-	int i; \
-	for (i = 0; i < (ad)->dev_data->nb_rx_queues; i++) { \
-		struct ci_rx_queue *rxq = (ad)->dev_data->rx_queues[i]; \
-		if (!rxq) \
-			continue; \
-		rxq->fdir_enabled = on; \
-	} \
-	PMD_DRV_LOG(DEBUG, "FDIR processing on RX set to %d", on); \
-} while (0)
-
-/* Enable/disable flow director Rx processing in data path. */
+/* Match flow director RX processing to whether any mark filter is registered. */
 static inline
-void iavf_fdir_rx_proc_enable(struct iavf_adapter *ad, bool on)
+void iavf_fdir_rx_proc_sync(struct rte_eth_dev_data *data)
 {
-	if (on) {
-		/* enable flow director processing */
-		FDIR_PROC_ENABLE_PER_QUEUE(ad, on);
-		ad->fdir_ref_cnt++;
-	} else {
-		if (ad->fdir_ref_cnt >= 1) {
-			ad->fdir_ref_cnt--;
+	struct iavf_adapter *ad = IAVF_DEV_PRIVATE_TO_ADAPTER(data->dev_private);
+	bool on = ad->fdir_mark_use_count != 0;
+	uint16_t i;
 
-			if (ad->fdir_ref_cnt == 0)
-				FDIR_PROC_ENABLE_PER_QUEUE(ad, on);
-		}
+	for (i = 0; i < data->nb_rx_queues; i++) {
+		struct ci_rx_queue *rxq = data->rx_queues[i];
+
+		if (rxq == NULL)
+			continue;
+		rxq->fdir_enabled = on;
 	}
+	PMD_DRV_LOG(DEBUG, "FDIR processing on RX set to %d", on);
 }
 
 static inline
diff --git a/drivers/net/intel/iavf/iavf_vchnl.c b/drivers/net/intel/iavf/iavf_vchnl.c
index b37c813a6b..eebae31b03 100644
--- a/drivers/net/intel/iavf/iavf_vchnl.c
+++ b/drivers/net/intel/iavf/iavf_vchnl.c
@@ -2032,50 +2032,6 @@ iavf_fdir_del(struct iavf_adapter *adapter,
 	return 0;
 };
 
-int
-iavf_fdir_check(struct iavf_adapter *adapter,
-		struct iavf_fdir_conf *filter)
-{
-	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
-	struct virtchnl_fdir_add *fdir_ret;
-	uint8_t msg_buf[IAVF_AQ_BUF_SZ] = {0};
-	struct iavf_cmd_info args;
-	int err;
-
-	filter->add_fltr.vsi_id = vf->vsi_res->vsi_id;
-	filter->add_fltr.validate_only = 1;
-
-	args.ops = VIRTCHNL_OP_ADD_FDIR_FILTER;
-	args.in_args = (uint8_t *)(&filter->add_fltr);
-	args.in_args_size = sizeof(*(&filter->add_fltr));
-	args.out_buffer = msg_buf;
-	args.out_size = IAVF_AQ_BUF_SZ;
-
-	err = iavf_execute_vf_cmd_safe(adapter, &args);
-	if (err) {
-		PMD_DRV_LOG(ERR, "fail to check flow director rule");
-		return err;
-	}
-
-	fdir_ret = (struct virtchnl_fdir_add *)args.out_buffer;
-
-	if (fdir_ret->status == VIRTCHNL_FDIR_SUCCESS) {
-		PMD_DRV_LOG(INFO,
-			"Succeed in checking rule request by PF");
-	} else if (fdir_ret->status == VIRTCHNL_FDIR_FAILURE_RULE_INVALID) {
-		PMD_DRV_LOG(ERR,
-			"Failed to check rule request due to parameters validation"
-			" or HW doesn't support");
-		err = -1;
-	} else {
-		PMD_DRV_LOG(ERR,
-			"Failed to check rule request due to other reasons");
-		err =  -1;
-	}
-
-	return err;
-}
-
 int
 iavf_flow_sub(struct iavf_adapter *adapter, struct iavf_fsub_conf *filter)
 {
diff --git a/drivers/net/intel/iavf/meson.build b/drivers/net/intel/iavf/meson.build
index 964c7a2033..07d8cd9b0b 100644
--- a/drivers/net/intel/iavf/meson.build
+++ b/drivers/net/intel/iavf/meson.build
@@ -16,8 +16,8 @@ sources = files(
         'iavf_rxtx.c',
         'iavf_vchnl.c',
         'iavf_generic_flow.c',
-        'iavf_fdir.c',
         'iavf_flow_security.c',
+        'iavf_flow_fdir.c',
         'iavf_flow_fsub.c',
         'iavf_flow_hash.c',
         'iavf_hash.c',
-- 
2.52.0


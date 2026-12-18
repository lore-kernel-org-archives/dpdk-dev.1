Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AD1606A332
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJrYXI7Y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D5364063D;
	Fri, 18 Dec 2026 14:56:21 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 25610402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602180; x=1829138180;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=XbBAjodlid0Q7dJR1jmAJLIKgM7MP1oRwFaq5YjLB/w=;
 b=lJrYXI7YBDbxNdPacco6jd7JAqL3lqW6WP8vA38LtOWrYk04JfhSpGgS
 amlBGYFlRpAF9WeLsGW28EeRczzSYdb3Bya4ajDbHNS171GSlgzNuyqKu
 f0eTgBLWCWC1pB1wjvNwDQ7I75EUOUTFRGFMO1udQFRMTlzE/n2MqJaGF
 9zbZ9wy7bTByFBD3v+xEyC/cC19KjIUFm0Is8qg/sdlySXab3gLq6bHRz
 ri+gY7yZ2zS1koNQUZ7cYRWM6fi1fdTJhTmnGE3fY9hf1VrL+9/8KYLvr
 ntfZYIM+5hsDIjoQNFvADXP/Kbt9z0J/gx1QDXfhjlJsLK63+AmniIS9k A==;
X-CSE-ConnectionGUID: +Mb1cAhOT+2PvaUvJzeYWg==
X-CSE-MsgGUID: EJk1xmkqSLiQckboohPI4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521216"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521216"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:08 -0800
X-CSE-ConnectionGUID: 3dGs2Yy0Qum4Z3OPKnTTIQ==
X-CSE-MsgGUID: oOFa9/q8QNehLoW7tFxyYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926578"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:07 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 1/9] net/iavf: add support for common flow parsing
Date: Fri, 18 Dec 2026 13:55:54 +0000
Message-ID: <9368f38e2b7bea9a3bf2b0e4bfcaf398b35fba7f.1797602094.git.anatoly.burakov@intel.com>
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

Set up the common flow engines alongside the legacy parsers so each
flow type can migrate independently. Try the common engines first and
leave unmigrated rules to the legacy parsers.

The common engine configuration follows the device lifetime rather
than the start/stop cycle. IAVF keeps flow rules across stop and start,
so there is nothing to replay when the device starts.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf.h              |  3 ++
 drivers/net/intel/iavf/iavf_generic_flow.c | 58 +++++++++++++++++++++-
 drivers/net/intel/iavf/iavf_generic_flow.h |  3 ++
 3 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 0c98ae28e1..a88d7d9871 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -18,6 +18,8 @@
 #include "iavf_log.h"
 #include "rte_pmd_iavf.h"
 
+#include "../common/flow_engine.h"
+
 #define IAVF_AQ_LEN               32
 #define IAVF_AQ_BUF_SZ            4096
 #define IAVF_RESET_WAIT_CNT       2000
@@ -276,6 +278,7 @@ struct iavf_info {
 	uint16_t msix_base; /* msix vector base from */
 	uint16_t max_rss_qregion; /* max RSS queue region supported by PF */
 	struct iavf_qv_map *qv_map; /* queue vector mapping */
+	struct ci_flow_engine_conf flow_engine_conf;
 	struct iavf_flow_list flow_list;
 	rte_spinlock_t flow_ops_lock;
 	rte_spinlock_t aq_lock;
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index a5f19ccda3..1681b0ece2 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -19,6 +19,9 @@
 #include "iavf.h"
 #include "iavf_generic_flow.h"
 #include "../common/flow_check.h"
+#include "../common/flow_engine.h"
+
+const struct ci_flow_engine_list iavf_flow_engine_list = {0};
 
 static struct iavf_engine_list engine_list =
 		TAILQ_HEAD_INITIALIZER(engine_list);
@@ -1818,6 +1821,10 @@ iavf_flow_init(struct iavf_adapter *ad)
 	void *temp;
 	struct iavf_flow_engine *engine;
 
+	if (ci_flow_engine_conf_init(&vf->flow_engine_conf, &iavf_flow_engine_list,
+			ad->dev_data) != 0)
+		return -ENOTSUP;
+
 	TAILQ_INIT(&vf->flow_list);
 	TAILQ_INIT(&vf->rss_parser_list);
 	TAILQ_INIT(&vf->dist_parser_list);
@@ -1855,6 +1862,9 @@ iavf_flow_uninit(struct iavf_adapter *ad)
 	struct iavf_flow_parser_node *p_parser;
 	void *temp;
 
+	ci_flow_engine_conf_clear(&vf->flow_engine_conf);
+	ci_flow_engine_conf_reset(&vf->flow_engine_conf);
+
 	RTE_TAILQ_FOREACH_SAFE(engine, &engine_list, node, temp) {
 		if (engine->uninit)
 			engine->uninit(ad);
@@ -2212,7 +2222,14 @@ iavf_flow_validate(struct rte_eth_dev *dev,
 		const struct rte_flow_action actions[],
 		struct rte_flow_error *error)
 {
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(dev->data->dev_private);
 	struct iavf_flow_engine *engine;
+	int ret;
+
+	/* try the new engines first */
+	ret = ci_flow_validate(&vf->flow_engine_conf, attr, pattern, actions, error);
+	if (ret == 0)
+		return ret;
 
 	return iavf_flow_process_filter(dev, NULL, attr, pattern, actions,
 			&engine, iavf_parse_engine_validate, error);
@@ -2232,6 +2249,11 @@ iavf_flow_create(struct rte_eth_dev *dev,
 	struct rte_flow *flow = NULL;
 	int ret;
 
+	/* try the new engines first */
+	flow = ci_flow_create(&vf->flow_engine_conf, attr, pattern, actions, error);
+	if (flow != NULL)
+		return flow;
+
 	flow = rte_zmalloc("iavf_flow", sizeof(struct rte_flow), 0);
 	if (!flow) {
 		rte_flow_error_set(error, ENOMEM,
@@ -2285,7 +2307,12 @@ iavf_flow_destroy(struct rte_eth_dev *dev,
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 	int ret = 0;
 
-	if (!iavf_flow_is_valid(flow) || flow->engine->destroy == NULL) {
+	/* try new engines first */
+	ret = ci_flow_destroy(&vf->flow_engine_conf, flow, error);
+	if (ret == 0)
+		return ret;
+
+	if (!iavf_flow_is_valid(flow)) {
 		rte_flow_error_set(error, EINVAL,
 				   RTE_FLOW_ERROR_TYPE_HANDLE,
 				   NULL, "Invalid flow destroy");
@@ -2318,6 +2345,11 @@ iavf_flow_flush(struct rte_eth_dev *dev,
 	void *temp;
 	int ret = 0;
 
+	/* flush new engines first */
+	ret = ci_flow_flush(&vf->flow_engine_conf, error);
+	if (ret != 0)
+		return ret;
+
 	RTE_TAILQ_FOREACH_SAFE(p_flow, &vf->flow_list, node, temp) {
 		ret = iavf_flow_destroy(dev, p_flow, error);
 		if (ret) {
@@ -2349,6 +2381,11 @@ iavf_flow_query(struct rte_eth_dev *dev,
 	struct rte_flow_query_count *count = data;
 	int ret;
 
+	/* try new engines first */
+	ret = ci_flow_query(&ad->vf.flow_engine_conf, flow, actions, data, error);
+	if (ret == 0)
+		return ret;
+
 	if (!iavf_flow_is_valid(flow) || !flow->engine->query_count) {
 		rte_flow_error_set(error, EINVAL,
 				   RTE_FLOW_ERROR_TYPE_HANDLE,
@@ -2402,6 +2439,25 @@ iavf_flow_dev_dump(struct rte_eth_dev *dev,
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 	struct rte_flow *f;
 	bool found = false;
+	int ret;
+
+	/* try the new flow engine first */
+	ret = ci_flow_dump(&vf->flow_engine_conf, flow, file, error);
+
+	/*
+	 * There are multiple possible situations here:
+	 *
+	 * - User requested to dump all flows
+	 * - User requested to dump a specific flow
+	 *
+	 * For the first case, we keep going because legacy engines might still
+	 * have flows we want to dump.
+	 *
+	 * For the second case, we only keep going if the flow we were asked to
+	 * dump was not found in the new engines.
+	 */
+	if (flow != NULL && ret == 0)
+		return 0;
 
 	rte_spinlock_lock(&vf->flow_ops_lock);
 	TAILQ_FOREACH(f, &vf->flow_list, node) {
diff --git a/drivers/net/intel/iavf/iavf_generic_flow.h b/drivers/net/intel/iavf/iavf_generic_flow.h
index 75bb92900b..5be775fb1d 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.h
+++ b/drivers/net/intel/iavf/iavf_generic_flow.h
@@ -7,6 +7,8 @@
 
 #include <rte_flow_driver.h>
 
+#include "../common/flow_engine.h"
+
 /* protocol */
 
 #define IAVF_PROT_MAC_INNER         (1ULL << 1)
@@ -503,6 +505,7 @@ TAILQ_HEAD(iavf_engine_list, iavf_flow_engine);
 
 /* Struct to store flow created. */
 struct rte_flow {
+	struct ci_flow base;
 	TAILQ_ENTRY(rte_flow) node;
 	struct iavf_flow_engine *engine;
 	void *rule;
-- 
2.52.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00DD606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=JkdO8NCo
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B87742D83;
	Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id CE33640E32
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id AB4B260000B2;
 Thu, 10 Dec 2026 13:29:53 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLNLBzK-CrPc; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 8C43360000B0;
 Thu, 10 Dec 2026 13:29:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 8C43360000B0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905789;
 bh=rucMcfI2Yma/QFI7nTzvektnJTl70Ghlm9dStOC2KQc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=JkdO8NCo04iCSPGoC/Zv43pNtygmvTH8AkgAmsJx4rvlgSo9QDODT2sKwo1SqU03m
 wm87jkGPxYSkfR/OHwn+kOM9cti2E19si7jFYch6ziYKqzVDiUcyV2ZVybl+tpMzJa
 vCYseRuW9g9wd6xN9/R2HcDUraKfKLWITYSOEosglTJyOLiMgIgcQN01PmRTBwHVdF
 U4WYHAPysvsgu1L9DQpIGl5l2YlJcjP/dAQ69CucDx42YzVcojc2a+JW72IdtlfQHn
 gEt96PDih5ueNw/+FzvBoEfXwlMti/rid73342dcoE89IzM1b/SPSX52CvAAD459r5
 cvDaL2ual9UjQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 18D2018000B6;
 Thu, 10 Dec 2026 20:29:49 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 10/60] drivers: centralize DPAA2 devargs and ordering
Date: Thu, 10 Dec 2026 17:58:51 +0530
Message-ID: <20261210122942.1609436-11-prashant.gupta_3@nxp.com>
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

Introduce a common DPAAX devargs helper supporting flag updates and
per-option callbacks. Define the DPAA2 arguments in a single X-macro
list used to generate both the parsing table and the registered
parameter string, replacing repeated per-key parsing.

Initialize defaults and parse device arguments once during primary
device initialization. Secondary processes reuse the shared settings
and install their local device operations and burst callbacks without
reparsing arguments. Remove the per-option informational messages.

Add drv_strict_order to select strict ordering for ordered event
queues, with loose ordering remaining the default. Move evaluation of
DPAA2_STRICT_ORDERING_ENABLE from event queue attachment to primary
device initialization, and configure each attached queue from the
stored ordering setting.

Add drv_rx_print_parser_result to control parser dumps per port,
replacing the global parser-print variable with a per-device flag.
Preserve the existing dump locations, output mechanism and error-queue
dump behavior.

Retain DPAA2_DATA_STASHING_OFF, DPAA2_PRINT_RX_PARSER_RESULT and
DPAA2_STRICT_ORDERING_ENABLE as legacy overrides applied after devargs
parsing. Their presence takes precedence over the corresponding
devarg, including an explicit zero.

Keep the existing drv_err_queue device argument and correct the
documentation to use the same name, preserving command-line
compatibility.

For flag options, parsed nonzero values set the flag and zero clears
it, replacing the previous literal "1"-only enable check. Repeated
occurrences of a recognized key are processed in argument order.
Invalid integer values are warned about and ignored without changing
the current setting.

Document the strict-ordering and parser-dump device arguments.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst              |  31 ++++-
 doc/guides/rel_notes/release_27_03.rst |  10 ++
 drivers/common/dpaax/dpaax_devarg.h    | 131 +++++++++++++++++
 drivers/net/dpaa2/dpaa2_ethdev.c       | 186 ++++++++-----------------
 drivers/net/dpaa2/dpaa2_ethdev.h       |   7 +-
 drivers/net/dpaa2/dpaa2_rxtx.c         |   2 +-
 6 files changed, 235 insertions(+), 132 deletions(-)
 create mode 100644 drivers/common/dpaax/dpaax_devarg.h

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index b1fbe54064..3526f01e68 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -513,6 +513,14 @@ FSLMC device arguments support both object-level and type-level matching:
 When both are present, the complete object-level argument set takes precedence;
 it is not merged with the type-level argument set.
 
+The device arguments below use zero to disable an option and a nonzero value
+to enable it.
+Invalid values produce a warning and leave the current setting unchanged.
+If the entire devargs list cannot be parsed, a warning is logged and none
+of its options are applied; existing settings, including defaults, are retained.
+Repeated options are applied in command-line order,
+so the last valid value takes precedence.
+
 * Use dev arg option ``drv_loopback=1`` to loopback packets at
   driver level. Any packet received will be reflected back by the
   driver on same port. e.g. ``fslmc:dpni.1,drv_loopback=1``
@@ -529,11 +537,30 @@ it is not merged with the type-level argument set.
   to start dropping the error packets in hardware (parse errors).
   e.g. ``fslmc:dpni.1,drv_rx_parse_drop=1``
 
-* Use dev arg option  ``drv_error_queue=1`` to enable Packets in Error queue.
+* Use dev arg option ``drv_rx_print_parser_result=1`` to print hardware parser
+  annotations for received packets on this port.
+  Disabled by default; this is a debug option that reduces Rx performance.
+  The legacy ``DPAA2_PRINT_RX_PARSER_RESULT`` environment variable remains supported.
+  e.g. ``fslmc:dpni.1,drv_rx_print_parser_result=1``
+
+* Use dev arg option  ``drv_err_queue=1`` to enable Packets in Error queue.
   DPAA2 hardware drops the error packet in hardware. This option enables the
   hardware to not drop the error packet and let the driver dump the error
   packets, so that user can check what is wrong with those packets.
-  e.g. ``fslmc:dpni.1,drv_error_queue=1``
+  e.g. ``fslmc:dpni.1,drv_err_queue=1``
+
+  Error-queue parser dumps remain enabled independently of
+  ``drv_rx_print_parser_result``.
+
+* Use dev arg option ``drv_strict_order=1`` to enable strict ordering.
+  By default, loose ordering is set for ordered schedule type event.
+  e.g. ``fslmc:dpni.1,drv_strict_order=1``
+
+The presence of the legacy environment variables ``DPAA2_DATA_STASHING_OFF``,
+``DPAA2_PRINT_RX_PARSER_RESULT`` and ``DPAA2_STRICT_ORDERING_ENABLE``
+overrides the corresponding device
+arguments, including an explicit zero.
+Builds with IEEE1588 support force Tx confirmation on even with ``drv_tx_conf=0``.
 
 Enabling logs
 -------------
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index c6198d4498..a2aeb10a7a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -66,6 +66,16 @@ New Features
   Added per-Rx-traffic-class mempool selection. Queues in the same traffic
   class must share a mempool; hardware pool configuration is applied at port start.
 
+  Added the per-port ``drv_rx_print_parser_result`` device argument.
+  The legacy ``DPAA2_PRINT_RX_PARSER_RESULT`` environment variable remains
+  supported and, when present, overrides an explicit zero device argument.
+
+  Added ``drv_strict_order`` to select strict ordering for ordered event queues.
+
+  Updated integer switches: zero disables an option and nonzero enables it.
+  Repeated options use the last valid value; invalid values are warned about
+  and ignored without changing the setting.
+
   Removed runtime soft-parser image loading and support for the
   ``DPAA2_ENABLE_SOFT_PARSER`` environment variable.
   A compatible image must be installed by boot firmware instead.
diff --git a/drivers/common/dpaax/dpaax_devarg.h b/drivers/common/dpaax/dpaax_devarg.h
new file mode 100644
index 0000000000..c97437bbfb
--- /dev/null
+++ b/drivers/common/dpaax/dpaax_devarg.h
@@ -0,0 +1,131 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 NXP
+ */
+
+#ifndef _DPAAX_DEVARG_H_
+#define _DPAAX_DEVARG_H_
+#include <errno.h>
+#include <limits.h>
+#include <stdarg.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_devargs.h>
+#include <rte_kvargs.h>
+#include <rte_log.h>
+
+#include <dev_driver.h>
+
+static inline __rte_format_printf(3, 4) void
+dpaax_devargs_dump(uint32_t level, int logtype, const char *fmt, ...)
+{
+	va_list ap;
+
+	va_start(ap, fmt);
+	rte_vlog(level, logtype, fmt, ap);
+	va_end(ap);
+}
+
+struct dpaax_devargs {
+	const char *arg_key;
+	void (*handle)(void *vdev, const char *key, int val);
+	uint32_t flag_bit;
+};
+
+/* Shared expansions for a driver's devargs X-macro list.
+ *
+ * A driver declares its argument list once as a list-macro that takes the
+ * per-entry operator as a parameter, for example:
+ *
+ *   #define MY_DEVARGS(ENTRY) \
+ *     ENTRY("drv_foo", foo_handler, 0) \
+ *     ENTRY("drv_bar", NULL, MY_BAR_FLAG)
+ *
+ * The same list then generates both the parse table and the registered
+ * valid-args string by passing the matching operator below:
+ *
+ *   static const struct dpaax_devargs s_my_devargs[] = {
+ *     MY_DEVARGS(DPAAX_DEVARG_TABLE_ENTRY)
+ *   };
+ *   RTE_PMD_REGISTER_PARAM_STRING(name, MY_DEVARGS(DPAAX_DEVARG_STRING_ENTRY));
+ *
+ * This keeps each key spelled exactly once.
+ */
+#define DPAAX_DEVARG_TABLE_ENTRY(key, handle, flag) {key, handle, flag},
+#define DPAAX_DEVARG_STRING_ENTRY(key, handle, flag) key "=<int> "
+
+static inline void
+dpaax_get_devargs_impl(const struct dpaax_devargs *dev_args,
+	uint32_t arg_num, struct rte_device *rdev, void *dev,
+	uint32_t *flags, int logtype)
+{
+	struct rte_kvargs *kvlist;
+	struct rte_kvargs_pair *pair;
+	uint32_t arg_idx, kv_idx;
+	uint32_t flag_bit;
+	char *end = NULL;
+	long parsed;
+	int val;
+
+	if (!rdev->devargs || !rdev->devargs->args || !*rdev->devargs->args)
+		return;
+
+	kvlist = rte_kvargs_parse(rdev->devargs->args, NULL);
+	if (!kvlist) {
+		dpaax_devargs_dump(RTE_LOG_WARNING, logtype,
+			"Device %s: failed to parse devargs; ignoring all options "
+			"and leaving current settings unchanged\n", rdev->name);
+		return;
+	}
+
+	for (kv_idx = 0; kv_idx < kvlist->count; kv_idx++) {
+		pair = &kvlist->pairs[kv_idx];
+		for (arg_idx = 0; arg_idx < arg_num; arg_idx++) {
+			if (strcmp(pair->key, dev_args[arg_idx].arg_key))
+				continue;
+
+			if (!pair->value) {
+				dpaax_devargs_dump(RTE_LOG_WARNING, logtype,
+					"Argument(%s)'s val is not set\n", pair->key);
+				continue;
+			}
+			errno = 0;
+			parsed = strtol(pair->value, &end, 0);
+			if (errno || end == pair->value || *end != '\0' ||
+					parsed < INT_MIN || parsed > INT_MAX) {
+				dpaax_devargs_dump(RTE_LOG_WARNING, logtype,
+					"Invalid integer value '%s' for argument %s\n",
+					pair->value, pair->key);
+				continue;
+			}
+			val = (int)parsed;
+
+			if ((!dev_args[arg_idx].flag_bit || !flags) &&
+			    !dev_args[arg_idx].handle) {
+				dpaax_devargs_dump(RTE_LOG_WARNING, logtype,
+					"No action for argument(%s)\n", pair->key);
+				continue;
+			}
+
+			if (flags) {
+				flag_bit = dev_args[arg_idx].flag_bit;
+				if (val)
+					*flags |= flag_bit;
+				else
+					*flags &= ~flag_bit;
+			}
+
+			if (dev_args[arg_idx].handle)
+				dev_args[arg_idx].handle(dev, pair->key, val);
+		}
+	}
+
+	rte_kvargs_free(kvlist);
+}
+
+#define dpaax_get_devargs(dev_args, dev, flags, logtype) \
+	dpaax_get_devargs_impl((dev_args), RTE_DIM(dev_args), \
+		(dev)->device, (dev), (flags), (logtype))
+#endif /* _DPAAX_DEVARG_H_ */
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 737d1185c4..1801381000 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -31,17 +31,38 @@
 #include <mc/fsl_dpcon.h>
 #include "dpaa2_ethdev.h"
 #include <fsl_qbman_debug.h>
+#include <dpaax_devarg.h>
+
+static void
+dpaa2_dev_args_set_strict_order(void *vdev, const char *key, int val)
+{
+	struct rte_eth_dev *dev = vdev;
+	struct dpaa2_dev_priv *priv = dev->data->dev_private;
+
+	RTE_SET_USED(key);
+
+	priv->en_loose_ordered = !val;
+}
+
+/* Generate the parse table and registered keys from the same list. */
+#define DPAA2_DEVARGS(ENTRY) \
+	ENTRY("drv_loopback", NULL, DPAA2_RX_LOOPBACK_MODE) \
+	ENTRY("drv_no_prefetch", NULL, DPAA2_NO_PREFETCH_RX) \
+	ENTRY("drv_tx_conf", NULL, DPAA2_TX_CONF_ENABLE) \
+	ENTRY("drv_rx_parse_drop", NULL, DPAA2_PARSE_ERR_DROP) \
+	ENTRY("drv_rx_print_parser_result", NULL, DPAA2_RX_PRINT_PSR_RESULT_FLAG) \
+	ENTRY("drv_err_queue", NULL, DPAA2_RX_ERROR_QUEUE_FLAG) \
+	ENTRY("drv_no_taildrop", NULL, DPAA2_RX_TAILDROP_OFF) \
+	ENTRY("drv_no_data_stashing", NULL, DPAA2_RX_DATA_STASHING_OFF_FLAG) \
+	ENTRY("drv_strict_order", dpaa2_dev_args_set_strict_order, 0)
 
-#define DRIVER_LOOPBACK_MODE "drv_loopback"
-#define DRIVER_NO_PREFETCH_MODE "drv_no_prefetch"
-#define DRIVER_TX_CONF "drv_tx_conf"
-#define DRIVER_RX_PARSE_ERR_DROP "drv_rx_parse_drop"
-#define DRIVER_ERROR_QUEUE  "drv_err_queue"
-#define DRIVER_NO_TAILDROP  "drv_no_taildrop"
-#define DRIVER_NO_DATA_STASHING "drv_no_data_stashing"
 #define CHECK_INTERVAL         100  /* 100ms */
 #define MAX_REPEAT_TIME        90   /* 9s (90 * 100ms) in total */
 
+static const struct dpaax_devargs s_dpaa2_devargs[] = {
+	DPAA2_DEVARGS(DPAAX_DEVARG_TABLE_ENTRY)
+};
+
 /* Supported Rx offloads */
 static uint64_t dev_rx_offloads_sup =
 		RTE_ETH_RX_OFFLOAD_CHECKSUM |
@@ -76,8 +97,6 @@ bool dpaa2_enable_ts[RTE_MAX_ETHPORTS];
 uint64_t dpaa2_timestamp_rx_dynflag;
 int dpaa2_timestamp_dynfield_offset = -1;
 
-bool dpaa2_print_parser_result;
-
 /* Rx descriptor limit when DPNI loads PFDRs in PEB */
 #define MAX_NB_RX_DESC_IN_PEB	11264
 static int total_nb_rx_desc;
@@ -2952,13 +2971,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 		/* ORL resource exhaustion advance NESN disabled */
 		ocfg.oeane = 0;
 		/* Loose ordering enabled */
-		ocfg.oloe = 1;
-		eth_priv->en_loose_ordered = 1;
-		/* Strict ordering enabled if explicitly set */
-		if (getenv("DPAA2_STRICT_ORDERING_ENABLE")) {
-			ocfg.oloe = 0;
-			eth_priv->en_loose_ordered = 0;
-		}
+		ocfg.oloe = eth_priv->en_loose_ordered ? 1 : 0;
 
 		ret = dpni_set_opr(dpni, CMD_PRI_LOW, eth_priv->token,
 				   dpaa2_ethq->tc_index, flow_id,
@@ -3473,47 +3486,30 @@ populate_mac_addr(struct fsl_mc_io *dpni_dev,
 	return ret;
 }
 
-static int
-check_devargs_handler(__rte_unused const char *key, const char *value,
-		      __rte_unused void *opaque)
+static void __rte_noinline
+dpaa2_dev_args_init(struct rte_eth_dev *eth_dev)
 {
-	if (strcmp(value, "1"))
-		return -1;
-
-	return 0;
-}
-
-static int
-dpaa2_get_devargs(struct rte_devargs *devargs, const char *key)
-{
-	struct rte_kvargs *kvlist;
-
-	if (!devargs)
-		return 0;
-
-	kvlist = rte_kvargs_parse(devargs->args, NULL);
-	if (!kvlist)
-		return 0;
-
-	if (!rte_kvargs_count(kvlist, key)) {
-		rte_kvargs_free(kvlist);
-		return 0;
-	}
-
-	if (rte_kvargs_process(kvlist, key,
-			       check_devargs_handler, NULL) < 0) {
-		rte_kvargs_free(kvlist);
-		return 0;
-	}
-	rte_kvargs_free(kvlist);
+	struct dpaa2_dev_priv *priv = eth_dev->data->dev_private;
 
-	return 1;
+	priv->flags = 0;
+	priv->en_loose_ordered = 1;
+	dpaax_get_devargs(s_dpaa2_devargs, eth_dev, &priv->flags, dpaa2_logtype_pmd);
+	/** Preserve support for the legacy environment variables.
+	 * The equivalent devargs control already exists, but existing
+	 * deployments may still rely on the environment variable.
+	 * Keep honoring it to avoid silently changing user-visible behavior.
+	 */
+	if (getenv("DPAA2_DATA_STASHING_OFF"))
+		priv->flags |= DPAA2_RX_DATA_STASHING_OFF_FLAG;
+	if (getenv("DPAA2_PRINT_RX_PARSER_RESULT"))
+		priv->flags |= DPAA2_RX_PRINT_PSR_RESULT_FLAG;
+	if (getenv("DPAA2_STRICT_ORDERING_ENABLE"))
+		priv->en_loose_ordered = 0;
 }
 
 static int
 dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 {
-	struct rte_device *dev = eth_dev->device;
 	struct rte_dpaa2_device *dpaa2_dev;
 	struct fsl_mc_io *dpni_dev;
 	struct dpni_attr attr;
@@ -3537,42 +3533,23 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	dpni_dev->regs = dpaa2_get_mcp_ptr(MC_PORTAL_INDEX);
 	eth_dev->process_private = dpni_dev;
 
-	/* RX no prefetch mode? */
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_NO_PREFETCH_MODE)) {
-		priv->flags |= DPAA2_NO_PREFETCH_RX;
-		DPAA2_PMD_INFO("No RX prefetch mode");
-	}
-
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_LOOPBACK_MODE)) {
-		priv->flags |= DPAA2_RX_LOOPBACK_MODE;
-		DPAA2_PMD_INFO("Rx loopback mode");
-	}
-
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_NO_TAILDROP)) {
-		priv->flags |= DPAA2_RX_TAILDROP_OFF;
-		DPAA2_PMD_INFO("Rx taildrop disabled");
-	}
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
+		dpaa2_dev_args_init(eth_dev);
 
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_NO_DATA_STASHING) ||
-	    getenv("DPAA2_DATA_STASHING_OFF")) {
-		priv->flags |= DPAA2_RX_DATA_STASHING_OFF_FLAG;
-		DPAA2_PMD_INFO("Data stashing disabled");
-	}
+	eth_dev->dev_ops = &dpaa2_ethdev_ops;
+	eth_dev->rx_queue_count = dpaa2_dev_rx_queue_count;
+	if (priv->flags & DPAA2_RX_LOOPBACK_MODE)
+		eth_dev->rx_pkt_burst = dpaa2_dev_loopback_rx;
+	else if (priv->flags & DPAA2_NO_PREFETCH_RX)
+		eth_dev->rx_pkt_burst = dpaa2_dev_rx;
+	else
+		eth_dev->rx_pkt_burst = dpaa2_dev_prefetch_rx;
+	eth_dev->tx_pkt_burst = dpaa2_dev_tx;
 
 	/* For secondary processes, the primary has done all the work */
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
-		/* In case of secondary, only burst and ops API need to be
-		 * plugged.
+		/* In case of secondary, everything is done here.
 		 */
-		eth_dev->dev_ops = &dpaa2_ethdev_ops;
-		eth_dev->rx_queue_count = dpaa2_dev_rx_queue_count;
-		if (priv->flags & DPAA2_RX_LOOPBACK_MODE)
-			eth_dev->rx_pkt_burst = dpaa2_dev_loopback_rx;
-		else if (priv->flags & DPAA2_NO_PREFETCH_RX)
-			eth_dev->rx_pkt_burst = dpaa2_dev_rx;
-		else
-			eth_dev->rx_pkt_burst = dpaa2_dev_prefetch_rx;
-		eth_dev->tx_pkt_burst = dpaa2_dev_tx;
 		return 0;
 	}
 
@@ -3649,31 +3626,10 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	priv->options = attr.options;
 	priv->max_mac_filters = attr.mac_filter_entries;
 	priv->max_vlan_filters = attr.vlan_filter_entries;
-	priv->flags = 0;
 #if defined(RTE_LIBRTE_IEEE1588)
 	DPAA2_PMD_INFO("DPDK IEEE1588 is enabled");
 	priv->flags |= DPAA2_TX_CONF_ENABLE;
 #endif
-	/* Used with ``fslmc:dpni.1,drv_tx_conf=1`` */
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_TX_CONF)) {
-		priv->flags |= DPAA2_TX_CONF_ENABLE;
-		DPAA2_PMD_INFO("TX_CONF Enabled");
-	}
-
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_ERROR_QUEUE)) {
-		priv->flags |= DPAA2_RX_ERROR_QUEUE_FLAG;
-		DPAA2_PMD_INFO("Enable error queue");
-	}
-
-	/* Packets with parse error to be dropped in hw */
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_RX_PARSE_ERR_DROP)) {
-		priv->flags |= DPAA2_PARSE_ERR_DROP;
-		DPAA2_PMD_INFO("Drop parse error packets in hw");
-	}
-
-	if (getenv("DPAA2_PRINT_RX_PARSER_RESULT"))
-		dpaa2_print_parser_result = 1;
-
 	/* Allocate memory for hardware structure for queues */
 	ret = dpaa2_alloc_rx_tx_queues(eth_dev);
 	if (ret) {
@@ -3751,20 +3707,6 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 		goto init_err;
 	}
 
-	eth_dev->dev_ops = &dpaa2_ethdev_ops;
-	eth_dev->rx_queue_count = dpaa2_dev_rx_queue_count;
-
-	if (dpaa2_get_devargs(dev->devargs, DRIVER_LOOPBACK_MODE)) {
-		eth_dev->rx_pkt_burst = dpaa2_dev_loopback_rx;
-		DPAA2_PMD_INFO("Loopback mode");
-	} else if (dpaa2_get_devargs(dev->devargs, DRIVER_NO_PREFETCH_MODE)) {
-		eth_dev->rx_pkt_burst = dpaa2_dev_rx;
-		DPAA2_PMD_INFO("No Prefetch mode");
-	} else {
-		eth_dev->rx_pkt_burst = dpaa2_dev_prefetch_rx;
-	}
-	eth_dev->tx_pkt_burst = dpaa2_dev_tx;
-
 	/* Init fields w.r.t. classification */
 	memset(&priv->extract.qos_key_extract, 0,
 		sizeof(struct dpaa2_key_extract));
@@ -3789,8 +3731,7 @@ dpaa2_dev_init(struct rte_eth_dev *eth_dev)
 	}
 
 	ret = dpni_set_max_frame_length(dpni_dev, CMD_PRI_LOW, priv->token,
-					RTE_ETHER_MAX_LEN - RTE_ETHER_CRC_LEN
-					+ VLAN_TAG_SIZE);
+		RTE_ETHER_MAX_LEN - RTE_ETHER_CRC_LEN + VLAN_TAG_SIZE);
 	if (ret) {
 		DPAA2_PMD_ERR("Unable to set mtu. check config");
 		goto init_err;
@@ -3994,11 +3935,6 @@ static struct rte_dpaa2_driver rte_dpaa2_pmd = {
 
 RTE_PMD_REGISTER_DPAA2(NET_DPAA2_PMD_DRIVER_NAME, rte_dpaa2_pmd);
 RTE_PMD_REGISTER_PARAM_STRING(NET_DPAA2_PMD_DRIVER_NAME,
-		DRIVER_LOOPBACK_MODE "=<int> "
-		DRIVER_NO_PREFETCH_MODE "=<int>"
-		DRIVER_TX_CONF "=<int>"
-		DRIVER_RX_PARSE_ERR_DROP "=<int>"
-		DRIVER_ERROR_QUEUE "=<int>"
-		DRIVER_NO_TAILDROP "=<int>"
-		DRIVER_NO_DATA_STASHING "=<int>");
+		DPAA2_DEVARGS(DPAAX_DEVARG_STRING_ENTRY)
+);
 RTE_LOG_REGISTER_DEFAULT(dpaa2_logtype_pmd, NOTICE);
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.h b/drivers/net/dpaa2/dpaa2_ethdev.h
index 775a61c1c5..e5ba583a91 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.h
+++ b/drivers/net/dpaa2/dpaa2_ethdev.h
@@ -106,6 +106,7 @@
 #define DPAA2_RX_DATA_STASHING_OFF_FLAG		RTE_BIT32(10)
 
 #define DPAA2_RX_ERROR_QUEUE_FLAG	RTE_BIT32(11)
+#define DPAA2_RX_PRINT_PSR_RESULT_FLAG RTE_BIT32(12)
 
 /* DPDMUX index for DPMAC */
 #define DPAA2_DPDMUX_DPMAC_IDX 0
@@ -198,8 +199,6 @@ extern const struct rte_flow_ops dpaa2_flow_ops;
 
 extern const struct rte_tm_ops dpaa2_tm_ops;
 
-extern bool dpaa2_print_parser_result;
-
 #define DPAA2_FAPR_SIZE \
 	(sizeof(struct dpaa2_annot_hdr) - \
 	offsetof(struct dpaa2_annot_hdr, word3))
@@ -502,7 +501,7 @@ dpaa2_dev_rx_print_parser_result(const struct dpaa2_dev_priv *priv,
 	size_t fd_addr;
 	void *hw_annot_addr;
 
-	if (likely(!dpaa2_print_parser_result))
+	if (likely(!(priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG)))
 		return;
 
 	if (priv->svr_family == SVR_LX2160A)
@@ -519,7 +518,7 @@ dpaa2_dev_rx_print_mbuf_result(const struct dpaa2_dev_priv *priv,
 {
 	uint32_t i;
 
-	if (likely(!dpaa2_print_parser_result))
+	if (likely(!(priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG)))
 		return;
 
 	if (!(m->ol_flags & RTE_MBUF_F_RX_FDIR) &&
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 93a829e33a..46b598e154 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -784,7 +784,7 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 		fas = hw_annot_addr;
 		fas_status = fas->status;
 
-		if (dpaa2_print_parser_result)
+		if (priv->flags & DPAA2_RX_PRINT_PSR_RESULT_FLAG)
 			dpaa2_dev_rx_print_parser_result(priv, fd);
 		else
 			dpaa2_print_parse_result(hw_annot_addr, priv->sp_protocol);
-- 
2.43.0


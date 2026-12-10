Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17EF606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=l0Ekk+Sd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 03DD3427E5;
	Thu, 10 Dec 2026 13:30:12 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 66091427C6
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:00 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 429FC6000498;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xZR6dpN4wvSE; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 5CBA16000491;
 Thu, 10 Dec 2026 13:29:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 5CBA16000491
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905797;
 bh=taygyGgSyZd9OtVcBZ0CiRlTggd+pVMT5jI+gkZlKQo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=l0Ekk+Sd3z1JJDU8+V7NC8a516yGQdP08AYq/guWVHnQSy3LxROWZP1ADyUcjL6zu
 sCK7x+B97ZbPA41mpX/b1fwCUDOLRCrC/djWUdcwAaNBP1EzY5hSZ7ppA4889rLwgV
 7WON9HpNycR7K6y90O6Pws2diNK+qKo5jZnfFO71uwI3h3Ut72Qyt/ZeTrLJIFWt+K
 Rw1dkUha7cGiUuII3/dFLGgzUO/b3MyeHpImRZwX6E8JE4Ro6UINnvrHEGRYp0kGMQ
 2/T8g65CN/5MB8vPioMdttKJwrG2n/Gzg7zEuuvVAJ6ET8eHeFYwyz4mAxFzVjSuNa
 2DLkk5DNg385Q==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D356E180022C;
 Thu, 10 Dec 2026 20:29:56 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 25/60] drivers: batch DQRR consumption with per-DPIO control
Date: Thu, 10 Dec 2026 17:59:06 +0530
Message-ID: <20261210122942.1609436-26-prashant.gupta_3@nxp.com>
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

Accumulate consumed DQRR indices and acknowledge them with a vector-mode
DCAP write when half the ring is pending. Share the accumulator between
pointer-based and index-based consumption, and allow a NULL result to
flush pending acknowledgments without writing DCAP when none remain.

Flush pending acknowledgments before event dequeue waits and returns,
before clearing NAPI portal interrupt status, and before releasing a
DPIO portal.

Add the per-DPIO drv_dqrr_vec argument using the shared DPAAX devarg
parser. Enable batching by default and retain immediate single-index
acknowledgments when disabled. Register and document the argument.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst                     | 16 ++++++
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      | 26 ++++++++-
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  1 +
 .../bus/fslmc/qbman/include/fsl_qbman_base.h  |  4 ++
 .../fslmc/qbman/include/fsl_qbman_portal.h    |  8 ++-
 drivers/bus/fslmc/qbman/qbman_portal.c        | 56 ++++++++++++++++---
 drivers/bus/fslmc/qbman/qbman_portal.h        |  7 ++-
 drivers/event/dpaa2/dpaa2_eventdev.c          |  6 +-
 drivers/net/dpaa2/dpaa2_ethdev.c              |  1 +
 9 files changed, 112 insertions(+), 13 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index bbcc5a3442..0d48929f57 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -530,6 +530,22 @@ FSLMC device arguments support both object-level and type-level matching:
 When both are present, the complete object-level argument set takes precedence;
 it is not merged with the type-level argument set.
 
+DPIO consume mode
+~~~~~~~~~~~~~~~~~
+
+``drv_dqrr_vec`` is a per-DPIO switch: ``1`` (default) or any nonzero integer
+batches DQRR consumption acknowledgments; ``0`` acknowledges entries immediately.
+For example, ``fslmc:dpio.1,drv_dqrr_vec=0``.
+
+Invalid values are warned about and ignored; the last valid repeated value wins.
+If the argument list cannot be parsed, a warning is logged and defaults are retained.
+
+The setting is fixed at DPIO creation and shared by all consumers of the portal.
+Configure all relevant DPIOs to disable batching throughout the application.
+
+DPNI device arguments
+~~~~~~~~~~~~~~~~~~~~~
+
 The device arguments below use zero to disable an option and a nonzero value
 to enable it.
 Invalid values produce a warning and leave the current setting unchanged.
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 32652c0639..83552f8d86 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -32,7 +32,7 @@
 #include <rte_memcpy.h>
 #include <rte_string_fns.h>
 #include <rte_cycles.h>
-#include <rte_kvargs.h>
+#include <dpaax_devarg.h>
 #include <dev_driver.h>
 
 #include <fslmc_logs.h>
@@ -302,6 +302,7 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id, bool ethrx
 static void dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev)
 {
 	if (dpio_dev) {
+		qbman_swp_dqrr_consume(dpio_dev->sw_portal, NULL);
 		/* rx-queue interrupts (net PMD) can arm a portal without the
 		 * event driver; tear it down unconditionally. Safe when never
 		 * armed: intr_deinit returns early if intr is not enabled.
@@ -439,6 +440,22 @@ dpaa2_close_dpio_device(int object_id)
 	}
 }
 
+static void
+dpaa2_dpio_set_dqrr_vec(void *vdev, const char *key, int val)
+{
+	struct dpaa2_dpio_dev *dpio_dev = vdev;
+
+	RTE_SET_USED(key);
+	dpio_dev->dqrr_vec_enable = !!val;
+}
+
+#define DPAA2_DPIO_DEVARGS(ENTRY) \
+	ENTRY("drv_dqrr_vec", dpaa2_dpio_set_dqrr_vec, 0)
+
+static const struct dpaax_devargs s_dpio_devargs[] = {
+	DPAA2_DPIO_DEVARGS(DPAAX_DEVARG_TABLE_ENTRY)
+};
+
 static int
 dpaa2_create_dpio_device(int vdev_fd,
 	struct vfio_device_info *obj_info,
@@ -463,6 +480,9 @@ dpaa2_create_dpio_device(int vdev_fd,
 		DPAA2_BUS_ERR("Memory allocation failed for DPIO Device");
 		return -1;
 	}
+	dpio_dev->dqrr_vec_enable = true;
+	dpaax_get_devargs_impl(s_dpio_devargs, RTE_DIM(s_dpio_devargs),
+		&obj->device, dpio_dev, NULL, dpaa2_logtype_bus);
 
 	dpio_dev->dpio = NULL;
 	dpio_dev->hw_id = object_id;
@@ -551,6 +571,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 	p_des.soc_family = soc_family;
 	p_des.eqcr_mode = qman_eqcr_vb_ring;
 	p_des.cena_access_mode = qman_cena_fastest_access;
+	p_des.dqrr_vec_enable = dpio_dev->dqrr_vec_enable;
 
 	dpio_dev->sw_portal = qbman_swp_init(&p_des);
 	if (dpio_dev->sw_portal == NULL) {
@@ -715,3 +736,6 @@ static struct rte_dpaa2_object rte_dpaa2_dpio_obj = {
 };
 
 RTE_PMD_REGISTER_DPAA2_OBJECT(dpio, rte_dpaa2_dpio_obj);
+RTE_PMD_REGISTER_PARAM_STRING(dpio,
+	DPAA2_DPIO_DEVARGS(DPAAX_DEVARG_STRING_ENTRY)
+);
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index b58b926442..e154f6b10f 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -140,6 +140,7 @@ struct dpaa2_dpio_dev {
 	int32_t hw_id; /**< An unique ID of this DPIO device instance */
 	uint8_t intr_enabled; /**< DQRI portal interrupt already set up */
 	uint16_t ethrx_intr_refcnt; /**< rx queues currently armed on this portal */
+	bool dqrr_vec_enable;
 	struct dpaa2_portal_dqrr dpaa2_held_bufs;
 };
 
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
index 194c87c706..dee5b0a17b 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_base.h
@@ -7,6 +7,8 @@
 #ifndef _FSL_QBMAN_BASE_H
 #define _FSL_QBMAN_BASE_H
 
+#include <stdbool.h>
+
 /**
  * DOC: QBMan basic structures
  *
@@ -55,6 +57,7 @@ enum qbman_cena_access_mode {
  * valid bit array mode are supported.
  * @cena_access_mode: Mode used to access the CENA region, direct
  *                    or memory backed.
+ * @dqrr_vec_enable: Enable batched DQRR consumption when supported.
  *
  * Descriptor for a QBMan software portal, expressed in terms that make sense to
  * the user context. Ie. on MC, this information is likely to be true-physical,
@@ -73,6 +76,7 @@ struct qbman_swp_desc {
 	uint32_t soc_family;
 	enum qbman_eqcr_mode eqcr_mode;
 	enum qbman_cena_access_mode cena_access_mode;
+	bool dqrr_vec_enable;
 };
 
 /* Driver object for managing a QBMan portal */
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
index 5414637fff..29fa5616cb 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
@@ -449,7 +449,10 @@ void qbman_swp_prefetch_dqrr_next(struct qbman_swp *s);
  * qbman_swp_dqrr_consume() -  Consume DQRR entries previously returned from
  * qbman_swp_dqrr_next().
  * @s: the software portal object.
- * @dq: the DQRR entry to be consumed.
+ * @dq: the DQRR entry to be consumed, NULL to flush accumulated entries.
+ *
+ * Entries are consumed in batches. A caller that stops polling the portal
+ * must pass a NULL dq to release entries already processed.
  */
 __rte_internal
 void qbman_swp_dqrr_consume(struct qbman_swp *s, const struct qbman_result *dq);
@@ -458,6 +461,9 @@ void qbman_swp_dqrr_consume(struct qbman_swp *s, const struct qbman_result *dq);
  * qbman_swp_dqrr_idx_consume() -  Given the DQRR index consume the DQRR entry
  * @s: the software portal object.
  * @dqrr_index: the DQRR index entry to be consumed.
+ *
+ * Entries are consumed in batches. Use qbman_swp_dqrr_consume(s, NULL) to
+ * flush accumulated indices before stopping polling.
  */
 __rte_internal
 void qbman_swp_dqrr_idx_consume(struct qbman_swp *s, uint8_t dqrr_index);
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.c b/drivers/bus/fslmc/qbman/qbman_portal.c
index 686cc73910..871592fe5f 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.c
+++ b/drivers/bus/fslmc/qbman/qbman_portal.c
@@ -9,13 +9,20 @@
 #include "qbman_portal.h"
 
 #include <eal_export.h>
+#include <rte_bitops.h>
 
 /* QBMan portal management command codes */
 #define QBMAN_MC_ACQUIRE       0x30
 #define QBMAN_WQCHAN_CONFIGURE 0x46
 
 /* Reverse mapping of QBMAN_CENA_SWP_DQRR() */
-#define QBMAN_IDX_FROM_DQRR(p) (((unsigned long)p & 0x1ff) >> 6)
+#define QBMAN_DQRR_OFFSET_MASK 0x1ff
+#define QBMAN_DQRR_ENTRY_SHIFT 6
+#define QBMAN_IDX_FROM_DQRR(p) \
+	(((uintptr_t)(p) & QBMAN_DQRR_OFFSET_MASK) >> QBMAN_DQRR_ENTRY_SHIFT)
+
+#define DQRR_DCAP_CI_VEC_OFFSET 16
+#define DQRR_DCAP_CI_VEC_SELECT 0x100
 
 /* QBMan FQ management command codes */
 #define QBMAN_FQ_SCHEDULE	0x48
@@ -285,6 +292,10 @@ struct qbman_swp *qbman_swp_init(const struct qbman_swp_desc *d)
 		p->dqrr.reset_bug = 0;
 	}
 
+	/* Flush at half capacity to leave space for further dequeues. */
+	p->dqrr.ci_vec_en = d->dqrr_vec_enable;
+	p->dqrr.ci_flush_th = p->dqrr.dqrr_size / 2;
+
 	ret = qbman_swp_sys_init(&p->sys, d, p->dqrr.dqrr_size);
 	if (ret) {
 		free(p);
@@ -2226,21 +2237,48 @@ const struct qbman_result *qbman_swp_dqrr_next_mem_back(struct qbman_swp *s)
 	return p;
 }
 
-/* Consume DQRR entries previously returned from qbman_swp_dqrr_next(). */
+static __rte_always_inline void
+qbman_swp_dqrr_vec_flush(struct qbman_swp *s, uint8_t threshold)
+{
+	if (s->dqrr.ci_count < threshold)
+		return;
+
+	qbman_cinh_write(&s->sys, QBMAN_CINH_SWP_DCAP,
+		s->dqrr.ci_vector | DQRR_DCAP_CI_VEC_SELECT);
+	s->dqrr.ci_vector = 0;
+	s->dqrr.ci_count = 0;
+}
+
+static __rte_always_inline void
+qbman_swp_dqrr_vec_consume(struct qbman_swp *s, uint8_t idx)
+{
+	s->dqrr.ci_vector |= RTE_BIT32(idx + DQRR_DCAP_CI_VEC_OFFSET);
+	s->dqrr.ci_count++;
+	qbman_swp_dqrr_vec_flush(s, s->dqrr.ci_flush_th);
+}
+
+/** Consume a DQRR entry previously returned from qbman_swp_dqrr_next().
+ * A NULL result flushes pending consumption acknowledgments.
+ */
 RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_dqrr_consume)
-void qbman_swp_dqrr_consume(struct qbman_swp *s,
-			    const struct qbman_result *dq)
+void qbman_swp_dqrr_consume(struct qbman_swp *s, const struct qbman_result *dq)
 {
-	qbman_cinh_write(&s->sys,
-			QBMAN_CINH_SWP_DCAP, QBMAN_IDX_FROM_DQRR(dq));
+	if (unlikely(!dq))
+		qbman_swp_dqrr_vec_flush(s, 1);
+	else if (s->dqrr.ci_vec_en)
+		qbman_swp_dqrr_vec_consume(s, QBMAN_IDX_FROM_DQRR(dq));
+	else
+		qbman_cinh_write(&s->sys, QBMAN_CINH_SWP_DCAP, QBMAN_IDX_FROM_DQRR(dq));
 }
 
 /* Consume DQRR entries previously returned from qbman_swp_dqrr_next(). */
 RTE_EXPORT_INTERNAL_SYMBOL(qbman_swp_dqrr_idx_consume)
-void qbman_swp_dqrr_idx_consume(struct qbman_swp *s,
-			    uint8_t dqrr_index)
+void qbman_swp_dqrr_idx_consume(struct qbman_swp *s, uint8_t dqrr_index)
 {
-	qbman_cinh_write(&s->sys, QBMAN_CINH_SWP_DCAP, dqrr_index);
+	if (s->dqrr.ci_vec_en)
+		qbman_swp_dqrr_vec_consume(s, dqrr_index);
+	else
+		qbman_cinh_write(&s->sys, QBMAN_CINH_SWP_DCAP, dqrr_index);
 }
 
 /*********************************/
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.h b/drivers/bus/fslmc/qbman/qbman_portal.h
index 1cf7918309..2e25806c11 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/qbman_portal.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  * Copyright (C) 2014-2016 Freescale Semiconductor, Inc.
- * Copyright 2018-2020 NXP
+ * Copyright 2018-2020, 2026 NXP
  *
  */
 
@@ -93,6 +93,11 @@ struct qbman_swp {
 		uint32_t valid_bit;
 		uint8_t dqrr_size;
 		int reset_bug;
+		/* DQRR indices awaiting a vector-mode DCAP write. */
+		bool ci_vec_en;
+		uint8_t ci_count;
+		uint8_t ci_flush_th;
+		uint32_t ci_vector;
 	} dqrr;
 	struct {
 		uint32_t pi;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 40c8d6f568..c1cbbb0615 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -320,11 +320,12 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		dq = qbman_swp_dqrr_next(swp);
 		if (!dq) {
 			if (!num_pkts && timeout_ticks) {
+				qbman_swp_dqrr_consume(swp, NULL);
 				dpaa2_eventdev_dequeue_wait(timeout_ticks);
 				timeout_ticks = 0;
 				continue;
 			}
-			return num_pkts;
+			break;
 		}
 		qbman_swp_prefetch_dqrr_next(swp);
 
@@ -335,12 +336,15 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		} else {
 			qbman_swp_dqrr_consume(swp, dq);
 			DPAA2_EVENTDEV_ERR("Null Return VQ received");
+			qbman_swp_dqrr_consume(swp, NULL);
 			return 0;
 		}
 
 		num_pkts++;
 	} while (num_pkts < nb_events);
 
+	/* Flush pending consumes even when the burst limit ends polling. */
+	qbman_swp_dqrr_consume(swp, NULL);
 	return num_pkts;
 err:
 	for (n = 0; n < i; n++) {
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index 7084275ef6..a2262cd2f2 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3153,6 +3153,7 @@ dpaa2_napi_drain_portal(struct dpaa2_dpio_dev *dpio)
 
 	while ((dq = qbman_swp_dqrr_next(dpio->sw_portal)))
 		qbman_swp_dqrr_consume(dpio->sw_portal, dq);
+	qbman_swp_dqrr_consume(dpio->sw_portal, NULL);
 	qbman_swp_interrupt_clear_status(dpio->sw_portal, 0xffffffff);
 }
 
-- 
2.43.0


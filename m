Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B292B606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=X4bQugfi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F106842E7C;
	Thu, 10 Dec 2026 13:30:17 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 68DFB427DF
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:02 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 3D1836000482;
 Thu, 10 Dec 2026 13:30:02 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yldU-489b7Si; Thu, 10 Dec 2026 13:29:59 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id BCCEE60000B3;
 Thu, 10 Dec 2026 13:29:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com BCCEE60000B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905798;
 bh=lyGBoxhiPPpRVy8VyxvrYp1OuZL4gGFRD+yw0w4wyK0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=X4bQugfid0KqFClC7wh6kkcJKLEvW8UhczEeSMbBT0ZOy2XquJ6g0r+MS4ffYXjyD
 kcgxtvDPnEKLfYptMxbyDh0TnkfMaE77vtCMsDSnLnWJxyzeH9ggx5FRJcTgjC4Qv6
 fmacDQlJLu8eQQeAuHuyE0p7sWv+0a68L0hlNbisXs0inZ5L30eNjxukSLPkd7pKYX
 FDSkqOdd7R4mg3WXTsr+CXsjqsrOYBtI55Gl3sdCPpppVANOKEIcLDYQC/W6rORTow
 ftaO0WcF1iW+6El4B5sEXYsrUCVqjVP+TvxnniEsoyBafYCEz6NCRE0KVZHN3L8pNP
 CW+/d3/GCye7g==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 1941218000B6;
 Thu, 10 Dec 2026 20:29:58 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 29/60] bus/fslmc: add alloc/free DPIO API for non-affine
 portals
Date: Thu, 10 Dec 2026 17:59:10 +0530
Message-ID: <20261210122942.1609436-30-prashant.gupta_3@nxp.com>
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

Add rte_dpaa2_alloc_dpio_device() and rte_dpaa2_free_dpio_device()
for consumers that manage portals independently of CPU affinity.

Share portal reservation with the existing affine allocation paths.
Check setup failures and return reservations through the common
release helper when setup or TLS binding fails.

Configure non-LX2160A non-affine portals for cache-inhibited access.
Preserve the existing stashing and interrupt settings.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c | 93 +++++++++++++++++++-----
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h |  8 ++
 2 files changed, 82 insertions(+), 19 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index ba928b0913..52b9d1d20b 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -335,53 +335,68 @@ static void dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev)
 	}
 }
 
-static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(bool ethrx)
+static struct dpaa2_dpio_dev *
+dpaa2_reserve_qbman_swp(void)
 {
 	struct dpaa2_dpio_dev *dpio_dev = NULL;
-	int cpu_id;
-	int ret;
+	uint16_t expected;
 
 	/* Get DPIO dev handle from list using index */
 	TAILQ_FOREACH(dpio_dev, &dpio_dev_list, next) {
-		uint16_t expected = 0;
-
+		expected = 0;
 		if (rte_atomic_compare_exchange_strong_explicit(&dpio_dev->ref_count,
-				&expected, 1, rte_memory_order_acquire,
-				rte_memory_order_relaxed))
+			&expected, 1, rte_memory_order_acquire, rte_memory_order_relaxed))
 			break;
 	}
-	if (!dpio_dev) {
+	if (!dpio_dev)
 		DPAA2_BUS_ERR("No software portal resource left");
-		return NULL;
-	}
+	else
+		DPAA2_BUS_DEBUG("Reserved DPIO.%d", dpio_dev->index);
 
-	DPAA2_BUS_DEBUG("New Portal %p (%d) affined thread - %u",
-			dpio_dev, dpio_dev->index, rte_gettid());
+	return dpio_dev;
+}
+
+static struct dpaa2_dpio_dev *dpaa2_get_qbman_swp(bool ethrx)
+{
+	struct dpaa2_dpio_dev *dpio_dev;
+	int cpu_id;
+	int ret;
+
+	dpio_dev = dpaa2_reserve_qbman_swp();
+	if (!dpio_dev)
+		return NULL;
 
 	/* Set the Stashing Destination */
 	cpu_id = dpaa2_get_core_id();
 	if (cpu_id < 0) {
 		DPAA2_BUS_WARN("Thread not affined to a single core");
-		if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A)
-			qbman_swp_update(dpio_dev->sw_portal, 1);
+		if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A) {
+			ret = qbman_swp_update(dpio_dev->sw_portal, 1);
+			if (ret) {
+				DPAA2_BUS_ERR("DPIO.%d non-affine portal setup failed: %d",
+					dpio_dev->hw_id, ret);
+				goto release;
+			}
+		}
 	} else {
 		ret = dpaa2_configure_stashing(dpio_dev, cpu_id, ethrx);
 		if (ret) {
 			DPAA2_BUS_ERR("dpaa2_configure_stashing failed");
-			rte_atomic_store_explicit(&dpio_dev->ref_count, 0,
-						  rte_memory_order_release);
-			return NULL;
+			goto release;
 		}
 	}
 
 	ret = pthread_setspecific(dpaa2_portal_key, (void *)dpio_dev);
 	if (ret) {
 		DPAA2_BUS_ERR("pthread_setspecific failed with ret: %d", ret);
-		dpaa2_put_qbman_swp(dpio_dev);
-		return NULL;
+		goto release;
 	}
 
 	return dpio_dev;
+
+release:
+	dpaa2_put_qbman_swp(dpio_dev);
+	return NULL;
 }
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_affine_qbman_swp)
@@ -438,6 +453,46 @@ static void dpaa2_portal_finish(void *arg)
 	pthread_setspecific(dpaa2_portal_key, NULL);
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_alloc_dpio_device)
+struct dpaa2_dpio_dev *
+rte_dpaa2_alloc_dpio_device(void)
+{
+	struct dpaa2_dpio_dev *dpio_dev;
+	int ret;
+
+	dpio_dev = dpaa2_reserve_qbman_swp();
+	if (!dpio_dev)
+		return NULL;
+
+	if (qbman_swp_get_desc(dpio_dev->sw_portal)->soc_family != SVR_LX2160A) {
+		ret = qbman_swp_update(dpio_dev->sw_portal, 1);
+		if (ret) {
+			DPAA2_BUS_ERR("DPIO.%d non-affine portal setup failed: %d",
+				dpio_dev->hw_id, ret);
+			goto release;
+		}
+	}
+
+#ifdef RTE_EVENT_DPAA2
+	if (dpaa2_dpio_intr_init(dpio_dev, 1, 0, false)) {
+		DPAA2_BUS_ERR("Interrupt registration failed for dpio");
+		goto release;
+	}
+#endif
+
+	return dpio_dev;
+
+release:
+	dpaa2_put_qbman_swp(dpio_dev);
+	return NULL;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa2_free_dpio_device)
+void rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev)
+{
+	dpaa2_put_qbman_swp(dpio_dev);
+}
+
 static void
 dpaa2_close_dpio_device(int object_id)
 {
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 57b20fe53c..91a5e31ef4 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -91,4 +91,12 @@ __rte_internal
 uint32_t
 dpaa2_free_eq_descriptors(void);
 
+__rte_internal
+struct dpaa2_dpio_dev *
+rte_dpaa2_alloc_dpio_device(void);
+
+__rte_internal
+void
+rte_dpaa2_free_dpio_device(struct dpaa2_dpio_dev *dpio_dev);
+
 #endif /* _DPAA2_HW_DPIO_H_ */
-- 
2.43.0


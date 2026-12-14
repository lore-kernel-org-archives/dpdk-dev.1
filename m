Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8A3606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Ho0K0k3F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7E1CC4007F;
	Mon, 14 Dec 2026 11:12:56 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id EABDE40034;
 Mon, 14 Dec 2026 11:12:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id BD557600009F;
 Mon, 14 Dec 2026 11:12:52 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JTPVA5oXBNbE; Mon, 14 Dec 2026 11:12:52 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 112A960000A8;
 Mon, 14 Dec 2026 11:12:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 112A960000A8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1797243172;
 bh=Hs4taxoKR1YyyT+ZH6Kx1IM3EQOK2bqum414WAXvEi0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Ho0K0k3FL+WymlbEdNSAW4bcGzz1M7cjIJzuYTgEZIaQbPtWawYKZf5fhPEoSkP9T
 qHYpMVZj0ik3X/2OhHxSijbNVjSglHbHV0brhbbuxRpkqsd4e45r1KN8a+l1ybyL1m
 QJ0UXr5uVwMsMEO9wv6pOqq/c6reuY0AzSpsw3uFibjQ3F7XY+spJr2LH3YxJjmITT
 UOzeowPz7m5ctx8A+zod7JmEbw83d8TYdx0xZVVMn/mLGDqaRc9Kpb8AlwXe5v0ok4
 +9rUb3ls0mZ/6mQLc4tvilTnw5S/o9nta7FoYksdFkzxlWYFMHcR/KNgh1fYk96znY
 aRHedAqaZa/og==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 01DEC18000AE;
 Mon, 14 Dec 2026 18:12:50 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v3-S1 4/6] drivers: fix DPAA2 event priority mapping
Date: Mon, 14 Dec 2026 15:42:46 +0530
Message-ID: <20261214101248.940244-5-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214101248.940244-1-prashant.gupta_3@nxp.com>
References: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
 <20261214101248.940244-1-prashant.gupta_3@nxp.com>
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

Ethernet and crypto event queue attachment divide by the requested
priority. This divides by zero at priority 0 and can produce an
out-of-range DPCON priority for other values.

Scale the event priority to the number of DPCON priority levels.

Fixes: 3835cc228f32 ("event/dpaa2: set priority as per DPCON device")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h     | 9 ++++++++-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c | 3 +--
 drivers/net/dpaa2/dpaa2_ethdev.c            | 5 ++---
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 556e1b01c0..a93cca90ac 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2024 NXP
+ *   Copyright 2016-2024,2026 NXP
  *
  */
 
@@ -167,6 +167,13 @@ typedef void (dpaa2_queue_cb_dqrr_t)(struct qbman_swp *swp,
 typedef void (dpaa2_queue_cb_eqresp_free_t)(uint16_t eqresp_ci,
 					struct dpaa2_queue *dpaa2_q);
 
+static inline uint8_t
+dpaa2_event_priority(uint8_t priority, uint8_t num_priorities)
+{
+	return (uint32_t)priority * num_priorities /
+		(RTE_EVENT_DEV_PRIORITY_LOWEST + 1U);
+}
+
 struct __rte_cache_aligned dpaa2_queue {
 	struct rte_mempool *mb_pool; /**< mbuf pool to populate RX ring. */
 	union {
diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index d83698f1ad..3c12f319fa 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4233,8 +4233,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	else
 		return -EINVAL;
 
-	priority = (RTE_EVENT_DEV_PRIORITY_LOWEST / event->priority) *
-		   (dpcon->num_priorities - 1);
+	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities);
 
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index b3a725c0ea..9508b6eae2 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- * Copyright 2016-2025 NXP
+ * Copyright 2016-2026 NXP
  */
 
 #include <time.h>
@@ -2848,8 +2848,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	else
 		return -EINVAL;
 
-	priority = (RTE_EVENT_DEV_PRIORITY_LOWEST / queue_conf->ev.priority) *
-		   (dpcon->num_priorities - 1);
+	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities);
 
 	memset(&cfg, 0, sizeof(struct dpni_queue));
 	options = DPNI_QUEUE_OPT_DEST;
-- 
2.43.0


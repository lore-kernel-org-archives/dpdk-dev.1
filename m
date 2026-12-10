Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AD3606A335
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AMW27OKd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9D43242EA0;
	Thu, 10 Dec 2026 13:30:23 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 83DDA42D90
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 606B760004A6;
 Thu, 10 Dec 2026 13:30:04 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ql_tP0vygjX; Thu, 10 Dec 2026 13:30:00 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 029B360000B2;
 Thu, 10 Dec 2026 13:30:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 029B360000B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905800;
 bh=AMPORiyEEqKbtLcPcxz6TLaW2v7Tau4HllCVLheNbFs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=AMW27OKdkqNASd4E3mx0vEACuZXVkXXt5LrRC62AbW0rw/oEIBsap+EqT4srNR5g6
 qSdBQXwyvavFeSnqyOpclXS7oCxWuK2AJ8lfIuoVwHBIl79hH1m2eEfV8AA6Te7G6j
 QwR6P5iCkn8bJRVFFi+jC6g5t+ONdxUTQgL09yzMVZwqw3hWvUVkpUkYdLxxjTDh9k
 sf44o7IpquF2PNPN1Lwg7p6kSuk0b2/iEAiVVMtq5yv8Pnq2RzEwF7KQlrP0HA5Df9
 tGzrQCJIKK2EQsuXzNidm/O5FM9jJ2SWnlIIBL9ud/LYPgkmChWr9vGIHBz4H5E9CZ
 ZhpnVFKqXsGLg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 82089180022C;
 Thu, 10 Dec 2026 20:29:59 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 33/60] drivers: fix DPAA2 event priority mapping
Date: Thu, 10 Dec 2026 17:59:14 +0530
Message-ID: <20261210122942.1609436-34-prashant.gupta_3@nxp.com>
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

The Ethernet and crypto event attachment paths divide by the requested
event priority, causing division by zero for priority 0 and potentially
producing out-of-range DPCON priorities.

Use a shared helper to scale event priorities to the available DPCON
priority levels. Add selftests covering the full priority range,
monotonicity and bucket boundaries.

Fixes: 3835cc228f32 ("event/dpaa2: set priority as per DPCON device")

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  7 ++++
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |  3 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 32 +++++++++++++++++++
 drivers/net/dpaa2/dpaa2_ethdev.c              |  3 +-
 4 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 394634c8ab..e6bdf5eb7a 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -265,6 +265,13 @@ typedef void (dpaa2_queue_cb_dqrr_t)(struct dpaa2_dpio_dev *dpio_dev,
 typedef void (dpaa2_queue_cb_eqresp_free_t)(uint16_t eqresp_ci,
 					struct dpaa2_queue *dpaa2_q);
 
+static __rte_always_inline uint8_t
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
index 7da16ef68d..8c97ee0046 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4259,8 +4259,7 @@ dpaa2_sec_eventq_attach(const struct rte_cryptodev *dev,
 	else
 		return -EINVAL;
 
-	priority = (RTE_EVENT_DEV_PRIORITY_LOWEST / event->priority) *
-		   (dpcon->num_priorities - 1);
+	priority = dpaa2_event_priority(event->priority, dpcon->num_priorities);
 
 	memset(&cfg, 0, sizeof(struct dpseci_rx_queue_cfg));
 	cfg.options = DPSECI_QUEUE_OPT_DEST;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 512aaa5567..0011ce9f70 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -112,6 +112,36 @@ test_atomic_seq_metadata(void)
 	return 0;
 }
 
+static int
+test_event_priority_mapping(void)
+{
+	uint16_t priority;
+	uint8_t levels, previous, mapped;
+
+	for (levels = 1; levels <= 8; levels++) {
+		previous = 0;
+		for (priority = 0; priority <= RTE_EVENT_DEV_PRIORITY_LOWEST; priority++) {
+			mapped = dpaa2_event_priority((uint8_t)priority, levels);
+			RTE_TEST_ASSERT(mapped < levels,
+				"Priority %u exceeds %u levels", priority, levels);
+			RTE_TEST_ASSERT(mapped >= previous,
+				"Priority mapping is not monotonic");
+			previous = mapped;
+		}
+		RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(RTE_EVENT_DEV_PRIORITY_HIGHEST,
+			levels), 0, "Highest priority mapped incorrectly");
+		RTE_TEST_ASSERT_EQUAL(previous, levels - 1,
+			"Lowest priority mapped incorrectly");
+	}
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(31, 8), 0,
+		"First priority bucket ended early");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(32, 8), 1,
+		"Second priority bucket started late");
+	RTE_TEST_ASSERT_EQUAL(dpaa2_event_priority(RTE_EVENT_DEV_PRIORITY_NORMAL, 8), 4,
+		"Normal priority mapped incorrectly");
+	return 0;
+}
+
 struct event_attr {
 	uint32_t flow_id;
 	uint8_t event_type;
@@ -873,6 +903,8 @@ test_eventdev_dpaa2(void)
 
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_atomic_seq_metadata);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
+			test_event_priority_mapping);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
 			test_simple_enqdeq_atomic);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown,
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index fe29044436..39f9ea27e2 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -2949,8 +2949,7 @@ int dpaa2_eth_eventq_attach(const struct rte_eth_dev *dev,
 	else
 		return -EINVAL;
 
-	priority = (RTE_EVENT_DEV_PRIORITY_LOWEST / queue_conf->ev.priority) *
-		   (dpcon->num_priorities - 1);
+	priority = dpaa2_event_priority(queue_conf->ev.priority, dpcon->num_priorities);
 
 	memset(&cfg, 0, sizeof(struct dpni_queue));
 	options = DPNI_QUEUE_OPT_DEST;
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F59606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ae/dKVwY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D41D042796;
	Wed,  9 Dec 2026 13:06:19 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 97E5140A7F;
 Wed,  9 Dec 2026 13:06:16 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 7156E60000A7;
 Wed,  9 Dec 2026 13:06:16 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d9pZdtT2txUu; Wed,  9 Dec 2026 13:06:15 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 027AA60000B3;
 Wed,  9 Dec 2026 13:06:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 027AA60000B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817975;
 bh=ivNCWzi/96JT1j8RFOUpRBfSQxNYSCthi2GFPcCpPiU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ae/dKVwY2d5w0VRanfLClELyYM+l7E9dB/BW4RNGv5f0qr4OeBL4rgOar1p8JWCxL
 pGzm8dM7JDJwtl3kamQq4yi4R7ppxNhNfkJH6ET4FyNGLMW6W6Ml1taTsqAdepovzK
 i6mhE+gNVn9+8O3sVMUKKn2lvwxZ1P/yb3AcFSIWV09bIFdeq8DkvwjXRphhDGW6K5
 Rt7YqtMq+S3/zQAcPIRuFtur3bEr5vVhEorT+ySSu27I9pQRzqfvNFsjPsMQ7jOtAC
 GpXUjvRHSE56RjdxaLlLoHfmwVpjGc6I93PsVHc0FUXx6NFw5Qy4Sz0yRubP6415pS
 89Hvst45ziHOg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 35DD318000B6;
 Wed,  9 Dec 2026 20:06:14 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 8/9] eventdev/eth_tx: fix adapter release lifecycle
Date: Wed,  9 Dec 2026 17:36:07 +0530
Message-ID: <20261209120608.1859214-9-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
References: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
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

Preserve the adapter ID when free fails and check outstanding software
queues before invoking the PMD free hook.

Quiesce and unregister the service before releasing callback data,
clear the released service-data pointer and propagate cleanup errors.
Use a correctly typed service ID during registration.

Document cleanup requirements and add regression coverage for failed
free and successful adapter release.

Fixes: a3bbf2e09756 ("eventdev: add eth Tx adapter implementation")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 app/test/test_event_eth_tx_adapter.c    | 32 +++++++++++++
 lib/eventdev/rte_event_eth_tx_adapter.c | 61 ++++++++++++++++++++-----
 lib/eventdev/rte_event_eth_tx_adapter.h |  8 ++++
 3 files changed, 89 insertions(+), 12 deletions(-)

diff --git a/app/test/test_event_eth_tx_adapter.c b/app/test/test_event_eth_tx_adapter.c
index a0d53414dc..f51a6e6e8d 100644
--- a/app/test/test_event_eth_tx_adapter.c
+++ b/app/test/test_event_eth_tx_adapter.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2018 Intel Corporation
+ * Copyright 2026 NXP
  */
 
 #include <string.h>
@@ -338,6 +339,35 @@ tx_adapter_create_free(void)
 	return TEST_SUCCESS;
 }
 
+static int
+tx_adapter_free_with_queue(void)
+{
+	uint32_t caps, service_id;
+	uint8_t instance_id;
+	int err;
+
+	err = rte_event_eth_tx_adapter_caps_get(TEST_DEV_ID, TEST_ETHDEV_ID, &caps);
+	TEST_ASSERT_SUCCESS(err, "Failed to query Tx capabilities: %d", err);
+	if (caps & RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT)
+		return TEST_SKIPPED;
+	err = rte_event_eth_tx_adapter_queue_add(TEST_INST_ID, TEST_ETHDEV_ID, 0);
+	TEST_ASSERT_SUCCESS(err, "Failed to add Tx queue: %d", err);
+	err = rte_event_eth_tx_adapter_service_id_get(TEST_INST_ID, &service_id);
+	TEST_ASSERT_SUCCESS(err, "Failed to query Tx service: %d", err);
+
+	err = rte_event_eth_tx_adapter_free(TEST_INST_ID);
+	TEST_ASSERT_EQUAL(err, -EBUSY, "Free must retain an adapter with Tx queues");
+	err = rte_event_eth_tx_adapter_queue_del(TEST_INST_ID, TEST_ETHDEV_ID, 0);
+	TEST_ASSERT_SUCCESS(err, "Adapter unusable after failed free: %d", err);
+	err = rte_event_eth_tx_adapter_free(TEST_INST_ID);
+	TEST_ASSERT_SUCCESS(err, "Failed to free empty adapter: %d", err);
+	err = rte_service_runstate_get(service_id);
+	TEST_ASSERT_EQUAL(err, -EINVAL, "Freed adapter left its service registered");
+	err = rte_event_eth_tx_adapter_instance_get(TEST_ETHDEV_ID, 0, &instance_id);
+	TEST_ASSERT_EQUAL(err, -EINVAL, "Freed adapter remains discoverable");
+	return TEST_SUCCESS;
+}
+
 static int
 tx_adapter_queue_add_del(void)
 {
@@ -994,6 +1024,8 @@ static struct unit_test_suite event_eth_tx_tests = {
 	.suite_name = "tx event eth adapter test suite",
 	.unit_test_cases = {
 		TEST_CASE_ST(NULL, NULL, tx_adapter_create_free),
+		TEST_CASE_ST(tx_adapter_create, tx_adapter_free,
+					tx_adapter_free_with_queue),
 		TEST_CASE_ST(tx_adapter_create, tx_adapter_free,
 					tx_adapter_queue_add_del),
 		TEST_CASE_ST(tx_adapter_create, tx_adapter_free,
diff --git a/lib/eventdev/rte_event_eth_tx_adapter.c b/lib/eventdev/rte_event_eth_tx_adapter.c
index b3edd9f6fb..33facb0446 100644
--- a/lib/eventdev/rte_event_eth_tx_adapter.c
+++ b/lib/eventdev/rte_event_eth_tx_adapter.c
@@ -1,6 +1,8 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2018 Intel Corporation.
+ * Copyright 2026 NXP
  */
+
 #include <eal_export.h>
 #include <rte_spinlock.h>
 #include <rte_service_component.h>
@@ -432,22 +434,36 @@ txa_service_queue_array_free(struct txa_service_data *txa,
 	}
 }
 
-static void
+static int
 txa_service_unregister(struct txa_service_data *txa)
 {
+	int ret;
+
 	if (txa->service_id != TXA_INVALID_SERVICE_ID) {
-		rte_service_component_runstate_set(txa->service_id, 0);
-		while (rte_service_may_be_active(txa->service_id))
+		ret = rte_service_component_runstate_set(txa->service_id, 0);
+		if (ret)
+			goto error;
+		while ((ret = rte_service_may_be_active(txa->service_id)) > 0)
 			rte_pause();
-		rte_service_component_unregister(txa->service_id);
+		if (ret < 0)
+			goto error;
+		ret = rte_service_component_unregister(txa->service_id);
+		if (ret)
+			goto error;
 	}
 	txa->service_id = TXA_INVALID_SERVICE_ID;
+	return 0;
+
+error:
+	RTE_EDEV_LOG_ERR("Failed to unregister Tx adapter %u service: %d", txa->id, ret);
+	return ret;
 }
 
 static int
 txa_service_register(struct txa_service_data *txa)
 {
-	int ret;
+	int ret, cleanup_ret;
+	uint32_t service_id;
 	struct rte_service_spec service;
 	struct rte_event_eth_tx_adapter_conf conf;
 
@@ -460,17 +476,22 @@ txa_service_register(struct txa_service_data *txa)
 	service.callback = txa_service_func;
 	service.callback_userdata = txa;
 	service.capabilities = RTE_SERVICE_CAP_MT_SAFE;
-	ret = rte_service_component_register(&service,
-					(uint32_t *)&txa->service_id);
+	ret = rte_service_component_register(&service, &service_id);
 	if (ret) {
 		RTE_EDEV_LOG_ERR("failed to register service %s err = %"
 				 PRId32, service.name, ret);
 		return ret;
 	}
+	txa->service_id = service_id;
 
 	ret = txa->conf_cb(txa->id, txa->eventdev_id, &conf, txa->conf_arg);
 	if (ret) {
-		txa_service_unregister(txa);
+		cleanup_ret = txa_service_unregister(txa);
+		if (cleanup_ret) {
+			RTE_EDEV_LOG_ERR("Tx adapter configuration failed %d, cleanup failed %d",
+					ret, cleanup_ret);
+			return cleanup_ret;
+		}
 		return ret;
 	}
 
@@ -806,6 +827,7 @@ txa_service_adapter_free(uint8_t id)
 	if (txa->conf_free)
 		rte_free(txa->conf_arg);
 	rte_free(txa);
+	txa_service_data_array[id] = NULL;
 	return 0;
 }
 
@@ -900,10 +922,12 @@ txa_service_queue_add(uint8_t id,
 	return 0;
 
 err_unlock:
-	if (txa->nb_queues == 0) {
+	if (!txa->nb_queues) {
 		txa_service_queue_array_free(txa,
 					eth_dev->data->port_id);
-		txa_service_unregister(txa);
+		rte_spinlock_unlock(&txa->tx_lock);
+		ret = txa_service_unregister(txa);
+		return ret ? ret : -1;
 	}
 
 	rte_spinlock_unlock(&txa->tx_lock);
@@ -1144,18 +1168,31 @@ RTE_EXPORT_SYMBOL(rte_event_eth_tx_adapter_free)
 int
 rte_event_eth_tx_adapter_free(uint8_t id)
 {
+	struct txa_service_data *txa;
 	int ret;
 
 	TXA_CHECK_OR_ERR_RET(id);
 
+	txa = txa_service_id_to_data(id);
+	if (txa->nb_queues) {
+		RTE_EDEV_LOG_ERR("%" PRIu32 " Tx queues not deleted", txa->nb_queues);
+		ret = -EBUSY;
+		goto out;
+	}
+	/* Complete service cleanup before the PMD hook to keep retries safe. */
+	ret = txa_service_unregister(txa);
+	if (ret)
+		goto out;
 	ret = txa_dev_adapter_free(id) ?
 		txa_dev_adapter_free(id)(id, txa_evdev(id)) :
 		0;
 
-	if (ret == 0)
+	if (!ret)
 		ret = txa_service_adapter_free(id);
-	txa_dev_id_array[id] = TXA_INVALID_DEV_ID;
+	if (!ret)
+		txa_dev_id_array[id] = TXA_INVALID_DEV_ID;
 
+out:
 	rte_eventdev_trace_eth_tx_adapter_free(id, ret);
 	return ret;
 }
diff --git a/lib/eventdev/rte_event_eth_tx_adapter.h b/lib/eventdev/rte_event_eth_tx_adapter.h
index 9ef728a315..c5e21fe21d 100644
--- a/lib/eventdev/rte_event_eth_tx_adapter.h
+++ b/lib/eventdev/rte_event_eth_tx_adapter.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2018 Intel Corporation.
+ * Copyright 2026 NXP
  */
 
 #ifndef _RTE_EVENT_ETH_TX_ADAPTER_
@@ -230,6 +231,13 @@ rte_event_eth_tx_adapter_create_ext(uint8_t id, uint8_t dev_id,
 /**
  * Free an ethernet Tx adapter
  *
+ * Quiesce application data-path users and delete all attached Tx queues first.
+ * Successful free unregisters the adapter service and invalidates its ID.
+ * A failed free of an existing adapter retains its allocation and ID for a
+ * subsequent free attempt; service cleanup may already have completed.
+ * Complete cleanup before restarting the adapter or releasing a create_ext
+ * callback argument.
+ *
  * @param id
  *  Adapter identifier.
  * @return
-- 
2.43.0


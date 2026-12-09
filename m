Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A678606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=DlrkfYHg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B838F427A9;
	Wed,  9 Dec 2026 13:06:20 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id ED20340B90;
 Wed,  9 Dec 2026 13:06:16 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id C83E460000A8;
 Wed,  9 Dec 2026 13:06:16 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PHLgWx70vaCu; Wed,  9 Dec 2026 13:06:15 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 5E8F160000AA;
 Wed,  9 Dec 2026 13:06:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 5E8F160000AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817975;
 bh=Bpny8mco3j5KAY3YNmmSSgCoUzEC5+mEayJF9ZHRPdc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=DlrkfYHgd/EciBqYX0HCsHEixfP7A5QRlJ2qxr20J9u1J0/n9I3/aX+0293Qvf8Na
 E+QHAkEuvvqEGcg/N3GEMwT0qi2Fv751bLPyY2HmoeMCoWe7JJ6b267ZtF4+IyvPMD
 wUqi9nLM/ooMr0gmOUwDKuLMpOAfpQXTjRmBRc95koXBnARUNbZeFwIpMmZ/8kuRy4
 wpMcegnU26S3rAjeG3iPW/Cog/7tPdEslrvncwVCsgt2Kwtk4yt6OYjQitGBCZo6E6
 AJR3a36DVmZNN7844Kstd21Bq/ip2m6I3FB+6J7vq3h6aTKBnzZClJbAZQye9yh8I6
 B372WzlnsXQ8g==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C9DC81800226;
 Wed,  9 Dec 2026 20:06:14 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 9/9] eventdev/eth_tx: fix port array indexing and resizing
Date: Wed,  9 Dec 2026 17:36:08 +0530
Message-ID: <20261209120608.1859214-10-prashant.gupta_3@nxp.com>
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

The software adapter indexes its Ethernet device array by port ID,
but sizes it using the available port count. Sparse port IDs can
therefore cause out-of-bounds accesses.

Size the array to cover the highest available port ID and avoid
shrinking an existing allocation. Free the old array after growth
and reset its capacity when the last queue is removed.

Guard queue deletion against absent or out-of-range entries and
validate Ethernet port IDs independently of the available port count.

Fixes: a3bbf2e09756 ("eventdev: add eth Tx adapter implementation")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 app/test/test_event_eth_tx_adapter.c    | 125 ++++++++++++++++++++++++
 lib/eventdev/rte_event_eth_tx_adapter.c |  26 ++---
 2 files changed, 138 insertions(+), 13 deletions(-)

diff --git a/app/test/test_event_eth_tx_adapter.c b/app/test/test_event_eth_tx_adapter.c
index f51a6e6e8d..56b3b677b6 100644
--- a/app/test/test_event_eth_tx_adapter.c
+++ b/app/test/test_event_eth_tx_adapter.c
@@ -3,6 +3,7 @@
  * Copyright 2026 NXP
  */
 
+#include <stdbool.h>
 #include <string.h>
 
 #include <rte_bus_vdev.h>
@@ -409,6 +410,11 @@ tx_adapter_queue_add_del(void)
 						-1);
 	TEST_ASSERT(err == 0, "Expected 0 got %d", err);
 
+	err = rte_event_eth_tx_adapter_queue_add(TEST_INST_ID, TEST_ETHDEV_ID, 0);
+	TEST_ASSERT_SUCCESS(err, "Failed to re-add queue after deleting all queues: %d", err);
+	err = rte_event_eth_tx_adapter_queue_del(TEST_INST_ID, TEST_ETHDEV_ID, 0);
+	TEST_ASSERT_SUCCESS(err, "Failed to delete re-added queue: %d", err);
+
 	err = rte_event_eth_tx_adapter_queue_add(1, TEST_ETHDEV_ID, -1);
 	TEST_ASSERT(err == -EINVAL, "Expected -EINVAL got %d", err);
 
@@ -969,6 +975,123 @@ tx_adapter_set_get_params(void)
 	return rc;
 }
 
+#ifdef RTE_NET_NULL
+static int
+tx_adapter_sparse_queues(uint16_t port_id)
+{
+	uint8_t instance_id;
+	int err;
+
+	err = rte_event_eth_tx_adapter_queue_del(TEST_INST_ID, port_id, -1);
+	TEST_ASSERT_SUCCESS(err, "Failed to delete unbound sparse-port queues: %d", err);
+	err = rte_event_eth_tx_adapter_queue_add(TEST_INST_ID, port_id, 0);
+	TEST_ASSERT_SUCCESS(err, "Failed to add sparse-port queue: %d", err);
+	err = rte_event_eth_tx_adapter_instance_get(port_id, 0, &instance_id);
+	TEST_ASSERT_SUCCESS(err, "Failed to find sparse-port adapter: %d", err);
+	TEST_ASSERT_EQUAL(instance_id, TEST_INST_ID, "Wrong sparse-port adapter");
+	err = rte_event_eth_tx_adapter_instance_get(TEST_ETHDEV_ID, 0, &instance_id);
+	TEST_ASSERT_SUCCESS(err, "Existing queue lost during port-array growth: %d", err);
+	TEST_ASSERT_EQUAL(instance_id, TEST_INST_ID, "Wrong adapter for existing queue");
+	return TEST_SUCCESS;
+}
+#endif
+
+static int
+tx_adapter_sparse_device(void)
+{
+#ifdef RTE_NET_NULL
+	static const char * const names[] = {"eth_null_txa_gap", "eth_null_txa_sparse"};
+	uint16_t ports[RTE_DIM(names)] = {UINT16_MAX, UINT16_MAX};
+	bool created[RTE_DIM(names)] = {false, false};
+	bool fixture_bound = false, target_cleanup_needed = false;
+	bool retain_target = false;
+	struct rte_eth_conf dev_conf = {0};
+	uint32_t caps;
+	int err, rc = TEST_FAILED;
+	unsigned int i;
+
+	err = rte_event_eth_tx_adapter_caps_get(TEST_DEV_ID, TEST_ETHDEV_ID, &caps);
+	TEST_ASSERT_SUCCESS(err, "Failed to query Tx capabilities: %d", err);
+	if (caps & RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT)
+		return TEST_SKIPPED;
+	err = rte_event_eth_tx_adapter_queue_add(TEST_INST_ID, TEST_ETHDEV_ID, 0);
+	if (err) {
+		printf("Failed to add existing queue: %d\n", err);
+		goto out;
+	}
+	fixture_bound = true;
+	for (i = 0; i < RTE_DIM(names); i++) {
+		err = rte_vdev_init(names[i], NULL);
+		if (err) {
+			printf("Failed to create %s: %d\n", names[i], err);
+			goto out;
+		}
+		created[i] = true;
+		err = rte_eth_dev_get_port_by_name(names[i], &ports[i]);
+		if (err) {
+			printf("Failed to find %s: %d\n", names[i], err);
+			goto out;
+		}
+	}
+	err = rte_eth_dev_configure(ports[1], 1, 1, &dev_conf);
+	if (err) {
+		printf("Failed to configure sparse port: %d\n", err);
+		goto out;
+	}
+	err = rte_event_eth_tx_adapter_caps_get(TEST_DEV_ID, ports[1], &caps);
+	if (err) {
+		printf("Failed to query sparse-port capabilities: %d\n", err);
+		goto out;
+	}
+	if (caps & RTE_EVENT_ETH_TX_ADAPTER_CAP_INTERNAL_PORT) {
+		rc = TEST_SKIPPED;
+		goto out;
+	}
+	err = rte_vdev_uninit(names[0]);
+	if (err) {
+		printf("Failed to remove gap device: %d\n", err);
+		goto out;
+	}
+	created[0] = false;
+	if (ports[1] < rte_eth_dev_count_avail()) {
+		printf("Cannot construct sparse port ID beyond available-port count\n");
+		rc = TEST_SKIPPED;
+		goto out;
+	}
+	target_cleanup_needed = true;
+	rc = tx_adapter_sparse_queues(ports[1]);
+
+out:
+	if (target_cleanup_needed) {
+		err = rte_event_eth_tx_adapter_queue_del(TEST_INST_ID, ports[1], -1);
+		if (err) {
+			printf("Failed to detach sparse-port queues; retaining device: %d\n", err);
+			retain_target = true;
+			rc = TEST_FAILED;
+		}
+	}
+	if (fixture_bound) {
+		err = rte_event_eth_tx_adapter_queue_del(TEST_INST_ID, TEST_ETHDEV_ID, -1);
+		if (err) {
+			printf("Failed to detach existing queues: %d\n", err);
+			rc = TEST_FAILED;
+		}
+	}
+	for (i = 0; i < RTE_DIM(names); i++) {
+		if (!created[i] || (i == 1 && retain_target))
+			continue;
+		err = rte_vdev_uninit(names[i]);
+		if (err) {
+			printf("Failed to remove %s: %d\n", names[i], err);
+			rc = TEST_FAILED;
+		}
+	}
+	return rc;
+#else
+	return TEST_SKIPPED;
+#endif
+}
+
 static int
 tx_adapter_dynamic_device(void)
 {
@@ -1039,6 +1162,8 @@ static struct unit_test_suite event_eth_tx_tests = {
 		TEST_CASE_ST(tx_adapter_create, tx_adapter_free,
 					tx_adapter_set_get_params),
 		TEST_CASE_ST(NULL, NULL, tx_adapter_dynamic_device),
+		TEST_CASE_ST(tx_adapter_create, tx_adapter_free,
+					tx_adapter_sparse_device),
 		TEST_CASES_END() /**< NULL terminate unit test array */
 	}
 };
diff --git a/lib/eventdev/rte_event_eth_tx_adapter.c b/lib/eventdev/rte_event_eth_tx_adapter.c
index 33facb0446..f7bdfcc333 100644
--- a/lib/eventdev/rte_event_eth_tx_adapter.c
+++ b/lib/eventdev/rte_event_eth_tx_adapter.c
@@ -359,8 +359,10 @@ txa_service_ethdev_alloc(struct txa_service_data *txa)
 	struct txa_service_ethdev *txa_ethdev;
 	uint16_t i, dev_count;
 
-	dev_count = rte_eth_dev_count_avail();
-	if (txa->txa_ethdev && dev_count == txa->dev_count)
+	dev_count = 0;
+	RTE_ETH_FOREACH_DEV(i)
+		dev_count = i + 1;
+	if (txa->txa_ethdev && dev_count <= txa->dev_count)
 		return 0;
 
 	txa_ethdev = rte_zmalloc_socket(txa->mem_name,
@@ -372,16 +374,14 @@ txa_service_ethdev_alloc(struct txa_service_data *txa)
 		return -ENOMEM;
 	}
 
-	if (txa->dev_count)
+	if (txa->txa_ethdev)
 		memcpy(txa_ethdev, txa->txa_ethdev,
 			txa->dev_count * sizeof(*txa_ethdev));
 
-	RTE_ETH_FOREACH_DEV(i) {
-		if (i == dev_count)
-			break;
+	for (i = 0; i < dev_count; i++)
 		txa_ethdev[i].dev = &rte_eth_devices[i];
-	}
 
+	rte_free(txa->txa_ethdev);
 	txa->txa_ethdev = txa_ethdev;
 	txa->dev_count = dev_count;
 	return 0;
@@ -420,8 +420,10 @@ txa_service_queue_array_free(struct txa_service_data *txa,
 	struct txa_service_ethdev *txa_ethdev;
 	struct txa_service_queue_info *tqi;
 
+	if (!txa->txa_ethdev || port_id >= txa->dev_count)
+		return;
 	txa_ethdev = &txa->txa_ethdev[port_id];
-	if (txa->txa_ethdev == NULL || txa_ethdev->nb_queues != 0)
+	if (txa_ethdev->nb_queues)
 		return;
 
 	tqi = txa_ethdev->queues;
@@ -431,6 +433,7 @@ txa_service_queue_array_free(struct txa_service_data *txa,
 	if (txa->nb_queues == 0) {
 		rte_free(txa->txa_ethdev);
 		txa->txa_ethdev = NULL;
+		txa->dev_count = 0;
 	}
 }
 
@@ -965,7 +968,7 @@ txa_service_queue_del(uint8_t id,
 		uint16_t i, q, nb_queues;
 		int ret = 0;
 
-		if (txa->txa_ethdev == NULL)
+		if (!txa->txa_ethdev || port_id >= txa->dev_count)
 			return 0;
 		nb_queues = txa->txa_ethdev[port_id].nb_queues;
 		if (nb_queues == 0)
@@ -1463,10 +1466,7 @@ rte_event_eth_tx_adapter_instance_get(uint16_t eth_dev_id,
 	if (txa_lookup())
 		return -ENOMEM;
 
-	if (eth_dev_id >= rte_eth_dev_count_avail()) {
-		RTE_EDEV_LOG_ERR("Invalid ethernet port id %u", eth_dev_id);
-		return -EINVAL;
-	}
+	RTE_ETH_VALID_PORTID_OR_ERR_RET(eth_dev_id, -EINVAL);
 
 	if (tx_queue_id >= rte_eth_devices[eth_dev_id].data->nb_tx_queues) {
 		RTE_EDEV_LOG_ERR("Invalid tx queue id %u", tx_queue_id);
-- 
2.43.0


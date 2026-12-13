Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4916D606A31D
	for <dpdk-dev@archiver.kernel.org>; Sun, 13 Dec 2026 05:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OevjTJM7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C3C3040E34;
	Sun, 13 Dec 2026 06:39:43 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by mails.dpdk.org (Postfix) with ESMTPS id 20794402AC;
 Sun, 13 Dec 2026 06:39:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YS
 GyHsfGKOua6ZDBkM/dAYGXTAvJDbDx7awHne5MaP8=; b=OevjTJM7lTPSNoDLXG
 jqX3kVG9LBAxNEPioz4fe+tIbzaKipWa/dC2c7w35b7aEYJeG78ISv6f+Yx0oWoN
 0QpjDnfAjqXvpBTH/Lc3JO7smQT8MF2rXHaY+xSUAfuBtWkUU/mscfnW4hrJ6ovt
 CeHX+5gtFOsMQMtVZyBPfgbP4=
Received: from ubuntu.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD3X0uQLx5rBxE2PQ--.51009S2; 
 Sun, 13 Dec 2026 13:39:37 +0800 (CST)
From: Soren Chen <terriblewin@163.com>
To: Naga Harish K S V <s.v.naga.harish.k@intel.com>,
 Jerin Jacob <jerinj@marvell.com>,
 Jay Jayatheerthan <jay.jayatheerthan@intel.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Cc: dev@dpdk.org,
	Soren Chen <terriblewin@163.com>,
	stable@dpdk.org
Subject: [PATCH] eventdev/eth_rx: fix uninitialized vector limit flag
Date: Sat, 12 Dec 2026 21:39:14 -0800
Message-Id: <20261213053914.36630-1-terriblewin@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X0uQLx5rBxE2PQ--.51009S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGryUGF18Zr1DZF4rAFWDArb_yoW5ur45pF
 srG3sxKF1jqas2qw43Jws7AF45Gws5GryDKF1xGw1UCFsrWw1UWFy3Kry5tF13u3yrZ3sY
 yw4qqasIk3y7uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRTKZXUUUUU=
X-CM-SenderInfo: xwhu2x5eoh4xrq6rljoofrz/xtbC6hlUdWseL5nvewAA3F
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rxa_sw_vector_limits() does not initialize log2_sz. When the software
Rx adapter is used, rte_event_eth_rx_adapter_vector_limits_get() leaves
this field undefined. The field is also passed to the trace point, and
applications may use it to validate vector size, potentially rejecting
sizes that are not powers of 2.

The software Rx adapter does not require vector size to be powers of 2,
so initialize log2_sz to zero.

Bugzilla ID: 2109
Fixes: d7c428e557ba ("eventdev: support Rx adapter event vector")
Cc: pbhagavatula@marvell.com
Cc: stable@dpdk.org

Signed-off-by: Soren Chen <terriblewin@163.com>
---
 .mailmap                                |  1 +
 app/test/test_event_eth_rx_adapter.c    | 25 +++++++++++++++++++++++++
 lib/eventdev/rte_event_eth_rx_adapter.c |  1 +
 3 files changed, 27 insertions(+)

diff --git a/.mailmap b/.mailmap
index a7f57978ad..ce134ea7de 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1627,6 +1627,7 @@ Song Jiale <songx.jiale@intel.com>
 Song Yoong Siang <yoong.siang.song@intel.com>
 Song Zhu <song.zhu@arm.com>
 Sony Chacko <sony.chacko@qlogic.com>
+Soren Chen <terriblewin@163.com>
 Sotiris Salloumis <sotiris.salloumis@ericsson.com>
 Soumyadeep Hore <soumyadeep.hore@intel.com>
 Souvik Dey <sodey@rbbn.com> <sodey@sonusnet.com>
diff --git a/app/test/test_event_eth_rx_adapter.c b/app/test/test_event_eth_rx_adapter.c
index 7b38935bec..dfde02b2b3 100644
--- a/app/test/test_event_eth_rx_adapter.c
+++ b/app/test/test_event_eth_rx_adapter.c
@@ -1516,6 +1516,30 @@ adapter_get_set_params(void)
 	return rc;
 }
 
+static int
+adapter_vector_limits_get(void)
+{
+	struct rte_event_eth_rx_adapter_vector_limits limits;
+	int ret;
+
+	if (default_params.caps &
+		RTE_EVENT_ETH_RX_ADAPTER_CAP_INTERNAL_PORT)
+		return TEST_SKIPPED;
+
+	memset(&limits, 0xA5, sizeof(limits));
+
+	ret = rte_event_eth_rx_adapter_vector_limits_get(
+			TEST_DEV_ID, TEST_ETHDEV_ID, &limits);
+
+	TEST_ASSERT(ret == 0, "Expected 0 got %d", ret);
+
+	TEST_ASSERT(limits.log2_sz == 0,
+			"Expected log2_sz 0, got %u",
+			(unsigned int)limits.log2_sz);
+
+	return TEST_SUCCESS;
+}
+
 static struct unit_test_suite event_eth_rx_tests = {
 	.suite_name = "rx event eth adapter test suite",
 	.setup = testsuite_setup,
@@ -1540,6 +1564,7 @@ static struct unit_test_suite event_eth_rx_tests = {
 			     adapter_pollq_instance_get),
 		TEST_CASE_ST(adapter_create, adapter_free,
 			     adapter_get_set_params),
+		TEST_CASE_ST(NULL, NULL, adapter_vector_limits_get),
 		TEST_CASE_ST(adapter_create_ext_with_params, adapter_free,
 			     adapter_start_stop),
 		TEST_CASES_END() /**< NULL terminate unit test array */
diff --git a/lib/eventdev/rte_event_eth_rx_adapter.c b/lib/eventdev/rte_event_eth_rx_adapter.c
index 26c0a26db1..645f4fbb79 100644
--- a/lib/eventdev/rte_event_eth_rx_adapter.c
+++ b/lib/eventdev/rte_event_eth_rx_adapter.c
@@ -2962,6 +2962,7 @@ rxa_sw_vector_limits(struct rte_event_eth_rx_adapter_vector_limits *limits)
 {
 	limits->max_sz = MAX_VECTOR_SIZE;
 	limits->min_sz = MIN_VECTOR_SIZE;
+	limits->log2_sz = 0;
 	limits->max_timeout_ns = MAX_VECTOR_NS;
 	limits->min_timeout_ns = MIN_VECTOR_NS;
 
-- 
2.25.1


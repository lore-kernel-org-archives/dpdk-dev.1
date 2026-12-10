Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA8E606A327
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=L/nlQEEz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9C3E742EDA;
	Thu, 10 Dec 2026 13:30:32 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id C2F6342DCA
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id A04BC6000284;
 Thu, 10 Dec 2026 13:30:06 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VKfcXNNOjrk3; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 9214760002A7;
 Thu, 10 Dec 2026 13:30:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 9214760002A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905801;
 bh=8KhkoqFp6jtjx8ro8v+mTC8Eu8/zWWARfBWUncaftaw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=L/nlQEEzCaXUiLXTu7EPB9FPP6T5exuF/gvyfzPtQeI/g/plgvYlHr2f5EdwGx47p
 KtupbJKhzNZ1+ljUdWdc4sRQ+eMaeRU3CbYC41ayURDRsRu48t506Ho0SN/yHLsqy4
 ZrIXON7Dc89051AxKfFN6HEAsy/vMnFQIUoJbpTqJJikHxL/x/WzCc2HN3urZpvQoc
 SEwSo7OHI0/gUIluA7of4udhfHWzN5GKirTd2AVDqekxcjelRAspDId/oF2G+TsgoK
 aB3TmNHfRiznKsViTHypHigJ4Df2feNw6wrTHmNBqQ5+2bAFnbT78pXUChXzuGL2Sk
 yPMofDq3URqyg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C1F031800229;
 Thu, 10 Dec 2026 20:30:00 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 37/60] event/dpaa2: enforce single-link queue ownership
Date: Thu, 10 Dec 2026 17:59:18 +0530
Message-ID: <20261210122942.1609436-38-prashant.gupta_3@nxp.com>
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

Enforce one logical event port owner for queues configured with
RTE_EVENT_QUEUE_CFG_SINGLE_LINK. Count logical port configurations,
not their process-local DPIO runtimes.

Allow repeated links to the same port. Reject another port with a
short link count and rte_errno set to EDQUOT, preserving the accepted
prefix. Keep regular queues available for multiple port links.

Derive ownership from existing logical links so failed unlink retains
the owner and successful unlink releases it. Reject enabling SINGLE_LINK
on a queue with multiple existing owners using EBUSY.

Add two-port regression tests for mixed queue links, accepted prefixes,
failed unlink, ownership transfer and port/queue reconfiguration.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                |  10 ++
 drivers/event/dpaa2/dpaa2_eventdev.c          |  28 +++++
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 111 +++++++++++++++++-
 3 files changed, 146 insertions(+), 3 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index d23793b54e..86865d0e25 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -129,6 +129,16 @@ Each process reconciles its local dequeue channels with the logical links.
 Serialize link, unlink and port configuration across the device, and
 serialize link changes with datapath access to the affected port.
 
+Queues configured with ``RTE_EVENT_QUEUE_CFG_SINGLE_LINK`` have one
+logical event port owner. Repeated links to that port succeed.
+Linking another port returns the accepted prefix and sets ``rte_errno``
+to ``EDQUOT``. Successful unlink releases ownership; a failed unlink
+keeps the original owner.
+SINGLE_LINK counts logical queue-to-port links, not process-local
+port runtimes or DPIOs.
+Before enabling SINGLE_LINK on an already linked queue, unlink extra
+ports; queue setup returns ``EBUSY`` if multiple logical owners remain.
+
 By default, applications must serialize each event port's
 datapath calls within a process.
 Different processes use independent portal runtimes.
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 8524d7a4e4..60608fed41 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -1093,6 +1093,23 @@ dpaa2_eventdev_queue_def_conf(struct rte_eventdev *dev, uint8_t queue_id,
 	queue_conf->priority = RTE_EVENT_DEV_PRIORITY_NORMAL;
 }
 
+static uint16_t
+dpaa2_eventdev_queue_link_count(struct dpaa2_eventdev *priv, uint8_t queue)
+{
+	const struct dpaa2_event_port *ev_port;
+	uint16_t slot, count = 0;
+
+	rte_spinlock_lock(&priv->ports_lock);
+	for (slot = 0; slot < priv->ports_capacity; slot++) {
+		ev_port = priv->ev_ports[slot];
+		if (!ev_port || !ev_port->is_config || !ev_port->evq_info[queue])
+			continue;
+		count++;
+	}
+	rte_spinlock_unlock(&priv->ports_lock);
+	return count;
+}
+
 static int
 dpaa2_eventdev_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 			   const struct rte_event_queue_conf *queue_conf)
@@ -1111,6 +1128,11 @@ dpaa2_eventdev_queue_setup(struct rte_eventdev *dev, uint8_t queue_id,
 		DPAA2_EVENTDEV_ERR("Schedule type is not supported.");
 		return -1;
 	}
+	if ((queue_conf->event_queue_cfg & RTE_EVENT_QUEUE_CFG_SINGLE_LINK) &&
+		dpaa2_eventdev_queue_link_count(priv, queue_id) > 1) {
+		DPAA2_EVENTDEV_ERR("Queue%u was multi-linked", queue_id);
+		return -EBUSY;
+	}
 	evq_info->event_queue_cfg = queue_conf->event_queue_cfg;
 	evq_info->event_queue_id = queue_id;
 
@@ -1238,6 +1260,12 @@ dpaa2_eventdev_port_link(struct rte_eventdev *dev, void *port,
 		if (ev_port->evq_info[queues[i]])
 			continue;
 		evq_info = &priv->evq_info[queues[i]];
+		if ((evq_info->event_queue_cfg & RTE_EVENT_QUEUE_CFG_SINGLE_LINK) &&
+			dpaa2_eventdev_queue_link_count(priv, queues[i])) {
+			DPAA2_EVENTDEV_ERR("Single-link queue%u was linked", queues[i]);
+			rte_errno = EDQUOT;
+			break;
+		}
 		if (runtime) {
 			ret = dpaa2_eventdev_runtime_link(runtime, queues[i]);
 			if (ret)
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index c0bc0c2735..971d97a4f0 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -229,11 +229,13 @@ enum {
 	TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT,
 	TEST_EVENTDEV_SETUP_REVERSE_PORTS,
 	TEST_EVENTDEV_SETUP_SERIALIZED_PORT,
+	TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR,
 };
 
 static int
 eventdev_link_consumers(uint32_t consumers)
 {
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
 	uint8_t queues[RTE_EVENT_MAX_QUEUES_PER_DEV];
 	uint8_t priorities[RTE_EVENT_MAX_QUEUES_PER_DEV];
 	uint32_t ports, queue_count, port;
@@ -245,6 +247,8 @@ eventdev_link_consumers(uint32_t consumers)
 		RTE_EVENT_DEV_ATTR_QUEUE_COUNT, &queue_count), "Queue count get failed");
 	RTE_TEST_ASSERT(consumers <= ports, "Too many consumer ports");
 	for (port = 0; port < ports; port++) {
+		if (!dev->data->ports[port])
+			continue;
 		links = rte_event_port_links_get(evdev, port, queues, priorities);
 		RTE_TEST_ASSERT(links >= 0, "Failed to get port links");
 		RTE_TEST_ASSERT_EQUAL(rte_event_port_unlink(evdev, port, NULL, 0),
@@ -285,18 +289,24 @@ _eventdev_setup(int mode, uint32_t ports)
 
 	devconf_set_default_sane_values(&dev_conf, &info);
 	dev_conf.nb_event_ports = RTE_MIN(ports, info.max_event_ports);
-	if (mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS) {
+	if (mode == TEST_EVENTDEV_SETUP_REVERSE_PORTS ||
+		mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR) {
 		dev_conf.nb_event_queues = RTE_MIN((uint32_t)info.max_event_queues, 2U);
 		if (dev_conf.nb_event_ports < 2 || dev_conf.nb_event_queues < 2) {
-			DPAA2_EVENTDEV_WARN("Port-order test requires two ports and queues");
+			DPAA2_EVENTDEV_WARN("Pair test requires two ports and queues");
 			return -ENOTSUP;
 		}
+		if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
+			dev_conf.nb_single_link_event_port_queues = 1;
 	}
 	if (mode == TEST_EVENTDEV_SETUP_DEQUEUE_TIMEOUT)
 		dev_conf.event_dev_cfg |= RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT;
 
 	ret = rte_event_dev_configure(evdev, &dev_conf);
 	RTE_TEST_ASSERT_SUCCESS(ret, "Failed to configure eventdev");
+	if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR)
+		RTE_TEST_ASSERT_SUCCESS(eventdev_link_consumers(0),
+			"Failed to unlink queues before single-link setup");
 
 	RTE_TEST_ASSERT_SUCCESS(rte_event_dev_attr_get(evdev,
 		RTE_EVENT_DEV_ATTR_QUEUE_COUNT, &queue_count),
@@ -324,7 +334,14 @@ _eventdev_setup(int mode, uint32_t ports)
 	} else {
 		/* Configure event queues with default priority */
 		for (i = 0; i < queue_count; i++) {
-			ret = rte_event_queue_setup(evdev, i, NULL);
+			if (mode == TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR && !i) {
+				ret = rte_event_queue_default_conf_get(evdev, i, &queue_conf);
+				RTE_TEST_ASSERT_SUCCESS(ret, "Failed to get single-link defaults");
+				queue_conf.event_queue_cfg |= RTE_EVENT_QUEUE_CFG_SINGLE_LINK;
+				ret = rte_event_queue_setup(evdev, i, &queue_conf);
+			} else {
+				ret = rte_event_queue_setup(evdev, i, NULL);
+			}
 			RTE_TEST_ASSERT_SUCCESS(ret, "Failed to setup queue=%d", i);
 		}
 	}
@@ -379,6 +396,90 @@ eventdev_setup_pair(void)
 	return _eventdev_setup(TEST_EVENTDEV_SETUP_REVERSE_PORTS, 2);
 }
 
+static int
+eventdev_setup_single_link_pair(void)
+{
+	return _eventdev_setup(TEST_EVENTDEV_SETUP_SINGLE_LINK_PAIR, 2);
+}
+
+static int
+test_single_link_queue_limit(void)
+{
+	struct dpaa2_eventdev *priv = rte_eventdevs[evdev].data->dev_private;
+	struct dpaa2_dpcon_dev *dpcon = priv->evq_info[0].dpcon;
+	uint8_t single = 0, regular = 1, links[] = {1, 0};
+	uint8_t queues[DPAA2_EVENT_MAX_QUEUES], priorities[DPAA2_EVENT_MAX_QUEUES];
+	uint32_t saved_id;
+	int ret;
+
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &single, NULL, 1),
+		1, "Failed to link single-link queue");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &single, NULL, 1),
+		1, "Repeated link to the same port failed");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &regular, NULL, 1),
+		1, "Failed to link regular queue");
+	rte_errno = 0;
+	ret = rte_event_port_link(evdev, 1, links, NULL, RTE_DIM(links));
+	RTE_TEST_ASSERT_EQUAL(ret, 1, "Expected only the regular queue to link");
+	RTE_TEST_ASSERT_EQUAL(rte_errno, EDQUOT, "Missing single-link quota error");
+	ret = rte_event_port_links_get(evdev, 1, queues, priorities);
+	RTE_TEST_ASSERT_EQUAL(ret, 1, "Failed link changed the accepted prefix");
+	RTE_TEST_ASSERT_EQUAL(queues[0], regular, "Single-link queue leaked into port links");
+
+	saved_id = dpcon->dpcon_id;
+	dpcon->dpcon_id = UINT32_MAX;
+	ret = rte_event_port_unlink(evdev, 0, &single, 1);
+	dpcon->dpcon_id = saved_id;
+	RTE_TEST_ASSERT_EQUAL(ret, 0, "Invalid DPCON unlink did not fail");
+	rte_errno = 0;
+	ret = rte_event_port_link(evdev, 1, &single, NULL, 1);
+	RTE_TEST_ASSERT_EQUAL(ret, 0, "Failed unlink released single-link ownership");
+	RTE_TEST_ASSERT_EQUAL(rte_errno, EDQUOT, "Failed unlink lost the quota error");
+
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_unlink(evdev, 0, &single, 1),
+		1, "Failed to unlink original owner");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 1, &single, NULL, 1),
+		1, "Failed to transfer single-link ownership");
+	rte_event_dev_stop(evdev);
+	RTE_TEST_ASSERT_SUCCESS(rte_event_port_setup(evdev, 1, NULL),
+		"Failed to reconfigure the owning port");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &single, NULL, 1),
+		1, "Port reconfiguration retained single-link ownership");
+	return 0;
+}
+
+static int
+test_single_link_queue_reconfigure(void)
+{
+	struct rte_eventdev *dev = &rte_eventdevs[evdev];
+	struct rte_event_queue_conf saved = dev->data->queues_cfg[0], conf = saved;
+	uint8_t queue = 0;
+	int ret, restore_ret;
+
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &queue, NULL, 1),
+		1, "Failed to link the first regular-queue owner");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 1, &queue, NULL, 1),
+		1, "Regular queue rejected a second owner");
+	rte_event_dev_stop(evdev);
+	conf.event_queue_cfg |= RTE_EVENT_QUEUE_CFG_SINGLE_LINK;
+	ret = rte_event_queue_setup(evdev, queue, &conf);
+	restore_ret = rte_event_queue_setup(evdev, queue, &saved);
+	RTE_TEST_ASSERT_SUCCESS(restore_ret, "Failed to restore regular queue configuration");
+	RTE_TEST_ASSERT_EQUAL(ret, -EBUSY, "Single-link setup accepted multiple owners");
+
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_unlink(evdev, 1, &queue, 1),
+		1, "Failed to remove the extra owner");
+	RTE_TEST_ASSERT_SUCCESS(rte_event_queue_setup(evdev, queue, &conf),
+		"Single-link setup rejected one existing owner");
+	RTE_TEST_ASSERT_EQUAL(rte_event_port_link(evdev, 0, &queue, NULL, 1),
+		1, "Repeated link failed after single-link setup");
+	rte_errno = 0;
+	ret = rte_event_port_link(evdev, 1, &queue, NULL, 1);
+	RTE_TEST_ASSERT_EQUAL(ret, 0, "Reconfigured single-link queue accepted a second owner");
+	RTE_TEST_ASSERT_EQUAL(rte_errno, EDQUOT, "Reconfigured queue lost the quota error");
+	return 0;
+}
+
 static int
 eventdev_setup_port_access(bool serialized)
 {
@@ -1450,6 +1551,10 @@ test_eventdev_dpaa2(void)
 	}
 
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
+	DPAA2_TEST_RUN(eventdev_setup_single_link_pair, eventdev_teardown,
+			test_single_link_queue_limit);
+	DPAA2_TEST_RUN(eventdev_setup_pair, eventdev_teardown,
+			test_single_link_queue_reconfigure);
 	DPAA2_TEST_RUN(eventdev_setup_serialized_port, eventdev_teardown,
 			test_serialized_port_access);
 	DPAA2_TEST_RUN(eventdev_setup_default_port, eventdev_teardown,
-- 
2.43.0


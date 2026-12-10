Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1908F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ZLBqmHth
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EF3642E6A;
	Thu, 10 Dec 2026 13:30:15 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id C04DA427D3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:01 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 8F7C7600049C;
 Thu, 10 Dec 2026 13:30:01 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rQrjH1mzIoGS; Thu, 10 Dec 2026 13:29:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id A50B960000BE;
 Thu, 10 Dec 2026 13:29:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com A50B960000BE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905797;
 bh=pimlWVAmVj7FdgT9lVsc2LWvF/WyFgIrAvXdhjY5KEk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ZLBqmHthFJcG6kxIOZZ80qc8DJQxCyq9m4WvCaS0r9fDcI4VfleaYn9iBy09I04F6
 NPY6r+oo3oOf8/Ml58xpl22aMAAxKaeOGMtEv26SqiRSpfzyo6nS/oW4l5F7zq3fFW
 vsxq3/sPJxSYQyREalzjJu6dHSlW3VAepOVrFcmmZCIdgymDaGT6HoF+X5dGp4YYy9
 mgmag1GZKs+uYmZmnfgU8Ahz/baMKjzsZTbXCHA6dp/An2Pi5cFWOsHM9RqIleOrHy
 TcCAZ2rC8eQl90exr4V9GkS+/DJa8M66uuRjElfWoYDqN08cUPw3f1nEGPR7uwGnzx
 2p6dCYVXJzYSQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 301C618000B6;
 Thu, 10 Dec 2026 20:29:57 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 26/60] drivers: derive DPAA2 event port depths from portal
 rings
Date: Thu, 10 Dec 2026 17:59:07 +0530
Message-ID: <20261210122942.1609436-27-prashant.gupta_3@nxp.com>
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

Add QBMan accessors for the configured EQCR and DQRR ring sizes and
a DPIO API to query both depths without acquiring or binding a portal.
Allow callers without a DPIO to query the first created device, and
report an error when no initialized portal is available.

Use the DPIO query for DPAA2 event device capabilities and default
port configuration instead of fixed depths. Keep hardware ring sizes
distinct from available enqueue credits and maximum pull sizes.

Bound Tx adapter temporary arrays by MAX_TX_RING_SLOTS and process
larger bursts in chunks. Stop on a short transmission and return the
total number of events accepted.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      | 22 +++++
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h      | 21 +++++
 .../fslmc/qbman/include/fsl_qbman_portal.h    | 12 +++
 drivers/bus/fslmc/qbman/qbman_portal.c        | 10 +++
 drivers/event/dpaa2/dpaa2_eventdev.c          | 81 +++++++++++++------
 drivers/event/dpaa2/dpaa2_eventdev.h          |  4 +-
 6 files changed, 122 insertions(+), 28 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 83552f8d86..ba928b0913 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -65,6 +65,28 @@ static uint32_t io_space_count;
 /* Variable to hold the portal_key, once created.*/
 static pthread_key_t dpaa2_portal_key;
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_get_ring_sizes)
+int
+dpaa2_dpio_get_ring_sizes(const struct dpaa2_dpio_dev *dpio,
+	uint32_t *eqcr_size, uint32_t *dqrr_size)
+{
+	if (!eqcr_size || !dqrr_size) {
+		DPAA2_BUS_ERR("Missing output for DPIO ring size query");
+		return -EINVAL;
+	}
+
+	if (!dpio)
+		dpio = TAILQ_FIRST(&dpio_dev_list);
+	if (!dpio || !dpio->sw_portal) {
+		DPAA2_BUS_ERR("No initialized DPIO for ring size query");
+		return -ENODEV;
+	}
+
+	*eqcr_size = qbman_swp_portal_eqcr_size(dpio->sw_portal);
+	*dqrr_size = qbman_swp_portal_dqrr_size(dpio->sw_portal);
+	return 0;
+}
+
 static struct dpaa2_dpio_dev *get_dpio_dev_from_id(int32_t dpio_id)
 {
 	struct dpaa2_dpio_dev *dpio_dev = NULL;
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 969a3e8f76..57b20fe53c 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -35,6 +35,27 @@ RTE_DECLARE_PER_LCORE(struct dpaa2_io_portal_t, _dpaa2_io);
 #define DPAA2_PER_LCORE_DQRR_MBUF(i) \
 	RTE_PER_LCORE(_dpaa2_io).dpio_dev->dpaa2_held_bufs.mbuf[i]
 
+/**
+ * Query hardware ring depths without acquiring or binding a DPIO.
+ *
+ * Call after DPIO discovery, with DPIO creation and removal quiesced.
+ *
+ * @param dpio
+ *   DPIO to query, or NULL to use the first created DPIO. Portals on the
+ *   same SoC have the same ring depths.
+ * @param eqcr_size
+ *   Output number of EQCR entries, not the available enqueue credits.
+ * @param dqrr_size
+ *   Output number of DQRR entries, not the maximum pull size.
+ * @return
+ *   0 on success, -EINVAL for NULL output pointers, or -ENODEV if no
+ *   initialized DPIO is available. Outputs are unchanged on error.
+ */
+__rte_internal
+int
+dpaa2_dpio_get_ring_sizes(const struct dpaa2_dpio_dev *dpio,
+	uint32_t *eqcr_size, uint32_t *dqrr_size);
+
 /* Affine a DPIO portal to current processing thread */
 __rte_internal
 int dpaa2_affine_qbman_swp(void);
diff --git a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
index 29fa5616cb..e0170bf792 100644
--- a/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
+++ b/drivers/bus/fslmc/qbman/include/fsl_qbman_portal.h
@@ -1223,6 +1223,18 @@ __rte_internal
 int qbman_swp_acquire(struct qbman_swp *s, uint16_t bpid, uint64_t *buffers,
 		      unsigned int num_buffers);
 
+/**
+ * qbman_swp_portal_dqrr_size() - Number of entries in a portal's DQRR.
+ * @p: an initialized, non-NULL software portal object.
+ */
+uint32_t qbman_swp_portal_dqrr_size(const struct qbman_swp *p);
+
+/**
+ * qbman_swp_portal_eqcr_size() - Number of entries in a portal's EQCR.
+ * @p: an initialized, non-NULL software portal object.
+ */
+uint32_t qbman_swp_portal_eqcr_size(const struct qbman_swp *p);
+
 	/*****************/
 	/* FQ management */
 	/*****************/
diff --git a/drivers/bus/fslmc/qbman/qbman_portal.c b/drivers/bus/fslmc/qbman/qbman_portal.c
index 871592fe5f..652cdc60d7 100644
--- a/drivers/bus/fslmc/qbman/qbman_portal.c
+++ b/drivers/bus/fslmc/qbman/qbman_portal.c
@@ -239,6 +239,16 @@ static int (*qbman_swp_release_ptr)(struct qbman_swp *s,
 			const uint64_t *buffers, unsigned int num_buffers)
 			= qbman_swp_release_direct;
 
+uint32_t qbman_swp_portal_dqrr_size(const struct qbman_swp *p)
+{
+	return p->dqrr.dqrr_size;
+}
+
+uint32_t qbman_swp_portal_eqcr_size(const struct qbman_swp *p)
+{
+	return p->eqcr.pi_ring_size;
+}
+
 /*********************************/
 /* Portal constructor/destructor */
 /*********************************/
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index c1cbbb0615..58dc35beb3 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -365,12 +365,16 @@ dpaa2_eventdev_info_get(struct rte_eventdev *dev,
 			struct rte_event_dev_info *dev_info)
 {
 	struct dpaa2_eventdev *priv = dev->data->dev_private;
+	uint32_t eqcr_size, dqrr_size;
 
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	RTE_SET_USED(dev);
 
 	memset(dev_info, 0, sizeof(struct rte_event_dev_info));
+	if (dpaa2_dpio_get_ring_sizes(NULL, &eqcr_size, &dqrr_size))
+		return;
+
 	dev_info->min_dequeue_timeout_ns =
 		DPAA2_EVENT_MIN_DEQUEUE_TIMEOUT;
 	dev_info->max_dequeue_timeout_ns =
@@ -388,10 +392,11 @@ dpaa2_eventdev_info_get(struct rte_eventdev *dev,
 	/* we only support dpio up to number of cores */
 	if (dev_info->max_event_ports > rte_lcore_count())
 		dev_info->max_event_ports = rte_lcore_count();
-	dev_info->max_event_port_dequeue_depth =
-		DPAA2_EVENT_MAX_PORT_DEQUEUE_DEPTH;
-	dev_info->max_event_port_enqueue_depth =
-		DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH;
+	/* A dequeue drains the portal DQRR and an enqueue fills the EQCR, so
+	 * the hardware ring sizes are the real limits.
+	 */
+	dev_info->max_event_port_dequeue_depth = dqrr_size;
+	dev_info->max_event_port_enqueue_depth = eqcr_size;
 	dev_info->max_num_events = DPAA2_EVENT_MAX_NUM_EVENTS;
 	dev_info->event_dev_cap = RTE_EVENT_DEV_CAP_DISTRIBUTED_SCHED |
 		RTE_EVENT_DEV_CAP_ATOMIC |
@@ -521,18 +526,22 @@ static void
 dpaa2_eventdev_port_def_conf(struct rte_eventdev *dev, uint8_t port_id,
 			     struct rte_event_port_conf *port_conf)
 {
+	uint32_t eqcr_size, dqrr_size;
+
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	RTE_SET_USED(dev);
 	RTE_SET_USED(port_id);
 
-	port_conf->new_event_threshold =
-		DPAA2_EVENT_MAX_NUM_EVENTS;
-	port_conf->dequeue_depth =
-		DPAA2_EVENT_MAX_PORT_DEQUEUE_DEPTH;
-	port_conf->enqueue_depth =
-		DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH;
+	port_conf->new_event_threshold = DPAA2_EVENT_MAX_NUM_EVENTS;
+	port_conf->dequeue_depth = 0;
+	port_conf->enqueue_depth = 0;
 	port_conf->event_port_cfg = 0;
+	if (dpaa2_dpio_get_ring_sizes(NULL, &eqcr_size, &dqrr_size))
+		return;
+
+	port_conf->dequeue_depth = dqrr_size;
+	port_conf->enqueue_depth = eqcr_size;
 }
 
 static int
@@ -976,18 +985,31 @@ dpaa2_eventdev_txa_enqueue_same_dest(void *port,
 				     struct rte_event ev[],
 				     uint16_t nb_events)
 {
-	struct rte_mbuf *m[DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH], *m0;
-	uint8_t qid, i;
+	struct rte_mbuf *m[MAX_TX_RING_SLOTS], *m0;
+	uint16_t sent = 0, burst, i, port_id;
+	uint8_t qid;
 
 	RTE_SET_USED(port);
 
-	m0 = (struct rte_mbuf *)ev[0].mbuf;
+	m0 = ev[0].mbuf;
 	qid = rte_event_eth_tx_adapter_txq_get(m0);
+	port_id = m0->port;
+
+	/* The advertised enqueue depth is the EQCR size, which may exceed the
+	 * on-stack burst array, so transmit in ring-sized chunks.
+	 */
+	while (sent < nb_events) {
+		burst = RTE_MIN(nb_events - sent, (uint16_t)RTE_DIM(m));
+		for (i = 0; i < burst; i++)
+			m[i] = ev[sent + i].mbuf;
+
+		i = rte_eth_tx_burst(port_id, qid, m, burst);
+		sent += i;
+		if (i < burst)
+			break;
+	}
 
-	for (i = 0; i < nb_events; i++)
-		m[i] = (struct rte_mbuf *)ev[i].mbuf;
-
-	return rte_eth_tx_burst(m0->port, qid, m, nb_events);
+	return sent;
 }
 
 static uint16_t
@@ -995,19 +1017,28 @@ dpaa2_eventdev_txa_enqueue(void *port,
 			   struct rte_event ev[],
 			   uint16_t nb_events)
 {
-	void *txq[DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH];
-	struct rte_mbuf *m[DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH];
-	uint8_t qid, i;
+	void *txq[MAX_TX_RING_SLOTS];
+	struct rte_mbuf *m[MAX_TX_RING_SLOTS];
+	uint16_t sent = 0, burst, i;
+	uint8_t qid;
 
 	RTE_SET_USED(port);
 
-	for (i = 0; i < nb_events; i++) {
-		m[i] = (struct rte_mbuf *)ev[i].mbuf;
-		qid = rte_event_eth_tx_adapter_txq_get(m[i]);
-		txq[i] = rte_eth_devices[m[i]->port].data->tx_queues[qid];
+	while (sent < nb_events) {
+		burst = RTE_MIN(nb_events - sent, (uint16_t)RTE_DIM(m));
+		for (i = 0; i < burst; i++) {
+			m[i] = ev[sent + i].mbuf;
+			qid = rte_event_eth_tx_adapter_txq_get(m[i]);
+			txq[i] = rte_eth_devices[m[i]->port].data->tx_queues[qid];
+		}
+
+		i = dpaa2_dev_tx_multi_txq_ordered(txq, m, burst);
+		sent += i;
+		if (i < burst)
+			break;
 	}
 
-	return dpaa2_dev_tx_multi_txq_ordered(txq, m, nb_events);
+	return sent;
 }
 
 static struct eventdev_ops dpaa2_eventdev_ops = {
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index 3883a26c91..a054dfdbd7 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2017 NXP
+ * Copyright 2017,2026 NXP
  */
 
 #ifndef __DPAA2_EVENTDEV_H__
@@ -22,8 +22,6 @@
 #define DPAA2_EVENT_MAX_QUEUE_FLOWS		2048
 #define DPAA2_EVENT_MAX_QUEUE_PRIORITY_LEVELS	8
 #define DPAA2_EVENT_MAX_EVENT_PRIORITY_LEVELS	0
-#define DPAA2_EVENT_MAX_PORT_DEQUEUE_DEPTH	8
-#define DPAA2_EVENT_MAX_PORT_ENQUEUE_DEPTH	8
 #define DPAA2_EVENT_MAX_NUM_EVENTS		(INT32_MAX - 1)
 
 #define DPAA2_EVENT_QUEUE_ATOMIC_FLOWS		2048
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59979606A338
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LCVkdcd5
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4BA49401C9;
	Tue, 22 Dec 2026 01:15:22 +0100 (CET)
Received: from mail-pf1-x448.google.com (mail-pf1-x448.google.com
 [IPv6:2607:f8b0:4864:20::448])
 by mails.dpdk.org (Postfix) with ESMTPS id BDBE8401D3
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:20 +0100 (CET)
Received: by mail-pf1-x448.google.com with SMTP id
 d2e1a72fcca58-8e0d2faaa4fso194542b3a.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898519; x=1798503319; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EHG07fvcl9zoTp0nX0i1U+YLIIkPAaDiY1zMprB/PG8=;
 b=LCVkdcd5SfFX20Dng4oYi3V7rwK3nyAXe6/1Qww9qr5MSBxxHVVq/BDSFXWA16dNEa
 GNRDSjfhdlIJ3/7YgPenxiOp4sa/B/L9hGn8tb2ySWTlOqFknr3MKp8r68f2HsdkWvTw
 P3Rnb7rt04h4r1HVapBSoHhEP2CGTdMZSiSIUSnZSLcAd01nBNC0UL6gzoNmPnZdS9x+
 KHy5SxP6RQODwoH8AACBCy3mA0a0KdJDbvYIyjTa8FrMRAPYq7cvEh04iuB1OJeEx7vM
 Jgs39CxvAlqJ0kFq/qrmG4a1rhQW2ZZEHONCSAb9X4ecfLkC1m6lws2vwJBqyxUPfcRJ
 iBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898519; x=1798503319;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EHG07fvcl9zoTp0nX0i1U+YLIIkPAaDiY1zMprB/PG8=;
 b=Hy1MEu/N1WvJu6+3FNetDUh8QgchUthDdQC9lC3bw/Du9lThYSydIUBslhq+pj+2Gz
 IBOf9upTMlbbHg5ypZqdW4uVHb6zsW/UGQ07efHAJgeU0TnLa47dCMnovd4toFy/yal+
 nyhFO2aFU3DEkV+rthkAEQ+vKJVgLmYlAdNQmngUfMkPXF5cg5sOhCCVTd0BABe/cqKc
 IHQ3RTY7ZgxoH15gTGzxwyaXTe0wziMu1qjA84wKgAbmafl7S2slCTDt99RPE30/WI7E
 TzFNKktuStOE18DxOaMtjmEY0+g1wWX+jOM95IZRdxolwsLTJVGhtLgCstzOhUI20IyE
 3L6g==
X-Gm-Message-State: AB4q+uG7be456JBhnSxKD+smGCz3BGzrJjcSF33DD3gmUaNaXW+IIQsZ
 eW/hjEFmS322j0qeG6mWMz6MsKDPufI6FC62Y/EWTv2q0/sM9f+/Ol64aA+IVOT95NHIR2nOy7W
 kFgc0i9FQvyGqaQ5AKQc/35MFQ8ePSRK3UiVv9NRnYRG5UpdSI5nAgNu/zXIVBvz53x+k5BjGAg
 DxYHnl9xEcCi0zOBmWPLNt3+kYh4O02eJaz0Z/nrfhkQsn+PjZfQ==
X-Received: from pjzg8.prod.google.com ([2002:a17:90a:e588:b0:3b4:2475:1d41])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:d2ce:b0:3bb:758c:9d51 with SMTP id
 98e67ed59e1d1-3bbbae9fa73mr346105a91.6.1797898518657; 
 Mon, 21 Dec 2026 16:15:18 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:02 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-3-jtranoleary@google.com>
Subject: [PATCH v3 02/10] net/gve: snapshot queue configurations
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>,
 Joshua Washington <joshwash@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Snapshot Rx and Tx queue setup parameters in priv->rxq_configs and
priv->txq_configs during queue setup so that queues can be reconstructed
identically during a proactive reset recovery.

In addition, make the names of the queue memzones depend on the reset
generation (rx_ring_g%u, tx_ring_g%u, etc.) so that new memzones can be
allocated during recovery before the old ones are freed. Only the low
bit of the generation is used, which keeps the names within
RTE_MEMZONE_NAMESIZE across any number of resets; a later patch makes
sure that no more than two generations of a queue exist at a time.

To leave room for the suffix, "gve rx data ring" is shortened to
"rx_data", "compl_ring" to "rxc" and "tx_compl_ring" to "txc". Queue page
list memzones are now named after the port ID instead of the PCI device
name.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c | 63 ++++++++++++++++++++++------
 drivers/net/gve/gve_ethdev.h | 57 +++++++++++++++++++++++++
 drivers/net/gve/gve_rx.c     | 80 +++++++++++++++++++++++++++--------
 drivers/net/gve/gve_rx_dqo.c | 81 ++++++++++++++++++++++++++++--------
 drivers/net/gve/gve_tx.c     | 73 +++++++++++++++++++++++++-------
 drivers/net/gve/gve_tx_dqo.c | 77 ++++++++++++++++++++++++++--------
 6 files changed, 351 insertions(+), 80 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 003c1a3827..ab4e4b1786 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -39,6 +39,24 @@ gve_alloc_using_mz(const char *name, uint32_t num_pages)
 	return mz;
 }
 
+static void
+gve_free_rxq(struct gve_priv *priv, struct gve_rx_queue *rxq)
+{
+	if (gve_is_gqi(priv))
+		gve_rx_queue_release_internal(rxq);
+	else
+		gve_rx_queue_release_internal_dqo(rxq);
+}
+
+static void
+gve_free_txq(struct gve_priv *priv, struct gve_tx_queue *txq)
+{
+	if (gve_is_gqi(priv))
+		gve_tx_queue_release_internal(txq);
+	else
+		gve_tx_queue_release_internal_dqo(txq);
+}
+
 static int
 gve_alloc_using_malloc(void **bufs, uint32_t num_entries)
 {
@@ -161,8 +179,9 @@ gve_setup_queue_page_list(struct gve_priv *priv, uint16_t queue_id, bool is_rx,
 	process_priv = rte_eth_devices[priv->port_id].process_private;
 
 	/* Allocate a new QPL. */
-	snprintf(qpl_name, sizeof(qpl_name), "gve_%s_%s_qpl%d",
-		priv->pci_dev->device.name, queue_type_string, queue_id);
+	snprintf(qpl_name, sizeof(qpl_name), "gve_p%u_%s_qpl%u_g%u",
+		 priv->port_id, queue_type_string, queue_id,
+		 priv->reset_generation & 0x1);
 	qpl = gve_alloc_queue_page_list(qpl_name, num_pages, is_rx);
 	if (!qpl) {
 		PMD_DRV_LOG(ERR,
@@ -702,18 +721,14 @@ gve_free_queues(struct rte_eth_dev *dev)
 	struct gve_priv *priv = dev->data->dev_private;
 	uint16_t i;
 
-	if (gve_is_gqi(priv)) {
-		for (i = 0; i < dev->data->nb_tx_queues; i++)
-			gve_tx_queue_release(dev, i);
-
-		for (i = 0; i < dev->data->nb_rx_queues; i++)
-			gve_rx_queue_release(dev, i);
-	} else {
-		for (i = 0; i < dev->data->nb_tx_queues; i++)
-			gve_tx_queue_release_dqo(dev, i);
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		gve_free_txq(priv, dev->data->tx_queues[i]);
+		dev->data->tx_queues[i] = NULL;
+	}
 
-		for (i = 0; i < dev->data->nb_rx_queues; i++)
-			gve_rx_queue_release_dqo(dev, i);
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		gve_free_rxq(priv, dev->data->rx_queues[i]);
+		dev->data->rx_queues[i] = NULL;
 	}
 }
 
@@ -842,6 +857,11 @@ gve_dev_close(struct rte_eth_dev *dev)
 	pthread_mutex_destroy(&priv->flow_rule_lock);
 	pthread_mutex_destroy(&priv->nic_ts_lock);
 
+	free(priv->rxq_configs);
+	priv->rxq_configs = NULL;
+	free(priv->txq_configs);
+	priv->txq_configs = NULL;
+
 	dev->data->mac_addrs = NULL;
 
 	free(dev->process_private);
@@ -1831,6 +1851,15 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 	PMD_DRV_LOG(INFO, "Max TX queues %d, Max RX queues %d",
 		    priv->max_nb_txq, priv->max_nb_rxq);
 
+	priv->rxq_configs = calloc(priv->max_nb_rxq,
+				   sizeof(struct gve_rxq_config));
+	priv->txq_configs = calloc(priv->max_nb_txq,
+				   sizeof(struct gve_txq_config));
+	if (!priv->rxq_configs || !priv->txq_configs) {
+		err = -ENOMEM;
+		goto free_queue_configs;
+	}
+
 setup_device:
 	if (process_priv->ctrl_ops->query_rss != NULL)
 		priv->rss_cache_dirty = true;
@@ -1850,6 +1879,13 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 free_flow_subsystem:
 	if (gve_get_flow_subsystem_ok(priv))
 		gve_teardown_flow_subsystem(priv);
+free_queue_configs:
+	if (!skip_describe_device) {
+		free(priv->txq_configs);
+		priv->txq_configs = NULL;
+		free(priv->rxq_configs);
+		priv->rxq_configs = NULL;
+	}
 free_adminq:
 	process_priv->ctrl_ops->free_ctrl_plane(priv);
 	return err;
@@ -1910,6 +1946,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	priv->pci_dev = pci_dev;
 	priv->port_id = eth_dev->data->port_id;
 	priv->state_flags = 0x0;
+	priv->reset_generation = 0;
 
 	pthread_mutexattr_init(&mutexattr);
 	pthread_mutexattr_setpshared(&mutexattr, PTHREAD_PROCESS_SHARED);
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index 46e4d1edc0..9c51a90cbf 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -292,6 +292,21 @@ enum gve_dev_clk_type {
 	GVE_DEV_CLK_CMD,
 };
 
+struct gve_rxq_config {
+	uint16_t nb_descriptors;
+	unsigned int socket_id;
+	struct rte_eth_rxconf conf;
+	struct rte_mempool *mb_pool;
+	bool allocated;
+};
+
+struct gve_txq_config {
+	uint16_t nb_descriptors;
+	unsigned int socket_id;
+	struct rte_eth_txconf conf;
+	bool allocated;
+};
+
 struct gve_ctrl_ops {
 	int (*init_ctrl_plane)(struct gve_priv *priv);
 	void (*free_ctrl_plane)(struct gve_priv *priv);
@@ -364,6 +379,10 @@ struct gve_priv {
 	uint16_t max_nb_rxq;
 	uint32_t num_ntfy_blks; /* spilt between TX and RX so must be even */
 
+	struct gve_rxq_config *rxq_configs;
+	struct gve_txq_config *txq_configs;
+	uint32_t reset_generation;
+
 	struct gve_registers __iomem *reg_bar0; /* see gve_register.h */
 	rte_be32_t __iomem *db_bar; /* "array" of doorbells */
 	struct rte_pci_device *pci_dev;
@@ -641,6 +660,44 @@ gve_tx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid);
 void
 gve_rx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid);
 
+void
+gve_rx_queue_release_internal(struct gve_rx_queue *rxq);
+
+void
+gve_rx_queue_release_internal_dqo(struct gve_rx_queue *rxq);
+
+void
+gve_tx_queue_release_internal(struct gve_tx_queue *txq);
+
+void
+gve_tx_queue_release_internal_dqo(struct gve_tx_queue *txq);
+
+int
+gve_rx_queue_setup_internal(struct rte_eth_dev *dev, uint16_t queue_id,
+			    uint16_t nb_desc, unsigned int socket_id,
+			    const struct rte_eth_rxconf *conf,
+			    struct rte_mempool *pool,
+			    struct gve_rx_queue **rxq_out);
+
+int
+gve_rx_queue_setup_internal_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+				uint16_t nb_desc, unsigned int socket_id,
+				const struct rte_eth_rxconf *conf,
+				struct rte_mempool *pool,
+				struct gve_rx_queue **rxq_out);
+
+int
+gve_tx_queue_setup_internal(struct rte_eth_dev *dev, uint16_t queue_id,
+			    uint16_t nb_desc, unsigned int socket_id,
+			    const struct rte_eth_txconf *conf,
+			    struct gve_tx_queue **txq_out);
+
+int
+gve_tx_queue_setup_internal_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+				uint16_t nb_desc, unsigned int socket_id,
+				const struct rte_eth_txconf *conf,
+				struct gve_tx_queue **txq_out);
+
 int
 gve_rx_queue_start_dqo(struct rte_eth_dev *dev, uint16_t rx_queue_id);
 
diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 3e4d57c44a..2545f287cd 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -303,10 +303,8 @@ gve_release_rxq_mbufs(struct gve_rx_queue *rxq)
 }
 
 void
-gve_rx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+gve_rx_queue_release_internal(struct gve_rx_queue *q)
 {
-	struct gve_rx_queue *q = dev->data->rx_queues[qid];
-
 	if (!q)
 		return;
 
@@ -322,7 +320,21 @@ gve_rx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
 	rte_memzone_free(q->qres_mz);
 	q->qres = NULL;
 	rte_free(q);
+}
+
+void
+gve_rx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct gve_rx_queue *q = dev->data->rx_queues[qid];
+	struct gve_priv *priv = dev->data->dev_private;
+
+	if (!q)
+		return;
 
+	if (priv->rxq_configs)
+		priv->rxq_configs[qid].allocated = false;
+
+	gve_rx_queue_release_internal(q);
 	dev->data->rx_queues[qid] = NULL;
 }
 
@@ -337,11 +349,15 @@ gve_rx_buf_len_gqi(struct rte_mempool *pool)
 }
 
 int
-gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
-		uint16_t nb_desc, unsigned int socket_id,
-		const struct rte_eth_rxconf *conf, struct rte_mempool *pool)
+gve_rx_queue_setup_internal(struct rte_eth_dev *dev, uint16_t queue_id,
+			    uint16_t nb_desc, unsigned int socket_id,
+			    const struct rte_eth_rxconf *conf,
+			    struct rte_mempool *pool,
+			    struct gve_rx_queue **rxq_out)
 {
 	struct gve_priv *hw = dev->data->dev_private;
+	uint32_t gen = hw->reset_generation & 0x1;
+	char ring_name[RTE_MEMZONE_NAMESIZE];
 	const struct rte_memzone *mz;
 	struct gve_rx_queue *rxq;
 	uint16_t free_thresh;
@@ -368,12 +384,6 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 		return -EINVAL;
 	}
 
-	/* Free memory if needed. */
-	if (dev->data->rx_queues[queue_id]) {
-		gve_rx_queue_release(dev, queue_id);
-		dev->data->rx_queues[queue_id] = NULL;
-	}
-
 	/* Allocate the RX queue data structure. */
 	rxq = rte_zmalloc_socket("gve rxq",
 				 sizeof(struct gve_rx_queue),
@@ -417,7 +427,8 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 		goto err_rxq;
 	}
 
-	mz = rte_eth_dma_zone_reserve(dev, "rx_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rx_ring_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      nb_desc * sizeof(struct gve_rx_desc),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -429,7 +440,8 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->rx_ring_phys_addr = mz->iova;
 	rxq->mz = mz;
 
-	mz = rte_eth_dma_zone_reserve(dev, "gve rx data ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rx_data_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      sizeof(union gve_rx_data_slot) * nb_desc,
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -453,7 +465,8 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 		}
 	}
 
-	mz = rte_eth_dma_zone_reserve(dev, "rxq_res", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rxq_res_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      sizeof(struct gve_queue_resources),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -466,9 +479,9 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 
 	gve_reset_rxq(rxq);
 
-	dev->data->rx_queues[queue_id] = rxq;
-
+	*rxq_out = rxq;
 	return 0;
+
 err_qpl:
 	if (rxq->is_gqi_qpl) {
 		gve_teardown_queue_page_list(hw, rxq->qpl);
@@ -485,6 +498,39 @@ gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
 	return err;
 }
 
+int
+gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id,
+		uint16_t nb_desc, unsigned int socket_id,
+		const struct rte_eth_rxconf *conf, struct rte_mempool *pool)
+{
+	struct gve_priv *hw = dev->data->dev_private;
+	struct gve_rx_queue *rxq;
+	int err;
+
+	/* Free memory if needed. */
+	if (dev->data->rx_queues[queue_id]) {
+		gve_rx_queue_release(dev, queue_id);
+		dev->data->rx_queues[queue_id] = NULL;
+	}
+
+	err = gve_rx_queue_setup_internal(dev, queue_id, nb_desc, socket_id,
+					  conf, pool, &rxq);
+	if (err != 0)
+		return err;
+
+	if (hw->rxq_configs) {
+		hw->rxq_configs[queue_id].nb_descriptors = nb_desc;
+		hw->rxq_configs[queue_id].socket_id = socket_id;
+		hw->rxq_configs[queue_id].conf = *conf;
+		hw->rxq_configs[queue_id].mb_pool = pool;
+		hw->rxq_configs[queue_id].allocated = true;
+	}
+
+	dev->data->rx_queues[queue_id] = rxq;
+
+	return 0;
+}
+
 static int
 gve_rxq_mbufs_alloc(struct gve_rx_queue *rxq)
 {
diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index 3cc8b3f10e..71ebbcebc4 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -333,10 +333,8 @@ gve_release_rxq_mbufs_dqo(struct gve_rx_queue *rxq)
 }
 
 void
-gve_rx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
+gve_rx_queue_release_internal_dqo(struct gve_rx_queue *q)
 {
-	struct gve_rx_queue *q = dev->data->rx_queues[qid];
-
 	if (q == NULL)
 		return;
 
@@ -349,7 +347,21 @@ gve_rx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
 	rte_memzone_free(q->qres_mz);
 	q->qres = NULL;
 	rte_free(q);
+}
+
+void
+gve_rx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct gve_rx_queue *q = dev->data->rx_queues[qid];
+	struct gve_priv *priv = dev->data->dev_private;
+
+	if (q == NULL)
+		return;
+
+	if (priv->rxq_configs)
+		priv->rxq_configs[qid].allocated = false;
 
+	gve_rx_queue_release_internal_dqo(q);
 	dev->data->rx_queues[qid] = NULL;
 }
 
@@ -397,12 +409,15 @@ gve_rx_buf_len_dqo(struct rte_mempool *pool)
 }
 
 int
-gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
-		       uint16_t nb_desc, unsigned int socket_id,
-		       const struct rte_eth_rxconf *conf,
-		       struct rte_mempool *pool)
+gve_rx_queue_setup_internal_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+				uint16_t nb_desc, unsigned int socket_id,
+				const struct rte_eth_rxconf *conf,
+				struct rte_mempool *pool,
+				struct gve_rx_queue **rxq_out)
 {
 	struct gve_priv *hw = dev->data->dev_private;
+	uint32_t gen = hw->reset_generation & 0x1;
+	char ring_name[RTE_MEMZONE_NAMESIZE];
 	const struct rte_memzone *mz;
 	struct gve_rx_queue *rxq;
 	uint16_t free_thresh;
@@ -431,12 +446,6 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 		return -EINVAL;
 	}
 
-	/* Free memory if needed */
-	if (dev->data->rx_queues[queue_id]) {
-		gve_rx_queue_release_dqo(dev, queue_id);
-		dev->data->rx_queues[queue_id] = NULL;
-	}
-
 	/* Allocate the RX queue data structure. */
 	rxq = rte_zmalloc_socket("gve rxq",
 				 sizeof(struct gve_rx_queue),
@@ -506,7 +515,8 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	}
 
 	/* Allocate RX buffer queue */
-	mz = rte_eth_dma_zone_reserve(dev, "rx_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rx_ring_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      nb_desc * sizeof(struct gve_rx_desc_dqo),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -519,7 +529,8 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->mz = mz;
 
 	/* Allocate RX completion queue */
-	mz = rte_eth_dma_zone_reserve(dev, "compl_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rxc_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      nb_desc * sizeof(struct gve_rx_compl_desc_dqo),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -533,7 +544,8 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	rxq->compl_ring_phys_addr = mz->iova;
 	rxq->compl_ring_mz = mz;
 
-	mz = rte_eth_dma_zone_reserve(dev, "rxq_res", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "rxq_res_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      sizeof(struct gve_queue_resources),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -546,8 +558,7 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 
 	gve_reset_rx_ring_state_dqo(rxq);
 
-	dev->data->rx_queues[queue_id] = rxq;
-
+	*rxq_out = rxq;
 	return 0;
 
 free_rxq_cq_mz:
@@ -565,6 +576,40 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	return err;
 }
 
+int
+gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+		       uint16_t nb_desc, unsigned int socket_id,
+		       const struct rte_eth_rxconf *conf,
+		       struct rte_mempool *pool)
+{
+	struct gve_priv *hw = dev->data->dev_private;
+	struct gve_rx_queue *rxq;
+	int err;
+
+	/* Free memory if needed */
+	if (dev->data->rx_queues[queue_id]) {
+		gve_rx_queue_release_dqo(dev, queue_id);
+		dev->data->rx_queues[queue_id] = NULL;
+	}
+
+	err = gve_rx_queue_setup_internal_dqo(dev, queue_id, nb_desc, socket_id,
+					      conf, pool, &rxq);
+	if (err != 0)
+		return err;
+
+	if (hw->rxq_configs) {
+		hw->rxq_configs[queue_id].nb_descriptors = nb_desc;
+		hw->rxq_configs[queue_id].socket_id = socket_id;
+		hw->rxq_configs[queue_id].conf = *conf;
+		hw->rxq_configs[queue_id].mb_pool = pool;
+		hw->rxq_configs[queue_id].allocated = true;
+	}
+
+	dev->data->rx_queues[queue_id] = rxq;
+
+	return 0;
+}
+
 static int
 gve_rxq_mbufs_alloc_dqo(struct gve_rx_queue *rxq)
 {
diff --git a/drivers/net/gve/gve_tx.c b/drivers/net/gve/gve_tx.c
index aa4fba07fd..8ce1560b68 100644
--- a/drivers/net/gve/gve_tx.c
+++ b/drivers/net/gve/gve_tx.c
@@ -599,10 +599,8 @@ gve_release_txq_mbufs(struct gve_tx_queue *txq)
 }
 
 void
-gve_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+gve_tx_queue_release_internal(struct gve_tx_queue *q)
 {
-	struct gve_tx_queue *q = dev->data->tx_queues[qid];
-
 	if (!q)
 		return;
 
@@ -618,15 +616,33 @@ gve_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
 	rte_memzone_free(q->qres_mz);
 	q->qres = NULL;
 	rte_free(q);
+}
+
+void
+gve_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct gve_tx_queue *q = dev->data->tx_queues[qid];
+	struct gve_priv *priv = dev->data->dev_private;
+
+	if (!q)
+		return;
 
+	if (priv->txq_configs)
+		priv->txq_configs[qid].allocated = false;
+
+	gve_tx_queue_release_internal(q);
 	dev->data->tx_queues[qid] = NULL;
 }
 
 int
-gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
-		   unsigned int socket_id, const struct rte_eth_txconf *conf)
+gve_tx_queue_setup_internal(struct rte_eth_dev *dev, uint16_t queue_id,
+			    uint16_t nb_desc, unsigned int socket_id,
+			    const struct rte_eth_txconf *conf,
+			    struct gve_tx_queue **txq_out)
 {
 	struct gve_priv *hw = dev->data->dev_private;
+	uint32_t gen = hw->reset_generation & 0x1;
+	char ring_name[RTE_MEMZONE_NAMESIZE];
 	const struct rte_memzone *mz;
 	struct gve_tx_queue *txq;
 	uint16_t free_thresh;
@@ -639,12 +655,6 @@ gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 		return -EINVAL;
 	}
 
-	/* Free memory if needed. */
-	if (dev->data->tx_queues[queue_id]) {
-		gve_tx_queue_release(dev, queue_id);
-		dev->data->tx_queues[queue_id] = NULL;
-	}
-
 	/* Allocate the TX queue data structure. */
 	txq = rte_zmalloc_socket("gve txq", sizeof(struct gve_tx_queue),
 				 RTE_CACHE_LINE_SIZE, socket_id);
@@ -681,7 +691,8 @@ gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 		goto err_txq;
 	}
 
-	mz = rte_eth_dma_zone_reserve(dev, "tx_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "tx_ring_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      nb_desc * sizeof(union gve_tx_desc),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -714,7 +725,8 @@ gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 		}
 	}
 
-	mz = rte_eth_dma_zone_reserve(dev, "txq_res", queue_id, sizeof(struct gve_queue_resources),
+	snprintf(ring_name, sizeof(ring_name), "txq_res_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id, sizeof(struct gve_queue_resources),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
 		PMD_DRV_LOG(ERR, "Failed to reserve DMA memory for TX resource");
@@ -726,9 +738,9 @@ gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 
 	gve_reset_txq(txq);
 
-	dev->data->tx_queues[queue_id] = txq;
-
+	*txq_out = txq;
 	return 0;
+
 err_qpl:
 	if (txq->is_gqi_qpl) {
 		gve_teardown_queue_page_list(hw, txq->qpl);
@@ -746,6 +758,37 @@ gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 	return err;
 }
 
+int
+gve_tx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
+		   unsigned int socket_id, const struct rte_eth_txconf *conf)
+{
+	struct gve_priv *hw = dev->data->dev_private;
+	struct gve_tx_queue *txq;
+	int err;
+
+	/* Free memory if needed. */
+	if (dev->data->tx_queues[queue_id]) {
+		gve_tx_queue_release(dev, queue_id);
+		dev->data->tx_queues[queue_id] = NULL;
+	}
+
+	err = gve_tx_queue_setup_internal(dev, queue_id, nb_desc, socket_id,
+					  conf, &txq);
+	if (err != 0)
+		return err;
+
+	if (hw->txq_configs) {
+		hw->txq_configs[queue_id].nb_descriptors = nb_desc;
+		hw->txq_configs[queue_id].socket_id = socket_id;
+		hw->txq_configs[queue_id].conf = *conf;
+		hw->txq_configs[queue_id].allocated = true;
+	}
+
+	dev->data->tx_queues[queue_id] = txq;
+
+	return 0;
+}
+
 int
 gve_tx_queue_start(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 {
diff --git a/drivers/net/gve/gve_tx_dqo.c b/drivers/net/gve/gve_tx_dqo.c
index 45559d78ce..6fbae0bc48 100644
--- a/drivers/net/gve/gve_tx_dqo.c
+++ b/drivers/net/gve/gve_tx_dqo.c
@@ -496,10 +496,8 @@ gve_release_txq_mbufs_dqo(struct gve_tx_queue *txq)
 }
 
 void
-gve_tx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
+gve_tx_queue_release_internal_dqo(struct gve_tx_queue *q)
 {
-	struct gve_tx_queue *q = dev->data->tx_queues[qid];
-
 	if (q == NULL)
 		return;
 
@@ -510,7 +508,21 @@ gve_tx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
 	rte_memzone_free(q->qres_mz);
 	q->qres = NULL;
 	rte_free(q);
+}
+
+void
+gve_tx_queue_release_dqo(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct gve_tx_queue *q = dev->data->tx_queues[qid];
+	struct gve_priv *priv = dev->data->dev_private;
+
+	if (q == NULL)
+		return;
 
+	if (priv->txq_configs)
+		priv->txq_configs[qid].allocated = false;
+
+	gve_tx_queue_release_internal_dqo(q);
 	dev->data->tx_queues[qid] = NULL;
 }
 
@@ -583,11 +595,14 @@ gve_reset_tx_ring_state_dqo(struct gve_tx_queue *txq)
 }
 
 int
-gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
-		       uint16_t nb_desc, unsigned int socket_id,
-		       const struct rte_eth_txconf *conf)
+gve_tx_queue_setup_internal_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+				uint16_t nb_desc, unsigned int socket_id,
+				const struct rte_eth_txconf *conf,
+				struct gve_tx_queue **txq_out)
 {
 	struct gve_priv *hw = dev->data->dev_private;
+	uint32_t gen = hw->reset_generation & 0x1;
+	char ring_name[RTE_MEMZONE_NAMESIZE];
 	const struct rte_memzone *mz;
 	struct gve_tx_queue *txq;
 	uint16_t free_thresh;
@@ -610,12 +625,6 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	if (check_tx_thresh_dqo(nb_desc, rs_thresh, free_thresh))
 		return -EINVAL;
 
-	/* Free memory if needed. */
-	if (dev->data->tx_queues[queue_id]) {
-		gve_tx_queue_release_dqo(dev, queue_id);
-		dev->data->tx_queues[queue_id] = NULL;
-	}
-
 	/* Allocate the TX queue data structure. */
 	txq = rte_zmalloc_socket("gve txq",
 				 sizeof(struct gve_tx_queue),
@@ -648,7 +657,8 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	txq->sw_size = sw_size;
 
 	/* Allocate TX hardware ring descriptors. */
-	mz = rte_eth_dma_zone_reserve(dev, "tx_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "tx_ring_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      nb_desc * sizeof(union gve_tx_desc_dqo),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -661,7 +671,8 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	txq->mz = mz;
 
 	/* Allocate TX completion ring descriptors. */
-	mz = rte_eth_dma_zone_reserve(dev, "tx_compl_ring", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "txc_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				       txq->nb_complq_desc * sizeof(struct gve_tx_compl_desc),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -673,7 +684,8 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	txq->compl_ring_phys_addr = mz->iova;
 	txq->compl_ring_mz = mz;
 
-	mz = rte_eth_dma_zone_reserve(dev, "txq_res", queue_id,
+	snprintf(ring_name, sizeof(ring_name), "txq_res_g%u", gen);
+	mz = rte_eth_dma_zone_reserve(dev, ring_name, queue_id,
 				      sizeof(struct gve_queue_resources),
 				      PAGE_SIZE, socket_id);
 	if (mz == NULL) {
@@ -686,8 +698,7 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 
 	gve_reset_tx_ring_state_dqo(txq);
 
-	dev->data->tx_queues[queue_id] = txq;
-
+	*txq_out = txq;
 	return 0;
 
 free_txq_cq_mz:
@@ -701,6 +712,38 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	return err;
 }
 
+int
+gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
+		       uint16_t nb_desc, unsigned int socket_id,
+		       const struct rte_eth_txconf *conf)
+{
+	struct gve_priv *hw = dev->data->dev_private;
+	struct gve_tx_queue *txq;
+	int err;
+
+	/* Free memory if needed. */
+	if (dev->data->tx_queues[queue_id]) {
+		gve_tx_queue_release_dqo(dev, queue_id);
+		dev->data->tx_queues[queue_id] = NULL;
+	}
+
+	err = gve_tx_queue_setup_internal_dqo(dev, queue_id, nb_desc, socket_id,
+					      conf, &txq);
+	if (err != 0)
+		return err;
+
+	if (hw->txq_configs) {
+		hw->txq_configs[queue_id].nb_descriptors = nb_desc;
+		hw->txq_configs[queue_id].socket_id = socket_id;
+		hw->txq_configs[queue_id].conf = *conf;
+		hw->txq_configs[queue_id].allocated = true;
+	}
+
+	dev->data->tx_queues[queue_id] = txq;
+
+	return 0;
+}
+
 int
 gve_tx_queue_start_dqo(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 {
-- 
2.98.0.rc2.307.g244b56dba8-goog


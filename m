Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73B0606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YUGK1M/w
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0A39E40A67;
	Fri, 18 Dec 2026 22:37:21 +0100 (CET)
Received: from mail-pg1-x547.google.com (mail-pg1-x547.google.com
 [IPv6:2607:f8b0:4864:20::547])
 by mails.dpdk.org (Postfix) with ESMTPS id 73F95406AB
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:19 +0100 (CET)
Received: by mail-pg1-x547.google.com with SMTP id
 41be03b00d2f7-ce131c6d29dso2682698a12.1
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629838; x=1798234638; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jMfOsBbtu/2lJ/kwAdMaiRF8UETziclh65At6NA0qI0=;
 b=YUGK1M/w5ySixVADHM4Ry7DX5lY/no+EenD3yR29YfKBkdoT4AP1ddjmcHr7GJtSXI
 j7pNGFN4MJetOwywQtKQ1mZYvMrlqVMcOymSulMzm5ZLj0cxLsbo7ho41wCbL1kRSdY4
 397ejhgqBE2lrpDWVjJB2iDYEaS99FvknkMxp3ehljK4+yr2Qi6jn0pfl5k06x4zF1Ia
 vKi/8lkgOPXHrL/aXQSB8f6C24gmLr5Kj1kB88gfk4kKpxgZxnjQd9tPyPVDZcWSB43D
 BBozAFE/5eWGAKm7OuoLZykO3jMfYcBf8QwYJt7gAtL0L2d4Emm/rHwSjdjUHuF3i1nP
 GlOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629838; x=1798234638;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jMfOsBbtu/2lJ/kwAdMaiRF8UETziclh65At6NA0qI0=;
 b=UzwSZR9cYczq2QCavCBNUAzNJFyndkS2uZPxWPRG+J3k0vfhaU+CALws2/3TA+Owqc
 dkSfn3E0iPX1A+mG6rDehRoPWIpOLjDgSI8W1gjfEduBuMRZLW3k521wHglm+MUqV81Y
 7Kvx2G2H8uc3hifOI/MRLJLvKp47LnHMmht0+w3PYOYNnXnS8dDIvogo8mD7JqZI1z20
 d4e24GcqcAq10VvoPBBBppasOZYg/vsiVRCNKPp4hl7mcLReR72DjPlwI73C6rxyr/Fm
 kRiLHkoV0wq1zp+6p630yx9oIY6EsjAvCOZT7lYCgWeQRs0GORJMWVu/IA4+eU0Ri1dn
 Njnw==
X-Gm-Message-State: AB4q+uH+bxEnowjK1tQe2Ids3jjj5g5I+lQyvDLaWweQozTqJDJQL5LT
 uHtV10rxZ2iDWXx1Gc/EgjhnibMsvlYH1W3RezjSirPHKzifaPEid2ujpVpiqNHlmj1lx5TxEqU
 s7eYhEfCLAu8/6jlMg57KSm4EGA==
X-Received: from pgeh19.prod.google.com ([2002:a05:6a02:53d3:b0:ce1:54dc:cc30])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d0:b0:424:cf70:78a0 with SMTP id
 adf61e73a8af0-42b42209215mr3780812637.1.1797629837749; 
 Fri, 18 Dec 2026 13:37:17 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:45 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-4-jtranoleary@google.com>
Subject: [PATCH v2 03/10] net/gve: add deferred queue memory reclamation
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: joshwash@google.com
Cc: dev@dpdk.org, stephen@networkplumber.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add zombie queue infrastructure to defer freeing retired queue memory
and descriptor rings across resets. This gives concurrent packet burst
workers a grace period before memzones are released, preventing
use-after-free.

A queue is only retired this way after a device reset, which also drops
the device's registration of the queue's page list. Track whether a
page list is still registered and skip the unregister command when a
retired queue is freed, so that it cannot unregister the list its
replacement registered under the same ID.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c | 119 ++++++++++++++++++++++++++++++++---
 drivers/net/gve/gve_ethdev.h |  21 +++++++
 2 files changed, 133 insertions(+), 7 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index ab4e4b1786..e876e46324 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -11,6 +11,7 @@
 #include "rte_ether.h"
 #include "gve_rss.h"
 #include <ethdev_driver.h>
+#include <rte_cycles.h>
 
 static int gve_init_priv(struct gve_priv *priv, bool skip_describe_device);
 static void gve_start_dev_status_polling(struct rte_eth_dev *dev);
@@ -57,6 +58,92 @@ gve_free_txq(struct gve_priv *priv, struct gve_tx_queue *txq)
 		gve_tx_queue_release_internal_dqo(txq);
 }
 
+void
+gve_add_zombie_rx_queue(struct gve_priv *priv, struct gve_rx_queue *rxq)
+{
+	uint16_t queue_id;
+
+	if (!rxq)
+		return;
+
+	queue_id = rxq->queue_id;
+	if (queue_id >= priv->max_nb_rxq)
+		return;
+
+	if (priv->zombie_rx_queues[queue_id])
+		gve_free_rxq(priv, priv->zombie_rx_queues[queue_id]);
+
+	/*
+	 * The reset that retired this queue dropped its page list registration.
+	 * Mark it unregistered so teardown skips unregister_page_list() and
+	 * frees the QPL directly.
+	 */
+	if (rxq->qpl != NULL)
+		rxq->qpl->registered = false;
+
+	priv->zombie_rx_queues[queue_id] = rxq;
+
+	rxq->zombie_retire_time =
+		rte_get_timer_cycles() + (rte_get_timer_hz() * ZOMBIE_QUEUE_TTL_S);
+}
+
+void
+gve_add_zombie_tx_queue(struct gve_priv *priv, struct gve_tx_queue *txq)
+{
+	uint16_t queue_id;
+
+	if (!txq)
+		return;
+
+	queue_id = txq->queue_id;
+	if (queue_id >= priv->max_nb_txq)
+		return;
+
+	if (priv->zombie_tx_queues[queue_id])
+		gve_free_txq(priv, priv->zombie_tx_queues[queue_id]);
+
+	/*
+	 * The reset that retired this queue dropped its page list registration.
+	 * Mark it unregistered so teardown skips unregister_page_list() and
+	 * frees the QPL directly.
+	 */
+	if (txq->qpl != NULL)
+		txq->qpl->registered = false;
+
+	priv->zombie_tx_queues[queue_id] = txq;
+
+	txq->zombie_retire_time =
+		rte_get_timer_cycles() + (rte_get_timer_hz() * ZOMBIE_QUEUE_TTL_S);
+}
+
+void
+gve_clean_zombie_queues(struct gve_priv *priv, bool force)
+{
+	uint64_t now = rte_get_timer_cycles();
+	struct gve_rx_queue *rxq;
+	struct gve_tx_queue *txq;
+	int i;
+
+	if (!priv || !priv->zombie_rx_queues || !priv->zombie_tx_queues)
+		return;
+
+	for (i = 0; i < priv->max_nb_rxq; i++) {
+		rxq = priv->zombie_rx_queues[i];
+		if (rxq && (rxq->zombie_retire_time <= now || force)) {
+			gve_free_rxq(priv, rxq);
+			priv->zombie_rx_queues[i] = NULL;
+		}
+	}
+
+	for (i = 0; i < priv->max_nb_txq; i++) {
+		txq = priv->zombie_tx_queues[i];
+		if (txq && (txq->zombie_retire_time <= now || force)) {
+			gve_free_txq(priv, txq);
+			priv->zombie_tx_queues[i] = NULL;
+		}
+	}
+}
+
 static int
 gve_alloc_using_malloc(void **bufs, uint32_t num_entries)
 {
@@ -211,6 +298,7 @@ gve_setup_queue_page_list(struct gve_priv *priv, uint16_t queue_id, bool is_rx,
 		goto cleanup_qpl;
 	}
 	priv->num_registered_pages += qpl->num_entries;
+	qpl->registered = true;
 	return qpl;
 
 cleanup_qpl:
@@ -225,13 +313,15 @@ gve_teardown_queue_page_list(struct gve_priv *priv,
 	struct gve_process_private *process_priv;
 	int err;
 
-	process_priv = rte_eth_devices[priv->port_id].process_private;
-	err = process_priv->ctrl_ops->unregister_page_list(priv, qpl->id);
-	if (err) {
-		PMD_DRV_LOG(CRIT, "Unable to unregister qpl %d!", qpl->id);
-		return err;
+	if (qpl->registered) {
+		process_priv = rte_eth_devices[priv->port_id].process_private;
+		err = process_priv->ctrl_ops->unregister_page_list(priv, qpl->id);
+		if (err) {
+			PMD_DRV_LOG(CRIT, "Unable to unregister qpl %d!", qpl->id);
+			return err;
+		}
+		priv->num_registered_pages -= qpl->num_entries;
 	}
-	priv->num_registered_pages -= qpl->num_entries;
 	gve_free_queue_page_list(qpl);
 	return 0;
 }
@@ -851,6 +941,12 @@ gve_dev_close(struct rte_eth_dev *dev)
 		gve_teardown_flow_subsystem(priv);
 
 	gve_free_queues(dev);
+	gve_clean_zombie_queues(priv, true);
+	free(priv->zombie_rx_queues);
+	free(priv->zombie_tx_queues);
+	priv->zombie_rx_queues = NULL;
+	priv->zombie_tx_queues = NULL;
+
 	gve_teardown_device_resources(priv);
 	process_priv->ctrl_ops->free_ctrl_plane(priv);
 
@@ -1855,7 +1951,12 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 				   sizeof(struct gve_rxq_config));
 	priv->txq_configs = calloc(priv->max_nb_txq,
 				   sizeof(struct gve_txq_config));
-	if (!priv->rxq_configs || !priv->txq_configs) {
+	priv->zombie_rx_queues = calloc(priv->max_nb_rxq,
+					sizeof(struct gve_rx_queue *));
+	priv->zombie_tx_queues = calloc(priv->max_nb_txq,
+					sizeof(struct gve_tx_queue *));
+	if (!priv->rxq_configs || !priv->txq_configs ||
+	    !priv->zombie_rx_queues || !priv->zombie_tx_queues) {
 		err = -ENOMEM;
 		goto free_queue_configs;
 	}
@@ -1881,6 +1982,10 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 		gve_teardown_flow_subsystem(priv);
 free_queue_configs:
 	if (!skip_describe_device) {
+		free(priv->zombie_tx_queues);
+		priv->zombie_tx_queues = NULL;
+		free(priv->zombie_rx_queues);
+		priv->zombie_rx_queues = NULL;
 		free(priv->txq_configs);
 		priv->txq_configs = NULL;
 		free(priv->rxq_configs);
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index 9c51a90cbf..bd28a01dbf 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -39,6 +39,8 @@
 #define GVE_RX_MIN_BUF_SIZE_GQI		2048
 #define GVE_RX_MAX_BUF_SIZE_GQI		4096
 
+#define ZOMBIE_QUEUE_TTL_S		5
+
 #define GVE_RSS_HASH_KEY_SIZE 40
 #define GVE_RSS_INDIR_SIZE 128
 
@@ -77,6 +79,7 @@ struct gve_queue_page_list {
 		const struct rte_memzone *mz; /* memzone allocated for TX queue */
 		void **qpl_bufs; /* RX qpl-buffer list allocated using malloc*/
 	};
+	bool registered; /* the device holds a registration for this list */
 };
 
 /* A TX desc ring entry */
@@ -201,6 +204,9 @@ struct gve_tx_queue {
 	struct gve_tx_queue *complq;
 
 	uint8_t is_gqi_qpl;
+
+	/* For handling deferred freeing after device reset */
+	uint64_t zombie_retire_time;
 };
 
 struct gve_rx_ctx {
@@ -275,6 +281,9 @@ struct gve_rx_queue {
 	/* the port enabled RTE_ETH_RX_OFFLOAD_SCATTER */
 	bool scatter;
 	bool timestamp_enabled;
+
+	/* For handling deferred freeing after device reset */
+	uint64_t zombie_retire_time;
 };
 
 struct gve_flow {
@@ -383,6 +392,9 @@ struct gve_priv {
 	struct gve_txq_config *txq_configs;
 	uint32_t reset_generation;
 
+	struct gve_rx_queue **zombie_rx_queues;
+	struct gve_tx_queue **zombie_tx_queues;
+
 	struct gve_registers __iomem *reg_bar0; /* see gve_register.h */
 	rte_be32_t __iomem *db_bar; /* "array" of doorbells */
 	struct rte_pci_device *pci_dev;
@@ -672,6 +684,15 @@ gve_tx_queue_release_internal(struct gve_tx_queue *txq);
 void
 gve_tx_queue_release_internal_dqo(struct gve_tx_queue *txq);
 
+void
+gve_add_zombie_rx_queue(struct gve_priv *priv, struct gve_rx_queue *rxq);
+
+void
+gve_add_zombie_tx_queue(struct gve_priv *priv, struct gve_tx_queue *txq);
+
+void
+gve_clean_zombie_queues(struct gve_priv *priv, bool force);
+
 int
 gve_rx_queue_setup_internal(struct rte_eth_dev *dev, uint16_t queue_id,
 			    uint16_t nb_desc, unsigned int socket_id,
-- 
2.98.0.rc2.307.g244b56dba8-goog


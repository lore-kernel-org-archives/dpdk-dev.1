Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F69C606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KxQ7gud9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BD98F40A81;
	Fri, 18 Dec 2026 22:37:27 +0100 (CET)
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com
 [IPv6:2607:f8b0:4864:20::545])
 by mails.dpdk.org (Postfix) with ESMTPS id 508A740A7F
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:26 +0100 (CET)
Received: by mail-pg1-x545.google.com with SMTP id
 41be03b00d2f7-cdb8e8bccdeso1468819a12.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629845; x=1798234645; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=75ck5WeIPYFZa6tASBw9f7zjPAhZgJ/pcpSTpcpJu0s=;
 b=KxQ7gud9pQc3ZKWlxRSSw5Uo/AlmzVTwm25DZ2Vo9JGaqYYgzC23dsqDkRsmx/IEF9
 HWHl8U9uib+mZ1GrD4PsS8XrA/YiRNR83k5LrxG2TwPxKlZEu5uQ2fmfDwNT9NGtBXR9
 7HhXc/fqA1tQifXd5NMlj5qWbFJnM62QTnpVVUcNfTuEdLzOP1fPOjIYACOe1SH0U8KQ
 2WujgHJ/BJFx0AToLsTNyQbtxqCk25iwEsx3Rho5Bqarj838q3H+pCnzv9hVb+VY5kvh
 9BJSRAlMGjXdD7hN3YuTSYcoRAfdw8BTl2YFvPG2PA+F765gbLN8EWQNbDPra+u4v5r1
 G95g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629845; x=1798234645;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=75ck5WeIPYFZa6tASBw9f7zjPAhZgJ/pcpSTpcpJu0s=;
 b=JpPmeINh98cjpgcs6S+aEVe+dWx6DnTeJSGA5cNB0ivTfOQ5Q74QuhqlVQ102TgiTs
 6xmgKuT6Ak9Si/svwiybjIzmuNJ6ky9ngjRm/yXTD/qd64GTRZHa5FHcQtIUzf78fJz6
 p1GRttFsaJG7oFhEZ9P4v9k/YguZb4RTVKw9DBKG5j6UwrmhLyqEhGj1eDz9cjFP+R6n
 OiuVInizxH/oOagjNuqiwFk5OajpJFgEuk2H++5S7fT3LkHtEra4zi77AIesAa8UfexJ
 J1EUrOlxRy34ebIg7KyvtnwKPs+CmTelJ5NSSUFmuwwMfWVezfie44lm9NLtTx3l1KPe
 I/oQ==
X-Gm-Message-State: AB4q+uH9ddQWWjF3Bsqw4pPZRniDN4hJAQG4pFzsfIUPhgyObNQdRE5u
 V+mTR2MWS0pqAEqpzYaExar96XxnZQD3nWwLw1UMJ8mUfh28ZcIDxCRRXhte35PkZnXXqV5IiVq
 5QzVrQ5oYXDT5s5wzg/5qxr2fyg==
X-Received: from pgkf13.prod.google.com ([2002:a63:f74d:0:b0:ce2:e25a:dc2c])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:4593:b0:3e1:bb25:126b with SMTP id
 adf61e73a8af0-429e9490f7amr6680696637.36.1797629844594; 
 Fri, 18 Dec 2026 13:37:24 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:47 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-6-jtranoleary@google.com>
Subject: [PATCH v2 05/10] net/gve: add dedicated mutex for device reset
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: joshwash@google.com, Anatoly Burakov <anatoly.burakov@intel.com>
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

During a proactive device reset, a polling thread may attempt to stop
and start the device outside of the main EAL thread. Guard against
contention by having device start, stop, and reset callbacks acquire
and release the mutex.

RSS and flow rule operations read and update state that a reset frees
or rebuilds, so they take the mutex as well. They use a trylock and
fail with EBUSY while a reset is in progress, rather than block the
caller until the reset has finished.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c    | 117 +++++++++++++++++++++++++++++---
 drivers/net/gve/gve_ethdev.h    |   2 +
 drivers/net/gve/gve_flow_rule.c |  89 +++++++++++++++++++++---
 3 files changed, 189 insertions(+), 19 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 1a1e71b48e..10d5016210 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -606,18 +606,13 @@ gve_rx_check_scatter(struct rte_eth_dev *dev, uint16_t mtu)
 }
 
 static int
-gve_dev_start(struct rte_eth_dev *dev)
+gve_dev_start_locked(struct rte_eth_dev *dev)
 {
 	struct gve_process_private *process_priv = dev->process_private;
 	struct gve_priv *priv = dev->data->dev_private;
 	uint16_t i;
 	int ret;
 
-	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
-		PMD_DRV_LOG(WARNING, "Cannot start device in secondary.");
-		return -EPERM;
-	}
-
 	/* rte_eth_dev_configure() sets the MTU and the Rx offloads without
 	 * calling mtu_set, and keeps Rx queues already set up, so check them
 	 * again and give the device the MTU the check was made against.
@@ -677,6 +672,24 @@ gve_dev_start(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+gve_dev_start(struct rte_eth_dev *dev)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		PMD_DRV_LOG(WARNING, "Cannot start device in secondary.");
+		return -EPERM;
+	}
+
+	pthread_mutex_lock(&priv->reset_lock);
+	ret = gve_dev_start_locked(dev);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return ret;
+}
+
 static void
 gve_read_nic_clock(void *arg)
 {
@@ -783,10 +796,14 @@ gve_dev_stop(struct rte_eth_dev *dev)
 
 	/*
 	 * Block until all polling callbacks have concluded before tearing down
-	 * any device resources.
+	 * any device resources. Do so before trying to acquire the reset lock
+	 * because a polling callback could be invoking a reset which will
+	 * itself try to acquire the lock.
 	 */
 	gve_stop_dev_status_polling(dev);
 
+	pthread_mutex_lock(&priv->reset_lock);
+
 	dev->data->dev_started = 0;
 	dev->data->dev_link.link_status = RTE_ETH_LINK_DOWN;
 
@@ -802,6 +819,8 @@ gve_dev_stop(struct rte_eth_dev *dev)
 	if (gve_is_gqi(dev->data->dev_private))
 		gve_free_stats_report(dev);
 
+	pthread_mutex_unlock(&priv->reset_lock);
+
 	return 0;
 }
 
@@ -964,6 +983,7 @@ gve_dev_close(struct rte_eth_dev *dev)
 
 	pthread_mutex_destroy(&priv->flow_rule_lock);
 	pthread_mutex_destroy(&priv->nic_ts_lock);
+	pthread_mutex_destroy(&priv->reset_lock);
 
 	free(priv->rxq_configs);
 	priv->rxq_configs = NULL;
@@ -992,6 +1012,8 @@ gve_dev_reset(struct rte_eth_dev *dev)
 		return -EPERM;
 	}
 
+	pthread_mutex_lock(&priv->reset_lock);
+
 	/* Tear down all device resources before re-initializing. */
 	if (gve_get_flow_subsystem_ok(priv))
 		gve_teardown_flow_subsystem(priv);
@@ -1011,9 +1033,12 @@ gve_dev_reset(struct rte_eth_dev *dev)
 		PMD_DRV_LOG(ERR,
 			"Failed to re-init device on port %u after reset.",
 			dev->data->port_id);
+		pthread_mutex_unlock(&priv->reset_lock);
 		return err;
 	}
 
+	pthread_mutex_unlock(&priv->reset_lock);
+
 	return 0;
 }
 
@@ -1351,7 +1376,7 @@ gve_xstats_get_names(struct rte_eth_dev *dev,
 }
 
 static int
-gve_rss_hash_update(struct rte_eth_dev *dev,
+gve_rss_hash_update_locked(struct rte_eth_dev *dev,
 			struct rte_eth_rss_conf *rss_conf)
 {
 	struct gve_process_private *process_priv = dev->process_private;
@@ -1427,7 +1452,23 @@ gve_rss_hash_update(struct rte_eth_dev *dev,
 }
 
 static int
-gve_rss_hash_conf_get(struct rte_eth_dev *dev,
+gve_rss_hash_update(struct rte_eth_dev *dev, struct rte_eth_rss_conf *rss_conf)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0)
+		return -err;
+
+	err = gve_rss_hash_update_locked(dev, rss_conf);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
+static int
+gve_rss_hash_conf_get_locked(struct rte_eth_dev *dev,
 			struct rte_eth_rss_conf *rss_conf)
 {
 	struct gve_priv *priv = dev->data->dev_private;
@@ -1458,7 +1499,23 @@ gve_rss_hash_conf_get(struct rte_eth_dev *dev,
 }
 
 static int
-gve_rss_reta_update(struct rte_eth_dev *dev,
+gve_rss_hash_conf_get(struct rte_eth_dev *dev, struct rte_eth_rss_conf *rss_conf)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0)
+		return -err;
+
+	err = gve_rss_hash_conf_get_locked(dev, rss_conf);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
+static int
+gve_rss_reta_update_locked(struct rte_eth_dev *dev,
 	struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
 {
 	struct gve_process_private *process_priv = dev->process_private;
@@ -1511,7 +1568,24 @@ gve_rss_reta_update(struct rte_eth_dev *dev,
 }
 
 static int
-gve_rss_reta_query(struct rte_eth_dev *dev,
+gve_rss_reta_update(struct rte_eth_dev *dev,
+		    struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0)
+		return -err;
+
+	err = gve_rss_reta_update_locked(dev, reta_conf, reta_size);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
+static int
+gve_rss_reta_query_locked(struct rte_eth_dev *dev,
 	struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
 {
 	struct gve_process_private *process_priv = dev->process_private;
@@ -1557,6 +1631,23 @@ gve_rss_reta_query(struct rte_eth_dev *dev,
 	return 0;
 }
 
+static int
+gve_rss_reta_query(struct rte_eth_dev *dev,
+		   struct rte_eth_rss_reta_entry64 *reta_conf, uint16_t reta_size)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0)
+		return -err;
+
+	err = gve_rss_reta_query_locked(dev, reta_conf, reta_size);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
 static int
 gve_flow_ops_get(struct rte_eth_dev *dev, const struct rte_flow_ops **ops)
 {
@@ -2077,8 +2168,11 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 
 	pthread_mutexattr_init(&mutexattr);
 	pthread_mutexattr_setpshared(&mutexattr, PTHREAD_PROCESS_SHARED);
+
 	pthread_mutex_init(&priv->flow_rule_lock, &mutexattr);
 	pthread_mutex_init(&priv->nic_ts_lock, &mutexattr);
+	pthread_mutex_init(&priv->reset_lock, &mutexattr);
+
 	pthread_mutexattr_destroy(&mutexattr);
 
 	priv->mbuf_timestamp_offset = -1;
@@ -2086,6 +2180,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	if (err) {
 		pthread_mutex_destroy(&priv->flow_rule_lock);
 		pthread_mutex_destroy(&priv->nic_ts_lock);
+		pthread_mutex_destroy(&priv->reset_lock);
 		goto free_process_priv;
 	}
 
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index bd28a01dbf..734cecd318 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -395,6 +395,8 @@ struct gve_priv {
 	struct gve_rx_queue **zombie_rx_queues;
 	struct gve_tx_queue **zombie_tx_queues;
 
+	pthread_mutex_t reset_lock;
+
 	struct gve_registers __iomem *reg_bar0; /* see gve_register.h */
 	rte_be32_t __iomem *db_bar; /* "array" of doorbells */
 	struct rte_pci_device *pci_dev;
diff --git a/drivers/net/gve/gve_flow_rule.c b/drivers/net/gve/gve_flow_rule.c
index ae2acca590..4d025b324a 100644
--- a/drivers/net/gve/gve_flow_rule.c
+++ b/drivers/net/gve/gve_flow_rule.c
@@ -680,11 +680,11 @@ gve_free_flow_rules(struct gve_priv *priv)
 }
 
 static struct rte_flow *
-gve_create_flow_rule(struct rte_eth_dev *dev,
-		     const struct rte_flow_attr *attr,
-		     const struct rte_flow_item pattern[],
-		     const struct rte_flow_action actions[],
-		     struct rte_flow_error *error)
+gve_create_flow_rule_locked(struct rte_eth_dev *dev,
+			    const struct rte_flow_attr *attr,
+			    const struct rte_flow_item pattern[],
+			    const struct rte_flow_action actions[],
+			    struct rte_flow_error *error)
 {
 	struct gve_process_private *process_priv = dev->process_private;
 	struct gve_priv *priv = dev->data->dev_private;
@@ -749,9 +749,37 @@ gve_create_flow_rule(struct rte_eth_dev *dev,
 	return NULL;
 }
 
+static struct rte_flow *
+gve_create_flow_rule(struct rte_eth_dev *dev,
+		     const struct rte_flow_attr *attr,
+		     const struct rte_flow_item pattern[],
+		     const struct rte_flow_action actions[],
+		     struct rte_flow_error *error)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	struct rte_flow *flow;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0) {
+		rte_flow_error_set(error, err,
+			RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			err == EBUSY ?
+				"Failed to create flow, device reset in progress." :
+				"Failed to create flow, could not acquire reset lock.");
+		return NULL;
+	}
+
+	flow = gve_create_flow_rule_locked(dev, attr, pattern, actions, error);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return flow;
+}
+
 static int
-gve_destroy_flow_rule(struct rte_eth_dev *dev, struct rte_flow *flow_handle,
-		      struct rte_flow_error *error)
+gve_destroy_flow_rule_locked(struct rte_eth_dev *dev,
+			     struct rte_flow *flow_handle,
+			     struct rte_flow_error *error)
 {
 	struct gve_process_private *process_priv = dev->process_private;
 	struct gve_priv *priv = dev->data->dev_private;
@@ -821,7 +849,30 @@ gve_destroy_flow_rule(struct rte_eth_dev *dev, struct rte_flow *flow_handle,
 }
 
 static int
-gve_flush_flow_rules(struct rte_eth_dev *dev, struct rte_flow_error *error)
+gve_destroy_flow_rule(struct rte_eth_dev *dev, struct rte_flow *flow_handle,
+		      struct rte_flow_error *error)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0) {
+		rte_flow_error_set(error, err,
+			RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			err == EBUSY ?
+				"Failed to destroy flow, device reset in progress." :
+				"Failed to destroy flow, could not acquire reset lock.");
+		return -err;
+	}
+
+	err = gve_destroy_flow_rule_locked(dev, flow_handle, error);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
+static int
+gve_flush_flow_rules_locked(struct rte_eth_dev *dev, struct rte_flow_error *error)
 {
 	struct gve_priv *priv = dev->data->dev_private;
 	int err;
@@ -864,6 +915,28 @@ gve_flush_flow_rules(struct rte_eth_dev *dev, struct rte_flow_error *error)
 	return err;
 }
 
+static int
+gve_flush_flow_rules(struct rte_eth_dev *dev, struct rte_flow_error *error)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	int err;
+
+	err = pthread_mutex_trylock(&priv->reset_lock);
+	if (err != 0) {
+		rte_flow_error_set(error, err,
+			RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			err == EBUSY ?
+				"Failed to flush rules, device reset in progress." :
+				"Failed to flush rules, could not acquire reset lock.");
+		return -err;
+	}
+
+	err = gve_flush_flow_rules_locked(dev, error);
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
 const struct rte_flow_ops gve_flow_ops = {
 	.create = gve_create_flow_rule,
 	.destroy = gve_destroy_flow_rule,
-- 
2.98.0.rc2.307.g244b56dba8-goog


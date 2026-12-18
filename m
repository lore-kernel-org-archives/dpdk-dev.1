Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0D2606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P1+6zevA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 105F7406AB;
	Fri, 18 Dec 2026 22:37:35 +0100 (CET)
Received: from mail-pg1-x548.google.com (mail-pg1-x548.google.com
 [IPv6:2607:f8b0:4864:20::548])
 by mails.dpdk.org (Postfix) with ESMTPS id 2762240B94
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:29 +0100 (CET)
Received: by mail-pg1-x548.google.com with SMTP id
 41be03b00d2f7-cdb8c46e240so1706806a12.1
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629847; x=1798234647; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X/6nQMt5J5x3ZB25jbUI/ZiOyrAgUon7A0r6IhNLEsc=;
 b=P1+6zevAPqkluw+0PaaTrtOvY4lbFgGo3g3+yDK0CIcEZfjT1t7TGuadDMwog7uDe8
 ewWGXRvWqh7NTRdzKpmMDfku867QT53rmnhi2u+N0kSgHc3axKki715dEblzCEv2fe2M
 yVVz7tdQXYP3q8CvWOam5K5vuT7Enom27B2A3fTppmpHKLfJayAr+6vHtINu6Jrhv/bF
 4mMChDNbLCn91MKlWVUyYTwEXBUM3TuCY0rXu5UvWCr0Jmwy6eo4UislvN5Or17F36XY
 5UQWLFOahc1TMTELiqO9Pv+rjV4u7ndDeKsTIoCe6sGnTMcjksKpGbnpE1nYsM3AIqQ5
 vJ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629847; x=1798234647;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X/6nQMt5J5x3ZB25jbUI/ZiOyrAgUon7A0r6IhNLEsc=;
 b=muUlJnN1YTmPHG6sUIY4god7liI/sUTp/nbhb7R2/s1ZMStYFCHK42/Q50Q3C6Iw1p
 mtsH03Qd+ZcthDjS+TkrNIMajBS+BHN8zv9OGaviq0tAiHuQelRJe/UTC/4E+/xPGQmx
 TNLALNzV7gJlNBtO11gxZnq/XdPEpg9yrMikloaksn0G0VxlYmU2IMf78egk8Qvs0UaX
 nYvMsRF958hHEXSyD1oaKheu8RC72SSil0eeSzq3pFf7iQ/UTmMP3gG9f7rwFdZlQKrC
 aqcQleKfAr63TOWaEBboctf/hcnQdE8Exb2BU0ictdglUsHcK8hvLLQGvAAeeqjoC/wF
 o7kQ==
X-Gm-Message-State: AB4q+uFbpRY0/VKsqTe/1nLbB15mDdKsdy5GWt0DwqZRSc5teaFh/trg
 R5WOiMD7CyD95xLIPo3ou9FUO5Qd9s/J+RBOqBf0f5sGQfo4/0lZYDlwz6kmYMo9oRifNvTZGRm
 Xg4yiDJGfvmPWYQ2WHzIAz+I1gg==
X-Received: from pgww20.prod.google.com ([2002:a05:6a02:2c94:b0:ce2:f36e:5b23])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d8a:b0:42b:ed72:42ea with SMTP id
 adf61e73a8af0-42bed7244famr1917815637.38.1797629847432; 
 Fri, 18 Dec 2026 13:37:27 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:48 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-7-jtranoleary@google.com>
Subject: [PATCH v2 06/10] net/gve: keep admin queue lock for the device
 lifetime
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

The admin queue lock is initialized when the admin queue is allocated
and destroyed when it is freed, and the free path does not take it.
That is only safe while the admin queue is freed and reallocated with
no other thread able to issue a command, which will no longer hold once
the driver resets the device from its own thread on a started port.

Initialize the lock once at probe and destroy it at close. Take it
while the admin queue is set up or torn down, and make every command
fail with -ENODEV when the admin queue is not set up, instead of
writing to memory that has been freed.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/base/gve_adminq.c | 62 ++++++++++++++++++++++---------
 drivers/net/gve/gve_ethdev.c      |  3 ++
 drivers/net/gve/gve_ethdev.h      |  2 +-
 3 files changed, 48 insertions(+), 19 deletions(-)

diff --git a/drivers/net/gve/base/gve_adminq.c b/drivers/net/gve/base/gve_adminq.c
index 28b7f94ae2..32ea1b55fa 100644
--- a/drivers/net/gve/base/gve_adminq.c
+++ b/drivers/net/gve/base/gve_adminq.c
@@ -239,12 +239,15 @@ gve_process_device_options(struct gve_priv *priv,
 
 int gve_adminq_alloc(struct gve_priv *priv)
 {
-	pthread_mutexattr_t mutexattr;
 	uint8_t pci_rev_id;
 
+	pthread_mutex_lock(&priv->adminq_lock);
+
 	priv->adminq = gve_alloc_dma_mem(&priv->adminq_dma_mem, PAGE_SIZE);
-	if (unlikely(!priv->adminq))
+	if (unlikely(!priv->adminq)) {
+		pthread_mutex_unlock(&priv->adminq_lock);
 		return -ENOMEM;
+	}
 
 	priv->adminq_mask = (PAGE_SIZE / sizeof(union gve_adminq_command)) - 1;
 	priv->adminq_prod_cnt = 0;
@@ -267,11 +270,6 @@ int gve_adminq_alloc(struct gve_priv *priv)
 
 	priv->adminq_report_nic_timestamp_cnt = 0;
 
-	pthread_mutexattr_init(&mutexattr);
-	pthread_mutexattr_setpshared(&mutexattr, PTHREAD_PROCESS_SHARED);
-	pthread_mutex_init(&priv->adminq_lock, &mutexattr);
-	pthread_mutexattr_destroy(&mutexattr);
-
 	/* Setup Admin queue with the device */
 	rte_pci_read_config(priv->pci_dev, &pci_rev_id, sizeof(pci_rev_id),
 			    RTE_PCI_REVISION_ID);
@@ -290,6 +288,7 @@ int gve_adminq_alloc(struct gve_priv *priv)
 	}
 
 	gve_set_admin_queue_ok(priv);
+	pthread_mutex_unlock(&priv->adminq_lock);
 	return 0;
 }
 
@@ -331,12 +330,14 @@ void gve_adminq_release(struct gve_priv *priv)
 
 void gve_adminq_free(struct gve_priv *priv)
 {
-	if (!gve_get_admin_queue_ok(priv))
-		return;
-	gve_adminq_release(priv);
-	gve_free_dma_mem(&priv->adminq_dma_mem);
-	pthread_mutex_destroy(&priv->adminq_lock);
-	gve_clear_admin_queue_ok(priv);
+	pthread_mutex_lock(&priv->adminq_lock);
+	if (priv->adminq != NULL) {
+		gve_adminq_release(priv);
+		gve_free_dma_mem(&priv->adminq_dma_mem);
+		priv->adminq = NULL;
+		gve_clear_admin_queue_ok(priv);
+	}
+	pthread_mutex_unlock(&priv->adminq_lock);
 }
 
 static void gve_adminq_kick_cmd(struct gve_priv *priv, u32 prod_cnt)
@@ -537,6 +538,20 @@ static int gve_adminq_issue_cmd(struct gve_priv *priv,
 	return 0;
 }
 
+/* Takes the admin queue lock for issuing commands. Fails if the admin queue
+ * is not set up, which is the case while the device is being reset.
+ */
+static int gve_adminq_cmd_lock(struct gve_priv *priv)
+{
+	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		pthread_mutex_unlock(&priv->adminq_lock);
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
 /* This function is not threadsafe - the caller is responsible for any
  * necessary locks.
  * The caller is also responsible for making sure there are no commands
@@ -548,7 +563,10 @@ static int gve_adminq_execute_cmd(struct gve_priv *priv,
 	u32 tail, head;
 	int err;
 
-	pthread_mutex_lock(&priv->adminq_lock);
+	err = gve_adminq_cmd_lock(priv);
+	if (err)
+		return err;
+
 	tail = ioread32be(&priv->reg_bar0->adminq_event_counter);
 	head = priv->adminq_prod_cnt;
 	if (tail != head) {
@@ -749,7 +767,9 @@ int gve_adminq_create_tx_queues(struct gve_priv *priv, u32 num_queues)
 	int err;
 	u32 i;
 
-	pthread_mutex_lock(&priv->adminq_lock);
+	err = gve_adminq_cmd_lock(priv);
+	if (err)
+		return err;
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_create_tx_queue(priv, i);
@@ -808,7 +828,9 @@ int gve_adminq_create_rx_queues(struct gve_priv *priv, u32 num_queues)
 	int err;
 	u32 i;
 
-	pthread_mutex_lock(&priv->adminq_lock);
+	err = gve_adminq_cmd_lock(priv);
+	if (err)
+		return err;
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_create_rx_queue(priv, i);
@@ -846,7 +868,9 @@ int gve_adminq_destroy_tx_queues(struct gve_priv *priv, u32 num_queues)
 	int err;
 	u32 i;
 
-	pthread_mutex_lock(&priv->adminq_lock);
+	err = gve_adminq_cmd_lock(priv);
+	if (err)
+		return err;
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_destroy_tx_queue(priv, i);
@@ -884,7 +908,9 @@ int gve_adminq_destroy_rx_queues(struct gve_priv *priv, u32 num_queues)
 	int err;
 	u32 i;
 
-	pthread_mutex_lock(&priv->adminq_lock);
+	err = gve_adminq_cmd_lock(priv);
+	if (err)
+		return err;
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_destroy_rx_queue(priv, i);
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 10d5016210..be1577d2a4 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -984,6 +984,7 @@ gve_dev_close(struct rte_eth_dev *dev)
 	pthread_mutex_destroy(&priv->flow_rule_lock);
 	pthread_mutex_destroy(&priv->nic_ts_lock);
 	pthread_mutex_destroy(&priv->reset_lock);
+	pthread_mutex_destroy(&priv->adminq_lock);
 
 	free(priv->rxq_configs);
 	priv->rxq_configs = NULL;
@@ -2172,6 +2173,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	pthread_mutex_init(&priv->flow_rule_lock, &mutexattr);
 	pthread_mutex_init(&priv->nic_ts_lock, &mutexattr);
 	pthread_mutex_init(&priv->reset_lock, &mutexattr);
+	pthread_mutex_init(&priv->adminq_lock, &mutexattr);
 
 	pthread_mutexattr_destroy(&mutexattr);
 
@@ -2181,6 +2183,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 		pthread_mutex_destroy(&priv->flow_rule_lock);
 		pthread_mutex_destroy(&priv->nic_ts_lock);
 		pthread_mutex_destroy(&priv->reset_lock);
+		pthread_mutex_destroy(&priv->adminq_lock);
 		goto free_process_priv;
 	}
 
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index 734cecd318..485ec6697f 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -438,7 +438,7 @@ struct gve_priv {
 	struct gve_tx_queue **txqs;
 	struct gve_rx_queue **rxqs;
 
-	pthread_mutex_t adminq_lock; /* Protects AdminQ command execution */
+	pthread_mutex_t adminq_lock; /* Protects AdminQ commands, setup and teardown */
 	uint32_t stats_report_len;
 	const struct rte_memzone *stats_report_mem;
 	uint16_t stats_start_idx; /* start index of array of stats written by NIC */
-- 
2.98.0.rc2.307.g244b56dba8-goog


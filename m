Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BAA606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FJtb1XMx
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7932B40214;
	Tue, 22 Dec 2026 01:15:29 +0100 (CET)
Received: from mail-pg1-x548.google.com (mail-pg1-x548.google.com
 [IPv6:2607:f8b0:4864:20::548])
 by mails.dpdk.org (Postfix) with ESMTPS id BB7B6401ED
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:26 +0100 (CET)
Received: by mail-pg1-x548.google.com with SMTP id
 41be03b00d2f7-cd5ca3840c5so240906a12.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898525; x=1798503325; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1ocBufzLqn1vktYWIjTdH8+kgUDerHLO0P2LCRNuWwA=;
 b=FJtb1XMxp6E9mkdnT2RDvpIjDShUBce8ggqPpNOaamlN600Qyv+iD0Y9Tlaynbq8Lo
 T6JTvmLgYAoTR4i4SfleubzB8nJGo4fqEPmgSz27w8hMJfcG8CCUKPAOJOu28C9eSgfm
 SjAB87OTe2VXMcVucO6Obmy77qwkXZfR2Sa4HCRvR701vbj9N+juuDM9sI2+D8C+0Os0
 K/D9xq87nRSMeBDFma42o1dVPVOPQgaZloTc87GjbXjjnuNCwbm6LKr0gq1p1ElkSN4T
 ziuCh+0eR4G01ua6eOa3CvRHGxR4g9GJX2UF1aog8Y8OuyvLqQl8k9ibrUI8h+9M0jp4
 O0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898525; x=1798503325;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1ocBufzLqn1vktYWIjTdH8+kgUDerHLO0P2LCRNuWwA=;
 b=j1Ee4qp5RJ73r5NEIQa6Y2fwBX1LpKb72J6oE7Mx/zgGl/vG7oU04oxNsojN95IEcw
 iwizwCMqpgR+iOZkehXWCG7cbIHomKEZqXqiiKRKwsuLs0ApbOPKkdrkFdbtBUkOFYHW
 jczrJLUuJ2ela7yxEVuLfTyetAJKQYWK6XDI5Mx3FELD+Rx9Wgq+04s00/o746r4mVR6
 jIpTPT9Kjjn4LWlGkFB2dNbXvNRWr6GYOjRw9Awj4Ci7nB0mMzsnL/SfIrzOJCEFJh2t
 epGPpRRucd+MHgbp2XGdCjl+JaosRJD0nvxlu38qLGPpxH4UwyBGNCe0zmcQRffhfmcM
 unVA==
X-Gm-Message-State: AB4q+uFJg+PTbG14fUULs1qGaKiL/frOd9VupyHJmw+FsD9Gkn05jmtl
 joKQiPOi58tur1cN3xA54z7PZSq1SexVr5iwhjzkfX7rs34q7w8t0WMXCWc335nOzRHVjLU5kcp
 5PmfvQmdYJr3Pc7EKhtYOAsd4/CRK80PNvZ0CcgBTl7Hsys8k2ZyJCdm52H7uNZd5NYz7c+qGgE
 toblN6I2S3yT7MZY5j+Gvp/5HR0451ZeJx9mQ+I6tiCSt0pVE5PQ==
X-Received: from pgbx25-n1.prod.google.com
 ([2002:a05:6a02:63d9:10b0:ce4:3632:253a])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:e293:b0:41b:ec83:f423 with SMTP id
 adf61e73a8af0-430df6d0f3amr322515637.37.1797898524890; 
 Mon, 21 Dec 2026 16:15:24 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:06 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-7-jtranoleary@google.com>
Subject: [PATCH v3 06/10] net/gve: keep admin queue lock for the device
 lifetime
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
 drivers/net/gve/base/gve_adminq.c | 48 ++++++++++++++++++++++---------
 drivers/net/gve/gve_ethdev.c      |  3 ++
 drivers/net/gve/gve_ethdev.h      |  2 +-
 3 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/drivers/net/gve/base/gve_adminq.c b/drivers/net/gve/base/gve_adminq.c
index 28b7f94ae2..525ed1f3cd 100644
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
@@ -549,6 +550,11 @@ static int gve_adminq_execute_cmd(struct gve_priv *priv,
 	int err;
 
 	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		err = -ENODEV;
+		goto unlock_and_return;
+	}
+
 	tail = ioread32be(&priv->reg_bar0->adminq_event_counter);
 	head = priv->adminq_prod_cnt;
 	if (tail != head) {
@@ -750,6 +756,10 @@ int gve_adminq_create_tx_queues(struct gve_priv *priv, u32 num_queues)
 	u32 i;
 
 	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		err = -ENODEV;
+		goto unlock_and_return;
+	}
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_create_tx_queue(priv, i);
@@ -809,6 +819,10 @@ int gve_adminq_create_rx_queues(struct gve_priv *priv, u32 num_queues)
 	u32 i;
 
 	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		err = -ENODEV;
+		goto unlock_and_return;
+	}
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_create_rx_queue(priv, i);
@@ -847,6 +861,10 @@ int gve_adminq_destroy_tx_queues(struct gve_priv *priv, u32 num_queues)
 	u32 i;
 
 	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		err = -ENODEV;
+		goto unlock_and_return;
+	}
 
 	for (i = 0; i < num_queues; i++) {
 		err = gve_adminq_destroy_tx_queue(priv, i);
@@ -885,6 +903,10 @@ int gve_adminq_destroy_rx_queues(struct gve_priv *priv, u32 num_queues)
 	u32 i;
 
 	pthread_mutex_lock(&priv->adminq_lock);
+	if (unlikely(priv->adminq == NULL)) {
+		err = -ENODEV;
+		goto unlock_and_return;
+	}
 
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


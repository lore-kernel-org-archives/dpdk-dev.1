Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FF8606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6cZj4by
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 870214023B;
	Tue, 22 Dec 2026 01:15:33 +0100 (CET)
Received: from mail-pj1-x1046.google.com (mail-pj1-x1046.google.com
 [IPv6:2607:f8b0:4864:20::1046])
 by mails.dpdk.org (Postfix) with ESMTPS id 77F2740230
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:31 +0100 (CET)
Received: by mail-pj1-x1046.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso177145a91.1
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898530; x=1798503330; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m2lEd3SOmhrTsdDKddv2S25DJQRbR9l2xCtLul4V0vg=;
 b=o6cZj4bymWntq0zGK1laHhm8vfGMXzHq8lSyPju9evbDDGfOlvyJmVWFrAmRrdnNlW
 1IRx0HsogzYW8Yw33MQwDM8xH7C62ZysLph0ymjqdkfkmcXSGtnRDIasZyvlFTPfctRA
 +lLXJ1vczFBoYLJFIxGmlE/EUX1NbasUQZvIYcsCSF5CKy0CYEDsTwXHQQtuUEJmXWbQ
 ZUmHFRSQOQqT6JXApvqiJlt8cVusNLoCLPqt7EoujMnDdOJ5oZktrZPfL9eZ1MKnoaW3
 SYlV7KgEx5rKKNz6bfKUv8ZI4QTmz8KCW7QHx3umrS9MmTo6Uzlga5wPcEEjKuHxksp3
 17jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898530; x=1798503330;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m2lEd3SOmhrTsdDKddv2S25DJQRbR9l2xCtLul4V0vg=;
 b=jt6gT9XBeMxu1TTl244FCqgN6acb6wsv4envQpdAKF3wrTVJuRyloQm/qELEs+VAp1
 e5nGUjL8bAqUb2dW1gjUGk8XECkE5bO507YISDA7ukEUZsS/ZoxliwtBBx8tgg5qiaUP
 gYAeAfTqMwvroCb+VBWk/4oS3Q4CSkcJJegWp7gmn/qMAkec6Pgd06Hp7IYmn92YNiIi
 TDKVXKn+my6nyfXoHrK+eCg1OU6+qsZ3FavFeWC1k40JJxIPQu5E6njni5BvCPZPGkNy
 f/zBGCEF5jtFaId9DxdGX3LHqf2ifqLdd6BQBPm+t/6q+NaMzwzfUXtGkmn0okdu4ztP
 m82Q==
X-Gm-Message-State: AB4q+uEYmFHV6wA1B3LHZGWprKKZWMhfUt/ZTirf4vUmThHeP1egODjM
 Fkt8m2WnnS6WS80PV1QeV1zywEL63tEzzdGQ+ah1Rb0iOhzqiTy8Tt+6stJEdz4KZvZ3ouxbNu7
 diuvXOBjsEQSx9t8JC5ud8sveo+46A/p5IKlBB+ur2f5JT84XF9tZHt/3e0g4ELeEUEosqcXhHs
 eNvsrcj/o5vVTLju5KlZG/YviCC1yyCLWjBpAR5HAIicRvskiDjg==
X-Received: from pjbbt8.prod.google.com ([2002:a17:90a:f008:b0:3b3:ffa7:30c9])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:588d:b0:3bb:8bdf:e2fb with SMTP id
 98e67ed59e1d1-3bbbb48b497mr383665a91.13.1797898529541; 
 Mon, 21 Dec 2026 16:15:29 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:09 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-10-jtranoleary@google.com>
Subject: [PATCH v3 09/10] net/gve: remove unused device reset parameter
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

With device reset updated to reuse allocated device resources,
gve_init_priv is now only called during initial device probe with
skip_describe_device set to false. Remove the unused skip_describe_device
parameter and its associated conditional branches.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index d1c1535c8f..95d563f5e2 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -2393,7 +2393,7 @@ static const struct gve_ctrl_ops gve_adminq_ops = {
 };
 
 static int
-gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
+gve_init_priv(struct gve_priv *priv)
 {
 	struct gve_process_private *process_priv;
 	int num_ntfy;
@@ -2407,9 +2407,6 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 		return err;
 	}
 
-	if (skip_describe_device)
-		goto setup_device;
-
 	/* Set default descriptor counts */
 	gve_set_default_ring_size_bounds(priv);
 
@@ -2465,7 +2462,6 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 		goto free_queue_configs;
 	}
 
-setup_device:
 	if (process_priv->ctrl_ops->query_rss != NULL)
 		priv->rss_cache_dirty = true;
 	if (priv->max_flow_rules) {
@@ -2488,16 +2484,14 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 	if (gve_get_flow_subsystem_ok(priv))
 		gve_teardown_flow_subsystem(priv);
 free_queue_configs:
-	if (!skip_describe_device) {
-		free(priv->zombie_tx_queues);
-		priv->zombie_tx_queues = NULL;
-		free(priv->zombie_rx_queues);
-		priv->zombie_rx_queues = NULL;
-		free(priv->txq_configs);
-		priv->txq_configs = NULL;
-		free(priv->rxq_configs);
-		priv->rxq_configs = NULL;
-	}
+	free(priv->zombie_tx_queues);
+	priv->zombie_tx_queues = NULL;
+	free(priv->zombie_rx_queues);
+	priv->zombie_rx_queues = NULL;
+	free(priv->txq_configs);
+	priv->txq_configs = NULL;
+	free(priv->rxq_configs);
+	priv->rxq_configs = NULL;
 free_ctrl_plane:
 	process_priv->ctrl_ops->free_ctrl_plane(priv);
 	gve_free_device_resources(priv);
@@ -2572,7 +2566,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	pthread_mutexattr_destroy(&mutexattr);
 
 	priv->mbuf_timestamp_offset = -1;
-	err = gve_init_priv(priv, false);
+	err = gve_init_priv(priv);
 	if (err) {
 		pthread_mutex_destroy(&priv->flow_rule_lock);
 		pthread_mutex_destroy(&priv->nic_ts_lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog


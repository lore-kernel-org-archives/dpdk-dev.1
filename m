Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F2C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNndQ4E3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2350F42E49;
	Fri, 11 Dec 2026 20:30:33 +0100 (CET)
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by mails.dpdk.org (Postfix) with ESMTPS id 26A1E42E6F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:31 +0100 (CET)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-57eac2a0602so1512550b6e.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017430; x=1797622230; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W9W9UpbObnGqjX+5XqIpbIFp4WYN4VC5vFeenruEcKM=;
 b=hNndQ4E3NrFcq/TPuCnGlE6ADVwY7VhCy8bU8uJwW12M6FWQ1ckLTDTsMlPG5VNeQn
 yhSO33m+aJypbIaWzJeLPImk3/quLiQKQN+cHVyOr6OJ9cxYXez09yCxcs9vwu0QRytH
 Xi7y0EuoRzHz4BOuLfeA6/NIZOs1nr88eL/fZUhK3NxGpMD6gCTB+1AdR+hJpEFRCfSB
 V8FwKbONAVsL66FZBf6npL4nKEkmIzw2/zr+F5rfNM8FGbgo3m+EpuuIwNk5Su4LRYxO
 7qo01by1yFVoMCjHkctw1CX0AivDokOPEy1n4OJGvOHCS2srMyLaP5gqL4ilcK9OQ7DG
 wfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017430; x=1797622230;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W9W9UpbObnGqjX+5XqIpbIFp4WYN4VC5vFeenruEcKM=;
 b=efBwHbF5B1xlieTuZMSJbbZl1n8rqA6D4X09yQeH3+mKE5llxwW4+qsWmATHtnLkE6
 mzY9uRGycs/Xjkux3To6fqj4IEZ8EPughgwR08BO9I4dpr+sNhxKPwXYDmivmMFLmB5h
 Qxv9T5xxHH4EBNc5uvy034852e2pIA0IseF/awFAxJq8aze7zj6bdlWA/2bOGeLLGmns
 gVEVKwIrDL+TUM5WVxWmSmZVzl0mYh7h99szReF9vkYBTFihBvDqq0hFT5QKDVrMwsgK
 ys4lx7puRxzDFGhH8Lh7cEy7R3N/+QlMwPHRxvrFetq+Q0R8gvhfYVSSQzdTnyLhgKih
 SlxQ==
X-Gm-Message-State: APuU4Z/x91kTpna48wPXrpg/ENogkrr6GSVKQGHi2nX37/iU0G5tURW6
 pQzhanfJCLnvrAgaMdtiUMxekgYJH3X4SLjHxKi4QR3/Cj642cCHlLpD6KqT6OlTir5QbJC/zcL
 CitkDwA5Ng9hM7A==
X-Received: from ilbek9-n2.prod.google.com
 ([2002:a05:6e02:4f09:20b0:549:52c2:90f7])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:30aa:b0:564:4d77:7051 with SMTP id
 5614622812f47-57fc62ede88mr4210427b6e.26.1797017429702; 
 Fri, 11 Dec 2026 11:30:29 -0800 (PST)
Date: Fri, 11 Dec 2026 11:30:01 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-10-joshwash@google.com>
Subject: [PATCH v2 09/12] net/gve: properly handle RSS realloc failures
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>,
 Jeroen de Borst <jeroendb@google.com>, Rushil Gupta <rushilg@google.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com, stable@dpdk.org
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jasper Tran O'Leary <jtranoleary@google.com>

Updating the cached private RSS configuration overwrites the key and
redirection table pointers directly with the reallocation result and
updates metadata sizes before allocations succeed. If reallocation fails
under memory pressure, the previous buffers are leaked and the cached
configuration retains NULL pointers alongside non-zero sizes, causing
subsequent RSS queries or updates to dereference NULL.

Move private RSS cache management out of gve_adminq_configure_rss() into
a wrapper in gve_ethdev.c so the base AdminQ helper only sends the
device command. Pre-allocate the replacement cache with
gve_init_rss_config() before issuing the AdminQ command, and transfer
ownership into priv->rss_config via gve_update_priv_rss_config() only
after the command succeeds, eliminating rte_realloc() and ensuring a
failed allocation never leaves the cache corrupted or out of sync with
the device. Also propagate gve_init_rss_config_from_priv() failure in
gve_dev_configure().

Fixes: d6ac6f456398 ("net/gve: add RSS helpers")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v2:
- Zero gve_rss_conf up front and clean up via gve_free_rss_config() on
  allocation failure in gve_init_rss_config().
---
 drivers/net/gve/base/gve_adminq.c |  6 +--
 drivers/net/gve/gve_ethdev.c      | 41 +++++++++++++++++-
 drivers/net/gve/gve_rss.c         | 70 +++++++------------------------
 drivers/net/gve/gve_rss.h         |  7 ++--
 4 files changed, 61 insertions(+), 63 deletions(-)

diff --git a/drivers/net/gve/base/gve_adminq.c b/drivers/net/gve/base/gve_adminq.c
index 893763f3a3..d077c40b9a 100644
--- a/drivers/net/gve/base/gve_adminq.c
+++ b/drivers/net/gve/base/gve_adminq.c
@@ -8,7 +8,6 @@
 #include "../gve_ethdev.h"
 #include "gve_adminq.h"
 #include "gve_register.h"
-#include "gve_rss.h"
 
 #define GVE_MAX_ADMINQ_RELEASE_CHECK	500
 #define GVE_ADMINQ_SLEEP_LEN		20
@@ -1244,7 +1243,8 @@ int gve_adminq_configure_rss(struct gve_priv *priv,
 	int err = 0;
 	int i;
 
-	if (!rss_config->indir_size || !rss_config->key_size)
+	if (!rss_config || !rss_config->indir_size || !rss_config->key_size ||
+	    !rss_config->indir || !rss_config->key)
 		return -EINVAL;
 
 	indir = gve_alloc_dma_mem(&indirection_table_dma_mem,
@@ -1278,8 +1278,6 @@ int gve_adminq_configure_rss(struct gve_priv *priv,
 	};
 
 	err = gve_adminq_execute_cmd(priv, &cmd);
-	if (err == 0)
-		gve_update_priv_rss_config(priv, rss_config);
 
 out:
 	if (indir)
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index f27932aa89..dcb270d269 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -275,7 +275,10 @@ gve_dev_configure(struct rte_eth_dev *dev)
 		if (err == 0) {
 			struct gve_rss_config update_reta_config;
 
-			gve_init_rss_config_from_priv(priv, &update_reta_config);
+			err = gve_init_rss_config_from_priv(priv, &update_reta_config);
+			if (err != 0)
+				return err;
+
 			gve_generate_rss_reta(dev, &update_reta_config);
 
 			err = process_priv->ctrl_ops->configure_rss(priv, &update_reta_config);
@@ -1707,6 +1710,40 @@ gve_adminq_get_device_properties(struct gve_priv *priv)
 	return gve_adminq_describe_device(priv);
 }
 
+static int
+gve_configure_rss_adminq(struct gve_priv *priv,
+			 struct gve_rss_config *rss_config)
+{
+	struct gve_rss_config new_cache = {0};
+	int err;
+
+	if (priv == NULL || rss_config == NULL ||
+	    rss_config->key_size == 0 || rss_config->key == NULL ||
+	    rss_config->indir_size == 0 || rss_config->indir == NULL)
+		return -EINVAL;
+
+	err = gve_init_rss_config(&new_cache, rss_config->key_size,
+				  rss_config->indir_size);
+	if (err != 0)
+		return err;
+
+	err = gve_adminq_configure_rss(priv, rss_config);
+	if (err != 0) {
+		gve_free_rss_config(&new_cache);
+		return err;
+	}
+
+	new_cache.hash_types = rss_config->hash_types;
+	new_cache.alg = rss_config->alg;
+	memcpy(new_cache.key, rss_config->key,
+	       (size_t)rss_config->key_size * sizeof(*new_cache.key));
+	memcpy(new_cache.indir, rss_config->indir,
+	       (size_t)rss_config->indir_size * sizeof(*new_cache.indir));
+
+	gve_update_priv_rss_config(priv, &new_cache);
+	return 0;
+}
+
 static const struct gve_ctrl_ops gve_adminq_ops = {
 	.init_ctrl_plane = gve_adminq_alloc,
 	.free_ctrl_plane = gve_adminq_free,
@@ -1718,7 +1755,7 @@ static const struct gve_ctrl_ops gve_adminq_ops = {
 	.create_rx_queues = gve_adminq_create_rx_queues,
 	.destroy_rx_queues = gve_adminq_destroy_rx_queues,
 	.report_link_speed = gve_adminq_report_link_speed,
-	.configure_rss = gve_adminq_configure_rss,
+	.configure_rss = gve_configure_rss_adminq,
 	.add_flow_rule = gve_adminq_add_flow_rule,
 	.del_flow_rule = gve_adminq_del_flow_rule,
 	.reset_flow_rules = gve_adminq_reset_flow_rules,
diff --git a/drivers/net/gve/gve_rss.c b/drivers/net/gve/gve_rss.c
index 691ec6dab1..63607a125e 100644
--- a/drivers/net/gve/gve_rss.c
+++ b/drivers/net/gve/gve_rss.c
@@ -22,30 +22,27 @@ int
 gve_init_rss_config(struct gve_rss_config *gve_rss_conf,
 		uint16_t key_size, uint16_t indir_size)
 {
-	int err;
-
-	gve_rss_conf->alg = GVE_RSS_HASH_TOEPLITZ;
+	memset(gve_rss_conf, 0, sizeof(*gve_rss_conf));
 
-	gve_rss_conf->key_size = key_size;
 	gve_rss_conf->key = rte_zmalloc("rss key",
 		key_size * sizeof(*gve_rss_conf->key),
 		RTE_CACHE_LINE_SIZE);
 	if (!gve_rss_conf->key)
 		return -ENOMEM;
 
-	gve_rss_conf->indir_size = indir_size;
 	gve_rss_conf->indir = rte_zmalloc("rss reta",
 		indir_size * sizeof(*gve_rss_conf->indir),
 		RTE_CACHE_LINE_SIZE);
 	if (!gve_rss_conf->indir) {
-		err = -ENOMEM;
-		goto err_with_key;
+		gve_free_rss_config(gve_rss_conf);
+		return -ENOMEM;
 	}
 
+	gve_rss_conf->alg = GVE_RSS_HASH_TOEPLITZ;
+	gve_rss_conf->key_size = key_size;
+	gve_rss_conf->indir_size = indir_size;
+
 	return 0;
-err_with_key:
-	rte_free(gve_rss_conf->key);
-	return err;
 }
 
 int
@@ -75,53 +72,18 @@ gve_free_rss_config(struct gve_rss_config *gve_rss_conf)
 	memset(gve_rss_conf, 0, sizeof(*gve_rss_conf));
 }
 
-int
-gve_update_priv_rss_config(struct gve_priv *priv, struct gve_rss_config *config)
+void
+gve_update_priv_rss_config(struct gve_priv *priv,
+			   struct gve_rss_config *new_config)
 {
-	struct gve_rss_config *priv_config = &priv->rss_config;
-	int key_bytes, indir_bytes;
-
-	if (!config)
-		return -EINVAL;
-	if (config->key_size == 0 || !config->key)
-		return -EINVAL;
-	if (config->indir_size == 0 || !config->indir)
-		return -EINVAL;
-
-	priv_config->hash_types = config->hash_types;
-	priv_config->alg = config->alg;
-
-	priv_config->key_size = config->key_size;
-	key_bytes = priv_config->key_size * sizeof(*priv_config->key);
-	if (!priv_config->key)
-		priv_config->key = rte_zmalloc("priv rss key", key_bytes,
-			RTE_CACHE_LINE_SIZE);
-	else
-		priv_config->key = rte_realloc(priv_config->key, key_bytes,
-			RTE_CACHE_LINE_SIZE);
-	if (!priv_config->key)
-		return -ENOMEM;
-
-	priv_config->indir_size = config->indir_size;
-	indir_bytes = priv_config->indir_size * sizeof(*priv_config->indir);
-	if (!priv_config->indir)
-		priv_config->indir = rte_zmalloc("priv rss reta", indir_bytes,
-			RTE_CACHE_LINE_SIZE);
-	else
-		priv_config->indir = rte_realloc(priv_config->indir,
-			indir_bytes, RTE_CACHE_LINE_SIZE);
-
-	if (!priv_config->indir)
-		return -ENOMEM;
-
-	memcpy(priv_config->indir, config->indir,
-		config->indir_size * sizeof(*priv_config->indir));
-	memcpy(priv_config->key, config->key,
-		config->key_size * sizeof(*priv_config->key));
+	if (priv == NULL || new_config == NULL ||
+	    new_config == &priv->rss_config)
+		return;
 
+	gve_free_rss_config(&priv->rss_config);
+	priv->rss_config = *new_config;
+	memset(new_config, 0, sizeof(*new_config));
 	priv->rss_cache_dirty = false;
-
-	return 0;
 }
 
 int
diff --git a/drivers/net/gve/gve_rss.h b/drivers/net/gve/gve_rss.h
index 64ac0514b9..aef92d1f16 100644
--- a/drivers/net/gve/gve_rss.h
+++ b/drivers/net/gve/gve_rss.h
@@ -56,11 +56,12 @@ void
 gve_free_rss_config(struct gve_rss_config *gve_rss_conf);
 
 /**
- * Updates the rss_config stored in `priv` with the contents of `config`.
+ * Updates the rss_config stored in `priv` by taking ownership of the
+ * buffers in `new_config` and clearing `new_config`. This cannot fail.
  */
-int
+void
 gve_update_priv_rss_config(struct gve_priv *priv,
-			   struct gve_rss_config *config);
+			   struct gve_rss_config *new_config);
 
 /**
  * Updates the RSS key stored in `gve_rss_conf`. It is prioritized as follows:
-- 
2.56.1.987.g2ec0ab4260-goog


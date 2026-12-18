Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5032606A32F
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KkiuMMnP
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D496A40DCE;
	Fri, 18 Dec 2026 22:37:38 +0100 (CET)
Received: from mail-pl1-x647.google.com (mail-pl1-x647.google.com
 [IPv6:2607:f8b0:4864:20::647])
 by mails.dpdk.org (Postfix) with ESMTPS id 9522440A8B
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:35 +0100 (CET)
Received: by mail-pl1-x647.google.com with SMTP id
 d9443c01a7336-2f5319947d3so35712795ad.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629854; x=1798234654; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nFdm4Dyyu6cWNbmi/in1GZGvp/qOKt1ZwWfjMMoq3a0=;
 b=KkiuMMnPjDgYdKVsR7Zuv2sBWcL4CZjstnDzV8gJxDuX1WnnHwFk4h4VErk8lckElt
 5qsubdo+hNaKno9Mdxz5Azgeyiyo4QLY079Nrt90AgdsRokS2riMZAe1iZFZwc0GKyyR
 +Z5zH0Ej06hjRJMZPRiLuV7Q1u98YnhKZRd2eUIO2K4cZ7a1ffD3xBwYN1SPhPfRi2xd
 o3KbaR3KTiOjKvEYSYHkmVqR4Vrw0K74VDG0jr770vxihbdlaMI+KUUe6CYP/rsMGwJ5
 yBXpV+Xbt9jMstC1qCagBbv4bXuQtgpH/ZF5ywnPS7zgi5LzSEnV9LtXThFm/hhXvpfr
 mp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629854; x=1798234654;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nFdm4Dyyu6cWNbmi/in1GZGvp/qOKt1ZwWfjMMoq3a0=;
 b=q2shdJ7/SAoZhPvqXTz6DEosUTQtnndcGzqeRIxJbRg4SU7vfBHeVLiLibpdE5m7/3
 pchqhrHK30I1Q6c3bAw2X8CVW46OKkHFMcc5FZbEWffRgZKSbmcZjG2YDvSN5xhBUojC
 81coSF+3brKXH3c7GJthHV7ytfxYR71pm4NssH61ZZV6uJFAj5+7t6QlQUCzj7loWcmL
 9aH7N+d2NvXedyO3yU0PurSMQGXa2C6ZIUd/JY6IUROJGTELZv6RcSMOW48uR6BehJof
 yVu2snQafiPBfrS1dPLccfRNOdDxtf8niK5+vf4r+5ihNNrvAva/Cx3zmLSIdpKEx6KS
 Xm8Q==
X-Gm-Message-State: AB4q+uHvwCk3abBtD2WX6ljDZQuvX7JbzsaFtUuivkY5YFrpW4og0kRm
 UuWlQuXCG8kysuwGVr8ODIhdLSNqEYM+mXlWZ+jLRMRL4QmKLE79fjJVyLdNYqAiNvbqUOgD2u/
 f0cDa4upgU/Y+QLjv1mnB9dl0HA==
X-Received: from plbld8.prod.google.com ([2002:a17:902:fac8:b0:2ef:d472:e87e])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d98c:b0:2ed:3d74:b640 with SMTP id
 d9443c01a7336-2f548ffdb4fmr56370925ad.59.1797629853726; 
 Fri, 18 Dec 2026 13:37:33 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:51 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-10-jtranoleary@google.com>
Subject: [PATCH v2 09/10] net/gve: remove unused device reset parameter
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
index 1296ead411..956e8cc06b 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -2388,7 +2388,7 @@ static const struct gve_ctrl_ops gve_adminq_ops = {
 };
 
 static int
-gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
+gve_init_priv(struct gve_priv *priv)
 {
 	struct gve_process_private *process_priv;
 	int num_ntfy;
@@ -2402,9 +2402,6 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 		return err;
 	}
 
-	if (skip_describe_device)
-		goto setup_device;
-
 	/* Set default descriptor counts */
 	gve_set_default_ring_size_bounds(priv);
 
@@ -2460,7 +2457,6 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 		goto free_queue_configs;
 	}
 
-setup_device:
 	if (process_priv->ctrl_ops->query_rss != NULL)
 		priv->rss_cache_dirty = true;
 	if (priv->max_flow_rules) {
@@ -2483,16 +2479,14 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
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
@@ -2567,7 +2561,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	pthread_mutexattr_destroy(&mutexattr);
 
 	priv->mbuf_timestamp_offset = -1;
-	err = gve_init_priv(priv, false);
+	err = gve_init_priv(priv);
 	if (err) {
 		pthread_mutex_destroy(&priv->flow_rule_lock);
 		pthread_mutex_destroy(&priv->nic_ts_lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog


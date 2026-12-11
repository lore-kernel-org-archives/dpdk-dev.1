Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13AC606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JY6cxUCu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1AD2E42E37;
	Fri, 11 Dec 2026 20:30:31 +0100 (CET)
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mails.dpdk.org (Postfix) with ESMTPS id B06F042E79
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:28 +0100 (CET)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-862a5ad18d0so1177514a34.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017427; x=1797622227; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5xO8lDgJX5/JVGbXXtbrvVTwq/wCnVdn2FcIRPWLgdM=;
 b=JY6cxUCu5fFGsiHUB8MssCRyUmJvnVOiOAOeeZ7jQML2u6MrzHqCmlc7frC+mQfLf5
 r1HcgUW3wfl06LWyWB4050FAhv/wjc1i19lRJemEfqKTEgS4K5d2Zn6g9MiDzhaVDfKk
 xZNpMQw5ZMRTNy63VDMCaIaxebFrJcgDKAOKmq0E6Q6v8osajlQupfHojQBHXrrIr2mj
 PoWKjMgD3G0VLob40fYMTVG/8Bzy6sE3P4XPoEmt2qvYwub/95RlcMjvVQuzrvKH5mI6
 7OapfK02LB8v6JgiPmty0rTjpb5v3NDwp6QOmcdeND6ONHYRkEYeu21hEDZPmZC7WoiC
 x+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017427; x=1797622227;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5xO8lDgJX5/JVGbXXtbrvVTwq/wCnVdn2FcIRPWLgdM=;
 b=GaGhQw2Wmb6vFi8CgAuCbxdKMWfnJHdzp46AV2w5I2bNA6ctqHzLHUDxoGQaP7w3FE
 JSwqwVcHJdSFHR3b/3EjNg8W7SyjFwEwoAzF++tXnQSUyJ4JqpL2PZO2BBenJExr54Wd
 BsdGX6TAnziq4iHDj7pImLRQc62uJ/2HQr1NKNjdo6bifUpJhpHn3YPlXQrFbfF50VPA
 eP9plNocBC8wGOxMYd7o143IacIzLXd1uMwe2N8RbwL/14IRRjnuHtWCN8BXvV46xaRZ
 uSyRHLSkhsjFDNuwMOPV8pdZ1KdTdt8l7os8MHk56Hp1OJ7CKY38Pssf9ZWjzYLnXQJu
 f3bg==
X-Gm-Message-State: APuU4Z8Yf3/GIvRBVkEQvz6xWAnlIjFYJuSJkHpuPsj9Xv1o0J1O4LYO
 kZZPQX0brrvyc7n1doeBH0BwbQKDQwxE4AtYy441du0Xl6FNLM7UwLSTfQCBw8JJTx8Q+A/+LJG
 WvGZKgHQWlK6kpw==
X-Received: from jacp18-n2.prod.google.com
 ([2002:a05:6638:e192:20b0:622:25db:6489])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1925:b0:574:6f37:6727 with SMTP id
 5614622812f47-57fc5e73378mr4629118b6e.3.1797017427339; 
 Fri, 11 Dec 2026 11:30:27 -0800 (PST)
Date: Fri, 11 Dec 2026 11:30:00 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-9-joshwash@google.com>
Subject: [PATCH v2 08/12] net/gve: reject non-power-of-2 ring sizes on DQO
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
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

Both DQO RX and TX datapaths wrap ring indices by bitmasking with one
less than the ring size, and the hardware specification requires all
descriptor, buffer, and completion rings to be power-of-2 sized. While
GQI queue setup enforces this requirement, DQO RX and TX queue setup
omit the check.

Fix DQO RX and TX queue setup by rejecting non-power-of-2 descriptor
counts. Also validate TX descriptor thresholds before releasing an
existing queue or allocating queue state so invalid thresholds do not
leak memory.

Fixes: 1dc00f4fc74b ("net/gve: add Rx queue setup for DQO")
Fixes: a14d391c7d99 ("net/gve: add Tx queue setup for DQO")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_rx_dqo.c |  7 +++++++
 drivers/net/gve/gve_tx_dqo.c | 23 +++++++++++++++--------
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index bb94a5c7d5..067dc95c06 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -368,6 +368,13 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	uint16_t rx_buf_len;
 	int err = 0;
 
+	/* Ring size is required to be a power of two. */
+	if (!rte_is_power_of_2(nb_desc)) {
+		PMD_DRV_LOG(ERR, "Invalid ring size %u. GVE ring size must be a power of 2.",
+			    nb_desc);
+		return -EINVAL;
+	}
+
 	/* Without Rx scatter support on DQO, each Rx buffer must fit any
 	 * incoming frame up to the device maximum MTU.
 	 */
diff --git a/drivers/net/gve/gve_tx_dqo.c b/drivers/net/gve/gve_tx_dqo.c
index db432fd2f6..45559d78ce 100644
--- a/drivers/net/gve/gve_tx_dqo.c
+++ b/drivers/net/gve/gve_tx_dqo.c
@@ -595,6 +595,21 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 	uint16_t sw_size;
 	int err = 0;
 
+	/* Ring size is required to be a power of two. */
+	if (!rte_is_power_of_2(nb_desc)) {
+		PMD_DRV_LOG(ERR, "Invalid ring size %u. GVE ring size must be a power of 2.",
+			    nb_desc);
+		return -EINVAL;
+	}
+
+	/* need to check free_thresh here */
+	free_thresh = conf->tx_free_thresh ?
+			conf->tx_free_thresh : GVE_DEFAULT_TX_FREE_THRESH;
+	rs_thresh = conf->tx_rs_thresh ?
+			conf->tx_rs_thresh : GVE_DEFAULT_TX_RS_THRESH;
+	if (check_tx_thresh_dqo(nb_desc, rs_thresh, free_thresh))
+		return -EINVAL;
+
 	/* Free memory if needed. */
 	if (dev->data->tx_queues[queue_id]) {
 		gve_tx_queue_release_dqo(dev, queue_id);
@@ -610,14 +625,6 @@ gve_tx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
 		return -ENOMEM;
 	}
 
-	/* need to check free_thresh here */
-	free_thresh = conf->tx_free_thresh ?
-			conf->tx_free_thresh : GVE_DEFAULT_TX_FREE_THRESH;
-	rs_thresh = conf->tx_rs_thresh ?
-			conf->tx_rs_thresh : GVE_DEFAULT_TX_RS_THRESH;
-	if (check_tx_thresh_dqo(nb_desc, rs_thresh, free_thresh))
-		return -EINVAL;
-
 	txq->nb_tx_desc = nb_desc;
 	txq->nb_complq_desc = nb_desc * DQO_TX_MULTIPLIER;
 	txq->free_thresh = free_thresh;
-- 
2.56.1.987.g2ec0ab4260-goog


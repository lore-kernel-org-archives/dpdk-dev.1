Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4994E606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dvETaCCo
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5E040401DB;
	Tue, 22 Dec 2026 01:15:30 +0100 (CET)
Received: from mail-pg1-x547.google.com (mail-pg1-x547.google.com
 [IPv6:2607:f8b0:4864:20::547])
 by mails.dpdk.org (Postfix) with ESMTPS id 3A78A401FA
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:28 +0100 (CET)
Received: by mail-pg1-x547.google.com with SMTP id
 41be03b00d2f7-ce3ca4adf02so97212a12.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898527; x=1798503327; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zAYwkJYp5fK+zecRHIOss84eo9U8gCC2/DLxH8dqt6Y=;
 b=dvETaCCoDhs4Q+VbyAV6XEL2OCCBkd32bUtCVuLqb/LlY2zB2FXS/bMCEOY5X+VuZz
 pe8TgdeRnP43jswR++UZHAvTrLhExC9AfymRj5b0t4XT7dp1ccepamo0WBMWo1MAGbmR
 waIjxxFxiT2y3MQFZopIFz8uOgXbXFpyw5QWiNZbFkD59P8M/GugLTE/ilNwX+uKWU8s
 S1pw2x3gC+O2NUbkut5gbgBw2nXjUQJ1iufvUHkmH96Uwygh+2XXeQPKdrpGhWfgvX6l
 xNqiKYS0fpuzTxXYwPNvm/jAmYt+7Y8AnlQtoNup7Y93SzLSa9r94l2dDCmO+lITyzRD
 /h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898527; x=1798503327;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zAYwkJYp5fK+zecRHIOss84eo9U8gCC2/DLxH8dqt6Y=;
 b=yXRLHYk5NNaISkMCWWxRFn/chN1OHuF3Xf6mdd8OT48pb9O3tyZNtyYKCjSEaSgFde
 e/mVZ72oeigvPdENX0QiZWmIGxl/rE6rACy31NzWeyyLfO1fC84NirxUwHNtu/drgf1w
 5PP4kYna5Scp24aq2GrwTG8tbqpFWHVtj87fLZ7UAeYElV0qcLcf2Z9k0Up6TKKDXvS7
 XGyc+7j9WjaHYFUvPL7TeB/zxrXT7qRSBbvpQNvANBD8FpEcCjItAA91FDvZmkZAVkBh
 HqeQS7OVKexApK+hGWqk2PcCZhJpSMkmA+MKaIu2jyuNrqrb70djqPoPSePpVtCOl//w
 CRVw==
X-Gm-Message-State: AB4q+uFOzxysEB2dZDBFTzMpHs8gJIMqfYyz4CS848gstq47uNbSOHJL
 3Y4Lh2sepOZBviXlv76pe2z5uWM1r0A+EJzw5MAeCkJllfubYi5my4dnDnow7Cm4SP3gQaP1gnv
 rjbacJg3WIL99S58q2MqnFevTi8XnU1WAa6KPCeWBmhXP91gvSSVuWlUgjexaBwAlFXHjOujOdW
 1q8Nbe8A6BNj1/waOO0TZkjdcaqwqIaNlLCIeMl79cRtcHStU4bw==
X-Received: from pgpa7.prod.google.com ([2002:a65:6047:0:b0:ce1:7655:9260])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8216:b0:42d:2b03:e7e3 with SMTP id
 adf61e73a8af0-430de2ede0dmr237967637.80.1797898526371; 
 Mon, 21 Dec 2026 16:15:26 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:07 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-8-jtranoleary@google.com>
Subject: [PATCH v3 07/10] net/gve: add check for device reset to AQ ctrl ops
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

Refactor the check for the device needing a reset into a control plane
operation so that future control plane backends can provide their own
implementation.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c | 14 +++++++++++---
 drivers/net/gve/gve_ethdev.h |  1 +
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index be1577d2a4..af3e134287 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -1869,14 +1869,14 @@ gve_set_default_ring_size_bounds(struct gve_priv *priv)
 static void
 gve_check_device_status(void *arg)
 {
+	struct gve_process_private *process_priv;
 	struct rte_eth_dev *dev = arg;
 	struct gve_priv *priv = dev->data->dev_private;
-	uint32_t dev_status;
 	int ret;
 
-	dev_status = ioread32be(&priv->reg_bar0->device_status);
+	process_priv = rte_eth_devices[priv->port_id].process_private;
 
-	if (dev_status & GVE_DEVICE_STATUS_RESET_MASK) {
+	if (process_priv->ctrl_ops->check_device_needs_reset(priv)) {
 		PMD_DRV_LOG(INFO,
 			"Device on port %u requests a reset. Stopping device status polling.",
 			dev->data->port_id);
@@ -1975,9 +1975,17 @@ gve_configure_rss_adminq(struct gve_priv *priv,
 	return 0;
 }
 
+static bool
+gve_adminq_check_device_needs_reset(struct gve_priv *priv)
+{
+	uint32_t dev_status = ioread32be(&priv->reg_bar0->device_status);
+	return (dev_status & GVE_DEVICE_STATUS_RESET_MASK) != 0;
+}
+
 static const struct gve_ctrl_ops gve_adminq_ops = {
 	.init_ctrl_plane = gve_adminq_alloc,
 	.free_ctrl_plane = gve_adminq_free,
+	.check_device_needs_reset = gve_adminq_check_device_needs_reset,
 	.get_device_properties = gve_adminq_get_device_properties,
 	.get_ptype_map = gve_adminq_get_ptype_map_dqo,
 	.get_interrupt_dbs = gve_adminq_configure_device_resources,
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index 485ec6697f..f46ce4f8ef 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -319,6 +319,7 @@ struct gve_txq_config {
 struct gve_ctrl_ops {
 	int (*init_ctrl_plane)(struct gve_priv *priv);
 	void (*free_ctrl_plane)(struct gve_priv *priv);
+	bool (*check_device_needs_reset)(struct gve_priv *priv);
 	int (*get_device_properties)(struct gve_priv *priv);
 	int (*get_ptype_map)(struct gve_priv *priv);
 	int (*get_interrupt_dbs)(struct gve_priv *priv);
-- 
2.98.0.rc2.307.g244b56dba8-goog


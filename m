Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF05606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ijaE5fPA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D6C0840B92;
	Fri, 18 Dec 2026 22:37:35 +0100 (CET)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by mails.dpdk.org (Postfix) with ESMTPS id 705D140260
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:31 +0100 (CET)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so1802295a91.2
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629850; x=1798234650; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zAYwkJYp5fK+zecRHIOss84eo9U8gCC2/DLxH8dqt6Y=;
 b=ijaE5fPAdmEDV111wiGzvi+4LgLPrHGzdySvErDpUZ3a+KJq2PrRlzdx0G3+qY5UFx
 C3oZMDtW7qI4IQRzMIR8tE3wNKYqEQAiXp+34EPNWXh5pz91xJNwwc0nEJkwmJLRoKll
 6XBvvngGfMJR7w2Ej2PxzukOdDuW2yR8+uv3UTajON/Rlrw0ipB6LRosFCfU7zTp1+b0
 n9tf+kchmXMShTNo/0SeGKXZv8BDHl703FZuIO5rE1QREyQ+hekWWi3IrNcfinr2bTHC
 ZEW3qlRIUw9iP1l+e57xefNdJT0jkagq23UpMIebZhmgrDZ1wv0eHYgvM3flDCSomeUI
 P8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629850; x=1798234650;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zAYwkJYp5fK+zecRHIOss84eo9U8gCC2/DLxH8dqt6Y=;
 b=cwq5mCIB0Mpqf2ifVLqJnoka9gjCw3voBAkg4plA2wtBW2D5U/XRaxpgceIeFi69qL
 N/egV8bnZPzHBWBGzWHDFC3YPEiF3CXB+W9qbxUFRY4mCICprNv9EgalkkScFRnNY126
 DP0Yj9JKrOHrTvZwqIPyZ47wmJZcjOk6b/tvF34JzV4EJ666xeXA2qfxg+VghmiA64BA
 ujoXxiHXQPt5QoL9zuyRsIAppjZZUDUtQT/R9UiBtz0NjMkei4512zPYajBx+fWNhJS0
 X/M3qAJnWVNkbm/ElkaVeJjt5IB/lI5MeFfL7XJjiyIgH70yGDbHmjC9S0I/6fsDG5bK
 cWwA==
X-Gm-Message-State: AB4q+uG30Hpk01WeU+C5Ivyvn9IYpOeVspjbzIOBymY0zd7JBOqS8vL/
 ETIRl5eMYrQ+6a+X6ywclN4Xq9v72ORIA4BDDtQ5vAB19lV0c2TE/iCMthMW0DfgFfQyyVe1vVM
 3Ov1jORwIbjO+l2rzAOmWllZW8g==
X-Received: from pfkk16.prod.google.com ([2002:aa7:90d0:0:b0:8ef:f6b9:7e7c])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2784:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b9701f98bfmr5523051a91.10.1797629849746; 
 Fri, 18 Dec 2026 13:37:29 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:49 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-8-jtranoleary@google.com>
Subject: [PATCH v2 07/10] net/gve: add check for device reset to AQ ctrl ops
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


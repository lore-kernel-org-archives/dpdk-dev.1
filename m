Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E12606A338
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EYGjs6Au
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6F93140231;
	Tue, 15 Dec 2026 08:49:25 +0100 (CET)
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mails.dpdk.org (Postfix) with ESMTPS id 4CEC2401E2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:23 +0100 (CET)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8643c9b5b74so309598a34.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320962; x=1797925762; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MCW365kUjnZRz6AodSMmQyNcVGsAdRzEvSoK4VAl8gs=;
 b=EYGjs6Au9fnrPVfyvmEyWEv/iXWlMx0NE7Bpaf4KRwrQV8Z5eCAS0YuUPbwjs6nmu6
 wX4Xq6d8MSwWPk9gSHxe4XWKSeXr0YHis6/Pk/a0QOGaO4XQQwkmen3DlWgcMnsiEuOt
 DkPW+Bq5YBRfJo+GTQDkOwUBtbkoJ0oK8vqSa7z7l2axGNQVNxpy+x7FOl+OtLeeJSsy
 LJX6dK7xPYwsOidLj5cDwMbG7R6TofrO7ivZ2dS9Wz94xHh/yuAckPR3csJOcec/4E60
 nNejI3PmXA+CEF445yufLYSU6CvMg7ZV1rdt26+do2DhqKNXr8F+JhTbQTCmsyXr7+ph
 5wUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320962; x=1797925762;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCW365kUjnZRz6AodSMmQyNcVGsAdRzEvSoK4VAl8gs=;
 b=R5MLeUcdCWIb/ZtXqa+fkhQ4yS5H9NnbDrvHrkgS5T2pqtkOTLSb9hcqQ60I7zZtEY
 LuCTdi6XM5T2kbdYob43wH6stcNt7c3/6dpu7LhQi2ZgujmmfB7R2xQeYSixEreGXERK
 8FWfu8o2VcXkDjzF9NebAUnhSeDV8JQeGQ3OtjLYBb+slbXNs31qpXAedJOuK4SU4cr5
 RDwwC8MPoMC5u7WeQcSuLDZR0w2To49r13KXcY31peyowAU39lrqRb/vQv9ISwi7ody1
 o8UtQVznoDo//oqxjWaVyB8yxzH97AcSlkXII2oPb3dJOgGzCNiQ2M98lVty4/3ooAnR
 jpFA==
X-Gm-Message-State: APuU4Z/fiwowIaTqfPjFZKAQACwnoJJ0ijnYw9Db5mlQ+szMxsTfrAJ8
 XJBaYQLyneqvtKfOkK+hai51AhyLrmAdh2jOmyKPR0KMyKzKfabUnAtxi9BKs9SVy8KdECVYBqm
 vD88KwTZp8xNxdA==
X-Received: from iokk11-n2.prod.google.com
 ([2002:a05:6602:830b:20b0:9c4:1f4b:e117])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2cd:20b0:716:cf77:fa7d with SMTP id
 006d021491bc7-71dfa156feemr720876eaf.43.1797320961972; 
 Mon, 14 Dec 2026 23:49:21 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:54 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-9-joshwash@google.com>
Subject: [PATCH v3 08/12] net/gve: reject non-power-of-2 ring sizes on DQO
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Jeroen de Borst <jeroendb@google.com>, Rushil Gupta <rushilg@google.com>
Cc: dev@dpdk.org, "Jasper Tran O'Leary" <jtranoleary@google.com>,
 stable@dpdk.org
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
index 1c0c417176..171d060886 100644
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
 	/* Without Rx scatter support on DQO, each Rx buffer must fit the
 	 * configured port MTU. Larger frames delivered by the device are
 	 * dropped in the Rx datapath.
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


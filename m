Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FD8606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QAm3TsGr
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0606540DDA;
	Fri,  4 Dec 2026 00:27:01 +0100 (CET)
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com
 [209.85.161.71])
 by mails.dpdk.org (Postfix) with ESMTPS id E347340DDA
 for <dev@dpdk.org>; Fri,  4 Dec 2026 00:26:59 +0100 (CET)
Received: by mail-oo1-f71.google.com with SMTP id
 006d021491bc7-7170f8d912aso320544eaf.3
 for <dev@dpdk.org>; Thu, 03 Dec 2026 15:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796340419; x=1796945219; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9sgWghFp+oET/NJ7P5P+diXbQ0MSlK2lybHuVNOTFNg=;
 b=QAm3TsGrVfGwRlFpBGLyVZl6EwO5ESUXrakyv1/NrGzN7UPkpQ/XUelEfEvbE44AVj
 zLifD2xVrR/EEFhEeAVLxT8+dONj2iGCdgN40Ri66aW68IVcpI86s5m8NrLVTMq3VJH1
 zcAqRf7ujKwJ1eS6/IK+7p3Tt+alxHJUWDa5hHGVPXXqq6Ulhmf0VKo/mPBFN0v3ZGlO
 OVpUZVgPfycFNVkTje/009ZkMtJM6dedcWPfFPhlyxzFcNgdzuYEgl9tOtghQaz+J8dZ
 yJe3N1bD9q62DzUzlufqWpmOQdeQS2Sz09RDQz31UWWYjIsYEtlx65mzZWP1AygwfJpK
 9Zfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340419; x=1796945219;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9sgWghFp+oET/NJ7P5P+diXbQ0MSlK2lybHuVNOTFNg=;
 b=cNG6yYSXBQNnOy/hckEU8HCxgxN1inYsk9y6eT2lq+ul7HCIb38i5kQZIwgBPsxsR7
 KATQJJj5QVCAJA6yQGsy6nbKZRbnC64/cDmAWrshxEwyOifeqAySPItV4nTd1rBPjQBK
 hizzc8BDWNZERxMkvWMe4jvFmmwIPlgw4+M6zDnjM9a4n9FMELNcYZmq4yQvxmhi/UTp
 9KJtk37uEE0JI+re8z6HmeImGxy/E2SoRyIkCjZUUoazUgYZdTbouAJ/c1vNHjl1W8u1
 Zm608/vMkrHy2L+TarUs0uLKHLF7W7HQLoAABvOkR8dlQE58C12X1GqP4gWlNLA6U9/H
 +BRg==
X-Gm-Message-State: APuU4Z8wVg66TiRxz0m34kVfOFW4RIVMqr4ftg55OHQ8/4YVpYx7LedR
 cHgMtsadGPe5qMjj5KBz01T5Yax3eO6yG5rVbncH0ueDPRx1leOZhZeAfYlW3hc4QBYAuB9T590
 R6KUF4LPgMeIbDg==
X-Received: from jatm8.prod.google.com ([2002:a05:6638:2608:b0:621:aeff:7855])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1355:b0:71a:faaa:7f3 with SMTP id
 006d021491bc7-71bf21ac50fmr164050eaf.58.1796340418397; 
 Thu, 03 Dec 2026 15:26:58 -0800 (PST)
Date: Thu,  3 Dec 2026 15:26:31 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203232637.1044501-9-joshwash@google.com>
Subject: [PATCH 08/12] net/gve: reject non-power-of-2 ring sizes on DQO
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
index 0d6665307b..c4fe9692a7 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -358,6 +358,13 @@ gve_rx_queue_setup_dqo(struct rte_eth_dev *dev, uint16_t queue_id,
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
2.56.1.915.g69d5ec7298-goog


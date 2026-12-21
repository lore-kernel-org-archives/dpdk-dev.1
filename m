Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695B3606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 15:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=VgNLudDa
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 18436401B6;
	Mon, 21 Dec 2026 16:57:36 +0100 (CET)
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by mails.dpdk.org (Postfix) with ESMTPS id B3D6E4002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:57:34 +0100 (CET)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so1445963f8f.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 07:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=6wind.com; s=google; t=1797868654; x=1798473454; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rSZdVIgTekJgUv5rZpYxmewyvb+Wc+Tdn3ASvskuZAw=;
 b=VgNLudDaXlLn6RLY125yBUrG7OKTX4sqBlDgFi+jkx8KXnCZraZjGYF8diBka2dvdD
 a/qzRG74LyhZPtXJOh4FOIghFumIbBl4CPvXAcuYIXPio9tE+W2jxQD1gK6KC6sKnj8H
 e/D21c33zZ9Q/ePodVpMS2q5MsrNN2STCsT0nBq8bSDp9fcXe+BUaCXcUWh2NSmy794Y
 6jFu8SLVN1rZVEr9WoCEvwnyK+76hQCWGgtIWn2Nkr64ls1hH5drrMC5Q8/n+I/UdtJY
 GGDRnQ0YT1x/hAyIZcT1rB86VOG+eLxIjO9ueccBoFhNEwil89MsTDUz5YdlJ6Gelicw
 qNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797868654; x=1798473454;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rSZdVIgTekJgUv5rZpYxmewyvb+Wc+Tdn3ASvskuZAw=;
 b=uGwfIrp6R9nJT4LiCY+ANW7lqGyjWzLZllK3Ko57ydpbQCl1tSmOZCptaDaDrjyxua
 fZ9VrhfOUnsXTrCz7LeOjYuCo0DvV7c/r062nsPzLUwpzrAsLlke1tg2eHffA4OoAFek
 8deHF38+ZmqsY9jE62byJeMKjFt9elTAt35IO5xU3M/Q7UUXMUyqAyF2x/R+bHJilZnO
 aDO31lWK8PGfbuaJ5XfTxXDw6Bi2nWLKqgoNfWfLwGrxd7qRjmHyw2k8XrpZMknuTSeR
 DFqO9RfV8nVlr/rtoZtiBkoz5eM5BmY+s/1Sj2zGw5r5D8ltB76ZWjFzAgyfpL4mZlOQ
 RDqw==
X-Gm-Message-State: AB4q+uG/V4soY0p6SdjDo8pBg/SzlX7kmVncs2qv1QZCNHW+9pdOt9mR
 HZW1JJXYj/99oLS0skOGb9a2CWfWT4Cn9UmhUiBAFrrv9xPEa7OrIlwOMsDa3Wy7gt4=
X-Gm-Gg: AZFdTZdf67sybiin4cCPuqUNC6k/16WVlhx2+K6zYt1tdI2/2n7OvcSdVILv2ajMMhM
 tcfmuzgNHRJivlBUyPhbPq1IY+RYdnSKIXjbj9MeyXECNsNIILYruLUOcAWgzox/1+lcgFw3oog
 V2b1jJvQmmDhy2e59ypbhKnAXidsf+0zTW8nb3UzgUvcRqVtCr+1AhM062DEQV5lTL5eKCjEd1S
 Mg1s/pGZArLRUa1y6pqK7M0Zp3C2wKm8UEsNfRQsmAU8bsByCxIiLwHt20gg9mEP5tEKHr9z0Qd
 HbTyK5t1CBOwjET5cLy/G/oI0X9dOdZCXH5m2TdJ4etW+ajMGCjP18oQpTeltaj0wvn5LNlG+b+
 KoF4BUqZzOZi+P085zVEi26P54bSSY8OSZjKZdaxAmpIqGf928Ch7yuF4NGLnri+thHaL982gGm
 KOe4uxCEt9j60Mt55PZqF5ej9hBKANDnTz2YlZ3BtNYLgVshekNNoIxzjPeQvp12ovY/g3ZQvD0
 ECKfY0D7M+VAEESDnZSBeNpOTPUm1wY8aX6ZXj22OxDbr1crjtY92pBFGJDZ5mClTMQC2mTprUh
 LlK7BR5xiyLQzap8mDATA8lMdrEuk2srlyKTaucOQgENTv1k+r9yBdMyrm2TkKZRQoy8d6Y=
X-Received: by 2002:a05:6000:2f86:b0:4ef:855a:4eb2 with SMTP id
 ffacd0b85a97d-4ef855a5054mr9738763f8f.2.1797868654191; 
 Mon, 21 Dec 2026 07:57:34 -0800 (PST)
Received: from dokken.dev.6wind.com ([185.13.181.2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm17096566f8f.59.2026.12.21.07.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 07:57:33 -0800 (PST)
From: Maxime Gouin <maxime.gouin@6wind.com>
To: shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH v2] net/ena: create Tx queues before Rx queues on start
Date: Mon, 21 Dec 2026 16:56:39 +0100
Message-ID: <20261221155646.12411-1-maxime.gouin@6wind.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218104440.257682-1-maxime.gouin@6wind.com>
References: <20261218104440.257682-1-maxime.gouin@6wind.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On AWS m8i instances, the device stops delivering packets after a port
restart: after dev_stop and dev_start, the Rx queues get no packet and
rx_missed_errors increases, with no error reported by the driver. The
first start after the probe works. The state persists across a probe of
the DPDK driver, only a probe of the Linux ena driver recovers it. The
same driver works on m6i instances, and the Linux driver survives an
ip link down/up on m8i.

It can be reproduced with testpmd: port stop, then port start.

The driver starts the Rx queues, which posts their buffers and writes
the Rx doorbells, then creates the Tx queues. Writing the Rx doorbell
again after the creation of the Tx queues, with the same tail, restores
the reception: the device seems to lose the Rx doorbell value when a Tx
queue is created afterwards.

The Linux driver creates the Tx queues first, and posts the Rx buffers
once all the queues are created. With testpmd on m8i, either creating
the Tx queues first or posting the Rx buffers after the creation of all
the queues keeps the Rx working after a restart.

Create the Tx queues before the Rx queues.

Fixes: df238f84c0a2 ("net/ena: recreate HW IO rings on start and stop")
Cc: stable@dpdk.org

Signed-off-by: Maxime Gouin <maxime.gouin@6wind.com>
---
v2:
* Added the Fixes tag.
* Removed the MTU example from the commit log.

 drivers/net/ena/ena_ethdev.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ena/ena_ethdev.c b/drivers/net/ena/ena_ethdev.c
index c2d0194e51..8fecc8e0ff 100644
--- a/drivers/net/ena/ena_ethdev.c
+++ b/drivers/net/ena/ena_ethdev.c
@@ -1390,13 +1390,18 @@ static int ena_start(struct rte_eth_dev *dev)
 	if (rc)
 		return rc;
 
-	rc = ena_queue_start_all(dev, ENA_RING_TYPE_RX);
+	/* Create the Tx queues before the Rx queues, as the Linux driver
+	 * does: some devices (e.g. on m8i instances) stop delivering packets
+	 * to the Rx queues on a restart if a Tx queue is created once their
+	 * buffers have been posted.
+	 */
+	rc = ena_queue_start_all(dev, ENA_RING_TYPE_TX);
 	if (rc)
 		return rc;
 
-	rc = ena_queue_start_all(dev, ENA_RING_TYPE_TX);
+	rc = ena_queue_start_all(dev, ENA_RING_TYPE_RX);
 	if (rc)
-		goto err_start_tx;
+		goto err_start_rx;
 
 	if (adapter->enable_frag_bypass) {
 		rc = ena_com_set_frag_bypass(&adapter->ena_dev, true);
@@ -1429,9 +1434,9 @@ static int ena_start(struct rte_eth_dev *dev)
 	return 0;
 
 err_rss_init:
-	ena_queue_stop_all(dev, ENA_RING_TYPE_TX);
-err_start_tx:
 	ena_queue_stop_all(dev, ENA_RING_TYPE_RX);
+err_start_rx:
+	ena_queue_stop_all(dev, ENA_RING_TYPE_TX);
 	return rc;
 }
 
-- 
2.43.0


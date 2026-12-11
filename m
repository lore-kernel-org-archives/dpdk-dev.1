Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001E7606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JGrgAKWN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 958B642D2E;
	Fri, 11 Dec 2026 20:30:13 +0100 (CET)
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199])
 by mails.dpdk.org (Postfix) with ESMTPS id 08DEE427E0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:12 +0100 (CET)
Received: by mail-oi1-f199.google.com with SMTP id
 5614622812f47-4b597558c4cso1299577b6e.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017411; x=1797622211; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/bg9stI0Z7h2SzpUd8y45PXM235/AmA4ifkPsUJ76Ug=;
 b=JGrgAKWNwnqUllS3tI65mKmsdXMjwXSYhVR/RyQyfo5kbIFHRMsJW1QAlqZ0BI8kIt
 qxUDMAqBBJjrKbyZzr+u9FdAAZWHcjnf4MN5a4okbnSlR2EV7H5t/vyKKZJpfkymOYrQ
 xENnl5vmphg6WFwfPkxOUYHAB5mLJ8nXCC7YSA0UO0hgImpvr2rd0x/TvIXbean0r0DV
 bS0HjRJjBmJjhd8Ua3hN9pQ2+p1fkfAuYt2uen9q7OBO3PKPEn2r7lj0fY9DACE3LH9o
 DIHYWn02hccBCMWCaiWkoO+dHirTJMUESoc/fFvlTUnD0xMRZ/taJTNvSLuLMmsgBdxr
 ZYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017411; x=1797622211;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/bg9stI0Z7h2SzpUd8y45PXM235/AmA4ifkPsUJ76Ug=;
 b=IAavVgbc051+krg3msFgPGskyGt3HIDhUvMLWx/vvkkH9XKePmxZ5BqCYM7jWusvrq
 d9tiZ0f5TC/sPa0t9PlRfj6rDfNYthxCiak6rSU7ots+meqXd+Nf4muEHyKiznA0ay+L
 59ItOwR7B3KpFViPT3vYgl6ZefmxNQDY6sQ9fU4LYZW0sw4q4SPRFD6vjzLskI+//Frt
 +me5QyZwvKLVgoYS0CYMFaLbAYPfiwF0GHjGP4VOonrk248bF3ADP6CVF20SGj4byhl8
 SJPiWJmzHLMqJtJrwu3B5TXA/k0jkjcgjh9J8ooLA1C931ME/ke0GTZMVtPJKtAWtc1q
 Y5/g==
X-Gm-Message-State: APuU4Z8YjbZiPKx2C3XUDKJ2EF9wG6/U7sAuqhZiFmEAXgojbxPTIfKt
 Xi3BDraJcVxr786xWsNrzIE5vzTRDw05lEa4mOa4XTuz+Vl5nj3Zw2SGXh9c0pdyu2wFHFRZmNR
 9/nvfcBoknTasWg==
X-Received: from ioay19.prod.google.com ([2002:a05:6602:a753:b0:9cb:3bd8:aa36])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c215:b0:549:572c:fd42 with SMTP id
 5614622812f47-57fc6283acdmr3891957b6e.47.1797017410646; 
 Fri, 11 Dec 2026 11:30:10 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:53 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-2-joshwash@google.com>
Subject: [PATCH v2 01/12] net/gve: disable queue start and stop
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>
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

From: Mark Blasko <blasko@google.com>

Stopping a single Rx or Tx queue only resets the software state of the
queue. The queue is never destroyed on the device, and starting it again
does not create it on the device either, so the device keeps its stale
position in the ring and may keep using buffers that have already been
released. Afterwards, the device and driver no longer agree on which
descriptors are valid. On DQO Tx queues, this makes the device process
zeroed descriptors, which it treats as malicious driver behavior,
disabling the queue.

Fixing this requires creating and destroying individual queues on the
device. Until that is supported, remove the queue start and stop ops,
so that applications get -ENOTSUP instead of a broken queue. All queues
are still started and stopped along with the device.

Fixes: b044845bb015 ("net/gve: support queue start/stop")
Cc: stable@dpdk.org

Suggested-by: Joshua Washington <joshwash@google.com>
Signed-off-by: Mark Blasko <blasko@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 doc/guides/nics/features/gve.ini | 1 -
 drivers/net/gve/gve_ethdev.c     | 8 --------
 2 files changed, 9 deletions(-)

diff --git a/doc/guides/nics/features/gve.ini b/doc/guides/nics/features/gve.ini
index 5566511b6b..909858d8f0 100644
--- a/doc/guides/nics/features/gve.ini
+++ b/doc/guides/nics/features/gve.ini
@@ -5,7 +5,6 @@
 ;
 [Features]
 Speed capabilities   = Y
-Queue start/stop     = Y
 MTU update           = Y
 Scattered Rx         = P
 TSO                  = Y
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 8ee52fdd47..e71f97646f 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -1477,10 +1477,6 @@ static const struct eth_dev_ops gve_eth_dev_ops = {
 	.tx_queue_setup       = gve_tx_queue_setup,
 	.rx_queue_release     = gve_rx_queue_release,
 	.tx_queue_release     = gve_tx_queue_release,
-	.rx_queue_start       = gve_rx_queue_start,
-	.tx_queue_start       = gve_tx_queue_start,
-	.rx_queue_stop        = gve_rx_queue_stop,
-	.tx_queue_stop        = gve_tx_queue_stop,
 	.flow_ops_get         = gve_flow_ops_get,
 	.link_update          = gve_link_update,
 	.stats_get            = gve_dev_stats_get,
@@ -1505,10 +1501,6 @@ static const struct eth_dev_ops gve_eth_dev_ops_dqo = {
 	.tx_queue_setup       = gve_tx_queue_setup_dqo,
 	.rx_queue_release     = gve_rx_queue_release_dqo,
 	.tx_queue_release     = gve_tx_queue_release_dqo,
-	.rx_queue_start       = gve_rx_queue_start_dqo,
-	.tx_queue_start       = gve_tx_queue_start_dqo,
-	.rx_queue_stop        = gve_rx_queue_stop_dqo,
-	.tx_queue_stop        = gve_tx_queue_stop_dqo,
 	.flow_ops_get         = gve_flow_ops_get,
 	.link_update          = gve_link_update,
 	.stats_get            = gve_dev_stats_get,
-- 
2.56.1.987.g2ec0ab4260-goog


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD8B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ujlm/vlA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3B8F0401D3;
	Tue, 15 Dec 2026 08:49:08 +0100 (CET)
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mails.dpdk.org (Postfix) with ESMTPS id 4E46B401CE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:06 +0100 (CET)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-458326d2d9aso543640fac.2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320945; x=1797925745; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/bg9stI0Z7h2SzpUd8y45PXM235/AmA4ifkPsUJ76Ug=;
 b=Ujlm/vlAi5d6P33AslghrlcTEniEvKco53ctx1NlnODOpvSg02hcr33j49PayBvMdS
 mvM62BMBidllNjKI2mThXZQtHhC+i84Hzy8Eq0Xwk+jyJx7mfpLJuKCV8IiY7zPyXz1u
 cI+0nBwugNPBQ9BMDm/j2TZHnkM0g8CxYHQ24MFYA9ZSH5HHBDPUhA3/Nbr6oxzTk3fM
 h5B957XqsyesDKbRNY3VU89H2neB0S1JpJEYlcleurvMDulwEWKrcFk4LzNdWHAxUQrt
 Nq7UmrWsKRakRPSpfSKXtgrR6doxvTqswBwfCD+mKo3W/ctZLyEBwj2XJa0W6IGkhmOW
 PQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320945; x=1797925745;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/bg9stI0Z7h2SzpUd8y45PXM235/AmA4ifkPsUJ76Ug=;
 b=xF+oHCyj9qsF4Ke8p7VtTD5hY2AFCcPsj8GhbuRqCkIqmnSIjf53lc1lfjKNI8E8iA
 cb9usSR6pwIvzDRW4P7dpEPChU77+KZQxA/RoFqOrmNlepuwqQtfynI4mquat5WREprn
 aHDaQXtkcATneZ71yqjFjY0CkmhDF6HEODFzlleD366aipwxKVFK7Qt9sqAg9J9eEJ5m
 2YEODnGkC5kU37hmzy9rtZTO7YK9iZ6KFLthpCUpWlNRiRPt62tePPFOU9IKqqvlBHx3
 MIRdHdu09UgLGXARypFWoHUGqUIMfSOfiu8eU/fZjC8TKkCFumnPFmnzMEnODeSoMUXj
 QOUA==
X-Gm-Message-State: AB4q+uF1E5anPmWemKjazHawds/3CTVUn6j76/7d+3XKGv1gAAg5en6Y
 iO4W4eNI8En7Nfu/MfdbStGwm6LQHD2dS5trq8104Q1nVvOoZ5HFfXAiLs+BciLP9rcFLYUwImU
 fFxV/I5TUW7CNzQ==
X-Received: from oabk21.prod.google.com ([2002:a05:6870:1495:b0:492:699e:7b14])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:4406:b0:4a7:4cd7:5277 with SMTP id
 586e51a60fabf-4fef5753d95mr8446313fac.44.1797320944671; 
 Mon, 14 Dec 2026 23:49:04 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:47 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-2-joshwash@google.com>
Subject: [PATCH v3 01/12] net/gve: disable queue start and stop
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>
Cc: dev@dpdk.org, Mark Blasko <blasko@google.com>, stable@dpdk.org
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


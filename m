Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363AD606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ge+dQ04X
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0F4E0401CD;
	Tue, 15 Dec 2026 08:49:11 +0100 (CET)
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mails.dpdk.org (Postfix) with ESMTPS id 6905F401D8
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:08 +0100 (CET)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-4a68926c8c4so424658fac.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320947; x=1797925747; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U5w7cvzzBZuEbne+IwNYyS0W1y3PJmP9y3Kh7aWMR/I=;
 b=Ge+dQ04Xa1bTMdFA76e/rBvZN/EsMM53eZix5YxCqDlZCmrImfeI7nnCFpXN3MUNt6
 0BQCdECKh0SCsU4bxBDFB2Wwr1I4M1qJdIjipnrQvX3Nga+3okMoDi3GG6EK6I+ym1R/
 AYkzSVfRvA9W7MXxuv2EpU72DKKhQ7grxrlM7umXdBVJA+23rg9chCPed2eMagqSaQBo
 0IpvVlID5y7O8dfTGZyz/idpdv53Xobml1tb/u0Gjv/O6OLmL9xRq9yTNLDS6yy1uHrs
 vgXalT4jt7NwvDSSbZjaSCz9HXLKdAVDxLdheeIIMF6QjMdRuxj2NQGRtaKXaYD81Yo3
 KDdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320947; x=1797925747;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5w7cvzzBZuEbne+IwNYyS0W1y3PJmP9y3Kh7aWMR/I=;
 b=RqUjB3NGOAN3hDOad5+AALczhDBjcJv6M9lB+P64Z371K8YXIq5JUbhH8wIbxAj2qA
 8+hmZGEJXf7GJVUreIamJMdTuYLB/GKLclUWWKEQVfxMC9z1k4jD1zAogdd8WSIjwMjq
 ZP1bY/C+3nVNKRY65W2Cddi9p+770axvcI6gHepw/iAj59xJFxTbBTjKUQmoX40v4SHr
 2iH5P0fPV3KAnk1BWl522FGO6wYlxrhBHQrbq2JwsrRKqRYgmE9HvF2HKQqu/WB4MtAb
 BJuas8TCX1rbqo5ZNoVoyCuAiU0jdT3QSOmHbYvmzToKt2OB7dDqG0tNDcw645skuxiU
 /ymg==
X-Gm-Message-State: AB4q+uEO+KkIZT7tE0u7xJy3dJ7rfQO7/Vwe94e1p7/vErXwcN9I5Skf
 Efi/Gzh8pG2WHCkDdpMOIbe+/WcoSkK+QrlHUSRZsDB+4XJ10htLUGOMXkL/bjVFBA74SGdWw4/
 B0YpIpmCwqtwAUQ==
X-Received: from oacw8-n1.prod.google.com
 ([2002:a05:6870:4248:10b0:4ad:9384:2faa])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:1e8a:b0:49d:c9ed:21f2 with SMTP id
 586e51a60fabf-50661e2f66bmr1332923fac.18.1797320947074; 
 Mon, 14 Dec 2026 23:49:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:48 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-3-joshwash@google.com>
Subject: [PATCH v3 02/12] net/gve: free partially received GQI Rx packet
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Rushil Gupta <rushilg@google.com>, Jeroen de Borst <jeroendb@google.com>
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

A GQI Rx burst can return while a packet spanning multiple descriptors
is only partially received. The fragments received so far are detached
from the software ring and kept in the queue's reassembly context
until the last fragment arrives.

Releasing the queue's mbufs, as done when the device is stopped,
only freed the mbufs still in the software ring. The partial
packet was leaked, and the reassembly context was left populated, so
the first packet received after a restart was treated as a continuation
of the stale packet: it was appended to it, or dropped if the stale
packet had an error.

Free the partial packet and clear the reassembly context when releasing
the queue's mbufs.

Fixes: 496d4d2c8b54 ("net/gve: support jumbo frame for GQI")
Cc: stable@dpdk.org

Signed-off-by: Mark Blasko <blasko@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_rx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 31c187ca83..8e7557e774 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -278,6 +278,9 @@ gve_release_rxq_mbufs(struct gve_rx_queue *rxq)
 {
 	uint16_t i;
 
+	rte_pktmbuf_free(rxq->ctx.mbuf_head);
+	gve_rx_ctx_clear(&rxq->ctx);
+
 	for (i = 0; i < rxq->nb_rx_desc; i++) {
 		if (rxq->sw_ring[i]) {
 			rte_pktmbuf_free_seg(rxq->sw_ring[i]);
-- 
2.56.1.987.g2ec0ab4260-goog


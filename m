Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10F2606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g17BPSWR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F172C42DD4;
	Fri, 11 Dec 2026 20:30:15 +0100 (CET)
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mails.dpdk.org (Postfix) with ESMTPS id 276CB42D96
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:14 +0100 (CET)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8643f333126so1146300a34.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017413; x=1797622213; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U5w7cvzzBZuEbne+IwNYyS0W1y3PJmP9y3Kh7aWMR/I=;
 b=g17BPSWRd5VHuzUN7+GfppYcf6iSF6CYV7GtknLIQVFGBkwFpkk57XEgHYdPw11EKY
 fQtTY34CD9T+Z0dWOgDD57pGJz7MzWIuYZX/PYi1FHy50RYoDxhO4IzXBx0yXYRgV3EG
 TlcxLKAA0z4o5yYZ9kPX26T45lKxgl2yu8WTQnDXweFoVg6DnFCG42Ot8WfOENlBPigx
 f5CFuxcRJ2HqjdGwLGoCxho2BbMgA3DRIfG8hCiggvwFLxz30UuDpVgp/VNz6JWpir9B
 odF9iu8aqHr/U8bXFblVyV1MryKc+q84zwlVpqNobbK21wvyw4dEp/tXmrdI0A/8n75M
 sicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017413; x=1797622213;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5w7cvzzBZuEbne+IwNYyS0W1y3PJmP9y3Kh7aWMR/I=;
 b=HnK6elqUQcb8OzH7w1MGvTxDp+qiA12o0WduKmFqBIMtJZKMOtJX/qx3Y2UowIKbSR
 ufktk7D3not90IyrhUDhBG+srIJzJJavjG5/yCmeJVbVDAmA3y/x+kN7YD5NBIroja4I
 DpTHL5KLiloZzeVT1If2fFz7rdz1v8NO3uhlc/sG4gQ78rWF+Za23yUnNtp3rw1zq7i9
 pQ79fCgvoBBNRqfUcOJYXgJ7+vstbqBKP+yy/yHvK/Ur1ngFLFlbxWcNj7bgLsgE5+Cn
 pusKSA6MCxIkK/BjDM6q6KG0N1N6j3IYKglCjRuyv8tS0GfOQyOvVUWLkYhEUKOD78dy
 TNTQ==
X-Gm-Message-State: APuU4Z8VjVtUBVRVEybuU4Sr8l4YGYqUXZdr3yiLO3wOgTLealpXs1GK
 SldIqPJ/JgWfIzWmXZyXy8TYc5jax+IgDeKHLanvbDK/DFpg88McBaOKkTgED9n2a2XSIosmz/9
 J2FdRRUH5hlS0rQ==
X-Received: from ioga26.prod.google.com ([2002:a05:6602:a4da:b0:9c7:7732:c3c1])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5193:b0:4c3:6c2:4f29 with SMTP id
 5614622812f47-57fc60e2164mr3865598b6e.16.1797017412614; 
 Fri, 11 Dec 2026 11:30:12 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:54 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-3-joshwash@google.com>
Subject: [PATCH v2 02/12] net/gve: free partially received GQI Rx packet
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Rushil Gupta <rushilg@google.com>, Jeroen de Borst <jeroendb@google.com>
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


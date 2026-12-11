Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE9C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h7Js0a/9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0AB7E42E94;
	Fri, 11 Dec 2026 20:30:37 +0100 (CET)
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 by mails.dpdk.org (Postfix) with ESMTPS id 3E5AD427D4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:35 +0100 (CET)
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-862ad1e3959so1075528a34.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017434; x=1797622234; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gE01/q6eWJSOrPtR0t1cuyNkH9uoZk4jKR6asUJuHGI=;
 b=h7Js0a/9VALEjKBzv6wqBEZoOq6Cl18WiIbeJGmk26lpKwGpQZqlGxLFyzWDYQTzOA
 PuFINZduMl058Q2L7cT52E7qTyXgV6zMEYHMas2lsyU9egfw8gxXhnsD4Ta0Y2h0OCyu
 qQhe/5EZ1CPsZI1Y3gR6ro7jekrDauYCs2gfiqicvBH0T3GdaOH8HFRsru7DCQZ/zPqW
 LTm0eD4Ms3037r75BvA/3MVh9VrU5QZ2mPGFqRBZBknXGbS1zMgC5Z81q0R7ZHsFOmiA
 EQeQ9FH/cRcXLFJhDXt0JWG+lHV4sv7AtKvB9wQ4yp8oa9EPUIXdw0bupH6sJmMqZhEH
 YJJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017434; x=1797622234;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gE01/q6eWJSOrPtR0t1cuyNkH9uoZk4jKR6asUJuHGI=;
 b=C1dgzhNfQs9T099pFKJBHVK4KKFbxkJ3v8zLylG02QbS+wdEpSy9CvhWBKgZlI5Md0
 FoJ1xm9O7vFF2H8nGzAujuy3iQLZa4ruv2GaXjrerKC+jo+zw7nP2gq7v2GfRnbzBvIa
 3EU81srqa2FdCZRkNxDzkGyh30DQiIVmjRs542Ds8/3tZCUABs7fKOMjw3iYN9NMvg61
 /q3S+H/k9xmkiGCrrHchp+Aun5VSwmqMrcBxhxBzaWSMaO93SssLOTkaStIOMC6MvDQB
 9HeaMPNI381rvCg7SJ5MGFo4c+fikz886FBVtgYdrPSt0bBdmyL9C2eQrrNQ6PFvnZcz
 mwzg==
X-Gm-Message-State: APuU4Z9IIz6LfUEmEypQ53mXI3GbxXk//rvZimFFL65SoPj+TGh/Uubk
 1/BuKg6apvfW9O09tLg3x5pGOCp/UeKY3UnXL9ajYBBuxOyuh9PcqWwxoq9MQMcjbqisDsWovuC
 HmeokitSjKFWWog==
X-Received: from iox27.prod.google.com ([2002:a05:6602:491b:b0:9ea:3f2b:7a16])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a12:b0:576:4595:983f with SMTP id
 5614622812f47-57fc62af231mr3988155b6e.14.1797017433848; 
 Fri, 11 Dec 2026 11:30:33 -0800 (PST)
Date: Fri, 11 Dec 2026 11:30:03 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-12-joshwash@google.com>
Subject: [PATCH v2 11/12] net/gve: fix mbuf leak on GQI Rx queue start
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Xiaoyun Li <xiaoyun.li@intel.com>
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

When a GQI Rx queue is started, gve_rxq_mbufs_alloc() fills every slot
of the software ring with an mbuf but posts only nb_rx_desc - 1 buffers
to the device. The first refill then begins at the last slot of the
ring and stores a newly allocated mbuf there without freeing the one
the initial fill left in it. One mbuf per queue is lost every time a
queue is started and goes on to receive traffic.

Allocate nb_rx_desc - 1 mbufs up front. This is the number of buffers
posted to the device, and it is what the fallback path taken when the
bulk allocation fails already allocates.

Fixes: a46583cf43c8 ("net/gve: support Rx/Tx")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 9f2e9e0ea3..e1b16ba6fc 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -483,7 +483,7 @@ gve_rxq_mbufs_alloc(struct gve_rx_queue *rxq)
 	uint16_t i;
 	int diag;
 
-	diag = rte_pktmbuf_alloc_bulk(rxq->mpool, &rxq->sw_ring[0], rxq->nb_rx_desc);
+	diag = rte_pktmbuf_alloc_bulk(rxq->mpool, &rxq->sw_ring[0], rxq->nb_rx_desc - 1);
 	if (diag < 0) {
 		for (i = 0; i < rxq->nb_rx_desc - 1; i++) {
 			nmb = rte_pktmbuf_alloc(rxq->mpool);
-- 
2.56.1.987.g2ec0ab4260-goog


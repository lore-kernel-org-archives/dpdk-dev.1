Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACC8606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PK9dnHjN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C06D540214;
	Tue, 15 Dec 2026 08:49:38 +0100 (CET)
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mails.dpdk.org (Postfix) with ESMTPS id 6DCE2401F8
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:37 +0100 (CET)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-6df538053fcso506959eaf.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320976; x=1797925776; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fAACTch1AtE9iOxsLi/r13F90kmOY67kImZiP4Iu1c4=;
 b=PK9dnHjNpChBa/X3OD+ZzJdpENqCLQhDuZRMlVR8nFD4bSi5vgwOz/U9/prvZ8SOZR
 J2nvtGEDm5ANxZ7IiJT5qg4ZwNtvyUUmbBArp2XkBKQxIGa7+m/QnhbZpm810h2Hfnng
 xpEjxchxwUvW/RuY1azeAEdyGKlILWyIw8Zw4leBi+4Nso/dagHY91qH+GVQZQQw0EMs
 KrC4P3LR4+7gGSFn3TvwVg7OY/rspMAvboufp4fSy7OKnbXp8It5ssPLrNiHe0t6VMTM
 qZ9THmCEVhKI6wexSKZwXC65jbWX2sp1o8KNIADVw/Wc8uoTHLqb1Ii5sv9VXG8Bs/WC
 bNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320976; x=1797925776;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fAACTch1AtE9iOxsLi/r13F90kmOY67kImZiP4Iu1c4=;
 b=xU6Y2cYOa+QJR73uTdw6Q25YAG6XWcpzVSPFW/exnfsnQORgAj9CS0UT6E/g1o2wWx
 da8B0RvSeEiYGYs7aeff1dazhPBa2IRmmhtHV1AZ2OrB8Rx+i7hM+550TI4E+yUTBQZE
 HDTHHGHIw0ADrwcV0fuxoraz1N19sOvOdAcmKie/5pT2p6EG/q9w/MkBW2/jsrjklHzr
 9xGfpkVE8A/k4YQM3pVbsGO+hpghH1BegMYT9Vj4QSSMWQdoxZZpLtjUSnOkIO0NIUQx
 NnlmWKFMUUxLlo+N/rvDp6M9Dq6uKIjXb06mt/PSuURp+5a2rw1qCe4O552JJ1pC3dOi
 hhfA==
X-Gm-Message-State: APuU4Z8zUTzHyd78NL935WgJ1toMMtckvSdCn/8gBbbdv+Fl7Mpjt9ow
 3to8YLnjiABrBv5p2L1nbLos7uNoGQJx1HxH2vC1bSqQTThEaT8fa63RhHTsCuL99PFUrLkt/Co
 2AUSPQHz9Jlf8gw==
X-Received: from jabgn16.prod.google.com
 ([2002:a05:6638:2c10:b0:608:c2f0:a34d])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a289:10b0:6f7:1238:70cb with SMTP id
 006d021491bc7-71df9eba711mr696116eaf.6.1797320968955; 
 Mon, 14 Dec 2026 23:49:28 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:57 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-12-joshwash@google.com>
Subject: [PATCH v3 11/12] net/gve: fix mbuf leak on GQI Rx queue start
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Xiaoyun Li <xiaoyun.li@intel.com>,
 Junfeng Guo <junfengg@nvidia.com>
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
index 15d59c0a91..3e4d57c44a 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -492,7 +492,7 @@ gve_rxq_mbufs_alloc(struct gve_rx_queue *rxq)
 	uint16_t i;
 	int diag;
 
-	diag = rte_pktmbuf_alloc_bulk(rxq->mpool, &rxq->sw_ring[0], rxq->nb_rx_desc);
+	diag = rte_pktmbuf_alloc_bulk(rxq->mpool, &rxq->sw_ring[0], rxq->nb_rx_desc - 1);
 	if (diag < 0) {
 		for (i = 0; i < rxq->nb_rx_desc - 1; i++) {
 			nmb = rte_pktmbuf_alloc(rxq->mpool);
-- 
2.56.1.987.g2ec0ab4260-goog


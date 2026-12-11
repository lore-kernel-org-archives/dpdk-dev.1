Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8FE606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c4L7s7N8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A8D1342E45;
	Fri, 11 Dec 2026 20:30:17 +0100 (CET)
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com
 [209.85.167.200])
 by mails.dpdk.org (Postfix) with ESMTPS id 9475242E37
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:16 +0100 (CET)
Received: by mail-oi1-f200.google.com with SMTP id
 5614622812f47-57fc242db57so840604b6e.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017415; x=1797622215; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FSlvVoNE5qz93BQMitd/5L1RTN/NpLUlaggkv5TD0AQ=;
 b=c4L7s7N8yFnlM4Ch/UnE8fB/c+Lh1UniQJtyJ4wH4S+XQ5AsMQ5WajKKeGeNlyiHvO
 4EsnYnHNsqEdvOEqHwfS30c0ts5CRzQ8hCks4436leoOzxNiAHjfPcIhZuzVlpzPIJbv
 4bjGrMWOBwWA2fjYy4Fk1KRo925YaJsEqBXy1TQJDPfz5dDYHcomZzjk2pt/WBW788pX
 zLtYHf0Xuh8Wk/jzSkHsF7P+ET22mH9OIapKul421mu9U7fFPcznTNncnZvmLLUCgOv0
 82m2hE7J9275NdzXQVBR+eFI79AuVpDBB9hY5SHTEqzLBfp/gw7Po1HOOlr8uhPa3WgM
 aVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017415; x=1797622215;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FSlvVoNE5qz93BQMitd/5L1RTN/NpLUlaggkv5TD0AQ=;
 b=12ROu6gjIzKf5GEtA3xqLiafdI7O3fMEcquR4PRHgioctk7NLOOxmQZ2Fe0tRM0zj3
 dA3PrIk64iJ2lRHtsJK0ac7rFlWzPu0wsKuVRnFPFMSCl5zmkHLVR/4GIvf37UpAEpSL
 muUO12boNlduXUtxOT5rUqAHsbIafG2T4nuGJw4PP2rwISA/tbij7wxeWkabT5p0A/QI
 UsaC/ymywxltAKeD3zinT3KCucKJKnOiGBH1az/AifnDy7Wb4OjPq7sP3uBJyPyGwMcy
 fI4aSfC/2DpkNjJRI5VVGUDPAQEdYpiRulvE+9OnUgDSBOhvkisSf21M5dk71oYrFgFC
 xw/g==
X-Gm-Message-State: APuU4Z/l8SeiuwU8KI2tHEV8N4xaIV/62EhvBKnU6IBZy+Va+c1UphVh
 X7fgrKPbu8CjcroKeTV3m6h/RLehXfYXAIS3/cB4Ez4ygF34kTxGStxWnF63279Z+MgHI2QE0zx
 aPkC0WHZARZ7kmA==
X-Received: from jaac23-n2.prod.google.com
 ([2002:a05:6638:c757:20b0:620:5ab5:d384])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f4b:b0:572:5621:e58d with SMTP id
 5614622812f47-57fc63b5606mr4573410b6e.61.1797017415147; 
 Fri, 11 Dec 2026 11:30:15 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:55 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-4-joshwash@google.com>
Subject: [PATCH v2 03/12] net/gve: fix integer underflow in GQI Rx path
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Xiaoyun Li <xiaoyun.li@intel.com>,
 Junfeng Guo <junfengg@nvidia.com>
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

In gve_rx(), GVE_RX_PAD is unconditionally subtracted from frag_size on
the first fragment of a packet without verifying that frag_size is at
least GVE_RX_PAD. If the descriptor reports a length smaller than
GVE_RX_PAD, the uint16_t subtraction underflows, causing an
out-of-bounds copy in gve_rx_mbuf() when operating in QPL mode.

Check that frag_size >= GVE_RX_PAD on the first fragment before
subtracting. If it is smaller, log an error, mark the packet to be
dropped, increment rxq->stats.errors, and jump to drop_frag.

Fixes: a46583cf43c8 ("net/gve: support Rx/Tx")
Cc: stable@dpdk.org

Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Jasper Tran O'Leary <jtranoleary@google.com>
---
 drivers/net/gve/gve_rx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 8e7557e774..1985e9ad02 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -156,8 +156,16 @@ gve_rx(struct gve_rx_queue *rxq, volatile struct gve_rx_desc *rxd, uint16_t rx_i
 		goto drop_frag;
 	}
 
-	if (is_first_frag)
+	if (is_first_frag) {
+		if (unlikely(frag_size < GVE_RX_PAD)) {
+			PMD_DRV_DP_LOG(ERR, "Rx fragment size (%u) smaller than padding (%u)",
+				       frag_size, GVE_RX_PAD);
+			ctx->drop_pkt = true;
+			rxq->stats.errors++;
+			goto drop_frag;
+		}
 		frag_size -= GVE_RX_PAD;
+	}
 
 	rxe = rxq->sw_ring[rx_id];
 	gve_rx_mbuf(rxq, rxe, frag_size, rx_id);
-- 
2.56.1.987.g2ec0ab4260-goog


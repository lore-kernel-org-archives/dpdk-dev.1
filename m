Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A304D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m8c/4T0d
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 684C0401EC;
	Tue, 15 Dec 2026 08:49:15 +0100 (CET)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mails.dpdk.org (Postfix) with ESMTPS id 3CCE2401DD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:11 +0100 (CET)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4f8281066c4so420550b6e.2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320950; x=1797925750; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DCPRDA1bCCYtndnvTzF6LeePeAu8bgWkI4/t6Vqw29U=;
 b=m8c/4T0dpqnPeleCrSik8R6R7ZAUzZpOrFX6KYj/hKGSO3HamEkJIDIsvFzFw2lgwR
 0t32AJ9vCWdPBMHyurPIYMMRmobgjcDsK41c8T1zvIQ/C9mQB9cz0MOt/jXmOokmneDZ
 2o9XCMiED0mbdgV9yXwKQUjvhVs7Mxx1NjivvF++Rzg5YR1DNxFNS+27c2Ni4bjN5NvM
 BeVl1QvpkHLKcx8hvE4BaqQQ/BhP6Uh22b/5IXlF1+M88nqOiYPpXU0xD1goXN5ezsVo
 u3o2r0vNC3UFZT2A00+H4I95zGAlmNpZQOLnd8NULMwdHFMgnL2wD5PbF9twGUV47Y09
 J6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320950; x=1797925750;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DCPRDA1bCCYtndnvTzF6LeePeAu8bgWkI4/t6Vqw29U=;
 b=J9Iqb65Rqi/4KQK9y2l13+VIGCR3pr0e2QXewwVkh7aSLBVVCogOu1YyQ8V0lGCZ/n
 HZ5310poNEDnB8CUeEcJSzBuNCFKuvlAIIpCDkaO3VSdm2Lp4dgykX64cRHME4ukCQEh
 adRHIJgQQwPsxQ7UNTPPdL7jwgVhaO3cgLLU5zkfYvNhiQJ0c3acub5NCpGi7OiCdo7x
 54fiiL0pFJ9FtMTYNFGNnBsaX1Zo471czZCM7Z7vkXTFmJnpz7yaGT5Z8XQaZv/ykWBc
 Ep8U4m07GLlPcOK1c7zp1h4yW4/mhQhHGhmW4JrEGGp8D3rr+KPD+o+0RG9K1YLzZqSj
 bmuw==
X-Gm-Message-State: APuU4Z/16ZRdItbrrrWAwSWNLUAJoFXu/KrqdZeLmDP1I8J9XhqRkbsS
 yGThCG2Zkr0qFohTETB4LiKWAvqdJzx2snLXyruL/PVezSC3f4HsHWgNiZgOiY/qU8Bi6uEJ1HC
 F2ZvgOAmw+G+ZLg==
X-Received: from oiks17-n1.prod.google.com
 ([2002:a05:6808:a611:10b0:4e8:4d95:8ae8])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6787:b0:571:75b2:5ee6 with SMTP id
 5614622812f47-57feddb61b9mr9985369b6e.63.1797320949808; 
 Mon, 14 Dec 2026 23:49:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:49 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-4-joshwash@google.com>
Subject: [PATCH v3 03/12] net/gve: fix integer underflow in GQI Rx path
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Xiaoyun Li <xiaoyun.li@intel.com>,
 Junfeng Guo <junfengg@nvidia.com>
Cc: dev@dpdk.org, stable@dpdk.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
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

In gve_rx(), GVE_RX_PAD is unconditionally subtracted from frag_size on
the first fragment of a packet without verifying that frag_size is at
least GVE_RX_PAD, and frag_size is not bounded against rxq->rx_buf_len.
If the descriptor reports a length smaller than GVE_RX_PAD (causing
uint16_t underflow) or larger than rxq->rx_buf_len, gve_rx_mbuf()
performs an out-of-bounds copy in QPL mode or reports a data_len beyond
the mbuf buffer.

Check that frag_size <= rxq->rx_buf_len on every fragment and that
frag_size >= GVE_RX_PAD on the first fragment before subtracting. If
invalid, log an error, mark the packet to be dropped, increment
rxq->stats.errors, and jump to drop_frag.

Fixes: a46583cf43c8 ("net/gve: support Rx/Tx")
Cc: stable@dpdk.org

Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Jasper Tran O'Leary <jtranoleary@google.com>
---
Changes in v3:
- Bound frag_size against rxq->rx_buf_len before subtracting
  GVE_RX_PAD in gve_rx().
---
 drivers/net/gve/gve_rx.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 8e7557e774..9c7b9733fc 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -156,8 +156,25 @@ gve_rx(struct gve_rx_queue *rxq, volatile struct gve_rx_desc *rxd, uint16_t rx_i
 		goto drop_frag;
 	}
 
-	if (is_first_frag)
+	if (unlikely(frag_size > rxq->rx_buf_len)) {
+		PMD_DRV_DP_LOG(ERR,
+			       "Rx fragment size (%u) exceeds buffer length (%u)",
+			       frag_size, rxq->rx_buf_len);
+		ctx->drop_pkt = true;
+		rxq->stats.errors++;
+		goto drop_frag;
+	}
+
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


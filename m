Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DC2606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G9iO8yxi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 82D79402D5;
	Wed,  2 Dec 2026 00:25:58 +0100 (CET)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 9BBC1402B5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 00:25:57 +0100 (CET)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso6600677a12.0
 for <dev@dpdk.org>; Tue, 01 Dec 2026 15:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796167556;
 x=1796772356; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BrAhOIecuRKq/20YdaEZEg95tzPJkqLf1CDBBO4xfZU=;
 b=G9iO8yxiD/J0T5TiJlt0B/6GAtbKvlnsoVimPrku3FAScBXpj1vff5Wzlw2DIOpZfJ
 jeiOeRQCgojUW8iG9zB+r1orwFgg4QRfVnQDpO+zb5BIoQyy0PPqHRqByhQ94qULUsaI
 ISpN2IHpNcPD7o6ArUBA0axRvoMRJ0FEP/wWcSySTiF79HTkTHUmsLGJMg1ZqTCGPSMt
 TiFslptA8i6rbDd/r4XjVlwRCFliHTs/s5CTbo91TUpGS9NYHgsFeV8NyiVD34lEmVYu
 g0fo/nx2IxpprB34Y5+tknc8xqPD7/nU/eTvoLTUeXdo6gDRuFTeH4250y7GTKKrZ1gX
 ZxVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167556; x=1796772356;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BrAhOIecuRKq/20YdaEZEg95tzPJkqLf1CDBBO4xfZU=;
 b=OVU4GiIiGQukEzi9xIkCY+o2GOVKKVoP1uEJNzbvd6Ei/GtsBVjc2WLuzXB8t80J7V
 zKk6t5jy7Q9I/oPE36CqOqiEGGTFby16rOyhXWd50BgbbhWK+sCw2ivMxSQ40Xo89o3R
 niOIhMrsuJ8Aui4yKXeYqw7On7z5IU4joRB1iayyhBJpRQPxKQPTMYlSGGcXci5c/AD5
 2K+9EbGTzovkCqbyVjkVZ3PfEkQXKvBTeUjle3SPpuW6Kc5+bhfCUde2F3S5EHyP/PD9
 H2wxVwali+iFcqGif6Vrkz5bKYe1YZhrhMhAxOewkQSRwSaYm0k7D7Tt2lnLOW5UTHLP
 temg==
X-Gm-Message-State: APuU4Z8+s8d6njAp4NH1H4nNx5CHC0SpCvqz0NspTiCnoNfF2HgngpID
 BMbrxlVTKp+NYaKb5nqbh+8fJdssNYvxzKkwKB/fc/QH8ahSv8fmJbYCzwd2gH0v7OwA+uUfVUl
 Va7fJ
X-Gm-Gg: AZFdTZdgvdyUxeZ+ni+R09TtYkD1YJr/y6MwwBxjtUzjcj2rYEYTKUCVm2Qgt4w9bNs
 jce7sq9OWHkAm33y1kC2dos3DjpzXJ8t2YGKtqF9RB9FF8jZnE83GGBCG8w+0VhDVJ7cClMyJHK
 K0OJZQoTeET2oi8jPCQVukK+TKJqaVfC3bMg4fk3w1hq0hhGZbvl8HFiX+TlZaKxc7/XkSuNV8o
 r0rQ3HHj1teSJer8ym5yg5qieK2zwMczrL/n040CzBcTVyhalruFLOcwQH7jSohGT0ucqpUqDAw
 ZvK2CpwncO4PY6jzd63W1/GNPk1cr+bojIcFiCGxv1n9y1RIhCkN+HXGAAGUFSTNnPSh9R5OcRu
 vmsl1ZPoCX/HUYNyeoqfWTZnmmM83A+C37G/qtNOulNyyDt0nHI+JQyXaCaJIFej4mmkHyjkBGO
 XWdsnMyJLFtsDJE0je5HewoGtGjGxoOmcz3NX49RN5tiAaCSIxmx30LSNsQTr+pDzFlsabP/iIR
 nvoWQkGK/r+ML5568HlTGeH6Dv0nNeCeKc3zUM2P543Cl4JkZ7tG/nSkL5nXYNccl2QSlRPCOOw
 yxazZ5Qp2vzlY4VwM0E77Z34lgekoTEDSGTU9B0eJLP4/WFPQ0WWMq7mCPCWhnkOAtF2
X-Received: by 2002:a17:90b:4a88:b0:3b5:29e:11ac with SMTP id
 98e67ed59e1d1-3b5029e1483mr22658520a91.37.1796167555769; 
 Tue, 01 Dec 2026 15:25:55 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm301263a91.15.2026.12.01.15.25.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:25:55 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ankur Dwivedi <adwivedi@marvell.com>, Anoob Joseph <anoobj@marvell.com>,
 Tejasree Kondoj <ktejasree@marvell.com>
Subject: [PATCH 1/3] crypto/cnxk: remove unnecessary null check
Date: Tue,  1 Dec 2026 15:25:51 -0800
Message-ID: <20261201232553.2143504-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No need to check for NULL before calling rte_free
Found by devtools/cocci/nullfree.cocci

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/cnxk/cn20k_tls.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/crypto/cnxk/cn20k_tls.c b/drivers/crypto/cnxk/cn20k_tls.c
index ac6f6d9c4b..62bb71f035 100644
--- a/drivers/crypto/cnxk/cn20k_tls.c
+++ b/drivers/crypto/cnxk/cn20k_tls.c
@@ -799,8 +799,7 @@ cn20k_tls_write_sa_create(struct roc_cpt *roc_cpt, struct roc_cpt_lf *lf,
 
 	rte_atomic_thread_fence(rte_memory_order_seq_cst);
 
-	if (tls->write_sa != NULL)
-		rte_free(tls->write_sa);
+	rte_free(tls->write_sa);
 	tls->write_sa = write_sa;
 sa_dptr_free:
 	plt_free(sa_dptr);
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8B5606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH0yYU/y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 83BE6401C9;
	Mon, 14 Dec 2026 14:52:42 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 1B3EA400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 06:57:04 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so1299561b3a.0
 for <dev@dpdk.org>; Sun, 13 Dec 2026 21:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797227822; x=1797832622; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=hH0yYU/yNNIFQa0HaFtLW0T4eHQ9wthy5LdBsYKQrasfsnIYfGqhkLAkEaiijEnFF0
 rLAgRFjCs8np4B35xaWVJptSz5ZbS5lTKbiHFoehZEepX0qBrYl/093zdghSDOpHK+94
 hTL8+rDOouNGekccuM87Wt/gcOkpvDSvKdnZbHR213MIMA2lAlCq9bc1+1NazmYRQ6nr
 RoK9UP9MTGzVszmiwMWtn1xhyfHahZSnkRxThht78oj0ghmRr6C5e7Z+SpHsCbhGmWyR
 rkS4ZH3fsmX/5+Byw0MpA7AVeoXr5+zHu/NDA5291WoERpwkQIdgXHqQOjVjX8iQY0Ws
 pn9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797227822; x=1797832622;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=gx9yxIOm8ofxK7i1IPytLLJmUZCZgjvN0KPkfqZBlqNqGojIGHq39C5HGQfjioyRIs
 fhypuZokx1h8Z4Un36MxcAxEHZkd3CVLahfdHT01QwVU8OXUs8cAc/LZ2OvwcVjMNQN/
 l194T9NqUUDL+V0eXm6hul/4+0f8XMvp3JyiufN+VryliQO/C5LvXdbTQDcayk+1QHLN
 nfefk4BdyTQx5lvUcjv4OuWlAZPiZdal0bILBG/SAHdc1Su/Dr3bhm9nSiH2AgPN4ayb
 T/4NXYaLfCvf2v9q7yRH3IlIsmFJ0ATegsjPusaW+oUkCj17wgUtd1y636WJKMA+p6eQ
 7HcA==
X-Gm-Message-State: AB4q+uGyQeHf67GgDjIzdjq1zY3E+AtNebe5aaw5DKR+LKDdUG6i95Vj
 xNYZQt+zjmR5DMwSPbZZnENxxvWMUjstRl6abHab9SLj5geSCwAafbWXgkfXPmnw
X-Gm-Gg: AZFdTZetcaAQ0PTO01hJP68GngQcB3+gnJylQVbN6KEMvt5Id1GiH9yshVIBnCVl2JX
 B8GwhNoXLp/C5lnIbueMp0DZi4LhI5UC+rLtyG9kfj/gyxRHXW8HIiBq8u5NafIDJCQJOsnG9rk
 W6I7XpAvEWkNRB0Edn5dxDfnWAGRaEB+9Gb581lC/y+LoFaUmArC5Xa4tnFec9TTuuBuGuKd2xS
 VJ30RpOcYVmZ4Rrzeo4GmTNhKSjUI/XgercVtGQY7IftpmQyivKp/UAF7UK6gg7ozHi9KWOw2Di
 ilNGs0EkSS++5CJRCP5jLGKkoJl8S8ncso2BHAC8pj6FSm2Nu+lLlFcLcScs9uA1mi6VSKMF3eK
 gzQlazd8QcyC0YsGrPmkADiAYu2nl8C3pVSzWf3YtQvovGOiyP6+loIZqwBBuX5iwCwDbSP3lUD
 K+uVqrUm9mgJIhoBxO+vsSTcw0+QI+MjWPF+eSkR/XK9G+/CpyozJ7BFnidcip3dn4XlAoKqR3M
 wRKh4D3czfWPP8VEGVGuDH7LziejhXG72v+saWGDakhw9tFhbcSE/npdiel2C93Ieb0uztnsJ5X
 wihP5M380vOkgw3CiclMgoI1a7szwXOn+Mx7geRS886T7YVbG46qgR3Xr6hcVvTR3A/b5kGysvN
 ujmbi4w==
X-Received: by 2002:a05:6a00:2d82:b0:8e1:8f12:3131 with SMTP id
 d2e1a72fcca58-8e944d23e29mr3371894b3a.9.1797227822219; 
 Sun, 13 Dec 2026 21:57:02 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4574d37dsm2598362b3a.54.2026.12.13.21.56.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 13 Dec 2026 21:57:01 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: longli@microsoft.com, weh@microsoft.com, stable@dpdk.org,
 Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH] net/mana: fix null dereference on VF removal
Date: Mon, 14 Dec 2026 11:26:53 +0530
Message-ID: <20261214055653.33015-1-amiyaranjan.mohakud@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a MANA PCI device is removed (e.g. VF hotplug via net_netvsc),
mana_pci_remove() frees the shared memzone and sets mana_shared_data
to NULL. If a delayed callback such as hn_remove_delayed() fires
after this point and calls rte_eth_dev_stop() -> mana_dev_stop() ->
mana_mp_req_on_rxtx(), the function dereferences the now-NULL
mana_shared_data pointer at the secondary_cnt check, causing a
segfault.

Add a NULL guard on mana_shared_data before accessing secondary_cnt.

Fixes: 57aa3ec91ecf ("net/mana: fix multi-process tracking")
Cc: stable@dpdk.org

Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
---
 drivers/net/mana/mp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mana/mp.c b/drivers/net/mana/mp.c
index f278bcdce5..6b2a7547e8 100644
--- a/drivers/net/mana/mp.c
+++ b/drivers/net/mana/mp.c
@@ -381,7 +381,8 @@ mana_mp_req_on_rxtx(struct rte_eth_dev *dev, enum mana_mp_req_type type)
 		return -EINVAL;
 	}
 
-	if (rte_atomic_load_explicit(&mana_shared_data->secondary_cnt, rte_memory_order_relaxed) == 0)
+	if (!mana_shared_data ||
+	    rte_atomic_load_explicit(&mana_shared_data->secondary_cnt, rte_memory_order_relaxed) == 0)
 		return 0;
 
 	mp_init_msg(&mp_req, type, dev->data->port_id);
-- 
2.50.1 (Apple Git-155)


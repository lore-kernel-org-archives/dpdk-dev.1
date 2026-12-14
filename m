Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4FD606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2iv+5j9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 67572401C0;
	Mon, 14 Dec 2026 14:52:45 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 847A740658
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:25:02 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so27309925ad.3
 for <dev@dpdk.org>; Sun, 13 Dec 2026 22:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229501; x=1797834301; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=q2iv+5j9wkdJYo4b5N1TkmmjRa1oLWZaKsMP8uXYl9OGHrJygzao49m07V4vtATGrG
 4Ynie/vNBf6wX0JkHMmdbIWaZ8V/mYSCijeNyjfWvn1norhCq7i8oQN7mPaZp6tzgPxe
 stWuAR49Ih9VPIO80I3wTRxbHQRgGu+nj0XeG/1jTNue5HZxzt0B3h3vqUg9EkZYA3ZX
 b2048F7qcqJPVgScfWEsjWsyam7cNKDAgf/J1idUoePWlhBmCojguUco4oZppdWxpYR1
 Zzx8Vj/ZQtGdUI17wgPnVzjlY6bXTeuULqtbwZIn2NeO7j7+27db45Xl1zmvbvhD6iig
 8faQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229501; x=1797834301;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=1ndCev2rx7hQSOUT1+yPTDkinnOtXFSGm9t/f+ne+7o8iJNR2epHtc//xFXG9eQ7ZL
 a5Oi4Ghx9ecm/bHzqq5pjsFyQRFpbQmrlQc7kWIBDNobRt+qW0XFdy0oi86h9ox8ViSg
 MevTMiwsC5fGpY0UpJ3JbO989P3GAlRF2EQfGcWhMa7wyxbI4xhp3/DgdYHCFcFK7J+e
 s6mLE8UmhQRimB7yyXCiBFXrrlgZG/DSB4K57x8d6MjACByVsfTS8Jxwxl1flmFqhuUb
 d+ESYUak/PPhjfAtLO2aj8nIT0nVQcVWrIU5aCHZT5WcfNGrunSOeqmBp5KQfOGBQkMJ
 T3fw==
X-Gm-Message-State: AB4q+uFZ8Nkjt+QZdfiF/NWUzTAd8NjtPDQPefvPQImDtJ0MaiYF8p1O
 7RBxTgLVznE0RWBHTwHrfCDNlqeSR7wUm5Szfefmq+fSDSJvd5OPGQJsYUD+mIjy
X-Gm-Gg: AZFdTZcaqLEurr3BJ/8tyd1zWX5j0Oh53L26B7MbGSeWiA8wqcYMIaTWIxp1Fivt5FH
 wusbaAEtqwsd8qbS5F6e6BJJB+8FATQsNZw8au5ZIU8ZI3+haX459ONYJvQutlSpdB/p1R2ZWtG
 bTstLX4btzF5yPqLWC6bf+x/pqsPgzojbsCsb9tUp8GsS7wNU6lfLrH/IwqKjq/Oe8BYqbwY2Ll
 g84zFu5WDWc/lhZ+6g+k0cNXOeZPmHav7fEnOYCiYdoCPnNqzGry91BzLtFQk+/mLb0nnDzUYuB
 nFENdiJnBHiWYZ0AEYfe/vvumvhuBZM+YPPJpWfy7hCAMohlnn6x3XTyuAvn4ejhErjOf4ajn72
 RUt0l4cxdeEsTjDRCbBdD9wNNVsDTDZrK15rCIu7vQ/0DsTL0ifLsFUPgDpH1454mIrvCN9fwKV
 P/jzLfB860qWz6GEywscepkHTcWeOjM3o2FKYsTAwrKQcy+fxcyvBOlu9D8Q4FxTozvecPTsq1s
 iR5pnGvyVS644VkCs90CvbmqocWTwnmYEHW9s1CiMmB9FQ+FeLu06oqSDX0nEHc0OLlxGvA/MC6
 Nz8EhRo42I4bVlpxPZnTLNoBC6ByeYszx8RdjEIymcjbzmpkaKuQ/jSocJUZC47MuNhtsU6yQNK
 Cfhi10Q==
X-Received: by 2002:a17:902:c941:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f4a93e8d96mr43313285ad.21.1797229500738; 
 Sun, 13 Dec 2026 22:25:00 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b9d813sm32357765ad.69.2026.12.13.22.24.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 13 Dec 2026 22:25:00 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: stable@dpdk.org,
	Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH] net/mana: fix null dereference on VF removal
Date: Mon, 14 Dec 2026 11:54:54 +0530
Message-ID: <20261214062454.33481-1-amiyaranjan.mohakud@gmail.com>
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


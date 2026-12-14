Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC82B606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmetU6K4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 73F51401CD;
	Mon, 14 Dec 2026 14:52:43 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id A08D440679
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:20:41 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so16821445ad.3
 for <dev@dpdk.org>; Sun, 13 Dec 2026 22:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229240; x=1797834040; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=TmetU6K44P1PpdLz2bBg+g/FgeM81PKZ8E6t9rKMMVqP+PgL/1ULS/2xyIOvF9uOS2
 xw+9UjDhTB24lJZaVt04kzh3PDXUo3pKE9a6KQYG/XFHrqKQ0BfzDPHFn/hr5NuzWV0a
 OAt3BlKAdfQDJ4n7GHOEJ2J7GAoJMnmQU+36Sc1RxMH030eFMn9xyf/WHnh2o3ZXxNOp
 onOMsDq7j0ywNCpR2xlgTKZCZBUXI61iH/HI3BMGXZ3szfhBa0ibYbWFIUusM4p49kaa
 hLgxwIDa3FEZJ8SJ3gGyemsv+kkY0qb1uLU9T/zh4qlt2ktmnT3kWEne8dMMot5ezTwJ
 XNlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229240; x=1797834040;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=Vinkon+FXdtYS+vX5FECDXtXFvpqlokIONNAt8vcY2Lv0RHPuOLi15EoYCb0OZIS+R
 o3yNqdupus8Bq0a4n/faf6FvOcWLGet60FWFXp25wb84XBYofpeX2fGIVgbagZK/l2wk
 UcdA6JIx+vAmPVERORbbzQIf1Pa9bLKQGICC2obOgSDe2vVWQBo/SMKK829hBP4ytX6g
 NUdqebWIG1Xezfm4i4KPxN0D9P/t1HT0abtL5yzeG7WuZPCFAzCxY+2slD9iZ/fb4d5g
 H0+baFvXM5hiYjTKabXeDyGFHBs2rQemluonT/dEwtIFUCje/vmgQM2JWjtstCMFQW1F
 vfKw==
X-Gm-Message-State: AB4q+uHfl3ZkEiHCCOxWsr3AoBWDjR+/7x/b/skXlYLFtRAjwJcFqkcL
 Ih12Jv+9pVZ17tltSxgNO3aU//2Xb/JCEU19hA2fT591iiZAkHLWX6w0njYY9g0o
X-Gm-Gg: AZFdTZe6ky5CYIjTMvc2AVX5tGXt7nRasdnVedJkQ+YGGfzlej7yWNcJY0lmwncFw5V
 apVsy3g+4FQpWAXmePWctL24Bzej2d7cN4iGw/Hom1OzmjVVAHEoLWg/GbKBC+Up3aZS3ZvvA3/
 yIEPLLpvQI5UH56DHEb6RuGcCAqeuAj+kk5xArCFgJl0bKHkRhHqBtpSzoRFqMj4WxBtn9hyo6l
 OYZec002TajwrepmQgJFc1Tj0w2UfNF5TfarCoeFyUeGwRX6/e8sv6rnI3zRPKQN/zfcANRsHs7
 LZSVpXk99LOadbr4IoaWCtW/sScmKIMo6X37Xq12vQydbRC4Irgb90bef7reibiTrnHr54RMdT+
 UGwW4KSrr5DLf5J02fsgoYSa8sBJr1WuuxuRCSPjtNgyuFShZzuefXb6mtncEQ2drJf2cvIBBCv
 5XBgXC5fTW/upwbgGNmTfDR8Xyu8YkRh7Etbvdg/OYPQwiS72Tk4f6194NP9Y2iFHsaMzq9TlYx
 9wQmLWZlHs0lamfp6ncA/Xv+bvZj8lBkTiRqLO1v1z3EXBUO+dZb2NVAkx6bx3vo1UUiIa7TReF
 PPpYU0x24dunKD1WSAk0mZl9ZvHwb2mQO+MhHdlqhKEKAX4kOC4MQyyPym304aPVhSwj17Jf/0D
 0q4VgNg==
X-Received: by 2002:a17:903:2285:b0:2ed:21fb:e762 with SMTP id
 d9443c01a7336-2f49f51928amr47069485ad.12.1797229239852; 
 Sun, 13 Dec 2026 22:20:39 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3bba958sm32477595ad.76.2026.12.13.22.20.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 13 Dec 2026 22:20:39 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: longli@microsoft.com, weh@microsoft.com, stable@dpdk.org,
 Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH] net/mana: fix null dereference on VF removal
Date: Mon, 14 Dec 2026 11:50:25 +0530
Message-ID: <20261214062025.33429-1-amiyaranjan.mohakud@gmail.com>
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


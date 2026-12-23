Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F62606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otnycZY9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A4B5640241;
	Wed, 23 Dec 2026 17:54:52 +0100 (CET)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F2564003C
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:54:51 +0100 (CET)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f7470ce351so19927785ad.1
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798044890; x=1798649690; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HQiFgOemajTRhggpORZtwvHiIalYvQGpZQVECuD/z5E=;
 b=otnycZY9QHq/r2eP2cZLqB3SmM9RpkP7w4S1jVvWJMTCym7xxitltQyerJaztKhWUN
 uol57tOqe3wN8NBGw6rdyG/sPu6s7caNbhc3SeLIrzQ0NnD0ZuYt5C415zuik5DYtCgT
 ihaZ0Oqw7192BwVxTNP7SskgOpLPzpqNIekHjiPJRbyOrBEvEs4koewsqjajbXTeuWvI
 G+vAFLfTOCr3olf64F3Z09w8k4ASe33yrlTFlXL3L0LSj5q+qr0XsRN/T18CkApL6+Vj
 ZjA0UgvGvSJibhGsQbUD9yFqh6z0CMgyDrMUuvw95VPChTA+LUVOs7a0DlUL2s+rr8Tg
 ejlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044890; x=1798649690;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HQiFgOemajTRhggpORZtwvHiIalYvQGpZQVECuD/z5E=;
 b=Dawktrs3aCMsMhubtn/G4B88i6R1LvvfLmm09sSScSTpNMItILOnDGClTtinvlqxCy
 kFjLwWX0E2TyBvdQWql99Cmvx39GHc1P8zfD9sfNnaeoYuXQwDcZ5ckh+sFFzjRs4VPd
 iHB0UaHKfXPu9tfOt3KP5Zpm+pKViw1xtzpvNlKxkbUjkvPdg5MHm2ecM0qrJcAKmGCO
 WB4MMHXGUoQbHcjQTJfsgeHEEt9vtY374GaaBI5hWKAyl9UayjsAnKuG6Uslvds4Hxj4
 uUAqyosKoJImK2k6JQdZwcjztNsoSw7zORSN4rMwL84N3x+yAhGy62d1wBdYHqaiAy6q
 1rNg==
X-Gm-Message-State: AB4q+uFEtVp/Rv9X9kUYo7lNeYSY6IuaFGHhjdA1aHjfZLnIBpnJSb6W
 /s85yRwvalwE/UrE8+ZIdFDerAKaWb9rlBJB5+P49rUAGQ14pSETbyJ4H0h05Ew2
X-Gm-Gg: AZFdTZdgom1bEwEGRIi6+d7CUYSk0faQYz0F2USEz626/gvu7KaYQ5nglRyflK9mWoV
 MeOKxzBl60c4GunkB6PGydOhrbkboHJALKSFZw988ilXNVstiB9TgzOEy/m2ucHuX7P+ZqVpKBW
 STExocd0XwocjPqJM58PT7XMIyErU153iD2YH3QbcQU3VzrhPx27HPWjKXoY8U2Wn0FRY+0ncyL
 Ogy/X8xgUspTVN+T9YyjF2l5eYZIr1xuWRVp6JgVkgOuK2V7vnPAlVrTPlb9EMFjIbcKryubXr2
 RCiorX4keWB2eo9UIXgYiCtVOKbn8qx8gL9kXYN2KSV1DqxYEMFJMuUkA7QXrlqdnK7lJbgk5eI
 5LXskG6kGNf3cvuD0seWe0xweAVGxUjgxNNDbmXcIZx6RWjrYCCI1oeSNO27Xk/+/FAi/0DDxdk
 FppBM7s/TrF+BbIjEbWj/FbYg4lNGbX/H5K9G7ZE24UnQHkKftlNi0ntBe5ItmI5fTL1BNIuOou
 SWLsRfJKFFUwCOWpKt7qk7aJw9g6XTMOMQerI+dC7sxpDgNXlnozsn2WZxGsE8qD0nWVgFhxys3
 V+1YbBG/DTsfGry8LAqqE6ExXnnO2RlCh/XQAvVQnWzQgMMe5XKqC2fw79yl
X-Received: by 2002:a17:90b:1a8b:b0:3bb:b48d:8f94 with SMTP id
 98e67ed59e1d1-3bbbaf8e1d6mr5228369a91.4.1798044889695; 
 Wed, 23 Dec 2026 08:54:49 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm19377909a91.8.2026.12.23.08.54.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:54:49 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH 1/2] net/txgbe: keep FDIR software filter on delete failure
Date: Thu, 24 Dec 2026 00:54:29 +0800
Message-ID: <20261223165430.53335-2-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223165430.53335-1-zhtfdev@gmail.com>
References: <20261223165430.53335-1-zhtfdev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When deleting an FDIR rule, the driver removed the software filter
before erasing the hardware entry. If the hardware command timed out,
the software record was already gone, so the rule could not be retried
and restore no longer tracked it.

Look up the software filter first, erase the hardware entry, and only
then remove the software filter.

Fixes: 08d61139be0a ("net/txgbe: support flow director filter add and delete")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_fdir.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_fdir.c b/drivers/net/txgbe/txgbe_fdir.c
index 8e397c995c..a5bd5d07db 100644
--- a/drivers/net/txgbe/txgbe_fdir.c
+++ b/drivers/net/txgbe/txgbe_fdir.c
@@ -867,19 +867,28 @@ txgbe_fdir_filter_program(struct rte_eth_dev *dev,
 	}
 
 	if (del) {
+		node = txgbe_fdir_filter_lookup(info, &rule->input);
+		if (node == NULL) {
+			PMD_DRV_LOG(ERR, "No such fdir filter to delete!");
+			return -ENOENT;
+		}
+
+		err = fdir_erase_filter_raptor(hw, fdirhash);
+		if (err < 0) {
+			PMD_DRV_LOG(ERR, "Fail to delete FDIR filter!");
+			return err;
+		}
+
 		err = txgbe_remove_fdir_filter(info, &rule->input);
 		if (err < 0) {
 			PMD_DRV_LOG(ERR,
-				"No such fdir filter to delete %d!", err);
+				"Fail to remove fdir filter from hash table %d!",
+				err);
 			return err;
 		}
 
-		err = fdir_erase_filter_raptor(hw, fdirhash);
-		if (err < 0)
-			PMD_DRV_LOG(ERR, "Fail to delete FDIR filter!");
-		else
-			PMD_DRV_LOG(DEBUG, "Success to delete FDIR filter!");
-		return err;
+		PMD_DRV_LOG(DEBUG, "Success to delete FDIR filter!");
+		return 0;
 	}
 
 	/* add or update an fdir filter*/
-- 
2.53.0


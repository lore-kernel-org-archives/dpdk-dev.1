Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A33606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNiOQ3v2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C0D0440256;
	Wed, 23 Dec 2026 17:54:59 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id CA4AD40256
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:54:57 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bbeab7f0c3so381409a91.1
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798044896; x=1798649696; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=skt/FAY3Gt9Rj2qklunYcB8tz2btAvbM+Jq0iMJyOyA=;
 b=kNiOQ3v2rDt6MGQdMYfhVyKw5gEC7a0UHb/a1izjip/qJPf+LJc7RX1+AiL6bDVD80
 U+1xQIF5jqWsVtKpGCbUseldijefLSoYSjk7HWX6PNlOT9/dWkKxAma4PTR7UpDNMGwN
 3igkOB/OF6X7BQhR4ER81zjdUTtQzJVTmjNMDsK+rbPUggrnEHkEaQotvB2uL1UTgQ/O
 bsWfvknTOOsVzBbLQELX7ZnZmUUEKXFhT3TbLVlqyUGmH2PNNoZluUWl5VHBUNBLMNtK
 NcoQzKKayKthEVCChKoVXtPgIP+PUrHrS4i4YrAYiqS8WLBnYYtQ7LDmdEsWnCgLNaBY
 dQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044896; x=1798649696;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=skt/FAY3Gt9Rj2qklunYcB8tz2btAvbM+Jq0iMJyOyA=;
 b=tVQDBU6vrNRfkbaB1ZdQdRd1ldRR7gYuqbcYvRo0KiQobWmh9THAACcB50XE091320
 HUe08CX947CAEz4+P9O9LI+QxZLygHUn1PzFbLTiJb0TAKNBSg+abm56PdwlDvrQMaWZ
 ezwyT59SKjaJGXjQVDfsIO3S8MLDL4RuJ3BCOHPI+XZFpPC5wym8qGAHa+gbfIiEgb4G
 DStrKrzhFM/bGI/6WN/NQwtFgXewa2Gpt5q5KhPpDuSiaDM025+RKObFxXZw3MbXL5m5
 6wpZzDQZGZzSPLd/LQ624/jXA/h49xbNujpziZBhic7o6VzALPpjw853x2Njf+56l61o
 QD1A==
X-Gm-Message-State: AB4q+uEGEDgBuxLhbr3MLEPjjP7NKZmG+g9fA5xvqJ9FUKWvJQBOZVOS
 2o8LQIN3yLh0zewkXuZR8/PgIo/4wrSGnaKw2YtQQzdJS14ddb8Jb/Cn
X-Gm-Gg: AZFdTZdoaoxYX/X0xfnORQJymjp8NQ2ZvWs0dADj/o+hwr4OH0EOlF+B9yiYgkxWWEH
 +go09v5BpFSZUi7s/mgvQruweNpeC6O9vdaPpfccGzQmmMEr4x4CfynS+n5bEuUPUMTWupzobyr
 oFdyYNnXBZl0qDKcQ4TtkOh8WefzHKgnWG8MJfJKDSGtSETtkh96GHiHXSs2rZNtqeVqqk1lOL2
 FCxYoIReVqtDRckNmvnUZ635UbSCU/72HvjpIU4dTrM23SnhQvTXDHNkdWQrD+jVofoZTYUhhM1
 4qzUyBaQ6WN8pdZWKOOWTRjmOOnfvt2T82i+/TprjnaYgK50KO+forSqkFPY1pqa1EuAsr2M/lZ
 pPSKPnSAwUhP1CikKOT17ERB4vtU6rHsZId2yMWo/OSpGaDIblph1qngauuZ03pfdo6yv5OsXlw
 ccF9zy491EB7qwqQ+Tgj5/250WpF/2gvcyiU2gED7bm7Ds+Z98V7mQk/tJ1t+PIZ6vzIXny+anX
 oqK6WwTmb1Cd8W3FMvbGs7m4EuyGzhCX2E5z9ILxUYy911CWxoEZ+4bSjrwIUHRqoZTxkJ3LqJB
 l6po4smXPxhyG1vM8Jbb0a2/lt3N6SKhhyefZAzsDlwhz8fxKDnBFGgzkmnv
X-Received: by 2002:a17:90b:5288:b0:3bb:8532:9c5f with SMTP id
 98e67ed59e1d1-3bbbb7d4a39mr3459704a91.40.1798044896215; 
 Wed, 23 Dec 2026 08:54:56 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm19377909a91.8.2026.12.23.08.54.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:54:56 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH 2/2] net/txgbe: keep L2 tunnel software filter on delete
 failure
Date: Thu, 24 Dec 2026 00:54:30 +0800
Message-ID: <20261223165430.53335-3-zhtfdev@gmail.com>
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

When deleting an L2 tunnel rule, the driver removed the software
filter before updating hardware. If the later step failed, the
software record was already gone and the rule could not be retried.

Look up the software filter first, delete the hardware entry, and only
then remove the software filter.

Fixes: ad1a8a27c910 ("net/txgbe: support L2 tunnel filter add and delete")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_ethdev.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_ethdev.c b/drivers/net/txgbe/txgbe_ethdev.c
index 81f685722e..73917b8194 100644
--- a/drivers/net/txgbe/txgbe_ethdev.c
+++ b/drivers/net/txgbe/txgbe_ethdev.c
@@ -6097,9 +6097,10 @@ txgbe_dev_l2_tunnel_filter_del(struct rte_eth_dev *dev,
 
 	key.l2_tn_type = l2_tunnel->l2_tunnel_type;
 	key.tn_id = l2_tunnel->tunnel_id;
-	ret = txgbe_remove_l2_tn_filter(l2_tn_info, &key);
-	if (ret < 0)
-		return ret;
+	if (txgbe_l2_tn_filter_lookup(l2_tn_info, &key) == NULL) {
+		PMD_DRV_LOG(ERR, "No such L2 tunnel filter to delete!");
+		return -ENOENT;
+	}
 
 	switch (l2_tunnel->l2_tunnel_type) {
 	case RTE_ETH_L2_TUNNEL_TYPE_E_TAG:
@@ -6107,11 +6108,13 @@ txgbe_dev_l2_tunnel_filter_del(struct rte_eth_dev *dev,
 		break;
 	default:
 		PMD_DRV_LOG(ERR, "Invalid tunnel type");
-		ret = -EINVAL;
-		break;
+		return -EINVAL;
 	}
 
-	return ret;
+	if (ret < 0)
+		return ret;
+
+	return txgbe_remove_l2_tn_filter(l2_tn_info, &key);
 }
 
 static int
-- 
2.53.0


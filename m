Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52408606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kQeRkBii
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0163342831;
	Sat,  5 Dec 2026 21:53:16 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id B1F0842D7D
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:14 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1423444a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503993;
 x=1797108793; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=kQeRkBiivAB0YxQtebmAvJWaLzDZJSwLiKOnejSPfpXzgoGR5y+I+WbSVvpBMbBKg6
 cN6xiPKdyiMwZ0BYZscXPGpp2DHcZ5X6v9RuUGwLn2iDpytqzV6LvZjmY2Ba9cXzYzvh
 SNxFGycg7+k3jZLs8AtCFZ8gyRcaD+MyqOS/StTbz1YvnPzjXSXDIlyr2orUZLr9964R
 K9BqxKEuxAk2koDq141t7m6lFBvUwIRoJEFfY/zTN2w2YIngpCsSQ8MSNgZauJRqRkGt
 yS0AO86pf5J+k6piwCG2LekTQfpiLNxuGD+UTwsUCME7NFoRrp1Q+ZKCLC7jdZvhf52j
 v8gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503993; x=1797108793;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=LIlepM8pUzFURyZwS7JJlDE/r/9SrTi/cdIvNAEKonTCXOs+bnIflYyh7ZElpE4wCD
 1tfspVrP2lgOk3RqO7s6orastZghHLYKNiOyfWyi0uhzxqsQS2AxxfZHdFgoOfM2nabf
 zt1t9+8Gr8MDhqu69TdaC8X9QdOdIssDPHDD4wkMIgA7OIEP6kk2qhoGNmWlxGD4T8oS
 4ZO2WEG+FGxzPPiS3AJTArft2MgeQicG8wb7AiJ5siJGLPe860ME+W2iOS0lPs4R4Ctz
 xGYkr7Pk/vP6UMPtxCEAiehVSEpEBUKMTI8lkBv0wkCYUN2P5hAanuX+JiCe8e/wJynz
 3SAQ==
X-Gm-Message-State: AB4q+uHmHcbjBnlUojJ+CV1fXo/CY4JiaxncvR0Id/7dspxQDNyJ5j8D
 8oy1RkEh08IcLKj5Xc/B4mPR+JF6yWcGInritW1UFXkh0P/E460z4vX5GpyPUSKrDjr6Ae+++uc
 rUNx8
X-Gm-Gg: AZFdTZeBBaPoIzPkIElVSXPg0pbAzlttbQF43kiZVrArCPicbE6eFW8vxbbS6wMHDkl
 sSFm5OwUtBlJqvdC4EAT/QisuObqM/8OAMI1ZOO0PPO9mF5ar83nzo3eGoVTmfUMbPkdnaWCF4M
 5PTu6Q1radTBm4hZNIxo8cXnOcwBeiqBeuc/pcZ04V+DUxTzPdi9CVB0vnzIQotFQlgQEwl0aHM
 y9e1N4hZlbOMfjEPtddtYwZfxuA2NbCgS1emNXdCfUTzo9mwoeEKzKke45TnuB7gPWk1194wTCu
 stBJs4GAb3THpN24YJ+Vq1v5etQ4YCU8i1ZGLoQKOqgqQdO/AtvHV4YebSuhw2cE75ISrVHbPIJ
 hYa9mhrrKnj7whCf9rHDgjeiTrKASI4NcjsPE7FAbl9750OJ/FLIlC3LVbkGmxElAefXHa1soa5
 HpuL9huLs7MrGCEXt2tQWmvA+o6BDiN+AXi4ZwOL7T8CWmAmlqmnjvckR1f9PBGBunBy15+yBKC
 /nTXNFp6kJ/3HuJgzybzhFKwgZMj50PIRyL8OYYNRcQBBhhQWMue6OSyGlDFhFK2q7PJgfVjVs8
 Ha93H3Q+VrxghBEkW7i3oKKfmI+RXmSVsVujc26JUw/p6woR219Bniz91AxfIDrR1Jno
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id
 98e67ed59e1d1-3b5e06723a4mr4739107a91.64.1796503993223; 
 Sat, 05 Dec 2026 12:53:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>, Maciej Czekaj <mczekaj@marvell.com>
Subject: [PATCH v5 42/68] net/thunderx: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:13 -0800
Message-ID: <20261205205221.1131118-43-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nicvf_parse_devargs() uses atoi() on the skip_data_bytes value, which
cannot report an error, so a malformed value is silently taken as zero
and the argument is quietly ignored rather than rejected.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/thunderx/nicvf_ethdev.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/thunderx/nicvf_ethdev.c b/drivers/net/thunderx/nicvf_ethdev.c
index 2ed4390522..80b397a05e 100644
--- a/drivers/net/thunderx/nicvf_ethdev.c
+++ b/drivers/net/thunderx/nicvf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <assert.h>
+#include <limits.h>
 #include <stdio.h>
 #include <stdbool.h>
 #include <errno.h>
@@ -2149,9 +2150,17 @@ nicvf_set_first_skip(struct rte_eth_dev *dev)
 
 	for (i = 0; i != kvlist->count; ++i) {
 		const struct rte_kvargs_pair *pair = &kvlist->pairs[i];
+		uint64_t val;
 
-		if (!strcmp(pair->key, SKIP_DATA_BYTES))
-			bytes_to_skip = atoi(pair->value);
+		if (strcmp(pair->key, SKIP_DATA_BYTES))
+			continue;
+
+		if (rte_kvargs_to_uint(pair->value, 0, INT_MAX, &val) < 0) {
+			PMD_INIT_LOG(ERR, "skip_data_bytes is not a valid number");
+			ret = -EINVAL;
+			goto exit;
+		}
+		bytes_to_skip = val;
 	}
 
 	/*128 bytes amounts to one cache line*/
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B4E606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TKjt8pLl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B930A427C4;
	Fri, 11 Dec 2026 19:30:25 +0100 (CET)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 6F8894278F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:24 +0100 (CET)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso876433a12.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013823;
 x=1797618623; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t7K0GN4YK5pyHbsxAvZu0AKg9nTxkJT58V0+B93b8fM=;
 b=TKjt8pLlvsYGe5lxwNzvbHDk/LJN4twxutrOk21rdzmpFkFjhhz/v/SNfpJp9nMJSW
 dHLAgLilAg7zrNr2FdKutCJdnZKtQLfg1sd/nQR3pj3L6WqQ+wyiXTeApFZ5nwBNlaRB
 pkMV8t8xzYTW/VJ7N1oM8+xg4k3MePNaSOlHwfhA2cnh+INeB/Sh3llu0xAgvzZ7T/u8
 hY1P6ANF9Wr7x9uaKDbONWRjvYbXxJ6H0ne8So56J2foQem1k9ARnFcuvkV7F3Pggb7H
 Uh/WsKV9+eQwa8sx+TPYjfQzO+OLz/mRRHxZ9Byux4GyjcHFw5vnRXpDWHNKnwzvVOOQ
 0Nug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013823; x=1797618623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t7K0GN4YK5pyHbsxAvZu0AKg9nTxkJT58V0+B93b8fM=;
 b=WmMxH6fPW53xOXK9MKgvmVwmWsANwrdDblHyAQveyUErm7Xyx7E5ZpUZ24MDJPFoAE
 MxwHjsb2Px50F6xGWtko4kQdVFYqOamCFkaURpkuyyaD3+X+9qjxkc8W3ZFcRkk2EZoG
 ckKvdVx3a+ZqESw0i3cEZASQIjsSyNPgHQrX9EghX3dF4OLli6UsUBZRO0ZOBAfEQW8p
 EF9KIWefB1kED2VOXfYe0s7583ZgqbEmErBPbmX3c9MH1fepEdLxD3AgXvODz4J7RX8v
 J3xMajgP0K/VLnD1qng/VK7rclNzXFVH1fiEOiEvhlJRDbxAEjfEQmMl4fp6j22NxpYF
 6/bQ==
X-Gm-Message-State: AB4q+uGEQGqeRuNWoy8u28p2uU46MCUQ2duVSjVQG2/NCuFcf+RHvDFJ
 bwJksAGxuV2htacuzaQwjpjn3Ut63YyAv7xCXcE4BGrkooEzoxah+WGpqfdCKkK8FADMQCS1YyZ
 hyJoWLnc=
X-Gm-Gg: AZFdTZfRDcLvHANOPjwcQPR4P9/7shHK3a2uO3ptW55cHyaYDpw0bjF6CwLHXmKH4uL
 YhvkqsO81xwOOkWmlle0ihj6hOqmxfmLZzIb1FEy3f2iRmkmccn3qu/Q0Wm9YAyNTE74wIIOVl5
 GXaEQZ6NzY0RumAeQA9g/iFn6pbVOcx3xdXlkUrw9bLCR1lA54pbveuMgbiN7iU3dGXD4UaoCy7
 1gLaOYoOhvDRCZx8Ye0aEiJOf5Bk16UnI6yE68M/RyXk8Qbj1nf7BLl0YHd5XwfIJrj4sB/ZrbF
 RNljX8mesapQUbGk8nu+Vj4VCOzhqA8mYBiS6q+lz0QrkKzRWnngDIsHKU57VEZxlSBaO0PDUR6
 lqZ4+2eFOxCFlkX6Sf/UlnwYB2L+HtP9D2L3cxpCkMwMVElGTn4DhhDbjI2SQV/5OYWND8EU962
 rZwAeYXl+R855djfJ9f75GEBmbhfA53AWkfjn53PVdBKOfb4aBAj3fnjw5M0QTH27+cLKt5bGEk
 T+fjqay+KGmbsUHVSe49CN/rMfQpY1s+OdsBUv2UUHYKuNxtUCRlH8GjirY4Vaa4c1/yAj0PtCG
 onv6QOB+96tO+OShUjHpR7eiNVWkHreS4pLx147miiZDaDFq/5NmHEB05XVuqnrkPJFC
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b8ba1c6724mr3383611a91.3.1797013822475; 
 Fri, 11 Dec 2026 10:30:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Ori Kam <orika@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 01/19] ethdev: mark flow error reporting as cold
Date: Fri, 11 Dec 2026 10:28:29 -0800
Message-ID: <20261211183019.955767-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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

rte_flow_error_set() is only called when a rule is rejected, and there
are over three thousand such calls in the tree. Marking it cold lets
the compiler lay out every one of those branches out of line, without
each caller having to say unlikely() at the test.

rte_log() is already marked this way for the same reason.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/ethdev/rte_flow.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/ethdev/rte_flow.h b/lib/ethdev/rte_flow.h
index ff1ffd03e7..d406efcfb3 100644
--- a/lib/ethdev/rte_flow.h
+++ b/lib/ethdev/rte_flow.h
@@ -4745,7 +4745,8 @@ rte_flow_error_set(struct rte_flow_error *error,
 		   int code,
 		   enum rte_flow_error_type type,
 		   const void *cause,
-		   const char *message);
+		   const char *message)
+	__rte_cold;
 
 /**
  * @deprecated
-- 
2.53.0


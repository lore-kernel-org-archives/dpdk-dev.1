Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3F5606A327
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J3rjNAex
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3F4E840A89;
	Sun, 29 Nov 2026 21:50:27 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 8DF6340A77
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:24 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso6401386a12.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985423;
 x=1796590223; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JWn/bQguXSE367Y+i3O4Po08oEEcGL+FbcpvlaTOp4M=;
 b=J3rjNAexgETgH0xtSzFLm5lI6lqyDbzywhynKvby9abz829fY51drJo2PejDm41kYz
 FZv1294YVEYhjK6qqIi9BasQiAyoJsw7SPLoTB2ynpdiZkIohae7f40qyFwo0gQJOW1a
 BmO1Q+eRtJHDwHqQ2xRiUclApBKH6oEb0nGVXfHo5CHGEWZueC3scJnrmf57sIK5S3es
 jx2/Vk0PyAUmgayWGTYyLq7nfq8Y6lINZd/wFt14gBT+m/Q7E5Q+xX3uh+smfHUkix7z
 yXajapUw1tMidNRDvIToMXNWJIwMJvPB0SEzvTawD27l85sAAb1lg3mlJ0sIJQ0KjcrN
 NuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985423; x=1796590223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JWn/bQguXSE367Y+i3O4Po08oEEcGL+FbcpvlaTOp4M=;
 b=is6IFKH5tnfoicQMjsomE+QvlU8MeVPhKD+U7/cB6Q2gixjiCNrTL7SQnePz737bBX
 u6TV3wjDXY1XWiVTm2eUqmNTktLkDC6CdeNdS7WtvpSt5ePQ5O7Iut/zboOSu45ozYFl
 1/Q+boL53suGv8Y0qCuDrJknma+CXnyWupFU/YCViWFafQM9C/CAP1zLpwf1E7pvZ8/M
 mhQv+spEXaIRVGJSwJXr55LDACO8qiMto7MBU4XY1hYObyxx1j1fDO7gnxpOjmOefl+u
 Zx1LR4bj3GjeDnO5O6i8tE0512TE2DpvXy8KS66xO2N/8roFe/8JkEhiQbvPKJrTzlaO
 L6zg==
X-Gm-Message-State: APuU4Z8uk/pTRSnBbp2mZL3jZqrSPPg6cPjiVk+uVCG8EvlNTnfsz92m
 WWR5Pis0naf+gzzITdi3/Rvmu3GjYljO5CQsvIad0T30vnGbKU3hOE91e0utGlWF7jMrDSsK4sA
 fsEiN
X-Gm-Gg: AZFdTZfjEnMMbSBRbgCbDp/PUz41VOXHNLx6pS8Av2Bq0HTTSI4cIrWR5eKvx8MCaSO
 EJzplCmmnykzjbmi28mQqfjsle/VrvF5CfpekyVuMKEyXGNQ9xnDvADpVX7rnJfySi4UtxpS4dd
 YkZw4PB5KbUCsjECqg5mNqsCW1MPA5AOYqbPONiLbkl12YEcE0SWycg+I/yFUYGBWBlTXknNfA8
 U6QM7s6cqAqOgpBBUsdJI8NJ/mRyrl5RSzA/gPmFm6AAYL1f8k1zBSfuXSpfeC+cYa2rKq3LVPA
 T4mUasZ3yztPv8w9YWYqKOL3XioiD77JLLYxfkwYPXZPZfO6is+buI5zUp5maqVOgM8TULToS9g
 CRK65gUv9bUFDfI/cQ19oRxki6arYHhtIh1utI6KH25qjIrsoqnjNJzlhbqVMrKBRYlm/ibJGIe
 F9tRjSN8RI67CkKjKskN2snG4LJTEv/sz6LK4Oym7uk0hLYw10woTV+i/0TAmY5/A1FRGH2ztmL
 KZuICo17fCu160suBldeva+PZq88+IfO2/+4Hb3mjphNFjXhzBp8B3+iGWZnPf8xocY1u2uA7AK
 uB2zNkJSU1yKoBH107e8dG5D0uCGzfBCaDPwaE9MNDmTobFs+bX+04GCiT/CRkPJuDme
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id
 98e67ed59e1d1-3b41c9b2d39mr32083591a91.22.1795985423025; 
 Sun, 29 Nov 2026 12:50:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>
Subject: [PATCH 10/45] eal: make per-thread epoll instance getter static
Date: Sun, 29 Nov 2026 12:48:55 -0800
Message-ID: <20261129205006.1440292-11-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

rte_intr_tls_epfd() is only called from the Linux eal_interrupts.c.
Make it static there and remove the declaration and the FreeBSD and
Windows stubs, which only returned -ENOTSUP.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/freebsd/eal_interrupts.c |  7 -------
 lib/eal/include/rte_interrupts.h | 11 -----------
 lib/eal/linux/eal_interrupts.c   |  3 +--
 lib/eal/windows/eal_interrupts.c |  7 -------
 4 files changed, 1 insertion(+), 27 deletions(-)

diff --git a/lib/eal/freebsd/eal_interrupts.c b/lib/eal/freebsd/eal_interrupts.c
index b29a2b174e..e6c2124344 100644
--- a/lib/eal/freebsd/eal_interrupts.c
+++ b/lib/eal/freebsd/eal_interrupts.c
@@ -742,13 +742,6 @@ rte_epoll_ctl(int epfd, int op, int fd, struct rte_epoll_event *event)
 	return -ENOTSUP;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_tls_epfd)
-int
-rte_intr_tls_epfd(void)
-{
-	return -ENOTSUP;
-}
-
 RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_free_epoll_fd)
 void
 rte_intr_free_epoll_fd(struct rte_intr_handle *intr_handle)
diff --git a/lib/eal/include/rte_interrupts.h b/lib/eal/include/rte_interrupts.h
index 85b5546dee..cfc3562a33 100644
--- a/lib/eal/include/rte_interrupts.h
+++ b/lib/eal/include/rte_interrupts.h
@@ -322,17 +322,6 @@ rte_intr_type_set(struct rte_intr_handle *intr_handle,
 enum rte_intr_handle_type
 rte_intr_type_get(const struct rte_intr_handle *intr_handle);
 
-/**
- * @internal
- * The function returns the per thread epoll instance.
- *
- * @return
- *   epfd the epoll instance referred to.
- */
-__rte_internal
-int
-rte_intr_tls_epfd(void);
-
 /**
  * @internal
  * @param intr_handle
diff --git a/lib/eal/linux/eal_interrupts.c b/lib/eal/linux/eal_interrupts.c
index c63956cde5..9a5fb0cd29 100644
--- a/lib/eal/linux/eal_interrupts.c
+++ b/lib/eal/linux/eal_interrupts.c
@@ -1315,8 +1315,7 @@ eal_init_tls_epfd(void)
 	return pfd;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_tls_epfd)
-int
+static int
 rte_intr_tls_epfd(void)
 {
 	if (RTE_PER_LCORE(_epfd) == -1)
diff --git a/lib/eal/windows/eal_interrupts.c b/lib/eal/windows/eal_interrupts.c
index 5650b84d1f..ad25e66d23 100644
--- a/lib/eal/windows/eal_interrupts.c
+++ b/lib/eal/windows/eal_interrupts.c
@@ -297,13 +297,6 @@ rte_epoll_ctl(int epfd, int op, int fd, struct rte_epoll_event *event)
 	return -ENOTSUP;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_tls_epfd)
-int
-rte_intr_tls_epfd(void)
-{
-	return -ENOTSUP;
-}
-
 RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_free_epoll_fd)
 void
 rte_intr_free_epoll_fd(struct rte_intr_handle *intr_handle)
-- 
2.53.0


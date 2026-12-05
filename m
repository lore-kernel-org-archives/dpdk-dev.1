Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EE1606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z3lUKR3X
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C3514427BE;
	Sat,  5 Dec 2026 07:26:32 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 50F2742798
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:26 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so919036a12.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451985;
 x=1797056785; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=Z3lUKR3XWmQQsz/KxJbEUqjMosYGFcUWiAcKcbt4R0XDUu6PhtvELCGc4NhFXbUOC9
 XER0RjaDx2RXfjVbRIm3kR7vkjH9Nq9XBkPrAI4eNo/Zc2ffxJ7+VFpz7YeRBFWU7z4b
 0zH3eiIt4MN3O4RZOzPymLrP24m3KrowBqmnqrVWYszfhzYvNZwOq0AoIBS749hudyYE
 kROtlKSpj5BQoDpBrg3KzSmJMEP8G6k5AF7QgIq6Stk5PRa/pzWqH55sttZHpwMcrtvC
 6+zL+kJ+9yaCl5cDQ4BDhIIUyU2S6RKhr5K81YYjIoCOrIPzxMPXk49p+JP6SOCCpy92
 jGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451985; x=1797056785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=BZwJX288K+XasU3J/DyhSFUt5n5pQ+JC2UcVsBHTesxuMQZPhW3H60rZH66+TpDQ4L
 YiZm0rUm/cdmMi2CE+kD3JZoGTNQz28gxjYXp4aI+YIpYr8F4tUa/y/oRTljZOcQ2NxZ
 J/rmIHLbx3Sbx9wTeNqNgLKmDBtcGlOQm0ggtDgG4Ojxzop4/ek5x5NK9mUYd4iETgu5
 MyRlx/cOtiotg4xXBTzbm03dKdtpYsUJbJ3y9U9i6uOY27D6ML6RfeYdN3pxBnVxpxwO
 i6C74aOpj4qUEd8lw8zRlSE6/j7z0AXxhKjWiRjL3IM+OslGjcsmaK+Itg0AGcTtcAui
 v4vA==
X-Gm-Message-State: AB4q+uHwWZHKAQOuWo0+3Pwn6vviVJ5mmA5AQUhAKHgGN4zztVPVFTyF
 5FTSUl4mTLoqgJ0XyXeP089Fq1PprewVbGukbCkzRciI1IaPwHMAlrbo7RmRL7jqLqS+3muqB9i
 vyBuB53o=
X-Gm-Gg: AZFdTZd4oGxk+CzuFaXeMgnkHkwJHnvwVJu8fXvsoqz2lyZSGJ9aVDRnlwXxMmlfuAZ
 sL1wMR1BDDzzAyjoo+313oYp4OV8s3RPsSNvj7WZcurbrffnQEdQeDtPbENbrXGPYNr61oqolIB
 alEVfqr68tcuQ7GQg1rLW2QoD3E1yLO1M/pv9u/b6aqWmC0m/cQ+J/+/4tUR+fAJEiya3TAl3OP
 qikLK4AZsLkDd3Rvz+bHhTT4UTvGOIFTRA/UAO3N6yp1wuKBcRZzJMT58rSk4GB7Npt62JEnVXQ
 I4RQsZTU3wwwNGqYCWtD0mee00xwVErjFglVbV8J6+Pu48D8WUi2uoPYFLKd2xFSpLu+jcOLcmx
 QkqESJWUEFw1QABmc7c+pSPz+BmZFQfpZVWu87jJu07CUOX/RA+IAymf63WwIGlmHY3mgo9gKrQ
 2QjlNw1SN6V+k5NavTkp0nybyMJE9zMjdcb72rFUO+m2S+ykkYdCzajiJJqwJ8bbWoiPuRXaCf2
 Nmb7iAZQc/wyQrjFeBN/5U+/4KJkEs7mBxPOfOlfRwdCrkqQj3a6j4y61TnhrKZkDgfIOhlKZnZ
 BZuCCX9b9pReIoDPnl9baYvF/537BIRQXjmPfybFr1X7U9DqJOziZHCS5hJh/DZYgZE1
X-Received: by 2002:a17:90b:498c:b0:3ad:6090:a189 with SMTP id
 98e67ed59e1d1-3b5e0699789mr4058106a91.45.1796451984813; 
 Fri, 04 Dec 2026 22:26:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH v4 38/68] net/octeontx: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:15 -0800
Message-ID: <20261205062551.19553-39-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

parse_integer_arg() uses atoi(), which cannot report an error, so a
malformed value such as "abc" becomes zero and the range check never
fires.

It did nothing else beyond a range checked store, so drop it and use
rte_kvargs_handle_u8(), which both validates the value and matches the
width of the field.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/octeontx_ethdev.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/drivers/net/octeontx/octeontx_ethdev.c b/drivers/net/octeontx/octeontx_ethdev.c
index 17c40f5708..c36be6e2d8 100644
--- a/drivers/net/octeontx/octeontx_ethdev.c
+++ b/drivers/net/octeontx/octeontx_ethdev.c
@@ -65,25 +65,6 @@ RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_mbox, mbox, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_driver, driver, NOTICE);
 
-/* Parse integer from integer argument */
-static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	uint8_t *u8 = extra_args;
-	int i;
-
-	i = atoi(value);
-	if (i < 0 || i > UINT8_MAX) {
-		octeontx_log_err("argument has to be positive and fit in a byte.");
-		return -1;
-	}
-
-	*u8 = (uint8_t)i;
-
-	return 0;
-}
-
 static int
 octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 				struct rte_vdev_device *dev)
@@ -109,7 +90,7 @@ octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 
 		ret = rte_kvargs_process(kvlist,
 					OCTEONTX_VDEV_NR_PORT_ARG,
-					&parse_integer_arg,
+					rte_kvargs_handle_u8,
 					&params->nr_port);
 		if (ret < 0)
 			goto free_kvlist;
-- 
2.53.0


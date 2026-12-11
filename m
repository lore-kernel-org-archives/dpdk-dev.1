Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0DF606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ateJaHOv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5C53D42EBB;
	Fri, 11 Dec 2026 19:49:04 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id EC66C42E8F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:55 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so873210b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014934;
 x=1797619734; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=ateJaHOv+gr5njQr031SYmly7jCZHTPY0TPg8OaCzUjtkItidPI+TPWAzEKIOAF26J
 oSE7CLgYD0KGlUHtEOkN/jmXWG3GWvLS2MghbiGd5q7Qqb/IWySTH+IC4ayf5rj+4BIq
 WQFMvpqoGLpDEOEz83/twlPtDzTdlFtaxvGUFZOagTysxEm4ERs2eXZJbmgR8iQZtINt
 qOegyfejXqqII03nN1DQNDwrOr1L2fhLzEBPoyyL26oRmFy+CRnVmHP2yW7aXJ9AUZo5
 jnCzh9SbR1nniMmJbMPjPM8utCgLSSWpFJk9+70LkmRu6HSyFXeQLKque3Me+fndKKhU
 PjdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014934; x=1797619734;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=j+HAhxVAQNV9xI8WvPSuH3LGUSqnBL/pps5MRHqy7YiYVK+6wEEaWOXN70GwQ+kHOF
 NHVMHUjw30glV7NesCYjB/YyaNuZWXMPdj15+GgkPD7iH2bvhok6y6EKwMuFZ8qamq9A
 Lpj02TDPacTNL6EhiB0b/CWRsddaaVpnWXaDlYwgzV9ukh6pePqzZBUnzJoWBP6LWkxX
 FDuzhmdn5WPNaIPxuebnCNX9S7fzIQk5HhzWzCRcpjFEFuUzkSpncxHHfi2w9LWrIwKp
 Qg21+FIIbj53Sz2vWYYiy9PDyh0qgWv0dfla4UUZHZpaS59jHJLYhAFv77IBMq02LMgO
 zenA==
X-Gm-Message-State: AB4q+uGb949gtfyjnN1jvR7GLpifexirqaMaiPhTUIDQlbJZNjVbLJx4
 zencBn9Dh546fLE6W9v2wgYs94r3QWqXTX3fOcEoIrlQWdxtKm3HCU8EW/WwV7SpFmdJ4tT8Pa1
 5eqIJ1IA=
X-Gm-Gg: AZFdTZcG0xUzrWlqCThWY173En2Lasdc8MZhIAXHh7iR9l1InKgKQwNUy/VadbCiRkE
 iQyHbz8lTJn3Ww+Mc8ABMpB+BXHeTbui4Rb7dfuTnliqu3GUE6KTupPZi0AuJWY/vP27iEtG0Zx
 fELNc5uNvUNTi/W8P3lZYk3k5EU8iaRVgwplOJ1/xrBaDMS8OvCW9L5GEkn7zD9+h/8AA9B3YOa
 LzKkmugvHnCaQjoaXFxc+QvZHAOtLLDM+cmZV38GgpIQXfRn08PW9VjbQfOhWrXLV8DAGjh9NSZ
 jOK47CF6F3K/+8IF6MZQDg8VU5xRahu35uHSHTOfMuiVD8607XSIlYjIk41cTmb4OSBkkPoOnY9
 VqwuFn+dp5mBbdYsO6AXjIxHQKRJtfNTrgGsvjmcf/y6Ky/mtBZCsa9pm2HQqKlQayjkJhZ3qNX
 SNN6IH8f4OkdunL8ERvbKeEIcqJLgDDU+olFkLQoW1dB/qeCQ0kcGuwk8G9N5dPXsD/GEC+S9GA
 CP1WX0n8xu4nbZ30ssEYZ08cT2QhLfyszPH/3e3tIMnCnQqq0TZz6jn52In24izd45DVx1iSq+u
 Zq68newpuvAWJy2ZPgR3R3d/q8R9NCeeQdz3zDvHue84YN/zB0FJq07IJRoR91zaBILd
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id
 d2e1a72fcca58-8e7c94302a8mr3298265b3a.46.1797014934467; 
 Fri, 11 Dec 2026 10:48:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:54 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gaetan Rivet <grive@u256.net>
Subject: [PATCH v7 27/69] net/failsafe: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:42 -0800
Message-ID: <20261211184829.1063545-28-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

fs_get_u64_arg() returns -errno on failure, but errno is not reset
before strtoull(), so an unrelated earlier failure is reported. It also
accepts a value with trailing garbage, and base 0 means a leading zero
selects octal.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/failsafe/failsafe_args.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/drivers/net/failsafe/failsafe_args.c b/drivers/net/failsafe/failsafe_args.c
index 1b8f1d3050..f256a9f6a0 100644
--- a/drivers/net/failsafe/failsafe_args.c
+++ b/drivers/net/failsafe/failsafe_args.c
@@ -345,24 +345,6 @@ fs_remove_sub_devices_definition(char params[DEVARGS_MAXLEN])
 	return 0;
 }
 
-static int
-fs_get_u64_arg(const char *key __rte_unused,
-		const char *value, void *out)
-{
-	uint64_t *u64 = out;
-	char *endptr = NULL;
-
-	if ((value == NULL) || (out == NULL))
-		return -EINVAL;
-	errno = 0;
-	*u64 = strtoull(value, &endptr, 0);
-	if (errno != 0)
-		return -errno;
-	if (endptr == value)
-		return -1;
-	return 0;
-}
-
 static int
 fs_get_mac_addr_arg(const char *key __rte_unused,
 		const char *value, void *out)
@@ -416,7 +398,7 @@ failsafe_args_parse(struct rte_eth_dev *dev, const char *params)
 		if (arg_count == 1) {
 			ret = rte_kvargs_process(kvlist,
 					PMD_FAILSAFE_HOTPLUG_POLL_KVARG,
-					&fs_get_u64_arg, &failsafe_hotplug_poll);
+					rte_kvargs_handle_u64, &failsafe_hotplug_poll);
 			if (ret < 0)
 				goto free_kvlist;
 		}
-- 
2.53.0


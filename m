Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C42606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k7C0wQtM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D46B24278D;
	Sat,  5 Dec 2026 21:52:57 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id A444A42799
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:55 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so1047289a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503974;
 x=1797108774; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=k7C0wQtM8MYG0ghB+pgSaGUMcrxOaOT4XZut/nz11lWbD5N+zA61mmzDmDnzOd1wSV
 HLnl4+7t6RLZf26kE6UTnxBo0XKhLPvEhU1QX2rRQLP08D4Rcg9A+V8CG0r4nFwV0+Z8
 lh+r61fH32M9CpaC785vE82NT4nOkDBxcMQQMAK4n8q0khR+spPApug66k59QA7C+XKK
 SQMqca6wnG2zUhNfp2Ln41C9fkoACLxwhFghcMOYuF1H+Lay+dDYZeMivYdH81jvfVLo
 eekr+WcVLKcKWzedmgj2nhBMivqyO/DRm5OeAiXWxVq++okHi2z/lBfclnzY4qpQlNJ1
 IJ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503974; x=1797108774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=oy35nKkrPCQLPQAh6oxkm0t9IGZVA8NfEpFOop+UbeeZtqkZqxWHZ8G42r9zwr5pkb
 IkLjhyiMUu6ma350uTB+Hb2AYufMcCxmxlm2LWV2FMh5sm+BGbmREk1xQY4C36N17Gto
 FFen9clo+q9S9btRpBFu40EdnPl4PCRFo5InW4AmOVS8N9TxTfEu9GCqGKZonai99TDt
 AnKLw1+oxgOn/uCE2bF/z9Jl8D8tGEFT3uqmrD2ytG3DrLl7FZpEuK9C/4fn2xe6w/7K
 dsmTkBQmaVzwizejII9+NcoKWAPiR6gyOe/EUVhsw5fre2RxEE/nSxHOKHRiyDMxhj+U
 QeJg==
X-Gm-Message-State: AB4q+uGf/6p2XjIHpFS/Hm+gSKIAYQMZbjVJF5A4t2CocJ3rzLCVHP1M
 6Gf9fdr8xRaZ7H+aXejBel19kCxNH6MUf9HsH5PwCewz+m2swxYGzj4yosOgz6BEc5rDybefJi7
 7Hfl6oWI=
X-Gm-Gg: AZFdTZcdzd1GZueng3q+WfEpD4wdJa51diHuqbWt3xPQEHffF7JtXpwyM28EVfkI2TA
 8qLFSympkAso6zX7dVOJG2RpmHq37B4HcxcuQchBix7BLpH9uCEPChupGbG4zwG4hHYKs0nATO9
 hrquFMkLbGKdNzhcPhkLHLmtOVwu4HLSVZQlQ2KX+p8ynILj4juhisb3IU8+qAqLtV7LlRLkHGP
 JYCwclQBWX7bSYHQTd0szOBcFuUZ6GXUY347SyJphARTkWsJmElmPSGG99K3iLkR/wXN0y7zx/e
 CpYioTdivnNHbbxYgUMHjW7Rjm2PiSQIXoNOBcWWK7ZFZf0YtdbFScrzgYbx54wL8DJ5sUSwrRZ
 5Zj8nFnEfLvTqw9BjxhtEqvpNBR6aVVexzdTJQW/jE036MrMMWsXpn6tN0QFP7lseqTmLrgm+eh
 dKqfpTJNJmKhencRg8IUZFMTRMAfHveOB0p62yoY+Um2nroBtK0zdjkQWu0/0Aa/Pxw+j8WD3n/
 VCwBYK3PVeQJGV7kLXzvwSaHZvAmfovnOH9jU/PIAnMfNA062HFEt1apDKu5bnrMS+SL6YeHP76
 9aZHm9wzoCzIYvAO9fzcqNWNKrlGsoQhO5/3z6+fZCaRP0tdqjVRr7R3/F4eFI318tCH
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id
 98e67ed59e1d1-3b5e066c4fdmr5363375a91.60.1796503974163; 
 Sat, 05 Dec 2026 12:52:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gaetan Rivet <grive@u256.net>
Subject: [PATCH v5 26/68] net/failsafe: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:57 -0800
Message-ID: <20261205205221.1131118-27-stephen@networkplumber.org>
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


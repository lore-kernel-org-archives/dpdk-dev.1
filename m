Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB13B606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QU4uArQJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 920A142709;
	Sat,  5 Dec 2026 07:26:21 +0100 (CET)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com
 [209.85.215.173])
 by mails.dpdk.org (Postfix) with ESMTPS id F062B40E96
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:15 +0100 (CET)
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso1079681a12.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451974;
 x=1797056774; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=QU4uArQJ9GEusjKyLrrePJb0H5HCD3NJTj+HYS/trs+ObYMxVdamBpbtV+IeEg7/bj
 Cag6j7YKZAwhU75hgbHKJ8nIsxKOmCPzcr2+RfA7Jynxxn1ti709lFj4fGykGG3EAXTj
 MRaBolLPsO4rQiYImb7San3X+PcF7BdyN5xhMyKkVEpOvknQeC7uvZeZKcoKJzosi5J8
 xlgbV3q//aS88Lvx5rorUnAzYojvFVnBz+12MhBu0EI0Cuk0yiY8y4R1o4PmOIvVG0FV
 LoAUfQOueRG0/P+twoDO/KBL7MAAdRe7Kgm0VAmFRdD0PIcn6tjrFU2jyokTU8Vn/HQ1
 I8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451974; x=1797056774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=ouf1enN2+7c/TBc7NluWDE7NaU/Ssf5Ujmw5YZfBRs40iEAgQNEnAlEZUHGacPW5DK
 s3ER51ZHiLHgUpiGBpOEdxsBQ3uXzRIbgibwLdzK9PIYQajklA4VQY01xcXfHU9h5QwE
 HhC5DEF1t1ohN/mbk7QMK+w9IREPTNFrOJQZOQMsIPTMSeR5qcR11XRIlAChRjYCNxJ+
 C5V4Lf223FMOgISu0DjIT1lcOG41+1sp11Nd89G810a8Y/h3sAyLYYPeafIFiD+t0fe7
 YnXhPb/WLtmnAOSWBk+7Vk6jQcykDFWEvgfsLmIo6rc/W4DhvAaPDSdiy+SntwOCDeHD
 +k5w==
X-Gm-Message-State: AB4q+uF9DCm+LXze9m3xAoYmZ7kAjU2tfXT98HJo9GatgFsaiY0TVzGy
 WgDsW8Sicmv/S9vrEC8F0fXmBo0D0IXe6UHDuEy5j1vVpM1XGP7HW7nQ4Dxui3AnWreMK6OyrST
 10Ock68s=
X-Gm-Gg: AZFdTZcnIDj9DUe0g5ONmqI/CbTHUP7IbTHca2hFGF6JNlvMPkLN3kSf4Gga8p7Ojz5
 btI+LPu7yoOsiCJLA9BIySRjSXJxzaq+DQVUnQ7lCmT9rTzugBnYjXy1bwikb+GqlwaFpzHvDOU
 P1kdhhSfQ7SndgHk9RWTa0J/c1VOqH21LumJoWpLJr6jxSGGkMUxGKXIafUz7L+KXlc7oHCjF1u
 UJ7emhe6LH+XnqhCfe2kF+NCRcZEOIubWvl9ga6NsmQe+T1aBYq8yDIP25fNWw+Zr8Z93vPi+iz
 fqa1jTCU90gV+IBKRoZLIuG07oE9VqAtUIGbwwPio4enBdOJ9gr/tnx/yz7orYMO8Ret+vV4bng
 4wjut01w0nboH4qhLcUzUtEdkKLxuGu00Wl/mnwvuPVinH6if22tDIK7biDQMVuDKv2DzzpXpKq
 XandKboxGhNU7h8PcwtwKEAoQhldPmPLSmymexFFwJeVDLyM/gQVMSgvP2NWBuaXW/yNUJuB++l
 LTDV3SnMacA6vnNX8evf9PEpK7pGLZW4E25AhIuNI3/zmDe9VJMFNNenvaJ1A4t/v6KfToDZYgW
 DvTkpHagqC1wkBqy5T5J6hqxse7GRW9LY2MR6ayMT8/kDxP2/XvcH0Od+mYfIWQ/4kP7
X-Received: by 2002:a17:90a:dfcc:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b5e05533b5mr4068175a91.3.1796451974455; 
 Fri, 04 Dec 2026 22:26:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gaetan Rivet <grive@u256.net>
Subject: [PATCH v4 26/68] net/failsafe: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:03 -0800
Message-ID: <20261205062551.19553-27-stephen@networkplumber.org>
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


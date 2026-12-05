Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E9E606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yztspt4b
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D358C40E1D;
	Sat,  5 Dec 2026 07:26:01 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 2F00E40DCD
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:25:58 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso982381a91.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451957;
 x=1797056757; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M0aXevf/m053aCjnp2XF7NrRT3u4bVXDZIg/H4VPNZY=;
 b=Yztspt4byMdnftMr5x5v0+XvyoDzcGahM/kfSEaN59Rm34Wg7cSiXmJqQChNHebDid
 kuu1D0n/Z6r5poUZrWgr4B4p2MBahKWWg4VekZszRoTjmu3zJnp8FUfXMISmMsrsMuw5
 vBNBfBT+kODmpEY4uRLstMNQS2KmERBnEllPhUySUHVlrSQpiguHi5vLUfDl18JdfqPg
 wg6kjo6OLimKCehajvhdq0cA0xB2VCx7GsRqpT/Vv2Dlqs5QoJn/AdHPjhuj259TE0M/
 Ph89k1Q4GwD7Fu+4NjvG+Kx1CE+PZF3hs1isSKYfhjDp1iyNMxvMXqMh2HN67Qgir9oH
 zqfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451957; x=1797056757;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M0aXevf/m053aCjnp2XF7NrRT3u4bVXDZIg/H4VPNZY=;
 b=h+G/7Ka3Xbdb4I1QtcMAaY5xCr50P7JDXLVMkZfCB72uPB/kxwHbD3wtfGbSsM6Gno
 BTIDpUw6jc0shqPBwEzIYgq/x3UONNa+frpuvJ0/SEUliZpe51uHSF716hXD3xfnj0eP
 Zu8M6Qd70AHiGQ7WTM4zt+S8WB+3lr/d+ydds2IVbdSjC0IZpkWygW1p/GCStH1NWWLQ
 GiryBCDUoLd1F8y+xnK/QK3+hzV69oxa2XtTFM9QWqZHfJkuRqQok3rYzCohfajsIBr2
 ZdjUB83ZI0jqxQbiYruxvbdow0SXhzetgl//0PcztgeMK9ZRMs4/M4VuW9UBAcookMdq
 4QAw==
X-Gm-Message-State: AB4q+uGgdcxNW2m0BCa+gzrth5jqMWdU6AkjNNp0ZxAx7qYFXQSxK79P
 T5uwwNqFIuOF9wRVe/13vh2RoTJtDEetzJ77wYn8uppve6obq3YB8vk/NfMccKlgKakNlkCh7dQ
 DefRHnLM=
X-Gm-Gg: AZFdTZdv48Gc9A4NAVbJwew5iYDaJas9rKbDOZqu1lKuS3A6yMNv979nsFYeeVc0V45
 52WR0DsVhnVjkohGZjeUatpmsIO2gTRexzwFQ2HcEDjo5eV2fgBLerKoTfC8uuDahmKCoVl08la
 z8kYhAtv3JpdNhfowmhnFUny/6WwCNXJ2QiA51BvhFYkUR6Nu6LQVSmwPjH85LDSsV/Vbkbm2BL
 g7sHg+cB8FPfVIy0iFY4o+zbOkP1mfiWOgG6ODqfBGgdSu5esg94/0y6evrLA/6yYEGLJ2PaQuP
 VB6UHr98MHO49JEGWuKK3Wn4jnJ6Ve2BONGOwxK/CEH0MC+wWUICPi8MSTahXwPWKX/Lllq0jkw
 72dZWky8EEMWUeEs/BOBXcsB6puZzUq/oWH95LV52V6BK9uMtoxiwcjRIa7xnNcKLB7ximegeG2
 zAHTihQegttonN26ptqx05a/LPXc8qX8lG4HjdLa0ALjhsPjyyrfvSp0DEVMg0VzsMiIGSb6taG
 hYx3vL6edZE/cj1vQra8kRleBWXFwjYHxR27Sboaw1UBR9y1PZ2nwDavKzFsuxVs8igBY8kOHTV
 5Jnt/t1DEfyB3Y1v6Pmd5K/kOGSgV4HztI0SQBGpn0KrTXJATAg2RvuPJzG/fQgaXo8hpPH3udU
 gav1DkYS2NwiY9Q==
X-Received: by 2002:a17:90b:2f85:b0:3b4:aed:d423 with SMTP id
 98e67ed59e1d1-3b5e069996amr3556573a91.57.1796451956698; 
 Fri, 04 Dec 2026 22:25:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.25.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:25:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Ferruh Yigit <ferruh.yigit@amd.com>, Amr Mokhtar <amr.mokhtar@intel.com>
Subject: [PATCH v4 04/68] baseband/null: fix socket ID parsing into wrong width
Date: Fri,  4 Dec 2026 22:19:41 -0800
Message-ID: <20261205062551.19553-5-stephen@networkplumber.org>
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

parse_u16_arg() stores through a uint16_t pointer, but it is also used
for socket_id, which is an int. Parsing that argument writes only two
of the four bytes.

The existing range check also only tests the upper bound, so a
negative socket id is taken as valid.

Parse socket_id with a handler of its own which stores an int and
rejects anything outside -1 (SOCKET_ID_ANY) to RTE_MAX_NUMA_NODES - 1.

Fixes: 7dc2b1589440 ("bb/null: add null base band device driver")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/null/bbdev_null.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/baseband/null/bbdev_null.c b/drivers/baseband/null/bbdev_null.c
index d359bdcb5e..ec93c2871b 100644
--- a/drivers/baseband/null/bbdev_null.c
+++ b/drivers/baseband/null/bbdev_null.c
@@ -221,6 +221,27 @@ parse_u16_arg(const char *key, const char *value, void *extra_args)
 	return 0;
 }
 
+/* Parse the socket id, which is an int and may be SOCKET_ID_ANY. */
+static inline int
+parse_socket_id_arg(const char *key, const char *value, void *extra_args)
+{
+	int *i = extra_args;
+	long result;
+	char *end;
+
+	if ((value == NULL) || (extra_args == NULL))
+		return -EINVAL;
+	errno = 0;
+	result = strtol(value, &end, 0);
+	if (*end != '\0' || errno != 0 ||
+			result < -1 || result >= RTE_MAX_NUMA_NODES) {
+		rte_bbdev_log(ERR, "Invalid value %s for %s", value, key);
+		return -ERANGE;
+	}
+	*i = (int)result;
+	return 0;
+}
+
 /* Parse parameters used to create device */
 static int
 parse_bbdev_null_params(struct bbdev_null_params *params,
@@ -242,7 +263,7 @@ parse_bbdev_null_params(struct bbdev_null_params *params,
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[1],
-					&parse_u16_arg, &params->socket_id);
+					&parse_socket_id_arg, &params->socket_id);
 		if (ret < 0)
 			goto exit;
 
-- 
2.53.0


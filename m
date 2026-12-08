Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D42606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QtraaeZS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1DC524275B;
	Wed,  9 Dec 2026 00:04:48 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 7A3224275B
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:45 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so1799305ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771084;
 x=1797375884; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=QtraaeZSivPZj3cfHQpHo53ndven6/rMOtQkehiNuMgfHoY7kU6prC/6LNyTT5nSm1
 Ng/hsOGpMB/O2l+EU6K1j7NJD1NQUGYZu0kmgaQHZe9pSUvA+o5jdSd3aBurxm8/PfH+
 YUnGG5RiS6nnHWbJ+3IyYkKONHeCQVCMynjdELI9gy8QiptsSejlqdrjeP4Z4IiQN2T0
 UwXCV7w9oYeA/2FNkjHsPBjEXeIXEeJVXb7jD8aigXYyWZ6rCJmzs6uUqPbEBaN3/E67
 A5O2Y5/0FGeXMsu2503Mrz47rkbzuLGhesUKyU8bSUKwEGtLNfe++1Vc3x5Jh4v7gNBs
 X0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771084; x=1797375884;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=mQIB3oL/IV4e6q/wmJtV4YmumVmrjzFOU58IZvTHzZ7d1oTg0r7g/B6JsGq94OJ3nd
 w0XOG1sH/0tZBQMmGuR4C1Tc1sq629gVhbB/LbxuKbke7icAlst9CLpzOzVz4AiiTUcW
 rZz1JlX0DxCW/gtwkm6yzOgUNO+uCCClugmYiXNita7TuKThY2vMB2MUR+1V4ofN0gik
 Scp5Ru28I5MMqeR/Tz9NzUC6KeDS8d5F6UwT6f+2lBZAxczsmVAWhqYFrgROM2FEMkk8
 Oa5ZdhK1EXARh9a3YFRAXKrfOMF+wUmCgQ+g49pC1w6iFCIQuOsMBBtOGXrStQXWTT+W
 zg1A==
X-Gm-Message-State: AB4q+uFqnLdi40EivwiwMyfqFPZk7Xus1zB8KQkEdKipEyswsg9+A4lD
 /SJ8aVkGhOq2E3AyIQoYuixcv1PahLPJt9Ov5jgBI183sI50TihsrR13L8d7GIXowc1YRNWoOAH
 2H3I73pk=
X-Gm-Gg: AZFdTZelmaIwf6azGb36wmIyGFUaisG5cQnoXbkqWvt5S6p46BmBBkrj3F8dAsdqAmi
 LPN8m3tPlWs2KzHx8tR90n+mqiQ0jSKt/l0gbjYRbMUx9WQsB83ItKBK0zYnCYNNYAzBN27aqK9
 95eFxus3SXq8UEhHn+QKM6QzIUcJVLdTRB78Ry/HOezLcYi1H2ceEZOLsc+kSfpo78d1J0wh5RW
 5ZUJSIAkBmAoccBfPvk8OCuH41f5CMW5t3ujsaTGFppxPXhlTY8+74khC36IHeGNeyJgi1SWCud
 dd0TQX6s8L2m/EMzWgJCG9P/eVvJV0mDKaTUeCrwCCm/LPP0mnpH6EJHDP9ZmxrxeTk4hdfHqCl
 uFJFzYfkaQmDNUlkjkqFG/9uno2/SHR0DxwScVWsgB5R6zMrhhyspdKrfs6AWEeB4SwCwL66OK4
 C35CmLhblkkqDSbQwB/qe74YFIKa5rhpmdpVOGTq84GL4bP/thRHGpaA8Z0c1RTwnZ6eXPIXOD6
 4coytMP0P2k7B35RS+JH8yMAUDVBdUp/Iw6GojfWAzi/rWDmxHDKTpg4acjzg8X1758GMs7ARcN
 XXNy9Pu4A34X73j6rHWCcHmgu+KD/UFf9v5Izk4SN+nwUzcYAgdEQqnMoD7/KWa3qwPs
X-Received: by 2002:a17:903:3c67:b0:2f1:91d5:dcd3 with SMTP id
 d9443c01a7336-2f3fe83e62amr32748135ad.35.1796771083949; 
 Tue, 08 Dec 2026 15:04:43 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH v6 38/68] net/octeontx: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:22 -0800
Message-ID: <20261208230338.1352062-39-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ACB606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kgv+67OX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CC4D940E8A;
	Sat,  5 Dec 2026 07:26:13 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id A702840ED0
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:09 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so864760b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451968;
 x=1797056768; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=kgv+67OXPA2wvO/vqNs7r+bRGAup04NsvRUGsb7DE6NWoZLUvhmWqD7xlUEfwaLWU1
 gwdolfb4LnLmFvvvXN2uUxLg2Qg5SwKo5+Dx0/vDwj9Xnq1JzK7fcM+pFTEXEkL2BEgM
 LQFOikeuQ44o49TWNQbjojd0H2tJKrbD3k/IRHrqMh4peQFTXryu+Qwxlpq7WzcOEx5k
 SUrQHjUdyglDi1VqBVugN8dDtBXSMlH/698ui7awwdd1PQ53YJf6qh9vWofjXz//s/K8
 OMfKpPoAhNi4yrJdThstYT4IUYJ11niL48/5jicpJStm8/VT5yHzGyq4LThKijs8X4dG
 P1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451968; x=1797056768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=Z8l8MsHOaWey07Z1s0bpWudSOpfDJSOFp9wtdkxQQUR5oC4Z24xVnoWD6bp+t0ds85
 3UtNsJ8NNhMBxTg9euz2qrLcrRcdAco1fO4XL5qTrdSx1jYn3UyBFXC1cLSmJbSUQYdF
 a6i4iGYql0h7RQVywc2iJENz4N59Luu1cdfmZQYgU5oHAMu9s9zBMusvYLxqArb8T6Mr
 Oz7EwI2AFtgqpFtdc/Dl+jPL1K2Ba9oj4rcqBLVbMksM0vNZp+4kZdHWXDnHmq2C2Lmq
 AumxYA+PzrC3PaKT9HJJLb2r4k/9dHNEtNCsFsKSmLvORLR+JzWQ+82+zLLupEm1aqM5
 by5Q==
X-Gm-Message-State: AB4q+uGQm5U4mPF1JubU+OeCm5qibRFQTp34Qq+ZF120JkQoHDZj7lIg
 R01QJMtUshMwdZIaJNuGJAgvYtTQiNnmER1GQWzvpfaQ+xVoUt4laj5+xNPej5sy1TTV2Wa7QQL
 dSh28n2Y=
X-Gm-Gg: AZFdTZfUnGxxl44cPf04+OA59626nVeKkoDZtAE/GMJImFjYI5YESKz9MrsMq4vnk5X
 FDZ/VFAUcSIXmAZ/St2SyOw5YrIb0d3nr78kxs/8ydxSnwWIW4LkgyjqN9BmWaIV9kCFiZF2sCR
 DRPiK8Gqf+6HVUNXOllxZNwaWCDqpyDWe1jxylD5UjyzDx6o42PbXhINV3BY+2w3aFfP2tyMuBU
 5xRohxeUWWH7VfSYvEeryZmikf0yJkuohDf05gZXnTaM0VGlcywPTA1K5uI/Yh+9JEBB0Rrndgv
 LfpedkUhXOC0iVioRJrGnrBiHR7jUexiEex0helJ0aUmdUOvULfyGy3Sftf4c2/E55Duhw6oI+4
 u1GOMgqXnU6H3XIqJS7ixMsdC7FXCrM51pcF0boB8cvEkco6072vcwReV9uT1vo+Y2CSvM1v9A1
 JMys8cFAAR8ktgnMQrGZzgvQagCy62KZPUgLPx+1NqvTt423XhXg0Ocha5iVe/fZTQsOyad4Pgr
 tWqPeecNDd8dMT3X7SBJ+PDPAYgiZtapBD7XJVZRv1CAnN9BrLTqY6hcn3Z7b6rnh7ghzVIokCZ
 CoMsmg0Dqa2cCpNyPpwYqRPqITc17L+8liYHYSxGRDJfbcij+0M4WvzXVLT1Agh/tsak
X-Received: by 2002:a17:90b:2ccd:b0:3b0:9cc6:62ba with SMTP id
 98e67ed59e1d1-3b5e06395fbmr3357872a91.38.1796451968145; 
 Fri, 04 Dec 2026 22:26:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v4 18/68] raw/skeleton: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:55 -0800
Message-ID: <20261205062551.19553-19-stephen@networkplumber.org>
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

The selftest argument is converted with atoi(), so a malformed value is
silently taken as zero. Make it a bool and use rte_kvargs_handle_bool,
which rejects anything which is not a recognized boolean and removes
the need for the separate range check on the result.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/raw/skeleton/skeleton_rawdev.c | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/drivers/raw/skeleton/skeleton_rawdev.c b/drivers/raw/skeleton/skeleton_rawdev.c
index 6e99d35536..4e20952e47 100644
--- a/drivers/raw/skeleton/skeleton_rawdev.c
+++ b/drivers/raw/skeleton/skeleton_rawdev.c
@@ -658,22 +658,10 @@ skeleton_rawdev_destroy(const char *name)
 	return 0;
 }
 
-static int
-skeldev_get_selftest(const char *key __rte_unused,
-		     const char *value,
-		     void *opaque)
-{
-	int *flag = opaque;
-	if (value == NULL || opaque == NULL)
-		return -EINVAL;
-	*flag = atoi(value);
-	return 0;
-}
-
 static int
 skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 {
-	int selftest = 0;
+	bool selftest = false;
 	const char *name;
 	const char *params;
 
@@ -693,10 +681,10 @@ skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			int ret = rte_kvargs_process(kvlist,
+			int ret = rte_kvargs_process_opt(kvlist,
 					SKELETON_SELFTEST_ARG,
-					skeldev_get_selftest, &selftest);
-			if (ret != 0 || (selftest < 0 || selftest > 1)) {
+					rte_kvargs_handle_bool, &selftest);
+			if (ret != 0) {
 				SKELETON_PMD_ERR("%s: Error in parsing args",
 						 name);
 				rte_kvargs_free(kvlist);
-- 
2.53.0


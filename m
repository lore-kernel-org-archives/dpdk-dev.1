Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA73606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YUjC8h7C
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1352042D2E;
	Fri, 11 Dec 2026 19:48:38 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id D7006427D4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:35 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso705514a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014914;
 x=1797619714; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=YUjC8h7CbjVYQMIUXQ/aOkCIgj7SldHTPcfHLtaRtPBrM+PenDjXVnbsVQcA/iqF4l
 S8uFQBkG9Qpcg8CLD6431c4Yj3+IfSUTD5aN2Kcz3PO4QJcNY8Rz6a0L+1HqIwPbJaNI
 Jhl7CCCTqFBkOCaMu/dft/8j/WxS7v4snMDIMhp9W8xvbPoN5HdodbRW6op+iyCcJe+k
 laIbPVIt5FPNvtEK6Cw/CLXg5oW3e2h3v3MtwvnYCFcR/fWNjZRHz5pKuhZTM+6q8Jfb
 IvsqQ5e/F+Fs+MgaflIHSBQ80JwQ8jE9MlOsh2nzbvXLjg+09V4TfYQx/h3IWFDZ/bWp
 1M+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014914; x=1797619714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=nVrSpJV3RpJcovtxYIg5DwhuvvTm9yT0TWNymep1c3YZ5wN4l0l7KVFCMN2X+V9I62
 OiGEaulqcnIE82LZCuAERtNgMBxryHTgGrWI6ioOgcB4oglbRLfjjphbsS15PYF+AUZz
 RUFsUfNCIusXR2KM2wHej2nwIbhj01wID8Hih34cO7BqXf4e2xC6GfjTWVvgtOtFihCW
 pfzug1Nj3UmL3MNUVt8Ut7k4kM4X4HeEUFbXzrll+Z4TkqnIprf35MCn8VIs0XFjX7e8
 j5n77MYmtPSZYAdLpKNMcgvt09EgBTlVnXSEvZFXeBtYfPGhIJCeoT7SgY9dlyI93/87
 VMeA==
X-Gm-Message-State: AB4q+uFPxwkM3JPVs2qxwFjWTq3XFayR8UecRyb631z/GHAiU4HevAR+
 Zw6UKSBTs2yj1ov+l7olRUZMrdJVm/XWo8qyEQwKgf6fWz3OZH1J/KvDyhn1mCkZkY6HgzzL282
 chHKnQJo=
X-Gm-Gg: AZFdTZeJi4UH0Z4nMRN4Jnvr3o011Ol8dmubGmBhICqvXtGtCrGLS6u55zxgZMhzOpz
 GdmzoZZMA3QPeJroiw2Wxh6pcmWLI3pL4GhFJ/e32NBrs2T9WFds0hDF6i1RM5OsjZjiI98PH6k
 Rb9+UIzSyF7/PpyYVogV9Uxd/0blY5ukjRx8hE6gOYBXlCwr4beBbISgoppLxxyz75IVoLAHih3
 OVz0PPcrrMB1MyUqQIJcl9q8PYMue+puAAca8gyXkN44JLo/VqyGwfnFPQca9ZAc6sKI1uxybf1
 zaF+9izTVx6XyX2poMppuYFigByJJ84QdIyfpjcqrASgYs2IyTAYd/jIdi2EFLREWaL5MxK427i
 UKXjVZxs2uCm/R6IfkUDb+LNO12VgK2X3hLeV5+Uqb1eqcB7jo/enpD/1W1y3K82Oz4cZCNMWV7
 AzWlKEnmjYeHei811jM8UbJtOVLDVTHMZMARNJBNGpEFs7XJKIGa77fzyk7I4b5yhtDdenBRt5z
 6cEk0KQs0rpc4Bzp/pjBS3myWbO6FtvxxXv4OF5IA2jw3TZvPyTe5hIfWCSofiNdUTn7Hs+pynP
 M1lVd5qPm5vuGEaNJ6BZ77NiyYB3i5OiRjLM4nYUxswXee3g5nc5S4/Gj2NKdjKCDV8K
X-Received: by 2002:a17:90b:17cb:b0:3ab:413:49b6 with SMTP id
 98e67ed59e1d1-3b8ba8772c4mr3092594a91.41.1797014914129; 
 Fri, 11 Dec 2026 10:48:34 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>,
 Lance Richardson <lance.richardson@broadcom.com>
Subject: [PATCH v7 02/69] net/bnxt: propagate devargs parsing errors
Date: Fri, 11 Dec 2026 10:45:17 -0800
Message-ID: <20261211184829.1063545-3-stephen@networkplumber.org>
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

bnxt_parse_dev_args() placed the "err" label immediately after the last
"goto err", in the middle of the fall-through path, so the jump skipped
nothing. The seven handlers that follow it ran even when an earlier
argument had already failed to parse, and their return values were
discarded, so a bad value in any of them was ignored entirely.

Move the label to just before the kvargs list is freed and check every
handler, so that parsing stops at the first bad argument.

Fixes: 29ce7059e8e7 ("net/bnxt: check kvargs parsing")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/bnxt/bnxt_ethdev.c | 47 ++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/bnxt/bnxt_ethdev.c b/drivers/net/bnxt/bnxt_ethdev.c
index 4ecd2effdf..fc417cda07 100644
--- a/drivers/net/bnxt/bnxt_ethdev.c
+++ b/drivers/net/bnxt/bnxt_ethdev.c
@@ -6379,65 +6379,78 @@ bnxt_parse_dev_args(struct bnxt *bp, struct rte_devargs *devargs)
 	if (ret)
 		goto err;
 
-err:
 	/*
 	 * Handler for "mpc" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,mpc=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
-			   bnxt_parse_devarg_mpc, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
+				 bnxt_parse_devarg_mpc, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-id=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
-			   bnxt_parse_devarg_app_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
+				 bnxt_parse_devarg_app_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "ieee-1588" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,ieee-1588=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
-			   bnxt_parse_devarg_ieee_1588, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
+				 bnxt_parse_devarg_ieee_1588, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "cqe-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,cqe-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
-			   bnxt_parse_devarg_cqe_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
+				 bnxt_parse_devarg_cqe_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "representor" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,representor=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
-			   bnxt_parse_devarg_representor_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
+				 bnxt_parse_devarg_representor_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "scalar-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,scalar-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
-			   bnxt_parse_devarg_scalar_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
+				 bnxt_parse_devarg_scalar_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-instance-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-instance-id=1"
 	 * This argument is required for enabling truflow hot upgrade feature.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
-			   bnxt_parse_devarg_app_instance_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
+				 bnxt_parse_devarg_app_instance_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "func-error-support" devarg.
 	 * Invoked as for ex: "-a 0000:00:0d.0,func-error-support=1"
 	 * Opt-in only; default is off.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
 			   bnxt_parse_devarg_func_error_support, bp);
-
+err:
 	rte_kvargs_free(kvlist);
 	return ret;
 }
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2D9606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y8sF66Rx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EEE5640E09;
	Sat,  5 Dec 2026 07:25:59 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id ACF394025A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:25:56 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so739758b3a.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451955;
 x=1797056755; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=Y8sF66RxtkD5IJHKZk+w/nytV6O+QD1PCElMZFOda9xcw2y7LjjRtNaFprC02pwIJp
 zCGvvAcCHJfHUU+kmt3cjrfjN1ZePbBZkFGSp5ckvOd9cDCpAObebUCcooHu+riXFa3T
 BDUaDwqtF6gaDJhVvZNsqyU9vXzgdIsN85+FajHHNRD4sBouHq+/3vU69SFntoOvb617
 feFqVE4cuQ04AXUw+ghz+Fja3i6E6F8r/1p1RtaqzmpbsFicnMvWIJlDXa/9UrUXKtEc
 EmWsz+qgl7qJ7cREAeRMk2XLtbO9MZRGfr+WgOHMTQo5WnNWtKCJA7qtYJoVl4vXsYzX
 xgcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451955; x=1797056755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=R5cvyght4m4oHc+KpJBroZuBmyVwVqhOGdHo9KK8I7/nuu16sdE6mWJd4M3edNSrnG
 V9fXObKwIc3wjcKFOmFMZjGIwnd2SqyLujEZRmfJh6GCn+7lpL84wvelGSv2dql4xaue
 cI6irhuDavUaXMrafv+rhsbEMkW3kiSz00sRG1v1KIJMyRQqH0M5e/m6FA8Bswmcsr2g
 7PQIDbUwSfcgjXmNoVuywHDc1ooiHIw8kFLKyevxhC7cIx/F+eU2uhoR9MWUmZA1VBbM
 LKvXJXwnF+aZnOAnF9hfXlByJhCg0x0rLQbeT9NvtZml8fVF6nng+qBn2KzAf1CvjZxf
 wpLw==
X-Gm-Message-State: AB4q+uHSfC8xqR+I/BUyg56C2x/EqnNLy3vbjqLTIiSEX0NSXVvv+5ZU
 637XJyObtJwOY6qDpteXr0iLwfVs/ivqcjhAykZFE1geynqvzAN19PqRYKuETKJLSpRwn56mNm5
 gjdc9jow=
X-Gm-Gg: AZFdTZfBhQuJw8k35DYCJxGm50CVMwC9+opHh8Td2PQRG8NNWOunqpVgd0+pSzuP4zZ
 sFrfQEJk4ux0USQlDQeWxj0Ngz9jLYHbHPitxTlutx3qvqlKNHVY5OhpVw/kF/kpGNukheSPdrH
 hpg/q4Gs5fb0NeMtpnsntxvO45tR94Sgc2EM1vp52k9yzrTWDViGW3N8BPB4iFP6VjWEGAEfd9i
 2Sby/oJ3pk6BhRnxUQy5cb57io3jqgXjlMYfTZT1tcf+vfp7XuDXOkTsKGTasS7teA8wJ18YkZv
 /SXmHprZxl5cwilqOLzUXiRn78cbboi/UIJJcLWBoDjgmdoFYPz6eTPfHXnVRsqE3+SQ847oQzK
 yWosdyG2B+BS7Vu7IG5Kj5s7Q3ONfV2ssZn1mg2rhcrGqRGMkvhI71TGwczVZj2b5/BgNejeUTW
 7mSUY6BDZR1lq66Ay5HYs1ICuStDNenwE4t7AhLNb1WblxqcvQhsJ+8dShgz1HX450VImFM3C33
 fqBw8Un1bNYvGZ6eJqtBVHabSFV0iCuRm8tUeGZ2bamZKGIeJN5WhqPt+p+JmKOfTMppgeyp4zp
 HHG9+LvpOV65KPlNHDOW08naAoxWYQJE9FMj69GtI4yxMPuxX7PhO+R9hYWGT8E4hFOvyx0BS0M
 u0DhD7USUtbvZvA==
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id
 98e67ed59e1d1-3b5e064d8b5mr3394321a91.62.1796451955049; 
 Fri, 04 Dec 2026 22:25:55 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.25.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:25:54 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>,
 Lance Richardson <lance.richardson@broadcom.com>
Subject: [PATCH v4 02/68] net/bnxt: propagate devargs parsing errors
Date: Fri,  4 Dec 2026 22:19:39 -0800
Message-ID: <20261205062551.19553-3-stephen@networkplumber.org>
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


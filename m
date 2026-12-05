Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC505606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SUYDWdGO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 257C242E4C;
	Sat,  5 Dec 2026 21:53:32 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id D3096427E8
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:29 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f04f61282dso12520785ad.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504008;
 x=1797108808; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=SUYDWdGOp2MFrNNAJpxa39xg2dYB6omClmTntqsceZg/vnUJD9Qekgjh/ac0l5ETNn
 CDpY5xh71cIOrgUbx3wVB8zifWV50LFl7eBEwLb6M5JltsPPLi7YqL2HxmXEeMst95ZI
 YxLy6hsCuHMjhAfUgQRrxpV/dBL4XvBhs9EakBFPXGaUjaINUAyXEA9AUNoHPDbNK8sX
 OonTvE3+Z+dlJY+uw0xZqXMwhb/XHVjnSTrN63O8SqY6IKBeEve7HSejJ747z6pzAX6Q
 WnH2RvhMrj+slaaXW54bxsszJV0v5nvLZcOht2t1EyqU1GkgQXgz93QSYBR16RFusVwR
 e4HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504008; x=1797108808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=0em4TaHddOaJovukI6QO+LSoW7KCTodSQMIoySZk4R6+sZtMWpxS3UZXnHA12zc6m5
 z+bYCQbkaVH38tX53ShdgbS6AllgreJ82dmkq0y5vHgRTohPm/P+EsX8Dzua36URblio
 hfF+Rkqaxd6jwLbXjjRg7dyZZiTW9srgyfc4dG8lfGQySeh40S9kb+caoHrhhz1XxQdx
 YgoOzy9u1lG3vjs1meaoo+H3WUKzP/8K8Nfq3YJ/MP3EZQBLC4BEbBcF8bJRThsvrHC7
 c5JDuUzGuwtY8kirFUTXJGu5yV+TFv1XNtzaUlNk53HoufCJbtD5dNQaL1jDpYzk9cSA
 dpzQ==
X-Gm-Message-State: AB4q+uEMz6LB40GQEve5i92DmwXTCembT7CjSpC4siAleReLHT27+VmR
 /7shnE5mACDX9MR+7Duf/wn8WgKq/n4iG8GK3q6axPLKz02cYXLV2k8TmJM2DQkuqUCgVsryQDv
 H36Xy
X-Gm-Gg: AZFdTZd9DXbu9DA3FRrKddUjGZZ7zV/s6UqTXcNcMfvCOxGzy63qOr1httwOjptnTl2
 U7FlS4ODfy13w27q3QTZEod6zrqLQjCByqLuZwYr/YDQaG+LiRKjFn/J6gLMYr5Q08v5zgojX0Z
 Dl5pkT6b//qJUKfJvnwjYtkT6GdsZdW9xznE8fTEgtiIGHHl3r3y2dHLZBU3cPpKJtugda7a3eb
 iV5tf95wbpSgpjbEIH3krGmRReAKZauC8LENyI0hXHESU3vACVDtvfSUusrKJkYgvq9XN8RxUbs
 sM3NVHVdfvomL5LTZ3sGFI+Vi+Q342DJuAnIjkquKHgc7QNwRemGR4VSqphJeoe22ua97t1FOTF
 x9ziceHtx0fXtLPHR6m2kMEZ4yWU01kRpapqUnTg8LRUMB4PF/5NAwcmpL0l3iyXrpfa5R7+oYK
 zTGMNu2BTx0X8yarWxO0iD0Ii01EzRYK6yvLAcTIhlYW6jdpSzc3cAoEJtsaGGrqF4NWbbW/i2F
 pcQScnjgGCDjk09lFBgRKShqRMwtR0bnEIocjMQQGhPMAVSKVlbK6dxYvmqvdG+ZJ6LprwuMNY2
 hk2AP1Aoe6njGPovZ0Z3CTIGbRPDBgJIHvZbOoEnHYmaErh2bFzU0h8JE3P8rooFbPtc
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id
 98e67ed59e1d1-3b5e061c059mr5855032a91.10.1796504008330; 
 Sat, 05 Dec 2026 12:53:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v5 56/68] ml/cnxk: use kvargs numeric helpers in mvtvm
Date: Sat,  5 Dec 2026 12:50:27 -0800
Message-ID: <20261205205221.1131118-57-stephen@networkplumber.org>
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

parse_integer_arg() used atoi(), which cannot report an error, so a
malformed value became zero and the negative check never fired.
parse_uint_arg() open coded the errno and end pointer checks.

Neither handler did anything beyond a range checked store, so drop them
and pass rte_kvargs_handle_u16() directly for max_qps.

cache_model_data is a boolean, so make the field bool and use
rte_kvargs_handle_bool(). A bare key now enables it, and the usual
spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/ml/cnxk/mvtvm_ml_dev.c | 47 ++++------------------------------
 drivers/ml/cnxk/mvtvm_ml_dev.h |  2 +-
 2 files changed, 6 insertions(+), 43 deletions(-)

diff --git a/drivers/ml/cnxk/mvtvm_ml_dev.c b/drivers/ml/cnxk/mvtvm_ml_dev.c
index 52394e0999..cbaf17698e 100644
--- a/drivers/ml/cnxk/mvtvm_ml_dev.c
+++ b/drivers/ml/cnxk/mvtvm_ml_dev.c
@@ -20,36 +20,6 @@
 
 static const char *const valid_args[] = {MVTVM_ML_DEV_MAX_QPS, MVTVM_ML_DEV_CACHE_MODEL_DATA, NULL};
 
-static int
-parse_integer_arg(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	int *i = (int *)extra_args;
-
-	*i = atoi(value);
-	if (*i < 0) {
-		plt_err("Argument has to be positive.");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static int
-parse_uint_arg(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	int i;
-	char *end;
-	errno = 0;
-
-	i = strtol(value, &end, 10);
-	if (*end != 0 || errno != 0 || i < 0 || i > UINT16_MAX)
-		return -EINVAL;
-
-	*((uint16_t *)extra_args) = i;
-
-	return 0;
-}
-
 static int
 mvtvm_mldev_parse_devargs(const char *args, struct mvtvm_ml_dev *mvtvm_mldev)
 {
@@ -68,7 +38,7 @@ mvtvm_mldev_parse_devargs(const char *args, struct mvtvm_ml_dev *mvtvm_mldev)
 	}
 
 	if (rte_kvargs_count(kvlist, MVTVM_ML_DEV_MAX_QPS) == 1) {
-		ret = rte_kvargs_process(kvlist, MVTVM_ML_DEV_MAX_QPS, &parse_uint_arg,
+		ret = rte_kvargs_process(kvlist, MVTVM_ML_DEV_MAX_QPS, rte_kvargs_handle_u16,
 					 &mvtvm_mldev->max_nb_qpairs);
 		if (ret < 0) {
 			plt_err("Error processing arguments, key = %s", MVTVM_ML_DEV_MAX_QPS);
@@ -79,8 +49,9 @@ mvtvm_mldev_parse_devargs(const char *args, struct mvtvm_ml_dev *mvtvm_mldev)
 	}
 
 	if (rte_kvargs_count(kvlist, MVTVM_ML_DEV_CACHE_MODEL_DATA) == 1) {
-		ret = rte_kvargs_process(kvlist, MVTVM_ML_DEV_CACHE_MODEL_DATA, &parse_integer_arg,
-					 &mvtvm_mldev->cache_model_data);
+		ret = rte_kvargs_process_opt(kvlist, MVTVM_ML_DEV_CACHE_MODEL_DATA,
+					     rte_kvargs_handle_bool,
+					     &mvtvm_mldev->cache_model_data);
 		if (ret < 0) {
 			plt_err("Error processing arguments, key = %s",
 				MVTVM_ML_DEV_CACHE_MODEL_DATA);
@@ -95,16 +66,8 @@ mvtvm_mldev_parse_devargs(const char *args, struct mvtvm_ml_dev *mvtvm_mldev)
 		mvtvm_mldev->max_nb_qpairs = MVTVM_ML_DEV_MAX_QPS_DEFAULT;
 	plt_ml_dbg("ML: %s = %u", MVTVM_ML_DEV_MAX_QPS, mvtvm_mldev->max_nb_qpairs);
 
-	if (!cache_model_data_set) {
+	if (!cache_model_data_set)
 		mvtvm_mldev->cache_model_data = CN10K_ML_DEV_CACHE_MODEL_DATA_DEFAULT;
-	} else {
-		if ((mvtvm_mldev->cache_model_data < 0) || (mvtvm_mldev->cache_model_data > 1)) {
-			plt_err("Invalid argument, %s = %d", MVTVM_ML_DEV_CACHE_MODEL_DATA,
-				mvtvm_mldev->cache_model_data);
-			ret = -EINVAL;
-			goto exit;
-		}
-	}
 	plt_ml_dbg("ML: %s = %d", MVTVM_ML_DEV_CACHE_MODEL_DATA, mvtvm_mldev->cache_model_data);
 
 exit:
diff --git a/drivers/ml/cnxk/mvtvm_ml_dev.h b/drivers/ml/cnxk/mvtvm_ml_dev.h
index 05e30f094c..f8b34ecd3a 100644
--- a/drivers/ml/cnxk/mvtvm_ml_dev.h
+++ b/drivers/ml/cnxk/mvtvm_ml_dev.h
@@ -31,7 +31,7 @@ struct mvtvm_ml_dev {
 	uint16_t max_nb_qpairs;
 
 	/* Enable / disable model data caching */
-	int cache_model_data;
+	bool cache_model_data;
 };
 
 #endif /* _MVTVM_ML_DEV_H_ */
-- 
2.53.0


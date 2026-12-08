Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA7E606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dk2RARXm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7776E42EC5;
	Wed,  9 Dec 2026 00:05:12 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 9DD374279D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:10 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f02ee04378so2910595ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771109;
 x=1797375909; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=dk2RARXm9tz832FFA20vS/7pnAlbEuzWM1tctD/8Sg7v4z+zBHeMZRf0hyRKE1DS5w
 WW9UXecZOmZQfO1zEF+iIDGbeyfwoMnFvVZqgEwo72SE5CHhrR7CG1YU69u3ym968rOw
 6dYXrjcp3ZQKk/6C3iI2S0dNT4EtY5kFyPoDlzYQW5GbIHutFkDoQi6EjF7jxWVhBVKG
 9l1BTZb7Qk6mpd5M28NVSNrmNhAKdOiQ95rgOA/KSQSIw3/slOWO80UhAH1104iGHy6i
 bbFvXJAS61Oq1ocBiBZ9y1P09qyYYWEAd8ZccZrNuBoB/iS7TyNRKifh+Fg8M9U91Wre
 D+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771109; x=1797375909;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=dWlukmWUpgzwjs35qGy6QpU8Bdpl9GbljxP4g2io08WLMxPV05rmyKhKyXTkDhFNVv
 vKanNPIjuAOn+1Hf4tcg4J0NmTitlKV0op0t+k33q8hJ8yWAGPbFwilkKwRtGeWoVH5A
 2GqqdrGuE49Rh1iAcCAzqxAHWc64CuLpnosCfhjXLCbVKjEhwDaWmSxp/FmVM3cVwrMD
 oe2WZwL871QOh2RxtL3Zkq0vxglcvFakuMn1s2YZaMt4CbjGlQC+/KwW8wUnSFotFMnC
 eI++zruIk2FJrO8Lgb/EWDI/wDwwtQOK0O+P2iTRzMpcQT6GP9PGrWE+M+6IbfewfGbl
 nBkQ==
X-Gm-Message-State: AB4q+uHlbuVwq/OYPkbz3j/uIzN1uGOdhhleWgYW6lK9FkA5vib7IILf
 T9gTJ8dfFWpL583W93BvChBHVrGip6W0YIF0C/KFmRwuC/rid78E95LQeO4qxtpNn6qZ+sLoOf4
 /ZrVL5m0=
X-Gm-Gg: AZFdTZfd6/JnE1bz98kilEEAAMsQxJg77oV3/Ecw8NgltoMpSEVlyMD3HCdkVfyQkrG
 pu1nV2LBwtlvuxYU9MHaVww6paC5ky1h1ncb+A15MBXxlG5dj/hZaNp/yqNJptsCiRR9v0ggqmx
 ZPCUdQZ51/v+Egvztpg6t0aGIGjEeigF9ZtdjS+noHH5aeeen50PcquCqswfRZo9o1SJ7DEEPTJ
 fSyWonrg8UrR3tWDrpv1iKKtEKAj7zdq7Ef85CGi8BkvAzAXieYgbHlGg0HS+QMpiPWIc0DUq5o
 AZjHIIFyPudKX4foI1rSwqBvtFstrxmX9KUltoqT5lz3nrVRqaGf51H3Owehq4FHSMCta/PAeq7
 xeYDm/Cf1Sy55LgD+k1MFiDAVB4XDAQXGIOeQvxPnXR73ja6XJrTRkac3j9oygTL9otPvI+Q2v9
 y/ZhkdE3LpGEomDoKeVdpOEejQ+q+3CQ8AAqBpyD7HrcIuCvnp4U3CX7DkCKS934B4eHU6O3yEr
 ETmsAXEGOmyLnuI8Tg8RYowq648PQO4+iGmYwxHcBD8r5/otFBeuPuuLQtnCXb1mXbEbe/iassm
 mFTXryJbjh+PnnHJUheF0270rmRMKh2l+U/Pv/DlGM4Z8obR1bBJcHFNZXGaeDKmRg6r
X-Received: by 2002:a17:903:1ac3:b0:2ea:41ad:e310 with SMTP id
 d9443c01a7336-2f42c53b6ffmr8682725ad.46.1796771109022; 
 Tue, 08 Dec 2026 15:05:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v6 56/68] ml/cnxk: use kvargs numeric helpers in mvtvm
Date: Tue,  8 Dec 2026 15:02:40 -0800
Message-ID: <20261208230338.1352062-57-stephen@networkplumber.org>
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


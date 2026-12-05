Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EC8606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yo6dV6OC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 421BF42DBD;
	Sat,  5 Dec 2026 07:26:47 +0100 (CET)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 7EE2740E11
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:41 +0100 (CET)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso1079833a12.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452000;
 x=1797056800; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=Yo6dV6OC8QLr8g2GpXUaV+PKYbn4Kb5jgLsZWrbrR7FZqtAeaY62cx2KOaCWuzLXdM
 4hxkp7FcRM3zy9+OjCdxoTDuX7HnVSqvYpNioH6t8newD3FJd9k+0ag+z0R07Sm9/Aw6
 jEpAI8NPIpQGE2yG6hJdHVtmV4E4W7WoKwBVe6JoWyNhj6QnCUNGNYB1qcRARefz1ruq
 3xEskcRjpOElO0Mky4+IF6ykuIqwVnXHsZPWQqA7jmHByFj0wdjosfj2/FuJ951c/K1S
 q2RnxdpirC2r63illwVuWIc4iKNEv9c7ameGEaEmjqCFDUV0XP6o20HB4MeMair6Lbr5
 T2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452000; x=1797056800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=R6okLR133QjInKwgb/FF70LebrQzZ7Vy+8hAoGBsYTwcp99NPFIAPaNkKQxe3BDIod
 aFLsVktfz8kkL9rS6EY4MiPIposzjZNkIKg0/qVWVbgYDxB2LxijclNhnyx1Um4Ih7zm
 aEZy7zM+rNt/JKIgbBJ4m2jl7jTiE9iPoOZ4pN2/JlNQXY/N8jSAneGuo1M1SPhgZWQ6
 tX38nTTlt1eE+nBBjLvlomQcP8X0/Jz9VGsJnOUWqPVNWzanxSFV3u189bJO0oe5PB1A
 73ewahYrFzBdqhe4OZX2KdY/lx2cUc67mfi3Iw+dr/Njj5hXGS/XwrPGVnGkhqGXuQ5e
 elXA==
X-Gm-Message-State: AB4q+uFMp23oZkstHKIC5aXA/AYL6aIqTvkJkgCbRH2CAqIRT1VmqsBu
 xFAbWousRIDxvHi8krE6Q/Z5SipES/+KBoIQ9s7HX8nQSzJHNBkvdCp46J4fCMHQAMoiUQAviHO
 Kacc+
X-Gm-Gg: AZFdTZfhzhBlKEVLDCHVtUHSQICwRdnb6aTtKIXphz7Q1o39yI3Odz70jHF1XKrB/h3
 +bwW3BPrOzhMeN4umS/VRv3Vl8BHx6kJP/sQTRm6IGXTAcGK8Stcs0CVywOGu03vN5hcbg9to3A
 C5uGCVRfGndUe5is4gDqwKojVoxr7PKGwwME5GwJSMZql9/QixfpV9LZB/LpYAveGqPbOyp61+3
 +9FT9JGX7hDkIEh8G1uCpqiOkEFBsUj6B9t8gvlOwNUumWlsLt0rvuRrE0X0CsGCc3KuT/C5Xdc
 Y+UIZ58kk2D3FZxW/OQpxawIxJhF+aARaezPF5qI4Pj5Ai/pXLB4Mtqo8/wFhU22ZfhZ7tBVLBV
 cOHyKn11Gdi3rWLsC+Zjj+s+qUZWX0o/NKTwec/pMibhkoMtGteZahPOtjq87JX8Lw0502YOR4i
 iY7Lq4qjMNhUK4ZbKqXH+eCoNKr2jRA4bLftjvwvDxFTrCrQyAMeaaociW2CW1CUDUDnxrq3p+w
 GnlD7GiD0mTSZdiPTeS4uYlSrB8T0Td00fzmM8tQoWil9QORgGigveN1/JJKwSd89pUF2gLTK0x
 FsWm01oW8yTFeDryVv+y0t/s7z36yAwU9Hl06+hNGjXA7SAiBwcwi+AguCyy5A4HmJKN
X-Received: by 2002:a17:90b:37d0:b0:3a8:6045:5a19 with SMTP id
 98e67ed59e1d1-3b5e0690dd7mr3845585a91.37.1796452000016; 
 Fri, 04 Dec 2026 22:26:40 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:39 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v4 56/68] ml/cnxk: use kvargs numeric helpers in mvtvm
Date: Fri,  4 Dec 2026 22:20:33 -0800
Message-ID: <20261205062551.19553-57-stephen@networkplumber.org>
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


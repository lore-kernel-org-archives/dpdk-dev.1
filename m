Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72190606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fDltyw3w
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 99ACA42FAB;
	Fri, 11 Dec 2026 19:49:32 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 13A5142F7B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:21 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so948740b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014959;
 x=1797619759; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=fDltyw3w6BPdwt6gx5zrHMJbz94XuMdv9ow+0RRuwOSW8f6nfrlrTk7QA4W7Iwe68C
 GP6mXr2IyuIZwA3IXbqgw3Cw+44DKtI/hOM7LYdOgCKVJUOvIv0WloURKaLMxw1pQHo2
 6gSfFGCKxqnRCbQcWheMxXsO7lRoudzEjfJR8mlsfsrwa6n/kqMA5IrmY37iBh9Pcaob
 w2+3Nc26hwsLeggWL89/oFnTdoy2WD2nBRFGwKiv7+vRoeR6ibdGr6Q/cQs5kLs/B2ez
 sNpo+cR9xgQNp+R3YThqlmC1ysEsMf+6b1P/LGFJ30bNUp/4uQtk1pLykiJ5RnxZro0L
 x/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014959; x=1797619759;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6GI3KF2Y1XZ2c239aZiU2u/1RBoIKo75I0IlRPuP9rg=;
 b=pmqy1BoJYYcZOlrtGigs0akxZCws9rExeNygAxlFxvR87wqjnjCPxgFLdI2adoEbBo
 1Sl1MZr0hev98I0EB89zXB1NrmRbHbY450GW9IxJ9qtYxwDCpUl23NlUhuvC6VblMto1
 np5VBIgYM9816BuYR+2e90IvDzsDWKet3Yen5JGra5NACBnKk13PsaUR86+TCpnR7j2w
 MZX4cylTFPbY9N/jqtO9n4JAYmWlc66B3ACKCgq/3id8V7Yolk13WOj+TRbfPzdSbFIZ
 5D2m1uJ5HAZbTxUQ1ASouUxYkUD/O6usU+pLCo/xtvzeyivC9ueCXNVx1oAcbgps9oA2
 0K0A==
X-Gm-Message-State: AB4q+uEVB6/a/4aqPvsPnTd7Yhg5LyjJnyd8S/3yzrbm4WNIhGErwtDJ
 N2BOLmVjbJv/2nZN/9JynPY60BPf10tPKQxO5ccGDa2H2a+Pq/UABrWpZ6Lgpb20txK8Hb8t1Ad
 gDJ9SFdo=
X-Gm-Gg: AZFdTZeDNNxVqivzg9HWOIyKHKej+3zRUJenQK0GjIKqvhFq5vOcgYamGmL3256ciK2
 /kqScxQ92j8upyamYTVJXf+++OVOCMPchJaBiHnmhHGTlmwtWLtjOrTmlqf4fvBeoHHNAeV1glU
 HOsG86OzwXOqjwIBEKNDEnoBtTaJDVCAEqwiRYZnWsRB1LccW9Bvs0m7lA6EvArxIvzM8/P+JsN
 xGviP3E33QWDKLY96uI0o7A/eTo1OWBcUWvXJe90JlvyqBXxqDg2BTKU7Ak6R3I3HPeIp5i/cBQ
 lntVs7YP7o3hUzhW4GjAhPK6gue5Jz4RfsZws9J5x4FPllScS9LJlO08jdjhcC3d/458iBxjXiE
 xnhxcsZsp6TQJOSQjTffYHxaiLaWy3nxpeWWWgbDyjNvRR7IclcBii8cpH87HQilNItBWGVaXdr
 CjHZexhS9UmPsaJt+mDH21wUOIXv0AGhkrKyM/Yf59lTtRZHdXxtYi4pjayPOuocIIw1E6hb6DK
 HKJEDta/KLI1JVdEAzKb7Llgw5FetBI5CF3YQEAf7pEWsyrt4iD8MfbbI5pxa0Fl6QekrmrAKXE
 4qb8IIHgccI1QvCW5Yo/CEMCax4Ys8aRF1oE2WaMFoMH8X+QQss2JoZc7PPepjOKIg6J3h5n+mR
 4IVb5OFcMdLJomQ==
X-Received: by 2002:a05:6a00:a15:b0:8e1:3062:d2c2 with SMTP id
 d2e1a72fcca58-8e7c8387094mr3774968b3a.27.1797014959553; 
 Fri, 11 Dec 2026 10:49:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v7 57/69] ml/cnxk: use kvargs numeric helpers in mvtvm
Date: Fri, 11 Dec 2026 10:46:12 -0800
Message-ID: <20261211184829.1063545-58-stephen@networkplumber.org>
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


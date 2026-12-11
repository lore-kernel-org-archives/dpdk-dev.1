Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F06606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b8K22Dk6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 85B7342F61;
	Fri, 11 Dec 2026 19:49:26 +0100 (CET)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by mails.dpdk.org (Postfix) with ESMTPS id 937FC42E51
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:15 +0100 (CET)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso610930a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014954;
 x=1797619754; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=b8K22Dk6wBCno1jX6Zmp0m7YP2j28rQu2GvEDC48VginHrY0oe27o/A+RyUP6MddEV
 BnsmZightcuWL2xZAUP1uq+BxB9kYrB5332q8opCeRr6E7CdBOpyoDFNA361U+QEGr2b
 NrCbS81rf8M97SrPfD3RFl5wTtTv3UAIG7yYEfSkZBqqS3AGis2ULfXrBBoAiXKYyfPr
 ydxEBW7qxuKjq9256UnsVGVLoLHIOcYoe6p85Jw29JOxGmLncEIt4c5DvHRTtDUTiZv4
 xQAwobzPF3kp2klVNjO/5rvlECic/ocj7EjCJLHgWM2pLJroYfGQlW+kK1bQQIqyyoXx
 KsNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014954; x=1797619754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=jRCsi+yTOiKRt7GKx9pLSDX1ZBgFWrH53awb7nYhLGJpwntUUwO/WoniMx067iOte+
 ceF1Dkt/l5jd39dcdFn04SoFzMS2aVzsnRKdIA+7+tPKWPlnca7k6l+Lkys/5ajvIBh1
 mlbhDmndfBGsb4wVqIyVqLAiJHio3RzOuqvetYz7106LcIJbO8lnfWyNKiSYkM/4BydX
 OzLRAMxGlMNpwWM7pWfNVzWL0wSR0z457p66VGQ9nYDy2vNj92lbWkt097wmP0kA34U5
 tBXvWQEkCEPHrVt+u4RHqw0PPLhrb2u+Elub2RW8V+/y4q6ThsrZLNCw3Hwd0Xs9cL/n
 vNmw==
X-Gm-Message-State: AB4q+uHlQA9uFDjx3xweHapU+D+hXFuo0T+DvFsDr7Bd72hS9LBYAWGD
 XP6X/mXH1TcPKSz5tZy6HybJDn1GhaB3/KNUyP43J5nqhJj2jYZ3V7bq55eRczb6ErZTk4li4hF
 gj2MGxq0=
X-Gm-Gg: AZFdTZcZK1oe8ql8RftcCnIc3yl4KJOF2Yjt7f3BY13QGW9QG+KaTrZxI6TeMYhkmnA
 74iNO21GMP/mdxWBYCNJWjBj2TP7bSRXnR9MBkE5L7ZLknS7UrytRXDa19txJFuE1oMz9x6sIE+
 uOY5tbLbcBuzZg201AQVt0xy7exJHxaHu3VBnl+HUbPH3ynLlZ5jrFuVcTkT4by7g8L7BOHiDI1
 BMtFJZAz4sFP3RnFM2fH/g3fKfUoRC7SQHXDZbajtpkOiYTF8ZGMy2dGpbmTsgYqrpLvHmxbpXT
 Eq+XcpE+8nS1m14fEoDTbu3tBsTxdfTy7lkDzsu8wQQyyR+Cu9xn9S9mI9kutfsSsFgR4bTqc/l
 86FHVSStCvqCusuyvMVieTN6wVoG4mMVg1L/DJ6Fn4pTI2/1tVGd8WsmxG/qEtLkbePxBfO8Wo3
 hTlMErFj2DqOouRMsq/X6qf6NnENfD+wyaKD2ZPk1GmVqQXSoKGeZQ8Jn/rKw+r7n3zWW0OuYp2
 UTMTuEck15LscKSfHFG5JFxXxTOx0LqZyqdnUrSc4Yhanf4FJWzw16mbEWh2FRljkrjqYG5fiun
 kjJw46gi27uSwy6dEuk4148ldalnVV6yPtbE44U5KxJXnJHjMVNQf0J5thjYn1Ij8GFr
X-Received: by 2002:a17:90b:398b:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b8ba6ac7bcmr3021216a91.32.1797014953505; 
 Fri, 11 Dec 2026 10:49:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v7 50/69] drivers/crypto: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:05 -0800
Message-ID: <20261211184829.1063545-51-stephen@networkplumber.org>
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

The dump mode handlers use atoi(), which cannot report an error, so a
malformed value is silently taken as zero, which disables dumping
entirely rather than being rejected.

Out of range values keep being clamped to the full dump level, as
before.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c | 15 ++++++++++++---
 drivers/crypto/dpaa_sec/dpaa_sec.c          | 17 +++++++++++++----
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index d83698f1ad..5191d358a3 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4391,13 +4391,22 @@ check_devargs_handler(const char *key, const char *value,
 	if (!strcmp(key, "drv_strict_order")) {
 		priv->en_loose_ordered = false;
 	} else if (!strcmp(key, "drv_dump_mode")) {
-		dpaa2_sec_dp_dump = atoi(value);
-		if (dpaa2_sec_dp_dump > DPAA2_SEC_DP_FULL_DUMP) {
+		uint64_t val;
+
+		if (rte_kvargs_to_uint(value, 0, UINT8_MAX, &val) < 0) {
+			DPAA2_SEC_WARN("WARN: invalid value \"%s\" for \"%s\"",
+				       value, key);
+			return -EINVAL;
+		}
+
+		if (val > DPAA2_SEC_DP_FULL_DUMP) {
 			DPAA2_SEC_WARN("WARN: DPAA2_SEC_DP_DUMP_LEVEL is not "
 				      "supported, changing to FULL error"
 				      " prints");
-			dpaa2_sec_dp_dump = DPAA2_SEC_DP_FULL_DUMP;
+			val = DPAA2_SEC_DP_FULL_DUMP;
 		}
+
+		dpaa2_sec_dp_dump = val;
 	} else
 		return -1;
 
diff --git a/drivers/crypto/dpaa_sec/dpaa_sec.c b/drivers/crypto/dpaa_sec/dpaa_sec.c
index f03efb316d..acc150aaef 100644
--- a/drivers/crypto/dpaa_sec/dpaa_sec.c
+++ b/drivers/crypto/dpaa_sec/dpaa_sec.c
@@ -3625,16 +3625,25 @@ dpaa_sec_uninit(struct rte_cryptodev *dev)
 }
 
 static int
-check_devargs_handler(__rte_unused const char *key, const char *value,
+check_devargs_handler(const char *key, const char *value,
 		      __rte_unused void *opaque)
 {
-	dpaa_sec_dp_dump = atoi(value);
-	if (dpaa_sec_dp_dump > DPAA_SEC_DP_FULL_DUMP) {
+	uint64_t val;
+
+	if (rte_kvargs_to_uint(value, 0, UINT8_MAX, &val) < 0) {
+		DPAA_SEC_WARN("WARN: invalid value \"%s\" for \"%s\"",
+			      value, key);
+		return -EINVAL;
+	}
+
+	if (val > DPAA_SEC_DP_FULL_DUMP) {
 		DPAA_SEC_WARN("WARN: DPAA_SEC_DP_DUMP_LEVEL is not "
 			      "supported, changing to FULL error prints");
-		dpaa_sec_dp_dump = DPAA_SEC_DP_FULL_DUMP;
+		val = DPAA_SEC_DP_FULL_DUMP;
 	}
 
+	dpaa_sec_dp_dump = val;
+
 	return 0;
 }
 
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tV0SOWGq
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0ABD542F9D;
	Fri, 11 Dec 2026 19:49:31 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 6CF9042DAC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:19 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8e0efd1bd5aso542509b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014958;
 x=1797619758; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=tV0SOWGqrjrKOZL2VS/X0bF/CLnxeMQq/B6Uy6CNkKaAIsGBTEomouX8iue14nigAe
 YoHI1ijjQnlTZjwzWyA7RM659Q+1GTVZ+v/IN5AzCqoYyYtxo4d4zibc110eWVMZRoZs
 w154zVzWlSU7u1G0I1rQZ8AqdqrkAVUw4q16mM7rYYjBZms4t3D+NltblNKXfPC9vmjL
 zIH5cFMl9ju4ZUAphoAAbZXH2xIu3JBoPhUNsb98Aqc7OaMt/IT6zZSwaOvBxYgab1fz
 wVPrkUawUGCCiMrfBs2eArg4wLIYcNWnDsEMNxbpDZNiNyScL7iNKt3Bu/o7QwvHqFMA
 R3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014958; x=1797619758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=s2B6p3X6y3Ntzccs3LePQsMDJD4wm80N0oYCOTSzJ0JafzC+HQmgQ79Su0Ck1/K6Pp
 3+qlTv8ZyqkUJlgIQmdh+T7HYoiuLOdQCsBavbLIApRR6WOL5blM+8wSzCm5SL3OkSsM
 5k66F2vZIIKJ3fteMyDvz9uptcw1iN96uEPCcxzq6qMgTPkoNFiFnmIi66a2B9EfBu/f
 PQ9D+SnWl4m0iZhmW4p+3COt5Zpg0cE2YLKAPxNVkLNYw5p4EFVi6Ams8d4Zizm5NqIl
 ZWQOtFsbfOHXnC2W+fPLDr3p/7lKBpBG/zy0W0A+cgCLGkWc3VWKRJ+tSj/mDtdhv4xi
 PKuQ==
X-Gm-Message-State: AB4q+uGETSdEUad3fdqbrn6iUl51aNG7PAh18I2p8bsHNE8GwpIm+9+V
 sEDP1zLVDesf4eB5C6lTvrN6l0I3+Q6M1uB4P26z9DGT2++uAOlfovUJVqNAQRakqeHrN50+W/E
 5ueHe9Mw=
X-Gm-Gg: AZFdTZeovzBI94nHvzw2cUPbIkLr3sPDW9HguwLDx5coVsrUcAIjLWdL/Qlnxki169h
 /209kvTWzghIETRqR05HYQlMpC+lHW6BvYN+nOMFiCsdIT/dcssh22hSST7j0h5GbIZjudc+TtS
 cXJyAxu9LlzmU4kYa5Kba6XxYWk9QdImPNJ1dk3n9qT0bLsHHlDNUPvuDze5FBQUOau3Zol89gk
 RLCiC3f3bJdDoGEdK4sS7+XA8q5AoGaklYOHIi2XLZtna3o1X5gartZK2K/bN74AqzipJTCpehJ
 11NpeeX8eKmicVtAtb+JX3RQSRMpTPiktuLDw32AOtfD2tw30KXMJpCXw0PyQF7YHsmjDk0/MwX
 Im4pFz/hl0P+V8oZ5/9Z4s0wkU9i7iN/Qew6QTWIa+M0+Hx74774vgGAf+sVZEG6VQcer7YrHZq
 iqOtDfKEOpC7z1xPL7xWhfjxDXL2xHFPrDxQz85lRDu38qRf5qsBvx1dPjo5bxR4Ihl0TZMPWDz
 4fqIZ7a6LojLYD5DZ2bPPkLjC5N6spvTxEsWC8XtrmQcUOfZPBGvkpDG9qH5ekX89cD2GU1hkYA
 o7h+FbwHavy9Kdh1PX/HnWwxtt3SBHRnc9Xak2vTmgKDWGwpr7gXFK0ou64DkeDOel8NUg==
X-Received: by 2002:a05:6a00:2d99:b0:8e3:f480:f438 with SMTP id
 d2e1a72fcca58-8e7c4699b6bmr2961689b3a.6.1797014957942; 
 Fri, 11 Dec 2026 10:49:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Michael Shamis <michaelsh@marvell.com>, Liron Himi <lironh@marvell.com>
Subject: [PATCH v7 55/69] crypto/mvsam: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:10 -0800
Message-ID: <20261211184829.1063545-56-stephen@networkplumber.org>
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

parse_integer_arg() uses atoi(), which cannot report an error, so a
malformed value such as "abc" becomes zero and the negative check never
fires.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/mvsam/rte_mrvl_pmd.c | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/mvsam/rte_mrvl_pmd.c b/drivers/crypto/mvsam/rte_mrvl_pmd.c
index 65a63c9d62..4ac9e209df 100644
--- a/drivers/crypto/mvsam/rte_mrvl_pmd.c
+++ b/drivers/crypto/mvsam/rte_mrvl_pmd.c
@@ -1117,22 +1117,6 @@ cryptodev_mrvl_crypto_create(const char *name,
 	return ret;
 }
 
-/** Parse integer from integer argument */
-static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	int *i = (int *) extra_args;
-
-	*i = atoi(value);
-	if (*i < 0) {
-		MRVL_LOG(ERR, "Argument has to be positive!");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
 /** Parse name */
 static int
 parse_name_arg(const char *key __rte_unused,
@@ -1170,14 +1154,14 @@ mrvl_pmd_parse_input_args(struct mrvl_pmd_init_params *params,
 		/* Common VDEV parameters */
 		ret = rte_kvargs_process(kvlist,
 					 RTE_CRYPTODEV_PMD_MAX_NB_QP_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_uint,
 					 &params->common.max_nb_queue_pairs);
 		if (ret < 0)
 			goto free_kvlist;
 
 		ret = rte_kvargs_process(kvlist,
 					 RTE_CRYPTODEV_PMD_SOCKET_ID_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_socket_id,
 					 &params->common.socket_id);
 		if (ret < 0)
 			goto free_kvlist;
@@ -1191,7 +1175,7 @@ mrvl_pmd_parse_input_args(struct mrvl_pmd_init_params *params,
 
 		ret = rte_kvargs_process(kvlist,
 					 MRVL_PMD_MAX_NB_SESS_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_u32,
 					 &params->max_nb_sessions);
 		if (ret < 0)
 			goto free_kvlist;
-- 
2.53.0


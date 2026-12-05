Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22334606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t1yB+oCS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 995AA4278C;
	Sat,  5 Dec 2026 07:26:41 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 09F35427A4
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:35 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so918829b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451993;
 x=1797056793; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=t1yB+oCSo9IDN3axhO0bzyvYUKXNs+ll4JV3Cc5MsiYvKbxe6gvYDAjxTg8CldqcEp
 N3Ehw2kevjBJxGtf1Yz8q4fz0Vu8WZl7wAyNmOcdgGHy+Pp0/cVwY6ZE3Hz5HB4b64sF
 sSZNpza2UUNhROhCvlPn1piVwE8sz7rfB4k3bU9hk6YqNg9lgRT5Jcz78CmJGz5yblEi
 P33Jyqbk2j0FK3sUDefiNw8Lmmwwx+N9CFletKPIpciAfLMr1POjt0cgBl2n17NE62qt
 2bpzqDFq7xoqST93+gjGO25G0Mfop+mVNjypJ9mCUxtmGSL+KAGiMFVG0nIWRnrTHhYh
 ZQYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451993; x=1797056793;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=YOCFuWzCwrID2gW2AtmyI/F1A+Jo+VGW8RwOp553GNklLzMG/kcvfzx3L4ZtrXtk2c
 pB7XKbWX43tHD1T9P090Gc/O1TVahhvpP+XTxGr2/SExDtMNlsfLRf+AQ5c3aF4jnqnG
 nbJBAra6Fjk8XotkWoGE8uXeupt3ZnyEGE7i+8pyEBMyXSAZjCvEq6BktYCnUSJ0g0p/
 Lp7NSCBTVQ60/bCRCo5IpgbFTRJ+wQFbwEJ4kN10NrvxT5r6f4aPWPIiV6qOBzcQ8ZkE
 /0K4J4WqRxBonPyvf217lh0GTjsBLdZDcK2AQs6C5FODHYF2+lpq2k4Gc1RPoggFEf2h
 uBNQ==
X-Gm-Message-State: AB4q+uG5IFXy9d4sa3/cj1E0JA6eToaoBnm8CuPIoaTXM2q8/nO/r0GE
 Ouc9usGUKIBpoUCVAY9AiblxR+ATOmlSpHmAP1Uivr5joD7obDd5ievsGGc0STFdzyvANxnDaMD
 M5B7XsLU=
X-Gm-Gg: AZFdTZc1GuN74MSkrQZSEb0T8LRamo7/B3nwXjdW2CzRxqQfIOBgIH7SBK7aMb4Ji/1
 8mzjH2pyFRDrA1IKso2jfng7ZuVWW4iZGJWj6boy7jwI6wTxYlSBqLJJG/q4umKWlA2nN7SwDoy
 Hro/0OvPBFvJL1j7PRiuZM2P4y5cA2jaatcwDIl8Gm92qWEFxQC7coToNJFlQOOm3A1JwDs4JDA
 y8dGUlrX+Qan8UaiXivXyGye2ndvmNv8/LqhqpbGZcMIgTOFV5ipnWDuHA9HTfnvmFrF3xofLoI
 fnw2wcIf/3OSkV5BjTjRrR77q/XbYsfUbLWPDtwmO4GgRhexB1I1vrggS9Lo87lIqeCiYC/+8II
 XOAX8/1IiLijvl44HrcB92Nl7vJ/PNTroT0H6RCZSQLggKG+sZ+MeCB+wBNaCj0qmpDWr56aGAQ
 ocrlzUdGV8Vojemppkp6zOGhUrLg2tbA0Zu6vPfwKDGdMC4yrjAqjgLjziAlcX4650aqXsd0q4k
 quQ39Zg53iOt6D2vejVsTApjGKRwvSqT/NpXoNJtT3yjIZaZBSi6Erg+iTGj7zXL2btq7j10LZt
 ZRJEVbyAFOAKZN3Uij+b+lXva2aJyWR3lFoh2V33dmSdH2ns/8U3v7HgtE40kZv6/8J9
X-Received: by 2002:a17:90b:48c2:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b5e0626081mr3988260a91.45.1796451993477; 
 Fri, 04 Dec 2026 22:26:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v4 49/68] drivers/crypto: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:26 -0800
Message-ID: <20261205062551.19553-50-stephen@networkplumber.org>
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


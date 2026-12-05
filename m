Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD14606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LKsKv1jg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 24C4D410D3;
	Sat,  5 Dec 2026 21:53:26 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 41F7442DD3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:23 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f0414c1062so12789325ad.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504002;
 x=1797108802; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=LKsKv1jgyl874unXeLwyD1qMBeeRC5LIegx4I7QdjVwPYvxGBMvUNdGwX5v5R4e1yy
 MlJgrUvB6drhAc7C/CIdXWD2RdSHUl+Tx5oCaXe9Qyh98ie7Nc/7jxgHq7OCeBsGdkb6
 Vpcf3Ts89u01w/SMg80vlZZUw7psa5HX/05ij5rhOorrJv2YjS/LJoCV+gBX71+3K37Y
 x24SD2GEnn/j20X8Ral8c/GSEVSsTt4cc92tqQxP9O6TI4af6Z4/tUaBKJPkY3L1pvxM
 PniF9iA5uOfDbHEqkc+LuNz2kz2pzMGueinEnpI3QmqNbXKlwYfmi2uEOU2DUMz+AsEL
 dMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504002; x=1797108802;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=DPwfIhSQjFgalqrX8K6juMDJ5gZSCLlXSo0aEURwftsDB3HN6s5Ni8qqf6viaE/kSc
 BfXLmMKYtKS/nqneNYRN2b/xBzOTP2GWbfQmvmXRns8pdqpII5Oa3GBxyD4m+9amp6zv
 ixHIJALyse3ZSYhj+viT+aWDTgCurL8a89/DawxQACh00KrEwqMvkzPSbumt89VF9Blr
 LMez2aLd7X6Jqg9ZI7poPy49Mnh0FyKbP2Y7Uxbthziej/FA1BrKVpbwnhH9UeJ9JEFU
 YFCNsPZKns/Vei+V/MNk7JI0F60fc7Cs1KoLYFzDjUe1wlDzSLxBRg2gtPHHimTNN4+9
 oCIQ==
X-Gm-Message-State: AB4q+uGtVJZfIIGAiiqqP4lotUQUO5PxhX8GaOkwCkwHrNV0IEaf0c16
 hGPMYTke0eM6x1UnGYXMXLs2tDbS4IymeHcuJyAIWHbrDXsr8fsjbdRx/7wvgSzh1N4bWXxmopN
 g4+1O9Z4=
X-Gm-Gg: AZFdTZeulXL/2ZejA5xazliXjXAR18NYUzvhlRtRCMvYhb7up4442jyv9x1HsrZNA1B
 gbLMVEBDqNWACg5O0afzlySWxvAzHJxDG3JnweWPldSSNxg83QpiHXAXGf+oEH47Nzu5C7ak9DS
 v+848sVJW7GYh1hEO0wlg1gMrSOccVyO2xwJyuowjhDmidW2bXTLVpp29ByQuq1x4pJ9KQnD4rB
 HH3d15A6xvNwwy1bBwlcvRFh7Giw5qyM/KNpAD/L7k33nZCV2B33WTvd2qqv45OfefG+5DiPqca
 xmIozDFWs05rytZ/9XAzzsH8ra1zwYwRD/wV9DKUBvJ+t1fFBqY7sCJYYMbJp2Vu193NR9IfKaU
 qbKpMQY1g7dIVBgA8ljvUKWAOHmiuAIWUpzXFC7/nSu21sovhECa4wkh5hIPDu3bsxsxh5nKVwS
 atH8iAZdX9pgEIaRtIYqQ5s4v7EApWb2nurzUCM99l5ESMWP8qA6lmPkdwGLGEFQrdwqK18jBgj
 zEygzgwAmUIjSOuAOu5M9K4CmnnxzZOy6JJjnCMJMCQlPfyBtv92T8lbnrNPWCmf9s/MK1UTtF5
 puRpI7mmyZC7JaQhtzf6gIpMFPE0vXJlbFvYTtledbwpq/OB6Vu6e2yhjia22TvwnAUL
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id
 98e67ed59e1d1-3b5e06241afmr5446135a91.10.1796504001689; 
 Sat, 05 Dec 2026 12:53:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v5 49/68] drivers/crypto: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:20 -0800
Message-ID: <20261205205221.1131118-50-stephen@networkplumber.org>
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


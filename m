Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35039606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H3JIP2M9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3E00F42EB4;
	Wed,  9 Dec 2026 00:05:02 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 90CFA42EAD
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:00 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f03eeda984so1976045ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771099;
 x=1797375899; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=H3JIP2M9O78Pf5X4a8SfQLuXz+MMobEpPDgAW1TaPu7l9SSFVSg7X692EDElUitd8x
 uOI0SHDv62cDfZgc4lsmzugr6pqgXVZz76WlV4MWBUXSwy7rBm1HCJpMePXGnQdDY9r8
 fJPUXZglhF3JtRoIWI1n05dxg/n6Is/TTGSDyhz6kXR2a/cWvuZo/nPGgS72nXqtSLrt
 k4qX/nsaiKZbf621mDmrd9S1xz8LL7U74afGJxSbnjSxmReUDRCZrDhAb+rukPpX8RZx
 1y30ow+OsDNJplNRvQM92yQb7hv9ly/vucX0/cVtDbVGHKd3KqRi46yrMYlL9TOmU0BC
 RxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771099; x=1797375899;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=1nIqqyyZhghhq2XbGKmIrODMnCDoKmbRKQKviHpL7x+btYJ51BGAkvMd7oT47Xv+x1
 SJlXOfAuY22LEZjHSgdj7qeB7XTEhbHTNLReY+Ub5AFslyYat58sKWFJ5mTSJxfZP4wr
 LdyWytG9wc0Zkd3m2uk8SitAFnvtv+G4Syq85MRQyca/UHO561Ut/mjUoUU1WOBkh5fM
 mZy7EoQNOXw/r1wz1ljt885PaDfKLz2QsLWewvxUg9g/mqpiR7WUk67LRBhANEoTveEK
 9U0GZQYg6ZxzptbkgvaMxcaCKjYXn+o5Mz9QjqRhT6IkTqwLOYZo61t7fIz6dbs7CTq7
 7GZA==
X-Gm-Message-State: AB4q+uFMJJWSApoWjhI6lyyf+qrvz/tzLKCm0TWR8O2HN8/Q1KHXsN2O
 9nEtrMYeD/QiYc/DpHaoxcCcvcpWb+GslroCmP5YDQ3eRGSDEZ5z6IYfeq7pMUFss2RnWGBaWZa
 iItrbwtg=
X-Gm-Gg: AZFdTZesrPnmNQlp/8I9WjW9DtWecTxsiq4eguYTH1D0dh+/vkM8uwp8RizNSUR37pb
 NXgD0fE+ayyO1qxFKQX9rUNp32K/e9mM3Tal58UP+01WsVnMotgWbwJcfpfN8hhUaEyDPYjlkTy
 JFLtJy0py9Q2OaRHjwsMmE7IKwRsRA8NBZObg6TZYRR0WBi5MFcFiVMnEU1lCNTXtd3H3KF6JBu
 QmSog4vJujSN3jaYuQ1/eCoAOHK1rLcbbAelf5GpEMRcCyevZ+4lfrmFVTWxptIjsjYPlStBDv2
 Y0vHj3pEzUZXf2lzLY0g4qxT0y09+jmj3UpbcOyPmrM2o8IYI5jvkQi6MXBryFw+yCmxHUloR/Z
 I3ARhuCDSyK4houied9l43UJx5rmZ3XL8irv42tJgRBCCeGKHO/1Z7NXrkrbkcTq+2+faC9Pam6
 K98CYFa5eRvvTiHx4c40x59LUbjG3+z0xy7SpdPZ+5v4LTNfNLVsifkZ8kbndxmN7qxZrfb89Q4
 8Jpp73ikFVE+oTtxvCCpERoiojoCKY6ECHXePrSE7/yMZxF0Bby+lKoa2Pf7K8OTsRwNY1dxJKw
 x/pJ88WkqgOl3X6CIDalauB4jq6lPyz6YwrdEgwt0wgGaCLzz47Ok7dbErARurTROEhc
X-Received: by 2002:a17:902:d984:b0:2e4:b37a:d577 with SMTP id
 d9443c01a7336-2f42c549e5amr8018235ad.43.1796771098964; 
 Tue, 08 Dec 2026 15:04:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 48/68] net/nfp: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:32 -0800
Message-ID: <20261208230338.1352062-49-stephen@networkplumber.org>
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

nfp_devarg_handle_int() infers overflow from the result being ULONG_MAX
rather than checking errno, so the literal value 18446744073709551615 is
rejected while a genuine overflow of any other value is not detected.

Both users of it parse a boolean, so use rte_kvargs_handle_bool() and
drop the local handler along with the open coded 0/1 check. The
documented "=0" and "=1" forms still work, and the usual spellings such
as "on" and "true" are now accepted as well.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfp/nfp_ethdev.c | 36 ++----------------------------------
 1 file changed, 2 insertions(+), 34 deletions(-)

diff --git a/drivers/net/nfp/nfp_ethdev.c b/drivers/net/nfp/nfp_ethdev.c
index 2f7ce812e4..2ad1f12e5b 100644
--- a/drivers/net/nfp/nfp_ethdev.c
+++ b/drivers/net/nfp/nfp_ethdev.c
@@ -48,28 +48,6 @@ struct nfp_net_init {
 	struct nfp_net_hw_priv *hw_priv;
 };
 
-static int
-nfp_devarg_handle_int(const char *key,
-		const char *value,
-		void *extra_args)
-{
-	char *end_ptr;
-	uint64_t *num = extra_args;
-
-	if (value == NULL)
-		return -EPERM;
-
-	*num = strtoul(value, &end_ptr, 10);
-	if (*num == ULONG_MAX) {
-		PMD_DRV_LOG(ERR, "%s: '%s' is not a valid param.", key, value);
-		return -ERANGE;
-	} else if (value == end_ptr) {
-		return -EPERM;
-	}
-
-	return 0;
-}
-
 static int
 nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 		const char *key_match,
@@ -77,7 +55,6 @@ nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 {
 	int ret;
 	uint32_t count;
-	uint64_t value;
 
 	count = rte_kvargs_count(kvlist, key_match);
 	if (count == 0)
@@ -88,20 +65,11 @@ nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 		return -EINVAL;
 	}
 
-	ret = rte_kvargs_process(kvlist, key_match, &nfp_devarg_handle_int, &value);
+	ret = rte_kvargs_process_opt(kvlist, key_match, rte_kvargs_handle_bool,
+			value_ret);
 	if (ret != 0)
 		return -EINVAL;
 
-	if (value == 1) {
-		*value_ret = true;
-	} else if (value == 0) {
-		*value_ret = false;
-	} else {
-		PMD_DRV_LOG(ERR, "The param does not work, the format is %s=0/1.",
-				key_match);
-		return -EINVAL;
-	}
-
 	return 0;
 }
 
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4218606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUyO9pfx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AA2342DD1;
	Sat,  5 Dec 2026 21:53:23 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 0C47A4026C
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:22 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f02ee04378so19539205ad.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504000;
 x=1797108800; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=RUyO9pfxUvKxQITlr8TMyDPR50GUNS99w6uDsNCdIUata4OOGGnDdFf6VX+HgU70jB
 R2cHAr0Xctmi7E/Tjv7yoEQQl1M8XLG+7RVOKOhRNT6PlMvfEJ9E7z3IDe7Zyv9Eo+Es
 jaw59/3VFjwicPT4qseFxbr6TyNfDQkvINrz0UEZL5rY13FBkABjc/EY0MT0fTuGV7+H
 0Eo7IgfLW+lC9L9/Vl7oJYtvdFuNp+wXnoB35/DkfcO+fmhUjtHecvlV2UBe4HTJ4Coa
 o0k7AgsgEsXXPrfv8zoOBdMDnKdVbARiI9cO5VXl7F5MgSQV1s4UAcf8eHvkFunM0AC2
 +3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504000; x=1797108800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=Wg7tArrzWYZxpcVP6tRYT64A7k20bHXPpSWTcsxXcFC2ka+ZXyAr69CTNgJtIrQPcz
 3IzGQOuzlEs+7x6GQb/VbSMINj65CX2Dfl+qckJwp6zAYM5X7bC4BMl2UNeep8ts9q0J
 qIKZlRkl1t4RJIdCpnk2fD1vca03KQVb/ise6XSyxou1lhQ8V0L8g7Nc8hhRjYe/ambf
 YEh6bmRMN91w7P58jJiOmh4txmpOln/r7hqiRnbwquytPwikmKByYaLnYQoimVYkIkhK
 /NXhh4CZVPPvAva+FBAonzwX+GJ5YAhyoZtuw/Qy0qjHa1XmlT8bHWoD3f8r22eF23Ch
 P7Dw==
X-Gm-Message-State: AB4q+uEvs8VovUEbuHDjpFX1cCUP6TS9OA/WqZwCp5p2Ax0zn3C+Pqk8
 QVOjiYrIWntrWmGc9MFeHjrbDGyA0GHm7HstKO7Hm+V7y0AzKNZBAmgOn1P8bqW9OT4r8+dWxQa
 N1CAj
X-Gm-Gg: AZFdTZfGq4fbEEH37bKF8t92qsdkCLdpV02Mebd0AglMfxER/M+el4jGE9Mm2b26uki
 QI7HmThTHm+HBylGEob3ZPVbWCI68GIAEFLWRY4tJgm+0deGO56ODqVMofMlEOWY5Cui/EhT/ym
 NcmVYG2vPRp7DUP/hvqA4EeiSwm/zfTGp15fS48RTmoL7jDXVPL1qhyEaVP9ybIQ9F5pZEvPtM9
 3+INCEY7Dtxn4unkP4pLUcBwcgGVAE3veXAOZ41wc5QUzCaH+OnZEaLLRvaX1zNfru8gkhCbGhE
 pYL8dDF43HA4gA7nYLfpt79OjK1pvbs87WV2yfWew5eQDdx4Ve7Rq7nHNi3MTZ8nI2x2U1VvAIi
 SinTjFH6hwXUtW1uu4xI9Y8e133nA62uYdVBzLkx2EtPwE37TCKAh+XiLPvLEfK2SOpCbtO+7FK
 QOsDJ0IA9yT0HTGMzhcIVErgpIw485Ge+Zi6iEi2bGBp1H2PaZpvnqzROpoQKzgDdKf8eYjIHUO
 hoArQBivCGIMto/8pNaiVfzNeBSBfhpu7Z0VLRgKK/d44eMs3HNllrsJt/PXgt+7OnxLxTGhdIQ
 v5pSt2BJya2Vm1RC3bTUGyUknEUCOHFrtOhQIIX5JyqEB1r4Fu7As9f7ZPruj3oHgHzd
X-Received: by 2002:a17:90b:6c8:b0:3b0:a757:4f85 with SMTP id
 98e67ed59e1d1-3b5e053b59emr5195668a91.2.1796504000514; 
 Sat, 05 Dec 2026 12:53:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 48/68] net/nfp: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:19 -0800
Message-ID: <20261205205221.1131118-49-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38447606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OUO7+Fq7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DD75A42D0C;
	Sat,  5 Dec 2026 07:26:40 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 5380540E31
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:34 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so1063392b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451993;
 x=1797056793; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=OUO7+Fq7qtyRtIE+5RZIBjgIyzovpnEnFsn+4cjwr78GVL+N3UXzvdoqc3D/19QvyL
 gHd2+iZuIa7oQbPP7SuYsJVBSWgBe/hq/knaZCwxLp7nFFnjjbBoQZk/lWXRsvBw8tEl
 Vw3wp8Npi/IFxx8SCcW6tvcTNNyFW9hlOybs2lJkV4b5k6V3KNYoIzHnYiWf9YHvcG7a
 X8t6xfjG0a/x6qiZIfc1DZuH7UpbQ+Feft8ptui+V8TjNphVWzLm8+nS+UK9QnDB5YXV
 6CFRd5tPviDQoGdqZGcf4CaYL/3SpIbjDs55DGy5MT2bWWL1B2I+HKusGtKt1ULL3tWy
 jAnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451993; x=1797056793;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=XuZwWAiGDI2YW+FfBE1bWAF1OAUFvcA2zZKpsMMIGlVa1IGQbviF7UPChLtyKgshpB
 wmR8d4sdIRs3EopBSqKL5Zb8wN4L3Rjr36jfO56AwV7jADgqHyAqXIErQKdK2IzHDmEc
 SCq0CR8rXxf5mm4aVRuEnKlr7vrYAR/DJC4vmrbezb/eY/ojdmxLKYLr1HEjcXMi+LPe
 Zk5NYCwGREAYc0f2bcSyNy/bwKjA0k0E6VPPWvvI2+O0+dU5T5ip1QP2sKqY1WxZvu0B
 QGSFhNeifEVFyJ8taMahK+qfOE5YbF2kZqq2KIxtorMa72bL/rG/QNtrvEsEhexyTgom
 unNg==
X-Gm-Message-State: AB4q+uEJPWLCRoQNx/g+pl+b5+hP+2XOsZXh30GEKc7XxjR7qq68hdZF
 a+TOV+l/z9UtmADHoiGTCc898VsLjcYc6Tb9zOBK7VpUOelmmp3ivszOeeezZPiPr5Jy1rmJBMe
 O3NIrboA=
X-Gm-Gg: AZFdTZfB/czs+7IlViPd7grJOb+x9i6jSBDL7GX2cQh7BdAelWte1KY2xJWwNiRTB4h
 UF2KFbtWX1ovO3Ltq41DvGGwkqfggqEnGQBVy3CS4fgSdMa8QrCABUTZVKAOFeSjXcy/MgUPBII
 xYaJ60h65KiKJP5/ITgW6SZRlTmZhNUMoNmRNAmzy8pAm4okUFwTmQsnHZz/AXiDrczS91Ufhxf
 i943VOWTBaU21J/EneiBlnK3jYcsvZAPqTNrvJqHf6paDB0dy7DdV7vPqWWtC77vdtBwFwUepyW
 3WCsFUNQgqnE0OmftOoKNoUKTaOToSS9oztXuiKl0Fu3ZXazgY5B8lNP3YA0LsNPgoh4oQcJJnC
 Z5F9QNaQSXI9Ea/pwphI69O+JogpSq8W58K9QvQwx6Wd8g7nbA3B8y8amwENaWAY/ugTQPPEZoo
 gtX+SSTjELlpO6A3VXPo6gHsZSTYZf06VYGYVikbrw2Ftt22akuWMVTtajBXiRriVBb64ZsqTi6
 e+0fjigSFv/m+nB7L/HcDcUUVgAZbw8b+V8QyYEMMUBi/WeAjPiXkIMTeDxvKOL45xQ/m0fv1zj
 FzEgTw+HlON9ZmG28bLOOdBnQEYGnktNwtcHBGbYZ2fED+3T9LGK9zW1PMNNsgFMUjJJ
X-Received: by 2002:a17:90a:d44e:b0:3ac:9f24:44be with SMTP id
 98e67ed59e1d1-3b5e0652f69mr4019665a91.29.1796451992744; 
 Fri, 04 Dec 2026 22:26:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v4 48/68] net/nfp: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:25 -0800
Message-ID: <20261205062551.19553-49-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE66606A33B
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QDTB2uCj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5C34A410E8;
	Tue,  8 Dec 2026 22:22:59 +0100 (CET)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 63C7B4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:54 +0100 (CET)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce14e15a4b4so86132a12.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764973;
 x=1797369773; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VYtp3y9Md0TVelyyDvngxprwlTqtao+cgKrL4hUubwc=;
 b=QDTB2uCjc5E81n8xkfs7Y5x5AokpWTO6w+qyPy4OoRV3TCxvvnsyKqA7SCZfgviQ62
 wNH4B69hWrQa0I1la9nU18ymNAXd7g3RPlNlVzIbiomBGBlHsfrucPvewQ6flSUzIrAY
 TaEmGi+YkITUkqrp//b0OQWTPvXT8/R4cF9bzOmChtFp2cYPqMYp/76lU8SFhk8Jlz8O
 n3NshutP8aSP4P8hQkUlu+gR8M/eSRG5oYBPQ7pKH/GVlJFeT4bCJI0XqJwwcvMJ6ht6
 JVs2pLv6n2hXi2KW2QrA52ydXknRqnIutgL+gn8bZ9wcX8cPc5wVjhXghV4Ideiupe1j
 tNFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764973; x=1797369773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VYtp3y9Md0TVelyyDvngxprwlTqtao+cgKrL4hUubwc=;
 b=mD7k4IYpE9eQf4u6+qr/uoPKUxWcsVxcvQzddXpRKrMZ1RBwaf7UsSddI4xIljTojV
 IS0OFvOlPnjjVFGYZeRxv7UJQKdwPQ/K0LuJGe6lCAm8C64LrhLtk4JyD8eAreKTMbbv
 mecvSo1E8U4eT9CS95NeO3bSHliWqwQc1yLL/bi373WWIkYEkfJPJ0kFTjA1c/gjH0ww
 +yEeVJKxz7UcugFONQj6IM5tw2kvp6JOOQLKW18AwUlDrEYFBBzdQ9lHpl1Xr+35RanO
 DWafegtQbprqgSZUHxWFndDxCcTfJhnxXknU9170gBuaDa4rk3SJHFbXAJMdPLdHP0gv
 Ir7A==
X-Gm-Message-State: AB4q+uEc1cNGj3/TiRMeGFN84c72qT0w7kuwk1+FWu7gGiY6XHn7VQQK
 N8VUYWS5t11QjyBaQKuiNg4yz1kivgxLE6eNJpQloSU8sfzma0kFDElg2TplAtU7r+XOgfMHLKl
 v4yhhWBQ=
X-Gm-Gg: AZFdTZdrYG/LToBa1J1BRWt4U2VhYUEeW1Oplzw8I3/SF+n0LjueCbUWznxIb7UEa5y
 dV4WQkNp9E1/z0lJYvr5u88xBqetiN+VdI78q+Tvb1mqTGh3cchKBihAP6xc0fK28PEbnSlYQ5k
 hA8ylJ/WlZN4RaRT6LuGKBEyMgV7ah/Aefp862/rkdL9l8sAnthZU4Ls87O/UUWT79AociGqMem
 fuyWgaQnFk5NbxzU7JXGeu0241ypXNgcs6vUbXYtRIgZVSn2NCEjjUYnLgiN/CqTnaSGxrhtd22
 8pbTjQ0B+NOtbqf+217S9gxkG/tymfp5WaV1L8WEvi+eJXUwTECmOx6eWiFSRQjmeRSlFdEHWIP
 JwN8s/LcTZB1Hw1yfjHywy0n/0IXAkrgsJpCL9+Ec+ZNcEgSRzImaXP/51kQGxOyOPx7wc6k9Av
 Q6CLX4OnXLpOcl/C37pdyF/bRkVGgUQEhlZgusAkLTOWyvtA/OAelWuoBuZB4Q8vMuPCZNlROrp
 HzaqWYIny1ztuseMj4RljdeVec8u64utkItHJA+TL/VT99SGZph7QwwbOPV7s+q2V8oQF4b4ihX
 obuvf53EiFfi9qyg5Fk+E9JiaudFr++JHB8wVyAH5RzgU5tfo8ibWBQsvVs4NFd8WzBv
X-Received: by 2002:a17:90b:1a91:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3b86f50acadmr866381a91.50.1796764972904; 
 Tue, 08 Dec 2026 13:22:52 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 5/6] argparse: do not read leading zero as octal
Date: Tue,  8 Dec 2026 13:22:11 -0800
Message-ID: <20261208212246.946406-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212246.946406-1-stephen@networkplumber.org>
References: <20261208212246.946406-1-stephen@networkplumber.org>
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

The parsers pass base 0 to the strto*() family, which selects octal for
a value with a leading zero. So "--count=010" was accepted as eight, and
"--count=08" was rejected outright as an invalid octal digit.

No argument in the tree is documented as taking octal. Choose the base
from the prefix instead, hexadecimal only for an 0x or 0X prefix and
decimal everywhere else. "010" is now ten and "08" is now eight.

This changes what the library accepts, so it is not a candidate for
backport. The library is still experimental.

Note the kvargs numeric helpers make the same choice for devargs, for
the same reason. The two parsers are kept separate because argparse
reports errors against the argument name, which kvargs cannot see.

Fixes: 31ed9f9f43bb ("argparse: parse parameters")
Fixes: 5357c248c960 ("argparse: parse unsigned integers")

Reported-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/argparse/rte_argparse.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/lib/argparse/rte_argparse.c b/lib/argparse/rte_argparse.c
index debaa990a4..53b92365fc 100644
--- a/lib/argparse/rte_argparse.c
+++ b/lib/argparse/rte_argparse.c
@@ -405,6 +405,26 @@ find_option_arg(const struct rte_argparse *obj, uint32_t *idx,
  * "-1" becomes the type maximum instead of an error. Reject the sign here
  * rather than letting the value wrap.
  */
+/*
+ * Pick the base explicitly rather than passing 0 to the strto*() family,
+ * where a leading zero selects octal. No argument is documented as octal,
+ * and reading "010" as eight has been a recurring surprise.
+ */
+static int
+arg_get_base(const char *value)
+{
+	while (isspace((unsigned char)*value))
+		value++;
+
+	if (*value == '+' || *value == '-')
+		value++;
+
+	if (value[0] == '0' && (value[1] == 'x' || value[1] == 'X'))
+		return 16;
+
+	return 10;
+}
+
 static bool
 arg_is_negative(const char *value)
 {
@@ -426,7 +446,7 @@ parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	val = strtol(value, &s, 0);
+	val = strtol(value, &s, arg_get_base(value));
 	if (errno == ERANGE || val < INT_MIN || val > INT_MAX) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
@@ -459,7 +479,7 @@ parse_arg_u8(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	val = strtoul(value, &s, 0);
+	val = strtoul(value, &s, arg_get_base(value));
 	if (errno == ERANGE || val > UINT8_MAX) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
@@ -492,7 +512,7 @@ parse_arg_u16(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	val = strtoul(value, &s, 0);
+	val = strtoul(value, &s, arg_get_base(value));
 	if (errno == ERANGE || val > UINT16_MAX) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
@@ -525,7 +545,7 @@ parse_arg_u32(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	val = strtoul(value, &s, 0);
+	val = strtoul(value, &s, arg_get_base(value));
 	if (errno == ERANGE || val > UINT32_MAX) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
@@ -558,7 +578,7 @@ parse_arg_u64(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	val = strtoull(value, &s, 0);
+	val = strtoull(value, &s, arg_get_base(value));
 	if (errno == ERANGE) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
-- 
2.53.0


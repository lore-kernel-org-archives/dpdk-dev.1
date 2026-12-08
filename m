Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29561606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBhcSy0N
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AFB6E406B7;
	Tue,  8 Dec 2026 22:22:56 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 5D65E40671
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:52 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso785256b3a.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764971;
 x=1797369771; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SWn9O6NtuNOb2g9SL2dcADP7TIjn/Sx1PsngZHyTbCs=;
 b=tBhcSy0NRZIT8q4gEtJtQE+GYNKr6qzAW/kG+/PVSiKlMyGxBIutzReunTHnIMz08a
 3zQW2SEGHignRn4Gs2JKAuWPRdxwHE4JF/ILCMTxbgSQdwQAq70FHO+rWoOQjfdS1SMX
 NBfjnwPN1oGNtgs3UcMqae7UJrSynpXm8le0wOjPh8S0STr2Sk1RrfXVrXvo+6cXdmbs
 BPeT/T1mY7LvVVHVF8cjcePuHWqnFdsYjeBLv2Oy2+wTUzZDmP3bDMvDLOEckSI/lf5h
 a6mcVTLthuuryi1dNpe0rK/Z7OjVYOaZrxUONkYPBinf0AS+39vqTYfetSQqwqfPFQxB
 FWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764971; x=1797369771;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SWn9O6NtuNOb2g9SL2dcADP7TIjn/Sx1PsngZHyTbCs=;
 b=o2J+N+9P6/62jmIe/c42tT0G7uu9PuLmYp0xVNLyO/xnafHM39/naHK2ZYeZ+frLEm
 /Axmu7ikUYeH95RKuySVkxFKeoj3FBylhbX7EWEz8FdBn9aVPetne9q5MjkfgUL858gP
 k6DLWEqmyKzTz0XuJsEsdx+8brl3SmhfYvlWTfQzstGTnWO9Ko8fbp2hKEd4oJ5ZctVo
 8+yqvauHLKXU+pG3UoaeFmWxzUjygirIIlF9EBcHuw4O1HGuB0rsx/J/iA+2NP9SzB4W
 uzIhS/cBHru9LlomF1p+dw/2b/0gyHNeZgKbWTweG8o1V8i0yY3Kk6YknvsnHeHROM7y
 brsQ==
X-Gm-Message-State: AB4q+uESa13AD+5FXnVySsOQ0rMWrOq7ZKca+85O+9atxtEa8y8UwQBC
 wZfyHSg3AQ1E9oVfJ6/bDuFGCamnj872YBWntxLoghLrv2rYaKshISj8uhlVxoe3pwGuZxtFtRk
 ZzEyI
X-Gm-Gg: AZFdTZeCIIdNLojslYzph7QbCkSwJ40Ezeeo6JcJ8zg3+Z6JQubc2Nm/U2odp9MpM+3
 BS4IL+Ud6nUhFagHe2Z8Lmk4UdjNiHnxPBBJNTp4xZBJAQvlvI+Qj51r4fjnEv+Rl9BTfUK3MU+
 xSJ1YkWZwuFwYkr0OhaUFCG3GeAyAQfx8ub0RCm82v8QBYMZvVFl0rv7/fHIeMONPnAPCYp4xkl
 NIPoXA4FFjnA6t2G9raCe/BLRN2aqU7Af39VttkhIXyWbrR5C7vb/bowYiDlUYDhjp9fgw1D5jp
 COFH/XV72icpImj+gsYtOGCqnKlqcA4qoWOWFLQwbihFs7TKIPe/aACvHjqv7MaLo0Z15B3hGdO
 DxE8hhLyJrxsvTlPTSEmDLlbw5n4UfaMAC5BD8wLD2PjQrF6KtgXwuwysJjzhBGH331Wyqx0h9Z
 UOZ5aTkq8DZSqfLGjX0s+pqLKmeYbwdPrL8EBcTnxP4nludaEbsPCgxD0heHHEi6r9bK8ZLCNZG
 E81p/7vx4BoEXmbY4G7XvcYTNsspFeSnXeroeMtwaQIgpV78pAtECIbrck65mm9qMfDK+3tM9jz
 tHnsnbSeSrh8Rc9F0Yr9VCGNsFWwQ9gVktLr2o81UPnSAYjzqNbm0txki0fo8mxDsrJy
X-Received: by 2002:a17:90b:3cce:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b86f343695mr552081a91.16.1796764970509; 
 Tue, 08 Dec 2026 13:22:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 2/6] argparse: do not overwrite int argument on parse failure
Date: Tue,  8 Dec 2026 13:22:08 -0800
Message-ID: <20261208212246.946406-3-stephen@networkplumber.org>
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

parse_arg_int() stores the strtol() result through val_saver before
checking errno or the end pointer, so a rejected value is written to
the caller's variable anyway. A caller which seeds val_saver with a
default and ignores the return value, or which reports the error and
carries on, ends up using the garbage: "--count=99999999999999999999"
leaves -1 behind rather than the default.

The unsigned parsers already convert into a local and store only on
success. Do the same here, and reject a value which does not fit an
int, which strtol() on its own cannot report where long is wider.

Fixes: 31ed9f9f43bb ("argparse: parse parameters")
Cc: stable@dpdk.org

Reported-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/argparse/rte_argparse.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/argparse/rte_argparse.c b/lib/argparse/rte_argparse.c
index 7a038a0b1d..c6c0eecc9b 100644
--- a/lib/argparse/rte_argparse.c
+++ b/lib/argparse/rte_argparse.c
@@ -3,6 +3,7 @@
  */
 
 #include <errno.h>
+#include <limits.h>
 #include <stdlib.h>
 #include <string.h>
 #include <ctype.h>
@@ -401,6 +402,7 @@ find_option_arg(const struct rte_argparse *obj, uint32_t *idx,
 static int
 parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 {
+	long val;
 	char *s = NULL;
 
 	if (value == NULL) {
@@ -409,8 +411,8 @@ parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 	}
 
 	errno = 0;
-	*(int *)arg->val_saver = strtol(value, &s, 0);
-	if (errno == ERANGE) {
+	val = strtol(value, &s, 0);
+	if (errno == ERANGE || val < INT_MIN || val > INT_MAX) {
 		ARGPARSE_LOG(ERR, "argument %s numerical out of range!", arg->name_long);
 		return -EINVAL;
 	}
@@ -420,6 +422,8 @@ parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
+	*(int *)arg->val_saver = val;
+
 	return 0;
 }
 
-- 
2.53.0


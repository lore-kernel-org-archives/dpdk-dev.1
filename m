Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50957606A33B
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X6rkXkqy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6A26741148;
	Tue,  8 Dec 2026 22:22:58 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id B20FD4069F
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:53 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so163163a91.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764972;
 x=1797369772; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GMa7ATCFnZCtxPgnKG9qpeHfuHVLh54N8fMwEw6uYEw=;
 b=X6rkXkqyDQLb91jIY6t/WODem/M3Oiae4h8xv8p0YAN8Pjnts0WcaDFgYZQf3jeOvH
 in0xwrttPrhAiVn2MmYxIg3FtvXJu4V8QggAJhgamOf3EyWN5Bf08+cZcu2v+C3Mql8U
 +JuRkIM/RS9wuRtqPyM/Xx3an2dloVnAqctPHljcKVIUmz3iMeo51gE6MLfFpoMTPv7c
 l5aVxxOQhxvMsWhD/bOAW8MGtePPnecFJiFNJJvEkB1qIwwu+Iz2rTNBqVJg+KDCXiQz
 j2szeRutgU50qNbl3gKRj3RBilE8TjRJopYfb+udnwJ5IBECrtgXATwiG8OK08WRyAmL
 2h/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764972; x=1797369772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GMa7ATCFnZCtxPgnKG9qpeHfuHVLh54N8fMwEw6uYEw=;
 b=JEgRJJETZ/DFWf1/btCU1Requ7WIADdRIYXcr4j8BMdaigRx9Fz7gmJRBye+mGUHyl
 WqV/bUbFfkK4iAx7O2qIF8EM31397nl/wSlZfLBqzLS3GWo4EFy7g2juouezo6Neho5J
 BB3GpUYA5N98srg6NimpPHQelJi+U9TUQl5jhSYyudNlOPf2lKrzT37MN7EOvbYLra7D
 TFn/83swBfxW6yT6p7w3l7vUvGYeo27pHHIb6vLrpvA8vCI3CP79nDiVNJ+4qnW1jEG5
 0tNJwyUP1S3+U8uXMoj14FBtFtap48P5pdlqSiB4YmiGZXFOYJhEt2Z9zD7n+hlL4ZVs
 pR3w==
X-Gm-Message-State: AB4q+uHS5fjlBD/c9iDEhG+fHz/5Gc5u54yNL2vy1nztzFif3qgzKDfR
 5KV/RF40xojh//k9ju42QRBa1XyWLzGwk9PqWeE7PYeJxra/vwZUUcbgUgqAwJJp+IzxlWg2rzl
 83O5V
X-Gm-Gg: AZFdTZfiHZio7jNDSTQb7KGBgr0OcSotNl2nwjiwnp66kaiGZF9z3F7HQSJCFGfSUqK
 BP5Q2x0wAXLXlCmZ1Gbzn2art3hpUJMKQibbr03SiiPvgpe0ph5OWpsVrH3hrrHvIRwW/SoW59h
 cvwL+MZg4JLFpCAm1c+YzWDmWu3wwmR31SrW6shZpUmGKpcgesFhgm3PFTmCcFusaBqR/fKesMZ
 XMFNlcGZsy8kHia6f+kz9wnMjUx2bQSo4yDBocZ/rRQD6/LaNdQScgg7aebPLMMd7NEeGr73pRT
 PQgh3swRcdksdDWLStx4hbIixf6rfHPoUTazPs3v8nSBoA6F2i9PEgCv+WUSxr65MlmgkgBZL8E
 78nXly/DwYX6n6XLrT2fu514XLZT8d5rexKil4sYBPqzzFs68eCw3EMJrqIkxAyACWvE/61J0HG
 72WiqDNMvTzq2ca1GDQz0qmL2UCBJrwJqHs74YbpVBj93nVNfAk7KC2ejVmgoLdzSYrYARS3sZC
 dXdo5m7FoQOs8u/wY1wt5wKlnqX+hWiT6Bl0wAHN3tJeIpzEf9CvdoqXfCkLEILIG2bvRo/wS6v
 NkGeV9P+f+1fdF+vriE3tFs/CH5FN3lgA4TnzGV0B1dgmENNJZvoWGtQoVnfcoVb+Apl
X-Received: by 2002:a17:90b:3c81:b0:3ac:80de:44e8 with SMTP id
 98e67ed59e1d1-3b86f52cc0cmr945981a91.43.1796764972124; 
 Tue, 08 Dec 2026 13:22:52 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 4/6] argparse: reject negative value for unsigned argument
Date: Tue,  8 Dec 2026 13:22:10 -0800
Message-ID: <20261208212246.946406-5-stephen@networkplumber.org>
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

strtoul() and strtoull() accept a leading minus sign and apply it to the
unsigned result, so "--mask=-1" wrapped around to the type maximum. For
uint8, uint16 and uint32 the explicit "val > UINT8_MAX" style test
catches the wrapped value by accident. parse_arg_u64() has no such test,
since the wrapped value is in range by definition, so "-1" was taken as
18446744073709551615.

Check for the sign before converting, which reports the same error for
all four widths rather than relying on a bound to catch it. A leading
plus is still accepted.

Fixes: 5357c248c960 ("argparse: parse unsigned integers")
Cc: stable@dpdk.org

Reported-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/argparse/rte_argparse.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/lib/argparse/rte_argparse.c b/lib/argparse/rte_argparse.c
index a13a2460fb..debaa990a4 100644
--- a/lib/argparse/rte_argparse.c
+++ b/lib/argparse/rte_argparse.c
@@ -4,6 +4,7 @@
 
 #include <errno.h>
 #include <limits.h>
+#include <stdbool.h>
 #include <stdlib.h>
 #include <string.h>
 #include <ctype.h>
@@ -399,6 +400,20 @@ find_option_arg(const struct rte_argparse *obj, uint32_t *idx,
 	return NULL;
 }
 
+/*
+ * strtoul() and strtoull() apply a minus sign to the unsigned result, so
+ * "-1" becomes the type maximum instead of an error. Reject the sign here
+ * rather than letting the value wrap.
+ */
+static bool
+arg_is_negative(const char *value)
+{
+	while (isspace((unsigned char)*value))
+		value++;
+
+	return *value == '-';
+}
+
 static int
 parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 {
@@ -438,6 +453,11 @@ parse_arg_u8(const struct rte_argparse_arg *arg, const char *value)
 		return 0;
 	}
 
+	if (arg_is_negative(value)) {
+		ARGPARSE_LOG(ERR, "argument %s expect an uint8 value!", arg->name_long);
+		return -EINVAL;
+	}
+
 	errno = 0;
 	val = strtoul(value, &s, 0);
 	if (errno == ERANGE || val > UINT8_MAX) {
@@ -466,6 +486,11 @@ parse_arg_u16(const struct rte_argparse_arg *arg, const char *value)
 		return 0;
 	}
 
+	if (arg_is_negative(value)) {
+		ARGPARSE_LOG(ERR, "argument %s expect an uint16 value!", arg->name_long);
+		return -EINVAL;
+	}
+
 	errno = 0;
 	val = strtoul(value, &s, 0);
 	if (errno == ERANGE || val > UINT16_MAX) {
@@ -494,6 +519,11 @@ parse_arg_u32(const struct rte_argparse_arg *arg, const char *value)
 		return 0;
 	}
 
+	if (arg_is_negative(value)) {
+		ARGPARSE_LOG(ERR, "argument %s expect an uint32 value!", arg->name_long);
+		return -EINVAL;
+	}
+
 	errno = 0;
 	val = strtoul(value, &s, 0);
 	if (errno == ERANGE || val > UINT32_MAX) {
@@ -522,6 +552,11 @@ parse_arg_u64(const struct rte_argparse_arg *arg, const char *value)
 		return 0;
 	}
 
+	if (arg_is_negative(value)) {
+		ARGPARSE_LOG(ERR, "argument %s expect an uint64 value!", arg->name_long);
+		return -EINVAL;
+	}
+
 	errno = 0;
 	val = strtoull(value, &s, 0);
 	if (errno == ERANGE) {
-- 
2.53.0


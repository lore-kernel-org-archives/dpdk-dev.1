Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425D7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DrfnoBSz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9972742ECD;
	Wed,  9 Dec 2026 00:05:07 +0100 (CET)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 9A77E42EC1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:06 +0100 (CET)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f041f88577so2343045ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771105;
 x=1797375905; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=DrfnoBSzwIRZONa0iKPXbNjjC+t12p7cT5JaZzFinZpuaberzhjsGC2btfc5XGnmqS
 MD4fjBy+Xh+pZ96P8p+pJMpie9q/562A3Gt4qC6Dq1NtAcXS8yD7S0itgASK1PsDyq1Q
 cjNGlrbwvzSZBCNf5ihZCEfHCqhC3e/ERPRh83ms+t83fBOVk630o9Au1+bfMgpbnks4
 BBwBGoopy/k+QfYM+gvUUB4U/Ois/zZ3oeg0+Vl9OXW5aupWPx7rnERFgYY8fZixJoFr
 zeEDy3tb1rHeDDjTKkSCjNiZTDK8p4eTJj/6ix/hGtosiuskOjICA83RYnOfoGWi23vd
 mhIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771105; x=1797375905;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=sO70fUe8QqtT9noISZ0Jy7YeYwCHA2/kRzX9OyYgrDLyxQqBJ1hQQ1rqy3DUkgnsrn
 jxz8rqofFOGRyT/WH9opUvjUq/Dt4jgfGwO4GMXJXNqs2ds5A/ZuPdhTxvwc1lq16cAK
 fvedv/jW60nKuCMV2OktM8RggGPHIQoWj2f8Y333deOFXaxlmvIT3oW+desRXKJUcrQe
 bfQQsNOX5+RdOzGj+RgNZppAZ+yuIyoR2raJxCcY+VE/aF1k7ZzShg6pN8oEvcG7+P/8
 MP75DF1w1nA+W2Pns3xuRNk0YE6nrcpAJACBq5Y02+cKASRjP9jfByjBZmxmJSXcDKkL
 4RHw==
X-Gm-Message-State: AB4q+uHRAH35huRPVA61evnnv8Lo5WUSoSxj9hZvJBwF+LIVy6ssEIA/
 3eRCJJgjrDHpN/ozAcWG3rpoiZHkt4Y+LEKu+015I1gAoDcqwJ7UxuWkauhd6wFSm1OPXw9IKp4
 zJXsJ9E4=
X-Gm-Gg: AZFdTZcEWX33Vnz0alp4YXLrQ+foLYNSvbCQHGouIUaMfA25csBq4XqE5SdArLk/9jb
 BaCOLifsnEhui4tmyF9NNWmKTQHzWE/KodjtS2CYHRTbnimVJVJZSzbTuHYGRG93aFh7DTEppJy
 WJkmzsBmGIp2VrQJeXgS8b56neT0d5wm+q7M/SsL4ujetd2Y/f8H7OJd6M0l4ZbjTSH1TiReNip
 Xh4F2aW+/7dCQzZOIHTJ8RchzNIYYSiLV53557nmXCByicfuK/oFiKI9CvVy/vBUC3n9fDAA2xu
 xS4XuwcsQN8rk6CJYiMN2HK+YDpaiRojMjsXgIMPADEZOz85zQO0fTKLA25GGUxl4y43/8DyRSN
 S/I46WV/KSBFTexz1o7fIoifY6b490lhqcICcIFcHQOfyM76hbLMrrZnIzBEfJ2aC5Nh6Lh2YnO
 c7fdDq5tzyiURclHi/1FwqxtSoT6iAD0uzOFVT7JllSiQEk8BPI1O7hbFWwQ07VpKNcwg6tUwUr
 yd/LS8yicqzLPD0fpn1mkiBtMWQgrBYS3tXzA0U+DXsHNdg1f/BPh5fLnumT4gBHnEg15+t+Mko
 NQ7u3T4cj56iQf0QCBPDiaueglrBFfFS0waSbNxsKBmrGID5g8drHUbkQHueAXN+0dSf
X-Received: by 2002:a17:902:c404:b0:2e9:6b5b:3db6 with SMTP id
 d9443c01a7336-2f42c43e17fmr8373615ad.30.1796771104967; 
 Tue, 08 Dec 2026 15:05:04 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v6 53/68] net/sfc: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:37 -0800
Message-ID: <20261208230338.1352062-54-stephen@networkplumber.org>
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

sfc_kvarg_long_handler() only checked that strtol() consumed at least one
character, so trailing garbage such as "5abc" was accepted, and errno was
never checked, so an out of range value was silently taken as LONG_MAX or
LONG_MIN.

It did nothing beyond that conversion, so drop it and use the new
rte_kvargs_handle_long(). The callers keep their long variables and their
own range checks.

Also drop sfc_kvarg_bool_handler(), which has no callers, along with
sfc_kvarg_match_value() which only it used. Its word forms are the ones
rte_kvargs_handle_bool() now accepts for every driver.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/sfc/sfc.c        |  2 +-
 drivers/net/sfc/sfc_kvargs.c | 59 ------------------------------------
 drivers/net/sfc/sfc_kvargs.h |  4 ---
 drivers/net/sfc/sfc_port.c   |  2 +-
 4 files changed, 2 insertions(+), 65 deletions(-)

diff --git a/drivers/net/sfc/sfc.c b/drivers/net/sfc/sfc.c
index f13c5e2460..032ec71bab 100644
--- a/drivers/net/sfc/sfc.c
+++ b/drivers/net/sfc/sfc.c
@@ -1214,7 +1214,7 @@ sfc_kvarg_rxd_wait_timeout_ns(struct sfc_adapter *sa)
 	value = SFC_RXD_WAIT_TIMEOUT_NS_DEF;
 
 	rc = sfc_kvargs_process(sa, SFC_KVARG_RXD_WAIT_TIMEOUT_NS,
-				sfc_kvarg_long_handler, &value);
+				rte_kvargs_handle_long, &value);
 	if (rc != 0)
 		return rc;
 
diff --git a/drivers/net/sfc/sfc_kvargs.c b/drivers/net/sfc/sfc_kvargs.c
index eb36fa98ca..026ea7948c 100644
--- a/drivers/net/sfc/sfc_kvargs.c
+++ b/drivers/net/sfc/sfc_kvargs.c
@@ -7,9 +7,6 @@
  * for Solarflare) and Solarflare Communications, Inc.
  */
 
-#include <stdbool.h>
-#include <strings.h>
-
 #include <rte_devargs.h>
 #include <rte_kvargs.h>
 
@@ -50,19 +47,6 @@ sfc_kvargs_cleanup(struct sfc_adapter *sa)
 	rte_kvargs_free(sa->kvargs);
 }
 
-static int
-sfc_kvarg_match_value(const char *value, const char * const *values,
-		      unsigned int n_values)
-{
-	unsigned int i;
-
-	for (i = 0; i < n_values; ++i)
-		if (strcasecmp(value, values[i]) == 0)
-			return 1;
-
-	return 0;
-}
-
 int
 sfc_kvargs_process(struct sfc_adapter *sa, const char *key_match,
 		   arg_handler_t handler, void *opaque_arg)
@@ -83,49 +67,6 @@ sfc_kvargs_process_opt(struct sfc_adapter *sa, const char *key_match,
 	return -rte_kvargs_process_opt(sa->kvargs, key_match, handler, opaque_arg);
 }
 
-int
-sfc_kvarg_bool_handler(__rte_unused const char *key,
-		       const char *value_str, void *opaque)
-{
-	const char * const true_strs[] = {
-		"1", "y", "yes", "on", "true"
-	};
-	const char * const false_strs[] = {
-		"0", "n", "no", "off", "false"
-	};
-	bool *value = opaque;
-
-	if (sfc_kvarg_match_value(value_str, true_strs,
-				  RTE_DIM(true_strs)))
-		*value = true;
-	else if (sfc_kvarg_match_value(value_str, false_strs,
-				       RTE_DIM(false_strs)))
-		*value = false;
-	else
-		return -EINVAL;
-
-	return 0;
-}
-
-int
-sfc_kvarg_long_handler(__rte_unused const char *key,
-		       const char *value_str, void *opaque)
-{
-	long value;
-	char *endptr;
-
-	if (!opaque)
-		return -EINVAL;
-
-	value = strtol(value_str, &endptr, 0);
-	if (endptr == value_str)
-		return -EINVAL;
-
-	*(long *)opaque = value;
-
-	return 0;
-}
-
 int
 sfc_kvarg_string_handler(__rte_unused const char *key,
 			 const char *value_str, void *opaque)
diff --git a/drivers/net/sfc/sfc_kvargs.h b/drivers/net/sfc/sfc_kvargs.h
index 4dcc61e973..5a65d7a9ac 100644
--- a/drivers/net/sfc/sfc_kvargs.h
+++ b/drivers/net/sfc/sfc_kvargs.h
@@ -86,10 +86,6 @@ int sfc_kvargs_process(struct sfc_adapter *sa, const char *key_match,
 int sfc_kvargs_process_opt(struct sfc_adapter *sa, const char *key_match,
 			   arg_handler_t handler, void *opaque_arg);
 
-int sfc_kvarg_bool_handler(const char *key, const char *value_str,
-			   void *opaque);
-int sfc_kvarg_long_handler(const char *key, const char *value_str,
-			   void *opaque);
 int sfc_kvarg_string_handler(const char *key, const char *value_str,
 			     void *opaque);
 
diff --git a/drivers/net/sfc/sfc_port.c b/drivers/net/sfc/sfc_port.c
index d84648d454..1daaa2de7c 100644
--- a/drivers/net/sfc/sfc_port.c
+++ b/drivers/net/sfc/sfc_port.c
@@ -483,7 +483,7 @@ sfc_port_attach(struct sfc_adapter *sa)
 	kvarg_stats_update_period_ms = SFC_MAC_STATS_UPDATE_PERIOD_MS_DEF;
 
 	rc = sfc_kvargs_process(sa, SFC_KVARG_STATS_UPDATE_PERIOD_MS,
-				sfc_kvarg_long_handler,
+				rte_kvargs_handle_long,
 				&kvarg_stats_update_period_ms);
 	if ((rc == 0) &&
 	    ((kvarg_stats_update_period_ms < 0) ||
-- 
2.53.0


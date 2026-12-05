Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B41606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OW1Coj9s
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AD8842D92;
	Sat,  5 Dec 2026 07:26:45 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id E86A1427DF
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:38 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so1167494a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451997;
 x=1797056797; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=OW1Coj9sxwuCiHMBvKf7zqCykP5WMmtD15gRK1SZLgYHD+qwbyY9ws0voge6fte6gh
 3SMMi0aCLvZBtSGuiPmW6olAaLDJdXXnqLuK2Mod7DUP12VSBbtao3TM+aKcLAdzrrPV
 tIN2Ayimvs5Ecvn3MJPSNNVpcYTzP+Pm/VggOOlkGGR9GMFqqG1SNO+PVnyp7sNEjvsZ
 9kz2dHRW3M/cAro3Kg89SDFsIU4UpyJVuZk6H6n5EY6JltVNxnpEKvP9fqfOQuDpmJ29
 cpPs2wDYEm0eWm44iDE5sks/YDzO94u+ARjORPWDSWzuNlgSvtCutPM9PGG+KCOdLUZp
 JWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451997; x=1797056797;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=wxUUYfYmP7bqsnSkQAcPC43Xnc5DCVoV1OSMh9dEgNwI3tJdKixK0SkyQ2QN4sf6Yx
 Ec8gylGD9kXWnfsdhVi9HExN6WxR6M1nw5+j+ZfY1yRUo1V3NFbpcBstI8RADVke4WLe
 hREWHu/8RL1yGvS2oCcizmESpNul/17sXaEe7kK5UVoWpBxJXEdSAA9lPykZxBdZyPoU
 GLq8/oe9xQCfp0dSsQHg6KbybD6MZBNWGvkGZrwh/kwDdjykP0FYIgwQYE4CAx/kyT4c
 3HBsQLgAxFsJURiaC5SJAu2yq0IZWa0Dmu2fv9bLwPnpg5FAuq/QThJ2+5FhBmxYja+0
 +XiA==
X-Gm-Message-State: AB4q+uHPpIWQr6gEEosvQYothx3OHPnyqgsWTqfMAfB9S9/SCEN8ISZL
 hrIQA36vREBnNDd6w0eK9UEhmDT+QpgUyvt2TSQm0bx2OW4jkux5HA2UggM5m51deYYW9hPHC8L
 8n0Oj
X-Gm-Gg: AZFdTZcIqEqVhqGSRxey3pduurin8WJLFtfmEU7JhKjefFzOzTstLXipwjun/lqTg4Q
 7PwErNh4qqG98kJEhTZQbkc3QNuwCR0B/tgtk+xfN0zOyzkWXaQMEIRX20UF309PBNAAtM8NVPx
 BXSYFaQu2+PZep86PFlAieEFhdW7QOSU3hgEtxBfdv6J244fn7QnX4ueXpQo0lcQDTGKm1ezTEv
 65UQggG4bKaY0Wcsdxd0neAga5GeUd/Xlp1O4XLb36m1ANI/2cmGZU0dfkP11pQfqwiavNpS0F+
 qLRtTWCsslHrQ7qR+wx+2llnLF+7BXLqaijAPkZoQfu3v+2+O033JdmsepFMAcU53Q2HF2vgJMt
 Xf8oUvPBCsDhOGZQi94GD5tRDWlb2EJ1PWji5ZrVYpSj5DBGyabmfo01w9ljR93XpSd3Vdq3ifO
 z9R476x5wCNVb9jQBJHjUnHVXVBZAO0n/6Q+vLK/X2xGsb+mkN4mq3D8odptqYsb4mnXV0Rar9w
 94ievwUQp4EXH1QQdeU5XHgD9x/Et0wDBjdkkUKy8pbNF1Ps+bpgG92UGB05nwNwld+NfKS2G+/
 O/V5jR2V2mWK6lAc1FWH/Zx1HdkG9MA+dRGhQ+mTEGLgYvUFoiI1MYUv3KhbBIIPc/p/
X-Received: by 2002:a17:90b:5242:b0:3ad:a462:f07f with SMTP id
 98e67ed59e1d1-3b5e0697a0fmr4026819a91.45.1796451997398; 
 Fri, 04 Dec 2026 22:26:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:37 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v4 53/68] net/sfc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:30 -0800
Message-ID: <20261205062551.19553-54-stephen@networkplumber.org>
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


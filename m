Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4106606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FHo2Duz4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E216242E1D;
	Sat,  5 Dec 2026 21:53:29 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id CCF3042DDC
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:26 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1423499a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504005;
 x=1797108805; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=FHo2Duz4JyAtZlHA/gxCXG6XsBjc6nVckbJRwWJaSu8enDIuKgq2o79Nsj2CttRsDN
 SmN0zmLNF20ico4UsmwhnuysWOt3q/A64fcapi57T7Q/rdZBG/MjfrTpY4KbMCxhFkTm
 sDYjxGA089RqAmZ0v84NWxLk7I9IJo7ObhnoyRKSrw+Kk3wBL9f9uFesoSw0yPXW3CTU
 Lh5DvNrTRLYQSY1JCqgoyOSZMhULYAym3s2UwdxwE2dVe0/mvCSgOMABDxbGfugWrSxx
 6R2KCIHzsAhL8/IbMKe+lCGaF5NCR1sI8g+OsOhJ7roO1wVwEr1NGmBYzHNc1dCCIPQs
 I6Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504005; x=1797108805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=zz/K3FR+8NnVMcyXkKE/NjxXUF9vG/q7N1tTQNyJCSXD0Xy38ClxmkYGXaWbbBYAjc
 71AyGezl38gf+SSbtbbbhopbEL3scM28dgKg7Rx1j3g1Kyglr9viHnDT657gRWIi1YG0
 qyNBVgV18b1B/UhZEf/r3tOfRVnoBlv6E5zbpOyUhswrSJ03hQSqgXdFS173V7jz6jPJ
 SsBLqzWp6qivs43TtqYt5m49LQ4tY3ttKBgGzE59NnRON9eT4atovvjzwb7BqRHGiXe4
 jXOKRKaJdpsc2rm8zhdEmY5M/hzPiLOdIsbOcFYtlEsiSyKRg26C4YH57Nr9v9yQPPRr
 gZGg==
X-Gm-Message-State: AB4q+uFgghZCj4uj/LoKm+wghcAoz0+sIdjgSCGc5OLh3j1prSf22o1p
 8Uj9KfS6QTFnWHQnxAq6yVHhujSkoq3q1d0BxNBPSRjH/4uHjxJTcP39GpyQElszkCzQxUpTQ9J
 mMLMjwq8=
X-Gm-Gg: AZFdTZe/BQQN/xrbUz2kvj2hgkObvBQJl9eipgktjw5pQyWLGTMFp2JBFWi+ErtRLTy
 aEdINFff6BBaA1VbX0DxvJ1BIaY6kA1okNI70sUxYc+90n8+0L/IESBSZrOncPgPO9M6t29krit
 ul/mf0Esgfe7qWwnyTc+ogo9mM4bmm68zKmetSGI1UaqbFlDMINf3HLoEzyM4BEcYRKsku2uC5a
 U7Lp5FIm8dAkz5bkg6Hz7AfqLVN3vHsIsB5TXkbMjPj6kN3xWChk2splcaa7n2vwy5pL0U4W34h
 X2Rv9Ue0lhH4s8UtBNzKrryX89IMrxAbRcnDvzstDQTxOD9UjLy6h5fWHuZlOvWxTLPoeerSFYV
 VLqUckKH+P9CPqg7wwYq0PjgQ/C+iO8bTDvNec7vdtbrgjVkpvIlCp28Lauw9uKhEBxYKfHN0BF
 YLnHdJICSL9ATWKw05pr0D1Ln873gUqF1JU68wMX4hGbCexC8EtRngbcvvY/cndBF7zvGPYuQXP
 sBQfEGTM4G2v2vq1FVynlvPduyGQ0FkpfiZDJXpOO/EC3S1zR0foYxfbUdtlUWXrSJAKce6uryc
 UBTKqd2ITdsigw0x6PrbKJkPNjJiaAoNFyZvgECpT38z0TlTyQ8S63IrJOJ5+NqBslys
X-Received: by 2002:a17:90b:1641:b0:3b4:1926:9eb5 with SMTP id
 98e67ed59e1d1-3b5e0600a2bmr5070326a91.10.1796504005347; 
 Sat, 05 Dec 2026 12:53:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v5 53/68] net/sfc: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:24 -0800
Message-ID: <20261205205221.1131118-54-stephen@networkplumber.org>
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


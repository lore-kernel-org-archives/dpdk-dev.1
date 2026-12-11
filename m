Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65568606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X2lrGGu9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3DFC242FE7;
	Fri, 11 Dec 2026 19:49:30 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 9BE1542F4D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:18 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso581433b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014957;
 x=1797619757; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=X2lrGGu9TpjJlanR6BqykeUZeeyYr06jE97B9g1cr+GOqES/weoZGOm0iLUcmwJjCX
 jHJ9NEja37CqksbJQX5UKd2msuuWC3+HQA10p3SajreVqUxL8Yte65yHcpgUx6YIUPNI
 MQA4ztkhkdqOqjRGEQ+tdvfLIm/92xnOtPZVYdr0z0MUYrVVmUUhxqEp9ldtIC+Qkc3J
 6uBBhMPl8OgxJhIgZ5mu7rX+I/kv3KDhmIpPydt09dejsb5MnWWQyFd6S17YxtRasnq1
 rjvuNWZNmWkjhxnGyenCi10+Qm7r4zGITmEPA+zfSL5kz0YjHhz+om0TMHr6BXO4XzWF
 Ma0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014957; x=1797619757;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5lVC1SS/cdI/RiIW7IOKhYqMkFlXAgIZw+yqdZB4TQ=;
 b=b6rHf4X+oYTU5vSk1y+0PQlhGKOyPEYw0WpiHW19HlMBGUsK8UMWN5k79k6j1NXjCW
 SArbrpviqnuLtHGOS9PLTD/rMaL5LrUMDKj+ZUCfpUTce56Ww4Urr1SQH67BXRKu3/W8
 8143pMY+FHEk0qLOvsbx9Vf4fU/s4nzALdLh/y6MyyLVZkI6ltjEeOAUY/A5BbLFWCWM
 7Z185K1AjzzTp9GYM4IsLei25l/5MF48dMqAx/bMTkdLHCJE+RjNIRno8P9EiWlIqylz
 pY27q9+3G1DBYYWYjaRssHXtFEAQt7Fk3XX0qx8f2IFRXUHC1gUwSZQ+Ev6cu6bt3VZ4
 zdJQ==
X-Gm-Message-State: AB4q+uFpoCeFckBT6jm7PDcXtfA38gXyK+7sE5pG7R24T8D75lXAI47e
 WbUr6sejxMMRo0sQABIvQ35eNaEH+m4UKeQM2OwNLV30rDgQ5GLg6MQFBfV8T3rtZvXEoY8ulZW
 tEhKLY9w=
X-Gm-Gg: AZFdTZcBAP0CqWFfoKONmWxxKuIIv4qajbdSGEWOyyDLWIipY+bvS3m5BWMUW0V54J7
 An5kdtUrkOyA5DcA1fVVI9NBsm3n15TJklI/BNg/QiEkir9nvfF3KiQ4hjQ1Oep+9BiO+7Vo8xI
 0ZgMkws/6GrgmeMXgFIySNlmaubdzINiD5B/I27Mic+6HnHN5ugVdL3lpzY5WXA9HRe6RKqxtmo
 QAVADOhh+3haaO83iG8VP3xdR5v8Fh8H9p1CcZ2fTow478wyiN7kjU7N/VnjG3pOXgQi6ZisTnx
 02Ut5vlQRDw2jjcxJxlMxOOzbvXqmWgSBYJf7bLBznOuPXL7sBWGf0ft0AMwQRRD4CRHUthexqx
 8onqttDWqk/LG2VE1zp0OlTmLR0xzQcBAoYaTdZ1bfewUMqbtZdL7IPzGV51vXYW20PHvnJup8T
 Gg77Odoq3VzuXFCVwBRa//zkExrnmPA86HHhJsdUXjRAMzlChVpdzYOKU6GaoL2Jq/XDKMh1613
 2iDgnZHhl1gC5l5BeOZWGI8PegsgudkLWRv59JT5x2EoMvHy/66fbRIsqH3TAQfT+vYdZHB3jeh
 qx6/eTyB7qlTTY+8wxQxTFVFa2iWoFsEYIVm9Bv/YL8XH6RAnL/EbA8s4JSV6gdj6Km7dQ==
X-Received: by 2002:a05:6a00:3e0e:b0:8df:f722:c19a with SMTP id
 d2e1a72fcca58-8e7c8e47e07mr3661226b3a.52.1797014957115; 
 Fri, 11 Dec 2026 10:49:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v7 54/69] net/sfc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:09 -0800
Message-ID: <20261211184829.1063545-55-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3B3606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cXD14rBz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 52AF842E9B;
	Fri, 11 Dec 2026 19:48:55 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 286BC42E70
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:48 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8e9316550d7so84573b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014927;
 x=1797619727; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=cXD14rBz2QftkYO3LTSx2PsPpVaYPMRqBgCLyfx6g7wNhCYn1BS4PVLB0deWkMO1rC
 RyrcSpf+i7buBWjVkb3wNhrl7CzG3f78jI5LtgWUqZHLMTY6xxT9cj+KwAufdQSSNQ33
 l0W28RV9raaMIWyKJEnRm5zNhAd0z68HiiEmAHe3wxjQdk08u+UwhT6ybQBOGRCTJBkX
 ZRtMuae8ZnieFQC97ihkjS0xHDyaEdZNCoVzHIbOkcPEL8AJ4zdYuRDkXlt8JvVcN3PR
 qsl+VTuB9dMy7/aluEmoy1I9oN1mFyLiF+Pu5xO4baeM9hDPBioOeg388QxidxnyD+Ie
 2WTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014927; x=1797619727;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=0rhalq3JYLnrKt3cJlKrXbxegJDMWVkoN8vFWeHQv2SRPJhzlqT1spgr0NyVGCwwEh
 /Am/ltyGSSXX6tP754EnOoy2fsADV0jt6/dY+mFZVsgNQw51BiDQ8/ZcVb03mIyk9i87
 14t5M6I+LVBXn6IeuBR5GOo8DeSjGIyU//3Alv9ziiJ/jMt52xNyncumEP/rdNsD5kCn
 IVYenN2JPC/PhsxdegqNc/+JxLIDuk7vEgufH6QSeqib1sEyU7Wo4rqc95HIKHV7XJml
 LgiTltJZ4dqFJQuT7o3nX8ilkQRAsr7H526JWkwQpEccMmEnbC2Z1fgDoyew5qsxvI5q
 io0w==
X-Gm-Message-State: AB4q+uEFrW1zTi2mBjuX3q3Q7+l0KwiNrc6kCDKkdJ2nXu3Phec3fJbg
 zqTkaH6q9Efr3lAvMFSp8VBlpD7b+HET4k1iVYL+Y13xsmUu6A3OlQHJyocFY06gVjB6V9PaXmP
 aHQK34xA=
X-Gm-Gg: AZFdTZdR6VNvUeIzaEr6fSGeWPr17eGhk2ucGFR/E9XuTwBxkRneKPep1IRypWAa2gz
 sN4R/4g9UZSw4diPKmOQfOJhOL6emLzVb7ajOwlNuMlE02/bmOyc/djNn6118MW4s1H+Py1wEpY
 +L0Zzhowq5abhiUjQxESrPhKukEPavug/HuLGzizRZkcEnQFPjBy+WOWZlT/ST+QliZJMaQhWUX
 WxIYgPPT8+NjIx0BOIgCixBMJyLJjnEoeNmbnYmyvSTDcffNLeNcy/ORctqH73Z6lhPCpYAhYf/
 wD0IKaU/LoMj0R8JvncDqhNfi9tv0Uw0yDpjYGKrc4FrDjlP1CkCshYrfpQ1Kmzhg1ccV8UY576
 XeRrnvPyZNGObu9YC1LUXm+sVip9Jrf1hO8qZwYR1iG0Vd9EVSiDm4lShxV82VDzuqKOfBsxUCj
 0SO7N+mco7hIjpcNP+FIEShkbSF/ZO1aVb5bD7v6VMNRSZr4GNZullSXnUFs5ytzGSaQhJ7t12h
 x7mhi97bhekBnjOi8aJSxxyl4N5RFX8wUuyz4aORUKcqf/FNkJOScKTadavpIW91v90UwcNt+KH
 wg4qSQhIgNv6xg0w/iiAYYe+n87M9m3Hh5JVMW+17/2fRzGLiphYFCzwyIxqveeUXm9w
X-Received: by 2002:a05:6a00:10d2:b0:898:9b2:605b with SMTP id
 d2e1a72fcca58-8e7c6112dbcmr3946624b3a.56.1797014926590; 
 Fri, 11 Dec 2026 10:48:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Subject: [PATCH v7 17/69] net/softnic: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:32 -0800
Message-ID: <20261211184829.1063545-18-stephen@networkplumber.org>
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

get_uint32() and get_uint16() check neither errno nor the end pointer,
so a malformed value is silently taken as zero and an out of range one
is truncated into the target.

The service cores argument is only ever tested for truth, so make it a
bool. It was declared int but written through a uint32_t pointer.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/softnic/rte_eth_softnic.c         | 30 +++----------------
 .../net/softnic/rte_eth_softnic_internals.h   |  3 +-
 2 files changed, 6 insertions(+), 27 deletions(-)

diff --git a/drivers/net/softnic/rte_eth_softnic.c b/drivers/net/softnic/rte_eth_softnic.c
index 868e194509..81688d1dcf 100644
--- a/drivers/net/softnic/rte_eth_softnic.c
+++ b/drivers/net/softnic/rte_eth_softnic.c
@@ -344,28 +344,6 @@ get_string(const char *key __rte_unused, const char *value, void *extra_args)
 	return 0;
 }
 
-static int
-get_uint32(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	if (!value || !extra_args)
-		return -EINVAL;
-
-	*(uint32_t *)extra_args = strtoull(value, NULL, 0);
-
-	return 0;
-}
-
-static int
-get_uint16(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	if (!value || !extra_args)
-		return -EINVAL;
-
-	*(uint16_t *)extra_args = strtoull(value, NULL, 0);
-
-	return 0;
-}
-
 static int
 pmd_parse_args(struct pmd_params *p, const char *params)
 {
@@ -412,7 +390,7 @@ pmd_parse_args(struct pmd_params *p, const char *params)
 	/* Connection listening port (optional) */
 	if (rte_kvargs_count(kvlist, PMD_PARAM_CONN_PORT) == 1) {
 		ret = rte_kvargs_process(kvlist, PMD_PARAM_CONN_PORT,
-			&get_uint16, &p->conn_port);
+			rte_kvargs_handle_u16, &p->conn_port);
 		if (ret < 0)
 			goto out_free;
 	}
@@ -420,15 +398,15 @@ pmd_parse_args(struct pmd_params *p, const char *params)
 	/* CPU ID (optional) */
 	if (rte_kvargs_count(kvlist, PMD_PARAM_CPU_ID) == 1) {
 		ret = rte_kvargs_process(kvlist, PMD_PARAM_CPU_ID,
-			&get_uint32, &p->cpu_id);
+			rte_kvargs_handle_u32, &p->cpu_id);
 		if (ret < 0)
 			goto out_free;
 	}
 
 	/* Service cores (optional) */
 	if (rte_kvargs_count(kvlist, PMD_PARAM_SC) == 1) {
-		ret = rte_kvargs_process(kvlist, PMD_PARAM_SC,
-			&get_uint32, &p->sc);
+		ret = rte_kvargs_process_opt(kvlist, PMD_PARAM_SC,
+			rte_kvargs_handle_bool, &p->sc);
 		if (ret < 0)
 			goto out_free;
 	}
diff --git a/drivers/net/softnic/rte_eth_softnic_internals.h b/drivers/net/softnic/rte_eth_softnic_internals.h
index d3975dad10..a1f309afb1 100644
--- a/drivers/net/softnic/rte_eth_softnic_internals.h
+++ b/drivers/net/softnic/rte_eth_softnic_internals.h
@@ -5,6 +5,7 @@
 #ifndef __INCLUDE_RTE_ETH_SOFTNIC_INTERNALS_H__
 #define __INCLUDE_RTE_ETH_SOFTNIC_INTERNALS_H__
 
+#include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
 #include <sys/queue.h>
@@ -34,7 +35,7 @@ struct pmd_params {
 	char firmware[SOFTNIC_PATH_MAX];
 	uint16_t conn_port;
 	uint32_t cpu_id;
-	int sc; /**< Service cores. */
+	bool sc; /**< Service cores. */
 };
 
 /**
-- 
2.53.0


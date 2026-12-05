Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E238606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fs2Gchyx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E6150410FC;
	Sat,  5 Dec 2026 21:52:47 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 9B47340EDF
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:45 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cdab938dc83so821202a12.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503964;
 x=1797108764; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=fs2Gchyx9tFAUGnwldaI18X+zZWyaxfkr2e/nDJK5XT7NFP/oXLjMkKLPSzyYkUESX
 hCBjY+OUfNpwbBIWoGBCIAbfZg3NQvS1l/PjI7lYq4m8rWJqtKDC0xsBV25QZRcs6tJq
 J3jcwlFCnm37pqKrZ8khRfvrjd4XJraa9nbqFZoYigXg0DCQKVqnxQPnG54N6WQQgd+J
 2gtmFvgFteme4Nb75vE+ARwtLywom9GefA+jeB4BrqqA5hnDmGjLKRYSL2adbimSocsS
 Ikn7J5W3+QkGjF5mK/zi6NYwtsLB6ViqisOHlt74Yg7HC3O7dg7uV9UrDxfReWUy5GcN
 Bgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503964; x=1797108764;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=JiHVU4yBDIP4gykaxI3H8g9UFAHz/UBxJPRpkxHQWDYeblTcwYJxuRUT5oZpj51K+L
 0DDtm0vM7P8QUhTCZ5K4EcZ88tmCvWtZFTQDJwM6OD428EG8apW2laQ99Len3VoeWGrN
 psfnWNiPXRkgtPcAnE00yKE8L3eaT4rPGUh1YRnLFJkRCq4SoU1K5wFwciZX0JDXnCzh
 DGlxfycXyjyuvWR3Nmie5yaxRAfYx0VX9EXCZT6w6Y7mBezzD0dnqbkfQda48x1JbXlf
 RLnm1hn+de1tgaV/xNoMd1j7iOYHUSbeyP45XlD3OKi/awzfcf53Y0HuGKJJPZIWbq4w
 HY8g==
X-Gm-Message-State: AB4q+uGDLfKCtsRTtUXvMVAULNzFDSiAbLiP145ZdFgXPg0dVzK4VNOu
 pvpYmPnl8i7SRR7q5j6ntGu0JiDk/6fbtNpqq7AeETphw9qsZw77KEVtgZyfQBAppMqFz4H0j6m
 U7fgtjuQ=
X-Gm-Gg: AZFdTZe5tv+sTMhWDmmMVy6q3xSF8Ut7uDVaGzkZQh+6jDev37iCctO2jOxFdcYYX1a
 duPporUL+DuS+jfE2HjoAX6ojB0GXxxtPpTDfSwl5BaJSTFicg2Rk502XX4NhXcoThuIEBrTF9Y
 Rf8O3Nn6zampU8FX/iksRNyo/KldlHbIunnXn/gARMIQZXDCu3VCOvma/kUASQm1QmUEscWOlmU
 LD7RyTVs4kwkLpaUhEoLW7tTE07cS95/Ykv0hoI2Tivl/ajaF/UHeoeTAsRF8bF5V69b/GhcdUx
 ewwwuCOLKmu8H9eNkcEUhOfDrL5kGWd2y4d+ILJ0PZiPpoaPQXjI4G5yPv4ZbXCxcPaFMa+HQbA
 DTUp+TBGjP83YjN28vTZtsV+wZUZD/Qoif/NA4JANqoYRdZwj9V+d6UnZbE/7vwvjBzlo7GlpUI
 YsCf1ZcAHIw/84gLrLRi58Bc2pk65G31rLK4/3Z8GaIMCB1zeud+37uL8ZSya26EcK2geFkX87Y
 sKwUbW96aU6M883+mQLlzwQ/OdI8dzk4zCQXbKfws0XnRj2DaLiZFd7MMYKL2jyW9IKx24oiCzR
 DFN2UTJuK5/GIoAYtRRFBrujvKGzKvk7K6EPU2LOKZrUWMsYPQXNjITkrk+CknlFpWIt
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id
 98e67ed59e1d1-3b5e06075cbmr5398886a91.34.1796503964106; 
 Sat, 05 Dec 2026 12:52:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Subject: [PATCH v5 16/68] net/softnic: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:47 -0800
Message-ID: <20261205205221.1131118-17-stephen@networkplumber.org>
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


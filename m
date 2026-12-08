Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3359606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W6WJ5Rbi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AFC9B42D26;
	Wed,  9 Dec 2026 00:04:17 +0100 (CET)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 0DE1942D0C
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:16 +0100 (CET)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so3234115ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771054;
 x=1797375854; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=W6WJ5RbiIcxqZ43LsotTzOEHX+JkonW1wyUoebgheKTg7qIRiU0ufQWJijyjubbFrO
 EE6ntmGopZ/xLmnogPoLoTZIcOmkWNQfLgdDQYTBkkJZlGetTdd1dAnMVdtCD7VnRR0D
 1BGlWKh3tNBdXaVGxdHQpThIaA0USh7iqRJNbrfSdnkTL2jOT0HN5uWdj/RNiLZtJdKP
 V2xHuiKGadhQi/HU5SP/wm3/wyjAbpWK6G0NZ3DDTidZNfHMoJ4XWvpLbSolRiLU0vnZ
 3yldjmJp+nllEAkGA4ySxnICk2yf0nEbVwHVpLKjYJPoc9L0u1/Ce9znl/Zl+7jJEocZ
 dMEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771054; x=1797375854;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=ORuN2tjEaRkEIiC9sFvLROkUcRyaFhBerPkAFXPRSpOJLsVGhb045G28WogPirwIJS
 RyOCUetst41kzrCbdwEVwuPNrA/jFql7WAnbmXuZMqR7BQpB7oqTs+w8igsdAUom4bjP
 0UnIuecYbNjyPQFa77gScWo6EJClz33QLLOsgbg07waZvsYzWcdHRg7EqH5dIjqZZGdn
 Z0iGXtc/xVF5cLbbZNU5kV5Ad6sYJ9s+H5FTCbT7G+i1T6KXKBRITcwzC3e2CAquDxA5
 fqsd+mQqz0haUsLoytetCxKe2+UAX0ocYpR2DRaBeNXMGHTIYe8MTfWKs78CmqXfwWAu
 1u3Q==
X-Gm-Message-State: AB4q+uHFpOAVzoShN/baYeOeDJHWtH/PqSOgn4tzGoJ4lZ4+70ioGd0J
 nBJVNRsoa2z2yaJ7lN1uBU4j6pHUi0JRc+bxftHN1AI63mYDhqa1bjtqb/eHhMI6F/RTNLc8XOn
 QSVbw5OE=
X-Gm-Gg: AZFdTZdJOaL+MXn3WqxxOC/0QpzeOesjJ4Uua1iwVbSvcSLq3wWToyN5oJz0p8ZEMs7
 gUhG2xmLcpwOADObI4w11/jie2O2hycNqQRZR2nCV1yFgx9Bz6Aiu2DucJdezh7sE0ikHwMuZDp
 /o/hN5xScPjMMfkeW5/HqUuXSSycOJTASW5wDOfnxZVeJDdLkMU/eNDzkoTnUHxNlchFzCWjFwo
 KFbRgI5op6J4LE5Bn+Cgx3MmthBPdJXWT/V7FBhfgiaDCc97tdD7VyIEfjs+1h4F8//1OxEntMF
 73/AAM93jAd+siVY83Ei0mH/WxW8AVe6pOmE32QF0V1GkWdUDh6ik0VhxvI2d7KIGKTd7gOEaIJ
 E0wI9leEU6ltTfo3LuNnBg2JvpNbCGTU84jeVMZxmMHhVoGSV2t9p58f9kz/QmsiTNdJ5Noy44k
 xbAvwWTJZUwpjY5iuYMCLCKwLByoILvFUWieE1t3keosIhUjSqCkJf/3smWSDx//yKcS6Rte03E
 TokFJFA7ylCUV+1VjbupptZl5Qjrzo53YiFWfMYEtyaFqdVlPe3aX/eQ3Dd9dFPUc1mc8N3EBAR
 qQzkZgNm0k9sjuohIyfgsD2klZ1gY1yUSpe9ddiD5VMMjCa54fSGAFhXWKYs9jbBC9gXLIavSZM
 Hvj6wsalrJmRHRQ==
X-Received: by 2002:a17:902:e54e:b0:2ea:e084:332a with SMTP id
 d9443c01a7336-2f42c55432cmr8524085ad.56.1796771054621; 
 Tue, 08 Dec 2026 15:04:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Subject: [PATCH v6 16/68] net/softnic: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:00 -0800
Message-ID: <20261208230338.1352062-17-stephen@networkplumber.org>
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


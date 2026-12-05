Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76B7606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fPtJqvy6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 514E940EF1;
	Sat,  5 Dec 2026 07:26:12 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 15CF340E5A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:08 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so1175947a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451966;
 x=1797056766; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=fPtJqvy6O5YuaGF9FO7Aer4i1FxTxu4c37Jq16PnkH6igSSSxb9lTO2Ec2W8Yg2Ofg
 251ReZJSqZlaxmvt50VOAwrWvAQ8mb/2inmTHEsSrtolLvMRelqCvGyXzyKaYnker8Nr
 LDyh7p+ExFNILdoHZ8wWsO++dc99w0UrdgMdwjVAd6VaSkQyvsdPKfsB4KO4vMRoIpWX
 +8cYLUfMpMmJ75Pl+ykXJtYxoomn1R9tcOs1j8XXObqM0wrkeAUBxpQVteDGbXdijP+w
 CoLVpMXYJIC+F8r0AWL0jrm640/bLNAKZWzirOiZbkcJdhmCZFX2PJoPaXH5i8hJJIor
 y6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451966; x=1797056766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3yXRH9gAqEJW3IPR0K2qKQbXFFTby7VEkIyx95jLSbE=;
 b=BkhqjHTNj8jJ2xeIWWw5Mqi4fBaAFw7KJnHD9mZXEU19LYcHV5PYHskBxUmpl4eMIJ
 WAk41Wr//ScGdAHz7k1y1HJiUpzTQ/eXis+7uTBQFLvrML/asz92MWj64yNgGlWM9H1M
 Y2n/1/jLWijDQ0Cp8bAxm0AGWANLbteXoU/qEm0xwL55Uax083MfYwNaXIgxTxaKhGmZ
 WhI3Z3eM/KBIOHMcYKoTbfz5MQ1pEG2SDWN1CMpxYC6cStwR6jjH4eFhYEqmb9WPjuhB
 t7W0CU7QntCvEaVOjPU6FFBjIwZt10KrW1/QGgVyNn0DqY/q8mrL6sf93B+QNWMvJn6X
 ze0g==
X-Gm-Message-State: AB4q+uEqQws6cG0HNbZi3hPeLqi9OgpxYXAC7eiGVlC/lLykClycnwta
 84qQL3ywFnIkJY17InaCzEDf/LJXpajMMqgQTcIHdvymZxaNKoSTb6Dg/dAVbisBu/HWgNthYcw
 DxvNh
X-Gm-Gg: AZFdTZfcuxYwNNCZidljlGotI4wSLwOaN0WYzwFNZN7iq06jZx+/HIojBVtBPhMgreC
 0uBaUeNwVHCAFeKS6F/CLF4iqSHPljweXn4yYIEz+ZF52XcG2OpzxZg+QD/01zLo1/QsaM4tOnf
 DX4dQy/2lCz1e/ThKk7PxC2llz45xlULzfbegBbyVUZdE9/ObQQV/aCsK+0jN6GmKFEvmDRUYKm
 4Xbo+kjEdlPE0YjmTepVsaJEAbI6KMGoL2tV7OoJrAirBXhcBQwQkLD6SNEcRAqOTxwXwdhAL/y
 M7oVreS8off0nik5T51oiq24cbLotTNjjlKv2qvxMj1xflywrYwGXWBNDJB9/68QzvZMrsWRA3f
 b6k+Dp5sOsd4GmY82987qf3cfCO7AGYF2nyl9+zmXs37wE9gQgOaGKDohCypGLuE25Bh5OvQbMZ
 H5vJNPJndCz4TWL2n6/Km0jf7EM6gHJF0HNfOVn5En6EgLb08VOM0UUTFfEenpAQinzwU5ryNhE
 I7igfU1N8jDCX+PFCPdbNNkTYPpsnD6l2ZLqk2Bwoof4ARlwuuNN2Qk62yIc/buTizX7YRdARcs
 WXENhKcitUeGgp20HkZLPX9+vQR4wFV2I56sW7+UlhBWFjpaEDGs7sWS1Hv4GbJO/oa1
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id
 98e67ed59e1d1-3b5e0630aa1mr2533391a91.18.1796451966560; 
 Fri, 04 Dec 2026 22:26:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Subject: [PATCH v4 16/68] net/softnic: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:53 -0800
Message-ID: <20261205062551.19553-17-stephen@networkplumber.org>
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


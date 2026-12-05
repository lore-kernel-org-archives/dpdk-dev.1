Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED034606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ke2zPlqf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0545C427AB;
	Sat,  5 Dec 2026 07:26:30 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 9287C42789
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:23 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so1130930a91.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451982;
 x=1797056782; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=Ke2zPlqf5V7xQeVfmd5n/4A7HtEmQ86JJ4a6Q/wVkkAAd2Mf7JsExYYbmAmEeTttrZ
 YBGgYOVhssRFkFM7mbu92gp9RXCSVakEu598GWYgY7l0sQdPL2vK6sZ0y2VaUTA52Eq6
 7BhVdFKA5Lvj1Jhn3FfX2LDvt+4QkFm8mZiE69SrD6zhNocDWRTOL2Laa+lv4UaWy2P/
 SO41Ohiif3ad2j1TpLndH0Pg7lk2rETD6OGXsf1IBxf+zI8fMF1H3+CwmiE+5pH38JRM
 HEbXLSjXY+4L6Glb2ubMwlyViIK7hUDJcFhDiORi041Jqd8TNpSdTCxMQJBsVH4YkdGk
 n4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451982; x=1797056782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=vTKVqcktdPL5StUiuS311/9RqZDVDaoZjBzoaX5Xo1Qd5y8NxNLpsMHLSs5ByRelR/
 b7aQZUSsXP+F4yLZaueLVPsdaRqObpXKXdDTDFbW+3sqFDMz28sdqjg6VLhtJvPbkj8U
 Tvj0eaHIBSCEwqDhKaWngTVBoVNVTw94yHYwdm3TuAJPdJU+XVFv6eLnj17jo3thwhA+
 ir832RnAjaXe2BJNXCjLiGnlgEsedipqyPSqITMssTwS9A+WQ/HMRAy0wx+UhXDoTTVz
 fVz6TGHQc+/P6stWCKob/7n4ySncNpbflqyUz6qpNVfduuyV8UfRuTJFJLlld9JY5RVi
 Z4vg==
X-Gm-Message-State: AB4q+uHX5C/SRGLHmtPMX7CO5SF4ZWOeh6SU8CkjMAfmPU3OI0CrV+Yq
 3vEa8J7ruP209YKBOQWJcnN4GBQr567vgjmMMAFvP6+HZ1AIuxtdQWPEkf2ktBCEj5jPXYK4xC2
 Gn3mDpHE=
X-Gm-Gg: AZFdTZdN4g0mbAwHDz7eCk1PP9++8tgmjzAhthg0llz4db3cuWAUQnkNwhbQvnIGyYz
 DTiSO8HgsE0kgHaCboq5Y11qWIxKh/66A0U7i+1PhRrIlfJwxht6LJKIxnl2Go8a/R38FXwd2EO
 7luZw3Ytn7hMrVtKzTr3VubvAM2Mz0KndO3oDnThcCdXk0Ygebp8N82IGe8P7cSlKbuFkc54Ivc
 yVmxnSNHB/fuM2xZsDNygANQg8HBN43LaCEbpRua0LQatDWxPIor6Ssob/SKsmHYmxNvsDh5Lvr
 UNqfhsG59akRxZA/aRQRHY2QFvPwWbkJons8m3pBOj6diF9THxGuTqpe8UYp4C5zs7JeEPe4Hg6
 cBbHWRD4ojNNtrZ5RmTRo7HDHHlWlixs4OW603+mo64sogci9VTWxoN2b4bzKBVnquEgPpAB8gE
 7CIOtkDiPPHuurRyPKEdo5GE/HqFNQJWfbytDLK5dsoq1HfhcYseEk1rz6WqsyNZ3yp1jlR/7dB
 e4/lx97xsChJov9p8BteW37cn4WQTehx0ocThCpUZ+PG1l0yXCNHAS78qW7QszWxPXaXrxJeanB
 hgDQ6beeFTcsBDEB4g34JCfmQmIalDk+d6pDCxd0DR1PvjYNqEKaTPAKUNicpWrrUFvcWTKOu+q
 V5cjlv5OV+jlymQ==
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id
 98e67ed59e1d1-3b5f366c483mr2118294a91.51.1796451982013; 
 Fri, 04 Dec 2026 22:26:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v4 35/68] net/cpfl: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:12 -0800
Message-ID: <20261205062551.19553-36-stephen@networkplumber.org>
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

parse_bool() only tested errno for ERANGE and ignored the end pointer,
so "1junk" was accepted.

The handler did nothing else beyond a range checked store of a boolean,
so drop it and pass rte_kvargs_handle_bool() directly, which also
accepts the usual spellings such as "on" and "true".

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index fd84d9b21e..856a682778 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <rte_atomic.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_malloc.h>
@@ -1544,27 +1545,6 @@ parse_vport(const char *key, const char *value, void *args)
 	return 0;
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	bool *i = args;
-	char *end;
-	int num;
-
-	errno = 0;
-
-	num = strtoul(value, &end, 10);
-
-	if (errno == ERANGE || (num != 0 && num != 1)) {
-		PMD_INIT_LOG(ERR, "invalid value:\"%s\" for key:\"%s\", value must be 0 or 1",
-			value, key);
-		return -EINVAL;
-	}
-
-	*i = (num == 1);
-	return 0;
-}
-
 static int
 enlist(uint16_t *list, uint16_t *len_list, const uint16_t max_list, uint16_t val)
 {
@@ -1742,12 +1722,12 @@ cpfl_parse_devargs(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *adap
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_TX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_TX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_tx_singleq);
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_RX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_RX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_rx_singleq);
 	if (ret != 0)
 		goto fail;
-- 
2.53.0


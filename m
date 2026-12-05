Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BE4606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gemgvkJf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F02C3427DC;
	Sat,  5 Dec 2026 21:53:09 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 6BF6A427DC
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:06 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1222493a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503985;
 x=1797108785; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=gemgvkJf9lOVTGuOUSqcjwHoyHVGlHPekewrvEIQ4rXVhTZUmnkOz80E0/GIDlZpus
 MXAP5+G9nzgiQ6BOYcxcIodtFKceZX3DKXyFtFH1bniLdYUzNGHtSlBbFsELm8LvcjTa
 TwnPKDmPd1dSYbO9iMr/ynTlLczEQCc3T/nry/KnfYYKZvOJG96SCGN4Nbm6M0rJLgca
 1lRYPTdzdkDjb3W2NUVGvSWQrcL1e7aMSs6ZB01Wcggr5IC7yYsaY34GVd6iu3jQ/sTi
 1ymBZy1m8B94LGycSeio3Bol4Uceo43mDv/gfeIzNy2KU4Ig8sPG//JJGmgHNjqrIKY9
 vqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503985; x=1797108785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=N/AbxG6yc0x1CmCBvB8SlR7F2uLaLJ6e3Tj04BuDUv2uN6KCCX4H8s2tWlCNcp60+I
 RdHN0JaTqq9psuKCIxfp96KKg4w79A/gehXboPubYNaLC5+R7lFEuJLq49xL1CBmi9tT
 Ezy2p0LXwOftFyG1YBqglFur5XjGU/ri7zjiiMeMDo/Qd6XXzmE69Ee9NOEzyhUaHlrX
 UK2vOiQDnJSiRBZFBn/X1i8iXoLvPpys4WmzQuIkrq64K6A27TGszElPzBiElVY4xZuJ
 5xw9258hZnqU3k7oMIITurrrYHu7LNOWGSZeiOY7fFDZk6Y+FQWjZEnoaf0rbbnxWhhf
 qcFw==
X-Gm-Message-State: AB4q+uGKFw/FG0b1j0xWWFSiplrEEcWspg/Y6z2QbliHoyXzPd4PEXkt
 jKW/iExwlRcjIuOIVGyM6hWc114y0Z+2GU88vH57K69p1t3NaznRlVXtN0uUeZQgBWCvvX1hXff
 pP6QlF8M=
X-Gm-Gg: AZFdTZc6TAs+5sSPy33OqvQmUVv/y6si06UvOKZ5ZuIeadppuvCaRJyQtYt184EFvLs
 FoUDNkAwDs5lLx2aHgZnO1DEghb21tNqOa9uq8dMtvm+Hk0RrMS+pdSOIkYqdwB6yua+XUM1ReP
 VATFBZ3F3YY2ixJaGs39gz9F1ZedcXbHYTII6xDEKHLj5hgOSF8bzmdMgvqxagpG6j1tDVwS4SX
 4dAmh74S4LfD66dWMBRFJ+3NEfhJ0bLNejwatcV769t0tGV7XP1Ai+dyYVSO7MfUMct7L7knQmB
 vBoNIqoWW85nKlP7GtOWq7Hc4JEv/wQVbh6DWh0AeKzyX6GSmtRH3AIRQLTJYBN1T5Xf/MJodzk
 hKYJAmGzSDW4yIGzEDHA9hb7UUUa1SnMlkka9HZZd+xub35pAkkyv7FmBZ8PYQD/b2L97lm5i7E
 9UbGu3HjgOrYw8266V8+fVNa/2mR74pkYcOOIeGGGn4hB7gZY4Ux+Oo3ZJkx+d169YxWzVmjsBL
 WXTkdLAnRgG6M8g/Q28HcIt7waQKp8dN0AFIwalv1JzFfBQEBgnVatdEmxkXZd0UqlthkkSnmDR
 eqVjSU4EDpyyyAcRQ/GPdYNcQqMm0TWMcYKNuNPX+9+RMdZvdLT7Hw7gYl6Q2gvrUwd1oyWYaNi
 oqJ01cSvrFM8yzw==
X-Received: by 2002:a17:90b:1845:b0:3b3:b636:763c with SMTP id
 98e67ed59e1d1-3b5e05d62c6mr5666110a91.22.1796503984895; 
 Sat, 05 Dec 2026 12:53:04 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v5 35/68] net/cpfl: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:06 -0800
Message-ID: <20261205205221.1131118-36-stephen@networkplumber.org>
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


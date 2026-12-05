Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796BE606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uUNUOqjk
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2FC02427A6;
	Sat,  5 Dec 2026 07:26:29 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id C4A0140DDC
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:22 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so852824a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451981;
 x=1797056781; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=uUNUOqjkv1kUmNvV9yfgOO2oWHsAK0U0HcZioahR8HHCAJdCSVsawNaRGaHDy+IkSs
 YCdiJkz5jJvN5eXCQiNdzhFopN8YsqB0l/1dAkCLsTy2BUAXbqVdTvup2nAxeoCeaV4V
 I/w1nepgZZlvMGFC9pse1WbuISyTe+qtYNyiUE9M59Gz7FnK00MM6gc6ldXen2kK2Q5C
 UM74kqUSfK76UIYvVRE/lzoh7iXYnhNB8OqU902MSPzWy1N77ecVWh7UJpIRDiQaaqPm
 bZPbYUc/izVJwZZO8/KArwxlZxaXmDx43aZAcfgclMivxb91VtirB8e5tniGniGWiZ/C
 ydjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451981; x=1797056781;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=L7FYrhZpy0pouCv2TAFgwNG1Cnun5cFgSutakQyR10F9SHoJBqcimz+7UiesJUlhOf
 GjpZ/p3TSZo9zUv/wN2mwexjWSzRpIIiZImCU7453qyn+c3HRyzmgH5nDs1GLNkMmkls
 wvd3EKV3WkJFcI4HyvPW24YSLbdIxc14Sxmh4pgwz5jsj5lfkmPWBqp0TyLZcWhzY8Ve
 90J4yXW7zVPRVUGDYXR+eueFVnHV/230okA+XGcqQ5yqWgLKg8ZE9EZlIhpmZv9lWEN7
 1fJCDjozTsGYE/mPDVmuzCWpSKbISlEXrAf5ERp/EdoJttAPstlbPvMxN7QoTgUA9a1h
 3n3w==
X-Gm-Message-State: AB4q+uHEaRovo59YY1Gfwdl77ffreevI1QiflaufUZvjaKkaMyexBg1H
 uHOHEADiQ8azS3kw4pi3qm8R/g3b82YW63+RacGUoAWr3xsn/GcyRzaBzqJEXRuWQow80Xvew7i
 9W9PP5E0=
X-Gm-Gg: AZFdTZdgAkdyLNykE7vPbFM765IMG7OpoxlZkiGy7adKhCaozafpFBur2/Nx6xhOkEu
 ZiHr5YGmFH8OY8cS1uYAClTrnok2FQ93Vm/kWcKyLWnkLVkaj28OGPUkQuWER7qZdwDZAM5jt68
 GBlHR9k8fFgZvJUbDXgudJuQ3D/KY5n2/Q8zNBgdzIpSMM5T0hrAI5DjpkPGZ6ieqd4tvR5ISkN
 Qb0gdaEjHPSf3QhYzgmKlFmlUjllNKcZkEiG0RBAN6gA8hS35NB2vI2rcPwBuzVWzEP2t3WUN2U
 ZuajUBw0YEbrbcaOklDSnn7olj0eNLv5cTz1RoC0Ki4hNRwbq5jtZYzls7uVvCZqPsuNfh6Godh
 i+fAftTnS3O12oEfUhXaleBtzr32gFtxOrrozRaZBVSaJJyIgba9kpjJhl7tV4pCK0ZZyRNSSax
 VhUj46iHNKTkHKRFdz4H+IA7/h+VxGNap13pu8vgvL3i7gN/7xaZraqlVZ6+nAfU9Gx5RsvHBjy
 dFm27qPgwuQzZtCYlTXw+m+rWUU2icU6MrDpRXGgja95J3PjtDOSoQs3PptUWI5h3Wn+nD46BBD
 lB5SwEIUy8YhQeNwKaHIcfuRnCIlcHNh+TZqH8U9P9lK+4YlIUdrfx5Q0bf7U+fSuA/cog==
X-Received: by 2002:a17:90b:2747:b0:3b4:184c:c20e with SMTP id
 98e67ed59e1d1-3b5e05503e9mr3240445a91.4.1796451981247; 
 Fri, 04 Dec 2026 22:26:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v4 34/68] net/idpf: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:11 -0800
Message-ID: <20261205062551.19553-35-stephen@networkplumber.org>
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
 drivers/net/intel/idpf/idpf_ethdev.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/net/intel/idpf/idpf_ethdev.c b/drivers/net/intel/idpf/idpf_ethdev.c
index 6a874bfa08..ebc986a04c 100644
--- a/drivers/net/intel/idpf/idpf_ethdev.c
+++ b/drivers/net/intel/idpf/idpf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <rte_atomic.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_malloc.h>
@@ -1240,27 +1241,6 @@ parse_vport(const char *key, const char *value, void *args)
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
 idpf_parse_devargs(struct rte_pci_device *pci_dev, struct idpf_adapter_ext *adapter,
 		   struct idpf_devargs *idpf_args)
@@ -1303,12 +1283,12 @@ idpf_parse_devargs(struct rte_pci_device *pci_dev, struct idpf_adapter_ext *adap
 	if (ret != 0)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IDPF_TX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, IDPF_TX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_tx_singleq);
 	if (ret != 0)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IDPF_RX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, IDPF_RX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_rx_singleq);
 	if (ret != 0)
 		goto bail;
-- 
2.53.0


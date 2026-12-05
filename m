Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07562606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sr4Lo6UJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1BBBE42D83;
	Sat,  5 Dec 2026 21:53:15 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 0168B42D66
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:14 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso917795a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503992;
 x=1797108792; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=sr4Lo6UJilU/gnQV6fEWdrYiRK/tS+emfc8HlWIiTnU+84bOrrEn1GVeDfsaLjtZmK
 g4anVkNAxQusxi0L/+3gj3OXCdOCOeTFQB9qTRDviGG7cMYTXfhMWti/hl1gaV6Rq2BX
 2m11HUNhEe24U40E8sZanbaYe5S1Vj3N3F+LGroXl0A79WpR5KPDmKr0ao9e4RinCeM5
 R87H0dRjndfhc5FxTe6DD4Fo7Y/vR5yDj2WkANLlJju+kShSYpP68lM/tmcsCzsgs8T6
 0aQFDmwLulpYb+ZB7VsFq1/CltqgHtim+keC5640v2weJGj956FgdXoPeE5ZKy7iPpUp
 oQ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503992; x=1797108792;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=Z6sw/TaOTRnBaxzfkXI7y3ixVU3CEop/z2wzGLchmxzKQqz7D8xji+kll/76SKBiUg
 IFXnM5IY8PmPkPoE8oiKj6NESURch3XHwqMEQ96KNT1gTn0G4kep/80OSx5aPus5K25O
 B2l75bhytH3o6Go77AUk6BjEoEu8olToikwCnYdRmueaO+WyS7oCxr+vH4dyReggqb8A
 1Pxav8yRTL7XoUnqYJTA8TlmSDcUu3yJPq5QLfFdD08t5gDX7ZPER3Wg04zWXJrJkBNi
 0x/V/8Ds61cz3mvMxdIVVzeXN9iFrTsxSpQtL1RYlVVzS4JnUYRszPpgvmO2PH6SQx1D
 8UKQ==
X-Gm-Message-State: AB4q+uHcaE78U2aoPwKzLnK7j2HyxcLyJp2rCtRe3kSLFbqPoFT/Agfj
 zMG7/rINkvsd5GTlCdMdZWBpOGV6AjXA2Guv8XCsQemnDsLf0TM4QjPqhVjZMKvfclQXdUdPpON
 dpjZBRAo=
X-Gm-Gg: AZFdTZdrdHCO5JDYSvnfILzC+XI/K0b/QCyiaaufeD4VJFFTGRBICzH3667d1GwVrB2
 HrQSB9v8t4yMK+G/01XgR7Fott5WOKMCeN95BmTxs7/4i7T51Twn+wQWxhYDo+7nXvhCz4lTlgE
 //pMxqo0/ksGQ5kZOSTQxVX/OKxKtDMaC3I1jCVGnABICz+l+ce56jVnMiKcUu2TaAE6zCwJlkV
 WPCXgbQ9lxFLH7dzSPuBeoEQeJ8NFm4ddJQtMS6ev8xY0s/By91NTBKNmNrUJGdaQef8Z8IP232
 qOjZgbjwgLWXV0gTid29+bBSApM22tqu8ZvUrc43IS7mixpM9g0zCYsYBGkAWd5Qz2LQraQsdEp
 J5pYg8P4hX9Bh/GyZTfu3bcdo99AmSJEd7dwxHFnal7cj+PRmfiLEJ4oaSof96YWOuhEyNhD879
 hBkzF+D1BAWxkXkt+sIGij7h49HSYKH4NTO5DtPSfT/YfNCOB6rqEKmOiFhBT5R/YLsD68Rcec/
 QiEYnD6gJWSaZYT9GMwlcDZjF2ebb/8Ae+Z4RXIG9qAN4QjWV3oUwEYrQEIJjEdjWb+ytNa+rP6
 lPMqOzzVV+kNyPLi387NpawOw9b7ylEI/TmWFDWlvBZcNPjLFK/YTNksE8Qx+jtM4YVm
X-Received: by 2002:a17:90b:56cf:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b5e061a0d4mr5412511a91.12.1796503992438; 
 Sat, 05 Dec 2026 12:53:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Martin Spinler <spinler@cesnet.cz>
Subject: [PATCH v5 41/68] net/nfb: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:12 -0800
Message-ID: <20261205205221.1131118-42-stephen@networkplumber.org>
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

Replace the open coded isdigit(), errno and end pointer checks in
nfb_eth_dev_create_for_ifc_by_port() with a range checked conversion.

The "port >= LONG_MAX" test was redundant with the interface count
check that follows it, since ifc_cnt is far below LONG_MAX.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfb/nfb_ethdev.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/nfb/nfb_ethdev.c b/drivers/net/nfb/nfb_ethdev.c
index ba7c849a4b..f2ad831c08 100644
--- a/drivers/net/nfb/nfb_ethdev.c
+++ b/drivers/net/nfb/nfb_ethdev.c
@@ -965,19 +965,14 @@ static int nfb_eth_dev_create_for_ifc_by_port(const char *key __rte_unused,
 		const char *value, void *opaque)
 {
 	int ret = -EINVAL;
-	char *end;
-	unsigned long port;
+	uint64_t port;
 	struct nfb_ifc_create_params *ifc_params = opaque;
 
-	if (value == NULL || strlen(value) == 0 || !isdigit(*value))
+	if (ifc_params->map_info.ifc_cnt == 0)
 		goto out;
 
-	errno = 0;
-	port = strtoul(value, &end, 10);
-	if (errno != 0 || *end != '\0')
-		goto out;
-
-	if (port >= LONG_MAX || port >= (unsigned long)ifc_params->map_info.ifc_cnt)
+	if (rte_kvargs_to_uint(value, 0, ifc_params->map_info.ifc_cnt - 1,
+			       &port) < 0)
 		goto out;
 
 	ifc_params->ifc_info = &ifc_params->map_info.ifc[port];
-- 
2.53.0


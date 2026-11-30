Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64561606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S6B6CTiA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0A17940E0A;
	Mon, 30 Nov 2026 01:28:26 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 8613140DCB
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:20 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3ac9f49b984so5420270a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998499;
 x=1796603299; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=683mSRpqultRTx02bhe54sZGnhj+Xk4hQu9mEho7DCc=;
 b=S6B6CTiAXCgpuhCTDcTLG/KjVzisBHM8P/qFfHoNJ2kf01BozQ1Z72UXLkmxPptK0q
 aQnvtvJE2tZdENtfqhWHNTi/AowfLCy11h6ovV+uwxmsarK6BNS5TWPZcSlrmu8UUPaF
 JjeJ2XFP9j+326tYZ75YJmcBoVWk3UxVQNOjAovbSV98Sojo5S/dt4ihSktCXmDg0Dm2
 BR+Jx37y2xJPhOWFsFyotySbXL9w+ueG35CKICVcKuaFS8IZHjSRn9+oO6yaAcvGUW1i
 8FUV7oZdZSxMvgTH/mycOGNRRicJHMybvF6y9wCZ/Zs6+BMdjifUsYTqlaAv0Of8w/8T
 KSTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998499; x=1796603299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=683mSRpqultRTx02bhe54sZGnhj+Xk4hQu9mEho7DCc=;
 b=TbWQII/aYWI3ZiulF4Y9Qhumunl8+k23RbXjQwh2iksMK1mN8oN90FIXDgaUI8NPMJ
 QDhz1XiK4z6QYcxH4a6Tvsqt7/M9vh+W0SnmSTFoez9CB8em+Wr4rDrzxQDmM7POZujh
 194r6BOtLpSYAfD7Rpv1UJpRoujkfaWg1ekRYdwigC8b0cnTlwxRv49icecPHMXJL8aB
 ozHskWciKOAwIPTiRt5N2U+lkcWsv0Wvpjj0DYakZJcfmbD8BAPgY8zwHdexMO8Rz9x+
 SWMfRoISBj6BU1wLomKh7WKRBNUrvLDmOnlyRh7UoEBTIEyWNyXFKLYr8Jo51SSLQwX0
 sr9w==
X-Gm-Message-State: APuU4Z8Pn5U1orukqP1+MJeHAMBpbfnIN4uMfv8QLvIbau/eD+WRuiCF
 I+kRDYbOG3PfJc/uqTVEH7i2c9WUmQGawFGW988KbDTMQ1ZZB6ucrDYaVC00f29yXReGgmZdDk/
 ZCcb1
X-Gm-Gg: AZFdTZc0aXNlpsq/UlvqaV6f8Pgkl2wzUV+8k7cE4/fZZsA0ONVPIdn/abP8PLb190L
 5QdEis17Oczr/hMwD9/VX6bT3Sf7/Q4amLgFiAKc+5snZaOLnPOnCNRAKpxmVtUJXyn+Q/qTTNy
 9lmJtM+evvI8tGtXBIhV4P5sugRXpSuJuxpLBqiyQEAxiGAXUhdlRuFRHh1qF4kb7fyIknAVV+7
 cLtiRv85U+l9sJfZzPdqj+8yJtS8w1BoZfGdsLZHQDbqiC850ESiWhXkL9kpZfBEXWETC8vFHLt
 nJqSJ1igcvhxK+2pR8vLqaT9kqTHdpqt+bsZcwFU93j/LjdFrm4vsDAOhMBr69nJf5Lfu+cH+op
 U/FRxm4ONeF6dgtqRckDislStPv2MAw1wrbGntoIy846NojSV2EHMr63YIy6xT3aD171niZDGNh
 2jDtEe6BfqhrQ21U8WvjCkfOMyZ16QdkVTAGGoE7iadWkmBEHUecSzlrYjzqcPK8GmSEscIPFhX
 E90fXsIW9PffDZTsUJForREhsxneJ2byuONNTyEm2sCMfYGZSgvB9Yx1rN2bDwDXLyywoqzkhQd
 Vq3GLhlnE56HnkxgOVkKQy/vPltUtAGN03RN9PDekD7N7oxNonRBaVg9so2bVRLIHE4F
X-Received: by 2002:a17:90b:2cce:b0:3ac:928a:68ce with SMTP id
 98e67ed59e1d1-3b41c95e0ecmr20651366a91.33.1795998498829; 
 Sun, 29 Nov 2026 16:28:18 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:18 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH 23/37] net/octeontx: replace unreachable code
Date: Sun, 29 Nov 2026 16:27:08 -0800
Message-ID: <20261130002752.2342213-24-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PKO flow control register value encoded the DQ stride with
"(PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16) ? 1 : 0", which clang
reports as unreachable because PKO_DQ_FC_STRIDE is defined as
PKO_DQ_FC_STRIDE_16.

The conditional documents nothing on its own: the reader has to
work out that it is constant and then look up the register layout.

Hard code the stride bit and add a static_assert() on the
PKO_DQ_FC_STRIDE definition, so changing the stride fails the
build instead of silently programming the wrong value.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/base/octeontx_pkovf.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/octeontx/base/octeontx_pkovf.c b/drivers/net/octeontx/base/octeontx_pkovf.c
index 5326fe24b9..112b3a217b 100644
--- a/drivers/net/octeontx/base/octeontx_pkovf.c
+++ b/drivers/net/octeontx/base/octeontx_pkovf.c
@@ -2,6 +2,7 @@
  * Copyright(c) 2017 Cavium, Inc
  */
 
+#include <assert.h>
 #include <stdbool.h>
 #include <string.h>
 #include <stdio.h>
@@ -17,6 +18,12 @@
 #include "octeontx_io.h"
 #include "octeontx_pkovf.h"
 
+/*
+ * The DQ_FC_CONFIG STRIDE bit below is hard coded for a stride of 16.
+ */
+static_assert(PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16,
+	      "PKO flow control stride must be 16");
+
 struct octeontx_pko_iomem {
 	uint8_t		*va;
 	rte_iova_t	iova;
@@ -523,7 +530,7 @@ octeontx_pko_init_fc(const size_t pko_vf_count)
 			(sizeof(struct octeontx_pko_fc_ctl_s) * dq_ix)) & ~0x7F;
 		reg |=			/* BASE */
 		    (0x2 << 3) |	/* HYST_BITS */
-		    (((PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16) ? 1 : 0) << 2) |
+		    (1 << 2) |		/* STRIDE: 16 */
 		    (0x1 << 0);		/* ENABLE */
 
 		octeontx_write64(reg, vf_bar0 + PKO_VF_DQ_FC_CONFIG);
-- 
2.53.0


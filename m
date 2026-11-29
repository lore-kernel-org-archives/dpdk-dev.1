Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFF9606A331
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MEi3QEjp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 69D9E410D4;
	Sun, 29 Nov 2026 21:51:09 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 565F540E8A
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:07 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so331338a91.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985466;
 x=1796590266; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k7IRII5NTpssT+tPt0gkTfvkCOcuIbzuAH6LevzgHGM=;
 b=MEi3QEjpWF/CGNIpS9NSpb8vSAq20gPXbxS0gswSQP6sbZiUaM/CN3d2Fzu0Tsond0
 jf5qFncK/u6zUdnfpIQWEULwzvg7m4kr3nWn4QO84aWZVp7prQM9G/TzbDZxIvhS5fvp
 scOrgtYxNUG5Yov1PlNdxABEhxhI0z41UD6N7jiXf2778fAZqX+XEfxV7QO5t2AI2GmD
 ueb2WFv4bNEOqvyticiYe6VJ9/NJN9XERc6HMrLB7vipB8M7dbp01rvmFA5Wf+OkdUXE
 voxPYiEjHPmLjjatZULBCfbbtN5t54PrVtmEtHFeBgnJEUg5aTQ8eIiwYVkNftwISU+6
 UzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985466; x=1796590266;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k7IRII5NTpssT+tPt0gkTfvkCOcuIbzuAH6LevzgHGM=;
 b=hDV2kWbTSwaQ3JlrvmGnYqjTuo2QkKaS7JaeYFj4aC/ooOU83bdSQSy4Fw+zEm3UrV
 7AlH9sOvYXnKqd2bglToc1EhKT4jIOtBmOSzjZ25LMJkkJ2kWUzbJ412TtuS0w9L4AuJ
 76XE+ALiwUC1n992feO7XuvHhqF1eGyO3PqfKinzL/RHf7AeRQN3Qvh97SxFHX+PFVRM
 qxZ0ztAlm52+VvuyMgBIb/+bm4WyXQvi518dH8t9sIMcF3tJqwIpEq9f8ea2jj12ZLoC
 xo26Q9xbolCLO4bbMNYZktTkDz8rcvyqLFBFPufWgoF6tf2sCURAf+Y6k5RZ7ksX9Jf2
 qmmg==
X-Gm-Message-State: APuU4Z+9aEPvSMyBJ1zylHMisk/+fmev7RGUv/y9E6ZNnMJsQskcUMsP
 mFBvlvkCz8JYGH43U/h/glxXIh4NRELbW+uNKn5hU3m6m9VJ6TKKJvGOfpl8RYK6p0oGQbzAXhY
 Gi/RhwpA=
X-Gm-Gg: AZFdTZeKAFWx9RJPGPeS9CKbyBfOV1PfDNuivAkCxWnQQxNOI4k84XcXn1OpeoCZHPq
 CpZjJFA3i8Usv25FROmWdU173AvzpJw9eHa9MVvJUmPXjeWXJxji74T+bCaEYLXIyakLGzfdJcR
 Ax7z5d5/FafgEld+T1oiqiwx/2xgWawtkb3dVKsb++sEiknBsw7nlpnquHxwAwlVswdN5d8RmEr
 92smoCDTPbLmEekLldBz1mrMJHIvfeYZ2tRlByBf9mJjMthXgnk/QoRq+ed6ZrFVVVDVXhcbhCa
 F22kkaQCRKOD9rbooZ6pWGlX5aPUGl09aFEXcOLzdLO1kXfkSEb6eTffE0dCCPM85rQPeqJMW4/
 Z1yZanEZcH27P39fzxokHqDH1U/vV78GNDOcY4XRZSQ1CW6YDIAHElO7sTOuHg223KRpfBE3z/o
 XbrnClpWnBHc2UQ7YZq9lGK4r6+y6jbLqpZnDGUnPhOH/sFGutI+tMF7Gbc7KbiT4ilyeEJ7sIb
 ycyqIA8dgy1vxtmgimB/hYthxCFkAtGiSYJFjqaO/NbVYRdv/LYN1nhS4iKiwIqCxHsR6S4kNyA
 Kqy+PffmyEZw7Aa62HPdBZ0XF6ed0S0fWhtV4JzPykiImvijlZ3SqCtxVpAvre7ywnUH
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id
 98e67ed59e1d1-3b41c93b0dfmr33599861a91.41.1795985465777; 
 Sun, 29 Nov 2026 12:51:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 38/45] common/sfc_efx: make efx_family static
Date: Sun, 29 Nov 2026 12:49:23 -0800
Message-ID: <20261129205006.1440292-39-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

efx_family() is only called from efx_family_probe_bar() in the same
file. Make it static and drop the declaration.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/sfc_efx/base/efx.h     | 8 --------
 drivers/common/sfc_efx/base/efx_nic.c | 2 +-
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/common/sfc_efx/base/efx.h b/drivers/common/sfc_efx/base/efx.h
index 5626563cb8..5c58bdb9a9 100644
--- a/drivers/common/sfc_efx/base/efx.h
+++ b/drivers/common/sfc_efx/base/efx.h
@@ -80,14 +80,6 @@ typedef struct efx_bar_region_s {
 	efsys_dma_addr_t	ebr_length;
 } efx_bar_region_t;
 
-/* The function is deprecated. It is used only if Riverhead is not supported. */
-extern	__checkReturn	efx_rc_t
-efx_family(
-	__in		uint16_t venid,
-	__in		uint16_t devid,
-	__out		efx_family_t *efp,
-	__out		unsigned int *membarp);
-
 #if EFSYS_OPT_PCI
 
 /* PCIe interface numbers for multi-host configurations. */
diff --git a/drivers/common/sfc_efx/base/efx_nic.c b/drivers/common/sfc_efx/base/efx_nic.c
index f21c59fb00..9c7d17823f 100644
--- a/drivers/common/sfc_efx/base/efx_nic.c
+++ b/drivers/common/sfc_efx/base/efx_nic.c
@@ -8,7 +8,7 @@
 #include "efx_impl.h"
 
 
-	__checkReturn	efx_rc_t
+static	__checkReturn	efx_rc_t
 efx_family(
 	__in		uint16_t venid,
 	__in		uint16_t devid,
-- 
2.53.0


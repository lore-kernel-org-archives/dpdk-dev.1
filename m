Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDB8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f4afuXW5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3216D42F83;
	Fri, 11 Dec 2026 19:49:22 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 60ED042F0D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:11 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so1034269b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014950;
 x=1797619750; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OKxUEVbJ7Erz74hDFkw6tzizrTyFFayeauUoWajPxqo=;
 b=f4afuXW5644QjfyqCTK8sM4kbAu0CvxwEb6FkWk7W17Ps+LqICS/uAwZmODQiwQaP7
 SUHa4STcRdivA/6u695YM9Ov3RBXIq28iyAuydKjY2G098cN9U+A7KAVAUkMu625k2Vs
 lVEa1UXSItobM4KxBMl/apNEG12CzYS5CJ+TziaGTLYWJVtZG/BVUrugTzJ6HjUUzFjV
 VUft4vgbEgkGq8ZD2PdXsvUfLEPmTAgfNHEpm2JT/80qVHgs8Nw0EWOQCOUE9hNFyyrR
 ho1JsjwZtn+Uijn34u1r2Trk8Co+33Z7amm1NLDRxI/oVmdYJrkvHt8i9KYd6jMUhQJA
 HQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014950; x=1797619750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OKxUEVbJ7Erz74hDFkw6tzizrTyFFayeauUoWajPxqo=;
 b=npFgVvZc83iGav/C/EFdt0k0DONiQlN3+ftwXGiG5FfgLEWgQJW+K1fCay1ZcbRAir
 gGmKR0AipmUHeAo2/7LB+gk/Sik+137V6TTgfUeS8QLnZ/RXf0cMT8kC4uBAu1HfhwAA
 XOeR7GJQgOkFRobbmhmjivGgPLsXZCRBPpMOFpK5KRKv73/y9u+dVq8OvP6jdYUGQftQ
 yE+XJjz9rfo1UshLUBtlHdeavsr7pGGrbfJuS6jUOBIWkUqZj2i8yfZ6YDq4ZZqqqfcp
 9j8D1+rZ6nmjfteN/jnsM5exl4lEgwiW6P9HXe7VRnlZ1e6HGaDPIy/lyt71wTacTrZE
 kguw==
X-Gm-Message-State: AB4q+uHgEyd/kXN4exFIPScPDqiRz8MtSgW8xRhlcUX74IMIuAIHjFTG
 lGNPCEKOC2ZGl4IRwtiak94DHHPoupjc8kPk6IFzWFWxcD8/s9s3IxmG07I4OVKe3a3W+I7DJ9L
 eEcrUWPk=
X-Gm-Gg: AZFdTZf14dN+aXN7AVv3w5aA2c2O2nTltYZR251aRgzYpRmymkb6hO5Y/LtXjEq/CCt
 mVzgwWLxC+LHj0pbJB9vQuwHrj0QDrhl/ZJffW6QcR6YPGijBXJ9vPMRelFh2UGlt5u22c9YzR1
 Wzp3DSpVsBwcREGv5jsokOg/q6rtRYjSvta9bDfaYgB4Wb9YUJqwmV33VPGRlji8zfTBeYfpqEH
 pW+9SxzUKB/viH8h/BO8cQZlsQSsedoOPlW7qLA4vWS2jSt0nMkuVR/wcc042z5UjEEx/EUldKs
 q1jimf1/JdxYedHfZBfRimexV7if1BeIlq+Rd+dvH/V9jK+04JdR93jOryg/XRKfH9g4+DWt4hT
 D3SAmJrOeMgzy5uCOvmzEYYg4TiO6UWTf7mAhOU2WEcBKyVcMP/pNIhGtgZQkVWR6icvdVvB9cp
 2shZeTwDmflEIZtsAa3PKI035F3x4qQwZSU23ZBFF3EXAqAItfkl8TMJ0SoPExXAu8h9eu02e6c
 BiA/8Kg3kh/P/8So3lR9zPAhuSuqgSSlquuRF43u2CdCFOzsi0kQ5OtMhPEHTEQaOSP6WyloFwC
 3QsuW4M7Md86NtqKXoE4WFee/2n29abpTN96k56+bVqF/4Zd7BuzbD6Osn/rDmOJh7Oq
X-Received: by 2002:a05:6a00:330b:b0:8e3:8df6:2d89 with SMTP id
 d2e1a72fcca58-8e7c469c268mr3647315b3a.7.1797014949816; 
 Fri, 11 Dec 2026 10:49:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Xingui Yang <yangxingui@huawei.com>
Subject: [PATCH v7 46/69] net/hns3: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:01 -0800
Message-ID: <20261211184829.1063545-47-stephen@networkplumber.org>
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

hns3_parse_mbx_time_limit() checks neither errno nor the end pointer, so
a malformed value such as "abc" is taken as zero and then silently
ignored by the range test that follows.

The range test is now part of the conversion, which keeps the existing
behaviour of leaving the default in place when the value is out of
range.

The device capability mask parser is converted separately, later in this
series, since it needs the hexadecimal handler rather than a decimal one.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/net/hns3/hns3_common.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/hns3/hns3_common.c b/drivers/net/hns3/hns3_common.c
index 4ce7a2c722..dd761fcef6 100644
--- a/drivers/net/hns3/hns3_common.c
+++ b/drivers/net/hns3/hns3_common.c
@@ -231,14 +231,13 @@ hns3_parse_mbx_time_limit(const char *key, const char *value, void *extra_args)
 	if (value == NULL || extra_args == NULL)
 		return 0;
 
-	val = strtoul(value, NULL, HNS3_CONVERT_TO_DECIMAL);
-
 	/*
 	 * 500ms is empirical value in process of mailbox communication. If
 	 * the delay value is set to one lower than the empirical value, mailbox
 	 * communication may fail.
 	 */
-	if (val > HNS3_MBX_DEF_TIME_LIMIT_MS && val <= UINT16_MAX)
+	if (rte_kvargs_to_uint(value, HNS3_MBX_DEF_TIME_LIMIT_MS + 1,
+			       UINT16_MAX, &val) == 0)
 		*(uint16_t *)extra_args = val;
 
 	return 0;
-- 
2.53.0

